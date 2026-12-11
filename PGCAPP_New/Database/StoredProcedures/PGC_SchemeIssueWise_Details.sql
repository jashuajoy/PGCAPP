/*
    Scheme and Issue Wise Report - grievance drill-down.
    The scheme/issue pair identifies one row of the aggregate report.
    Scope is revalidated here; query-string filters never replace login scope.
*/
IF OBJECT_ID(N'dbo.PGC_SchemeIssueWise_Details', N'P') IS NULL
    EXEC(N'CREATE PROCEDURE dbo.PGC_SchemeIssueWise_Details AS BEGIN SET NOCOUNT ON; END');
GO

ALTER PROCEDURE dbo.PGC_SchemeIssueWise_Details
(
    @Scode              VARCHAR(2),
    @Dcode              VARCHAR(4),
    @UserType           SMALLINT,
    @LoginTalukCode     VARCHAR(7),
    @FilterTalukCode    VARCHAR(7),
    @PanchayatKey       VARCHAR(18),
    @SchemeId           INT,
    @SchemeIssueId      INT,
    @DeptCode           SMALLINT,
    @OfficeCode         SMALLINT
)
AS
BEGIN
    SET NOCOUNT ON;

    IF ISNULL(@Scode, '') = '' OR ISNULL(@Dcode, '') = ''
    BEGIN
        RAISERROR('Authenticated state and district are required.', 16, 1);
        RETURN;
    END;

    IF @UserType IS NULL OR @UserType NOT IN (2, 3, 7, 8)
    BEGIN
        RAISERROR('This login is not authorized to view the Scheme and Issue Wise Report.', 16, 1);
        RETURN;
    END;

    IF @UserType = 2
       AND (ISNULL(@DeptCode, 0) <= 0 OR ISNULL(@OfficeCode, 0) <= 0)
    BEGIN
        RAISERROR('The authenticated PDO office scope is incomplete.', 16, 1);
        RETURN;
    END;

    IF @UserType = 8 AND ISNULL(@LoginTalukCode, '') <> '0'
    BEGIN
        RAISERROR('The authenticated ZP login must be district-level.', 16, 1);
        RETURN;
    END;

    IF @UserType = 7
    BEGIN
        IF @LoginTalukCode NOT IN
        (
            '1501001', '1501002', '1501003',
            '1501004', '1501005', '1501006',
            '1501007', '1501008', '1501009'
        )
        BEGIN
            RAISERROR('The authenticated TP taluka is invalid.', 16, 1);
            RETURN;
        END;

        SET @FilterTalukCode = @LoginTalukCode;
    END;

    IF @UserType = 2
    BEGIN
        SET @FilterTalukCode = '0';
        SET @PanchayatKey = '0';
    END;

    IF ISNULL(@FilterTalukCode, '') = ''
        SET @FilterTalukCode = '0';

    IF ISNULL(@PanchayatKey, '') = ''
        SET @PanchayatKey = '0';

    IF @UserType IN (3, 8)
       AND @FilterTalukCode <> '0'
       AND NOT EXISTS
       (
           SELECT 1
           FROM dbo.Taluk_mast
           WHERE State_Code = @Scode
             AND District_Code = @Dcode
             AND Taluk_Code = @FilterTalukCode
       )
    BEGIN
        RAISERROR('The selected taluka is outside the authenticated district.', 16, 1);
        RETURN;
    END;

    IF @PanchayatKey <> '0'
       AND NOT EXISTS
       (
           SELECT 1
           FROM dbo.panchayats AS p
           WHERE p.State_Code = @Scode
             AND p.District_Code = @Dcode
             AND p.Taluk_Code + '|' + p.Panchayat_Code = @PanchayatKey
             AND
             (
                 @FilterTalukCode = '0'
                 OR p.Taluk_Code = @FilterTalukCode
             )
             AND
             (
                 @UserType <> 7
                 OR p.Taluk_Code = @LoginTalukCode
             )
       )
    BEGIN
        RAISERROR('The selected Gram Panchayat is outside the authorized report scope.', 16, 1);
        RETURN;
    END;

    IF @SchemeId IS NULL OR @SchemeId = 0 OR @SchemeId < -1
    BEGIN
        RAISERROR('A valid scheme group is required for the detail view.', 16, 1);
        RETURN;
    END;

    IF @SchemeId > 0
       AND NOT EXISTS
       (
           SELECT 1
           FROM dbo.Scheme_Mast
           WHERE Scheme_ID = @SchemeId
             AND State_Code = @Scode
             AND District_Code = @Dcode
       )
    BEGIN
        RAISERROR('The selected scheme does not belong to the authenticated district.', 16, 1);
        RETURN;
    END;

    IF ISNULL(@SchemeIssueId, 0) < 0
    BEGIN
        RAISERROR('The selected issue is invalid.', 16, 1);
        RETURN;
    END;

    IF @SchemeId = -1 AND ISNULL(@SchemeIssueId, 0) <> 0
    BEGIN
        RAISERROR('Unknown-scheme grievances cannot have an issue filter.', 16, 1);
        RETURN;
    END;

    IF ISNULL(@SchemeIssueId, 0) > 0
       AND NOT EXISTS
       (
           SELECT 1
           FROM dbo.Scheme_Issue_Mast AS si
           INNER JOIN dbo.Scheme_Mast AS sm
               ON sm.Scheme_ID = si.Scheme_ID
           WHERE si.Scheme_Issue_ID = @SchemeIssueId
             AND si.Scheme_ID = @SchemeId
             AND sm.State_Code = @Scode
             AND sm.District_Code = @Dcode
       )
    BEGIN
        RAISERROR('The selected issue does not belong to the selected scheme or district.', 16, 1);
        RETURN;
    END;

    SELECT
        a.PGC_No,
        CONVERT(VARCHAR(10), a.PGC_Date, 103) AS PGC_Date,
        a.PGC_Name,
        a.PSubject,
        a.Inward_No,
        a.Taluk_code AS Taluk_Code,
        ISNULL(t.Taluk_name_eng, 'Not Available') AS Taluk_Name,
        a.Panchayat_Code,
        ISNULL(p.Panchayat_Name_eng, N'Not Available') AS Panchayat_Name,
        CASE
            WHEN a.Scheme_ID IS NULL THEN N'Don''t know / Not sure'
            ELSE ISNULL(sm.Scheme_Name, N'Unmapped Scheme')
        END AS Scheme_Name,
        CASE
            WHEN a.Scheme_Issue_ID IS NULL THEN N'No issue recorded'
            ELSE ISNULL(si.Issue_Name, N'Unmapped Issue')
        END AS Issue_Name,
        ISNULL(o.Office_Name_Eng, N'Not Available') AS Office_Name,
        CASE WHEN a.PGC_status = 'P' THEN N'Pending' ELSE N'Closed' END AS Status
    FROM dbo.pgc_Details AS a
    LEFT JOIN dbo.Taluk_mast AS t
        ON t.State_Code = a.State_Code
       AND t.District_Code = a.District_Code
       AND t.Taluk_Code = a.Taluk_code
    LEFT JOIN dbo.panchayats AS p
        ON p.State_Code = a.State_Code
       AND p.District_Code = a.District_Code
       AND p.Taluk_Code = a.Taluk_code
       AND p.Panchayat_Code = a.Panchayat_Code
    LEFT JOIN dbo.Scheme_Mast AS sm
        ON sm.Scheme_ID = a.Scheme_ID
    LEFT JOIN dbo.Scheme_Issue_Mast AS si
        ON si.Scheme_Issue_ID = a.Scheme_Issue_ID
    LEFT JOIN dbo.office_mast AS o
        ON o.State_Code = a.State_Code
       AND o.District_Code = a.District_Code
       AND o.Dept_Code = a.action_dept
       AND o.Office_Code = a.Office_Code
    WHERE a.State_Code = @Scode
      AND a.District_Code = @Dcode
      AND
      (
          (@UserType = 2
              AND a.action_dept = @DeptCode
              AND a.Office_Code = @OfficeCode)
          OR
          (@UserType = 7
              AND a.Taluk_code = @LoginTalukCode)
          OR
          (@UserType IN (3, 8))
      )
      AND
      (
          @UserType NOT IN (3, 8)
          OR @FilterTalukCode = '0'
          OR a.Taluk_code = @FilterTalukCode
      )
      AND
      (
          @PanchayatKey = '0'
          OR a.Taluk_code + '|' + ISNULL(a.Panchayat_Code, '') = @PanchayatKey
      )
      AND
      (
          (@SchemeId = -1 AND a.Scheme_ID IS NULL AND a.Scheme_Issue_ID IS NULL)
          OR
          (@SchemeId > 0
              AND a.Scheme_ID = @SchemeId
              AND
              (
                  (@SchemeIssueId = 0 AND a.Scheme_Issue_ID IS NULL)
                  OR (@SchemeIssueId > 0 AND a.Scheme_Issue_ID = @SchemeIssueId)
              ))
      )
    ORDER BY a.PGC_Date DESC, a.PGC_No DESC;
END;
GO

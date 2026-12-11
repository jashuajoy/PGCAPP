/*
    Scheme and Issue Wise Report - aggregated view.
    Login scope:
      2 = PDO: assigned department and office only.
      3 = PGC Cell: entire authenticated district.
      7 = TP: assigned taluka only.
      8 = ZP: entire authenticated district.
    A PanchayatKey is Taluk_Code + '|' + Panchayat_Code to prevent
    cross-taluk collisions where a GP code is reused.
*/
IF OBJECT_ID(N'dbo.PGC_SchemeIssueWise_Aggregate', N'P') IS NULL
    EXEC(N'CREATE PROCEDURE dbo.PGC_SchemeIssueWise_Aggregate AS BEGIN SET NOCOUNT ON; END');
GO

ALTER PROCEDURE dbo.PGC_SchemeIssueWise_Aggregate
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

        -- Never allow a caller-supplied taluka to expand TP scope.
        SET @FilterTalukCode = @LoginTalukCode;
    END;

    IF @UserType = 2
    BEGIN
        -- PDO report has no geographical filters; office scope is authoritative.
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

    IF @SchemeId IS NULL OR @SchemeId < -1
    BEGIN
        RAISERROR('The selected scheme filter is invalid.', 16, 1);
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
        RAISERROR('The selected issue filter is invalid.', 16, 1);
        RETURN;
    END;

    IF ISNULL(@SchemeIssueId, 0) > 0
       AND
       (
           @SchemeId = -1
           OR NOT EXISTS
           (
               SELECT 1
               FROM dbo.Scheme_Issue_Mast AS si
               INNER JOIN dbo.Scheme_Mast AS sm
                   ON sm.Scheme_ID = si.Scheme_ID
               WHERE si.Scheme_Issue_ID = @SchemeIssueId
                 AND si.Is_Active = 1
                 AND sm.State_Code = @Scode
                 AND sm.District_Code = @Dcode
                 AND (@SchemeId = 0 OR si.Scheme_ID = @SchemeId)
           )
       )
    BEGIN
        RAISERROR('The selected issue does not belong to the selected scheme or district.', 16, 1);
        RETURN;
    END;

    SELECT
        ISNULL(a.Scheme_ID, -1) AS Scheme_ID,
        CASE
            WHEN a.Scheme_ID IS NULL THEN N'Don''t know / Not sure'
            ELSE ISNULL(sm.Scheme_Name, N'Unmapped Scheme')
        END AS Scheme_Name,
        ISNULL(a.Scheme_Issue_ID, 0) AS Scheme_Issue_ID,
        CASE
            WHEN a.Scheme_Issue_ID IS NULL THEN N'No issue recorded'
            ELSE ISNULL(si.Issue_Name, N'Unmapped Issue')
        END AS Issue_Name,
        COUNT_BIG(1) AS GrievanceCount
    FROM dbo.pgc_Details AS a
    LEFT JOIN dbo.Scheme_Mast AS sm
        ON sm.Scheme_ID = a.Scheme_ID
    LEFT JOIN dbo.Scheme_Issue_Mast AS si
        ON si.Scheme_Issue_ID = a.Scheme_Issue_ID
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
          @SchemeId = 0
          OR (@SchemeId = -1 AND a.Scheme_ID IS NULL)
          OR (@SchemeId > 0 AND a.Scheme_ID = @SchemeId)
      )
      AND
      (
          ISNULL(@SchemeIssueId, 0) = 0
          OR a.Scheme_Issue_ID = @SchemeIssueId
      )
    GROUP BY
        a.Scheme_ID,
        sm.Scheme_Name,
        a.Scheme_Issue_ID,
        si.Issue_Name
    ORDER BY
        Scheme_Name,
        Issue_Name;
END;
GO

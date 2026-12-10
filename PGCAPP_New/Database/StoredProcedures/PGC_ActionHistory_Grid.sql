USE [bidarpgc]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* Shared action history query used by public, PDO, TP, and monitoring pages.
   Officer names are looked up through logins.login_ID. Public actions are
   explicitly displayed as "Public"; missing login/name values fall back to
   the Created_By value saved in Action_Details. */
CREATE OR ALTER PROCEDURE dbo.PGC_ActionHistory_Grid
(
    @Pgcno      VARCHAR(14),
    @Scode      VARCHAR(2) = NULL,
    @Dcode      VARCHAR(4) = NULL,
    @Deptcode   SMALLINT = NULL,
    @Officecode SMALLINT = NULL,
    @Talukcode  VARCHAR(7) = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        a.PGC_no AS PGC_No,
        a.Slno AS SLNo,
        a.Action_Date,
        a.Action_Taken,
        a.Scanned_Image_Path AS scanned_image_Path,
        a.Scanned_Image_Type AS scanned_image_Type,
        a.Created_By,
        CASE
            WHEN UPPER(LTRIM(RTRIM(ISNULL(a.Created_By, '')))) = 'PUBLIC'
                THEN 'Public'
            WHEN NULLIF(LTRIM(RTRIM(login_info.Officer_name)), '') IS NOT NULL
                THEN LTRIM(RTRIM(login_info.Officer_name))
                     + ' (' + LTRIM(RTRIM(a.Created_By)) + ')'
            ELSE COALESCE(NULLIF(LTRIM(RTRIM(a.Created_By)), ''), 'Not Available')
        END AS Action_By
    FROM dbo.Action_Details AS a
    OUTER APPLY
    (
        SELECT TOP (1)
            l.Officer_name
        FROM dbo.logins AS l
        WHERE l.login_ID = a.Created_By
        ORDER BY
            CASE
                WHEN NULLIF(LTRIM(RTRIM(l.Officer_name)), '') IS NULL THEN 1
                ELSE 0
            END,
            l.date_of_modification DESC,
            l.Date_of_Creation DESC
    ) AS login_info
    WHERE a.PGC_no = @Pgcno
      AND
      (
          (
              @Scode IS NULL
              AND @Dcode IS NULL
              AND @Deptcode IS NULL
              AND @Officecode IS NULL
              AND @Talukcode IS NULL
          )
          OR EXISTS
          (
              SELECT 1
              FROM dbo.pgc_details AS p
              WHERE p.pgc_no = a.PGC_no
                AND (@Scode IS NULL OR p.state_code = @Scode)
                AND (@Dcode IS NULL OR p.district_code = @Dcode)
                AND (@Deptcode IS NULL OR p.action_dept = @Deptcode)
                AND (@Officecode IS NULL OR p.office_code = @Officecode)
                AND (@Talukcode IS NULL OR p.Taluk_code = @Talukcode)
          )
      )
    ORDER BY
        a.Action_Date DESC,
        a.Slno DESC;
END;
GO

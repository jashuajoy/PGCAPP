USE [bidarpgc]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/*
    Department-wise grievance report
    --------------------------------
    Scope values:
      OFFICE       - authenticated office only: @Deptcode + @Offcode
      OTHER        - existing department-filtered report for admin/report users
      TP / ZP      - intentionally returns no rows until taluk/district scope
                     is implemented. @Talukcode and @OfficeLevel are included
                     now so that the later TP/ZP rules can be added explicitly.

    The ASP.NET page sets OFFICE/OTHER/TP/ZP from server-side session and
    the Office_Mast name returned during login. It never accepts the scope
    value from a browser control.
*/

ALTER PROCEDURE [dbo].[Dept_Cat_Wise_Grid]
(
    @Scode       VARCHAR(2),
    @Dcode       VARCHAR(4),
    @Deptcode    SMALLINT,
    @cat         SMALLINT,
    @yr          VARCHAR(4),
    @pstatus     VARCHAR(2),
    @Offcode     SMALLINT,
    @Talukcode   VARCHAR(7),
    @OfficeLevel VARCHAR(12)
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        b.state_name_eng AS [State Name],
        c.district_name_eng AS [District Name],
        d.taluk_name_eng AS [Taluk Name],
        a.pgc_no AS [PGC NO],
        a.PGC_Name AS [PGC Name],
        CONVERT(VARCHAR(10), a.pgc_date, 103) AS [PGC Date],
        a.psubject AS [Subject],
        e.dept_name_eng AS [Action Dept],
        f.office_name_eng AS [Office Name],
        g.category_name_eng AS [Category],
        CASE
            WHEN a.pgc_status = 'P'
                THEN CAST(DATEDIFF(DAY, a.PGC_Date, GETDATE()) AS VARCHAR(5))
            ELSE ''
        END AS [Pendency Days],
        CASE
            WHEN a.pgc_status = 'P' THEN 'Pending'
            ELSE 'Closed'
        END AS [Status]
    FROM dbo.pgc_details AS a
    INNER JOIN dbo.state_mast AS b
        ON a.state_code = b.state_code
    INNER JOIN dbo.district_mast AS c
        ON a.state_code = c.state_code
       AND a.district_code = c.district_code
    INNER JOIN dbo.taluk_mast AS d
        ON a.state_code = d.state_code
       AND a.district_code = d.district_code
       AND a.taluk_code = d.taluk_code
    INNER JOIN dbo.dept_mast AS e
        ON a.action_dept = e.dept_code
    INNER JOIN dbo.office_mast AS f
        ON a.state_code = f.state_code
       AND a.district_code = f.district_code
       AND a.action_dept = f.dept_code
       AND a.office_code = f.office_code
    INNER JOIN dbo.category_mast AS g
        ON a.category_code = g.category_code
    WHERE
        a.state_code = @Scode
        AND a.district_code = @Dcode
        AND a.action_dept = @Deptcode

        -- Ordinary office logins must match both authenticated office keys.
        AND
        (
            (@OfficeLevel = 'OFFICE' AND a.office_code = @Offcode)
            OR @OfficeLevel = 'OTHER'
        )

        -- TP/ZP are deliberately fail-closed until their geographic scope
        -- is implemented. @Talukcode is retained for the upcoming TP branch.
        AND @OfficeLevel IN ('OFFICE', 'OTHER')

        -- A category value of 0 means all categories.
        AND (@cat = 0 OR a.category_code = @cat)

        -- A status value of B means both pending and closed.
        AND (@pstatus = 'B' OR a.pgc_status = @pstatus)

        -- A year value of 0 means all years.
        AND (@yr = '0' OR SUBSTRING(a.pgc_no, 6, 4) = @yr)
    ORDER BY
        b.state_name_eng,
        c.district_name_eng,
        d.taluk_name_eng,
        a.pgc_date,
        a.pgc_no;
END;
GO

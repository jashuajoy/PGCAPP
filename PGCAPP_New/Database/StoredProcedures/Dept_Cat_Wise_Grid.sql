USE [bidarpgc]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/*
    Department-wise grievance report for TP and ZP monitoring officers.

    Geographic scope is derived from the authenticated login:
      Utype 7 (TP): only records whose pgc_Details.Taluk_code matches the
                    logged-in TP's assigned Taluk_code.
      Utype 8 (ZP): all taluks in the authenticated district; Taluk_code
                    in the ZP login must be '0'.

    Department, category, year and status remain report filters.
    @Scode, @Dcode, @Talukcode and @UserType are populated from Session by
    DeptWise_Rep.aspx.cs; they are never accepted from editable browser fields.
*/

ALTER PROCEDURE [dbo].[Dept_Cat_Wise_Grid]
(
    @Scode       VARCHAR(2),
    @Dcode       VARCHAR(4),
    @Deptcode    SMALLINT,
    @cat         SMALLINT,
    @yr          VARCHAR(4),
    @pstatus     VARCHAR(2),
    @Talukcode   VARCHAR(7),
    @UserType    INT
)
AS
BEGIN
    SET NOCOUNT ON;

    -- Do not execute this report for an invalid role, department or geographic scope.
    IF @Scode IS NULL OR @Dcode IS NULL
       OR @Deptcode IS NULL OR @Deptcode <= 0
        RETURN;

    IF @UserType IS NULL OR @UserType NOT IN (7, 8)
        RETURN;

    IF @UserType = 7
       AND @Talukcode NOT IN
           ('1501001','1501002','1501003','1501004','1501005',
            '1501006','1501007','1501008','1501009')
        RETURN;

    IF @UserType = 8
       AND ISNULL(@Talukcode, '') <> '0'
        RETURN;

    IF @cat IS NULL OR @cat < 0
        RETURN;

    IF @pstatus NOT IN ('P', 'C', 'B')
        RETURN;

    IF @yr IS NULL
       OR (@yr <> '0' AND
           (LEN(@yr) <> 4 OR @yr LIKE '%[^0-9]%'))
        RETURN;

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
                THEN CAST(DATEDIFF(DAY, a.PGC_Date, GETDATE()) AS VARCHAR(10))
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

        -- TP is taluk-restricted; ZP is district-wide.
        AND
        (
            (@UserType = 7 AND a.taluk_code = @Talukcode)
            OR @UserType = 8
        )

        -- A category value of 0 means all categories.
        AND (@cat = 0 OR a.category_code = @cat)

        -- A status value of B means both pending and closed.
        AND (@pstatus = 'B' OR a.pgc_status = @pstatus)

        -- The application's existing PGC number format stores the year at position 6.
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

USE [bidarpgc]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

IF OBJECT_ID(N'dbo.OverDuePendency_Office_Qry', N'P') IS NOT NULL
    DROP PROCEDURE dbo.OverDuePendency_Office_Qry;
GO

CREATE PROCEDURE [dbo].[OverDuePendency_Office_Qry]
    @Scode VARCHAR(2),
    @Dcode VARCHAR(4),
    @Deptcode SMALLINT,
    @OffCode SMALLINT,
    @Talukcode VARCHAR(7)
AS
BEGIN
    SET NOCOUNT ON;

    -- Refuse an incomplete office scope. The application supplies these values
    -- exclusively from the authenticated PDO login session.
    IF @Deptcode IS NULL OR @Deptcode <= 0 OR
       @OffCode IS NULL OR @OffCode <= 0 OR
       NULLIF(LTRIM(RTRIM(@Scode)), '') IS NULL OR
       NULLIF(LTRIM(RTRIM(@Dcode)), '') IS NULL OR
       NULLIF(LTRIM(RTRIM(@Talukcode)), '') IS NULL
        RETURN;

    IF @Talukcode <> '0' AND LEN(@Talukcode) <> 7
        RETURN;

    SELECT
        a.pgc_no AS [PGC NO],
        a.PGC_Name AS [PGC Name],
        CONVERT(VARCHAR, a.pgc_date, 103) AS [PGC Date],
        a.TimeBound_Indays AS [Time Bound],
        a.psubject AS [Subject],
        e.dept_name_eng + CHAR(10) + CHAR(13) + f.office_name_eng AS [Dept Office Name],
        g.category_name_eng AS [Category],
        DATEDIFF(DAY, a.PGC_Date, GETDATE()) - a.TimeBound_Indays AS [OverDue Days]
    FROM pgc_details AS a
    INNER JOIN state_mast AS b
        ON a.state_code = b.state_code
    INNER JOIN district_mast AS c
        ON a.state_code = c.state_code
       AND a.district_code = c.district_code
    INNER JOIN taluk_mast AS d
        ON a.state_code = d.state_code
       AND a.district_code = d.district_code
       AND a.taluk_code = d.taluk_code
    INNER JOIN dept_mast AS e
        ON a.action_dept = e.dept_code
    INNER JOIN office_mast AS f
        ON a.state_code = f.state_code
       AND a.district_code = f.district_code
       AND a.office_code = f.office_code
       AND a.action_dept = f.dept_code
    INNER JOIN category_mast AS g
        ON a.category_code = g.category_code
    WHERE a.state_code = @Scode
      AND a.district_code = @Dcode
      AND a.action_dept = @Deptcode
      AND a.office_code = @OffCode
      AND (@Talukcode = '0' OR a.taluk_code = @Talukcode)
      AND DATEDIFF(DAY, a.PGC_Date, GETDATE()) - a.TimeBound_Indays > 0
    ORDER BY
        b.state_name_eng,
        c.district_name_eng,
        d.taluk_name_eng,
        a.pgc_no;
END
GO
USE [bidarpgc]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[OverDuePendency_Monitoring_Qry]
    @Scode VARCHAR(2),
    @Dcode VARCHAR(4),
    @Talukcode VARCHAR(7),
    @UserType INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @Scode IS NULL OR @Dcode IS NULL OR @UserType NOT IN (7, 8)
        RETURN;

    IF @UserType = 7
       AND @Talukcode NOT IN
           ('1501001', '1501002', '1501003', '1501004', '1501005',
            '1501006', '1501007', '1501008', '1501009')
        RETURN;

    IF @UserType = 8
       AND ISNULL(@Talukcode, '') <> '0'
        RETURN;

    SELECT
        a.pgc_no AS [PGC NO],
        a.PGC_Name AS [PGC Name],
        CONVERT(VARCHAR(10), a.pgc_date, 103) AS [PGC Date],
        a.TimeBound_Indays AS [Time Bound],
        a.psubject AS [Subject],
        e.dept_name_eng + CHAR(10) + CHAR(13) + f.office_name_eng AS [Dept Office Name],
        g.category_name_eng AS [Category],
        DATEDIFF(DAY, a.PGC_Date, GETDATE()) - a.TimeBound_Indays AS [OverDue Days]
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
       AND a.office_code = f.office_code
       AND a.action_dept = f.dept_code
    INNER JOIN dbo.category_mast AS g
        ON a.category_code = g.category_code
    WHERE a.state_code = @Scode
      AND a.district_code = @Dcode
      AND DATEDIFF(DAY, a.PGC_Date, GETDATE()) - a.TimeBound_Indays > 0
      AND
      (
          (@UserType = 7 AND a.taluk_code = @Talukcode)
          OR
          (@UserType = 8 AND @Talukcode = '0')
      )
    ORDER BY
        b.state_name_eng,
        c.district_name_eng,
        d.taluk_name_eng,
        a.pgc_no;
END
GO

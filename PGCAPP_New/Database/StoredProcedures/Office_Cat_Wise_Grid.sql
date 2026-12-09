USE [bidarpgc]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
ALTER PROCEDURE [dbo].[Office_Cat_Wise_Grid]
    @Scode VARCHAR(2),
    @Dcode VARCHAR(4),
    @Deptcode SMALLINT,
    @cat SMALLINT,
    @OffCode SMALLINT,
    @yr VARCHAR(4),
    @pstatus VARCHAR(2),
    @Talukcode VARCHAR(7),
    @UserType INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @UserType NOT IN (7, 8)
        RETURN;
    IF (@UserType = 7 AND @Talukcode NOT IN
        ('1501001', '1501002', '1501003', '1501004', '1501005',
         '1501006', '1501007', '1501008', '1501009'))
        RETURN;
    IF (@UserType = 8 AND @Talukcode <> '0')
        RETURN;
    IF @Deptcode <= 0 OR @OffCode <= 0
        RETURN;
    IF @cat < 0 OR
       (@yr <> '0' AND @yr NOT LIKE '[0-9][0-9][0-9][0-9]') OR
       @pstatus NOT IN ('P', 'C', 'B')
        RETURN;

    SELECT
        b.state_name_eng AS [State Name],
        c.district_name_eng AS [District Name],
        d.taluk_name_eng AS [Taluk Name],
        a.pgc_no AS [PGC NO],
        a.PGC_Name AS [PGC Name],
        CONVERT(VARCHAR, a.pgc_date, 103) AS [PGC Date],
        a.psubject AS [Subject],
        e.dept_name_eng AS [Action Dept],
        f.office_name_eng AS [Office Name],
        g.category_name_eng AS [Category],
        CASE WHEN a.pgc_status = 'P'
             THEN CAST(DATEDIFF(DAY, a.PGC_Date, GETDATE()) AS VARCHAR(5))
             ELSE '' END AS [Pendency Days],
        CASE WHEN a.pgc_status = 'P' THEN 'Pending' ELSE 'Closed' END AS [Status]
    FROM pgc_details AS a
    INNER JOIN state_mast AS b ON a.state_code = b.state_code
    INNER JOIN district_mast AS c
        ON a.state_code = c.state_code AND a.district_code = c.district_code
    INNER JOIN taluk_mast AS d
        ON a.state_code = d.state_code
       AND a.district_code = d.district_code
       AND a.taluk_code = d.taluk_code
    INNER JOIN dept_mast AS e ON a.action_dept = e.dept_code
    INNER JOIN office_mast AS f
        ON a.state_code = f.state_code
       AND a.district_code = f.district_code
       AND a.office_code = f.office_code
       AND a.action_dept = f.dept_code
    INNER JOIN category_mast AS g ON a.category_code = g.category_code
    WHERE a.state_code = @Scode
      AND a.district_code = @Dcode
      AND a.action_dept = @Deptcode
      AND a.office_code = @OffCode
      AND (@cat = 0 OR a.category_code = @cat)
      AND (@yr = '0' OR SUBSTRING(a.pgc_no, 6, 4) = @yr)
      AND (@pstatus = 'B' OR a.pgc_status = @pstatus)
      AND
      (
          (@UserType = 7 AND a.taluk_code = @Talukcode)
          OR
          (@UserType = 8 AND @Talukcode = '0')
      )
    ORDER BY b.state_name_eng, c.district_name_eng, d.taluk_name_eng, a.pgc_date, a.pgc_no;
END
GO

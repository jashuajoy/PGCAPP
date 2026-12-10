USE [bidarpgc]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

IF OBJECT_ID(N'dbo.PGCCell_Pendency_AllDept_Rep', N'P') IS NULL
    EXEC(N'CREATE PROCEDURE dbo.PGCCell_Pendency_AllDept_Rep AS BEGIN SET NOCOUNT ON; END');
GO
ALTER PROCEDURE [dbo].[PGCCell_Pendency_AllDept_Rep]
(
    @Scode VARCHAR(2),
    @Dcode VARCHAR(4),
    @yr VARCHAR(4),
    @Talukcode VARCHAR(7)
)
AS
BEGIN
    SET NOCOUNT ON;
    IF NULLIF(LTRIM(RTRIM(@Talukcode)), '') IS NULL SET @Talukcode = '0';

    DECLARE @CategoryCode SMALLINT, @CategoryName SYSNAME,
            @CategoryColumns NVARCHAR(MAX) = N'', @Sql NVARCHAR(MAX);

    DECLARE CategoryCursor CURSOR LOCAL FAST_FORWARD
    FOR SELECT category_code, category_name_eng FROM dbo.Category_mast ORDER BY category_code;

    OPEN CategoryCursor;
    FETCH NEXT FROM CategoryCursor INTO @CategoryCode, @CategoryName;
    WHILE @@FETCH_STATUS = 0
    BEGIN
        SET @CategoryColumns = @CategoryColumns
            + N', SUM(CASE WHEN a.category_code = '
            + CONVERT(NVARCHAR(10), @CategoryCode)
            + N' THEN CONVERT(BIGINT, 1) ELSE CONVERT(BIGINT, 0) END) AS '
            + QUOTENAME(@CategoryName);
        FETCH NEXT FROM CategoryCursor INTO @CategoryCode, @CategoryName;
    END;
    CLOSE CategoryCursor;
    DEALLOCATE CategoryCursor;

    IF NULLIF(@CategoryColumns, N'') IS NULL
    BEGIN
        RAISERROR('Category_mast does not contain any categories.', 16, 1);
        RETURN;
    END;

    SET @Sql = N'
        SELECT @Scode AS [Scode], @Dcode AS [Dcode], @yr AS [Year],
               @Talukcode AS [Talukcode], a.action_dept, a.office_code,
               b.dept_name_eng AS [Department], c.office_name_eng AS [Office Name]'
               + @CategoryColumns + N',
               COUNT_BIG(*) AS [Total]
        FROM dbo.pgc_Details AS a
        INNER JOIN dbo.dept_mast AS b ON a.action_dept = b.dept_code
        INNER JOIN dbo.office_mast AS c
            ON a.state_code = c.state_code
           AND a.district_code = c.district_code
           AND a.action_dept = c.dept_code
           AND a.office_code = c.office_code
        WHERE a.state_code = @Scode
          AND a.district_code = @Dcode
          AND a.pgc_status = ''P''
          AND SUBSTRING(a.pgc_no, 6, 4) = @yr
          AND (@Talukcode = ''0'' OR a.taluk_code = @Talukcode)
        GROUP BY a.action_dept, a.office_code, b.dept_name_eng, c.office_name_eng
        ORDER BY a.action_dept, a.office_code;';

    EXEC sys.sp_executesql @Sql,
        N'@Scode VARCHAR(2), @Dcode VARCHAR(4), @yr VARCHAR(4), @Talukcode VARCHAR(7)',
        @Scode=@Scode, @Dcode=@Dcode, @yr=@yr, @Talukcode=@Talukcode;
END;
GO

IF OBJECT_ID(N'dbo.PGCCell_Abs_Pendency_AllDept_Details_Qry', N'P') IS NULL
    EXEC(N'CREATE PROCEDURE dbo.PGCCell_Abs_Pendency_AllDept_Details_Qry AS BEGIN SET NOCOUNT ON; END');
GO
ALTER PROCEDURE [dbo].[PGCCell_Abs_Pendency_AllDept_Details_Qry]
(
    @Scode VARCHAR(2), @Dcode VARCHAR(4), @yr VARCHAR(4),
    @deptcode SMALLINT, @officecode SMALLINT, @cat SMALLINT,
    @Talukcode VARCHAR(7)
)
AS
BEGIN
    SET NOCOUNT ON;
    IF NULLIF(LTRIM(RTRIM(@Talukcode)), '') IS NULL SET @Talukcode = '0';

    SELECT
        b.state_name_eng AS [State Name], c.district_name_eng AS [District Name],
        d.taluk_name_eng AS [Taluk Name], a.pgc_no AS [PGC NO],
        a.PGC_Name AS [PGC Name], CONVERT(VARCHAR(10), a.pgc_date, 103) AS [PGC Date],
        a.psubject AS [Subject], e.dept_name_eng AS [Action Dept],
        f.office_name_eng AS [Office Name], g.category_name_eng AS [Category],
        CASE WHEN a.pgc_status = 'P'
             THEN CAST(DATEDIFF(DAY, a.PGC_Date, GETDATE()) AS VARCHAR(5))
             ELSE '' END AS [Pendency Days],
        CASE WHEN a.pgc_status = 'P' THEN 'Pending' ELSE 'Closed' END AS [Status]
    FROM dbo.pgc_details AS a
    INNER JOIN dbo.state_mast AS b ON a.state_code = b.state_code
    INNER JOIN dbo.district_mast AS c
        ON a.state_code = c.state_code AND a.district_code = c.district_code
    INNER JOIN dbo.taluk_mast AS d
        ON a.state_code = d.state_code AND a.district_code = d.district_code AND a.taluk_code = d.taluk_code
    INNER JOIN dbo.dept_mast AS e ON a.action_dept = e.dept_code
    INNER JOIN dbo.office_mast AS f
        ON a.state_code = f.state_code AND a.district_code = f.district_code
       AND a.action_dept = f.dept_code AND a.office_code = f.office_code
    INNER JOIN dbo.category_mast AS g ON a.category_code = g.category_code
    WHERE a.state_code = @Scode
      AND a.district_code = @Dcode
      AND a.action_dept = @deptcode
      AND a.office_code = @officecode
      AND a.category_code = @cat
      AND a.pgc_status = 'P'
      AND SUBSTRING(a.pgc_no, 6, 4) = @yr
      AND (@Talukcode = '0' OR a.taluk_code = @Talukcode)
    ORDER BY b.state_name_eng, c.district_name_eng, d.taluk_name_eng,
             e.dept_name_eng, f.office_name_eng, a.pgc_no;
END;
GO

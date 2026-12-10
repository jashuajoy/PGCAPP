USE [bidarpgc]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

IF OBJECT_ID(N'dbo.PGCCell_From_To_Date_Applications_Grid', N'P') IS NULL
    EXEC(N'CREATE PROCEDURE dbo.PGCCell_From_To_Date_Applications_Grid AS BEGIN SET NOCOUNT ON; END');
GO

ALTER PROCEDURE [dbo].[PGCCell_From_To_Date_Applications_Grid]
(
    @Scode     VARCHAR(2),
    @Dcode     VARCHAR(4),
    @fdate     VARCHAR(15),
    @tdate     VARCHAR(15),
    @cat       SMALLINT,
    @pstatus   VARCHAR(2),
    @Talukcode VARCHAR(7)
)
AS
BEGIN
    SET NOCOUNT ON;

    -- A blank or zero value means all Taluks in the authenticated district.
    IF NULLIF(LTRIM(RTRIM(@Talukcode)), '') IS NULL
        SET @Talukcode = '0';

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
            WHEN a.pgc_status = 'P' THEN 'Pending'
            ELSE 'Closed'
        END AS [PGC Status],
        CONVERT(VARCHAR(10), a.closed_date, 103) AS [Closed Date]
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
        ON a.district_code = f.district_code
       AND a.action_dept = f.dept_code
       AND a.office_code = f.office_code
    INNER JOIN dbo.category_mast AS g
        ON a.category_code = g.category_code
    WHERE
        a.state_code = @Scode
        AND a.district_code = @Dcode
        AND (@Talukcode = '0' OR a.taluk_code = @Talukcode)
        AND (@cat = 0 OR a.category_code = @cat)
        AND (@pstatus = 'B' OR a.pgc_status = @pstatus)
        AND a.pgc_date BETWEEN
            CONVERT(SMALLDATETIME, @fdate, 103)
            AND CONVERT(SMALLDATETIME, @tdate, 103)
    ORDER BY
        b.state_name_eng,
        c.district_name_eng,
        d.taluk_name_eng,
        a.pgc_date,
        a.pgc_no;
END;
GO

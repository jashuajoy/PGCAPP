USE [bidarpgc]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF OBJECT_ID(N'dbo.PGCCell_Category_Wise_Grid', N'P') IS NULL
    EXEC(N'CREATE PROCEDURE dbo.PGCCell_Category_Wise_Grid AS BEGIN SET NOCOUNT ON; END');
GO
ALTER PROCEDURE [dbo].[PGCCell_Category_Wise_Grid]
(
 @Scode VARCHAR(2), @Dcode VARCHAR(4), @cat SMALLINT,
 @yr VARCHAR(4), @pstatus VARCHAR(2), @Talukcode VARCHAR(7)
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
  CASE WHEN a.pgc_status='P' THEN CAST(DATEDIFF(DAY,a.PGC_Date,GETDATE()) AS VARCHAR(5)) ELSE '' END AS [Pendency Days],
  CASE WHEN a.pgc_status='P' THEN 'Pending' ELSE 'Closed' END AS [Status]
 FROM dbo.pgc_details a
 INNER JOIN dbo.state_mast b ON a.state_code=b.state_code
 INNER JOIN dbo.district_mast c ON a.state_code=c.state_code AND a.district_code=c.district_code
 INNER JOIN dbo.taluk_mast d ON a.state_code=d.state_code AND a.district_code=d.district_code AND a.taluk_code=d.taluk_code
 INNER JOIN dbo.dept_mast e ON a.action_dept=e.dept_code
 INNER JOIN dbo.office_mast f ON a.state_code=f.state_code AND a.district_code=f.district_code AND a.office_code=f.office_code AND a.action_dept=f.dept_code
 INNER JOIN dbo.category_mast g ON a.category_code=g.category_code
 WHERE a.state_code=@Scode AND a.district_code=@Dcode AND a.category_code=@cat
   AND (@Talukcode='0' OR a.taluk_code=@Talukcode)
   AND (@pstatus='B' OR a.pgc_status=@pstatus)
   AND (@yr='0' OR SUBSTRING(a.pgc_no,6,4)=@yr)
 ORDER BY b.state_name_eng,c.district_name_eng,d.taluk_name_eng,a.pgc_no;
END;
GO

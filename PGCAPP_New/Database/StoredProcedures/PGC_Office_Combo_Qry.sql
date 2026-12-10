USE [bidarpgc]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

IF OBJECT_ID(N'dbo.PGC_Office_Combo_Qry', N'P') IS NULL
    EXEC(N'CREATE PROCEDURE dbo.PGC_Office_Combo_Qry AS BEGIN SET NOCOUNT ON; END');
GO

ALTER PROCEDURE [dbo].[PGC_Office_Combo_Qry]
    @Scode VARCHAR(2),
    @Dcode VARCHAR(4),
    @Dept_Code SMALLINT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT CAST(0 AS SMALLINT) AS office_code,
           CAST(' -- Select Office -- ' AS VARCHAR(150)) AS Office_name_eng
    UNION ALL
    SELECT office_code, office_name_eng
    FROM dbo.office_mast
    WHERE State_code = @Scode
      AND district_code = @Dcode
      AND Dept_code = @Dept_Code
      AND @Dept_Code > 0
    ORDER BY office_code;
END
GO

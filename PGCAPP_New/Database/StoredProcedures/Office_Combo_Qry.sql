USE [bidarpgc]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
ALTER PROCEDURE [dbo].[Office_Combo_Qry]
    @Scode VARCHAR(2),
    @Dcode VARCHAR(4),
    @Dept_Code SMALLINT,
    @Talukcode VARCHAR(7),
    @UserType INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT
    (
        (@UserType = 7 AND @Talukcode IN
            ('1501001', '1501002', '1501003', '1501004', '1501005',
             '1501006', '1501007', '1501008', '1501009'))
        OR
        (@UserType = 8 AND @Talukcode = '0')
    )
        RETURN;

    SELECT CAST(0 AS SMALLINT) AS office_code,
           CAST(' -- Select Office -- ' AS VARCHAR(150)) AS Office_name_eng
    UNION ALL
    SELECT office_code, office_name_eng
    FROM office_mast
    WHERE State_code = @Scode
      AND district_code = @Dcode
      AND Dept_code = @Dept_Code
      AND @Dept_Code > 0
      AND
      (
          (@UserType = 7 AND Taluk_code = @Talukcode)
          OR
          (@UserType = 8 AND @Talukcode = '0')
      )
    ORDER BY office_code;
END
GO

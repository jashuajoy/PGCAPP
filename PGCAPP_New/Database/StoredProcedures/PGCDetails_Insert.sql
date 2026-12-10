USE [bidarpgc]
GO

IF COL_LENGTH('dbo.pgc_details', 'Scheme_ID') IS NULL
BEGIN
    ALTER TABLE dbo.pgc_details ADD Scheme_ID INT NULL;
END
GO

IF COL_LENGTH('dbo.pgc_details', 'Scheme_Issue_ID') IS NULL
BEGIN
    ALTER TABLE dbo.pgc_details ADD Scheme_Issue_ID INT NULL;
END
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [dbo].[PGCDetails_Insert]
(
    @Scode VARCHAR(2),
    @Dcode VARCHAR(4),
    @Tcode VARCHAR(7),
    @HPcode VARCHAR(10),
    @Vcode VARCHAR(13),
    @Ino NVARCHAR(50),
    @PGCname NVARCHAR(100),
    @PGCDate VARCHAR(15),
    @PGCSub NVARCHAR(2500),
    @AppTele VARCHAR(15),
    @Priortycode SMALLINT,
    @TimeBoundDays SMALLINT,
    @ActionDeptcode SMALLINT,
    @Officecode SMALLINT,
    @Categorycode SMALLINT,
    @Sectioncode SMALLINT,
    @Scanned_Image_Path VARCHAR(300),
    @Scanned_Image_Type VARCHAR(50),
    @PGStat VARCHAR(2),
    @Createdby VARCHAR(50),
    @Actdet NVARCHAR(3000),
    @NewNum VARCHAR(14) OUTPUT,
    @Scheme_ID INT = NULL,
    @Scheme_Issue_ID INT = NULL
)
AS
BEGIN
    DECLARE @Dlast VARCHAR(14), @nextnum VARCHAR(14);
    DECLARE @err1 SMALLINT, @err2 SMALLINT;

    SELECT TOP 1 @Dlast = pgc_no
    FROM dbo.pgc_details
    ORDER BY CAST(SUBSTRING(pgc_no, 10, 5) AS INT) DESC;

    SET @nextnum = ISNULL(SUBSTRING(@Dlast, 10, 5), '');
    SET @nextnum =
        CASE
            WHEN @nextnum = '' THEN 'P' + @Dcode + CAST(YEAR(CONVERT(SMALLDATETIME, @PGCDate, 103)) AS VARCHAR(4)) + '00001'
            WHEN CAST(@nextnum AS INT) < 9 THEN 'P' + @Dcode + CAST(YEAR(CONVERT(SMALLDATETIME, @PGCDate, 103)) AS VARCHAR(4)) + '0000' + CAST(CAST(@nextnum AS INT) + 1 AS VARCHAR(1))
            WHEN CAST(@nextnum AS INT) < 99 THEN 'P' + @Dcode + CAST(YEAR(CONVERT(SMALLDATETIME, @PGCDate, 103)) AS VARCHAR(4)) + '000' + CAST(CAST(@nextnum AS INT) + 1 AS VARCHAR(2))
            WHEN CAST(@nextnum AS INT) < 999 THEN 'P' + @Dcode + CAST(YEAR(CONVERT(SMALLDATETIME, @PGCDate, 103)) AS VARCHAR(4)) + '00' + CAST(CAST(@nextnum AS INT) + 1 AS VARCHAR(3))
            WHEN CAST(@nextnum AS INT) < 9999 THEN 'P' + @Dcode + CAST(YEAR(CONVERT(SMALLDATETIME, @PGCDate, 103)) AS VARCHAR(4)) + '0' + CAST(CAST(@nextnum AS INT) + 1 AS VARCHAR(4))
            ELSE 'P' + @Dcode + CAST(YEAR(CONVERT(SMALLDATETIME, @PGCDate, 103)) AS VARCHAR(4)) + CAST(CAST(@nextnum AS INT) + 1 AS VARCHAR(5))
        END;

    DECLARE @ActionLast SMALLINT;

    SELECT TOP 1 @ActionLast = slno
    FROM dbo.action_details
    WHERE pgc_no = @nextnum
    ORDER BY slno DESC;

    BEGIN TRANSACTION;

    INSERT INTO dbo.pgc_details
    (
        state_Code, District_code, Taluk_code, hob_pan_code,
        village_code, pgc_no, inward_no, pgc_name, pgc_Date, psubject,
        appltele, priorty_code, TimeBound_Indays, action_dept, office_code,
        category_code, section_code, Scanned_Image_Path, Scanned_Image_Type,
        pgc_status, created_by, Scheme_ID, Scheme_Issue_ID
    )
    VALUES
    (
        @Scode, @DCode, @TCode, @HPcode,
        @Vcode, @nextnum, @ino, @pgcname, CONVERT(SMALLDATETIME, @pgcdate, 103), @pgcsub,
        @apptele, @priortycode, @TimeBoundDays, @actiondeptcode, @officecode,
        @categorycode, @sectioncode, @Scanned_Image_Path, @Scanned_Image_Type,
        @pgstat, @createdby, @Scheme_ID, @Scheme_Issue_ID
    );

    SET @err1 = @@ERROR;

    INSERT INTO dbo.action_details
    (
        pgc_no, slno, action_date, action_taken,
        scanned_image_path, scanned_image_type, created_by
    )
    VALUES
    (
        @nextnum, ISNULL(@ActionLast, 0) + 1,
        CONVERT(SMALLDATETIME, GETDATE(), 103), @Actdet, '', '', @createdby
    );

    SET @err2 = @@ERROR;

    IF @err1 <> 0 OR @err2 <> 0
    BEGIN
        ROLLBACK TRANSACTION;
    END
    ELSE
    BEGIN
        COMMIT TRANSACTION;
    END;

    SET @NewNum = @nextnum;
END
GO

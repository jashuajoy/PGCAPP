USE [bidarpgc]
GO

IF OBJECT_ID(N'dbo.PGCCell_AbsReport_Rep_Qry', N'P') IS NULL
    EXEC(N'CREATE PROCEDURE dbo.PGCCell_AbsReport_Rep_Qry AS BEGIN SET NOCOUNT ON; END');
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [dbo].[PGCCell_AbsReport_Rep_Qry]
(
    @Scode VARCHAR(2),
    @Dcode VARCHAR(4),
    @yr VARCHAR(4),
    @Talukcode VARCHAR(7)
)
AS
BEGIN
    SET NOCOUNT ON;

    IF @Scode IS NULL OR @Dcode IS NULL
        RETURN;

    IF NULLIF(LTRIM(RTRIM(@Talukcode)), '') IS NULL
        SET @Talukcode = '0';

    DECLARE
        @Sql NVARCHAR(MAX),
        @CategoryCode SMALLINT,
        @CategoryName NVARCHAR(256),
        @ColumnPrefix NVARCHAR(256),
        @NormalizedCategoryName NVARCHAR(256),
        @InvalidCharPosition INT;

    SET @Sql =
        N'SELECT
              COUNT(*) AS TotalAppl,
              d.taluk_name_eng AS talukName';

    /*
       Generate the three measures for every category:
       Total = all grievances in the category
       Solved = grievances with status C
       Pendency = grievances with status P
    */
    DECLARE CategoryCursor CURSOR LOCAL FAST_FORWARD
    FOR
        SELECT category_code, category_name_eng
        FROM dbo.Category_mast
        ORDER BY category_code;

    OPEN CategoryCursor;

    FETCH NEXT FROM CategoryCursor
        INTO @CategoryCode, @CategoryName;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- Normalize the editable category label to letters and digits only.
        -- This handles spaces, periods, hyphens, slashes, commas, tabs and
        -- non-breaking/other whitespace without depending on exact display text.
        SET @NormalizedCategoryName = UPPER(LTRIM(RTRIM(@CategoryName)));

        SET @InvalidCharPosition = PATINDEX(
            N'%[^A-Z0-9]%',
            @NormalizedCategoryName COLLATE Latin1_General_BIN
        );

        WHILE @InvalidCharPosition > 0
        BEGIN
            SET @NormalizedCategoryName = STUFF(
                @NormalizedCategoryName,
                @InvalidCharPosition,
                1,
                N''
            );

            SET @InvalidCharPosition = PATINDEX(
                N'%[^A-Z0-9]%',
                @NormalizedCategoryName COLLATE Latin1_General_BIN
            );
        END;

        -- Translate normalized category names to the fixed report field names.
        -- DCPriorty is intentionally retained for compatibility with the
        -- existing typed DataSet and RDLC definitions in this application.
        SET @ColumnPrefix = REPLACE(LTRIM(RTRIM(@CategoryName)), N' ', N'');

        IF @NormalizedCategoryName = N'GOVERNMENT'
            SET @ColumnPrefix = N'Government';
        ELSE IF @NormalizedCategoryName = N'DCOFFICE'
            SET @ColumnPrefix = N'DCOffice';
        ELSE IF @NormalizedCategoryName = N'WATSAPP'
            SET @ColumnPrefix = N'WatsApp';
        -- DC Priority is not configured in dbo.Category_Mast; keep its old mapping disabled.
        -- ELSE IF @NormalizedCategoryName LIKE N'DCPRIOR%'
        --     SET @ColumnPrefix = N'DCPriorty';
        ELSE IF @NormalizedCategoryName = N'JANASPANDANA'
            SET @ColumnPrefix = N'Janaspandana';
        ELSE IF @NormalizedCategoryName = N'PGC'
            SET @ColumnPrefix = N'PGC';
        ELSE IF @NormalizedCategoryName = N'PHONEINPROGRAMME'
            SET @ColumnPrefix = N'PhoneinProgramme';
        ELSE IF @NormalizedCategoryName = N'NEWSPAPER'
            SET @ColumnPrefix = N'NewsPaper';
        ELSE IF @NormalizedCategoryName = N'BYPUBLIC'
            SET @ColumnPrefix = N'ByPublic';

        SET @Sql = @Sql +
            N',
              SUM(CASE
                      WHEN a.category_code = ' +
                      CONVERT(NVARCHAR(10), @CategoryCode) +
                      N' AND a.pgc_status = ''C'' THEN 1
                      ELSE 0
                  END) AS ' + QUOTENAME(@ColumnPrefix + N'Solved') +

            N',
              SUM(CASE
                      WHEN a.category_code = ' +
                      CONVERT(NVARCHAR(10), @CategoryCode) +
                      N' AND a.pgc_status = ''P'' THEN 1
                      ELSE 0
                  END) AS ' + QUOTENAME(@ColumnPrefix + N'Pendency') +

            N',
              SUM(CASE
                      WHEN a.category_code = ' +
                      CONVERT(NVARCHAR(10), @CategoryCode) +
                      N' THEN 1
                      ELSE 0
                  END) AS ' + QUOTENAME(@ColumnPrefix + N'Total');

        FETCH NEXT FROM CategoryCursor
            INTO @CategoryCode, @CategoryName;
    END;

    CLOSE CategoryCursor;
    DEALLOCATE CategoryCursor;

    IF @Sql =
        N'SELECT
              COUNT(*) AS TotalAppl,
              b.dept_name_eng + CHAR(10) + CHAR(13) +
                  c.office_name_eng AS officeName'
    BEGIN
        RAISERROR(
            'Category_mast does not contain any categories for the abstract report.',
            16,
            1
        );
        RETURN;
    END;

    /*
       Keep the result schema stable even if one expected category has not
       been configured in Category_mast. A missing category has no category
       code to aggregate, so its three report measures are returned as zero.
    */
    DECLARE @RequiredAliases TABLE
    (
        AliasName SYSNAME NOT NULL PRIMARY KEY
    );

    INSERT INTO @RequiredAliases (AliasName)
    VALUES
        (N'GovernmentTotal'), (N'GovernmentSolved'), (N'GovernmentPendency'),
        (N'DCOfficeTotal'), (N'DCOfficeSolved'), (N'DCOfficePendency'),
        (N'WatsAppTotal'), (N'WatsAppSolved'), (N'WatsAppPendency'),
        -- DC Priority is not configured in dbo.Category_Mast.
        -- (N'DCPriortyTotal'), (N'DCPriortySolved'), (N'DCPriortyPendency'),
        (N'JanaspandanaTotal'), (N'JanaspandanaSolved'), (N'JanaspandanaPendency'),
        (N'PGCTotal'), (N'PGCSolved'), (N'PGCPendency'),
        (N'PhoneinProgrammeTotal'), (N'PhoneinProgrammeSolved'), (N'PhoneinProgrammePendency'),
        (N'NewsPaperTotal'), (N'NewsPaperSolved'), (N'NewsPaperPendency'),
        (N'ByPublicTotal'), (N'ByPublicSolved'), (N'ByPublicPendency');

    DECLARE @RequiredAlias SYSNAME;

    DECLARE RequiredAliasCursor CURSOR LOCAL FAST_FORWARD
    FOR
        SELECT AliasName
        FROM @RequiredAliases
        ORDER BY AliasName;

    OPEN RequiredAliasCursor;

    FETCH NEXT FROM RequiredAliasCursor INTO @RequiredAlias;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        IF CHARINDEX(QUOTENAME(@RequiredAlias), @Sql) = 0
        BEGIN
            SET @Sql = @Sql +
                N', CAST(0 AS BIGINT) AS ' + QUOTENAME(@RequiredAlias);
        END;

        FETCH NEXT FROM RequiredAliasCursor INTO @RequiredAlias;
    END;

    CLOSE RequiredAliasCursor;
    DEALLOCATE RequiredAliasCursor;

    SET @Sql = @Sql +
        N',
              @Scode AS SCode,
              @Dcode AS DCode,
              @yr AS YCode
          FROM dbo.pgc_Details a
          INNER JOIN dbo.taluk_mast d
              ON a.state_code = d.state_code
             AND a.district_code = d.district_code
             AND a.taluk_code = d.taluk_code
          WHERE a.state_code = @Scode
            AND a.district_code = @Dcode
            AND (
                    @Talukcode = ''0''
                    OR a.taluk_code = @Talukcode
                )
            AND (
                    @yr = ''0''
                    OR SUBSTRING(a.pgc_no, 6, 4) = @yr
                )
          GROUP BY
              a.taluk_code,
              d.taluk_name_eng
          ORDER BY
              d.taluk_name_eng,
              a.taluk_code;';

    EXEC sp_executesql
        @Sql,
        N'@Scode VARCHAR(2),
          @Dcode VARCHAR(4),
          @yr VARCHAR(4),
          @Talukcode VARCHAR(7)',
        @Scode = @Scode,
        @Dcode = @Dcode,
        @yr = @yr,
        @Talukcode = @Talukcode;
END;
GO

/*
    Abstract report redesign
    ------------------------
    Replaces the Temp_AbsReport_Table-based retrieval procedure with a direct
    aggregation from dbo.pgc_Details.

    Parameters are supplied from the authenticated user's session:
      @Deptcode = Session["Deptcode"]
      @Offcode  = Session["Offcode"]

    The result retains the category field names expected by AbsReport.aspx.cs.
*/

ALTER PROCEDURE [dbo].[AbsReport_Rep_Qry]
(
    @Scode VARCHAR(2),
    @Dcode VARCHAR(4),
    @yr VARCHAR(4),
    @Deptcode SMALLINT,
    @Offcode SMALLINT
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE
        @Sql NVARCHAR(MAX),
        @CategoryCode SMALLINT,
        @CategoryName NVARCHAR(256),
        @ColumnPrefix NVARCHAR(256);

    SET @Sql =
        N'SELECT
              COUNT(*) AS TotalAppl,
              b.dept_name_eng + CHAR(10) + CHAR(13) +
                  c.office_name_eng AS officeName';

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
        -- Match the stable field names expected by AbsReport.aspx.cs.
        -- Category_mast stores display names such as 'DC Office'; the report
        -- contract uses the compact alias 'DCOffice'.
        SET @ColumnPrefix =
            REPLACE(
                REPLACE(
                    REPLACE(
                        REPLACE(LTRIM(RTRIM(@CategoryName)), N' ', N''),
                        NCHAR(9), N''
                    ),
                    NCHAR(10), N''
                ),
                NCHAR(13), N''
            );

        -- Keep the legacy report field spelling used by AbsReport_DataSet.xsd
        -- and AbsReport.rdlc, while accepting either category-master spelling.
        IF UPPER(@ColumnPrefix) IN (N'DCPRIORITY', N'DCPRIORTY')
            SET @ColumnPrefix = N'DCPriorty';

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

    SET @Sql = @Sql +
        N',
              @Scode AS SCode,
              @Dcode AS DCode,
              @yr AS YCode
          FROM dbo.pgc_Details a
          INNER JOIN dbo.dept_mast b
              ON a.action_dept = b.dept_code
          INNER JOIN dbo.office_mast c
              ON a.action_dept = c.dept_code
             AND a.office_code = c.office_code
             AND a.state_code = c.state_code
             AND a.district_code = c.district_code
          WHERE a.state_code = @Scode
            AND a.district_code = @Dcode
            AND a.action_dept = @Deptcode
            AND a.office_code = @Offcode
            AND (
                    @yr = ''0''
                    OR SUBSTRING(a.pgc_no, 6, 4) = @yr
                )
          GROUP BY
              a.action_dept,
              a.office_code,
              b.dept_name_eng,
              c.office_name_eng
          ORDER BY
              a.action_dept,
              a.office_code;';

    EXEC sp_executesql
        @Sql,
        N'@Scode VARCHAR(2),
          @Dcode VARCHAR(4),
          @yr VARCHAR(4),
          @Deptcode SMALLINT,
          @Offcode SMALLINT',
        @Scode = @Scode,
        @Dcode = @Dcode,
        @yr = @yr,
        @Deptcode = @Deptcode,
        @Offcode = @Offcode;
END;
GO

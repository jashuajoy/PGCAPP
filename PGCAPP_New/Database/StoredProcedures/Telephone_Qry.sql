USE [bidarpgc]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [dbo].[Telephone_Qry]
    @Scode AS VARCHAR(2),
    @Dcode AS VARCHAR(4),
    @Talukcode AS VARCHAR(7) = '0'
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        f.dept_name_eng,
        f.office_name_eng,
        f.login_id,
        f.officer_name,
        f.officer_mobile
    FROM
    (
        SELECT
            d.dept_code,
            d.dept_name_eng,
            d.office_name_eng,
            e.login_id,
            e.officer_name,
            e.officer_mobile
        FROM
        (
            SELECT
                b.state_code,
                b.district_code,
                b.taluk_code,
                a.dept_code,
                a.dept_name_eng,
                b.office_code,
                b.office_name_eng
            FROM dept_mast AS a
            INNER JOIN office_mast AS b
                ON a.dept_code = b.dept_code
            WHERE b.district_code = @Dcode
              AND (@Talukcode = '0' OR b.Taluk_code = @Talukcode)
        ) AS d
        LEFT JOIN logins AS e
            ON d.dept_code = e.dept_code
           AND d.office_code = e.office_code
           AND d.district_code = e.district_code
           AND e.state_code = @Scode
           AND e.district_code = @Dcode
    ) AS f
    WHERE f.dept_code <> 1
    ORDER BY f.dept_name_eng, f.office_name_eng;
END
GO

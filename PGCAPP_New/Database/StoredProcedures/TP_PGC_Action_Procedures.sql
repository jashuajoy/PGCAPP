USE [bidarpgc]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* TP-only pending grievance list.
   Scope is state + district + department + the logged-in user's taluka.
   This procedure does not depend on the TP user's Office_code. */
CREATE OR ALTER PROCEDURE dbo.TP_Officer_PGCPendency_Grid
(
    @Scode      VARCHAR(2),
    @Dcode      VARCHAR(4),
    @Deptcode   SMALLINT,
    @Talukcode  VARCHAR(7)
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        a.pgc_no,
        ISNULL(b.priorty_name_eng, 'Not Assigned') AS priorty_name_eng,
        DATEDIFF(DAY, a.PGC_Date, GETDATE()) AS PendingDays,
        a.scanned_image_Path,
        a.Scanned_image_Type
    FROM dbo.pgc_details AS a
    LEFT JOIN dbo.priorty_mast AS b
        ON a.priorty_code = b.priorty_code
    WHERE a.state_code = @Scode
      AND a.district_code = @Dcode
      AND a.action_dept = @Deptcode
      AND a.Taluk_code = @Talukcode
      AND a.pgc_status = 'P'
      AND SUBSTRING(a.pgc_no, 1, 1) = 'P';
END;
GO

/* TP-only action history.
   The supplied PGC number is not sufficient by itself: the grievance is
   joined back to pgc_details and the same taluka boundary is enforced. */
CREATE OR ALTER PROCEDURE dbo.TP_Officer_ActionTaken_Grid
(
    @Pgcno      VARCHAR(14),
    @Scode      VARCHAR(2),
    @Dcode      VARCHAR(4),
    @Deptcode   SMALLINT,
    @Talukcode  VARCHAR(7)
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        a.pgc_no AS PGC_No,
        a.slno AS SLNo,
        a.action_taken AS Action_taken,
        a.scanned_image_path AS scanned_image_Path,
        a.scanned_image_type AS scanned_image_Type
    FROM dbo.action_details AS a
    INNER JOIN dbo.pgc_details AS p
        ON p.pgc_no = a.pgc_no
    WHERE a.pgc_no = @Pgcno
      AND p.state_code = @Scode
      AND p.district_code = @Dcode
      AND p.action_dept = @Deptcode
      AND p.Taluk_code = @Talukcode
    ORDER BY a.slno;
END;
GO

/* TP-only action insert/update.
   Revalidates assignment and pending status in the database transaction,
   so a forged hidden field or stale page cannot cross the taluka boundary. */
CREATE OR ALTER PROCEDURE dbo.TP_PGCActionDetails_Insert
(
    @Scode                VARCHAR(2),
    @Dcode                VARCHAR(4),
    @Deptcode             SMALLINT,
    @Talukcode            VARCHAR(7),
    @Pgcno                NVARCHAR(14),
    @Actdet               NVARCHAR(3000),
    @Scanned_Image_Path   VARCHAR(300),
    @Scanned_Image_Type   VARCHAR(50),
    @PGstat               VARCHAR(2),
    @Createdby            VARCHAR(50)
)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF @PGstat IS NULL OR @PGstat NOT IN ('C', 'P')
    BEGIN
        RAISERROR('Invalid grievance status.', 16, 1);
        RETURN;
    END;

    DECLARE @ActionLast SMALLINT;

    BEGIN TRY
        BEGIN TRANSACTION;

        IF NOT EXISTS
        (
            SELECT 1
            FROM dbo.pgc_details WITH (UPDLOCK, HOLDLOCK)
            WHERE pgc_no = @Pgcno
              AND state_code = @Scode
              AND district_code = @Dcode
              AND action_dept = @Deptcode
              AND Taluk_code = @Talukcode
              AND pgc_status = 'P'
              AND SUBSTRING(pgc_no, 1, 1) = 'P'
        )
        BEGIN
            RAISERROR('The grievance is not pending in the logged-in taluka.', 16, 1);
        END;

        SELECT @ActionLast = ISNULL(MAX(slno), 0)
        FROM dbo.action_details WITH (UPDLOCK, HOLDLOCK)
        WHERE pgc_no = @Pgcno;

        INSERT INTO dbo.action_details
        (
            pgc_no,
            slno,
            action_date,
            action_taken,
            scanned_image_path,
            scanned_image_type,
            created_by
        )
        VALUES
        (
            @Pgcno,
            ISNULL(@ActionLast, 0) + 1,
            CONVERT(SMALLDATETIME, GETDATE(), 103),
            @Actdet,
            @Scanned_Image_Path,
            @Scanned_Image_Type,
            @Createdby
        );

        UPDATE dbo.pgc_details
        SET pgc_status = @PGstat,
            closed_date = CASE
                WHEN @PGstat = 'C' THEN CONVERT(SMALLDATETIME, GETDATE(), 103)
                ELSE closed_date
            END
        WHERE pgc_no = @Pgcno
          AND state_code = @Scode
          AND district_code = @Dcode
          AND action_dept = @Deptcode
          AND Taluk_code = @Talukcode
          AND pgc_status = 'P';

        IF @@ROWCOUNT <> 1
        BEGIN
            RAISERROR('The grievance is no longer pending in the logged-in taluka.', 16, 1);
        END;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;
GO

-- Add Primary Keys to Fact Tables
BEGIN
    IF (
        SELECT CONSTRAINT_NAME
        FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS 
        WHERE Table_Name = 'FactBoardFinances'
            AND CONSTRAINT_TYPE = 'Primary Key') IS NOT NULL
        BEGIN
            ALTER TABLE dbo.FactBoardFinances
            DROP CONSTRAINT pk_fact_board_finances
        END

    ALTER TABLE dbo.FactBoardFinances
    ADD CONSTRAINT pk_fact_board_finances PRIMARY KEY (municipality, financial_year)
END

BEGIN
    IF (
        SELECT CONSTRAINT_NAME
        FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS 
        WHERE Table_Name = 'FactBoardOutputs'
            AND CONSTRAINT_TYPE = 'Primary Key') IS NOT NULL
        BEGIN
            ALTER TABLE dbo.FactBoardOutputs
            DROP CONSTRAINT pk_fact_board_outputs
        END

    ALTER TABLE dbo.FactBoardOutputs
    ADD CONSTRAINT pk_fact_board_outputs PRIMARY KEY (municipality, output_date)
END

BEGIN
    IF (
        SELECT CONSTRAINT_NAME
        FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS 
        WHERE Table_Name = 'FactSysFinances'
            AND CONSTRAINT_TYPE = 'Primary Key') IS NOT NULL
        BEGIN
            ALTER TABLE dbo.FactSysFinances
            DROP CONSTRAINT pk_fact_sys_finances
        END

    ALTER TABLE dbo.FactSysFinances
    ADD CONSTRAINT pk_fact_sys_finances PRIMARY KEY (system_code, financial_year)
END

BEGIN
    IF (
        SELECT CONSTRAINT_NAME
        FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS 
        WHERE Table_Name = 'FactSysOutputs'
            AND CONSTRAINT_TYPE = 'Primary Key') IS NOT NULL
        BEGIN
            ALTER TABLE dbo.FactSysOutputs
            DROP CONSTRAINT pk_fact_sys_outputs
        END

    ALTER TABLE dbo.FactSysOutputs
    ADD CONSTRAINT pk_fact_sys_outputs PRIMARY KEY (system_code, output_date)
END

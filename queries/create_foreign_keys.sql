--Add Foreign Keys to Fact Tables

--Add to Board Finances
IF EXISTS (
    SELECT 1 
    FROM sys.foreign_keys 
    WHERE name = 'fk_board_finance_municipality' 
        AND parent_object_id = OBJECT_ID('dbo.FactBoardFinances')
    )
    ALTER TABLE dbo.FactBoardFinances
    DROP CONSTRAINT fk_board_finance_municipality

BEGIN
    ALTER TABLE dbo.FactBoardFinances
    ADD CONSTRAINT fk_board_finance_municipality FOREIGN KEY (municipality)
    REFERENCES dbo.DimBoard(board_name)
END;

IF EXISTS (
    SELECT 1 
    FROM sys.foreign_keys 
    WHERE name = 'fk_board_finance_date' 
        AND parent_object_id = OBJECT_ID('dbo.FactBoardFinances')
)
    ALTER TABLE dbo.FactBoardFinances
    DROP CONSTRAINT fk_board_finance_date

BEGIN
    ALTER TABLE dbo.FactBoardFinances
    ADD CONSTRAINT fk_board_finance_date 
    FOREIGN KEY (financial_year) REFERENCES dbo.DimDate(full_date)
END;

--Add to System Finances
IF EXISTS (
    SELECT 1 
    FROM sys.foreign_keys 
    WHERE name = 'fk_system_finance_code' 
        AND parent_object_id = OBJECT_ID('dbo.FactSysFinances')
)
    ALTER TABLE dbo.FactSysFinances
    DROP CONSTRAINT fk_system_finance_code

BEGIN
    ALTER TABLE dbo.FactSysFinances
    ADD CONSTRAINT fk_system_finance_code 
    FOREIGN KEY (system_code) REFERENCES dbo.DimSystem(system_code)
END;

IF EXISTS (
    SELECT 1 
    FROM sys.foreign_keys 
    WHERE name = 'fk_system_finance_date' 
        AND parent_object_id = OBJECT_ID('dbo.FactSysFinances')
)
    ALTER TABLE dbo.FactSysFinances
    DROP CONSTRAINT fk_system_finance_date

BEGIN
    ALTER TABLE dbo.FactSysFinances
    ADD CONSTRAINT fk_system_finance_date 
    FOREIGN KEY (financial_year) REFERENCES dbo.DimDate(full_date)
END;



--Add to Board Outputs
IF EXISTS (
    SELECT 1 
    FROM sys.foreign_keys 
    WHERE name = 'fk_board_output_municipality' 
        AND parent_object_id = OBJECT_ID('dbo.FactBoardOutputs')
    )
    ALTER TABLE dbo.FactBoardOutputs
    DROP CONSTRAINT fk_board_output_municipality

BEGIN
    ALTER TABLE dbo.FactBoardOutputs
    ADD CONSTRAINT fk_board_output_municipality 
    FOREIGN KEY (municipality) REFERENCES dbo.DimBoard(board_name)
END;

IF EXISTS (
    SELECT 1 
    FROM sys.foreign_keys 
    WHERE name = 'fk_board_output_date' 
        AND parent_object_id = OBJECT_ID('dbo.FactBoardOutputs')
)
    ALTER TABLE dbo.FactBoardOutputs
    DROP CONSTRAINT fk_board_output_date

BEGIN
    ALTER TABLE dbo.FactBoardOutputs
    ADD CONSTRAINT fk_board_output_date 
    FOREIGN KEY (output_date) REFERENCES dbo.DimDate(full_date)
END;

IF EXISTS (
    SELECT 1 
    FROM sys.foreign_keys 
    WHERE name = 'fk_board_output_system' 
        AND parent_object_id = OBJECT_ID('dbo.FactBoardOutputs')
)
    ALTER TABLE dbo.FactBoardOutputs
    DROP CONSTRAINT fk_board_output_system

BEGIN
    ALTER TABLE dbo.FactBoardOutputs
    ADD CONSTRAINT fk_board_output_system 
    FOREIGN KEY (system_code) REFERENCES dbo.DimSystem(system_code)
END;

--Add to System Outputs
IF EXISTS (
    SELECT 1 
    FROM sys.foreign_keys 
    WHERE name = 'fk_system_output_code' 
        AND parent_object_id = OBJECT_ID('dbo.FactSysOutputs')
)
    ALTER TABLE dbo.FactSysOutputs
    DROP CONSTRAINT fk_system_output_code

BEGIN
    ALTER TABLE dbo.FactSysOutputs
    ADD CONSTRAINT fk_system_output_code 
    FOREIGN KEY (system_code) REFERENCES dbo.DimSystem(system_code)
END;

IF EXISTS (
    SELECT 1 
    FROM sys.foreign_keys 
    WHERE name = 'fk_system_output_date' 
        AND parent_object_id = OBJECT_ID('dbo.FactSysOutputs')
)
    ALTER TABLE dbo.FactSysOutputs
    DROP CONSTRAINT fk_system_output_date

BEGIN
    ALTER TABLE dbo.FactSysOutputs
    ADD CONSTRAINT fk_system_output_date 
    FOREIGN KEY (output_date) REFERENCES dbo.DimDate(full_date)
END;


--Book Transactions
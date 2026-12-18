--Add Foreign Keys to Fact Tables

--Add to Board Finances
ALTER TABLE dbo.FactBoardFinances
DROP CONSTRAINT IF EXISTS fk_board_finance_municipality;

ALTER TABLE dbo.FactBoardFinances
ADD CONSTRAINT fk_board_finance_municipality FOREIGN KEY(municipality)
REFERENCES dbo.DimBoard(board_name);



ALTER TABLE dbo.FactBoardFinances
DROP CONSTRAINT IF EXISTS fk_board_finance_date;
/*
ALTER TABLE dbo.FactBoardFinances
ADD CONSTRAINT fk_board_finance_date FOREIGN KEY(financial_year)
REFERENCES dbo.DimDate(full_date);
*/
--Add to System Finances

ALTER TABLE dbo.FactSysFinances
DROP CONSTRAINT IF EXISTS fk_system_finance_code;

ALTER TABLE dbo.FactSysFinances
ADD CONSTRAINT fk_system_finance_code FOREIGN KEY(system_code)
REFERENCES dbo.DimSystem(system_code);



ALTER TABLE dbo.FactSysFinances
DROP CONSTRAINT IF EXISTS fk_system_finance_date;

/*
ALTER TABLE dbo.FactSysFinances
ADD CONSTRAINT fk_system_finance_date FOREIGN KEY(financial_year)
REFERENCES dbo.DimDate(full_date);
*/

--Add to Board Outputs

ALTER TABLE dbo.FactBoardOutputs
DROP CONSTRAINT IF EXISTS fk_board_output_municipality;

ALTER TABLE dbo.FactBoardOutputs
ADD CONSTRAINT fk_board_output_municipality FOREIGN KEY(municipality)
REFERENCES dbo.DimBoard(board_name);



ALTER TABLE dbo.FactBoardOutputs
DROP CONSTRAINT IF EXISTS fk_board_output_date;

/*
ALTER TABLE dbo.FactBoardOutputs
ADD CONSTRAINT fk_board_output_date FOREIGN KEY(output_date)
REFERENCES dbo.DimDate(full_date);
*/


ALTER TABLE dbo.FactBoardOutputs
DROP CONSTRAINT IF EXISTS fk_system_finance_code;

ALTER TABLE dbo.FactBoardOutputs
ADD CONSTRAINT fk_system_finance_code FOREIGN KEY(system_code)
REFERENCES dbo.DimSystem(system_code);

--Add to System Outputs
ALTER TABLE dbo.FactSysOutputs
DROP CONSTRAINT IF EXISTS fk_system_finance_code;

ALTER TABLE dbo.FactSysOutputs
ADD CONSTRAINT fk_system_finance_code FOREIGN KEY(system_code)
REFERENCES dbo.DimSystem(system_code);



ALTER TABLE dbo.FactSysOutputs
DROP CONSTRAINT IF EXISTS fk_system_output_date;

/*
ALTER TABLE dbo.FactSysOutputs
ADD CONSTRAINT fk_system_output_date FOREIGN KEY(output_date)
REFERENCES dbo.DimDate(full_date);
*/

--Book Transactions

-- Add Primary Keys to Fact Tables
ALTER TABLE dbo.FactBoardFinances
DROP CONSTRAINT IF EXISTS pk_fact_board_finances;

ALTER TABLE dbo.FactBoardFinances
ADD CONSTRAINT pk_fact_board_finances
PRIMARY KEY (municipality, financial_year);



ALTER TABLE dbo.FactBoardOutputs
DROP CONSTRAINT IF EXISTS pk_fact_board_outputs;

ALTER TABLE dbo.FactBoardOutputs
ADD CONSTRAINT pk_fact_board_outputs
PRIMARY KEY (municipality, output_date);



ALTER TABLE dbo.FactSysFinances
DROP CONSTRAINT IF EXISTS pk_fact_sys_finances;

ALTER TABLE dbo.FactSysFinances
ADD CONSTRAINT pk_fact_sys_finances
PRIMARY KEY (system_code, financial_year);



ALTER TABLE dbo.FactSysOutputs
DROP CONSTRAINT IF EXISTS pk_fact_sys_outputs;

ALTER TABLE dbo.FactSysOutputs
ADD CONSTRAINT pk_fact_sys_outputs
PRIMARY KEY (system_code, output_date);
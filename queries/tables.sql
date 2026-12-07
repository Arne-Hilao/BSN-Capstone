--Create tables
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'DimBooks')
BEGIN
CREATE TABLE dbo.DimBooks(

);
END

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'DimSystem')
BEGIN
CREATE TABLE dbo.DimSystem(

);
END

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'DimBoard')
BEGIN
CREATE TABLE dbo.DimBoard(

);
END

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'DimDate')
BEGIN
CREATE TABLE dbo.DimDate(

);
END

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'FactBookTransactions')
BEGIN
CREATE TABLE dbo.FactBookTransactions(

);
END

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'FactBoardFinances')
BEGIN
CREATE TABLE dbo.FactBoardFinances(

);
END

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'FactBoardOutputs')
BEGIN
CREATE TABLE dbo.FactBoardOutputs(

);
END

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'FactBookTransactions')
BEGIN
CREATE TABLE dbo.FactBookTransactions(

);
END

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'FactSysOutputs')
BEGIN
CREATE TABLE dbo.FactSysOutputs(

);
END



-- Add foreign key references
BULK INSERT dbo.FactBoardOutputs
FROM '2019BoardOutputs.csv'
    WITH(
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );

BULK INSERT dbo.FactBoardOutputs
FROM '2020BoardOutputs.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );

BULK INSERT dbo.FactBoardOutputs
FROM '2021BoardOutputs.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );

BULK INSERT dbo.FactBoardOutputs
FROM '2022BoardOutputs.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );



BULK INSERT dbo.FactBoardFinances
FROM '2019BoardFinances.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );

BULK INSERT dbo.FactBoardFinances
FROM '2020BoardFinances.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );

BULK INSERT dbo.FactBoardFinances
FROM '2021BoardFinances.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );

BULK INSERT dbo.FactBoardFinances
FROM '2022BoardFinances.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );



BULK INSERT dbo.FactSysOutputs
FROM '2019SystemOutputs.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );

BULK INSERT dbo.FactSysOutputs
FROM '2020SystemOutputs.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );

BULK INSERT dbo.FactSysOutputs
FROM '2021SystemOutputs.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );

BULK INSERT dbo.FactSysOutputs
FROM '2022SystemOutputs.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );



BULK INSERT dbo.FactSysFinances
FROM '2019SystemFinances.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );

BULK INSERT dbo.FactSysFinances
FROM '2020SystemFinances.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );

BULK INSERT dbo.FactSysFinances
FROM '2021SystemFinances.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );

BULK INSERT dbo.FactSysFinances
FROM '2022SystemFinances.csv'
    WITH (
        DATA_SOURCE = 'CleanedFiles',
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0a'
    );
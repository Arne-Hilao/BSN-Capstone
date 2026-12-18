COPY dbo.DimBoard
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\prep_csv\boards.csv'
    WITH (FORMAT csv, HEADER);

COPY dbo.DimSystem
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\prep_csv\systems.csv'
    WITH (FORMAT csv, HEADER);


COPY dbo.FactBoardOutputs
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2019BoardOutputs.csv'
    WITH(FORMAT csv, HEADER);

COPY dbo.FactBoardOutputs
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2020BoardOutputs.csv'
    WITH(FORMAT csv, HEADER);

COPY dbo.FactBoardOutputs
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2021BoardOutputs.csv'
    WITH(FORMAT csv, HEADER);

COPY dbo.FactBoardOutputs
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2022BoardOutputs.csv'
    WITH(FORMAT csv, HEADER);



COPY dbo.FactBoardFinances
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2019BoardFinances.csv'
    WITH(FORMAT csv, HEADER);

COPY dbo.FactBoardFinances
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2020BoardFinances.csv'
    WITH(FORMAT csv, HEADER);

COPY dbo.FactBoardFinances
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2021BoardFinances.csv'
    WITH(FORMAT csv, HEADER);

COPY dbo.FactBoardFinances
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2022BoardFinances.csv'
    WITH(FORMAT csv, HEADER);



COPY dbo.FactSysOutputs
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2019SystemOutputs.csv'
    WITH(FORMAT csv, HEADER);

COPY dbo.FactSysOutputs
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2020SystemOutputs.csv'
    WITH(FORMAT csv, HEADER);

COPY dbo.FactSysOutputs
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2021SystemOutputs.csv'
    WITH(FORMAT csv, HEADER);

COPY dbo.FactSysOutputs
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2022SystemOutputs.csv'
    WITH(FORMAT csv, HEADER);



COPY dbo.FactSysFinances
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2019SystemFinances.csv'
    WITH(FORMAT csv, HEADER);

COPY dbo.FactSysFinances
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2020SystemFinances.csv'
    WITH(FORMAT csv, HEADER);

COPY dbo.FactSysFinances
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2021SystemFinances.csv'
    WITH(FORMAT csv, HEADER);

COPY dbo.FactSysFinances
FROM 'C:\Users\ME\Documents\CPSC\BSN-Capstone\raw_csv\2022SystemFinances.csv'
    WITH(FORMAT csv, HEADER);
IF NOT EXISTS (
    SELECT 1
    FROM sys.database_scoped_credentials
    WHERE name = 'BlobAccess'
)
BEGIN
CREATE DATABASE SCOPED CREDENTIAL BlobAccess
    WITH IDENTITY = 'SHARED ACCESS SIGNATURE',
        SECRET = '???';
END

IF NOT EXISTS (
    SELECT 1
    FROM sys.external_data_sources
    WHERE name = 'CleanedFiles'
)
BEGIN
CREATE EXTERNAL DATA SOURCE CleanedFiles
    WITH (
        TYPE = BLOB_STORAGE,
        LOCATION = 'https://accdsfiles.blob.core.windows.net/cleaned',
        CREDENTIAL = BlobAccess
    );
END

IF NOT EXISTS (
    SELECT 1
    FROM sys.external_data_sources
    WHERE name = 'FormatFiles'
)
BEGIN
CREATE EXTERNAL DATA SOURCE FormattingFiles
    WITH (
        TYPE = BLOB_STORAGE,
        LOCATION = 'https://accdsfiles.blob.core.windows.net/formatting',
        CREDENTIAL = BlobAccess
    );
END


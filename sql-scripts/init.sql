-- Inicialização do banco de dados ServiceControl
USE master;
GO

-- Criar database se não existir
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'ServiceControlDb')
BEGIN
    CREATE DATABASE ServiceControlDb;
    PRINT 'Database ServiceControlDb criado com sucesso!';
END
ELSE
BEGIN
    PRINT 'Database ServiceControlDb já existe.';
END
GO

USE ServiceControlDb;
GO

-- Criar tabela WorkRecords se não existir
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='WorkRecords' AND xtype='U')
BEGIN
    CREATE TABLE [dbo].[WorkRecords] (
        [Id] UNIQUEIDENTIFIER NOT NULL PRIMARY KEY,
        [ExecutedService] NVARCHAR(200) NOT NULL,
        [Date] DATETIME2 NOT NULL,
        [Responsible] NVARCHAR(100) NOT NULL,
        [City] NVARCHAR(100) NOT NULL,
        [ProcessingTime] INT NOT NULL,
        -- WeatherData properties
        [Description] NVARCHAR(100) NULL,
        [Humidity] INT NULL,
        [Pressure] INT NULL,
        [Timestamp] DATETIME2 NULL,
        -- Temperature properties
        [Temperature] DECIMAL(5,2) NULL,
        [WeatherCondition] INT NULL,
        -- Audit fields
        [CreatedAt] DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
        [UpdatedAt] DATETIME2 NULL
    );
    
    -- Criar índices para performance
    CREATE INDEX IX_WorkRecords_Date ON [dbo].[WorkRecords] ([Date]);
    CREATE INDEX IX_WorkRecords_City ON [dbo].[WorkRecords] ([City]);
    CREATE INDEX IX_WorkRecords_ProcessingTime ON [dbo].[WorkRecords] ([ProcessingTime]);
    
    PRINT 'Tabela WorkRecords criada com sucesso com índices!';
END
ELSE
BEGIN
    PRINT 'Tabela WorkRecords já existe.';
END
GO

-- Inserir dados de exemplo para teste
IF NOT EXISTS (SELECT TOP 1 * FROM [dbo].[WorkRecords])
BEGIN
    INSERT INTO [dbo].[WorkRecords] (
        [Id], [ExecutedService], [Date], [Responsible], [City], 
        [ProcessingTime], [Description], [Humidity], [Pressure], 
        [Temperature], [WeatherCondition]
    ) VALUES (
        NEWID(), 
        'Pavimentação Inicial', 
        GETUTCDATE(), 
        'Sistema Automatizado', 
        'São Paulo',
        DATEDIFF(SECOND, '1970-01-01', GETUTCDATE()),
        'Tempo limpo',
        65,
        1013,
        22.5,
        1
    );
    
    PRINT 'Dados de exemplo inseridos!';
END
GO

PRINT 'Inicialização do banco ServiceControl concluída!';
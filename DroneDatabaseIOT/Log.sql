CREATE TABLE [dbo].[Log]
(
	[LogId] INT NOT NULL PRIMARY KEY, 
    [Timestamp] DATETIME2 NOT NULL, 
    [CaptureId] INT NULL, 
    [DeviceId] INT NULL, 
    [KnownId] INT NULL, 
    CONSTRAINT [FK_Log_ToCapture] FOREIGN KEY ([CaptureId]) REFERENCES [Capture]([CaptureId]) ,
    CONSTRAINT [FK_Log_ToDevice] FOREIGN KEY ([DeviceId]) REFERENCES [Device]([DeviceId]) ,
    CONSTRAINT [FK_Log_ToKnown] FOREIGN KEY ([KnownId]) REFERENCES [Known]([KnownId]) 
)

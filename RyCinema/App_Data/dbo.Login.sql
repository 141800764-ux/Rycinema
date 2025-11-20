CREATE TABLE [dbo].[Login] (
    [Id]       INT           NOT NULL,
    [Name]     VARCHAR (50)  NULL,
    [Surname]  VARCHAR (50)  NULL,
    [Email]    VARCHAR (MAX) NULL,
    [Password] VARCHAR (MAX) NULL,
    [Username] VARCHAR (MAX) NULL,
    [Image]    VARCHAR (MAX) NULL,
    [UserCode] INT NULL, 
    PRIMARY KEY CLUSTERED ([Id] ASC)
);


CREATE TABLE [dbo].[Movies] (
    [Id]           INT           NOT NULL,
    [Titles]       VARCHAR (MAX) NULL,
    [Disciption]   VARCHAR (MAX) NULL,
    [MoviePrice]  MONEY         NULL,
    [Age]          VARCHAR (50)  NULL,
    [Staring]      VARCHAR (MAX) NULL,
    [Genre]        VARCHAR (MAX) NULL,
    [MovieCode]   VARCHAR (MAX) NULL,
    [ReleaseDate] VARCHAR (MAX) NULL,
    [Duration]     VARCHAR (MAX) NULL,
    [DirectedBy]  VARCHAR (50)  NULL,
    [MovieImage]  VARCHAR (MAX) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);


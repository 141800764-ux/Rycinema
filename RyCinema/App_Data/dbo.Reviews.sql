CREATE TABLE [dbo].[Reviews] (
    [Id]            INT           NOT NULL,
    [Name]          VARCHAR (MAX) NULL,
    [EmailAddress] VARCHAR (MAX) NULL,
    [Country]       VARCHAR (MAX) NULL,
    [RatingStars]  MONEY         NULL,
    [Comment]       VARCHAR (MAX) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);


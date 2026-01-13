USE [master]
GO
/****** Object:  Database [CineDb]    Script Date: 12/01/2026 14:12:46 ******/
CREATE DATABASE [CineDb]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'CineDb', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\CineDb.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'CineDb_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\CineDb_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [CineDb] SET COMPATIBILITY_LEVEL = 150
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [CineDb].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [CineDb] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [CineDb] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [CineDb] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [CineDb] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [CineDb] SET ARITHABORT OFF 
GO
ALTER DATABASE [CineDb] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [CineDb] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [CineDb] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [CineDb] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [CineDb] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [CineDb] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [CineDb] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [CineDb] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [CineDb] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [CineDb] SET  DISABLE_BROKER 
GO
ALTER DATABASE [CineDb] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [CineDb] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [CineDb] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [CineDb] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [CineDb] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [CineDb] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [CineDb] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [CineDb] SET RECOVERY FULL 
GO
ALTER DATABASE [CineDb] SET  MULTI_USER 
GO
ALTER DATABASE [CineDb] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [CineDb] SET DB_CHAINING OFF 
GO
ALTER DATABASE [CineDb] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [CineDb] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [CineDb] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [CineDb] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [CineDb] SET OPTIMIZED_LOCKING = OFF 
GO
ALTER DATABASE [CineDb] SET QUERY_STORE = OFF
GO
USE [CineDb]
GO
/****** Object:  UserDefinedTableType [dbo].[TagList]    Script Date: 12/01/2026 14:12:46 ******/
CREATE TYPE [dbo].[TagList] AS TABLE(
	[name] [nvarchar](80) NOT NULL
)
GO
/****** Object:  Table [dbo].[AppUser]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AppUser](
	[app_user_id] [int] IDENTITY(1,1) NOT NULL,
	[external_id] [nvarchar](120) NOT NULL,
	[created_at] [datetime2](0) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[app_user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[external_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Genre]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Genre](
	[genre_id] [int] IDENTITY(1,1) NOT NULL,
	[name] [nvarchar](80) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[genre_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Language]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Language](
	[language_id] [int] IDENTITY(1,1) NOT NULL,
	[name] [nvarchar](80) NOT NULL,
	[iso_code] [char](5) NULL,
PRIMARY KEY CLUSTERED 
(
	[language_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[iso_code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Movie]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Movie](
	[movie_id] [int] IDENTITY(1,1) NOT NULL,
	[slug] [varchar](64) NOT NULL,
	[title] [nvarchar](160) NOT NULL,
	[director] [nvarchar](160) NULL,
	[release_year] [smallint] NULL,
	[duration_minutes] [smallint] NULL,
	[genre_id] [int] NOT NULL,
	[language_id] [int] NOT NULL,
	[rating] [decimal](3, 1) NULL,
	[rent_price] [decimal](10, 2) NOT NULL,
	[buy_price] [decimal](10, 2) NOT NULL,
	[cover_url] [nvarchar](512) NULL,
	[synopsis] [nvarchar](max) NULL,
	[status] [varchar](16) NOT NULL,
	[created_at] [datetime2](0) NOT NULL,
	[updated_at] [datetime2](0) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[movie_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[slug] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Movie_Tag]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Movie_Tag](
	[movie_id] [int] NOT NULL,
	[tag_id] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[movie_id] ASC,
	[tag_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tag]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tag](
	[tag_id] [int] IDENTITY(1,1) NOT NULL,
	[name] [nvarchar](80) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[tag_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[UserTransaction]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UserTransaction](
	[transaction_id] [bigint] IDENTITY(1,1) NOT NULL,
	[app_user_id] [int] NOT NULL,
	[movie_id] [int] NOT NULL,
	[txn_type] [varchar](10) NOT NULL,
	[price_amount] [decimal](10, 2) NOT NULL,
	[currency_code] [char](3) NOT NULL,
	[valid_until] [datetime2](0) NULL,
	[created_at] [datetime2](0) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[transaction_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Watchlist]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Watchlist](
	[app_user_id] [int] NOT NULL,
	[movie_id] [int] NOT NULL,
	[added_at] [datetime2](0) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[app_user_id] ASC,
	[movie_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IX_Movie_GenreLanguage]    Script Date: 12/01/2026 14:12:46 ******/
CREATE NONCLUSTERED INDEX [IX_Movie_GenreLanguage] ON [dbo].[Movie]
(
	[genre_id] ASC,
	[language_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_Movie_Search]    Script Date: 12/01/2026 14:12:46 ******/
CREATE NONCLUSTERED INDEX [IX_Movie_Search] ON [dbo].[Movie]
(
	[title] ASC,
	[director] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_UserTransaction_User]    Script Date: 12/01/2026 14:12:46 ******/
CREATE NONCLUSTERED INDEX [IX_UserTransaction_User] ON [dbo].[UserTransaction]
(
	[app_user_id] ASC,
	[created_at] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[AppUser] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[Movie] ADD  DEFAULT ('draft') FOR [status]
GO
ALTER TABLE [dbo].[Movie] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[Movie] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[UserTransaction] ADD  DEFAULT ('EUR') FOR [currency_code]
GO
ALTER TABLE [dbo].[UserTransaction] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[Watchlist] ADD  DEFAULT (sysutcdatetime()) FOR [added_at]
GO
ALTER TABLE [dbo].[Movie]  WITH CHECK ADD  CONSTRAINT [FK_Movie_Genre] FOREIGN KEY([genre_id])
REFERENCES [dbo].[Genre] ([genre_id])
GO
ALTER TABLE [dbo].[Movie] CHECK CONSTRAINT [FK_Movie_Genre]
GO
ALTER TABLE [dbo].[Movie]  WITH CHECK ADD  CONSTRAINT [FK_Movie_Language] FOREIGN KEY([language_id])
REFERENCES [dbo].[Language] ([language_id])
GO
ALTER TABLE [dbo].[Movie] CHECK CONSTRAINT [FK_Movie_Language]
GO
ALTER TABLE [dbo].[Movie_Tag]  WITH CHECK ADD  CONSTRAINT [FK_MovieTag_Movie] FOREIGN KEY([movie_id])
REFERENCES [dbo].[Movie] ([movie_id])
GO
ALTER TABLE [dbo].[Movie_Tag] CHECK CONSTRAINT [FK_MovieTag_Movie]
GO
ALTER TABLE [dbo].[Movie_Tag]  WITH CHECK ADD  CONSTRAINT [FK_MovieTag_Tag] FOREIGN KEY([tag_id])
REFERENCES [dbo].[Tag] ([tag_id])
GO
ALTER TABLE [dbo].[Movie_Tag] CHECK CONSTRAINT [FK_MovieTag_Tag]
GO
ALTER TABLE [dbo].[UserTransaction]  WITH CHECK ADD  CONSTRAINT [FK_UserTransaction_Movie] FOREIGN KEY([movie_id])
REFERENCES [dbo].[Movie] ([movie_id])
GO
ALTER TABLE [dbo].[UserTransaction] CHECK CONSTRAINT [FK_UserTransaction_Movie]
GO
ALTER TABLE [dbo].[UserTransaction]  WITH CHECK ADD  CONSTRAINT [FK_UserTransaction_User] FOREIGN KEY([app_user_id])
REFERENCES [dbo].[AppUser] ([app_user_id])
GO
ALTER TABLE [dbo].[UserTransaction] CHECK CONSTRAINT [FK_UserTransaction_User]
GO
ALTER TABLE [dbo].[Watchlist]  WITH CHECK ADD  CONSTRAINT [FK_Watchlist_Movie] FOREIGN KEY([movie_id])
REFERENCES [dbo].[Movie] ([movie_id])
GO
ALTER TABLE [dbo].[Watchlist] CHECK CONSTRAINT [FK_Watchlist_Movie]
GO
ALTER TABLE [dbo].[Watchlist]  WITH CHECK ADD  CONSTRAINT [FK_Watchlist_User] FOREIGN KEY([app_user_id])
REFERENCES [dbo].[AppUser] ([app_user_id])
GO
ALTER TABLE [dbo].[Watchlist] CHECK CONSTRAINT [FK_Watchlist_User]
GO
ALTER TABLE [dbo].[Movie]  WITH CHECK ADD CHECK  (([status]='published' OR [status]='review' OR [status]='draft'))
GO
ALTER TABLE [dbo].[UserTransaction]  WITH CHECK ADD CHECK  (([txn_type]='buy' OR [txn_type]='rent'))
GO
ALTER TABLE [dbo].[UserTransaction]  WITH CHECK ADD  CONSTRAINT [CK_UserTransaction_RentValid] CHECK  (([txn_type]='rent' AND [valid_until] IS NOT NULL OR [txn_type]='buy' AND [valid_until] IS NULL))
GO
ALTER TABLE [dbo].[UserTransaction] CHECK CONSTRAINT [CK_UserTransaction_RentValid]
GO
/****** Object:  StoredProcedure [dbo].[spMovie_Admin_SetTags]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROC [dbo].[spMovie_Admin_SetTags]
  @MovieId int,
  @Tags dbo.TagList READONLY
AS
BEGIN
  SET NOCOUNT ON;
  ;WITH DistinctTags AS (
    SELECT DISTINCT name FROM @Tags WHERE name IS NOT NULL AND LEN(name) > 0
  )
  INSERT INTO dbo.Tag(name)
  SELECT dt.name
  FROM DistinctTags dt
  WHERE NOT EXISTS (SELECT 1 FROM dbo.Tag t WHERE t.name = dt.name);

  DELETE mt
  FROM dbo.MovieTag mt
  WHERE mt.movie_id = @MovieId
    AND NOT EXISTS (
      SELECT 1
      FROM DistinctTags dt
      JOIN dbo.Tag t ON t.name = dt.name
      WHERE t.tag_id = mt.tag_id
    );

  INSERT INTO dbo.MovieTag(movie_id, tag_id)
  SELECT @MovieId, t.tag_id
  FROM DistinctTags dt
  JOIN dbo.Tag t ON t.name = dt.name
  WHERE NOT EXISTS (
    SELECT 1 FROM dbo.MovieTag mt WHERE mt.movie_id = @MovieId AND mt.tag_id = t.tag_id
  );
END
GO
/****** Object:  StoredProcedure [dbo].[spMovie_Admin_Upsert]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROC [dbo].[spMovie_Admin_Upsert]
  @MovieId int = NULL,
  @Slug varchar(64),
  @Title nvarchar(160),
  @Director nvarchar(160) = NULL,
  @ReleaseYear smallint = NULL,
  @DurationMinutes smallint = NULL,
  @GenreId int,
  @LanguageId int,
  @Rating decimal(3,1) = NULL,
  @RentPrice decimal(10,2),
  @BuyPrice decimal(10,2),
  @Synopsis nvarchar(max) = NULL,
  @CoverUrl nvarchar(512) = NULL,
  @Status varchar(16) = 'draft'
AS
BEGIN
  SET NOCOUNT ON;
  IF @Status NOT IN ('draft','review','published')
    THROW 51000, 'Invalid status', 1;

  IF @MovieId IS NULL
  BEGIN
    INSERT INTO dbo.Movie
    (
      slug, title, director, release_year, duration_minutes, genre_id, language_id, rating,
      rent_price, buy_price, cover_url, synopsis, status
    )
    VALUES
    (
      @Slug, @Title, @Director, @ReleaseYear, @DurationMinutes, @GenreId, @LanguageId, @Rating,
      @RentPrice, @BuyPrice, @CoverUrl, @Synopsis, @Status
    );
    SET @MovieId = SCOPE_IDENTITY();
  END
  ELSE
  BEGIN
    UPDATE dbo.Movie
      SET slug = @Slug,
          title = @Title,
          director = @Director,
          release_year = @ReleaseYear,
          duration_minutes = @DurationMinutes,
          genre_id = @GenreId,
          language_id = @LanguageId,
          rating = @Rating,
          rent_price = @RentPrice,
          buy_price = @BuyPrice,
          cover_url = @CoverUrl,
          synopsis = @Synopsis,
          status = @Status,
          updated_at = sysutcdatetime()
    WHERE movie_id = @MovieId;
  END

  SELECT @MovieId AS movie_id;
END
GO
/****** Object:  StoredProcedure [dbo].[spMovies_GetBySlug]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROC [dbo].[spMovies_GetBySlug]
  @Slug varchar(64),
  @IncludeDraft bit = 0
AS
BEGIN
  SET NOCOUNT ON;
  SELECT
    m.movie_id, m.slug, m.title, m.director, m.release_year, m.duration_minutes,
    g.name AS genre, l.name AS language,
    m.rating, m.rent_price, m.buy_price, m.cover_url, m.synopsis, m.status,
    tags = STRING_AGG(t.name, ',') WITHIN GROUP (ORDER BY t.name)
  FROM dbo.Movie m
  JOIN dbo.Genre g ON m.genre_id = g.genre_id
  JOIN dbo.Language l ON m.language_id = l.language_id
  LEFT JOIN dbo.MovieTag mt ON mt.movie_id = m.movie_id
  LEFT JOIN dbo.Tag t ON t.tag_id = mt.tag_id
  WHERE m.slug = @Slug
    AND (@IncludeDraft = 1 OR m.status = 'published')
  GROUP BY
    m.movie_id, m.slug, m.title, m.director, m.release_year, m.duration_minutes,
    g.name, l.name, m.rating, m.rent_price, m.buy_price, m.cover_url, m.synopsis, m.status;
END
GO
/****** Object:  StoredProcedure [dbo].[spMovies_List]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROC [dbo].[spMovies_List]
  @Query nvarchar(120) = NULL,
  @GenreId int = NULL,
  @LanguageId int = NULL,
  @SortBy varchar(20) = 'rating', -- rating|recent|oldest|price_asc|price_desc
  @Limit int = 24,
  @Offset int = 0
AS
BEGIN
  SET NOCOUNT ON;
  SELECT
    m.movie_id, m.slug, m.title, m.director, m.release_year, m.duration_minutes,
    g.name AS genre, l.name AS language,
    m.rating, m.rent_price, m.buy_price, m.cover_url, m.synopsis
  FROM dbo.Movie m
  JOIN dbo.Genre g ON m.genre_id = g.genre_id
  JOIN dbo.Language l ON m.language_id = l.language_id
  WHERE m.status = 'published'
    AND (@GenreId IS NULL OR m.genre_id = @GenreId)
    AND (@LanguageId IS NULL OR m.language_id = @LanguageId)
    AND (
      @Query IS NULL OR
      m.title LIKE '%' + @Query + '%' OR
      m.director LIKE '%' + @Query + '%' OR
      g.name LIKE '%' + @Query + '%'
    )
  ORDER BY
    CASE WHEN @SortBy = 'recent' THEN m.release_year END DESC,
    CASE WHEN @SortBy = 'oldest' THEN m.release_year END ASC,
    CASE WHEN @SortBy = 'price_desc' THEN m.buy_price END DESC,
    CASE WHEN @SortBy = 'price_asc' THEN m.buy_price END ASC,
    m.rating DESC
  OFFSET @Offset ROWS FETCH NEXT @Limit ROWS ONLY;
END
GO
/****** Object:  StoredProcedure [dbo].[spTransaction_GetHistory]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROC [dbo].[spTransaction_GetHistory]
  @ExternalUserId nvarchar(120),
  @Take int = 50
AS
BEGIN
  SET NOCOUNT ON;
  DECLARE @AppUserId int = (SELECT app_user_id FROM dbo.AppUser WHERE external_id = @ExternalUserId);
  IF @AppUserId IS NULL
  BEGIN
    SELECT CAST(NULL AS bigint) AS transaction_id WHERE 1 = 0;
    RETURN;
  END

  SELECT TOP (@Take)
    ut.transaction_id, ut.txn_type, ut.price_amount, ut.currency_code,
    ut.valid_until, ut.created_at,
    m.slug, m.title, m.cover_url
  FROM dbo.UserTransaction ut
  JOIN dbo.Movie m ON m.movie_id = ut.movie_id
  WHERE ut.app_user_id = @AppUserId
  ORDER BY ut.created_at DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[spTransaction_RentOrBuy]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROC [dbo].[spTransaction_RentOrBuy]
  @ExternalUserId nvarchar(120),
  @MovieSlug varchar(64),
  @TxnType varchar(10), -- rent|buy
  @CurrencyCode char(3) = 'EUR'
AS
BEGIN
  SET NOCOUNT ON;
  DECLARE @AppUserId int = (SELECT app_user_id FROM dbo.AppUser WHERE external_id = @ExternalUserId);
  IF @AppUserId IS NULL
  BEGIN
    INSERT INTO dbo.AppUser(external_id) VALUES (@ExternalUserId);
    SET @AppUserId = SCOPE_IDENTITY();
  END

  DECLARE @MovieId int, @RentPrice decimal(10,2), @BuyPrice decimal(10,2);
  SELECT
    @MovieId = movie_id,
    @RentPrice = rent_price,
    @BuyPrice = buy_price
  FROM dbo.Movie
  WHERE slug = @MovieSlug AND status = 'published';

  IF @MovieId IS NULL
    THROW 51002, 'Movie not found or not published', 1;

  DECLARE @Price decimal(10,2), @ValidUntil datetime2(0) = NULL;
  IF @TxnType = 'rent'
  BEGIN
    SET @Price = @RentPrice;
    SET @ValidUntil = DATEADD(hour, 48, sysutcdatetime());
  END
  ELSE IF @TxnType = 'buy'
  BEGIN
    SET @Price = @BuyPrice;
  END
  ELSE
    THROW 51003, 'Invalid transaction type', 1;

  INSERT INTO dbo.UserTransaction(app_user_id, movie_id, txn_type, price_amount, currency_code, valid_until)
  OUTPUT inserted.transaction_id, inserted.txn_type, inserted.price_amount, inserted.currency_code, inserted.valid_until, inserted.created_at
  VALUES (@AppUserId, @MovieId, @TxnType, @Price, @CurrencyCode, @ValidUntil);
END
GO
/****** Object:  StoredProcedure [dbo].[spWatchlist_Get]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROC [dbo].[spWatchlist_Get]
  @ExternalUserId nvarchar(120)
AS
BEGIN
  SET NOCOUNT ON;
  DECLARE @AppUserId int = (SELECT app_user_id FROM dbo.AppUser WHERE external_id = @ExternalUserId);
  IF @AppUserId IS NULL
  BEGIN
    SELECT CAST(NULL AS int) AS movie_id WHERE 1 = 0;
    RETURN;
  END

  SELECT
    w.movie_id, m.slug, m.title, g.name AS genre, l.name AS language,
    m.rating, m.rent_price, m.buy_price, m.cover_url, w.added_at
  FROM dbo.Watchlist w
  JOIN dbo.Movie m ON m.movie_id = w.movie_id
  JOIN dbo.Genre g ON g.genre_id = m.genre_id
  JOIN dbo.Language l ON l.language_id = m.language_id
  WHERE w.app_user_id = @AppUserId;
END
GO
/****** Object:  StoredProcedure [dbo].[spWatchlist_Toggle]    Script Date: 12/01/2026 14:12:46 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROC [dbo].[spWatchlist_Toggle]
  @ExternalUserId nvarchar(120),
  @MovieSlug varchar(64)
AS
BEGIN
  SET NOCOUNT ON;
  DECLARE @AppUserId int = (SELECT app_user_id FROM dbo.AppUser WHERE external_id = @ExternalUserId);
  IF @AppUserId IS NULL
  BEGIN
    INSERT INTO dbo.AppUser(external_id) VALUES (@ExternalUserId);
    SET @AppUserId = SCOPE_IDENTITY();
  END

  DECLARE @MovieId int = (SELECT movie_id FROM dbo.Movie WHERE slug = @MovieSlug AND status = 'published');
  IF @MovieId IS NULL
    THROW 51001, 'Movie not found or not published', 1;

  IF EXISTS (SELECT 1 FROM dbo.Watchlist WHERE app_user_id = @AppUserId AND movie_id = @MovieId)
  BEGIN
    DELETE FROM dbo.Watchlist WHERE app_user_id = @AppUserId AND movie_id = @MovieId;
    SELECT 'removed' AS action;
  END
  ELSE
  BEGIN
    INSERT INTO dbo.Watchlist(app_user_id, movie_id) VALUES (@AppUserId, @MovieId);
    SELECT 'added' AS action;
  END
END
GO
USE [master]
GO
ALTER DATABASE [CineDb] SET  READ_WRITE 
GO

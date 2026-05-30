USE [master]
GO
/****** Object:  Database [CarDetailsDB]    Script Date: 27.05.2026 18:05:36 ******/
CREATE DATABASE [CarDetailsDB]
GO
ALTER DATABASE [CarDetailsDB] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [CarDetailsDB].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [CarDetailsDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [CarDetailsDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [CarDetailsDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [CarDetailsDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [CarDetailsDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [CarDetailsDB] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [CarDetailsDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [CarDetailsDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [CarDetailsDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [CarDetailsDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [CarDetailsDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [CarDetailsDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [CarDetailsDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [CarDetailsDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [CarDetailsDB] SET  DISABLE_BROKER 
GO
ALTER DATABASE [CarDetailsDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [CarDetailsDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [CarDetailsDB] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [CarDetailsDB] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [CarDetailsDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [CarDetailsDB] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [CarDetailsDB] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [CarDetailsDB] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [CarDetailsDB] SET  MULTI_USER 
GO
ALTER DATABASE [CarDetailsDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [CarDetailsDB] SET DB_CHAINING OFF 
GO
ALTER DATABASE [CarDetailsDB] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [CarDetailsDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [CarDetailsDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [CarDetailsDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [CarDetailsDB] SET QUERY_STORE = ON
GO
ALTER DATABASE [CarDetailsDB] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [CarDetailsDB]
GO
/****** Object:  Table [dbo].[Categories]    Script Date: 27.05.2026 18:05:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Categories](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[categoryName] [nvarchar](50) NULL,
 CONSTRAINT [PK_Categories] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Manufacturers]    Script Date: 27.05.2026 18:05:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Manufacturers](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[manufacturerName] [nvarchar](50) NULL,
 CONSTRAINT [PK_Manufacturers] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderDetails]    Script Date: 27.05.2026 18:05:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderDetails](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[orderId] [int] NULL,
	[productId] [int] NULL,
	[quantity] [int] NULL,
 CONSTRAINT [PK_OrderDetails] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Orders]    Script Date: 27.05.2026 18:05:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Orders](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[orderDate] [datetime] NULL,
	[deliveryDate] [datetime] NULL,
	[pickupPointId] [int] NULL,
	[userId] [int] NULL,
	[code] [int] NULL,
	[statusId] [int] NULL,
 CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderStatuses]    Script Date: 27.05.2026 18:05:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderStatuses](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[status] [nvarchar](50) NULL,
 CONSTRAINT [PK_OrderStatuses] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PickupPoints]    Script Date: 27.05.2026 18:05:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PickupPoints](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[address] [nvarchar](255) NULL,
 CONSTRAINT [PK_PickupPoints] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Products]    Script Date: 27.05.2026 18:05:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Products](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[article] [nvarchar](255) NULL,
	[productName] [nvarchar](255) NULL,
	[unitId] [int] NULL,
	[price] [float] NULL,
	[supplierId] [int] NULL,
	[manufacturerId] [int] NULL,
	[categoryId] [int] NULL,
	[discount] [float] NULL,
	[quantity] [int] NULL,
	[description] [nvarchar](255) NULL,
	[photo] [nvarchar](255) NULL,
	[discountPrice]  AS ([price]-([price]*[discount])/(100)),
 CONSTRAINT [PK_Products] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Suppliers]    Script Date: 27.05.2026 18:05:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Suppliers](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[supplierName] [nvarchar](50) NULL,
 CONSTRAINT [PK_Suppliers] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Units]    Script Date: 27.05.2026 18:05:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Units](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[unitName] [nvarchar](50) NULL,
 CONSTRAINT [PK_Units] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[UserRoles]    Script Date: 27.05.2026 18:05:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UserRoles](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[role] [nvarchar](50) NULL,
 CONSTRAINT [PK_UserRoles] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 27.05.2026 18:05:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[roleId] [int] NULL,
	[fullname] [nvarchar](255) NULL,
	[login] [nvarchar](255) NULL,
	[password] [nvarchar](255) NULL,
 CONSTRAINT [PK_Users] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Categories] ON 
GO
INSERT [dbo].[Categories] ([id], [categoryName]) VALUES (1, N'Фильтры')
GO
INSERT [dbo].[Categories] ([id], [categoryName]) VALUES (2, N'Тормозная система')
GO
INSERT [dbo].[Categories] ([id], [categoryName]) VALUES (3, N'Электрика')
GO
INSERT [dbo].[Categories] ([id], [categoryName]) VALUES (4, N'Масла')
GO
INSERT [dbo].[Categories] ([id], [categoryName]) VALUES (5, N'Система охлаждения')
GO
INSERT [dbo].[Categories] ([id], [categoryName]) VALUES (6, N'Двигатель')
GO
INSERT [dbo].[Categories] ([id], [categoryName]) VALUES (7, N'Подвеска')
GO
INSERT [dbo].[Categories] ([id], [categoryName]) VALUES (8, N'Климатическая система')
GO
SET IDENTITY_INSERT [dbo].[Categories] OFF
GO
SET IDENTITY_INSERT [dbo].[Manufacturers] ON 
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (1, N'Mann‑Filter')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (2, N'Bosch')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (3, N'Brembo')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (4, N'NGK')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (5, N'Castrol')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (6, N'Febi')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (7, N'Contitech')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (8, N'Bilstein')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (9, N'Lemförder')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (10, N'Philips')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (11, N'Valeo')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (12, N'Denso')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (13, N'Elring')
GO
SET IDENTITY_INSERT [dbo].[Manufacturers] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderDetails] ON 
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (1, 1, 1, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (2, 1, 3, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (3, 1, 6, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (4, 2, 7, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (5, 2, 9, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (6, 2, 12, 4)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (7, 3, 14, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (8, 3, 15, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (9, 4, 2, 3)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (10, 4, 4, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (11, 4, 5, 8)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (12, 5, 10, 0)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (13, 5, 11, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (14, 6, 8, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (15, 6, 13, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (16, 7, 15, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (17, 7, 14, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (18, 7, 7, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (19, 8, 5, 10)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (20, 8, 1, 5)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (21, 8, 3, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (22, 9, 12, 6)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (23, 9, 10, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (24, 9, 6, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (25, 10, 4, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (26, 10, 2, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (27, 10, 8, 3)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (28, 11, 14, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (29, 11, 15, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (30, 11, 1, 4)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (31, 12, 11, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (32, 12, 13, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (33, 12, 5, 5)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (34, 13, 7, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (35, 13, 1, 3)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (36, 13, 3, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (37, 14, 15, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (38, 14, 6, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (39, 14, 9, 1)
GO
SET IDENTITY_INSERT [dbo].[OrderDetails] OFF
GO
SET IDENTITY_INSERT [dbo].[Orders] ON 
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (1, CAST(N'2025-04-01T00:00:00.000' AS DateTime), CAST(N'2025-04-15T00:00:00.000' AS DateTime), 1, 1, 1010, 1)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (2, CAST(N'2025-03-25T00:00:00.000' AS DateTime), CAST(N'2025-04-10T00:00:00.000' AS DateTime), 3, 2, 2021, 2)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (3, CAST(N'2025-04-05T00:00:00.000' AS DateTime), CAST(N'2025-04-20T00:00:00.000' AS DateTime), 5, 3, 3032, 3)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (4, CAST(N'2025-03-15T00:00:00.000' AS DateTime), CAST(N'2025-03-30T00:00:00.000' AS DateTime), 7, 4, 4043, 1)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (5, CAST(N'2025-04-02T00:00:00.000' AS DateTime), CAST(N'2025-04-18T00:00:00.000' AS DateTime), 9, 9, 5054, 4)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (6, CAST(N'2025-03-28T00:00:00.000' AS DateTime), CAST(N'2025-04-12T00:00:00.000' AS DateTime), 11, 10, 6065, 2)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (7, CAST(N'2025-04-07T00:00:00.000' AS DateTime), CAST(N'2025-04-22T00:00:00.000' AS DateTime), 13, 11, 7076, 3)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (8, CAST(N'2025-03-10T00:00:00.000' AS DateTime), CAST(N'2025-03-31T00:00:00.000' AS DateTime), 15, 12, 8087, 1)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (9, CAST(N'2005-04-10T00:00:00.000' AS DateTime), CAST(N'2025-04-25T00:00:00.000' AS DateTime), 2, 13, 9098, 2)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (10, CAST(N'2025-04-03T00:00:00.000' AS DateTime), CAST(N'2025-04-19T00:00:00.000' AS DateTime), 4, 14, 1122, 3)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (11, CAST(N'2025-03-20T00:00:00.000' AS DateTime), CAST(N'2025-04-05T00:00:00.000' AS DateTime), 6, 15, 2233, 1)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (12, CAST(N'2025-04-08T00:00:00.000' AS DateTime), CAST(N'2025-04-23T00:00:00.000' AS DateTime), 8, 16, 3344, 4)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (13, CAST(N'2025-04-12T00:00:00.000' AS DateTime), CAST(N'2025-04-27T00:00:00.000' AS DateTime), 10, 17, 4455, 3)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (14, CAST(N'2025-03-18T00:00:00.000' AS DateTime), CAST(N'2025-04-02T00:00:00.000' AS DateTime), 12, 18, 5566, 1)
GO
SET IDENTITY_INSERT [dbo].[Orders] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderStatuses] ON 
GO
INSERT [dbo].[OrderStatuses] ([id], [status]) VALUES (1, N'Завершен')
GO
INSERT [dbo].[OrderStatuses] ([id], [status]) VALUES (2, N'В обработке')
GO
INSERT [dbo].[OrderStatuses] ([id], [status]) VALUES (3, N'Новый')
GO
INSERT [dbo].[OrderStatuses] ([id], [status]) VALUES (4, N'Отменен')
GO
SET IDENTITY_INSERT [dbo].[OrderStatuses] OFF
GO
SET IDENTITY_INSERT [dbo].[PickupPoints] ON 
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (1, N'101000, г. Москва, ул. Автозаводская, д.15')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (2, N'199034, г. Санкт‑Петербург, ул. Набережная, д.7')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (3, N'620075, г. Екатеринбург, пр. Ленина, д.25')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (4, N'630099, г. Новосибирск, ул. Советская, д.10')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (5, N'420111, г. Казань, ул. Кремлевская, д.20')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (6, N'603005, г. Нижний Новгород, ул. Большая Покровская, д.33')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (7, N'344002, г. Ростов‑на‑Дону, пр. Буденновский, д.48')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (8, N'443099, г. Самара, ул. Куйбышева, д.12')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (9, N'454080, г. Челябинск, ул. Свердловский пр., д. 54')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (10, N'660049, г. Красноярск, ул. Карла Маркса, д. 78')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (11, N'614000, г. Пермь, ул. Ленина, д. 66')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (12, N'690091, г. Владивосток, ул. Алеутская, д. 25')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (13, N'394030, г. Воронеж, ул. Плехановская, д. 14')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (14, N'350063, г. Краснодар, ул. Красная, д. 93')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (15, N'625000, г. Тюмень, ул. Республики, д. 59')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (16, N'664025, г. Иркутск, ул. Ленина, д. 11')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (17, N'236040, г. Калининград, пр. Мира, д. 76')
GO
SET IDENTITY_INSERT [dbo].[PickupPoints] OFF
GO
SET IDENTITY_INSERT [dbo].[Products] ON 
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (1, N'A001', N'Фильтр масляный', 1, 450, 1, 1, 1, 5, 120, N'Масляный фильтр Mann W 712/80, для многих моделей', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (2, N'A002', N'Фильтр воздушный', 1, 650, 2, 2, 1, 3, 85, N'Воздушный фильтр Bosch F 026 400 099', N'air_filter.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (3, N'B001', N'Тормозные колодки передние', 2, 2500, 3, 3, 2, 7, 45, N'Колодки дисковые передние Brembo P 23 049', N'brake_pads.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (4, N'B002', N'Тормозной диск передний', 1, 1800, 4, 2, 2, 4, 30, N'Тормозной диск Bosch 0 986 479 007', N'brake_disc.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (5, N'C001', N'Свеча зажигания', 1, 350, 1, 4, 3, 0, 200, N'Свеча NGK BKR5E-11', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (6, N'C002', N'Аккумулятор 65 Ач', 1, 5200, 2, 2, 3, 10, 12, N'Аккумулятор Bosch S5 65Ah', N'battery.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (7, N'D001', N'Моторное масло 5W‑40', 3, 2800, 3, 5, 4, 5, 50, N'Castrol Magnatec 5W‑40 4л', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (8, N'D002', N'Антифриз G12', 4, 1200, 1, 6, 5, 3, 40, N'Концентрат антифриза Febi 14883', N'coolant.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (9, N'E001', N'Ремень ГРМ', 1, 1500, 4, 7, 6, 2, 25, N'Ремень ГРМ Contitech CT 1070', N'belt.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (10, N'E002', N'Амортизатор передний левый', 1, 3800, 2, 8, 7, 5, 18, N'Амортизатор Bilstein 22‑175903', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (11, N'E003', N'Рычаг передний нижний', 1, 4200, 3, 9, 7, 0, 10, N'Рычаг подвески Lemförder 29056 01', N'control_arm.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (12, N'F001', N'Лампа галогенная H7', 1, 300, 1, 10, 3, 0, 150, N'Лампа Philips H7 12972CVB2', N'bulb_h7.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (13, N'F002', N'Стартер', 1, 8500, 4, 11, 3, 8, 7, N'Стартер Valeo 600105', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (14, N'G001', N'Компрессор кондиционера', 1, 12500, 2, 12, 8, 12, 5, N'Компрессор Denso DCP0011', N'ac_compressor.png')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (15, N'H001', N'Набор прокладок ГБЦ', 2, 3400, 3, 13, 6, 5, 12, N'Прокладки Elring 721.000', NULL)
GO
SET IDENTITY_INSERT [dbo].[Products] OFF
GO
SET IDENTITY_INSERT [dbo].[Suppliers] ON 
GO
INSERT [dbo].[Suppliers] ([id], [supplierName]) VALUES (1, N'АвтоСнаб')
GO
INSERT [dbo].[Suppliers] ([id], [supplierName]) VALUES (2, N'ЕвроАвто')
GO
INSERT [dbo].[Suppliers] ([id], [supplierName]) VALUES (3, N'Запчасти.ру')
GO
INSERT [dbo].[Suppliers] ([id], [supplierName]) VALUES (4, N'Автоимпорт')
GO
SET IDENTITY_INSERT [dbo].[Suppliers] OFF
GO
SET IDENTITY_INSERT [dbo].[Units] ON 
GO
INSERT [dbo].[Units] ([id], [unitName]) VALUES (1, N'шт.')
GO
INSERT [dbo].[Units] ([id], [unitName]) VALUES (2, N'компл.')
GO
INSERT [dbo].[Units] ([id], [unitName]) VALUES (3, N'4 л')
GO
INSERT [dbo].[Units] ([id], [unitName]) VALUES (4, N'5 л')
GO
SET IDENTITY_INSERT [dbo].[Units] OFF
GO
SET IDENTITY_INSERT [dbo].[UserRoles] ON 
GO
INSERT [dbo].[UserRoles] ([id], [role]) VALUES (1, N'Администратор
')
GO
INSERT [dbo].[UserRoles] ([id], [role]) VALUES (2, N'Менеджер')
GO
INSERT [dbo].[UserRoles] ([id], [role]) VALUES (3, N'Авторизированный клиент')
GO
SET IDENTITY_INSERT [dbo].[UserRoles] OFF
GO
SET IDENTITY_INSERT [dbo].[Users] ON 
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (1, 1, N'Петров Иван Сергеевич', N'admin1@avto.ru', N'Avto2024!')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (2, 1, N'Сидорова Ольга Владимировна', N'admin2@avto.ru', N'Qwerty123')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (3, 2, N'Смирнов Дмитрий Алексеевич', N'manager1@avto.ru', N'Mnbvcxz1')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (4, 2, N'Козлова Анна Игоревна', N'manager2@avto.ru', N'Lkjhgfds3')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (5, 3, N'Петров Иван Сергеевич', N'ivan.petrov@client.ru', N'Petrov23')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (6, 3, N'Сидорова Ольга Владимировна', N'olga.sid@client.ru', N'Sid2024')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (7, 3, N'Смирнов Дмитрий Алексеевич', N'dmitry.sm@client.ru', N'Smir55')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (8, 3, N'Козлова Анна Игоревна', N'anna.koz@client.ru', N'Kozlova88')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (9, 3, N'Кузнецов Артем Петрович', N'artem.k@example.com', N'passKuz1')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (10, 3, N'Васильева Екатерина Дмитриевна', N'katva@example.com', N'Vasil22')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (11, 3, N'Морозов Алексей Владимирович', N'alexmor@example.com', N'Morozov55')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (12, 3, N'Новикова Татьяна Сергеевна', N'tatnov@example.com', N'Novi_tan')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (13, 3, N'Егоров Максим Андреевич', N'egorov.max@shop.ru', N'Max2023')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (14, 3, N'Павлова Елена Викторовна', N'elena.pavl@shop.ru', N'PavlElena')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (15, 3, N'Соболев Денис Александрович', N'den.sob@mail.ru', N'Sobol123')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (16, 3, N'Романова Ирина Олеговна', N'irina.rom@yahoo.com', N'RomIrina')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (17, 3, N'Тихонов Андрей Сергеевич', N'andrey.t@tutanota.com', N'TihonA77')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (18, 3, N'Захарова Марина Игоревна', N'marzah@outlook.com', N'MarZah09')
GO
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
ALTER TABLE [dbo].[OrderDetails]  WITH CHECK ADD  CONSTRAINT [FK_OrderDetails_Orders] FOREIGN KEY([orderId])
REFERENCES [dbo].[Orders] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[OrderDetails] CHECK CONSTRAINT [FK_OrderDetails_Orders]
GO
ALTER TABLE [dbo].[OrderDetails]  WITH CHECK ADD  CONSTRAINT [FK_OrderDetails_Products] FOREIGN KEY([productId])
REFERENCES [dbo].[Products] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[OrderDetails] CHECK CONSTRAINT [FK_OrderDetails_Products]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_OrderStatuses] FOREIGN KEY([statusId])
REFERENCES [dbo].[OrderStatuses] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_OrderStatuses]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_PickupPoints] FOREIGN KEY([pickupPointId])
REFERENCES [dbo].[PickupPoints] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_PickupPoints]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_Users] FOREIGN KEY([userId])
REFERENCES [dbo].[Users] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_Users]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Categories] FOREIGN KEY([categoryId])
REFERENCES [dbo].[Categories] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Categories]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Manufacturers] FOREIGN KEY([manufacturerId])
REFERENCES [dbo].[Manufacturers] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Manufacturers]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Suppliers] FOREIGN KEY([supplierId])
REFERENCES [dbo].[Suppliers] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Suppliers]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Units] FOREIGN KEY([unitId])
REFERENCES [dbo].[Units] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Units]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [FK_Users_UserRoles] FOREIGN KEY([roleId])
REFERENCES [dbo].[UserRoles] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [FK_Users_UserRoles]
GO
USE [master]
GO
ALTER DATABASE [CarDetailsDB] SET  READ_WRITE 
GO

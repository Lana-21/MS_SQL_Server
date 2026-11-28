USE [Academy]
GO

/****** Object:  Table [dbo].[Teachers]    Script Date: 28.11.2026 17:18:58 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Teachers](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[EmploymentDate] [date] NOT NULL,
	[IsAssistant] [bit] NOT NULL,
	[IsProfessor] [bit] NOT NULL,
	[Name] [nvarchar](max) NOT NULL,
	[Position] [nvarchar](max) NOT NULL,
	[Premium] [money] NOT NULL,
	[Salary] [money] NOT NULL,
	[Surname] [nvarchar](max) NOT NULL,
 CONSTRAINT [PK_Teachers] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [dbo].[Teachers] ADD  CONSTRAINT [DF_Teachers_IsAssistant]  DEFAULT ((0)) FOR [IsAssistant]
GO

ALTER TABLE [dbo].[Teachers] ADD  CONSTRAINT [DF_Teachers_IsProfessor]  DEFAULT ((0)) FOR [IsProfessor]
GO

ALTER TABLE [dbo].[Teachers] ADD  CONSTRAINT [DF_Teachers_Premium]  DEFAULT ((0)) FOR [Premium]
GO

ALTER TABLE [dbo].[Teachers]  WITH CHECK ADD  CONSTRAINT [CK_Table_1_Name] CHECK  ((datalength(ltrim(rtrim([Name])))>(0)))
GO

ALTER TABLE [dbo].[Teachers] CHECK CONSTRAINT [CK_Table_1_Name]
GO

ALTER TABLE [dbo].[Teachers]  WITH CHECK ADD  CONSTRAINT [CK_Table_1_Position] CHECK  ((datalength(ltrim(rtrim([Position])))>(0)))
GO

ALTER TABLE [dbo].[Teachers] CHECK CONSTRAINT [CK_Table_1_Position]
GO

ALTER TABLE [dbo].[Teachers]  WITH CHECK ADD  CONSTRAINT [CK_Table_EmploymentDate] CHECK  (([EmploymentDate]>='1990-01-01'))
GO

ALTER TABLE [dbo].[Teachers] CHECK CONSTRAINT [CK_Table_EmploymentDate]
GO

ALTER TABLE [dbo].[Teachers]  WITH CHECK ADD  CONSTRAINT [CK_Table_Premium] CHECK  (([Premium]>=(0)))
GO

ALTER TABLE [dbo].[Teachers] CHECK CONSTRAINT [CK_Table_Premium]
GO

ALTER TABLE [dbo].[Teachers]  WITH CHECK ADD  CONSTRAINT [CK_Table_Salary] CHECK  (([Salary]>(0)))
GO

ALTER TABLE [dbo].[Teachers] CHECK CONSTRAINT [CK_Table_Salary]
GO

ALTER TABLE [dbo].[Teachers]  WITH CHECK ADD  CONSTRAINT [CK_Table_Surname] CHECK  ((datalength(ltrim(rtrim([Surname])))>(0)))
GO

ALTER TABLE [dbo].[Teachers] CHECK CONSTRAINT [CK_Table_Surname]
GO



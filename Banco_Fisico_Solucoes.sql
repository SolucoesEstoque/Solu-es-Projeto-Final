
USE [SOLUCOESESTOQUE]
GO

----------------------------------------------------------------------------------------------------
--                                     TABELAS DE CLIENTES E PEDIDOS
----------------------------------------------------------------------------------------------------

-- Tabela: Carinho_Cliente (Carrinho/Pedido)
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Carinho_Cliente](
	[Id] [varchar](50) NOT NULL,
	[Data_Pedido] [date] NOT NULL,
	CONSTRAINT [PK_Carinho_Cliente] PRIMARY KEY CLUSTERED 
	(
		[Id] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- Tabela: ClienteADM (Cadastro do Cliente)
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ClienteADM](
	[Id] [int] NOT NULL,
	[nome] [varchar](50) NOT NULL,
	[e-mail] [varchar](50) NOT NULL,
	[endereco] [varchar](50) NOT NULL,
	[cpf] [nchar](20) NOT NULL,
	CONSTRAINT [PK_ClienteADM] PRIMARY KEY CLUSTERED 
	(
		[Id] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- Tabela: Rastreio_Cliente (Rastreamento do Pedido do Cliente)
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Rastreio_Cliente](
	[Id] [varchar](50) NOT NULL,
	[Data_Rastreio] [date] NOT NULL,
	[Status] [varchar](50) NOT NULL,
	CONSTRAINT [PK_Rastreio_Cliente] PRIMARY KEY CLUSTERED 
	(
		[Id] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

----------------------------------------------------------------------------------------------------
--                                    TABELAS DE PRODUTOS E CATEGORIAS
----------------------------------------------------------------------------------------------------

-- Tabela: Produto_Cliente
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Produto_Cliente](
	[Id] [varchar](50) NOT NULL,
	[Nome] [varchar](100) NOT NULL,
	[Descricao] [varchar](200) NOT NULL,
	[DT_Validade] [date] NOT NULL,
	CONSTRAINT [PK_Produto_Cliente] PRIMARY KEY CLUSTERED 
	(
		[Id] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- Tabela: ProdutoADM (Cadastro de Produto do Administrador)
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProdutoADM](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[nome] [varchar](100) NOT NULL,
	[descricao] [varchar](100) NOT NULL,
	[DT_Validade] [date] NOT NULL,
	CONSTRAINT [PK_ProdutoADM] PRIMARY KEY CLUSTERED 
	(
		[Id] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- Tabela: Categoria_Cliente
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Categoria_Cliente](
	[Id] [varchar](50) NOT NULL,
	[Produto] [varchar](50) NOT NULL,
	CONSTRAINT [PK_Categoria_Cliente] PRIMARY KEY CLUSTERED 
	(
		[Id] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- Tabela: CategoriaADM (Cadastro de Categoria do Administrador)
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CategoriaADM](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[produto] [varchar](100) NOT NULL,
	CONSTRAINT [PK_CategoriaADM] PRIMARY KEY CLUSTERED 
	(
		[Id] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

----------------------------------------------------------------------------------------------------
--                                      TABELAS DE FORNECEDORES
----------------------------------------------------------------------------------------------------

-- Tabela: Fornecedor_Cliente
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Fornecedor_Cliente](
	[Id] [varchar](50) NOT NULL,
	[CNPJ] [varchar](50) NOT NULL,
	[Nome] [varchar](50) NOT NULL,
	[Endereco] [varchar](100) NOT NULL,
	[Telefone] [varchar](50) NOT NULL,
	CONSTRAINT [PK_Fornecedor_Cliente] PRIMARY KEY CLUSTERED 
	(
		[Id] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- Tabela: FornecedorADM (Cadastro de Fornecedor do Administrador)
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FornecedorADM](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[CNPJ] [varchar](100) NOT NULL,
	[nome] [varchar](100) NOT NULL,
	[endereco] [varchar](50) NOT NULL,
	[telefone] [varchar](12) NOT NULL,
	CONSTRAINT [PK_FornecedorADM] PRIMARY KEY CLUSTERED 
	(
		[id] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

----------------------------------------------------------------------------------------------------
--                                      TABELAS ADMINISTRATIVAS
----------------------------------------------------------------------------------------------------

-- Tabela: RastreadorADM (Rastreamento Administrativo/Interno)
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RastreadorADM](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Data_Rastreio] [date] NOT NULL,
	[status] [varchar](50) NOT NULL,
	CONSTRAINT [PK_RastreioADM] PRIMARY KEY CLUSTERED 
	(
		[Id] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- Tabela: UsuarioADM (Usuários do Sistema/Administradores)
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UsuarioADM](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[nome] [varchar](100) NOT NULL,
	[senha] [varchar](255) NOT NULL,
	CONSTRAINT [PK_UsuarioADM] PRIMARY KEY CLUSTERED 
	(
		[Id] ASC
	)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
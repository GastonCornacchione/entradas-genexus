CREATE TABLE [FacturaProducto] ([FacturaId] smallint NOT NULL , [ProductoId] smallint NOT NULL , [ProductoNombre] nchar(20) NOT NULL , [ProductoTipo] smallint NOT NULL , [ProductoPrecio] smallint NOT NULL , [ProductoCantidad] smallint NOT NULL , PRIMARY KEY([FacturaId], [ProductoId]));

CREATE TABLE [Factura] ([FacturaId] smallint NOT NULL , [FacturaFecha] datetime NOT NULL , [ClienteId] smallint NOT NULL , [EspectaculoId] smallint NOT NULL , PRIMARY KEY([FacturaId]));
CREATE NONCLUSTERED INDEX [IFACTURA1] ON [Factura] ([EspectaculoId] );
CREATE NONCLUSTERED INDEX [IFACTURA2] ON [Factura] ([ClienteId] );

CREATE TABLE [TipoEspectaculo] ([TipoEspectaculoId] smallint NOT NULL IDENTITY(1,1), [TipoEspectaculoNombre] nchar(20) NOT NULL , [TipoEspectaculoImage] VARBINARY(MAX) NOT NULL , [TipoEspectaculoImage_GXI] varchar(2048) NULL , PRIMARY KEY([TipoEspectaculoId]));

CREATE TABLE [Invitacion] ([InvitacionId] smallint NOT NULL IDENTITY(1,1), [ClienteId] smallint NOT NULL , [EspectaculoId] smallint NOT NULL , [SectorId] smallint NOT NULL , [InvitacionDate] datetime NOT NULL , PRIMARY KEY([InvitacionId]));
CREATE NONCLUSTERED INDEX [IINVITACION2] ON [Invitacion] ([EspectaculoId] ,[SectorId] );
CREATE NONCLUSTERED INDEX [IINVITACION1] ON [Invitacion] ([ClienteId] );

CREATE TABLE [Cliente] ([ClienteId] smallint NOT NULL IDENTITY(1,1), [ClienteNombre] nchar(20) NOT NULL , [ClienteEmail] nvarchar(100) NOT NULL , [PaisId] smallint NOT NULL , PRIMARY KEY([ClienteId]));
CREATE NONCLUSTERED INDEX [ICLIENTE1] ON [Cliente] ([PaisId] );

CREATE TABLE [Entrada] ([EntradaId] smallint NOT NULL IDENTITY(1,1), [EntradaFecha] datetime NOT NULL , [ClienteId] smallint NOT NULL , [EspectaculoId] smallint NOT NULL , [SectorId] smallint NOT NULL , PRIMARY KEY([EntradaId]));
CREATE NONCLUSTERED INDEX [IENTRADA1] ON [Entrada] ([EspectaculoId] ,[SectorId] );
CREATE NONCLUSTERED INDEX [IENTRADA3] ON [Entrada] ([ClienteId] );

CREATE TABLE [EspectaculoSector] ([EspectaculoId] smallint NOT NULL , [SectorId] smallint NOT NULL , [SectorPrecio] smallint NOT NULL , PRIMARY KEY([EspectaculoId], [SectorId]));

CREATE TABLE [Espectaculo] ([EspectaculoId] smallint NOT NULL IDENTITY(1,1), [EspectaculoNombre] nchar(20) NOT NULL , [EspectaculoDescripcion] nchar(20) NOT NULL , [EspectaculoDate] datetime NOT NULL , [EspectaculoImage] VARBINARY(MAX) NOT NULL , [EspectaculoImage_GXI] varchar(2048) NULL , [EspectaculoPaisOrigenId] smallint NOT NULL , [LugarId] smallint NOT NULL , [TipoEspectaculoId] smallint NOT NULL , PRIMARY KEY([EspectaculoId]));
CREATE NONCLUSTERED INDEX [IESPECTACULO4] ON [Espectaculo] ([LugarId] );
CREATE NONCLUSTERED INDEX [IESPECTACULO3] ON [Espectaculo] ([TipoEspectaculoId] );
CREATE NONCLUSTERED INDEX [IESPECTACULO1] ON [Espectaculo] ([EspectaculoPaisOrigenId] );

CREATE TABLE [LugarSector] ([LugarId] smallint NOT NULL , [SectorId] smallint NOT NULL , [SectorNombre] nchar(20) NOT NULL , [SectorCapacidadMax] smallint NOT NULL , PRIMARY KEY([LugarId], [SectorId]));

CREATE TABLE [Lugar] ([LugarId] smallint NOT NULL IDENTITY(1,1), [LugarNombre] nchar(20) NOT NULL , [PaisId] smallint NOT NULL , [LugarImage] VARBINARY(MAX) NOT NULL , [LugarImage_GXI] varchar(2048) NULL , PRIMARY KEY([LugarId]));
CREATE NONCLUSTERED INDEX [ILUGAR1] ON [Lugar] ([PaisId] );

CREATE TABLE [Pais] ([PaisId] smallint NOT NULL IDENTITY(1,1), [PaisNombre] nchar(20) NOT NULL , [PaisImage] VARBINARY(MAX) NOT NULL , [PaisImage_GXI] varchar(2048) NULL , PRIMARY KEY([PaisId]));
CREATE UNIQUE NONCLUSTERED INDEX [IPAISNOMBRE] ON [Pais] ([PaisNombre] );

CREATE VIEW [Pase] AS SELECT [EntradaId] AS PaseId, 1 AS PaseTipo, [ClienteId] AS ClienteId, [EspectaculoId] AS EspectaculoId, [EntradaFecha] AS PaseDate, [SectorId] AS SectorId FROM [Entrada] UNION SELECT [InvitacionId] AS PaseId, 2 AS PaseTipo, [ClienteId] AS ClienteId, [EspectaculoId] AS EspectaculoId, [InvitacionDate] AS PaseDate, [SectorId] AS SectorId FROM [Invitacion];

ALTER TABLE [Lugar] ADD CONSTRAINT [ILUGAR1] FOREIGN KEY ([PaisId]) REFERENCES [Pais] ([PaisId]);

ALTER TABLE [LugarSector] ADD CONSTRAINT [ILUGARSECTOR1] FOREIGN KEY ([LugarId]) REFERENCES [Lugar] ([LugarId]);

ALTER TABLE [Espectaculo] ADD CONSTRAINT [IESPECTACULO4] FOREIGN KEY ([LugarId]) REFERENCES [Lugar] ([LugarId]);
ALTER TABLE [Espectaculo] ADD CONSTRAINT [IESPECTACULO3] FOREIGN KEY ([TipoEspectaculoId]) REFERENCES [TipoEspectaculo] ([TipoEspectaculoId]);
ALTER TABLE [Espectaculo] ADD CONSTRAINT [IESPECTACULO1] FOREIGN KEY ([EspectaculoPaisOrigenId]) REFERENCES [Pais] ([PaisId]);

ALTER TABLE [EspectaculoSector] ADD CONSTRAINT [IESPECTACULOSECTOR1] FOREIGN KEY ([EspectaculoId]) REFERENCES [Espectaculo] ([EspectaculoId]);

ALTER TABLE [Entrada] ADD CONSTRAINT [IENTRADA3] FOREIGN KEY ([ClienteId]) REFERENCES [Cliente] ([ClienteId]);
ALTER TABLE [Entrada] ADD CONSTRAINT [IENTRADA1] FOREIGN KEY ([EspectaculoId], [SectorId]) REFERENCES [EspectaculoSector] ([EspectaculoId], [SectorId]);

ALTER TABLE [Cliente] ADD CONSTRAINT [ICLIENTE1] FOREIGN KEY ([PaisId]) REFERENCES [Pais] ([PaisId]);

ALTER TABLE [Invitacion] ADD CONSTRAINT [IINVITACION1] FOREIGN KEY ([ClienteId]) REFERENCES [Cliente] ([ClienteId]);
ALTER TABLE [Invitacion] ADD CONSTRAINT [IINVITACION2] FOREIGN KEY ([EspectaculoId], [SectorId]) REFERENCES [EspectaculoSector] ([EspectaculoId], [SectorId]);

ALTER TABLE [Factura] ADD CONSTRAINT [IFACTURA2] FOREIGN KEY ([ClienteId]) REFERENCES [Cliente] ([ClienteId]);
ALTER TABLE [Factura] ADD CONSTRAINT [IFACTURA1] FOREIGN KEY ([EspectaculoId]) REFERENCES [Espectaculo] ([EspectaculoId]);

ALTER TABLE [FacturaProducto] ADD CONSTRAINT [IFACTURAPRODUCTO1] FOREIGN KEY ([FacturaId]) REFERENCES [Factura] ([FacturaId]);


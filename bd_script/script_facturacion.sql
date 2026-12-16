CREATE TABLE sma_sucursal_fel_config (
  id int NOT NULL AUTO_INCREMENT,
  sucursal_id int NOT NULL COMMENT 'ID de la sucursal vinculada',
  
  -- Credenciales y Entorno --
  api_key varchar(255)  COMMENT 'Token de acceso del PAC (TotalDoc)',
  ambiente tinyint(1) DEFAULT '0' COMMENT '0: Pruebas (Sandbox), 1: Producción',
  procedimiento tinyint(1) DEFAULT '2' COMMENT '1: FEL, 2: Manual local',
  
  -- Datos Fiscales del Emisor (Requeridos por TotalDoc) --
  nit_emisor varchar(20) COMMENT 'NIT registrado y autorizado',
  codigo_establecimiento int  DEFAULT '1',
  nombre_emisor varchar(150)  COMMENT 'Nombre o Razón Social',
  nombre_comercial varchar(150) ,
  correo_emisor varchar(150) ,
  
  -- Ubicación Fiscal --
  direccion varchar(250) ,
  codigo_postal varchar(10) DEFAULT '0',
  municipio varchar(100) ,
  departamento varchar(100) ,
  
  -- Regímenes y Frases (Requeridos por el XML) --
  tipo_contribuyente varchar(10) DEFAULT 'FACT' COMMENT 'FACT, FCAM, FPEQ, etc.',
  afiliacion_iva varchar(10) DEFAULT 'GEN' COMMENT 'GEN, EXE, PEQ, etc.',
  codigo_frase int COMMENT 'Ej: 1 (Pagos trimestrales)',
  codigo_escenario int COMMENT 'Ej: 1',
  
  -- Control de Auditoría --
  status tinyint(1) DEFAULT '0' COMMENT '1: Activo, 0: Inactivo',
  created_at datetime DEFAULT CURRENT_TIMESTAMP,
  updated_at datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  PRIMARY KEY (id)  
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



INSERT INTO sma_sucursal_fel_config (sucursal_id,api_key,ambiente,procedimiento,nit_emisor,codigo_establecimiento,nombre_emisor,nombre_comercial,correo_emisor,direccion,codigo_postal,municipio,departamento,tipo_contribuyente,afiliacion_iva,codigo_frase,codigo_escenario,status,created_at,updated_at) VALUES
   (1,'23f06f925afa9437d056accee185d8c2d74cc0c4',0,1,'1514318',1,'MENFIL','PRUEBA BOLSONES 11','FARMACIAELAHORRO@GMAIL.COM','3 AVENIDA, 4-028, ZONA 1, CANTÓN SAN MIGUEL, MALACATÁN, SAN MARCOS','12015','MALACATáN','SAN MARCOS','FACT','GEN',1,1,1,'2026-07-29 15:31:53','2026-07-30 11:05:37'),
   (2,'23f06f925afa9437d056accee185d8c2d74cc0c4',0,1,'1514318',1,'MENFIL','PRUEBA BOLSONES','FARMACIAELAHORRO@GMAIL.COM','3 AVENIDA, 4-028, ZONA 1, CANTÓN SAN MIGUEL, MALACATÁN, SAN MARCOS','12015','MALACATáN','SAN MARCOS','FACT','GEN',1,1,1,'2026-07-29 15:32:01','2026-07-29 15:32:01');



-- 1. Tabla de Tipos de Frases (Ajustada según catálogo)
CREATE TABLE `sma_fel_frases` (
  `id` int NOT NULL AUTO_INCREMENT,
  `codigo_frase` int NOT NULL COMMENT 'Ej: 1, 2, 3...',
  `nombre` varchar(150) NOT NULL COMMENT 'Ej: Frase de retención del ISR',
  `descripcion` text COMMENT 'Explicación del uso de la frase',
  `status` tinyint(1) DEFAULT '1' COMMENT '1: Activo, 0: Inactivo',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Tabla de Escenarios (Ajustada según catálogo)
CREATE TABLE `sma_fel_escenarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `codigo_frase` int NOT NULL COMMENT 'Relación con sma_fel_frases',
  `codigo_escenario` int NOT NULL COMMENT 'Ej: 1, 2, 3...',
  `escenario` text NOT NULL COMMENT 'Descripción del escenario',
  `texto_a_colocar` text NOT NULL COMMENT 'El texto exacto que exige la SAT',
  `status` tinyint(1) DEFAULT '1' COMMENT '1: Activo, 0: Inactivo',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Tabla de Afiliaciones IVA (La mantenemos igual, es perfecta)
CREATE TABLE `sma_afiliacionesiva` (
  `id` int NOT NULL AUTO_INCREMENT,
  `codigoafiliacion` varchar(10) NOT NULL COMMENT 'Ej: GEN, EXE, PEQ',
  `nomafiliacion` varchar(50) NOT NULL,
  `status` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- 4. Tabla de Mensajes y Validaciones
-- Basada en FEL-CATALOGO-MENSAJES
CREATE TABLE `sma_fel_mensajes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) NOT NULL COMMENT 'Ej: FEL_RCP000',
  `validacion` text NOT NULL COMMENT 'Regla que dispara el error/éxito',
  `mensaje` text NOT NULL COMMENT 'Mensaje a mostrar al usuario',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_codigo_mensaje` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Tabla de Unidades Gravables e Impuestos
-- Basada en FEL-CATALOGO-UNIDADES-GRAVABLES
CREATE TABLE `sma_fel_unidades_gravables` (
  `id` int NOT NULL AUTO_INCREMENT,
  `impuesto` varchar(50) NOT NULL COMMENT 'Ej: IVA, PETROLEO, BOMBEROS',
  `codigo_unidad_gravable` int DEFAULT NULL COMMENT 'Puede ser nulo para Tasa Municipal',
  `nombre_unidad_gravable` text NOT NULL,
  `nombre_corto` varchar(100) NOT NULL,
  `opera_sobre_casilla` varchar(50) DEFAULT NULL COMMENT 'MontoGravable o CantidadUnidadesGravables',
  `factor` decimal(10,4) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `sma_fel_tipo_dte` (
  `id` int NOT NULL AUTO_INCREMENT,
  `codigo` varchar(10) NOT NULL COMMENT 'Ej: FACT, FCAM, FPEQ',
  `status` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_codigo_dte` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;







-- --------------------------------------------------------
-- POBLAR: Tipos de Documento (Tipo de Contribuyente)
-- --------------------------------------------------------
INSERT INTO `sma_fel_tipo_dte` (`codigo`) VALUES 
('CAIS'), ('CIVA'), ('FACT'), ('FCAP'), ('FCAM'), 
('FPEQ'), ('FESP'), ('FACA'), ('FCCA'), ('FAPE'), 
('FCPE'), ('FAAE'), ('FCAE'), ('NABN'), ('NCRE'), 
('NDEB'), ('NEV'), ('RANT'), ('RDON'), ('RECI');


-- --------------------------------------------------------
-- POBLAR: Afiliaciones IVA
-- --------------------------------------------------------
INSERT INTO `sma_afiliacionesiva` (`codigoafiliacion`, `nomafiliacion`) VALUES
('GEN', 'REGIMEN GENERAL'),
('PEQ', 'PEQUEÑO CONTRIBUYENTE'),
('EXE', 'EXENTO – CONPATIBILIDAD PREVIO 2019-03-01'),
('PEE', 'PEQUEÑO CONTRIBUYENTE ELECTRONICO'),
('AGR', 'CONTRIBUYENTE AGROPECUARIO'),
('AGE', 'CONTRIBUYENTE AGROPECUARIO ELECTRONICO');


-- --------------------------------------------------------
-- POBLAR: Frases
-- --------------------------------------------------------
INSERT INTO `sma_fel_frases` (`codigo_frase`, `nombre`) VALUES
(1, 'FRASE DE RETENCION DEL ISR'),
(2, 'FRASE DE AGENTE DE RETENCIÓN DEL IVA'),
(3, 'FRASE DE NO GENERA DERECHO A CRÉDITO FISCAL DEL IVA'),
(4, 'FRASE DE EXENTO O NO AFECTA AL IVA'),
(5, 'FRASE DE FACTURA ESPECIAL'),
(6, 'FRASE DE CONTRIBUYENTE AGROPECUARIO'),
(7, 'FRASE DE REGÍMENES ELECTRONICOS');


-- --------------------------------------------------------
-- POBLAR: Escenarios
-- --------------------------------------------------------
INSERT INTO `sma_fel_escenarios` (`codigo_frase`, `codigo_escenario`, `escenario`, `texto_a_colocar`) VALUES
(1, 1, 'SUJETO A PAGOS TRIMESTRALES ISR', 'SUJETO A PAGOS TRIMESTRALES ISR'),
(1, 2, 'SUJETO A RETENCION TRIMESTRALES ISR', 'SUJETO A RETENCION TRIMESTRALES ISR'),
(1, 3, 'SUJETO A PAGO DIRECTO ISR', 'SUJETO A PAGO DIRECTO ISR'),
(1, 4, 'EXENTO DEL ISR', 'EXENTO DEL ISR'),
(2, 1, 'ES AGENTE DE RETENCIÓN DEL IVA', 'ES AGENTE DE RETENCIÓN DEL IVA'),
(3, 1, 'EL CONTRIBUYENTE ESTÁ AFILIADO AL IVA, EN CUALQUIERA DE ESTOS REGIMENES: PEQUEÑO CONTRIBUYENTE, CONTRIBUYENTE AGROPEGUARIO, PEQUEÑO CONTRIBUYENTE RÉGIMEN ELECTRÓNICO, CONTRIBUYENTE AGROPECUARIO RÉGIMEN ELECTRÓNICO ESPECIAL', 'EL CONTRIBUYENTE ESTÁ AFILIADO AL IVA, EN CUALQUIERA DE ESTOS REGIMENES: PEQUEÑO CONTRIBUYENTE...'),
(4, 1, 'EXPORTACIONES.', 'EXPORTACIONES.'),
(4, 2, 'SERVICIOS QUE PRESTEN LAS INSTITUCIONES FISCALIZADAS POR LA SUPERINTENDENCIA DE BANCOS', 'SERVICIOS QUE PRESTEN LAS INSTITUCIONES FISCALIZADAS POR LA SUPERINTENDENCIA DE BANCOS'),
(4, 3, 'VENTAS DE COOPERATIVAS', 'VENTAS DE COOPERATIVAS'),
(4, 4, 'DONACIONES A ASOCIACIONES, FUNDACIONES E INSTITUCIONES, EDUCATIVAS', 'DONACIONES A ASOCIACIONES, FUNDACIONES E INSTITUCIONES, EDUCATIVAS'),
(4, 5, 'PAGOS POR EL DERECHO DE SER MIEMBRO Y LAS CUOTAS PERIÓDICAS A LAS ASOCIACIONES O INSTITUCIONES SOCIALES, GREMIALES, CULTURALES, CIENTÍFICAS, EDUCATIVAS Y DEPORTIVAS, ASÍ COMO A LOS COLEGIOS DE PROFESIONALES Y LOS PARTIDOS POLÍTICOS.', 'PAGOS POR EL DERECHO DE SER MIEMBRO Y LAS CUOTAS PERIÓDICAS...'),
(4, 6, 'SERVICIOS EXENTOS QUE PRESTAN LAS ASOCIACIONES', 'SERVICIOS EXENTOS QUE PRESTAN LAS ASOCIACIONES'),
(4, 7, 'VENTA DE ACTIVOS DE BANCOS O SOCIEDADES', 'VENTA DE ACTIVOS DE BANCOS O SOCIEDADES'),
(4, 8, 'SERVICIOS EXENTOS CENTROS EDUCATIVOS PRIVADOS EN LO QUE RESPECTA A LA MATRÍCULA DE INSCRIPCIÓN, COLEGIATURAS Y DERECHOS DE EXAMEN', 'SERVICIOS EXENTOS CENTROS EDUCATIVOS PRIVADOS...'),
(4, 9, 'MEDICAMENTOS. CUANDO UNA COMPAÑÍA FARMACÉUTICA LE VENDE MEDICAMENTOS GENÉRICOS O ANTIRRETROVIRALES', 'MEDICAMENTOS. CUANDO UNA COMPAÑÍA FARMACÉUTICA...'),
(4, 10, 'VEHÍCULOS', 'VEHÍCULOS'),
(4, 11, 'VENTAS MAQUILAS', 'VENTAS MAQUILAS'),
(4, 12, 'VENTAS ZONAS FRANCAS', 'VENTAS ZONAS FRANCAS'),
(4, 13, 'VENTA DE VIVIENDA', 'VENTA DE VIVIENDA'),
(4, 14, 'VENTA DE TÍTULOS Y ACCIONES', 'VENTA DE TÍTULOS Y ACCIONES'),
(4, 15, 'VENTA AL MENUDEO EN MERCADOS', 'VENTA AL MENUDEO EN MERCADOS'),
(4, 16, 'VENTAS Y SERVICIOS UNIVERSIDADES', 'VENTAS Y SERVICIOS UNIVERSIDADES'),
(4, 17, 'VENTAS USUARIOS ZOLIC', 'VENTAS USUARIOS ZOLIC'),
(4, 18, 'VENTAS A EXENTOS CON RESOLUCIÓN ESPECÍFICA', 'VENTAS A EXENTOS CON RESOLUCIÓN ESPECÍFICA'),
(4, 19, 'FALTANTE DE INVENTARIO DE BIENES PERECEDEROS', 'FALTANTE DE INVENTARIO DE BIENES PERECEDEROS'),
(4, 20, 'APORTES SOCIEDADES DE EMPRENDIMIENTO', 'APORTES SOCIEDADES DE EMPRENDIMIENTO'),
(5, 1, 'FRASE AL DTE DE TIPO FACTURA ESPECIAL', 'FRASE AL DTE DE TIPO FACTURA ESPECIAL'),
(6, 1, 'EL CONTRIBUYENTE ESTÁ AFILIADO AL IVA EN EL RÉGIMEN ESPECIAL DE CONTRIBUYENTE AGROPEGUARIO', 'EL CONTRIBUYENTE ESTÁ AFILIADO AL IVA EN EL RÉGIMEN ESPECIAL DE CONTRIBUYENTE AGROPEGUARIO'),
(6, 2, 'EL CONTRIBUYENTE ESTÁ AFILIADO AL IVA EN EL RÉGIMEN ESPECIAL DE CONTRIBUYENTE AGROPECUARIO Y SU FORMA DE PAGO DEL IMPUESTO ES EL 5% SOBRE LAS UTILIDADES', 'EL CONTRIBUYENTE ESTÁ AFILIADO AL IVA EN EL RÉGIMEN ESPECIAL DE CONTRIBUYENTE AGROPECUARIO Y SU FORMA DE PAGO DEL IMPUESTO ES EL 5% SOBRE LAS UTILIDADES'),
(7, 1, 'EL CONTRIBUYENTE ESTÁ AFILIADO AL IVA EN EL RÉGIMEN ELECTRÓNICO DE PEQUEÑO CONTRIBUYENTE', 'EL CONTRIBUYENTE ESTÁ AFILIADO AL IVA EN EL RÉGIMEN ELECTRÓNICO DE PEQUEÑO CONTRIBUYENTE'),
(7, 2, 'EL CONTRIBUYENTE ESTÁ AFILIADO AL IVA EN EL RÉGIMEN ELECTRÓNICO ESPECIAL DE CONTRIBUYENTE AGROPEGUARIO', 'EL CONTRIBUYENTE ESTÁ AFILIADO AL IVA EN EL RÉGIMEN ELECTRÓNICO ESPECIAL DE CONTRIBUYENTE AGROPEGUARIO');



ALTER TABLE `sma_companies`
ADD COLUMN `documcliente` varchar(30) DEFAULT 'NIT' COMMENT 'Tipo de doc: NIT, CUI, CF' AFTER `vat_no`,
ADD COLUMN `dnicliente` varchar(30) DEFAULT 'CF' COMMENT 'Número real del cliente' AFTER `documcliente`,
ADD COLUMN `id_departamento` int DEFAULT NULL COMMENT 'ID del departamento' AFTER `state`,
ADD COLUMN `id_municipio` int DEFAULT NULL COMMENT 'ID del municipio' AFTER `id_departamento`;




ALTER TABLE `sma_sales`
ADD COLUMN `tipo_documento_venta` varchar(20) DEFAULT 'ticket' COMMENT 'ticket o factura',
ADD COLUMN `fel_uuid` varchar(100) DEFAULT NULL,
ADD COLUMN `fel_serie` varchar(50) DEFAULT NULL,
ADD COLUMN `fel_numero` varchar(50) DEFAULT NULL,
ADD COLUMN `fel_pdf_url` varchar(255) DEFAULT NULL;



-- ===================================================

ALTER TABLE `sma_companies`
ADD COLUMN `valido_fel` tinyint(1) DEFAULT 0 COMMENT '0: No válido/No verificado, 1: Válido para FEL' AFTER `dnicliente`;







[21:27, 4/8/2026] Joaquín System: 1) seria lo del tema de consulta de NIT O CUI que tiene el POS al momento de vender
[21:28, 4/8/2026] Joaquín System: una opcion muy importante para validar si el NIT es correcto en SAT
[21:28, 4/8/2026] Joaquín System: antes de proceder a realizar la factura FEL
[21:29, 4/8/2026] Joaquín System: Ya que si no existe manda una sms de que no existe

[21:30, 4/8/2026] Joaquín System: 2) al consultar el nit y este correcto, tendra que ir a guardarse a la misma tabla del modulo clientes
[21:30, 4/8/2026] Joaquín System: si hace una factura

[21:36, 4/8/2026] Joaquín System: 3) debe haber un reporte con el listado de facturas emitidas FEL
[21:36, 4/8/2026] Joaquín System: con la opcion de reimprimir la factura

[21:44, 4/8/2026] Joaquín System: 4) las ventas que se hacen tanto en el POS, como de ventas administrativo, deberan tener la opcion en acciones
[21:44, 4/8/2026] Joaquín System: de convertir esa venta en FACTURA ELECTRONICA

CREATE TABLE sma_product_presentations (
  id           INT(11)       NOT NULL AUTO_INCREMENT,
  product_id   INT(11)       NOT NULL,
  unit_id      INT(11)       DEFAULT NULL,       -- FK a tabla units existente
  name         VARCHAR(100)  NOT NULL,           -- "Caja x50", "Docena", "Blister x6"
  factor       DECIMAL(10,4) NOT NULL,           -- 50 = 50 unidades base
  price        DECIMAL(15,4) DEFAULT NULL,       -- NULL = precio_base * factor
  barcode      VARCHAR(100)  DEFAULT NULL,
  is_default   TINYINT(1)    NOT NULL DEFAULT 0,
  sort_order   TINYINT(3)    NOT NULL DEFAULT 0,
  status       TINYINT(1)    NOT NULL DEFAULT 1,
  created_at   DATETIME      DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_pp_product (product_id),
  KEY idx_pp_barcode (barcode),
  CONSTRAINT fk_pp_product
    FOREIGN KEY (product_id) REFERENCES sma_products (id) ON DELETE CASCADE,
  CONSTRAINT fk_pp_unit
    FOREIGN KEY (unit_id) REFERENCES sma_units (id) ON DELETE SET NULL
) ;



ALTER TABLE sma_sale_items
  ADD COLUMN presentation_id     INT(11)       DEFAULT NULL      ,
  ADD COLUMN presentation_factor DECIMAL(10,4) NOT NULL DEFAULT 1 ,
  ADD COLUMN presentation_label  VARCHAR(100)  DEFAULT NULL      ;


ALTER TABLE sma_sale_items
  ADD KEY idx_si_presentation (presentation_id);



INSERT IGNORE INTO sma_units (name) VALUES
  ('BLISTER'),
  ('PAQUETE'),
  ('MEDIA CAJA'),
  ('FARDO'),
  ('MAYORISTA');

  ALTER TABLE sma_products ADD COLUMN supplier_price DECIMAL(25,4) NULL DEFAULT '0.0000' AFTER supplier5price;






  -- - NUEVO SCRIPT

  ALTER TABLE sma_product_presentations ADD tipo VARCHAR(4) NOT NULL DEFAULT 'PRE' AFTER product_id; 


DROP TABLE sma_product_presentations;
  CREATE TABLE sma_product_presentations (
  id           INT(11)       NOT NULL AUTO_INCREMENT,
  product_id   INT(11)       NOT NULL,
  tipo         varchar(4) DEFAULT 'PRE', 
  unit_id      INT(11)       DEFAULT 1,  
  name         VARCHAR(100)  DEFAULT NULL, 
  factor       DECIMAL(10,4) DEFAULT 0, 
  factor_limit DECIMAL(10,4) DEFAULT 0,      
  price        DECIMAL(15,4) DEFAULT NULL,    
  is_default   TINYINT(1)    DEFAULT 0,
  sort_order   TINYINT(3)    DEFAULT 0,
  status       TINYINT(1)    DEFAULT 1,
  created_at   DATETIME      DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;




-- ADICIONAR CAMPO
  ALTER TABLE sma_product_presentations ADD calculo_mayorista VARCHAR(2) NOT NULL DEFAULT 'NO' AFTER sort_order;




  ALTER TABLE sma_permissions ADD sales_cobro_mayorista TINYINT(1) NOT NULL DEFAULT '0' AFTER sales-return_sales;

ALTER TABLE `sma_permissions` ADD `products_registra_imei` TINYINT(1) NOT NULL DEFAULT '0' AFTER `products-price`;








CREATE TABLE sma_imei (
  id int NOT NULL AUTO_INCREMENT,
  numeroimei varchar(20) ,
  observaciones text,
  estadoimei TINYINT(1)  DEFAULT 1,
  codsucursal TINYINT(1) DEFAULT 1,
  id_detalle_venta int DEFAULT 0,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;


INSERT INTO sma_imei (numeroimei, observaciones, estadoimei, codsucursal) VALUES
('860294045582911', 'IMEI de prueba 1', 1, 1),
('354829091124856', 'IMEI de prueba 2', 1, 1),
('990000862471853', 'IMEI de prueba 3', 1, 1),
('359202084175922', 'IMEI de prueba 4', 1, 1),
('867492038591024', 'IMEI de prueba 5', 1, 1),
('448291047582910', 'IMEI de prueba 6', 1, 1),
('352941095820194', 'IMEI de prueba 7', 1, 1),
('860934049201945', 'IMEI de prueba 8', 1, 1),
('358291084752910', 'IMEI de prueba 9', 1, 1),
('990003847592019', 'IMEI de prueba 10', 1, 1),
('862049058201948', 'IMEI de prueba 11', 1, 1),
('354729104857291', 'IMEI de prueba 12', 1, 1),
('449201948572910', 'IMEI de prueba 13', 1, 1),
('359102948572019', 'IMEI de prueba 14', 1, 1),
('867291048572910', 'IMEI de prueba 15', 1, 1),
('352049105829104', 'IMEI de prueba 16', 1, 1),
('990001948572019', 'IMEI de prueba 17', 1, 1),
('860294058291049', 'IMEI de prueba 18', 1, 1),
('358102948572910', 'IMEI de prueba 19', 1, 1),
('447291048572910', 'IMEI de prueba 20', 1, 1),
('353049105829104', 'IMEI de prueba 21', 1, 1),
('861029485729104', 'IMEI de prueba 22', 1, 1),
('354920194857291', 'IMEI de prueba 23', 1, 1),
('990002948572019', 'IMEI de prueba 24', 1, 1),
('867102948572910', 'IMEI de prueba 25', 1, 1),
('352104910582910', 'IMEI de prueba 26', 1, 1),
('448102948572910', 'IMEI de prueba 27', 1, 1),
('358302948572910', 'IMEI de prueba 28', 1, 1),
('860394058291049', 'IMEI de prueba 29', 1, 1),
('355029104857291', 'IMEI de prueba 30', 1, 1);







ALTER TABLE `sma_products` ADD `impuestos` INT NOT NULL DEFAULT '0' AFTER `hide_pos`;

ALTER TABLE `sma_sale_items` ADD `porcentaje_impuesto` INT NOT NULL DEFAULT '0' AFTER `presentation_label`;
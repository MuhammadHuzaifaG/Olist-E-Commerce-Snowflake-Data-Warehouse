use role sysadmin;
-- WAREHOUSE
CREATE WAREHOUSE IF NOT EXISTS OLIST_INGEST_WH
    WAREHOUSE_SIZE ='XSMALL'
    AUTO_SUSPEND = 60 -- IN SEC
    AUTO_RESUME= TRUE
    INITIALLY_SUSPENDED = false
    COMMENT = 'BASIC WAREHOUSE WITH XSMALL SIZE';

USE WAREHOUSE OLIST_INGEST_WH;
CREATE DATABASE IF NOT EXISTS OLIST_LAKEHOUSE_DB;
USE OLIST_LAKEHOUSE_DB;
-- SCHEMA 
CREATE SCHEMA IF NOT EXISTS OLIST_LAKEHOUSE_DB.LANDING_RAW;
CREATE SCHEMA IF NOT EXISTS OLIST_LAKEHOUSE_DB.CURATED_CORE;
CREATE SCHEMA IF NOT EXISTS OLIST_LAKEHOUSE_DB.ANALYTICS_MART;
USE SCHEMA OLIST_LAKEHOUSE_DB.LANDING_RAW;
--TRANSIENT TABLE
CREATE OR REPLACE TRANSIENT TABLE raw_customers (
    customer_id varchar(34),
    customer_unique_id varchar(34),
    customer_zip_code_prefix varchar(20),
    customer_city varchar(20),
    customer_state varchar(20)
);
CREATE OR REPLACE TRANSIENT TABLE raw_geolocation(
    geolocation_zip_code_prefix varchar(20),
    geolocation_lat varchar(32),
    geolocation_lang varchar(32),
    geolocation_city varchar(100),
    geolocation_state varchar(16)
);
CREATE OR REPLACE TRANSIENT TABLE raw_order_items(
    order_id varchar(64),
    order_item_id varchar(64),
    product_id varchar(32),
    seller_id varchar(64),
    shipping_limit_date varchar(32),
    price varchar(64),
    freight_value varchar(32)
);
CREATE OR REPLACE TRANSIENT TABLE raw_order_payments(
    order_id varchar(64),
    payment_sequential varchar(32),
    payment_type varchar(40),
    payment_installments varchar(20),
    payment_value varchar(32)
);
CREATE OR REPLACE TRANSIENT TABLE raw_order_reviews(
    review_id varchar(64),
    order_id varchar(64),
    review_score varchar(20),
    review_comment_title varchar(500),
    review_comment_message varchar(4000),
    review_creation_date varchar(40),
    review_answer_timestamp varchar(20)
);
CREATE OR REPLACE TRANSIENT TABLE raw_orders(
    order_id varchar(64),
    customer_id varchar(64),
    order_status varchar(32),
    order_purchase_timestamp varchar(40),
    order_approved_at varchar(40),
    order_delivered_at_carrier_date varchar(40),
    order_delivered_customer_date varchar(40),
    order_estimated_delivery_date varchar(40)
);
CREATE OR REPLACE TRANSIENT TABLE raw_products(
    product_id varchar(64),
    product_category_name varchar(120),
    product_name_length varchar(20),
    product_description_length varchar(20),
    product_photos_qty varchar(20),
    product_weight_g varchar(20),
    product_length_cm varchar(20),
    product_height_cm varchar(20),
    product_width_cm varchar(20)
);
CREATE OR REPLACE TRANSIENT TABLE RAW_SELLERS(
    seller_id varchar(64),
    seller_zip_code_prefix varchar(64),
    seller_city varchar(120),
    seller_state varchar(16)
);
CREATE OR REPLACE TRANSIENT TABLE raw_category_translation(
    product_category_name varchar(210),
    product_category_name_english varchar(120)
);
SELECT * FROM raw_category_translation;
ALTER WAREHOUSE RESUME;
-- INSERT
INSERT INTO raw_customers VALUES
    ('06b8999e2fba1a1fbc88172c00ba8bc7', '861eff4711a542e4b93843c6dd7febb0', '14409', 'franca', 'SP'),
    ('18955e83d337fd6b2def6b18a428ac77', '290c77bc529b7ac935b93aa66c333dc3', '9790', 'do campo', 'SP'),
    ('4e7b3e00288586ebd08712fdd0374a03', '060e732b5b29e8181a18229c7b0b2b5e', '1151', 'sao paulo', 'SP'),
    ('b2b6027bc5c5109e529d4dc6358b12c3', '259dac757896d24d7702b9acbbff3f3c', '8775', 'cruzes', 'SP'),
    ('4f2d8ab171c80ec8364f7c12e35b23ad', '345ecd01c38d18a9036ed96c73b8d066', '13056', 'campinas', 'SP');

INSERT INTO raw_geolocation VALUES
    ('1037', '-23.5456', '-46.6393', 'sao paulo', 'SP'),
    ('1046', '-23.5461', '-46.6448', 'sao paulo', 'SP'),
    ('1046', '-23.5461', '-46.643',  'sao paulo', 'SP'),
    ('1041', '-23.5444', '-46.6395', 'sao paulo', 'SP'),
    ('1035', '-23.5416', '-46.6416', 'sao paulo', 'SP');

INSERT INTO raw_order_items VALUES
    ('00010242fe8c5a6d1ba2dd792cb16214', '1', '4244733e06e7ecb4970a6e2683c13e61', '48436dade18ac8b2bce089ec2a041202', '9/19/2017 9:45',  '58.9',  '13.29'),
    ('00018f77f2f0320c557190d7a144bdd3', '1', 'e5f2d52b802189ee658865ca93d83a8f', 'dd7ddc04e1b6c2c614352b383efe2d36', '5/3/2017 11:05',  '239.9', '19.93'),
    ('000229ec398224ef6ca0657da4fc703e', '1', 'c777355d18b72b67abbeef9df44fd0fd', '5b51032eddd242adc84c38acab88f23d', '1/18/2018 14:48', '199',   '17.87'),
    ('00024acbcdf0a6daa1e931b038114c75', '1', '7634da152a4610f1595efa32f14722fc', '9d7a1d34a5052409006425275ba1c2b4', '8/15/2018 10:10', '12.99', '12.79'),
    ('00042b26cf59d7ce69dfabb4e55b4fd9', '1', 'ac6c3623067fe352bb0ca0bd561089fb', 'df560393f3a51e74553ab94004ba5c87', '2/13/2017 13:57', '199.9', '18.14');

INSERT INTO raw_order_payments VALUES
    ('b81ef226f3fe1789b1e8b2acac839d17', '1', 'credit_card', '8', '99.33'),
    ('a9810da82917af2d9a77787195852d7e', '1', 'credit_card', '1', '24.39'),
    ('25e8ea4e93396b6fa0d3dd708e76c1bd', '1', 'credit_card', '1', '65.71'),
    ('ba78997921bbcdc1373bb41e913ab953', '1', 'credit_card', '8', '107.78'),
    ('42fdf880ba16b47b59251dd489d4441a', '1', 'credit_card', '2', '128.45');

INSERT INTO raw_order_reviews VALUES
    ('7bc2406110b926393aa56f80a40eba40', '73fc7af87114b39712e6da79b0a377eb', '4', NULL, NULL,                        '1/18/2018 0:00', '1/18/2018 21:46'),
    ('80e641a11e56f04c1ad469d5645dfdf8', 'a548910a1c6147796b98fdf73dbeba33', '5', NULL, NULL,                        '3/10/2018 0:00', '3/11/2018 3:05'),
    ('228ce5500dc1d8e020d8d1322874b6f0', 'f9e4b658b201a9f2ecdecbb34bed034b', '5', NULL, NULL,                        '2/17/2018 0:00', '2/18/2018 14:36'),
    ('e64fb393e7b32834bb789ff8bb30750e', '658677c97b385a9be170737859d3511b', '5', NULL, 'Recebi bem antes do prazo', '4/21/2017 0:00', '4/21/2017 22:02'),
    ('f7c4243c7fe1938f181bc41a096886a9', '8e6bfb81e283fa7e4f11123a3fb894f1', '5', NULL, 'Parabéns',                   '3/1/2018 0:00',  '3/2/2018 10:26');

INSERT INTO raw_orders VALUES
    ('e481f51cbdc54678b7cc49136f2d6af7', '9ef432eb6251297304e76186b10a928d', 'delivered', '10/2/2017 10:56',  '10/2/2017 11:07',  '10/4/2017 19:55',  '10/10/2017 21:25', '10/18/2017 0:00'),
    ('53cdb2fc8bc7dce0b6741e2150273451', 'b0830fb4747a6c6d20dea0b8c802d7ef', 'delivered', '7/24/2018 20:41',  '7/26/2018 3:24',   '7/26/2018 14:31',  '8/7/2018 15:27',   '8/13/2018 0:00'),
    ('47770eb9100c2d0c44946d9cf07ec65d', '41ce2a54c0b03bf3443c3d931a367089', 'delivered', '8/8/2018 8:38',    '8/8/2018 8:55',    '8/8/2018 13:50',   '8/17/2018 18:06',  '9/4/2018 0:00'),
    ('949d5b44dbf5de918fe9c16f97b45f8a', 'f88197465ea7920adcdbec7375364d82', 'delivered', '11/18/2017 19:28', '11/18/2017 19:45', '11/22/2017 13:39', '12/2/2017 0:28',   '12/15/2017 0:00'),
    ('ad21c59c0840e6cb83a9ceb5573f8159', '8ab97904e6daea8866dbdbc4fb7aad2c', 'delivered', '2/13/2018 21:18',  '2/13/2018 22:20',  '2/14/2018 19:46',  '2/16/2018 18:17',  '2/26/2018 0:00');

INSERT INTO raw_products VALUES
    ('1e9e8ef04dbcff4541ed26657ea517e5', 'perfumaria',            '40', '287', '1', '225',  '16', '10', '14'),
    ('3aa071139cb16b67ca9e5dea641aaa2f', 'artes',                 '44', '276', '1', '1000', '30', '18', '20'),
    ('96bd76ec8810374ed1b65e291975717f', 'esporte_lazer',         '46', '250', '1', '154',  '18', '9',  '15'),
    ('cef67bcfe19066a932b7673e239eb23d', 'bebes',                 '27', '261', '1', '371',  '26', '4',  '26'),
    ('9dc1a7de274444849c219cff195d0b71', 'utilidades_domesticas', '37', '402', '4', '625',  '20', '17', '13');
INSERT INTO raw_sellers VALUES
    ('3442f8959a84d7735ced74a669c5bb33', '13023', 'campinas',       'SP'),
    ('d1b65fc7debc3361ea86b5f14c68d2e2', '13844', 'mogi guacu',     'SP'),
    ('ce3ad9de960102d067781c73f01b2727', '20031', 'rio de janeiro', 'RJ'),
    ('c0f3eea2e14555b6faeea3dd58c1b1sl', '4195',  'sao paulo',      'SP'),
    ('51a04a8a6bdcb23deccc82b0b80742cf', '12914', 'braganca paulista','SP');

INSERT INTO raw_category_translation VALUES
    ('beleza_saude',         'health_beauty'),
    ('informatica_acessorios', 'computers_accessories'),
    ('automotivo',           'auto'),
    ('cama_mesa_banho',      'bed_bath_table'),
    ('moveis_decoracao',     'furniture_decor'),
    ('esporte_lazer',        'sports_leisure'),
    ('perfumaria',           'perfumery'),
    ('utilidades_domesticas', 'housewares');
-- QUERY FROM RAW_ORDERS
SELECT 
    order_id, order_status, 
    TRY_TO_TIMESTAMP_NTZ(order_purchase_timestamp, 'MM/DD/YYYY H24:MI')
    CASE WHEN order_purchase_timestamp IS NOT NULL 
    AND TRY_TO_TIMESTAMP_NTZ(order_purchase_timestamp, 'MM/DD/YYYY H24:MI')
    THEN 'BAD_PURCHASE_TS'
    ELSE 'OK'
    END AS "parse status"
    FROM raw_orders;
ALTER WAREHOUSE OLIST_INGEST_WH RESUME;
SELECT 
    ORDER_ID,
    ORDER_ITEM_ID,
    COALESCE(PRICE, 0) + COALESCE(FREIGHT_VALUE, 0) AS "TOTAL LINE VALUE" FROM RAW_ORDER_ITEMS;        
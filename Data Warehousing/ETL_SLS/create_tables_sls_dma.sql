DROP TABLE IF EXISTS fact_sale ;
DROP TABLE IF EXISTS dim_customer ;
DROP TABLE IF EXISTS dim_date ;
DROP TABLE IF EXISTS dim_lens ;

CREATE  TABLE IF NOT EXISTS dim_customer (
  customer_tk BIGINT PRIMARY KEY ,
  version INT NULL DEFAULT NULL ,
  date_from DATE NULL DEFAULT NULL ,
  date_to DATE NULL DEFAULT NULL ,
  customer_id BIGINT NULL DEFAULT NULL ,
  customer_name VARCHAR(100) NULL DEFAULT NULL ,
  address VARCHAR(255) NULL DEFAULT NULL ,
  city VARCHAR(30) NULL DEFAULT NULL );

CREATE INDEX idx_dim_customer_tk ON dim_customer  (customer_tk);   

CREATE TABLE IF NOT EXISTS dim_date (
  date_tk BIGINT PRIMARY KEY,
  the_date DATE NULL DEFAULT NULL ,
  the_year INT NULL DEFAULT NULL ,
  the_quarter INT NULL DEFAULT NULL ,
  the_month INT NULL DEFAULT NULL ,
  the_week INT NULL DEFAULT NULL ,
  day_of_year INT NULL DEFAULT NULL ,
  day_of_month INT NULL DEFAULT NULL ,
  day_of_week INT NULL DEFAULT NULL );

CREATE  INDEX idx_dim_date_tk ON dim_date (date_tk); 

CREATE TABLE IF NOT EXISTS dim_lens
(
  lens_tk SERIAL PRIMARY KEY , 
  lens_id BIGINT, 
  lens_name VARCHAR(100), 
  lens_year INT, 
  lens_category_id INT, 
  lens_category VARCHAR(70), 
  focal_length_min INT, 
  focal_length_max INT, 
  aperture_min DOUBLE PRECISION, 
  aperture_max DOUBLE PRECISION, 
  focusing_distance_min INT, 
  filter_size INT
);
CREATE  INDEX idx_dim_lens_lookup ON dim_lens (lens_id); 


CREATE  TABLE IF NOT EXISTS fact_sale (
  date_tk BIGINT NULL DEFAULT NULL REFERENCES dim_date (date_tk),
  sale_id BIGINT NULL ,
  sales_channel VARCHAR(70) NULL DEFAULT NULL ,
  lens_tk BIGINT NULL REFERENCES dim_lens (lens_tk),
  customer_tk BIGINT NULL REFERENCES dim_customer (customer_tk),
  sales DOUBLE PRECISION NULL DEFAULT NULL ,
  CONSTRAINT fact_sale_pkey PRIMARY KEY (customer_tk, lens_tk, sales_channel, sale_id, date_tk) );

CREATE  INDEX idx_customer_tk ON fact_sale (customer_tk); 
CREATE  INDEX idx_lens_tk ON fact_sale (lens_tk); 
CREATE  INDEX idx_date_tk ON fact_sale (date_tk); 
CREATE  INDEX idx_sales_channel ON fact_sale (sales_channel); 
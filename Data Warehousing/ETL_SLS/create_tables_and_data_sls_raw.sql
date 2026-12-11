DROP TABLE IF EXISTS public.sale ;
DROP TABLE IF EXISTS public.lens ;
DROP TABLE IF EXISTS public.sales_channel ;
DROP TABLE IF EXISTS public.lens_category ;
DROP TABLE IF EXISTS public.customer ;

CREATE TABLE public.customer (
	customer_id int8 NOT NULL,
	"name" varchar(100) NOT NULL,
	address varchar(255) NULL,
	city varchar(70) NULL,
	last_updated date NULL,
	CONSTRAINT customer_pk PRIMARY KEY (customer_id)
)
WITH (
	OIDS=FALSE
);

CREATE TABLE public.lens_category (
	lens_category_id int8 NOT NULL,
	lens_category varchar(70) NULL,
	CONSTRAINT lens_category_pk PRIMARY KEY (lens_category_id)
)
WITH (
	OIDS=FALSE
);

CREATE TABLE public.sales_channel (
	sales_channel_id int8 NOT NULL,
	sales_channel varchar(45) NOT NULL,
	CONSTRAINT sales_channel_pk PRIMARY KEY (sales_channel_id)
)
WITH (
	OIDS=FALSE
);

CREATE TABLE public.lens (
	lens_id int8 NOT NULL,
	"name" varchar(120) NOT NULL,
	"year" int4 NULL,
	lens_category_id int8 NOT NULL,
	focal_length_min int4 NULL,
	focal_length_max int4 NULL,
	aperture_max float8 NULL,
	aperture_min float8 NULL,
	focusing_distance_min int4 NULL,
	filter_size int4 NULL,
	CONSTRAINT lens_pk PRIMARY KEY (lens_id),
	CONSTRAINT fk_lens_category FOREIGN KEY (lens_category_id) REFERENCES public.lens_category(lens_category_id)
)
WITH (
	OIDS=FALSE
);


CREATE TABLE public.sale (
	sale_id int8 NOT NULL,
	"date" date NOT NULL,
	customer_id int8 NOT NULL,
	lens_id int8 NOT NULL,
	sales_channel_id int8 NOT NULL,
	amount float8 NULL,
	CONSTRAINT sale_pk PRIMARY KEY (sale_id),
	CONSTRAINT fk_customer_id FOREIGN KEY (customer_id) REFERENCES public.customer(customer_id),
	CONSTRAINT fk_lens_id FOREIGN KEY (lens_id) REFERENCES public.lens(lens_id),
	CONSTRAINT fk_sale_sales_channel FOREIGN KEY (sales_channel_id) REFERENCES public.sales_channel(sales_channel_id)
)
WITH (
	OIDS=FALSE
);

INSERT INTO public.sales_channel (sales_channel_id,sales_channel) VALUES (
1,'instore');
INSERT INTO public.sales_channel (sales_channel_id,sales_channel) VALUES (
2,'online');
INSERT INTO public.sales_channel (sales_channel_id,sales_channel) VALUES (
3,'store');
INSERT INTO public.customer (customer_id,"name",address,city,last_updated) VALUES (
1,'Mr Paul Summers','1 Kensington High Street','London',TO_DATE('2013-02-01','YYYY-MM-DD'));
INSERT INTO public.customer (customer_id,"name",address,city,last_updated) VALUES (
2,'Mrs Susi Redcliff','Flat 3, 32 Blueberry Road','Cardiff',TO_DATE('2013-02-02','YYYY-MM-DD'));
INSERT INTO public.customer (customer_id,"name",address,city,last_updated) VALUES (
3,'Mr Paul Cliff','23 Grand Drive','Brighton',TO_DATE('2013-02-02','YYYY-MM-DD'));
INSERT INTO public.customer (customer_id,"name",address,city,last_updated) VALUES (
4,'Mr Tony Simmers','34 Summer Avenue','Bristol',TO_DATE('2013-02-03','YYYY-MM-DD'));
INSERT INTO public.customer (customer_id,"name",address,city,last_updated) VALUES (
5,'Mrs Clair Lennox','Flat 2, Winter Mansion, Blue Drive','London',TO_DATE('2013-02-04','YYYY-MM-DD'));
INSERT INTO public.customer (customer_id,"name",address,city,last_updated) VALUES (
6,'Mr Diego Sanchez','1B Oxford Road','London',TO_DATE('2013-02-04','YYYY-MM-DD'));
INSERT INTO public.customer (customer_id,"name",address,city,last_updated) VALUES (
7,'Mr Martin Laubbaum','11A William Estate','York',TO_DATE('2013-02-05','YYYY-MM-DD'));
INSERT INTO public.customer (customer_id,"name",address,city,last_updated) VALUES (
8,'Mr Tony Hiller','45 Cumberland Road','London',TO_DATE('2013-02-06','YYYY-MM-DD'));
INSERT INTO public.customer (customer_id,"name",address,city,last_updated) VALUES (
9,'Mr Sam Barber','22 Yorkshire Drive','York',TO_DATE('2013-02-07','YYYY-MM-DD'));
INSERT INTO public.customer (customer_id,"name",address,city,last_updated) VALUES (
10,'Mrs Susan North','45 Long Avenue','Bristol',TO_DATE('2013-02-08','YYYY-MM-DD'));
INSERT INTO public.customer (customer_id,"name",address,city,last_updated) VALUES (
11,'Mrs Lindsay Cross','65B Morton Drive','London',TO_DATE('2013-02-09','YYYY-MM-DD'));
INSERT INTO public.lens_category (lens_category_id,lens_category) VALUES (
1,NULL);
INSERT INTO public.lens_category (lens_category_id,lens_category) VALUES (
2,'Long Telephoto');
INSERT INTO public.lens_category (lens_category_id,lens_category) VALUES (
3,'Macro');
INSERT INTO public.lens_category (lens_category_id,lens_category) VALUES (
4,'Medium Telephoto');
INSERT INTO public.lens_category (lens_category_id,lens_category) VALUES (
5,'Normal');
INSERT INTO public.lens_category (lens_category_id,lens_category) VALUES (
6,'Short Telephoto');
INSERT INTO public.lens_category (lens_category_id,lens_category) VALUES (
7,'Ultra-wide');
INSERT INTO public.lens_category (lens_category_id,lens_category) VALUES (
8,'Wide');
INSERT INTO public.lens_category (lens_category_id,lens_category) VALUES (
9,'Zoom');
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
1,'Makinon 135mm f/2.8',NULL,1,135,NULL,2.8,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
2,'Robotar 28mm f/2.8',NULL,8,28,28,2.8,2.8,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
3,'Vega-1 50mm f/2.8',NULL,1,50,NULL,2.8,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
4,'Auto Reflecta 55mm f/1.8',NULL,1,55,NULL,1.8,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
5,'Maginon 70-210mm f/4.5-5.6',NULL,1,70,210,4.5,5.6,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
6,'Accura Diamatic 135mm f/2.8',NULL,1,135,NULL,2.8,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
7,'KMZ or BeLOMO MIR-1 37mm f/2.8-16.0',NULL,8,37,37,2.8,16.0,70,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
8,'Albinar',NULL,1,NULL,NULL,NULL,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
9,'Albinar Super 85-205mm f/3.8',NULL,9,85,205,3.8,3.8,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
10,'Albinar MC TeLe 135mm f/2.8',NULL,4,135,135,2.8,2.8,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
11,'Asahi Optical Co.',NULL,1,NULL,NULL,NULL,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
12,'Asahi Optical Co. Super-Multi-Coated Takumar 24mm f/3.5-16.0',1973,7,24,24,3.5,16.0,25,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
13,'Asahi Optical Co. Super-Multi-Coated Takumar 20mm f/4.5-16.0',1970,7,20,20,4.5,16.0,20,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
14,'Asahi Optical Co. Super-Multi-Coated Takumar 15mm f/3.5-22.0',1974,7,15,15,3.5,22.0,0,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
15,'Asahi Optical Co. Fisheye-Takumar 18mm f/11.0-32.0',1963,7,18,18,11.0,32.0,0,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
16,'Asahi Optical Co. Super Fisheye 17mm f/4.0-22.0',1968,7,17,17,4.0,22.0,20,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
17,'Asahi Optical Co. Super-Multi-Coated Takumar 28mm f/3.5-16.0',1971,8,28,28,3.5,16.0,40,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
18,'Asahi Optical Co. Super 35mm f/3.5-16.0',1964,8,35,35,3.5,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
19,'Asahi Optical Co. Super-Multi-Coated 35mm f/3.5-16.0',1971,8,35,35,3.5,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
20,'Asahi Optical Co. Auto-Takumar 35mm f/2.3-22.0',1958,8,35,35,2.3,22.0,45,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
21,'Asahi Optical Co. Auto-Takumar 35mm f/3.5-22.0',1959,8,35,35,3.5,22.0,45,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
22,'Asahi Optical Co. Super-Takumar 24mm f/3.5-16.0',1969,7,24,24,3.5,16.0,25,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
23,'Asahi Optical Co. Takumar 35mm f/4.0-22.0',1957,8,35,35,4.0,22.0,45,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
24,'Asahi Optical Co. Super Takumar 50mm f/1.4-16.0',1965,5,50,50,1.4,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
25,'Asahi Optical Co. Super Takumar 50mm f/1.4-16.0',1964,5,50,50,1.4,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
26,'Asahi Optical Co. Super-Multi-Coated 50mm f/1.4-16.0',1971,5,50,50,1.4,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
27,'Asahi Optical Co. Takumar 50mm f/3.5-22.0',NULL,5,50,50,3.5,22.0,45,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
28,'Asahi Optical Co. Macro Takumar 50mm f/4.0-22.0',1964,3,50,50,4.0,22.0,20,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
29,'Asahi Optical Co. Super Macro Takumar 50mm f/4.0-22.0',1969,3,50,50,4.0,22.0,23,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
30,'Asahi Optical Co. Super-Multi-Coated Macro 50mm f/4.0-22.0',1971,3,50,50,4.0,22.0,23,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
31,'Asahi Optical Co. Auto-Takumar 55mm f/1.8-16.0',1960,5,55,55,1.8,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
32,'Asahi Optical Co. Super 55mm f/1.8-16.0',1962,5,55,55,1.8,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
33,'Asahi Optical Co. Super-Multi-Coated 55mm f/1.8-16.0',1971,5,55,55,1.8,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
34,'Asahi Optical Co. SMC Takumar 55mm f/2.0-16.0',NULL,5,55,55,2.0,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
35,'Asahi Optical Co. Super Takumar 28mm f/3.5-22.0',1962,8,28,28,3.5,22.0,40,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
36,'Asahi Optical Co. Super 35mm f/2.0-16.0',1966,8,35,35,2.0,16.0,45,70);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
37,'Asahi Optical Co. Super-Multi-Coated Takumar 35mm f/2.0-16.0',1972,8,35,35,2.0,16.0,40,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
38,'Asahi Optical Co. Auto-Takumar 55mm f/1.8-22.0',1958,5,55,55,1.8,22.0,55,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
39,'Asahi Optical Co. Takumar 55mm f/1.8-22.0',1958,5,55,55,1.8,22.0,55,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
40,'Asahi Optical Co. Auto-Takumar 55mm f/2.0-22.0',1959,5,55,55,2.0,22.0,55,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
41,'Asahi Optical Co. Auto-Takumar 55mm f/2.2-22.0',1961,5,55,55,2.2,22.0,55,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
42,'Asahi Optical Co. Takumar 55mm f/2.2-22.0',1957,5,55,55,2.2,22.0,55,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
43,'Asahi Optical Co. Takumar 58mm f/2.0-22.0',1957,5,58,58,2.0,22.0,60,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
44,'Asahi Optical Co. Takumar 58mm f/2.4-22.0',1957,5,58,58,2.4,22.0,60,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
45,'Asahi Optical Co. Super-Multi-Coated Zoom 70-150mm f/4.5-22.0',1966,9,70,150,4.5,22.0,350,67);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
46,'Asahi Optical Co. Super-Zoom 70-150mm f/4.5-22.0',1964,9,70,150,4.5,22.0,350,67);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
47,'Asahi Optical Co. Takumar 83mm f/1.9-22.0',1957,6,83,83,1.9,22.0,110,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
48,'Asahi Optical Co. Auto-Takumar 85mm f/1.8-16.0',1960,6,85,85,1.8,16.0,85,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
49,'Asahi Optical Co. Super-Multi-Coated 85mm f/1.8-16.0',1972,6,85,85,1.8,16.0,85,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
50,'Asahi Optical Co. Super-Multi-Coated Takumar 85mm f/1.8-16.0',1973,6,85,85,1.8,16.0,85,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
51,'Asahi Optical Co. Super-Takumar 85mm f/1.9-16.0',NULL,6,85,85,1.9,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
52,'Asahi Optical Co. Macro Takumar 85mm f/3.5-22.0',NULL,3,85,85,3.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
53,'Asahi Optical Co. Super-Multi-Coated Zoom 85-210mm f/4.5-22.0',1971,9,85,210,4.5,22.0,350,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
54,'Asahi Optical Co. Takumar 100mm f/2.0-22.0',1964,6,100,100,2.0,22.0,100,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
55,'Asahi Optical Co. Takumar 100mm f/3.5-22.0',1957,6,100,100,3.5,22.0,120,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
56,'Asahi Optical Co. Bellows Takumar 100mm f/4.0-22.0',1966,3,100,100,4.0,22.0,NULL,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
57,'Asahi Optical Co. Super-Multi-Coated Bellows-Takumar 100mm f/4.0-22.0',1971,3,100,100,4.0,22.0,NULL,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
58,'Asahi Optical Co. Super-Multi-Coated Macro 100mm f/4.0-22.0',1975,3,100,100,4.0,22.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
59,'Asahi Optical Co. Auto-Takumar 105mm f/2.8-22.0',1959,6,105,105,2.8,22.0,120,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
60,'Asahi Optical Co. Super-Multi-Coated 105mm f/2.8-22.0',1971,6,105,105,2.8,22.0,120,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
61,'Asahi Optical Co. Super-Takumar 105mm f/2.8-22.0',1963,6,105,105,2.8,22.0,120,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
62,'Asahi Optical Co. Takumar 105mm f/2.8-22.0',1958,6,105,105,2.8,22.0,120,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
63,'Asahi Optical Co. Super-Multi-Coated Index 108mm f/2.8',NULL,6,108,NULL,2.8,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
64,'Asahi Optical Co. Super-Multi-Coated 120mm f/2.8-22.0',1973,6,120,120,2.8,22.0,120,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
65,'Asahi Optical Co. Super 135mm f/2.5-22.0',1973,4,135,135,2.5,22.0,2,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
66,'Asahi Optical Co. Super-Multi-Coated 135mm f/2.5-22.0',1971,4,135,135,2.5,22.0,115,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
67,'Asahi Optical Co. Auto-Takumar 135mm f/3.5-22.0',1960,4,135,135,3.5,22.0,180,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
68,'Asahi Optical Co. Super-Multi-Coated 135mm f/3.5-22.0',1971,4,135,135,3.5,22.0,150,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
69,'Asahi Optical Co. Super-Takumar 135mm f/3.5-22.0',1966,4,135,135,3.5,22.0,150,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
70,'Asahi Optical Co. Takumar Model 1 135mm f/3.5-22.0',1957,4,135,135,3.5,22.0,200,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
71,'Asahi Optical Co. Super 150mm f/4.0-22.0',1968,4,150,150,4.0,22.0,180,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
72,'Asahi Optical Co. Super-Multi-Coated 150mm f/4.0-22.0',1971,4,150,150,4.0,22.0,180,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
73,'Asahi Optical Co. Takumar 200mm f/3.5-22.0',1962,2,200,200,3.5,22.0,250,67);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
74,'Asahi Optical Co. Super 200mm f/4.0-22.0',1968,2,200,200,4.0,22.0,250,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
75,'Asahi Optical Co. Super-Multi-Coated 200mm f/4.0-22.0',1971,2,200,200,4.0,22.0,250,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
76,'Asahi Optical Co. Tele-Takumar 200mm f/5.6-22.0',1958,2,200,200,5.6,22.0,250,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
77,'Asahi Optical Co. Super 300mm f/4.0-22.0',1969,2,300,300,4.0,22.0,550,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
78,'Asahi Optical Co. Super-Multi-Coated 300mm f/4.0-22.0',1972,2,300,300,4.0,22.0,550,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
79,'Asahi Optical Co. Takumar 300mm f/4.0-22.0',1958,2,300,300,4.0,22.0,550,82);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
80,'Asahi Optical Co. Tele-Takumar 300mm f/6.3-22.0',1962,2,300,300,6.3,22.0,550,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
81,'Asahi Optical Co. Tele-Takumar / Super Multi-Coated Takumar 400mm f/5.6-45.0',1965,2,400,400,5.6,45.0,800,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
82,'Asahi Optical Co. Takumar 500mm f/5.0-22.0',1957,2,500,500,5.0,22.0,1000,46);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
83,'Asahi Optical Co. Super-Multi-Coated 500mm f/4.5-45.0',1971,2,500,500,4.5,45.0,1000,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
84,'Asahi Optical Co. Takumar 500mm f/4.5-45.0',1965,2,500,500,4.5,45.0,1000,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
85,'Asahi Optical Co. Takumar 1000mm f/8.0-22.0',1961,2,1000,1000,8.0,22.0,3000,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
86,'Asahi Optical Co. Super Multi-Coated Takumar 1000mm f/8.0-45.0',1971,2,1000,1000,8.0,45.0,3000,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
87,'Belarusian Optical and Mechanical Association / BelOMA MS Peleng 3.5/8A 8mm f/3.5-16.0',NULL,7,8,8,3.5,16.0,30,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
88,'Belarusian Optical and Mechanical Association / BelOMA MS Peleng 2.8X17 17mm f/2.8-16.0',NULL,7,17,17,2.8,16.0,30,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
89,'Beroflex Super wide 12mm f/8.0-16.0',NULL,7,12,12,8.0,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
90,'Beroflex – 28mm f/2.8',NULL,8,28,28,2.8,2.8,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
91,'Beroflex MC Auto-Beroflex 28mm f/2.8-16.0',NULL,8,28,28,2.8,16.0,30,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
92,'Beroflex Beroflex Auto 28mm f/2.8-22.0',NULL,8,28,28,2.8,22.0,40,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
93,'Beroflex Auto-Beroflex-Ultra 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
94,'Beroflex Zoom 75-235mm f/4.5',NULL,9,75,235,4.5,4.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
95,'Beroflex Auto 135mm f/3.5',NULL,4,135,135,3.5,3.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
96,'Beroflex MC Auto-Beroflex 135mm f/2.8-16.0',NULL,6,135,135,2.8,16.0,150,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
97,'Beroflex Beroflex Auto 200mm f/3.5-22.0',NULL,4,200,200,3.5,22.0,350,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
98,'Beroflex Beroflex 12?? 200mm f/4.5-22.0',NULL,4,200,200,4.5,22.0,300,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
99,'Beroflex 500mm f/8.0',NULL,1,500,NULL,8.0,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
100,'Carena Super Carenar 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
101,'Carenar Super Carenar 28mm f/2.8-22.0',NULL,8,28,28,2.8,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
102,'Carl Zeiss Distagon 25mm f/4.0',NULL,7,25,25,4.0,4.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
103,'Carl Zeiss / Cosina Distagon T* 25/2.8 ZS 25mm f/2.8-22.0',2006,8,25,25,2.8,22.0,17,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
104,'Carl Zeiss / Cosina Distagon T* 35/2.0 ZS 35mm f/2.0-22.0',2006,8,35,35,2.0,22.0,30,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
105,'Carl Zeiss / Cosina Planar T* 1.4/50 ZS 50mm f/1.4-16.0',2006,5,50,50,1.4,16.0,45,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
106,'Carl Zeiss Jena Flektogon 20mm f/2.8-22.0',1975,7,20,20,2.8,22.0,19,67);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
107,'Carl Zeiss Jena Flektogon 20mm f/4.0-22.0',NULL,7,20,20,4.0,22.0,16,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
108,'Carl Zeiss Jena Flektogon 25mm f/4.0-22.0',NULL,7,25,25,4.0,22.0,18,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
109,'Carl Zeiss Jena Flektogon 35mm f/2.8-16.0',1951,8,35,35,2.8,16.0,18,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
110,'Carl Zeiss Jena Flektogon 35mm f/2.4-22.0',NULL,8,35,35,2.4,22.0,19,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
111,'Carl Zeiss Jena Vario-Pancolar 35-70mm f/2.7-22.0',NULL,9,35,70,2.7,22.0,80,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
112,'Carl Zeiss Jena Tessar 40mm f/4.5-16.0',1950,8,40,40,4.5,16.0,40,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
113,'Carl Zeiss Jena Pancolar 50mm f/1.8-16.0',NULL,5,50,50,1.8,16.0,NULL,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
114,'Carl Zeiss Jena Pancolar 50mm f/2.0-16.0',NULL,5,50,50,2.0,16.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
115,'Carl Zeiss Jena Tessar 50mm f/3.5-16.0',1949,5,50,50,3.5,16.0,NULL,30);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
116,'Carl Zeiss Jena Flexon 50mm f/2.0-22.0',1953,5,50,50,2.0,22.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
117,'Carl Zeiss Jena Tessar 50mm f/2.8-22.0',1950,5,50,50,2.8,22.0,58,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
118,'Carl Zeiss Jena Pancolar 55mm f/1.4-16.0',1968,5,55,55,1.4,16.0,39,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
119,'Carl Zeiss Jena Macro Pancolar 55mm f/2.8-22.0',1983,3,55,55,2.8,22.0,25,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
120,'Carl Zeiss Jena Biotar 58mm f/2.0-16.0',1950,5,58,58,2.0,16.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
121,'Carl Zeiss Jena Biotar 75mm f/1.5',1951,6,75,75,1.5,1.5,80,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
122,'Carl Zeiss Jena Pancolar 75mm f/1.4-22.0',196,6,75,75,1.4,22.0,NULL,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
123,'Carl Zeiss Jena Pancolar 80mm f/1.8-16.0',NULL,6,80,80,1.8,16.0,83,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
124,'Carl Zeiss Jena Biometar 80mm f/2.8-22.0',NULL,6,80,80,2.8,22.0,80,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
125,'Carl Zeiss Jena Sonnar 135mm f/3.5-22.0',NULL,6,135,135,3.5,22.0,100,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
126,'Carl Zeiss Jena Sonnar 135mm f/4.0-22.0',NULL,6,135,135,4.0,22.0,120,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
127,'Carl Zeiss Jena Triotar 135mm f/4.0-22.0',1949,6,135,135,4.0,22.0,120,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
128,'Carl Zeiss Jena Sonnar 180mm f/2.8-22.0',NULL,4,180,180,2.8,22.0,170,86);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
129,'Carl Zeiss Jena Sonnar 200mm f/2.8-22.0',NULL,4,200,200,2.8,22.0,220,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
130,'Carl Zeiss Jena Sonnar 300mm f/4.0',NULL,2,300,300,4.0,4.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
131,'Carl Zeiss Jena Spiegelobjektiv 500mm f/4.0',1959,2,500,500,4.0,4.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
132,'Carl Zeiss Jena Fernobjektiv 500mm f/8.0-45.0',NULL,2,500,500,8.0,45.0,600,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
133,'Carl Zeiss Jena Spiegelobjektiv / Prakticar 1000mm f/5.6',1960,2,1000,1000,5.6,5.6,1600,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
134,'Chinon Auto Chinon 28mm f/2.8-22.0',NULL,8,28,28,2.8,22.0,35,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
135,'Chinon Auto Chinon 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
136,'Chinon Auto Chinon 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
137,'Chinon Auto Chinon 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
138,'Computar Computar 35mm f/2.8-16.0',NULL,8,35,35,2.8,16.0,60,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
139,'Cosina Zoom 19-35mm f/3.5-22.0',NULL,9,19,35,3.5,22.0,50,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
140,'Cosina – 24mm f/2.8-22.0',NULL,8,24,24,2.8,22.0,19,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
141,'Cosina Zoom 28-210mm f/3.5-22.0',NULL,9,28,210,3.5,22.0,190,72);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
142,'Cosina Cosinon auto 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
143,'Cosina / Voigtlander Ultron SL Aspherical 40mm f/2.0-16.0',NULL,5,40,40,2.0,16.0,40,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
144,'Cosina / Voigtlander Color-Heliar SL 75mm f/2.5-22.0',NULL,6,75,75,2.5,22.0,70,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
145,'Cosina / Voigtlander APO-Lanthar SL Close Focus 90mm f/3.5-22.0',NULL,6,90,90,3.5,22.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
146,'Cosina / Voigtlander Macro APO-Lanthar SL 125mm f/2.5-22.0',NULL,3,125,125,2.5,22.0,38,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
147,'Cosina / Voigtlander APO-Lanthar SL Close Focus 180mm f/4.0-22.0',NULL,4,180,180,4.0,22.0,120,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
148,'E. Ludwig Meritar 50mm f/2.9-22.0',NULL,5,50,50,2.9,22.0,60,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
149,'Edixa Westromat 50mm 1.9',NULL,5,50,50,1.9,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
150,'Enna Ennalyt 28mm f/3.5',NULL,8,28,28,3.5,3.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
151,'Enna Lithagon 28mm f/3.5',NULL,8,28,28,3.5,3.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
152,'Enna Zoom 85-250mm f/4.0-22.0',NULL,9,85,250,4.0,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
153,'Enna Tele Ennalyt 240mm f/4.5-22.0',NULL,4,240,240,4.5,22.0,400,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
154,'Enna Tele-Ennalyt 400mm f4.5 400mm f/4.5-32.0',NULL,4,400,400,4.5,32.0,NULL,95);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
155,'Enna Manchen Macro-Revuenon 28mm f/3.5-16.0',NULL,8,28,28,3.5,16.0,20,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
156,'Enna Manchen Lithagon 35mm f/3.5-22.0',NULL,8,35,35,3.5,22.0,50,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
157,'ENNA Manchen Ennalyt 50mm f/1.9-22.0',NULL,5,50,50,1.9,22.0,38,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
158,'Exakta Macro 70-210mm f/4.5-5.6',NULL,3,70,210,4.5,5.6,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
159,'Eyemik Auto Wide 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,50,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
160,'Feinmess Bonotar 105mm f/4.5-22.0',NULL,4,105,105,4.5,22.0,NULL,40);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
161,'Fujifilm EBC Fujinon F 16mm f/2.8-22.0',NULL,1,16,16,2.8,22.0,25,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
162,'Fujifilm EBC Fujinon F 19mm f/3.5-22.0',NULL,8,19,19,3.5,22.0,NULL,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
163,'Fujifilm EBC Fujinon W 28mm f/3.5-16.0',NULL,8,28,28,3.5,16.0,40,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
164,'Fujifilm EBC Fujinon W 35mm f/1.9-16.0',NULL,8,35,35,1.9,16.0,40,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
165,'Fujifilm EBC Fujinon W 35mm f/2.8-16.0',NULL,8,35,35,2.8,16.0,40,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
166,'Fujifilm EBC Fujinon 50mm f/1.4-16.0',NULL,5,50,50,1.4,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
167,'Fujifilm Fujinon 50mm f/1.4-16.0',NULL,5,50,50,1.4,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
168,'Fujifilm EBC Fujinon Z 54-270mm f/4.5-22.0',NULL,9,54,270,4.5,22.0,250,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
169,'Fujifilm Fujinon 55mm f/1.8-16.0',NULL,5,55,55,1.8,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
170,'Fujifilm EBC Fujinon Macro 55mm f/3.5-32.0',NULL,3,55,55,3.5,32.0,24,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
171,'Fujifilm EBC Fujinon Z 75-150mm f/4.5-22.0',NULL,9,75,150,4.5,22.0,180,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
172,'Fujifilm EBC Fujinon Z 75-205mm f/3.8-22.0',NULL,9,75,205,3.8,22.0,200,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
173,'Fujifilm EBC Fujinon SF 85mm f/4.0-16.0',NULL,6,85,85,4.0,16.0,100,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
174,'Fujifilm EBC Fujinon T 100mm f/2.8-22.0',NULL,6,100,100,2.8,22.0,120,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
175,'Fujifilm EBC Fujinon T 135mm f/3.5-22.0',NULL,4,135,135,3.5,22.0,150,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
176,'Fujifilm EBC Fujinon T 200mm f/4.5-22.0',NULL,4,200,200,4.5,22.0,250,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
177,'Fujifilm EBC Fujinon T 400mm f/4.5-45.0',NULL,2,400,400,4.5,45.0,800,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
178,'Fujifilm EBC Fujinon T 600mm f/5.6-45.0',NULL,2,600,600,5.6,45.0,1250,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
179,'Fujifilm EBC Fujinon T 1000mm f/8.0-45.0',NULL,2,1000,1000,8.0,45.0,3000,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
180,'Hanimex Hanimar Automatic 28mm f/2.8-22.0',NULL,7,28,28,2.8,22.0,40,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
181,'Hanimex Hanimex Automatic 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
182,'Hanimex Automatic Zoom C-Macro 35-70mm f/-1.0-22.0',NULL,9,35,70,-1.0,22.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
183,'Hanimex Hanimar 135mm f/3.5',NULL,4,135,135,3.5,3.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
184,'Hanimex Hanimar auto “s” 135mm f/2.8-22.0',NULL,4,135,135,2.8,22.0,200,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
185,'Hanimex Hanimex Automatic 135mm f/2.8-22.0',NULL,4,135,135,2.8,22.0,150,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
186,'Hanimex Hanimar Automatic 200mm f/3.5-22.0',NULL,4,200,200,3.5,22.0,270,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
187,'Hanimex Hanimar 400mm f/6.3',NULL,2,400,400,6.3,6.3,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
188,'Hanza Auto Zoom 85-205mm f/3.8',NULL,9,85,205,3.8,3.8,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
189,'Hanza 200 200mm f/3.9-32.0',NULL,4,200,200,3.9,32.0,250,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
190,'Helios 44 58mm f/2.0-16.0',NULL,5,58,58,2.0,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
191,'Helios 40 85mm f/1.5-22.0',NULL,6,85,85,1.5,22.0,80,66);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
192,'Helios 40-2 85mm f/1.5-22.0',NULL,6,85,85,1.5,22.0,80,67);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
193,'Helios Macro 85-210mm f/3.8-22.0',NULL,9,85,210,3.8,22.0,170,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
194,'Isco-Gattingen Westron 35mm f/2.8-16.0',NULL,8,35,35,2.8,16.0,30,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
195,'Isco-Gattingen Edixa-Westanar 50mm f/2.8-16.0',NULL,5,50,50,2.8,16.0,75,41);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
196,'Isco-Gattingen Iscotar 50mm f/2.8-16.0',NULL,5,50,50,2.8,16.0,80,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
197,'ISCO-Gattingen Westanar 50mm f/2.8-16.0',NULL,5,50,50,2.8,16.0,100,40);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
198,'ISCO-Gattingen Westanar 50mm f/3.5-16.0',NULL,5,50,50,3.5,16.0,100,40);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
199,'Isco-Gattingen Edixa ISCO-MAT 50mm f/1.9-22.0',NULL,1,50,50,1.9,22.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
200,'Isco-Gattingen Edixa Westromat 50mm f/1.9-22.0',NULL,5,50,50,1.9,22.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
201,'Isco-Gattingen Westagon 50mm f/1.9-22.0',NULL,5,50,50,1.9,22.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
202,'Isco-Gattingen Isconar 100mm f/4.5-22.0',NULL,6,100,100,4.5,22.0,150,41);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
203,'Isco-Gattingen Tele Westanar 135mm f/3.5-22.0',NULL,6,135,135,3.5,22.0,250,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
204,'Isco-Gattingen Isconar 135mm f/4.0-22.0',NULL,4,135,135,4.0,22.0,150,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
205,'Japan Auto-Flex 50mm f/2.8-16.0',NULL,5,50,50,2.8,16.0,50,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
206,'Jupiter 9 85mm f/2.0-16.0',NULL,6,85,85,2.0,16.0,80,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
207,'Jupiter 11 135mm f/4.0',NULL,4,135,135,4.0,4.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
208,'Jupiter 6 180mm f/2.8',NULL,4,180,180,2.8,2.8,NULL,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
209,'Jupiter 21M 200mm f/4.0',NULL,2,200,200,4.0,4.0,2,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
210,'Kenlock Kenlock automatic MC 24mm f/2.5-16.0',NULL,7,24,24,2.5,16.0,30,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
211,'Kern Macro Switar 50mm f/1.9-16.0',NULL,5,50,50,1.9,16.0,27,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
212,'Kilfitt Macro-Kilar 40mm f/2.8-22.0',NULL,3,40,40,2.8,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
213,'Kilfitt Macro-Kilar 40mm f/3.5-22.0',NULL,3,40,40,3.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
214,'Kilfitt Kilar 90mm f/2.5-22.0',NULL,6,90,90,2.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
215,'Kilfitt Macro-Kilar 90mm f/2.8-32.0',NULL,3,90,90,2.8,32.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
216,'Kilfitt Kilar 135mm f/3.8-22.0',NULL,6,135,135,3.8,22.0,NULL,40);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
217,'Kilfitt Kilar 150mm f/3.5-22.0',NULL,4,150,150,3.5,22.0,NULL,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
218,'Kilfitt Reflectar 250mm f/4.0',NULL,2,250,250,4.0,4.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
219,'Kilfitt Sport Reflectar 500mm f/5.6',NULL,2,500,500,5.6,5.6,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
220,'Kilfitt Sport Reflectar 1000mm f/8.0',NULL,1,1000,1000,8.0,8.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
221,'Kiron Kiron 24mm f/2.0-16.0',NULL,8,24,24,2.0,16.0,30,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
222,'Kiron Kiron 28mm f/2.0-16.0',NULL,8,28,28,2.0,16.0,30,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
223,'Kiron Kiron 105mm f/2.8-32.0',NULL,3,105,105,2.8,32.0,35,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
224,'KMZ Industar-61 L/Z 50mm f/2.8-16.0',NULL,5,50,50,2.8,16.0,28,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
225,'KMZ Volna 9 50mm f/2.8-16.0',NULL,5,50,50,2.8,16.0,23,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
226,'KMZ Industar-50-2 50mm f/3.5-16.0',NULL,5,50,50,3.5,16.0,1,36);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
227,'KMZ Tair-3 300mm f/4.5-22.0',NULL,2,300,300,4.5,22.0,300,72);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
228,'KMZ or BeLOMO or Lytkarino Helios 44-2 58mm f/2.0-16.0',NULL,5,58,58,2.0,16.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
229,'KMZ/BeLOMO Helios-44-M 58mm f/2.0-16.0',NULL,5,58,58,2.0,16.0,NULL,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
230,'Komura Komura 85mm f/1.4-16.0',NULL,6,85,85,1.4,16.0,100,67);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
231,'Korea Praktica 135mm f/2.8-22.0',NULL,4,135,135,2.8,22.0,NULL,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
232,'Luxon MC Auto Zoom 28-70mm f/3.5-22.0',NULL,9,28,70,3.5,22.0,80,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
233,'Mamiya Auto Mamiya/Sekor SX 21mm f/4.0-16.0',NULL,8,21,21,4.0,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
234,'Mamiya Auto Mamiya / Sekor 28mm f/2.8-16.0',NULL,8,28,28,2.8,16.0,30,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
235,'Mamiya Auto Mamiya / Sekor 35mm f/2.8-16.0',NULL,8,35,35,2.8,16.0,40,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
236,'Mamiya Auto Mamiya / Sekor 50mm f/2.0-16.0',NULL,5,50,50,2.0,16.0,50,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
237,'Mamiya Auto Mamiya/Sekor 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,55,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
238,'Mamiya Auto Mamiya/Sekor SX 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,45,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
239,'Mamiya Auto Mamiya / Sekor 55mm f/1.8-16.0',NULL,5,55,55,1.8,16.0,50,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
240,'Mamiya Auto Mamiya / Sekor 55mm f/2.0-16.0',NULL,5,55,55,2.0,16.0,50,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
241,'Mamiya Auto Mamiya / Sekor 135mm f/2.8-22.0',NULL,6,135,135,2.8,22.0,150,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
242,'Mamiya Auto Mamiya / Sekor 135mm f/3.5-22.0',NULL,6,135,135,3.5,22.0,180,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
243,'Mamiya Auto Mamiya / Sekor 200mm f/3.5-22.0',NULL,4,200,200,3.5,22.0,300,67);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
244,'Meyer Orestegor / Pentacon 300mm f/4.0-22.0',NULL,2,300,300,4.0,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
245,'Meyer Telemegor 300mm f/4.5',NULL,2,300,300,4.5,4.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
246,'Meyer Telemegor 250mm f/5.5',NULL,2,250,250,5.5,5.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
247,'Meyer Orestegor 200mm f/4.0-22.0',NULL,2,200,200,4.0,22.0,250,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
248,'Meyer Telemegor 180mm f/5.5',NULL,4,180,180,5.5,5.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
249,'Meyer Primotar 180mm f/3.5',NULL,1,180,NULL,3.5,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
250,'Meyer Primoplan 75mm f/1.9',NULL,1,75,75,1.9,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
251,'Meyer Orestor / Pentacon 135mm f/2.8-22.0',NULL,6,135,135,2.8,22.0,NULL,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
252,'Meyer Primotar 135mm f/3.5',NULL,1,135,NULL,3.5,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
253,'Meyer Trioplan 100mm f/2.8-22.0',NULL,6,100,100,2.8,22.0,120,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
254,'Meyer Orestegor / Pentacon / Prakticar 500mm f/5.6',NULL,1,500,NULL,5.6,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
255,'Meyer Orestor / Pentacon 100mm f/2.8',NULL,1,100,NULL,2.8,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
256,'Meyer Telemegor 400mm f/5.5',NULL,2,400,400,5.5,5.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
257,'Meyer Orestegon / Pentacon 29mm f/2.8-16.0',1970,8,29,29,2.8,16.0,25,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
258,'Meyer Lydith / Pentacon 30mm f/3.5',1964,8,30,30,3.5,3.5,40,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
259,'Meyer Primagon 35mm f/4.5',NULL,1,35,NULL,4.5,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
260,'Meyer Helioplan / Wide-Angle Anastigmat 40mm f/4.5',NULL,1,40,NULL,4.5,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
261,'Meyer Oreston / Pentacon 50mm f/1.4',NULL,1,50,NULL,1.4,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
262,'Meyer Trioplan 50mm f/2.9',NULL,1,50,NULL,2.9,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
263,'Meyer Primotar-E 50mm f/3.5',NULL,1,50,NULL,3.5,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
264,'Meyer Oreston / Pentacon 50mm f/1.8-16.0',1965,5,50,50,1.8,16.0,33,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
265,'Meyer Domiron 50mm f/2.0-16.0',1960,5,50,50,2.0,16.0,40,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
266,'Meyer Domiplan 50mm f/2.8-16.0',1962,5,50,50,2.8,16.0,75,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
267,'Meyer Domiplan 50mm f/2.8-22.0',NULL,5,50,50,2.8,22.0,75,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
268,'Meyer Primotar 50mm f/2.8-32.0',1951,5,50,50,2.8,32.0,60,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
269,'Meyer Primoplan 58mm f/1.9',1950,5,58,58,1.9,1.9,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
270,'MIR 1B 37mm f/2.8-16.0',NULL,8,37,37,2.8,16.0,NULL,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
271,'MIR 24M 35mm f/2.0',NULL,8,35,35,2.0,2.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
272,'MIR 10A 28mm f/3.5-16.0',NULL,8,28,28,3.5,16.0,22,67);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
273,'MIR 20M 20mm f/3.5-16.0',NULL,7,20,20,3.5,16.0,18,28);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
274,'Mirage 135mm f2.8 Auto 135mm f/2.8-16.0',NULL,6,135,135,2.8,16.0,180,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
275,'Montgomery Ward Auto Zoom 85-205mm f/3.8-22.0',NULL,9,85,205,3.8,22.0,200,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
276,'Olympus G. Zuiko Auto-W 28mm f/3.5-16.0',NULL,8,28,28,3.5,16.0,25,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
277,'Olympus G. Zuiko Auto-W 35mm f/2.8-16.0',NULL,8,35,35,2.8,16.0,NULL,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
278,'Olympus G. Zuiko Auto-S 50mm f/1.4-16.0',NULL,5,50,50,1.4,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
279,'Olympus F. Zuiko Auto-S 50mm f/1.8-16.0',NULL,5,50,50,1.8,16.0,40,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
280,'Olympus E. Zuiko Auto-T 135mm f/3.5-22.0',NULL,6,135,135,3.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
281,'Olympus E. Zuiko Auto-T 200mm f/4.0-22.0',NULL,2,200,200,4.0,22.0,NULL,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
282,'Optomax 35mm f2.8 Auto 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
283,'P. Angenieux Type R 61 24mm f/3.5-22.0',NULL,8,24,24,3.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
284,'P. Angenieux Type R 11 28mm f/3.5-22.0',NULL,8,28,28,3.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
285,'P. Angenieux Type R 1 35mm f/2.5-22.0',NULL,8,35,35,2.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
286,'P. Angenieux Type S 21 50mm f/1.5-22.0',NULL,5,50,50,1.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
287,'P. Angenieux Type P 1 90mm f/1.8-22.0',NULL,6,90,90,1.8,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
288,'P. Angenieux Type Y12 90mm f/2.5-22.0',NULL,6,90,90,2.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
289,'P. Angenieux Type P 21 180mm f/4.5-22.0',NULL,4,180,180,4.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
290,'Pentacon Multi Coating 29mm f/2.8-22.0',NULL,8,29,29,2.8,22.0,25,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
291,'Pentacon Multi Coating 50mm f/1.8-16.0',NULL,5,50,50,1.8,16.0,33,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
292,'Pentacon Electric 135mm f/2.8-22.0',NULL,4,135,135,2.8,22.0,170,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
293,'Pentacon Pentacon auto MC 135mm f/2.8-22.0',NULL,6,135,135,2.8,22.0,170,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
294,'Pentor – 35mm f/2.8-16.0',NULL,8,35,35,2.8,16.0,50,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
295,'Pentor Auto 200mm f/3.5-22.0',NULL,2,200,200,3.5,22.0,260,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
296,'Petri C.C. Auto 45mm f/2.8-16.0',NULL,1,45,45,2.8,16.0,NULL,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
297,'Petri C.C. Auto 55mm f/1.8-16.0',NULL,5,55,55,1.8,16.0,60,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
298,'Photax Zoom-Macro 37-105mm f/3.5-22.0',NULL,9,37,105,3.5,22.0,30,67);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
299,'Piesker Voss 35mm f/2.8',NULL,8,35,35,2.8,2.8,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
300,'Piesker Voss 100mm f/2.8-22.0',NULL,6,100,100,2.8,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
301,'Piesker Kalimar 100mm f/3.5-22.0',NULL,3,100,100,3.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
302,'Piesker Votar 135mm f/3.5-22.0',NULL,4,135,135,3.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
303,'Piesker Tele-Votar 180mm f/5.5',NULL,4,180,180,5.5,5.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
304,'Piesker Tele-Votar 250mm f/5.5',NULL,2,250,250,5.5,5.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
305,'Porst Porst Super Weitwinkel 28mm f/2.8-22.0',NULL,7,28,28,2.8,22.0,40,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
306,'Porst Super-WW-AS 28mm f/2.8-22.0',NULL,7,28,28,2.8,22.0,25,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
307,'Porst 35mm f/2.8',NULL,1,35,NULL,2.8,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
308,'Porst Weitwinkel 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
309,'Porst 50mm f/1.7',NULL,1,50,NULL,1.7,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
310,'Porst Color Reflex Auto 50mm f/1.8',NULL,5,50,50,1.8,1.8,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
311,'Porst Porst Color Reflex MC auto 50mm f/1.7-16.0',NULL,5,50,50,1.7,16.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
312,'Porst Porst Color Reflex MC Auto 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
313,'Porst Porst Color Reflex auto 55mm f/2.8-22.0',NULL,5,55,55,2.8,22.0,90,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
314,'Porst Porst Tele auto 100mm f/2.8-22.0',NULL,6,100,100,2.8,22.0,120,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
315,'Porst Porst Tele auto D 135mm f/3.5-22.0',NULL,4,135,135,3.5,22.0,250,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
316,'Porst 200mm f/3.5',NULL,1,200,NULL,3.5,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
317,'Porst Super-Tele-AS 200mm f/3.5-22.0',NULL,4,200,200,3.5,22.0,300,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
318,'Porst Super Tele auto 240mm f/4.5-22.0',NULL,4,240,240,4.5,22.0,400,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
319,'Promatic Auto 300mm f/5.5',NULL,2,300,300,5.5,5.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
320,'Ranger Wide Auto 35mm f/2.8-16.0',NULL,8,35,35,2.8,16.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
321,'Ranger Auto Telephoto 135mm f/2.8-22.0',NULL,4,135,135,2.8,22.0,200,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
322,'Raynox 200mm f/3.5',NULL,1,200,NULL,3.5,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
323,'Reflecta Super Reflecta 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
324,'Reflexogon Reflexogon 28mm f/3.5-16.0',NULL,7,28,28,3.5,16.0,22,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
325,'Revue Macro-Revuenon 28mm f/3.5-16.0',NULL,8,28,28,3.5,16.0,20,54);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
326,'Revue Auto Revuenon 28mm f/2.8-22.0',NULL,7,28,28,2.8,22.0,36,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
327,'Revue Revuenon 50mm f/1.8',NULL,5,50,50,1.8,1.8,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
328,'Revue Tomioka Auto Revuenon 55mm f/1.2-16.0',NULL,5,55,55,1.2,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
329,'Revue Auto Revuenon 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
330,'Revue Auto Revuenon 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
331,'Revue Auto Revuenon 55mm f/1.7-16.0',NULL,5,55,55,1.7,16.0,50,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
332,'Revue Revuenon-zoom 70-220mm f/4.0-22.0',NULL,9,70,220,4.0,22.0,200,67);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
333,'Revue Revuenon-Zoom 80-205mm f/3.9-22.0',NULL,9,80,205,3.9,22.0,200,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
334,'Revue Auto Revuenon 135mm f/2.8-22.0',NULL,6,135,135,2.8,22.0,150,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
335,'Revue Auto Revuenon 135mm f/2.8-22.0',NULL,6,135,135,2.8,22.0,150,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
336,'Revue Auto Revuenon 135mm f/2.8-22.0',NULL,4,135,135,2.8,22.0,150,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
337,'Revue Auto-Revuenon 200mm f/3.5-22.0',NULL,4,200,200,3.5,22.0,280,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
338,'Revue Revuenon Mirror Lens 500mm f/8.0',NULL,2,500,500,8.0,8.0,400,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
339,'Revuenon Auto Revuenon 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,50,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
340,'Revuenon Revuenon-Special 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,50,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
341,'Revuenon Auto Revuenon 50mm f/1.8-16.0',NULL,5,50,50,1.8,16.0,48,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
342,'Revuenon Auto Revuenon 50mm f/2.0-16.0',NULL,5,50,50,2.0,16.0,50,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
343,'Revuenon MC Revuenon 125mm f/2.8-16.0',NULL,4,125,125,2.8,16.0,143,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
344,'Revuenon Revuenon-Special 135mm f/2.8-22.0',NULL,4,135,135,2.8,22.0,250,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
345,'Rexatar Auto MC 135mm f/2.8-22.0',NULL,4,135,135,2.8,22.0,150,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
346,'Riken Optical Corp Auto Rikenon 55mm f/1.4-16.0',NULL,8,55,55,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
347,'Robotar Robotar 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
348,'Robotar Robotar 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
349,'Robotar Robotar 35mm f/2.8-22.0',35,8,35,35,2.8,22.0,40,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
350,'Rodenstock Eurygon 30mm f/2.8-16.0',NULL,8,30,30,2.8,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
351,'Rodenstock Eurygon 35mm f/4.0-16.0',NULL,8,35,35,4.0,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
352,'Rodenstock Heligon 50mm f/2.0-16.0',NULL,5,50,50,2.0,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
353,'Rollei / Voigtlander Color-Skoparex 25mm f/2.8-16.0',NULL,8,25,25,2.8,16.0,NULL,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
354,'Rollei / Voigtlander Color-Skoparex 35mm f/2.8-16.0',NULL,8,35,35,2.8,16.0,NULL,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
355,'Rollei / Voigtlander Color-Ultron 50mm f/1.8-16.0',NULL,5,50,50,1.8,16.0,NULL,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
356,'Rollei / Voigtlander Color-Dynarex 85mm f/2.8-16.0',NULL,6,85,85,2.8,16.0,NULL,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
357,'Rollei / Voigtlander Color-Dynarex 135mm f/4.0-22.0',NULL,4,135,135,4.0,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
358,'Rollei / Voigtlander Color-Dynarex 200mm f/4.0-22.0',NULL,2,200,200,4.0,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
359,'Rollei-HFT Planar 50mm f/1.8-16.0',NULL,5,50,50,1.8,16.0,45,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
360,'Schacht Ulm Edixa-S-Travegon-A 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
361,'Schacht Ulm Edixa-Travenar 50mm f/2.8-16.0',NULL,5,50,50,2.8,16.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
362,'Schacht Ulm Praktica-Travenar R 90mm f/2.8-22.0',NULL,6,90,90,2.8,22.0,100,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
363,'Schacht Ulm Travegar 100mm f/3.3-22.0',NULL,6,100,100,3.3,22.0,90,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
364,'Schneider C-Curtagon 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,100,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
365,'Schneider Edixa-Tele-Atron 135mm f/3.5-32.0',1961,4,135,135,3.5,32.0,200,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
366,'Schneider Apla-Tele-Xenar 360mm f/5.5',NULL,2,360,360,5.5,5.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
367,'Schneider-Kreuznach PC-Super-Angulon 28mm f/2.8-22.0',NULL,8,28,28,2.8,22.0,28,67);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
368,'Schneider-Kreuznach Edixa Curtagon 28mm f/4.0-22.0',NULL,7,28,28,4.0,22.0,25,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
369,'Schneider-Kreuznach C-Curtagon 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,100,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
370,'Schneider-Kreuznach Curtagon 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,30,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
371,'Schneider-Kreuznach Edixa-Curtagon 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,35,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
372,'Schneider-Kreuznach PA-Curtagon 35mm f/4.0-22.0',NULL,8,35,35,4.0,22.0,28,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
373,'Schneider-Kreuznach Xenar 50mm f/2.8-16.0',NULL,5,50,50,2.8,16.0,75,40);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
374,'Schneider-Kreuznach Xenon 50mm f/1.9-22.0',NULL,5,50,50,1.9,22.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
375,'Schneider-Kreuznach Edixa-Xenar 50mm f/2.8-22.0',NULL,5,50,50,2.8,22.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
376,'Schneider-Kreuznach Xenar 50mm f/2.8-22.0',NULL,5,50,50,2.8,22.0,50,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
377,'Schneider-Kreuznach C-Xenar 50mm f/3.5-22.0',NULL,5,50,50,3.5,22.0,200,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
378,'Sears Auto 28mm f/2.8-22.0',NULL,8,28,28,2.8,22.0,150,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
379,'Sears Auto Sears 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
380,'Sears Auto 135mm f/2.8-22.0',NULL,4,135,135,2.8,22.0,150,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
381,'Sigma Telemax 135mm f/2.8-22.0',NULL,6,135,135,2.8,22.0,135,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
382,'Sigma Zoom Macro IG 39-80mm f/3.5',NULL,3,39,80,3.5,3.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
383,'Sigma Sigma-XQ 35mm f/2.8-32.0',NULL,8,35,35,2.8,32.0,50,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
384,'Sigma Fish Eye Ultra-Wideangle 12mm f/8.0-16.0',NULL,7,12,12,8.0,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
385,'Sigma XQ Multi-Coated 28mm f/2.8-22.0',NULL,8,28,28,2.8,22.0,23,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
386,'Sirius 28mm f2.8 Macro MC Automatic 28mm f/2.8-22.0',NULL,8,28,28,2.8,22.0,20,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
387,'Soligor 28 mm C/D 28mm f/2.0-16.0',NULL,8,28,28,2.0,16.0,24,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
388,'Soligor Wide Auto 35mm f/2.8-16.0',NULL,8,35,35,2.8,16.0,40,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
389,'Soligor Zoom 35-70mm f/2.5-3.5',NULL,9,35,70,2.5,3.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
390,'Soligor Zoom 35-70mm f/3.5-4.5',NULL,9,35,70,3.5,4.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
391,'Soligor Soligor C/D 100mm f/2.0-16.0',NULL,6,100,100,2.0,16.0,150,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
392,'Soligor Soligor 105mm f/2.8-16.0',NULL,6,105,105,2.8,16.0,120,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
393,'Soligor Soligor C/D 135mm f/2.0-22.0',NULL,6,135,135,2.0,22.0,180,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
394,'Soligor tele-auto 135mm f/2.8-22.0',NULL,6,135,135,2.8,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
395,'Soligor Tele-Auto 135mm f/3.5-22.0',NULL,4,135,135,3.5,22.0,150,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
396,'Soligor MC Soligor 200mm f/2.8-22.0',NULL,4,200,200,2.8,22.0,250,72);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
397,'Soligor Soligor C/D 200mm f/2.8-22.0',NULL,4,200,200,2.8,22.0,220,77);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
398,'Soligor Tele-auto 300mm f/5.5',NULL,2,300,300,5.5,5.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
399,'Soligor 400mm f/6.3',NULL,1,400,NULL,6.3,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
400,'Steinheil Auto-Cassaron 50mm f/2.8-22.0',NULL,5,50,50,2.8,22.0,80,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
401,'Steinheil Auto-Cassarit 100mm f/3.5-22.0',NULL,6,100,100,3.5,22.0,NULL,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
402,'Steinheil Manchen Edixa-Auto-Cassaron 50mm f/2.8-22.0',NULL,5,50,50,2.8,22.0,80,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
403,'Steinheil Manchen Tele-Quinar 200mm f/4.5-32.0',NULL,4,200,200,4.5,32.0,210,54);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
404,'Tokina 17mm f3.5 TL RMC 17mm f/3.5-16.0',NULL,8,17,17,3.5,16.0,NULL,67);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
405,'Tokina RMC wide-auto 28mm f/2.8',NULL,8,28,28,2.8,2.8,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
406,'Tokina Zoom 28-85mm f/4.5',NULL,9,28,85,4.5,4.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
407,'Tokina Wide-Auto 35mm f/2.8-16.0',NULL,8,35,35,2.8,16.0,40,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
408,'Tokina Zoom 75-260mm f/4.5',NULL,9,75,260,4.5,4.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
409,'Tokina AT-X 80-200mm f/2.8',NULL,9,80,200,2.8,2.8,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
410,'Tokina Zoom 80-200mm f/4.5',NULL,9,80,200,4.5,4.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
411,'Tokina RMC Tokina 135mm f/2.8-22.0',NULL,6,135,135,2.8,22.0,150,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
412,'Tomioka Tominon 50mm f/2.0-16.0',NULL,1,50,50,2.0,16.0,NULL,49);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
413,'Tomioka Tominon 55mm f/1.2-16.0',NULL,5,55,55,1.2,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
414,'Tomioka Tominon 55mm f/1.4-16.0',NULL,5,55,55,1.4,16.0,NULL,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
415,'Vivitar n/a 28mm f/2.5',NULL,8,28,28,2.5,2.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
416,'Vivitar Vivitar Series 1 Auto Wide Angle 28mm f/1.9-16.0',NULL,8,28,28,1.9,16.0,30,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
417,'Vivitar Macro Focusing Zoom 28-210mm f/3.5-22.0',NULL,9,28,210,3.5,22.0,250,72);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
418,'Vivitar 35mm f/1.9-16.0',NULL,1,35,NULL,1.9,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
419,'Vivitar n/a 35mm f/3.5',NULL,8,35,35,3.5,3.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
420,'Vivitar Auto Wide Angle 35mm f/2.8-22.0',NULL,8,35,35,2.8,22.0,40,52);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
421,'Vivitar Series-1 Varifocal 35-85mm f/2.8-16.0',1974,3,35,85,2.8,16.0,NULL,72);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
422,'Vivitar Zoom 35-205mm f/3.8',NULL,9,35,205,3.8,3.8,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
423,'Vivitar Auto Macro 55mm f/2.8-16.0',NULL,3,55,55,2.8,16.0,21,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
424,'Vivitar Zoom 75-205mm',NULL,9,75,205,NULL,NULL,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
425,'Vivitar Series-1 Flat Field Macro 90-180mm f/4.5-22.0',1973,9,90,180,4.5,22.0,70,72);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
426,'Vivitar Series-1 135mm f/2.3-22.0',NULL,4,135,135,2.3,22.0,150,72);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
427,'Vivitar Auto Telephoto 135mm f/2.8-22.0',NULL,4,135,135,2.8,22.0,140,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
428,'Vivitar Tele 200mm f/3.5-22.0',1975,4,200,200,3.5,22.0,183,62);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
429,'Vivitar n/a 400mm f/5.6',NULL,2,400,400,5.6,5.6,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
430,'Vivitar Series-1 Aspherical Mirror 450mm f/4.5',1983,2,450,450,4.5,4.5,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
431,'Vivitar Tele 500mm f/6.3-32.0',NULL,2,500,500,6.3,32.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
432,'Vivitar Solid Cat 600mm f/8.0',NULL,2,600,600,8.0,8.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
433,'Vivitar Solid Cat 800mm f/11.0',NULL,2,800,800,11.0,11.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
434,'Yashica Auto Yashinon-DX 28mm f/2.8-16.0',NULL,7,28,28,2.8,16.0,40,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
435,'Yashica Auto Yashinon-DX 35mm f/2.8-16.0',NULL,8,35,35,2.8,16.0,40,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
436,'Yashica Super Yashinon 35mm f/2.8-16.0',1960,8,35,35,2.8,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
437,'Yashica Auto Yashinon DS-M 50mm f/1.4-16.0',NULL,5,50,50,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
438,'Yashica Auto Yashinon-DS 50mm f/1.4-16.0',NULL,5,50,50,1.4,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
439,'Yashica Auto Yashinon-DX 50mm f/1.7-16.0',NULL,5,50,50,1.7,16.0,48,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
440,'Yashica Auto Yashinon 50mm f/1.8-16.0',NULL,5,50,50,1.8,16.0,50,55);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
441,'Yashica Yashinon 50mm f/1.9-16.0',NULL,5,50,50,1.9,16.0,55,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
442,'Yashica Auto Yashinon 50mm f/2.0-16.0',1960,5,50,50,2.0,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
443,'Yashica Auto Yashinon 55mm f/1.2-16.0',NULL,5,55,55,1.2,16.0,50,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
444,'Yashica Macro Yashinon 60mm f/2.8-22.0',NULL,3,60,60,2.8,22.0,23,58);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
445,'Yashica Super Yashinon 100mm f/2.8-22.0',1960,6,100,100,2.8,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
446,'Yashica Auto Yashinon-DX 135mm f/2.8-22.0',NULL,6,135,135,2.8,22.0,150,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
447,'Yashica Super Yashinon 135mm f/2.8-22.0',1960,6,135,135,2.8,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
448,'Yashica Super Yashinon 135mm f/3.5-22.0',1960,6,135,135,3.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
449,'Yashica Super Yashinon 180mm f/3.5-22.0',1960,4,180,180,3.5,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
450,'Yashica Super Yashinon 250mm f/4.0-22.0',1960,2,250,250,4.0,22.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
451,'Zeiss Ikon / Voigtlander Distagon 25mm f/2.8-16.0',1969,8,25,25,2.8,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
452,'Zeiss Ikon / Voigtlander Distagon 25mm f/4.0-16.0',1969,8,25,25,4.0,16.0,NULL,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
453,'Zeiss Ikon / Voigtlander Skoparex 35mm f/3.4-16.0',1969,8,35,35,3.4,16.0,30,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
454,'Zeiss Ikon / Voigtlander Ultron 50mm f/1.8-16.0',1969,5,50,50,1.8,16.0,45,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
455,'Zeiss Ikon / Voigtlander Tessar 50mm f/2.8-16.0',1969,5,50,50,2.8,16.0,45,NULL);
INSERT INTO public.lens (lens_id,"name","year",lens_category_id,focal_length_min,focal_length_max,aperture_max,aperture_min,focusing_distance_min,filter_size) VALUES (
456,'Zeiss Ikon / Voigtlander Dynarex 135mm f/4.0-22.0',1969,4,135,135,4.0,22.0,NULL,NULL);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
1,TO_DATE('2013-02-01','YYYY-MM-DD'),1,106,1,240.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
2,TO_DATE('2013-02-02','YYYY-MM-DD'),2,113,2,60.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
3,TO_DATE('2013-02-02','YYYY-MM-DD'),3,110,2,220.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
4,TO_DATE('2013-02-03','YYYY-MM-DD'),4,122,2,450.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
5,TO_DATE('2013-02-04','YYYY-MM-DD'),5,123,2,420.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
6,TO_DATE('2013-02-04','YYYY-MM-DD'),6,124,1,140.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
7,TO_DATE('2013-02-05','YYYY-MM-DD'),7,125,2,60.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
8,TO_DATE('2013-02-06','YYYY-MM-DD'),8,106,3,130.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
9,TO_DATE('2013-02-07','YYYY-MM-DD'),9,110,2,220.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
10,TO_DATE('2013-02-07','YYYY-MM-DD'),9,111,2,56.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
11,TO_DATE('2013-02-07','YYYY-MM-DD'),9,112,2,45.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
12,TO_DATE('2013-02-08','YYYY-MM-DD'),10,134,3,35.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
13,TO_DATE('2013-02-09','YYYY-MM-DD'),11,135,1,28.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
14,TO_DATE('2013-02-10','YYYY-MM-DD'),9,106,2,240.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
15,TO_DATE('2013-02-10','YYYY-MM-DD'),9,113,2,68.0);
INSERT INTO public.sale (sale_id,"date",customer_id,lens_id,sales_channel_id,amount) VALUES (
16,TO_DATE('2013-02-10','YYYY-MM-DD'),9,113,2,68.0);


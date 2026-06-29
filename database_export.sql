--
-- PostgreSQL database dump
--

\restrict H9x31x1dKflWbo0f7GDZ0javDaz60zcl7NwxTZaJtbJpcFHVrCxkf0q8pZBa6Yk

-- Dumped from database version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: discounts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.discounts (
    id integer NOT NULL,
    code character varying(50),
    description text,
    type character varying(20),
    value numeric(10,2),
    valid_until date,
    max_uses integer,
    used_count integer DEFAULT 0,
    CONSTRAINT discounts_type_check CHECK (((type)::text = ANY ((ARRAY['percentage'::character varying, 'fixed'::character varying])::text[])))
);


ALTER TABLE public.discounts OWNER TO postgres;

--
-- Name: discounts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.discounts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.discounts_id_seq OWNER TO postgres;

--
-- Name: discounts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.discounts_id_seq OWNED BY public.discounts.id;


--
-- Name: menu_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.menu_items (
    id integer NOT NULL,
    name character varying(200) NOT NULL,
    description text,
    price numeric(10,2) NOT NULL,
    category character varying(100),
    available boolean DEFAULT true,
    image_url text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.menu_items OWNER TO postgres;

--
-- Name: menu_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.menu_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.menu_items_id_seq OWNER TO postgres;

--
-- Name: menu_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.menu_items_id_seq OWNED BY public.menu_items.id;


--
-- Name: system_settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.system_settings (
    id integer NOT NULL,
    restaurant_name character varying(200) DEFAULT 'Bulanda Canteen'::character varying,
    restaurant_phone character varying(50) DEFAULT '+254700000000'::character varying,
    restaurant_email character varying(100) DEFAULT 'info@bulandacanteen.com'::character varying,
    restaurant_address text DEFAULT 'Nairobi, Kenya'::text,
    currency character varying(10) DEFAULT 'KES'::character varying,
    vat_rate numeric(5,2) DEFAULT 16,
    service_charge numeric(5,2) DEFAULT 0,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    receipt_header text DEFAULT 'Thank you for dining with us!'::text,
    receipt_footer text DEFAULT 'Please come again'::text
);


ALTER TABLE public.system_settings OWNER TO postgres;

--
-- Name: system_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.system_settings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_settings_id_seq OWNER TO postgres;

--
-- Name: system_settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.system_settings_id_seq OWNED BY public.system_settings.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(100) NOT NULL,
    password character varying(255) NOT NULL,
    full_name character varying(200) NOT NULL,
    role character varying(50) NOT NULL,
    pin_code character varying(10),
    is_active boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['admin'::character varying, 'manager'::character varying, 'waiter'::character varying, 'cashier'::character varying, 'kitchen'::character varying])::text[])))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: discounts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discounts ALTER COLUMN id SET DEFAULT nextval('public.discounts_id_seq'::regclass);


--
-- Name: menu_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_items ALTER COLUMN id SET DEFAULT nextval('public.menu_items_id_seq'::regclass);


--
-- Name: system_settings id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.system_settings ALTER COLUMN id SET DEFAULT nextval('public.system_settings_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: discounts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.discounts (id, code, description, type, value, valid_until, max_uses, used_count) FROM stdin;
1	WELCOME10	10% off first order	percentage	10.00	2025-12-31	100	0
\.


--
-- Data for Name: menu_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.menu_items (id, name, description, price, category, available, image_url, created_at) FROM stdin;
10	Ugali Brown	Brown maize meal	100.00	Food	t	\N	2026-04-17 13:12:00.871322
11	Rice Plain	Steamed white rice	100.00	Food	t	\N	2026-04-17 13:12:00.871322
12	Ugali White	White maize meal	50.00	Food	t	\N	2026-04-17 13:12:00.871322
16	Cabbage	Steamed cabbage	30.00	Food	t	\N	2026-04-17 13:12:00.871322
17	Chicken 1/4	Quarter chicken	350.00	Food	t	\N	2026-04-17 13:12:00.871322
18	Chicken Full	Whole chicken	1500.00	Food	t	\N	2026-04-17 13:12:00.871322
19	Chicken Piece	Single chicken piece	200.00	Food	t	\N	2026-04-17 13:12:00.871322
20	Chips Masala	Spiced french fries	150.00	Food	t	\N	2026-04-17 13:12:00.871322
21	Githeri Plain	Maize and beans	100.00	Food	t	\N	2026-04-17 13:12:00.871322
22	Irish Potatoes	Fried or boiled potatoes	80.00	Food	t	\N	2026-04-17 13:12:00.871322
23	Kachumbari	Fresh tomato and onion salsa	50.00	Food	t	\N	2026-04-17 13:12:00.871322
24	Kales	Steamed kale	30.00	Food	t	\N	2026-04-17 13:12:00.871322
25	Liver Plain	Fried liver	200.00	Food	t	\N	2026-04-17 13:12:00.871322
26	Matoke	Steamed green bananas	100.00	Food	t	\N	2026-04-17 13:12:00.871322
27	Matumbo	Tripe stew	150.00	Food	t	\N	2026-04-17 13:12:00.871322
28	Mboga Kienyeji	Traditional vegetables	50.00	Food	t	\N	2026-04-17 13:12:00.871322
29	Tilapia Fish Full	Whole tilapia fish	400.00	Food	t	\N	2026-04-17 13:12:00.871322
30	Tilapia Fish Half	Half tilapia fish	200.00	Food	t	\N	2026-04-17 13:12:00.871322
31	Turkey	Turkey meat	250.00	Food	t	\N	2026-04-17 13:12:00.871322
33	Chapati	Flatbread	30.00	Food	t	\N	2026-04-17 13:12:00.871322
34	Nduma	Arrow root	50.00	Food	t	\N	2026-04-17 13:12:00.871322
35	Boiled Eggs	Hard boiled eggs	60.00	Food	t	\N	2026-04-17 13:12:00.871322
36	Plain Omelette	Plain egg omelette	60.00	Food	t	\N	2026-04-17 13:12:00.871322
37	Rolex	Egg rolled in chapati	90.00	Food	t	\N	2026-04-17 13:12:00.871322
38	Spanish Omelette	Omelette with vegetables	150.00	Food	t	\N	2026-04-17 13:12:00.871322
39	Fruit Salad	Mixed fresh fruits	70.00	Food	t	\N	2026-04-17 13:12:00.871322
40	Kebab	Grilled meat skewer	70.00	Food	t	\N	2026-04-17 13:12:00.871322
41	Samosa	Fried pastry with filling	50.00	Food	t	\N	2026-04-17 13:12:00.871322
43	Smokies	Smoked sausage	40.00	Food	t	\N	2026-04-17 13:12:00.871322
44	Toast Bread	Toasted bread slices	100.00	Food	t	\N	2026-04-17 13:12:00.871322
45	Black Chocolate	Hot black chocolate	50.00	Hot Beverage	t	\N	2026-04-17 13:12:00.897557
46	Black Coffee	Plain black coffee	50.00	Hot Beverage	t	\N	2026-04-17 13:12:00.897557
47	Black Tea	Plain black tea	30.00	Hot Beverage	t	\N	2026-04-17 13:12:00.897557
48	Chai Dawa	Spiced herbal tea	80.00	Hot Beverage	t	\N	2026-04-17 13:12:00.897557
49	Glass of Milk	Warm or cold milk	120.00	Hot Beverage	t	\N	2026-04-17 13:12:00.897557
50	Hot Water	Plain hot water	20.00	Hot Beverage	t	\N	2026-04-17 13:12:00.897557
51	Lemon Tea	Tea with lemon	50.00	Hot Beverage	t	\N	2026-04-17 13:12:00.897557
52	Milk Tea	Tea with milk	50.00	Hot Beverage	t	\N	2026-04-17 13:12:00.897557
53	Porridge	Traditional porridge	50.00	Hot Beverage	t	\N	2026-04-17 13:12:00.897557
54	Special Tea	Special blend tea	100.00	Hot Beverage	t	\N	2026-04-17 13:12:00.897557
55	White Chocolate	White hot chocolate	70.00	Hot Beverage	t	\N	2026-04-17 13:12:00.897557
56	White Coffee	Coffee with milk	70.00	Hot Beverage	t	\N	2026-04-17 13:12:00.897557
57	Avocado Juice	Fresh avocado juice	100.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
58	Beetroot Juice	Fresh beetroot juice	150.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
59	Chocolate Milkshake	Creamy chocolate milkshake	350.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
60	Cocktail Juice	Mixed fruit cocktail	100.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
61	Mango Juice B	Mango juice - Large	100.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
62	Mango Juice S	Mango juice - Small	70.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
63	Mineral Water 1Ltr	1 Liter mineral water	70.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
64	Mineral Water 500ml	500ml mineral water	40.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
65	Minute Maid 1Ltr	Minute Maid - 1 Liter	150.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
66	Minute Maid 400ml	Minute Maid - 400ml	80.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
67	Orange Juice B	Orange juice - Large	100.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
68	Orange Juice S	Orange juice - Small	70.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
69	Passion Juice S	Passion fruit juice - Small	70.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
70	Passion Juice B	Passion fruit juice - Large	100.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
71	Pineapple Juice B	Pineapple juice - Large	100.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
72	Pineapple Juice S	Pineapple juice - Small	70.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
73	Predator	Energy drink	70.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
74	Smoothie	Fruit smoothie	300.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
75	Soda 300ml	Soft drink 300ml	50.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
76	Soda 500ml	Soft drink 500ml	60.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
77	Strawberry Milkshake	Strawberry milkshake	350.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
78	Vanilla Milkshake	Vanilla milkshake	350.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
79	Watermelon Juice S	Watermelon juice - Small	70.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
80	Watermelon Juice B	Watermelon juice - Large	100.00	Soft Drinks	t	\N	2026-04-17 13:12:00.901447
81	Food Service Charge	Service charge for food items	100.00	Service Charge	t	\N	2026-04-17 13:12:00.905546
82	Fruit Service Charge	Service charge for fruits	50.00	Service Charge	t	\N	2026-04-17 13:12:00.905546
83	Container	Takeaway container/bag	30.00	Service Charge	t	\N	2026-04-20 11:13:14.726345
42	Sausage	Pork or beef sausage	50.00	Food	t	\N	2026-04-17 13:12:00.871322
15	Beef Pilau	Spiced rice with beef	150.00	Food	t	\N	2026-04-17 13:12:00.871322
13	Beans Half	Half portion of beans	20.00	Food	t	\N	2026-04-17 13:12:00.871322
32	Andazi	East African doughnut	20.00	Food	t	\N	2026-04-17 13:12:00.871322
9	Chips Plain	Crispy french fries	100.00	Food	t	\N	2026-04-17 13:12:00.871322
85	Hot Dog	HotDog	100.00	Snacks	t	\N	2026-05-01 08:15:30.252173
14	Beans Plain	Full portion of beans	40.00	Food	t	\N	2026-04-17 13:12:00.871322
\.


--
-- Data for Name: system_settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.system_settings (id, restaurant_name, restaurant_phone, restaurant_email, restaurant_address, currency, vat_rate, service_charge, updated_at, receipt_header, receipt_footer) FROM stdin;
1	Bulanda Canteen	+254700000000	info@bulandacanteen.com	Nairobi, Kenya	KES	16.00	0.00	2026-04-20 13:37:41.840779	Thank you for dining with us!	Please come again
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, password, full_name, role, pin_code, is_active, created_at) FROM stdin;
3	manager	manager123	Restaurant Manager	manager	2222	t	2026-04-20 13:37:41.898691
5	mary_cashier	cashier123	Mary Cashier	cashier	3333	t	2026-04-20 13:37:41.898691
7	George	5555hash	George Mark	waiter	5555	t	2026-05-01 12:02:10.378875
1	admin	$2b$10$YourHashWillBeSetLater	Bulanda Admin	admin	1234	t	2026-04-17 12:00:18.896073
4	john_waiter	waiter123	John Waiter	waiter	1111	t	2026-04-20 13:37:41.898691
\.


--
-- Name: discounts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.discounts_id_seq', 1, true);


--
-- Name: menu_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.menu_items_id_seq', 85, true);


--
-- Name: system_settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.system_settings_id_seq', 1, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 7, true);


--
-- Name: discounts discounts_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discounts
    ADD CONSTRAINT discounts_code_key UNIQUE (code);


--
-- Name: discounts discounts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discounts
    ADD CONSTRAINT discounts_pkey PRIMARY KEY (id);


--
-- Name: menu_items menu_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_items
    ADD CONSTRAINT menu_items_pkey PRIMARY KEY (id);


--
-- Name: system_settings system_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.system_settings
    ADD CONSTRAINT system_settings_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

\unrestrict H9x31x1dKflWbo0f7GDZ0javDaz60zcl7NwxTZaJtbJpcFHVrCxkf0q8pZBa6Yk


--
-- PostgreSQL database dump
--

\restrict Ims7Kq1nVIQwDs9fq9Kguh7ZHxK6flcQXZurSQuxfwoLZ47J518fOq29d3nFznE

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
-- Name: audit_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.audit_logs (
    id integer NOT NULL,
    user_name character varying(100),
    user_role character varying(50),
    action character varying(200),
    details text,
    ip_address character varying(50),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.audit_logs OWNER TO postgres;

--
-- Name: audit_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.audit_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.audit_logs_id_seq OWNER TO postgres;

--
-- Name: audit_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.audit_logs_id_seq OWNED BY public.audit_logs.id;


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
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    id integer NOT NULL,
    order_id integer,
    item_name character varying(200),
    item_price numeric(10,2),
    quantity integer,
    modifiers text[],
    course_type character varying(50)
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- Name: order_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_items_id_seq OWNER TO postgres;

--
-- Name: order_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_items_id_seq OWNED BY public.order_items.id;


--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    order_number character varying(50) NOT NULL,
    table_id integer,
    customer_name character varying(200),
    customer_phone character varying(20),
    total numeric(10,2) NOT NULL,
    tax numeric(10,2) DEFAULT 0,
    discount numeric(10,2) DEFAULT 0,
    status character varying(50) DEFAULT 'pending'::character varying,
    order_type character varying(50) DEFAULT 'dine_in'::character varying,
    created_by integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    waiter character varying(100),
    paid_by character varying(100),
    paid_at timestamp without time zone,
    amount_paid numeric(10,2) DEFAULT 0,
    container_fee numeric(10,2) DEFAULT 0,
    delivery_fee numeric(10,2) DEFAULT 0,
    subtotal numeric(10,2) DEFAULT 0,
    payment_method character varying(50),
    voided_by character varying(100),
    void_reason text,
    voided_at timestamp without time zone,
    order_status character varying(20) DEFAULT 'open'::character varying,
    items jsonb
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO postgres;

--
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- Name: shifts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shifts (
    id integer NOT NULL,
    user_id integer,
    clock_in timestamp without time zone NOT NULL,
    clock_out timestamp without time zone,
    total_hours numeric(5,2),
    status character varying(20) DEFAULT 'active'::character varying
);


ALTER TABLE public.shifts OWNER TO postgres;

--
-- Name: shifts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.shifts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.shifts_id_seq OWNER TO postgres;

--
-- Name: shifts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.shifts_id_seq OWNED BY public.shifts.id;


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
-- Name: void_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.void_logs (
    id integer NOT NULL,
    order_id integer,
    voided_by integer,
    void_type character varying(50),
    reason text,
    amount numeric(10,2),
    approved_by integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT void_logs_void_type_check CHECK (((void_type)::text = ANY ((ARRAY['void'::character varying, 'refund'::character varying, 'discount'::character varying])::text[])))
);


ALTER TABLE public.void_logs OWNER TO postgres;

--
-- Name: void_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.void_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.void_logs_id_seq OWNER TO postgres;

--
-- Name: void_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.void_logs_id_seq OWNED BY public.void_logs.id;


--
-- Name: audit_logs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_logs ALTER COLUMN id SET DEFAULT nextval('public.audit_logs_id_seq'::regclass);


--
-- Name: discounts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discounts ALTER COLUMN id SET DEFAULT nextval('public.discounts_id_seq'::regclass);


--
-- Name: menu_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_items ALTER COLUMN id SET DEFAULT nextval('public.menu_items_id_seq'::regclass);


--
-- Name: order_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items ALTER COLUMN id SET DEFAULT nextval('public.order_items_id_seq'::regclass);


--
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- Name: shifts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shifts ALTER COLUMN id SET DEFAULT nextval('public.shifts_id_seq'::regclass);


--
-- Name: system_settings id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.system_settings ALTER COLUMN id SET DEFAULT nextval('public.system_settings_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: void_logs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.void_logs ALTER COLUMN id SET DEFAULT nextval('public.void_logs_id_seq'::regclass);


--
-- Data for Name: audit_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.audit_logs (id, user_name, user_role, action, details, ip_address, created_at) FROM stdin;
1	\N	\N	Menu	Toggled Andazi availability to false	local	2026-04-28 16:44:58.255998
2	\N	\N	Menu	Toggled Andazi availability to true	local	2026-04-28 16:45:00.150192
3	\N	\N	Menu	Toggled Beans Half availability to false	local	2026-04-28 16:45:01.875124
4	\N	\N	Menu	Toggled Beans Half availability to true	local	2026-04-28 16:45:02.761567
5	\N	\N	Menu	Toggled Andazi availability to false	local	2026-04-28 16:45:07.661808
6	\N	\N	Menu	Toggled Beans Plain availability to false	local	2026-04-28 16:46:49.260037
7	\N	\N	Menu	Toggled Beans Plain availability to true	local	2026-04-28 16:46:49.894422
8	\N	\N	Menu	Toggled Andazi availability to true	local	2026-04-28 16:46:50.740545
9	\N	\N	Menu	Toggled Andazi availability to false	local	2026-04-28 16:53:19.394715
10	\N	\N	Menu	Toggled Andazi availability to true	local	2026-04-28 17:00:22.253746
11	\N	\N	Menu	Toggled Chips Plain availability to false	local	2026-04-28 17:00:39.478597
12	\N	\N	Menu	Toggled Chips Plain availability to true	local	2026-04-28 17:08:10.700762
13	\N	\N	Menu	Toggled Andazi availability to false	local	2026-04-28 17:08:16.070074
14	\N	\N	Menu	Toggled Andazi availability to true	local	2026-04-28 17:22:36.316833
15	\N	\N	Menu	Toggled Andazi availability to false	local	2026-04-28 17:22:38.662524
16	\N	\N	Menu	Toggled Beans Half availability to false	local	2026-04-28 17:22:40.450216
17	\N	\N	Menu	Toggled Beans Half availability to true	local	2026-04-28 17:22:42.571828
18	\N	\N	Menu	Toggled Beans Half availability to false	local	2026-04-28 17:22:43.425232
19	\N	\N	Menu	Toggled Andazi availability to true	local	2026-04-28 17:23:21.697777
20	\N	\N	Menu	Toggled Beans Half availability to true	local	2026-04-28 17:23:23.612569
21	\N	\N	Menu	Toggled Andazi availability to false	local	2026-04-28 17:28:52.425481
22	\N	\N	Menu	Toggled Andazi availability to true	local	2026-04-28 17:28:54.919458
23	\N	\N	Menu	Toggled Beans Plain availability to false	local	2026-04-28 17:29:22.511011
24	\N	\N	Menu	Toggled Beans Plain availability to true	local	2026-04-28 17:31:37.702797
25	\N	\N	Menu	Toggled Beef Pilau availability to false	local	2026-04-29 11:54:34.24926
26	\N	\N	Menu	Toggled Beef Pilau availability to true	local	2026-04-29 11:54:35.081491
27	\N	\N	Menu	Toggled Beans Half availability to false	local	2026-04-29 12:19:24.099856
28	\N	\N	Menu	Toggled Beans Half availability to true	local	2026-04-29 12:19:25.223025
29	\N	\N	Menu	Toggled Andazi availability to false	local	2026-04-29 12:48:51.17176
30	\N	\N	Menu	Toggled Andazi availability to true	local	2026-04-29 12:48:52.456732
31	\N	\N	Menu	Added new item Kebab	local	2026-04-29 15:17:56.905684
32	\N	\N	Menu	Deleted menu item Kebab	local	2026-04-29 15:22:50.593281
33	\N	\N	Menu	Added new item Hot Dog	local	2026-05-01 08:15:30.401066
34	\N	\N	Staff	Toggled John Waiter status to false	local	2026-05-01 11:27:59.819092
35	\N	\N	Staff	Toggled John Waiter status to true	local	2026-05-01 11:36:58.366205
36	\N	\N	Staff	Toggled Bulanda Admin status to false	local	2026-05-01 11:39:47.099384
37	\N	\N	Staff	Toggled Bulanda Admin status to true	local	2026-05-01 11:39:47.811964
38	\N	\N	Staff	Added new staff George Mark	local	2026-05-01 11:48:09.896808
39	\N	\N	Staff	Toggled Bulanda Admin status to false	local	2026-05-01 12:00:58.194867
40	\N	\N	Staff	Toggled Bulanda Admin status to true	local	2026-05-01 12:00:59.91743
41	\N	\N	Staff	Toggled George Mark status to false	local	2026-05-01 12:01:07.67379
42	\N	\N	Staff	Toggled George Mark status to true	local	2026-05-01 12:01:08.459711
43	\N	\N	Staff	Deleted staff ID 6	local	2026-05-01 12:01:44.423737
44	\N	\N	Staff	Added new staff George Mark	local	2026-05-01 12:02:10.396328
45	\N	\N	Staff	Toggled John Waiter status to false	local	2026-05-01 12:03:12.228901
46	\N	\N	Staff	Toggled John Waiter status to true	local	2026-05-04 15:55:16.181966
47	\N	\N	Staff	Toggled George Mark status to false	local	2026-05-04 16:04:55.450459
48	\N	\N	Staff	Toggled George Mark status to true	local	2026-05-04 16:05:12.587269
49	\N	\N	Staff	Toggled George Mark status to false	local	2026-05-04 16:05:20.900955
50	\N	\N	Staff	Toggled George Mark status to true	local	2026-05-04 16:05:21.594708
51	\N	\N	Staff	Toggled George Mark status to false	local	2026-05-04 16:43:12.689774
52	\N	\N	Staff	Toggled George Mark status to true	local	2026-05-04 16:43:13.972465
53	\N	\N	Staff	Toggled Bulanda Admin status to false	local	2026-05-04 16:44:58.723767
54	\N	\N	Staff	Toggled Bulanda Admin status to true	local	2026-05-04 16:44:59.275997
55	\N	\N	Staff	Toggled John Waiter status to false	local	2026-05-04 16:55:19.882283
56	\N	\N	Staff	Toggled John Waiter status to true	local	2026-05-04 16:55:21.272842
57	\N	\N	Staff	Toggled Bulanda Admin status to false	local	2026-05-04 17:10:03.613405
58	\N	\N	Staff	Toggled Bulanda Admin status to true	local	2026-05-04 17:10:08.327624
59	\N	\N	Staff	Toggled John Waiter status to false	local	2026-05-04 17:10:14.229028
60	\N	\N	Staff	Toggled John Waiter status to true	local	2026-05-04 17:10:22.933616
61	\N	\N	Menu	Toggled Andazi availability to false	local	2026-05-05 09:15:11.287467
62	\N	\N	Menu	Toggled Andazi availability to true	local	2026-05-05 09:16:11.984653
63	\N	\N	Menu	Toggled Andazi availability to false	local	2026-05-05 10:07:13.18342
64	\N	\N	Menu	Toggled Andazi availability to true	local	2026-05-05 10:07:14.82906
65	\N	\N	Menu	Toggled Beans Half availability to false	local	2026-05-05 10:07:16.314429
66	\N	\N	Menu	Toggled Beans Half availability to true	local	2026-05-05 10:07:17.54955
67	\N	\N	Menu	Toggled Beef Pilau availability to false	local	2026-05-05 10:08:49.653685
68	\N	\N	Menu	Toggled Beef Pilau availability to true	local	2026-05-05 10:08:52.187978
69	\N	\N	Menu	Toggled Andazi availability to false	local	2026-05-05 10:10:56.671358
70	\N	\N	Menu	Toggled Andazi availability to true	local	2026-05-05 10:10:57.462406
71	\N	\N	Menu	Toggled Beans Half availability to false	local	2026-05-05 10:11:03.424508
72	\N	\N	Menu	Toggled Beans Half availability to true	local	2026-05-05 10:11:04.210087
73	Super Admin	admin	Menu	Toggled Beans Plain availability to false	local	2026-05-05 10:13:54.635693
74	George Mark	waiter	Order	Created order #55 for Table Table 5 - Total: KSh 1500	local	2026-05-05 11:18:35.325103
75	Mary Cashier	cashier	Payment	Processed payment of KSh 220.00 for order #22	local	2026-05-05 11:19:14.310685
76	Mary Cashier	cashier	Payment	Processed payment of KSh 500.00 for order #19	local	2026-05-05 11:19:38.044578
77	Super Admin	admin	Menu	Toggled Beans Plain availability to true	local	2026-05-05 11:20:09.760816
78	Super Admin	admin	Backup	Created full system backup	local	2026-05-05 11:25:24.841134
79	Mary Cashier	cashier	Payment	Processed payment of KSh 60.00 for order #53	local	2026-05-05 11:26:43.324705
80	Mary Cashier	cashier	Payment	Processed payment of KSh 210.00 for order #25	local	2026-05-05 11:29:05.021422
81	George Mark	waiter	Order	Created order #56 for Table Table 4 - Total: KSh 150	local	2026-05-05 14:08:03.050854
82	John Cashier	cashier	Payment	Processed payment of KSh 150.00 for order #56	local	2026-05-05 14:08:59.189463
83	Super Admin	admin	Login	Admin logged in	local	2026-05-05 14:09:27.788014
84	Super Admin	admin	Login	Admin logged in	local	2026-05-05 14:25:20.245801
85	Super Admin	admin	Login	Admin logged in	local	2026-05-05 14:30:36.090734
86	Super Admin	admin	Login	Admin logged in	local	2026-05-05 14:31:03.789029
87	Super Admin	admin	Login	Admin logged in	local	2026-05-05 14:36:25.750358
88	Super Admin	admin	Login	Admin logged in	local	2026-05-05 14:36:55.184278
89	Super Admin	admin	Login	Admin logged in	local	2026-05-05 14:41:20.863281
90	Bulanda Admin	admin	Login	Admin logged in	local	2026-05-05 14:47:52.453508
91	Restaurant Manager	manager	Login	Admin logged in	local	2026-05-05 14:48:00.932834
92	Mary Cashier	cashier	Payment	Processed payment of KSh 340.00 for order #20	local	2026-05-05 14:56:50.719233
93	Restaurant Manager	manager	Login	Admin logged in	local	2026-05-05 15:59:19.319774
94	John Waiter	waiter	Order	Created order #57 for Andrew Muchiri - Total: KSh 400	local	2026-05-05 16:09:26.125304
95	John Waiter	waiter	Order	Created order #58 for Takeaway Customer - Total: KSh 90	local	2026-05-05 16:10:01.956573
96	John Waiter	waiter	Order	Created order #59 for Table Table 3 - Total: KSh 150	local	2026-05-05 16:10:51.660009
97	John Waiter	waiter	Order	Created order #60 for Table Table 2 - Total: KSh 500	local	2026-05-11 11:47:57.13613
98	John Waiter	waiter	Order	Created order #61 for Table Table 5 - Total: KSh 200	local	2026-05-11 11:49:25.71433
99	John Waiter	waiter	Order	Created order #62 for Table Table 5 - Total: KSh 200	local	2026-05-11 11:51:02.652778
100	John Waiter	waiter	Order	Created order #63 for Table Table 5 - Total: KSh 50	local	2026-05-11 11:51:24.266938
101	Mary Cashier	cashier	Payment	Processed payment of KSh 50.00 for order #63	local	2026-05-11 11:59:47.882172
102	Bulanda Admin	admin	Login	Admin logged in	local	2026-05-11 12:06:03.883272
103	Bulanda Admin	admin	Menu	Toggled Sausage availability to false	local	2026-05-11 12:07:52.641958
104	Bulanda Admin	admin	Menu	Toggled Sausage availability to true	local	2026-05-11 12:07:53.631805
105	Bulanda Admin	admin	Logout	User logged out	local	2026-05-11 12:10:08.97646
106	John Waiter	waiter	Order	Created order #64 for Table Table 4 - Total: KSh 60	local	2026-05-11 12:14:32.299158
107	Mary Cashier	cashier	Payment	Processed payment of KSh 150.00 for order #59	local	2026-05-11 12:19:49.036633
108	John Waiter	waiter	Order	Created order #65 for Table Table 5 - Total: KSh 380	local	2026-05-15 10:49:08.911646
109	John Waiter	waiter	Order	Created order #66 for Table Table 6 - Total: KSh 350	local	2026-05-15 10:49:14.418169
110	John Waiter	waiter	Order	Created order #67 for Table Table 5 - Total: KSh 100	local	2026-05-15 10:49:22.142439
111	John Waiter	waiter	Order	Created order #68 for Takeaway Customer - Total: KSh 260	local	2026-05-15 10:49:28.373989
112	John Waiter	waiter	Order	Created order #69 for Takeaway Customer - Total: KSh 160	local	2026-05-15 10:49:37.155462
113	Mary Cashier	cashier	Payment	Processed payment of KSh 380.00 for order #65	local	2026-05-15 11:00:40.110301
114	Mary Cashier	cashier	Payment	Processed payment of KSh 500.00 for order #60	local	2026-05-15 11:05:36.626876
115	Mary Cashier	cashier	Payment	Processed payment of KSh 400.00 for order #57	local	2026-05-15 11:06:16.403377
116	John Waiter	waiter	Order	Created order #70 for Table Table 2 - Total: KSh 370	local	2026-05-15 11:19:58.409404
117	John Waiter	waiter	Order	Created order #71 for Takeaway Customer - Total: KSh 110	local	2026-05-15 11:20:06.650878
118	John Waiter	waiter	Order	Created order #72 for Table Table 10 - Total: KSh 350	local	2026-05-15 11:20:15.356357
119	John Waiter	waiter	Order	Created order #73 for Takeaway Customer - Total: KSh 380	local	2026-05-15 11:20:25.44437
120	John Waiter	waiter	Order	Created order #74 for Takeaway Customer - Total: KSh 380	local	2026-05-15 11:20:32.483164
121	John Waiter	waiter	Order	Created order #75 for Takeaway Customer - Total: KSh 230	local	2026-05-15 11:20:43.3271
122	John Waiter	waiter	Order	Created order #76 for Takeaway Customer - Total: KSh 380	local	2026-05-15 11:20:49.165363
123	Mary Cashier	cashier	Payment	Processed payment of KSh 380.00 for order #74	local	2026-05-15 11:22:24.136793
124	Mary Cashier	cashier	Payment	Processed payment of KSh 90.00 for order #58	local	2026-05-15 11:28:57.266079
125	Mary Cashier	cashier	Payment	Processed payment of KSh 350.00 for order #72	local	2026-05-15 11:31:24.804945
126	Mary Cashier	cashier	Payment	Processed payment of KSh 370.00 for order #70	local	2026-05-15 11:40:34.89379
127	Mary Cashier	cashier	Payment	Processed payment of KSh 110.00 for order #71	local	2026-05-15 11:47:24.221901
128	Mary Cashier	cashier	Payment	Processed payment of KSh 230.00 for order #75	local	2026-05-15 11:49:24.813378
129	John Waiter	waiter	Order	Created order #77 for Takeaway Customer - Total: KSh 60	local	2026-05-15 11:56:50.773109
130	John Waiter	waiter	Order	Created order #78 for Takeaway Customer - Total: KSh 230	local	2026-05-15 11:56:57.362699
131	John Waiter	waiter	Order	Created order #79 for Takeaway Customer - Total: KSh 180	local	2026-05-15 11:57:03.891297
132	John Waiter	waiter	Order	Created order #80 for Table Table 2 - Total: KSh 1500	local	2026-05-15 11:57:18.017672
133	John Waiter	waiter	Order	Created order #81 for Takeaway Customer - Total: KSh 230	local	2026-05-15 11:57:22.398341
134	John Waiter	waiter	Order	Created order #82 for Takeaway Customer - Total: KSh 380	local	2026-05-15 11:57:29.621533
135	John Waiter	waiter	Order	Created order #83 for Takeaway Customer - Total: KSh 1530	local	2026-05-15 11:57:35.986673
136	Mary Cashier	cashier	Payment	Processed payment of KSh 30.00 for order #83	local	2026-05-15 12:12:18.95881
137	Mary Cashier	cashier	Payment	Processed payment of KSh 30.00 for order #77	local	2026-05-15 13:06:27.416119
138	Mary Cashier	cashier	Payment	Processed payment of KSh 130.00 for order #81	local	2026-05-15 14:47:17.133824
139	Mary Cashier	cashier	Payment	Processed payment of KSh 230.00 for order #78	local	2026-05-15 15:02:05.196304
140	Mary Cashier	cashier	Payment	Processed payment of KSh 350.00 for order #66	local	2026-05-15 17:09:40.834054
141	John Waiter	waiter	Order	Order created - Total: KSh 480	local	2026-05-16 10:05:34.530113
142	John Waiter	waiter	Order	Order created - Total: KSh NaN	local	2026-05-16 10:05:58.894086
143	John Waiter	waiter	Order	Order created - Total: KSh NaN	local	2026-05-16 10:06:19.521441
144	John Waiter	waiter	Order	Created order #85 for Table Table 3 - Total: KSh 200	local	2026-05-16 10:12:20.952334
145	John Waiter	waiter	Order	Created order #86 for Andrew Muchiri - Total: KSh 200	local	2026-05-16 10:12:40.760469
146	John Waiter	waiter	Order	Created order #87 for Table Table 10 - Total: KSh 350	local	2026-05-16 10:12:52.284019
147	Mary Cashier	cashier	Payment	Processed payment of KSh 200.00 for order #85	local	2026-05-16 10:13:54.739372
148	Mary Cashier	cashier	Payment	Processed payment of KSh 150.00 for order #87	local	2026-05-16 10:15:29.322894
149	Bulanda Admin	admin	Login	Admin logged in	local	2026-05-16 10:26:52.408945
150	John Waiter	waiter	Order	Created order #88 for Takeaway Customer - Total: KSh 180	local	2026-05-16 10:30:16.834834
151	John Waiter	waiter	Order	Created order #89 for Andrew Muchiri - Total: KSh 240	local	2026-05-16 10:31:31.044269
152	Mary Cashier	cashier	Payment	Processed payment of KSh 40.00 for order #89	local	2026-05-16 10:35:33.03699
153	Bulanda Admin	admin	Login	Admin logged in	local	2026-05-16 10:40:18.62423
\.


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
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (id, order_id, item_name, item_price, quantity, modifiers, course_type) FROM stdin;
1	1	Test Item	100.00	1	{}	\N
2	2	Boiled Eggs	60.00	1	{}	\N
3	2	Chicken 1/4	350.00	1	{}	\N
4	3	Chicken Full	1500.00	1	{}	\N
5	4	Cabbage	30.00	1	{}	\N
6	5	Cabbage	30.00	1	{}	\N
7	6	Chicken Full	1500.00	1	{}	\N
8	6	Chips Plain	100.00	1	{}	\N
9	7	Chicken 1/4	350.00	1	{}	\N
10	8	Chicken Piece	200.00	1	{}	\N
11	8	Beans Half	20.00	1	{}	\N
12	9	Beans Plain	40.00	1	{}	\N
13	9	Boiled Eggs	60.00	1	{}	\N
14	10	Beef Pilau	150.00	1	{}	\N
15	10	Chicken Piece	200.00	1	{}	\N
16	11	Chicken 1/4	350.00	1	{}	\N
17	12	Chapati	30.00	1	{}	\N
18	12	Chips Masala	150.00	1	{}	\N
19	13	Chicken Full	1500.00	1	{}	\N
20	14	Chicken Piece	200.00	1	{}	\N
21	14	Githeri Plain	100.00	1	{}	\N
22	15	Chicken Full	1500.00	1	{}	\N
23	15	Chips Masala	150.00	1	{}	\N
24	16	Chicken Piece	200.00	1	{}	\N
25	16	Chips Plain	100.00	1	{}	\N
26	17	Chicken Full	1500.00	1	{}	\N
27	18	Irish Potatoes	80.00	1	{}	\N
28	18	Fruit Salad	70.00	1	{}	\N
29	19	Chicken Piece	200.00	1	{}	\N
30	19	Chips Masala	150.00	1	{}	\N
31	19	Black Coffee	50.00	1	{}	\N
32	20	Milk Tea	50.00	1	{}	\N
33	20	Glass of Milk	120.00	1	{}	\N
34	20	White Coffee	70.00	1	{}	\N
35	21	Glass of Milk	120.00	1	{}	\N
36	21	Lemon Tea	50.00	1	{}	\N
37	22	Glass of Milk	120.00	1	{}	\N
38	23	Chai Dawa	80.00	1	{}	\N
39	23	White Chocolate	70.00	1	{}	\N
40	24	Tilapia Fish Full	400.00	1	{}	\N
41	24	Spanish Omelette	150.00	1	{}	\N
42	25	Plain Omelette	60.00	1	{}	\N
43	25	Samosa	50.00	1	{}	\N
44	26	Plain Omelette	60.00	1	{}	\N
45	26	Toast Bread	100.00	1	{}	\N
46	27	Rice Plain	100.00	1	{}	\N
47	28	Boiled Eggs	60.00	1	{}	\N
48	28	Chicken 1/4	350.00	1	{}	\N
49	29	Chicken 1/4	350.00	1	{}	\N
50	30	Chicken Full	1500.00	1	{}	\N
51	31	Boiled Eggs	60.00	1	{}	\N
52	32	Ugali Brown	100.00	1	{}	\N
53	32	Smokies	40.00	1	{}	\N
54	33	Rolex	90.00	1	{}	\N
55	34	Toast Bread	100.00	1	{}	\N
56	35	Plain Omelette	60.00	1	{}	\N
57	36	Chicken 1/4	350.00	1	{}	\N
58	37	Beans Plain	40.00	1	{}	\N
59	38	Beans Plain	40.00	1	{}	\N
60	38	Andazi	20.00	1	{}	\N
61	39	Chicken 1/4	350.00	1	{}	\N
62	40	Chicken Full	1500.00	1	{}	\N
63	41	Chicken Piece	200.00	1	{}	\N
64	42	Chicken Full	1500.00	1	{}	\N
65	43	Boiled Eggs	60.00	1	{}	\N
66	43	Beans Plain	40.00	1	{}	\N
67	44	Chicken 1/4	350.00	1	{}	\N
68	45	Beans Plain	40.00	1	{}	\N
69	45	Andazi	20.00	1	{}	\N
70	46	Glass of Milk	120.00	1	{}	\N
71	46	Lemon Tea	50.00	1	{}	\N
72	47	Chai Dawa	80.00	1	{}	\N
73	47	White Chocolate	70.00	1	{}	\N
74	48	Chicken Piece	200.00	1	{}	\N
75	48	Chips Masala	150.00	1	{}	\N
76	49	Chips Plain	100.00	1	{}	\N
77	49	Chips Masala	150.00	1	{}	\N
78	50	Chips Masala	150.00	1	{}	\N
79	50	Matoke	100.00	1	{}	\N
80	51	Fruit Salad	70.00	1	{}	\N
81	51	Kebab	70.00	1	{}	\N
82	52	Githeri Plain	100.00	1	{}	\N
83	52	Liver Plain	200.00	1	{}	\N
84	53	Chapati	30.00	1	{}	\N
85	54	Chicken 1/4	350.00	1	{}	\N
86	54	Chapati	30.00	1	{}	\N
87	55	Chicken Full	1500.00	1	{}	\N
88	56	Black Coffee	50.00	1	{}	\N
89	56	Rice Plain	100.00	1	{}	\N
90	57	Chicken Piece	200.00	1	{}	\N
91	57	Chips Plain	100.00	1	{}	\N
92	58	Cabbage	30.00	1	{}	\N
93	58	Chapati	30.00	1	{}	\N
94	59	Chips Masala	150.00	1	{}	\N
95	60	Ugali Brown	100.00	1	{}	\N
96	60	Tilapia Fish Full	400.00	1	{}	\N
97	61	Tilapia Fish Half	200.00	1	{}	\N
98	62	Tilapia Fish Half	200.00	1	{}	\N
99	63	Samosa	50.00	1	{}	\N
100	64	Beans Half	20.00	1	{}	\N
101	64	Andazi	20.00	1	{}	\N
102	64	Andazi	20.00	1	{}	\N
103	65	Chicken 1/4	350.00	1	{}	\N
104	65	Chapati	30.00	1	{}	\N
105	66	Chicken 1/4	350.00	1	{}	\N
106	67	Andazi	20.00	1	{}	\N
107	67	Irish Potatoes	80.00	1	{}	\N
108	68	Chips Masala	150.00	1	{}	\N
109	68	Irish Potatoes	80.00	1	{}	\N
110	69	Cabbage	30.00	1	{}	\N
111	69	Githeri Plain	100.00	1	{}	\N
112	70	Beans Half	20.00	1	{}	\N
113	70	Chicken 1/4	350.00	1	{}	\N
114	71	Andazi	20.00	1	{}	\N
115	71	Boiled Eggs	60.00	1	{}	\N
116	72	Ugali Brown	100.00	1	{}	\N
117	72	Turkey	250.00	1	{}	\N
118	73	Vanilla Milkshake	350.00	1	{}	\N
119	74	Strawberry Milkshake	350.00	1	{}	\N
120	75	Pineapple Juice B	100.00	1	{}	\N
121	75	Pineapple Juice B	100.00	1	{}	\N
122	76	Chocolate Milkshake	350.00	1	{}	\N
123	77	Cabbage	30.00	1	{}	\N
124	78	Tilapia Fish Half	200.00	1	{}	\N
125	79	Beetroot Juice	150.00	1	{}	\N
126	80	Chicken Full	1500.00	1	{}	\N
127	81	Chicken Piece	200.00	1	{}	\N
128	82	Chicken 1/4	350.00	1	{}	\N
129	83	Chicken Full	1500.00	1	{}	\N
130	84	Chocolate Milkshake	350.00	1	{}	\N
131	84	Cocktail Juice	100.00	1	{}	\N
132	85	Chicken Piece	200.00	1	{}	\N
133	86	Chips Plain	100.00	1	{}	\N
134	87	Chicken 1/4	350.00	1	{}	\N
135	88	Avocado Juice	100.00	1	{}	\N
136	88	Lemon Tea	50.00	1	{}	\N
137	89	Orange Juice B	100.00	1	{}	\N
138	89	Mineral Water 500ml	40.00	1	{}	\N
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (id, order_number, table_id, customer_name, customer_phone, total, tax, discount, status, order_type, created_by, created_at, updated_at, waiter, paid_by, paid_at, amount_paid, container_fee, delivery_fee, subtotal, payment_method, voided_by, void_reason, voided_at, order_status, items) FROM stdin;
8	ORD-1776754623499	5	Table Table 5		220.00	0.00	0.00	voided	dine_in	\N	2026-04-21 09:57:03.518243	2026-04-21 10:02:21.342559	John Waiter	\N	\N	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
11	ORD-1776758241931	0	Takeaway Customer		380.00	0.00	0.00	voided	takeaway	\N	2026-04-21 10:57:21.932022	2026-04-21 11:00:35.195556	John Waiter	\N	\N	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
16	ORD-1776758744282	0	Ephraim Odhiambo		400.00	0.00	0.00	voided	delivery	\N	2026-04-21 11:05:44.285773	2026-04-21 11:08:40.578052	John Waiter	\N	\N	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
5	ORD-1776687868941	5	Table 5		30.00	0.00	0.00	paid	dine_in	\N	2026-04-20 15:24:28.94441	2026-04-20 17:06:11.614964	John Waiter	John Cashier	2026-04-21 09:39:53.844822	30.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
4	ORD-1776684394020	0	Ephraim Odhiambo		130.00	0.00	0.00	voided	delivery	\N	2026-04-20 14:26:34.021538	2026-04-21 09:53:35.861582	John Waiter	\N	\N	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
15	ORD-1776758733402	0	Takeaway Customer		1680.00	0.00	0.00	voided	takeaway	\N	2026-04-21 11:05:33.40285	2026-04-21 12:28:46.943233	John Waiter	\N	\N	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
34	ORD-1776762378798	0	Ephraim Odhiambo		200.00	0.00	0.00	paid	delivery	\N	2026-04-21 12:06:18.798653	2026-04-22 12:10:17.00868	Mary Waiter	\N	2026-04-22 12:10:17.00868	0.00	30.00	100.00	100.00	\N	\N	\N	\N	open	\N
14	ORD-1776758724742	0	Takeaway Customer		330.00	0.00	0.00	voided	takeaway	\N	2026-04-21 11:05:24.743335	2026-04-21 12:28:54.295511	John Waiter	\N	\N	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
12	ORD-1776758248441	0	Takeaway Customer		210.00	0.00	0.00	voided	takeaway	\N	2026-04-21 10:57:28.44212	2026-04-21 12:29:05.818253	John Waiter	\N	\N	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
10	ORD-1776754661247	0	Sylvester Ouma		450.00	0.00	0.00	paid	delivery	\N	2026-04-21 09:57:41.258147	2026-04-21 10:01:49.181971	John Waiter	\N	2026-04-21 09:57:41.258147	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
7	ORD-1776754597943	0	Takeaway Customer		380.00	0.00	0.00	paid	takeaway	\N	2026-04-21 09:56:37.982737	2026-04-21 10:09:18.041961	John Waiter	\N	2026-04-21 09:56:37.982737	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
33	ORD-1776762369334	4	Table Table 4		90.00	0.00	0.00	paid	dine_in	\N	2026-04-21 12:06:09.339625	2026-04-22 12:10:58.584846	Mary Waiter	\N	2026-04-22 12:10:58.584846	0.00	30.00	100.00	90.00	\N	\N	\N	\N	open	\N
6	ORD-1776754584768	0	Takeaway Customer		1630.00	0.00	0.00	paid	takeaway	\N	2026-04-21 09:56:24.79838	2026-04-21 10:53:31.504313	John Waiter	\N	2026-04-21 09:56:24.79838	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
29	ORD-1776761715648	0	Takeaway Customer		380.00	0.00	0.00	paid	takeaway	\N	2026-04-21 11:55:15.660565	2026-04-22 12:16:57.567533	John Waiter	Mary Cashier	2026-04-22 12:16:57.567533	0.00	30.00	100.00	350.00	\N	\N	\N	\N	open	\N
9	ORD-1776754638201	7	Table Table 7		100.00	0.00	0.00	paid	dine_in	\N	2026-04-21 09:57:18.234361	2026-04-21 10:56:28.568972	John Waiter	\N	2026-04-21 09:57:18.234361	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
31	ORD-1776761983165	5	Table Table 5		60.00	0.00	0.00	paid	dine_in	\N	2026-04-21 11:59:43.174586	2026-04-22 12:24:14.251054	John Waiter	Peter Cashier	2026-04-22 12:24:14.251054	0.00	30.00	100.00	60.00	\N	\N	\N	\N	open	\N
32	ORD-1776762347303	0	Takeaway Customer		170.00	0.00	0.00	paid	takeaway	\N	2026-04-21 12:05:47.313933	2026-04-22 12:25:00.265099	Mary Waiter	Peter Cashier	2026-04-22 12:25:00.265099	0.00	30.00	100.00	140.00	\N	\N	\N	\N	open	\N
27	ORD-1776760591573	0	kyle	0729686556	200.00	0.00	0.00	paid	delivery	\N	2026-04-21 11:36:31.579416	2026-04-22 12:26:47.995706	John Waiter	Peter Cashier	2026-04-22 12:26:47.995706	0.00	0.00	0.00	200.00	\N	\N	\N	\N	open	\N
13	ORD-1776758257399	0	Andrew Muchiri	0729686556	1600.00	0.00	0.00	paid	delivery	\N	2026-04-21 10:57:37.400267	2026-04-21 10:59:14.581141	John Waiter	\N	2026-04-21 10:57:37.400267	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
35	ORD-1776762519124	0	Takeaway Customer		90.00	0.00	0.00	paid	takeaway	\N	2026-04-21 12:08:39.130606	2026-04-22 12:10:08.66942	Mary Waiter	\N	2026-04-22 12:10:08.66942	0.00	30.00	100.00	60.00	\N	\N	\N	\N	open	\N
38	ORD-1776762597316	8	Table Table 8		60.00	0.00	0.00	voided	dine_in	\N	2026-04-21 12:09:57.322738	2026-04-21 12:35:20.154736	Peter Waiter	\N	\N	0.00	0.00	0.00	60.00	\N	\N	\N	\N	open	\N
28	ORD-1776761553677	0	ugyy	0729686556	510.00	0.00	0.00	paid	delivery	\N	2026-04-21 11:52:33.689013	2026-04-22 12:34:02.354833	John Waiter	Mary Cashier	2026-04-22 12:34:02.354833	0.00	30.00	100.00	410.00	card	\N	\N	\N	open	\N
17	ORD-1776758787761	0	Takeaway Customer		1530.00	0.00	0.00	paid	takeaway	\N	2026-04-21 11:06:27.764173	2026-04-28 14:10:48.925027	Peter Waiter	Mary Cashier	2026-04-28 14:10:48.925027	0.00	0.00	0.00	1530.00	cash	\N	\N	\N	open	\N
26	ORD-1776760232667	0	Andrew Muchiri	0729686556	260.00	0.00	0.00	paid	delivery	\N	2026-04-21 11:30:32.681292	2026-05-05 10:20:43.956074	John Waiter	John Cashier	2026-05-05 10:20:43.956074	0.00	0.00	0.00	260.00	cash	\N	\N	\N	open	\N
3	ORD-1776684371044	10	Table 10		1500.00	0.00	0.00	paid	dine_in	\N	2026-04-20 14:26:11.045914	2026-04-21 08:26:47.453069	John Waiter	\N	2026-04-20 14:26:11.045914	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
1	ORD-1776683728190	1	Test Customer	\N	100.00	0.00	0.00	paid	dine_in	\N	2026-04-20 14:15:28.197803	2026-04-21 09:27:29.324347	John Waiter	\N	2026-04-20 14:15:28.197803	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
2	ORD-1776683992839	4	Table 4		410.00	0.00	0.00	paid	dine_in	\N	2026-04-20 14:19:52.840221	2026-04-21 09:37:25.712252	John Waiter	\N	2026-04-20 14:19:52.840221	0.00	0.00	0.00	0.00	\N	\N	\N	\N	open	\N
22	ORD-1776759606810	0	john	0729686556	220.00	0.00	0.00	paid	delivery	\N	2026-04-21 11:20:06.814433	2026-05-05 11:19:14.338908	John Waiter	Mary Cashier	2026-05-05 11:19:14.338908	0.00	0.00	0.00	220.00	cash	\N	\N	\N	open	\N
19	ORD-1776759318897	0	mark	0729686556	500.00	0.00	0.00	paid	delivery	\N	2026-04-21 11:15:18.904813	2026-05-05 11:19:38.045855	John Waiter	Mary Cashier	2026-05-05 11:19:38.045855	0.00	0.00	0.00	500.00	card	\N	\N	\N	open	\N
25	ORD-1776760122140	0	Andrew Muchiri	0729686556	210.00	0.00	0.00	paid	delivery	\N	2026-04-21 11:28:42.14446	2026-05-05 11:29:05.025092	John Waiter	Mary Cashier	2026-05-05 11:29:05.025092	0.00	0.00	0.00	210.00	cash	\N	\N	\N	open	\N
20	ORD-1776759365103	0	Ephraim Odhiambo		340.00	0.00	0.00	paid	delivery	\N	2026-04-21 11:16:05.116403	2026-05-05 14:56:50.724569	John Waiter	Mary Cashier	2026-05-05 14:56:50.724569	0.00	0.00	0.00	340.00	cash	\N	\N	\N	open	\N
24	ORD-1776759930563	0	mannop	0729686556	650.00	0.00	0.00	voided	delivery	\N	2026-04-21 11:25:30.569301	2026-05-05 14:59:43.179071	John Waiter	\N	\N	0.00	0.00	0.00	650.00	\N	Mary Cashier	Customer changed mind	2026-05-05 14:59:43.179071	open	\N
21	ORD-1776759475277	0	Test Delivery	0712345678	270.00	0.00	0.00	voided	delivery	\N	2026-04-21 11:17:55.285453	2026-05-05 15:05:50.294304	John Waiter	\N	\N	0.00	0.00	0.00	270.00	\N	Mary Cashier	Customer changed mind	2026-05-05 15:05:50.294304	open	\N
23	ORD-1776759790382	0	Sylvester Ouma		250.00	0.00	0.00	voided	delivery	\N	2026-04-21 11:23:10.390156	2026-05-05 15:46:05.436308	John Waiter	\N	\N	0.00	0.00	0.00	250.00	\N	Mary Cashier	Item out of stock	2026-05-05 15:46:05.436308	open	\N
18	ORD-1776758800505	0	Andrew Muchiri	0729686556	250.00	0.00	0.00	paid	delivery	\N	2026-04-21 11:06:40.51057	2026-04-21 11:07:32.739732	Peter Waiter	\N	2026-04-21 11:06:40.51057	0.00	0.00	0.00	250.00	\N	\N	\N	\N	open	\N
40	ORD-1776763600791	5	Table Table 5		1500.00	0.00	0.00	paid	dine_in	\N	2026-04-21 12:26:40.792427	2026-04-21 12:27:49.790635	Sarah Waiter	\N	2026-04-21 12:26:40.792427	0.00	0.00	0.00	1500.00	\N	\N	\N	\N	open	\N
36	ORD-1776762558921	0	Andrew Muchiri	0729686556	450.00	0.00	0.00	paid	delivery	\N	2026-04-21 12:09:18.92904	2026-04-22 08:28:23.236258	Peter Waiter	\N	2026-04-21 12:09:18.92904	0.00	0.00	100.00	350.00	\N	\N	\N	\N	open	\N
39	ORD-1776763036524	0	Takeaway Customer		380.00	0.00	0.00	paid	takeaway	\N	2026-04-21 12:17:16.524908	2026-04-21 12:30:01.451057	Sarah Waiter	\N	2026-04-21 12:17:16.524908	0.00	30.00	0.00	350.00	\N	\N	\N	\N	open	\N
37	ORD-1776762575148	0	Takeaway Customer		70.00	0.00	0.00	paid	takeaway	\N	2026-04-21 12:09:35.155575	2026-04-21 12:36:24.443655	Peter Waiter	\N	2026-04-21 12:09:35.155575	0.00	30.00	0.00	40.00	\N	\N	\N	\N	open	\N
30	ORD-1776761942888	0	Takeaway Customer		1530.00	0.00	0.00	paid	takeaway	\N	2026-04-21 11:59:02.889639	2026-04-22 09:20:48.63508	John Waiter	\N	2026-04-21 11:59:02.889639	0.00	30.00	100.00	1500.00	\N	\N	\N	\N	open	\N
41	ORD-1776838964312	5	Table Table 5		200.00	0.00	0.00	paid	dine_in	\N	2026-04-22 09:22:44.313486	2026-04-22 09:24:16.034369	Mary Waiter	\N	2026-04-22 09:22:44.313486	0.00	0.00	0.00	200.00	\N	\N	\N	\N	open	\N
42	ORD-1776846698406	7	Table Table 7		1500.00	0.00	0.00	paid	dine_in	\N	2026-04-22 11:31:38.407902	2026-04-22 11:33:45.959136	Peter Waiter	\N	2026-04-22 11:31:38.407902	0.00	0.00	0.00	1500.00	\N	\N	\N	\N	open	\N
43	ORD-1776848084463	0	Takeaway Customer		130.00	0.00	0.00	paid	takeaway	\N	2026-04-22 11:54:44.463594	2026-04-22 11:55:49.241068	Sarah Waiter	\N	2026-04-22 11:55:49.241068	0.00	30.00	0.00	100.00	\N	\N	\N	\N	open	\N
63	ORD-1778489484206	5	Table Table 5		50.00	0.00	0.00	paid	dine_in	\N	2026-05-11 11:51:24.225972	2026-05-11 11:59:47.896346	John Waiter	Mary Cashier	2026-05-11 11:59:47.896346	0.00	0.00	0.00	50.00	cash	\N	\N	\N	open	\N
45	ORD-1776850039280	8	Table Table 8		60.00	0.00	0.00	paid	dine_in	\N	2026-04-22 12:27:19.280851	2026-04-22 12:27:47.718429	Sarah Waiter	Mary Cashier	2026-04-22 12:27:47.718429	0.00	0.00	0.00	60.00	\N	\N	\N	\N	open	\N
62	ORD-1778489462585	5	Table Table 5		200.00	0.00	0.00	voided	dine_in	\N	2026-05-11 11:51:02.607532	2026-05-11 12:00:24.878891	John Waiter	\N	\N	0.00	0.00	0.00	200.00	\N	Mary Cashier	Item out of stock	2026-05-11 12:00:24.878891	open	\N
44	ORD-1776849542407	0	Ephraim Odhiambo		450.00	0.00	0.00	paid	delivery	\N	2026-04-22 12:19:02.408218	2026-04-22 12:33:09.641046	Mary Waiter	Test Cashier	2026-04-22 12:33:09.641046	0.00	0.00	100.00	350.00	mpesa	\N	\N	\N	open	\N
47	ORD-1776850510145	0	Sarah Omari		250.00	0.00	0.00	paid	delivery	\N	2026-04-22 12:35:10.147206	2026-04-22 12:35:31.574698	Peter Waiter	Mary Cashier	2026-04-22 12:35:31.574698	0.00	0.00	100.00	150.00	card	\N	\N	\N	open	\N
46	ORD-1776850502118	3	Table Table 3		170.00	0.00	0.00	paid	dine_in	\N	2026-04-22 12:35:02.119099	2026-04-24 11:40:10.681268	Peter Waiter	Mary Cashier	2026-04-24 11:40:10.681268	0.00	0.00	0.00	170.00	card	\N	\N	\N	open	\N
49	ORD-1777904286000	0	Takeaway Customer		280.00	0.00	0.00	paid	takeaway	\N	2026-05-04 17:18:06.004838	2026-05-04 17:18:40.496291	George Mark	John Cashier	2026-05-04 17:18:40.496291	0.00	30.00	0.00	250.00	cash	\N	\N	\N	open	\N
50	ORD-1777959346357	0	Andrew Muchiri	0729686556	350.00	0.00	0.00	paid	delivery	\N	2026-05-05 08:35:46.362126	2026-05-05 08:37:01.920625	John Waiter	John Cashier	2026-05-05 08:37:01.920625	0.00	0.00	100.00	250.00	cash	\N	\N	\N	open	\N
51	ORD-1777959376436	0	Takeaway Customer		170.00	0.00	0.00	voided	takeaway	\N	2026-05-05 08:36:16.443863	2026-05-05 08:43:32.149045	John Waiter	\N	\N	0.00	30.00	0.00	140.00	\N	\N	\N	\N	open	\N
48	ORD-1777371676486	0	Takeaway Customer		380.00	0.00	0.00	voided	takeaway	\N	2026-04-28 13:21:16.508834	2026-05-05 08:53:22.606675	John Waiter	\N	\N	0.00	30.00	0.00	350.00	\N	Mary Cashier	Item out of stock	2026-05-05 08:53:22.606675	open	\N
52	ORD-1777960447944	5	Table Table 5		300.00	0.00	0.00	voided	dine_in	\N	2026-05-05 08:54:07.952477	2026-05-05 08:54:34.17706	George Mark	\N	\N	0.00	0.00	0.00	300.00	\N	John Cashier	Wrong order placed	2026-05-05 08:54:34.17706	open	\N
53	ORD-1777965676568	0	Takeaway Customer		60.00	0.00	0.00	paid	takeaway	\N	2026-05-05 10:21:16.569852	2026-05-05 11:26:43.325402	George Mark	Mary Cashier	2026-05-05 11:26:43.325402	0.00	30.00	0.00	30.00	cash	\N	\N	\N	open	\N
56	ORD-1777979282973	4	Table Table 4		150.00	0.00	0.00	paid	dine_in	\N	2026-05-05 14:08:02.975938	2026-05-05 14:08:59.19223	George Mark	John Cashier	2026-05-05 14:08:59.19223	0.00	0.00	0.00	150.00	cash	\N	\N	\N	open	\N
61	ORD-1778489365638	5	Table Table 5		200.00	0.00	0.00	paid	dine_in	\N	2026-05-11 11:49:25.656926	2026-05-11 12:01:04.433319	John Waiter	\N	2026-05-11 12:01:04.433319	0.00	0.00	0.00	200.00	\N	\N	\N	\N	open	\N
59	ORD-1777986651580	3	Table Table 3		150.00	0.00	0.00	paid	dine_in	\N	2026-05-05 16:10:51.602444	2026-05-11 12:19:49.046081	John Waiter	Mary Cashier	2026-05-11 12:19:49.046081	0.00	0.00	0.00	150.00	cash	\N	\N	\N	open	\N
64	ORD-1778490872213	4	Table Table 4		60.00	0.00	0.00	paid	dine_in	\N	2026-05-11 12:14:32.232	2026-05-15 10:28:58.856513	John Waiter	TestCashier	2026-05-15 10:28:58.856513	0.00	0.00	0.00	60.00	cash	\N	\N	\N	open	\N
54	ORD-1777966040319	5	Table Table 5		380.00	0.00	0.00	paid	dine_in	\N	2026-05-05 10:27:20.320489	2026-05-15 10:42:39.206235	John Waiter	TestCashier	2026-05-15 10:42:39.206235	380.00	0.00	0.00	380.00	cash	\N	\N	\N	open	\N
55	ORD-1777969115281	5	Table Table 5		1500.00	0.00	0.00	paid	dine_in	\N	2026-05-05 11:18:35.282913	2026-05-15 10:43:17.194921	George Mark	TestCashier	2026-05-15 10:43:17.194921	1500.00	0.00	0.00	1500.00	cash	\N	\N	\N	open	\N
69	ORD-1778831377127	0	Takeaway Customer		160.00	0.00	0.00	paid	takeaway	\N	2026-05-15 10:49:37.127606	2026-05-15 10:50:17.486688	John Waiter	Mary Cashier	2026-05-15 10:50:17.486688	160.00	30.00	0.00	130.00	cash	\N	\N	\N	open	\N
68	ORD-1778831368333	0	Takeaway Customer		260.00	0.00	0.00	paid	takeaway	\N	2026-05-15 10:49:28.333646	2026-05-15 10:51:59.710104	John Waiter	Mary Cashier	2026-05-15 10:51:59.710104	260.00	30.00	0.00	230.00	cash	\N	\N	\N	open	\N
67	ORD-1778831362110	5	Table Table 5		100.00	0.00	0.00	paid	dine_in	\N	2026-05-15 10:49:22.111096	2026-05-15 10:51:59.733681	John Waiter	Mary Cashier	2026-05-15 10:51:59.733681	100.00	0.00	0.00	100.00	cash	\N	\N	\N	open	\N
65	ORD-1778831348877	5	Table Table 5		380.00	0.00	0.00	paid	dine_in	\N	2026-05-15 10:49:08.878283	2026-05-15 11:00:40.111729	John Waiter	Mary Cashier	2026-05-15 11:00:40.111729	380.00	0.00	0.00	380.00	cash	\N	\N	\N	open	\N
60	ORD-1778489277001	2	Table Table 2		500.00	0.00	0.00	paid	dine_in	\N	2026-05-11 11:47:57.020682	2026-05-15 11:05:36.636745	John Waiter	Mary Cashier	2026-05-15 11:05:36.636745	500.00	0.00	0.00	500.00	cash	\N	\N	\N	open	\N
57	ORD-1777986566039	0	Andrew Muchiri	0729686556	400.00	0.00	0.00	paid	delivery	\N	2026-05-05 16:09:26.059415	2026-05-15 11:06:16.406917	John Waiter	Mary Cashier	2026-05-15 11:06:16.406917	400.00	0.00	100.00	300.00	cash	\N	\N	\N	open	\N
76	ORD-1778833249135	0	Takeaway Customer		380.00	0.00	0.00	paid	takeaway	\N	2026-05-15 11:20:49.136304	2026-05-15 11:21:53.569905	John Waiter	Mary Cashier	2026-05-15 11:21:53.569905	380.00	30.00	0.00	350.00	cash	\N	\N	\N	open	\N
74	ORD-1778833232454	0	Takeaway Customer		380.00	0.00	0.00	paid	takeaway	\N	2026-05-15 11:20:32.455124	2026-05-15 11:22:24.147957	John Waiter	Mary Cashier	2026-05-15 11:22:24.147957	380.00	30.00	0.00	350.00	cash	\N	\N	\N	open	\N
58	ORD-1777986601923	0	Takeaway Customer		90.00	0.00	0.00	paid	takeaway	\N	2026-05-05 16:10:01.929806	2026-05-15 11:28:57.273138	John Waiter	Mary Cashier	2026-05-15 11:28:57.273138	90.00	30.00	0.00	60.00	cash	\N	\N	\N	open	\N
72	ORD-1778833215324	10	Table Table 10		350.00	0.00	0.00	paid	dine_in	\N	2026-05-15 11:20:15.32556	2026-05-15 11:31:24.814488	John Waiter	Mary Cashier	2026-05-15 11:31:24.814488	350.00	0.00	0.00	350.00	cash	\N	\N	\N	open	\N
70	ORD-1778833198375	2	Table Table 2		370.00	0.00	0.00	paid	dine_in	\N	2026-05-15 11:19:58.380387	2026-05-15 11:40:34.894407	John Waiter	Mary Cashier	2026-05-15 11:40:34.894407	370.00	0.00	0.00	370.00	cash	\N	\N	\N	open	\N
73	ORD-1778833225412	0	Takeaway Customer		380.00	0.00	0.00	paid	takeaway	\N	2026-05-15 11:20:25.417724	2026-05-15 11:46:11.137599	John Waiter	Mary Cashier	2026-05-15 11:46:11.137599	380.00	30.00	0.00	350.00	cash	\N	\N	\N	open	\N
71	ORD-1778833206624	0	Takeaway Customer		110.00	0.00	0.00	paid	takeaway	\N	2026-05-15 11:20:06.624883	2026-05-15 11:47:24.226112	John Waiter	Mary Cashier	2026-05-15 11:47:24.226112	110.00	30.00	0.00	80.00	cash	\N	\N	\N	open	\N
75	ORD-1778833243292	0	Takeaway Customer		230.00	0.00	0.00	paid	takeaway	\N	2026-05-15 11:20:43.299663	2026-05-15 11:49:24.816291	John Waiter	Mary Cashier	2026-05-15 11:49:24.816291	230.00	30.00	0.00	200.00	card	\N	\N	\N	open	\N
78	ORD-1778835417310	0	Takeaway Customer		230.00	0.00	0.00	paid	takeaway	\N	2026-05-15 11:56:57.311164	2026-05-15 15:02:05.204627	John Waiter	Mary Cashier	2026-05-15 15:02:05.204627	230.00	30.00	0.00	200.00	cash	\N	\N	\N	open	\N
66	ORD-1778831354400	6	Table Table 6		350.00	0.00	0.00	paid	dine_in	\N	2026-05-15 10:49:14.401346	2026-05-15 17:09:40.844552	John Waiter	Mary Cashier	2026-05-15 17:09:40.844552	350.00	0.00	0.00	350.00	cash	\N	\N	\N	open	\N
83	ORD-1778835455960	0	Takeaway Customer		1530.00	0.00	0.00	paid	takeaway	\N	2026-05-15 11:57:35.961136	2026-05-15 12:12:18.963816	John Waiter	Mary Cashier	2026-05-15 12:12:18.963816	1530.00	30.00	0.00	1500.00	cash	\N	\N	\N	open	\N
80	ORD-1778835437987	2	Table Table 2		1500.00	0.00	0.00	paid	dine_in	\N	2026-05-15 11:57:17.993991	2026-05-15 12:36:50.526129	John Waiter	Mary Cashier	2026-05-15 12:36:50.526129	1500.00	0.00	0.00	1500.00	cash	\N	\N	\N	open	\N
82	ORD-1778835449596	0	Takeaway Customer		380.00	0.00	0.00	paid	takeaway	\N	2026-05-15 11:57:29.596902	2026-05-15 12:49:04.347933	John Waiter	Mary Cashier	2026-05-15 12:49:04.347933	380.00	30.00	0.00	350.00	cash	\N	\N	\N	open	\N
79	ORD-1778835423868	0	Takeaway Customer		180.00	0.00	0.00	paid	takeaway	\N	2026-05-15 11:57:03.868988	2026-05-15 13:01:38.074188	John Waiter	Mary Cashier	2026-05-15 13:01:38.074188	180.00	30.00	0.00	150.00	cash	\N	\N	\N	open	\N
77	ORD-1778835410755	0	Takeaway Customer		60.00	0.00	0.00	paid	takeaway	\N	2026-05-15 11:56:50.755485	2026-05-15 13:06:27.422855	John Waiter	Mary Cashier	2026-05-15 13:06:27.422855	60.00	30.00	0.00	30.00	cash	\N	\N	\N	open	\N
81	ORD-1778835442370	0	Takeaway Customer		230.00	0.00	0.00	paid	takeaway	\N	2026-05-15 11:57:22.371098	2026-05-15 14:47:17.142019	John Waiter	Mary Cashier	2026-05-15 14:47:17.142019	230.00	30.00	0.00	200.00	cash	\N	\N	\N	open	\N
84	ORD-1778915134455	0	Takeaway Customer		480.00	0.00	0.00	pending_payment	takeaway	\N	2026-05-16 10:05:34.456429	2026-05-16 10:06:33.995501	John Waiter	\N	\N	0.00	30.00	100.00	450.00	\N	\N	\N	\N	open	\N
85	ORD-1778915540900	3	Table Table 3		200.00	0.00	0.00	paid	dine_in	\N	2026-05-16 10:12:20.915315	2026-05-16 10:13:54.777263	John Waiter	Mary Cashier	2026-05-16 10:13:54.777263	200.00	0.00	0.00	200.00	cash	\N	\N	\N	open	\N
87	ORD-1778915572238	10	Table Table 10		350.00	0.00	0.00	paid	dine_in	\N	2026-05-16 10:12:52.239553	2026-05-16 10:15:29.330622	John Waiter	Mary Cashier	2026-05-16 10:15:29.330622	350.00	0.00	0.00	350.00	cash	\N	\N	\N	open	\N
89	ORD-1778916690970	0	Andrew Muchiri	0729686556	240.00	0.00	0.00	paid	delivery	\N	2026-05-16 10:31:30.991121	2026-05-16 10:35:33.082898	John Waiter	Mary Cashier	2026-05-16 10:35:33.082898	240.00	0.00	100.00	140.00	cash	\N	\N	\N	open	\N
88	ORD-1778916616751	0	Takeaway Customer		180.00	0.00	0.00	paid	takeaway	\N	2026-05-16 10:30:16.770516	2026-05-16 10:38:38.835945	John Waiter	Mary Cashier	2026-05-16 10:38:38.835945	180.00	30.00	0.00	150.00	cash	\N	\N	\N	open	\N
86	ORD-1778915560708	0	Andrew Muchiri	0729686556	200.00	0.00	0.00	paid	delivery	\N	2026-05-16 10:12:40.711099	2026-05-16 10:38:38.87622	John Waiter	Mary Cashier	2026-05-16 10:38:38.87622	200.00	0.00	100.00	100.00	cash	\N	\N	\N	open	\N
\.


--
-- Data for Name: shifts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shifts (id, user_id, clock_in, clock_out, total_hours, status) FROM stdin;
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
-- Data for Name: void_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.void_logs (id, order_id, voided_by, void_type, reason, amount, approved_by, created_at) FROM stdin;
\.


--
-- Name: audit_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.audit_logs_id_seq', 153, true);


--
-- Name: discounts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.discounts_id_seq', 1, true);


--
-- Name: menu_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.menu_items_id_seq', 85, true);


--
-- Name: order_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_items_id_seq', 138, true);


--
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_id_seq', 89, true);


--
-- Name: shifts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.shifts_id_seq', 1, false);


--
-- Name: system_settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.system_settings_id_seq', 1, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 7, true);


--
-- Name: void_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.void_logs_id_seq', 1, false);


--
-- Name: audit_logs audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_pkey PRIMARY KEY (id);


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
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id);


--
-- Name: orders orders_order_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_order_number_key UNIQUE (order_number);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: shifts shifts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shifts
    ADD CONSTRAINT shifts_pkey PRIMARY KEY (id);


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
-- Name: void_logs void_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.void_logs
    ADD CONSTRAINT void_logs_pkey PRIMARY KEY (id);


--
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- Name: orders orders_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id);


--
-- Name: shifts shifts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shifts
    ADD CONSTRAINT shifts_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: void_logs void_logs_approved_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.void_logs
    ADD CONSTRAINT void_logs_approved_by_fkey FOREIGN KEY (approved_by) REFERENCES public.users(id);


--
-- Name: void_logs void_logs_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.void_logs
    ADD CONSTRAINT void_logs_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- Name: void_logs void_logs_voided_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.void_logs
    ADD CONSTRAINT void_logs_voided_by_fkey FOREIGN KEY (voided_by) REFERENCES public.users(id);


--
-- PostgreSQL database dump complete
--

\unrestrict Ims7Kq1nVIQwDs9fq9Kguh7ZHxK6flcQXZurSQuxfwoLZ47J518fOq29d3nFznE


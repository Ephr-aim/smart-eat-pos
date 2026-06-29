--
-- PostgreSQL database dump
--

\restrict eR8xL26LartL2vBdjEk1bnD9sI3mtvDsFNIQHapjSSZxmI5UgohtMH9o3mnCUPI

-- Dumped from database version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)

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
    action text,
    details text,
    ip_address character varying(45),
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
    code character varying(50) NOT NULL,
    description text,
    type character varying(20),
    value numeric(10,2) NOT NULL,
    valid_until date,
    max_uses integer,
    active boolean DEFAULT true,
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
    item_name character varying(200) NOT NULL,
    item_price numeric(10,2) NOT NULL,
    quantity integer NOT NULL,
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
    delivery_address text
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
-- Name: schema_version; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.schema_version (
    version integer NOT NULL,
    applied_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    description text
);


ALTER TABLE public.schema_version OWNER TO postgres;

--
-- Name: shift_transactions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shift_transactions (
    id integer NOT NULL,
    shift_id integer,
    order_id integer,
    amount numeric(10,2),
    type character varying(20),
    method character varying(20),
    "timestamp" timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.shift_transactions OWNER TO postgres;

--
-- Name: shift_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.shift_transactions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.shift_transactions_id_seq OWNER TO postgres;

--
-- Name: shift_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.shift_transactions_id_seq OWNED BY public.shift_transactions.id;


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
    restaurant_phone character varying(50),
    restaurant_email character varying(100),
    restaurant_address text,
    receipt_header text,
    receipt_footer text,
    vat_rate numeric(5,2) DEFAULT 0,
    service_charge numeric(5,2) DEFAULT 0,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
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
    void_type character varying(20),
    reason text,
    amount numeric(10,2),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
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
-- Name: shift_transactions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shift_transactions ALTER COLUMN id SET DEFAULT nextval('public.shift_transactions_id_seq'::regclass);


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
-- Name: schema_version schema_version_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.schema_version
    ADD CONSTRAINT schema_version_pkey PRIMARY KEY (version);


--
-- Name: shift_transactions shift_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shift_transactions
    ADD CONSTRAINT shift_transactions_pkey PRIMARY KEY (id);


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
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: orders orders_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id);


--
-- Name: shift_transactions shift_transactions_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shift_transactions
    ADD CONSTRAINT shift_transactions_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- Name: shift_transactions shift_transactions_shift_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shift_transactions
    ADD CONSTRAINT shift_transactions_shift_id_fkey FOREIGN KEY (shift_id) REFERENCES public.shifts(id);


--
-- Name: shifts shifts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shifts
    ADD CONSTRAINT shifts_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: void_logs void_logs_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.void_logs
    ADD CONSTRAINT void_logs_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- PostgreSQL database dump complete
--

\unrestrict eR8xL26LartL2vBdjEk1bnD9sI3mtvDsFNIQHapjSSZxmI5UgohtMH9o3mnCUPI

--
-- PostgreSQL database dump
--

\restrict ePualJ2ficDu2jj7Sh8XaVudQpXPOeHKk4z4bR3sZAMOCtCR4WDL6MDjGJAnDyu

-- Dumped from database version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)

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

--
-- Data for Name: discounts; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: menu_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.menu_items VALUES (1, 'Andazi', 'Sweet fried dough', 20.00, 'Snacks', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (2, 'Beans Half', 'Half portion of beans', 20.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (3, 'Beans Plain', 'Full portion of beans', 40.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (4, 'Beef Pilau', 'Spiced rice with beef', 150.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (5, 'Boiled Eggs', 'Fresh boiled eggs', 60.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (6, 'Cabbage', 'Steamed cabbage', 30.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (7, 'Chapati', 'Soft layered flatbread', 30.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (8, 'Chicken 1/4', 'Quarter chicken', 350.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (9, 'Chicken Full', 'Full chicken', 1500.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (10, 'Chicken Piece', 'Single chicken piece', 200.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (11, 'Chips Masala', 'Spiced fries', 150.00, 'Snacks', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (12, 'Chips Plain', 'Regular french fries', 100.00, 'Snacks', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (13, 'Fruit Salad', 'Mixed fresh fruits', 70.00, 'Snacks', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (14, 'Githeri Plain', 'Traditional beans and maize', 100.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (15, 'Irish Potatoes', 'Boiled potatoes', 80.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (16, 'Kachumbari', 'Fresh tomato and onion salad', 50.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (17, 'Kales', 'Sautéed sukuma wiki', 30.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (18, 'Kebab', 'Grilled meat skewer', 70.00, 'Snacks', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (19, 'Liver Plain', 'Stewed liver', 200.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (20, 'Matoke', 'Green bananas stew', 100.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (21, 'Matumbo', 'Tripe stew', 150.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (22, 'Mboga Kienyeji', 'Traditional vegetables', 50.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (23, 'Nduma', 'Arrow roots', 50.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (24, 'Plain Omelette', 'Simple egg omelette', 60.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (25, 'Rice Plain', 'Steamed white rice', 100.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (26, 'Rolex', 'Egg and chapati roll', 90.00, 'Snacks', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (27, 'Samosa', 'Fried pastry with filling', 50.00, 'Snacks', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (28, 'Sausage', 'Grilled sausage', 50.00, 'Snacks', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (29, 'Smokies', 'Sausage links', 40.00, 'Snacks', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (30, 'Spanish Omelette', 'Omelette with vegetables', 150.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (31, 'Tilapia Fish Full', 'Whole tilapia', 400.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (32, 'Tilapia Fish Half', 'Half tilapia', 200.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (33, 'Toast Bread', 'Buttered toast', 100.00, 'Snacks', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (34, 'Turkey', 'Roasted turkey portion', 250.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (35, 'Ugali Brown', 'Brown maize meal', 100.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (36, 'Ugali White', 'White maize meal', 50.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (37, 'Black Coffee', 'Plain black coffee', 50.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (38, 'Black Tea', 'Plain black tea', 30.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (39, 'Chai Dawa', 'Spiced tea', 80.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (40, 'Glass of Milk', 'Fresh milk', 120.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (41, 'Hot Water', 'Hot water', 20.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (42, 'Lemon Tea', 'Tea with lemon', 50.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (43, 'Milk Tea', 'Tea with milk', 50.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (44, 'Porridge', 'Warm porridge', 50.00, 'Dishes', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (45, 'Special Tea', 'Masala tea', 100.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (46, 'White Coffee', 'Coffee with milk', 70.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (47, 'Container', 'Takeaway container', 30.00, 'Charges', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (48, 'Food Service Charge', 'Service fee for dine in', 100.00, 'Charges', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (49, 'Fruit Service Charge', 'Fruit service fee', 50.00, 'Charges', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (50, 'Hot Dog', 'Hot dog sandwich', 100.00, 'Snacks', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (51, 'Avocado Juice', 'Fresh avocado juice', 100.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (52, 'Beetroot Juice', 'Fresh beetroot juice', 150.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (53, 'Chocolate Milkshake', 'Rich chocolate milkshake', 350.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (54, 'Cocktail Juice', 'Fruit cocktail', 100.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (55, 'Mango Juice B', 'Big mango juice', 100.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (56, 'Mango Juice S', 'Small mango juice', 70.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (57, 'Mineral Water 1Ltr', '1 liter water', 70.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (58, 'Mineral Water 500ml', '500ml water', 40.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (59, 'Minute Maid 1Ltr', '1 liter Minute Maid', 150.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (60, 'Minute Maid 400ml', '400ml Minute Maid', 80.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (61, 'Orange Juice B', 'Big orange juice', 100.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (62, 'Orange Juice S', 'Small orange juice', 70.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (63, 'Passion Juice B', 'Big passion juice', 100.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (64, 'Passion Juice S', 'Small passion juice', 70.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (65, 'Pineapple Juice B', 'Big pineapple juice', 100.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (66, 'Pineapple Juice S', 'Small pineapple juice', 70.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (67, 'Predator', 'Energy drink', 70.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (68, 'Smoothie', 'Fruit smoothie', 300.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (69, 'Soda 300ml', '300ml soda', 50.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (70, 'Soda 500ml', '500ml soda', 60.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (71, 'Strawberry Milkshake', 'Strawberry milkshake', 350.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (72, 'Vanilla Milkshake', 'Vanilla milkshake', 350.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (73, 'Watermelon Juice B', 'Big watermelon juice', 100.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');
INSERT INTO public.menu_items VALUES (74, 'Watermelon Juice S', 'Small watermelon juice', 70.00, 'Beverage', true, NULL, '2026-06-09 14:46:56.103119');


--
-- Data for Name: system_settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.system_settings VALUES (1, 'Smart Eat POS', NULL, NULL, NULL, NULL, NULL, 0.00, 0.00, '2026-06-09 15:28:47.0125');


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.users VALUES (1, 'admin', 'admin123', 'System Administrator', 'admin', '1234', true, '2026-06-09 14:46:56.088678');
INSERT INTO public.users VALUES (2, 'Stacy', '3333hash', 'Stacy', 'cashier', '3333', true, '2026-06-09 15:29:26.22936');
INSERT INTO public.users VALUES (3, 'George', '1111hash', 'George Mark', 'waiter', '1111', true, '2026-06-09 15:30:20.968032');


--
-- Name: discounts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.discounts_id_seq', 1, false);


--
-- Name: menu_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.menu_items_id_seq', 74, true);


--
-- Name: system_settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.system_settings_id_seq', 1, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 3, true);


--
-- PostgreSQL database dump complete
--

\unrestrict ePualJ2ficDu2jj7Sh8XaVudQpXPOeHKk4z4bR3sZAMOCtCR4WDL6MDjGJAnDyu


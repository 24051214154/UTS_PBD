--
-- PostgreSQL database dump
--

\restrict 2KwXFkPsv9Q1W5FgUzMGbiUMKeq8pzDYrEZbG9Sw0sQfOgVbIctaea8XCq0BVCP

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-10-22 19:19:49

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- TOC entry 220 (class 1259 OID 16946)
-- Name: kamar; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.kamar (
    id_kamar integer NOT NULL,
    no_kamar character varying(10) NOT NULL,
    jenis_kamar character varying(50),
    harga numeric(10,2),
    status character varying(20) DEFAULT 'Tersedia'::character varying,
    CONSTRAINT kamar_status_check CHECK (((status)::text = ANY ((ARRAY['Tersedia'::character varying, 'Disewa'::character varying])::text[])))
);


ALTER TABLE public.kamar OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16945)
-- Name: kamar_id_kamar_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.kamar_id_kamar_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.kamar_id_kamar_seq OWNER TO postgres;

--
-- TOC entry 4931 (class 0 OID 0)
-- Dependencies: 219
-- Name: kamar_id_kamar_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.kamar_id_kamar_seq OWNED BY public.kamar.id_kamar;


--
-- TOC entry 224 (class 1259 OID 16972)
-- Name: metode_pembayaran; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.metode_pembayaran (
    id_metode integer NOT NULL,
    nama_metode character varying(50) NOT NULL,
    platform character varying(50),
    keterangan text
);


ALTER TABLE public.metode_pembayaran OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16971)
-- Name: metode_pembayaran_id_metode_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.metode_pembayaran_id_metode_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.metode_pembayaran_id_metode_seq OWNER TO postgres;

--
-- TOC entry 4932 (class 0 OID 0)
-- Dependencies: 223
-- Name: metode_pembayaran_id_metode_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.metode_pembayaran_id_metode_seq OWNED BY public.metode_pembayaran.id_metode;


--
-- TOC entry 218 (class 1259 OID 16937)
-- Name: penyewa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.penyewa (
    id_penyewa integer NOT NULL,
    nama_penyewa character varying(100) NOT NULL,
    no_hp character varying(15),
    alamat text
);


ALTER TABLE public.penyewa OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16936)
-- Name: penyewa_id_penyewa_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.penyewa_id_penyewa_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.penyewa_id_penyewa_seq OWNER TO postgres;

--
-- TOC entry 4933 (class 0 OID 0)
-- Dependencies: 217
-- Name: penyewa_id_penyewa_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.penyewa_id_penyewa_seq OWNED BY public.penyewa.id_penyewa;


--
-- TOC entry 222 (class 1259 OID 16955)
-- Name: sewa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sewa (
    id_sewa integer NOT NULL,
    id_penyewa integer NOT NULL,
    id_kamar integer NOT NULL,
    tanggal_mulai date,
    tanggal_selesai date
);


ALTER TABLE public.sewa OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16954)
-- Name: sewa_id_sewa_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sewa_id_sewa_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sewa_id_sewa_seq OWNER TO postgres;

--
-- TOC entry 4934 (class 0 OID 0)
-- Dependencies: 221
-- Name: sewa_id_sewa_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sewa_id_sewa_seq OWNED BY public.sewa.id_sewa;


--
-- TOC entry 4758 (class 2604 OID 16949)
-- Name: kamar id_kamar; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kamar ALTER COLUMN id_kamar SET DEFAULT nextval('public.kamar_id_kamar_seq'::regclass);


--
-- TOC entry 4761 (class 2604 OID 16975)
-- Name: metode_pembayaran id_metode; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.metode_pembayaran ALTER COLUMN id_metode SET DEFAULT nextval('public.metode_pembayaran_id_metode_seq'::regclass);


--
-- TOC entry 4757 (class 2604 OID 16940)
-- Name: penyewa id_penyewa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.penyewa ALTER COLUMN id_penyewa SET DEFAULT nextval('public.penyewa_id_penyewa_seq'::regclass);


--
-- TOC entry 4760 (class 2604 OID 16958)
-- Name: sewa id_sewa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sewa ALTER COLUMN id_sewa SET DEFAULT nextval('public.sewa_id_sewa_seq'::regclass);


--
-- TOC entry 4921 (class 0 OID 16946)
-- Dependencies: 220
-- Data for Name: kamar; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.kamar (id_kamar, no_kamar, jenis_kamar, harga, status) FROM stdin;
1	K001	Reguler	750000.00	Disewa
2	K002	VIP	1000000.00	Tersedia
3	K003	Exclusive	1500000.00	Disewa
4	K004	Reguler	750000.00	Tersedia
5	K005	VIP	1000000.00	Disewa
6	K006	Exclusive	1500000.00	Tersedia
7	K007	Reguler	750000.00	Disewa
8	K008	VIP	1000000.00	Tersedia
9	K009	Exclusive	1500000.00	Disewa
10	K010	Reguler	750000.00	Tersedia
11	K011	VIP	1000000.00	Disewa
12	K012	Exclusive	1500000.00	Tersedia
13	K013	Reguler	750000.00	Disewa
14	K014	VIP	1000000.00	Tersedia
15	K015	Exclusive	1500000.00	Disewa
16	K016	Reguler	750000.00	Tersedia
17	K017	VIP	1000000.00	Disewa
18	K018	Exclusive	1500000.00	Tersedia
19	K019	Reguler	750000.00	Disewa
20	K020	VIP	1000000.00	Tersedia
21	K021	Exclusive	1500000.00	Disewa
22	K022	Reguler	750000.00	Tersedia
23	K023	VIP	1000000.00	Disewa
24	K024	Exclusive	1500000.00	Tersedia
25	K025	Reguler	750000.00	Disewa
26	K026	VIP	1000000.00	Tersedia
27	K027	Exclusive	1500000.00	Disewa
28	K028	Reguler	750000.00	Tersedia
29	K029	VIP	1000000.00	Disewa
30	K030	Exclusive	1500000.00	Tersedia
31	K031	Reguler	750000.00	Disewa
32	K032	VIP	1000000.00	Tersedia
33	K033	Exclusive	1500000.00	Disewa
34	K034	Reguler	750000.00	Tersedia
35	K035	VIP	1000000.00	Disewa
36	K036	Exclusive	1500000.00	Tersedia
37	K037	Reguler	750000.00	Disewa
38	K038	VIP	1000000.00	Tersedia
39	K039	Exclusive	1500000.00	Disewa
40	K040	Reguler	750000.00	Tersedia
41	K041	VIP	1000000.00	Disewa
42	K042	Exclusive	1500000.00	Tersedia
43	K043	Reguler	750000.00	Disewa
44	K044	VIP	1000000.00	Tersedia
45	K045	Exclusive	1500000.00	Disewa
46	K046	Reguler	750000.00	Tersedia
47	K047	VIP	1000000.00	Disewa
48	K048	Exclusive	1500000.00	Tersedia
49	K049	Reguler	750000.00	Disewa
50	K050	VIP	1000000.00	Tersedia
51	K051	Exclusive	1500000.00	Disewa
52	K052	Reguler	750000.00	Tersedia
53	K053	VIP	1000000.00	Disewa
54	K054	Exclusive	1500000.00	Tersedia
55	K055	Reguler	750000.00	Disewa
56	K056	VIP	1000000.00	Tersedia
57	K057	Exclusive	1500000.00	Disewa
58	K058	Reguler	750000.00	Tersedia
59	K059	VIP	1000000.00	Disewa
60	K060	Exclusive	1500000.00	Tersedia
61	K061	Reguler	750000.00	Disewa
62	K062	VIP	1000000.00	Tersedia
63	K063	Exclusive	1500000.00	Disewa
64	K064	Reguler	750000.00	Tersedia
65	K065	VIP	1000000.00	Disewa
66	K066	Exclusive	1500000.00	Tersedia
67	K067	Reguler	750000.00	Disewa
68	K068	VIP	1000000.00	Tersedia
69	K069	Exclusive	1500000.00	Disewa
70	K070	Reguler	750000.00	Tersedia
71	K071	VIP	1000000.00	Disewa
72	K072	Exclusive	1500000.00	Tersedia
73	K073	Reguler	750000.00	Disewa
74	K074	VIP	1000000.00	Tersedia
75	K075	Exclusive	1500000.00	Disewa
76	K076	Reguler	750000.00	Tersedia
77	K077	VIP	1000000.00	Disewa
78	K078	Exclusive	1500000.00	Tersedia
79	K079	Reguler	750000.00	Disewa
80	K080	VIP	1000000.00	Tersedia
81	K081	Exclusive	1500000.00	Disewa
82	K082	Reguler	750000.00	Tersedia
83	K083	VIP	1000000.00	Disewa
84	K084	Exclusive	1500000.00	Tersedia
85	K085	Reguler	750000.00	Disewa
86	K086	VIP	1000000.00	Tersedia
87	K087	Exclusive	1500000.00	Disewa
88	K088	Reguler	750000.00	Tersedia
89	K089	VIP	1000000.00	Disewa
90	K090	Exclusive	1500000.00	Tersedia
91	K091	Reguler	750000.00	Disewa
92	K092	VIP	1000000.00	Tersedia
93	K093	Exclusive	1500000.00	Disewa
94	K094	Reguler	750000.00	Tersedia
95	K095	VIP	1000000.00	Disewa
96	K096	Exclusive	1500000.00	Tersedia
97	K097	Reguler	750000.00	Disewa
98	K098	VIP	1000000.00	Tersedia
99	K099	Exclusive	1500000.00	Disewa
100	K100	Reguler	750000.00	Tersedia
\.


--
-- TOC entry 4925 (class 0 OID 16972)
-- Dependencies: 224
-- Data for Name: metode_pembayaran; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.metode_pembayaran (id_metode, nama_metode, platform, keterangan) FROM stdin;
1	Cash	-	Pembayaran langsung di tempat
2	Transfer	BCA	Rekening 123456789 a.n Bu Endang
3	Transfer	Mandiri	Rekening 876543210 a.n Bu Endang
4	E-Wallet	Dana	Pembayaran via e-wallet Dana
5	E-Wallet	OVO	Pembayaran via OVO
6	E-Wallet	ShopeePay	Pembayaran via ShopeePay
7	QRIS	-	Pembayaran QRIS
8	Debit Card	BCA	Pembayaran menggunakan kartu debit BCA
9	Transfer	BRI	Rekening 555666777 a.n Bu Endang
10	Cash	-	Pembayaran dilakukan langsung oleh penyewa
\.


--
-- TOC entry 4919 (class 0 OID 16937)
-- Dependencies: 218
-- Data for Name: penyewa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.penyewa (id_penyewa, nama_penyewa, no_hp, alamat) FROM stdin;
1	Penyewa 1	0812000001	Jl. Kost No.1
2	Penyewa 2	0812000002	Jl. Kost No.2
3	Penyewa 3	0812000003	Jl. Kost No.3
4	Penyewa 4	0812000004	Jl. Kost No.4
5	Penyewa 5	0812000005	Jl. Kost No.5
6	Penyewa 6	0812000006	Jl. Kost No.6
7	Penyewa 7	0812000007	Jl. Kost No.7
8	Penyewa 8	0812000008	Jl. Kost No.8
9	Penyewa 9	0812000009	Jl. Kost No.9
10	Penyewa 10	0812000010	Jl. Kost No.10
11	Penyewa 11	0812000011	Jl. Kost No.11
12	Penyewa 12	0812000012	Jl. Kost No.12
13	Penyewa 13	0812000013	Jl. Kost No.13
14	Penyewa 14	0812000014	Jl. Kost No.14
15	Penyewa 15	0812000015	Jl. Kost No.15
16	Penyewa 16	0812000016	Jl. Kost No.16
17	Penyewa 17	0812000017	Jl. Kost No.17
18	Penyewa 18	0812000018	Jl. Kost No.18
19	Penyewa 19	0812000019	Jl. Kost No.19
20	Penyewa 20	0812000020	Jl. Kost No.20
21	Penyewa 21	0812000021	Jl. Kost No.21
22	Penyewa 22	0812000022	Jl. Kost No.22
23	Penyewa 23	0812000023	Jl. Kost No.23
24	Penyewa 24	0812000024	Jl. Kost No.24
25	Penyewa 25	0812000025	Jl. Kost No.25
26	Penyewa 26	0812000026	Jl. Kost No.26
27	Penyewa 27	0812000027	Jl. Kost No.27
28	Penyewa 28	0812000028	Jl. Kost No.28
29	Penyewa 29	0812000029	Jl. Kost No.29
30	Penyewa 30	0812000030	Jl. Kost No.30
31	Penyewa 31	0812000031	Jl. Kost No.31
32	Penyewa 32	0812000032	Jl. Kost No.32
33	Penyewa 33	0812000033	Jl. Kost No.33
34	Penyewa 34	0812000034	Jl. Kost No.34
35	Penyewa 35	0812000035	Jl. Kost No.35
36	Penyewa 36	0812000036	Jl. Kost No.36
37	Penyewa 37	0812000037	Jl. Kost No.37
38	Penyewa 38	0812000038	Jl. Kost No.38
39	Penyewa 39	0812000039	Jl. Kost No.39
40	Penyewa 40	0812000040	Jl. Kost No.40
41	Penyewa 41	0812000041	Jl. Kost No.41
42	Penyewa 42	0812000042	Jl. Kost No.42
43	Penyewa 43	0812000043	Jl. Kost No.43
44	Penyewa 44	0812000044	Jl. Kost No.44
45	Penyewa 45	0812000045	Jl. Kost No.45
46	Penyewa 46	0812000046	Jl. Kost No.46
47	Penyewa 47	0812000047	Jl. Kost No.47
48	Penyewa 48	0812000048	Jl. Kost No.48
49	Penyewa 49	0812000049	Jl. Kost No.49
50	Penyewa 50	0812000050	Jl. Kost No.50
51	Penyewa 51	0812000051	Jl. Kost No.51
52	Penyewa 52	0812000052	Jl. Kost No.52
53	Penyewa 53	0812000053	Jl. Kost No.53
54	Penyewa 54	0812000054	Jl. Kost No.54
55	Penyewa 55	0812000055	Jl. Kost No.55
56	Penyewa 56	0812000056	Jl. Kost No.56
57	Penyewa 57	0812000057	Jl. Kost No.57
58	Penyewa 58	0812000058	Jl. Kost No.58
59	Penyewa 59	0812000059	Jl. Kost No.59
60	Penyewa 60	0812000060	Jl. Kost No.60
61	Penyewa 61	0812000061	Jl. Kost No.61
62	Penyewa 62	0812000062	Jl. Kost No.62
63	Penyewa 63	0812000063	Jl. Kost No.63
64	Penyewa 64	0812000064	Jl. Kost No.64
65	Penyewa 65	0812000065	Jl. Kost No.65
66	Penyewa 66	0812000066	Jl. Kost No.66
67	Penyewa 67	0812000067	Jl. Kost No.67
68	Penyewa 68	0812000068	Jl. Kost No.68
69	Penyewa 69	0812000069	Jl. Kost No.69
70	Penyewa 70	0812000070	Jl. Kost No.70
71	Penyewa 71	0812000071	Jl. Kost No.71
72	Penyewa 72	0812000072	Jl. Kost No.72
73	Penyewa 73	0812000073	Jl. Kost No.73
74	Penyewa 74	0812000074	Jl. Kost No.74
75	Penyewa 75	0812000075	Jl. Kost No.75
76	Penyewa 76	0812000076	Jl. Kost No.76
77	Penyewa 77	0812000077	Jl. Kost No.77
78	Penyewa 78	0812000078	Jl. Kost No.78
79	Penyewa 79	0812000079	Jl. Kost No.79
80	Penyewa 80	0812000080	Jl. Kost No.80
81	Penyewa 81	0812000081	Jl. Kost No.81
82	Penyewa 82	0812000082	Jl. Kost No.82
83	Penyewa 83	0812000083	Jl. Kost No.83
84	Penyewa 84	0812000084	Jl. Kost No.84
85	Penyewa 85	0812000085	Jl. Kost No.85
86	Penyewa 86	0812000086	Jl. Kost No.86
87	Penyewa 87	0812000087	Jl. Kost No.87
88	Penyewa 88	0812000088	Jl. Kost No.88
89	Penyewa 89	0812000089	Jl. Kost No.89
90	Penyewa 90	0812000090	Jl. Kost No.90
91	Penyewa 91	0812000091	Jl. Kost No.91
92	Penyewa 92	0812000092	Jl. Kost No.92
93	Penyewa 93	0812000093	Jl. Kost No.93
94	Penyewa 94	0812000094	Jl. Kost No.94
95	Penyewa 95	0812000095	Jl. Kost No.95
96	Penyewa 96	0812000096	Jl. Kost No.96
97	Penyewa 97	0812000097	Jl. Kost No.97
98	Penyewa 98	0812000098	Jl. Kost No.98
99	Penyewa 99	0812000099	Jl. Kost No.99
100	Penyewa 100	0812000100	Jl. Kost No.100
101	Penyewa 1	0812000001	Jl. Kost No.1
102	Penyewa 2	0812000002	Jl. Kost No.2
103	Penyewa 3	0812000003	Jl. Kost No.3
104	Penyewa 4	0812000004	Jl. Kost No.4
105	Penyewa 5	0812000005	Jl. Kost No.5
106	Penyewa 6	0812000006	Jl. Kost No.6
107	Penyewa 7	0812000007	Jl. Kost No.7
108	Penyewa 8	0812000008	Jl. Kost No.8
109	Penyewa 9	0812000009	Jl. Kost No.9
110	Penyewa 10	0812000010	Jl. Kost No.10
111	Penyewa 11	0812000011	Jl. Kost No.11
112	Penyewa 12	0812000012	Jl. Kost No.12
113	Penyewa 13	0812000013	Jl. Kost No.13
114	Penyewa 14	0812000014	Jl. Kost No.14
115	Penyewa 15	0812000015	Jl. Kost No.15
116	Penyewa 16	0812000016	Jl. Kost No.16
117	Penyewa 17	0812000017	Jl. Kost No.17
118	Penyewa 18	0812000018	Jl. Kost No.18
119	Penyewa 19	0812000019	Jl. Kost No.19
120	Penyewa 20	0812000020	Jl. Kost No.20
121	Penyewa 21	0812000021	Jl. Kost No.21
122	Penyewa 22	0812000022	Jl. Kost No.22
123	Penyewa 23	0812000023	Jl. Kost No.23
124	Penyewa 24	0812000024	Jl. Kost No.24
125	Penyewa 25	0812000025	Jl. Kost No.25
126	Penyewa 26	0812000026	Jl. Kost No.26
127	Penyewa 27	0812000027	Jl. Kost No.27
128	Penyewa 28	0812000028	Jl. Kost No.28
129	Penyewa 29	0812000029	Jl. Kost No.29
130	Penyewa 30	0812000030	Jl. Kost No.30
131	Penyewa 31	0812000031	Jl. Kost No.31
132	Penyewa 32	0812000032	Jl. Kost No.32
133	Penyewa 33	0812000033	Jl. Kost No.33
134	Penyewa 34	0812000034	Jl. Kost No.34
135	Penyewa 35	0812000035	Jl. Kost No.35
136	Penyewa 36	0812000036	Jl. Kost No.36
137	Penyewa 37	0812000037	Jl. Kost No.37
138	Penyewa 38	0812000038	Jl. Kost No.38
139	Penyewa 39	0812000039	Jl. Kost No.39
140	Penyewa 40	0812000040	Jl. Kost No.40
141	Penyewa 41	0812000041	Jl. Kost No.41
142	Penyewa 42	0812000042	Jl. Kost No.42
143	Penyewa 43	0812000043	Jl. Kost No.43
144	Penyewa 44	0812000044	Jl. Kost No.44
145	Penyewa 45	0812000045	Jl. Kost No.45
146	Penyewa 46	0812000046	Jl. Kost No.46
147	Penyewa 47	0812000047	Jl. Kost No.47
148	Penyewa 48	0812000048	Jl. Kost No.48
149	Penyewa 49	0812000049	Jl. Kost No.49
150	Penyewa 50	0812000050	Jl. Kost No.50
151	Penyewa 51	0812000051	Jl. Kost No.51
152	Penyewa 52	0812000052	Jl. Kost No.52
153	Penyewa 53	0812000053	Jl. Kost No.53
154	Penyewa 54	0812000054	Jl. Kost No.54
155	Penyewa 55	0812000055	Jl. Kost No.55
156	Penyewa 56	0812000056	Jl. Kost No.56
157	Penyewa 57	0812000057	Jl. Kost No.57
158	Penyewa 58	0812000058	Jl. Kost No.58
159	Penyewa 59	0812000059	Jl. Kost No.59
160	Penyewa 60	0812000060	Jl. Kost No.60
161	Penyewa 61	0812000061	Jl. Kost No.61
162	Penyewa 62	0812000062	Jl. Kost No.62
163	Penyewa 63	0812000063	Jl. Kost No.63
164	Penyewa 64	0812000064	Jl. Kost No.64
165	Penyewa 65	0812000065	Jl. Kost No.65
166	Penyewa 66	0812000066	Jl. Kost No.66
167	Penyewa 67	0812000067	Jl. Kost No.67
168	Penyewa 68	0812000068	Jl. Kost No.68
169	Penyewa 69	0812000069	Jl. Kost No.69
170	Penyewa 70	0812000070	Jl. Kost No.70
171	Penyewa 71	0812000071	Jl. Kost No.71
172	Penyewa 72	0812000072	Jl. Kost No.72
173	Penyewa 73	0812000073	Jl. Kost No.73
174	Penyewa 74	0812000074	Jl. Kost No.74
175	Penyewa 75	0812000075	Jl. Kost No.75
176	Penyewa 76	0812000076	Jl. Kost No.76
177	Penyewa 77	0812000077	Jl. Kost No.77
178	Penyewa 78	0812000078	Jl. Kost No.78
179	Penyewa 79	0812000079	Jl. Kost No.79
180	Penyewa 80	0812000080	Jl. Kost No.80
181	Penyewa 81	0812000081	Jl. Kost No.81
182	Penyewa 82	0812000082	Jl. Kost No.82
183	Penyewa 83	0812000083	Jl. Kost No.83
184	Penyewa 84	0812000084	Jl. Kost No.84
185	Penyewa 85	0812000085	Jl. Kost No.85
186	Penyewa 86	0812000086	Jl. Kost No.86
187	Penyewa 87	0812000087	Jl. Kost No.87
188	Penyewa 88	0812000088	Jl. Kost No.88
189	Penyewa 89	0812000089	Jl. Kost No.89
190	Penyewa 90	0812000090	Jl. Kost No.90
191	Penyewa 91	0812000091	Jl. Kost No.91
192	Penyewa 92	0812000092	Jl. Kost No.92
193	Penyewa 93	0812000093	Jl. Kost No.93
194	Penyewa 94	0812000094	Jl. Kost No.94
195	Penyewa 95	0812000095	Jl. Kost No.95
196	Penyewa 96	0812000096	Jl. Kost No.96
197	Penyewa 97	0812000097	Jl. Kost No.97
198	Penyewa 98	0812000098	Jl. Kost No.98
199	Penyewa 99	0812000099	Jl. Kost No.99
200	Penyewa 100	0812000100	Jl. Kost No.100
\.


--
-- TOC entry 4923 (class 0 OID 16955)
-- Dependencies: 222
-- Data for Name: sewa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sewa (id_sewa, id_penyewa, id_kamar, tanggal_mulai, tanggal_selesai) FROM stdin;
1	96	42	2025-09-02	2025-10-02
2	72	64	2025-09-03	2025-10-03
3	16	56	2025-09-04	2025-10-04
4	84	21	2025-09-05	2025-10-05
5	40	7	2025-09-06	2025-10-06
6	17	69	2025-09-07	2025-10-07
7	84	10	2025-09-08	2025-10-08
8	96	47	2025-09-09	2025-10-09
9	76	54	2025-09-10	2025-10-10
10	23	19	2025-09-11	2025-10-11
11	26	47	2025-09-12	2025-10-12
12	17	19	2025-09-13	2025-10-13
13	77	28	2025-09-14	2025-10-14
14	21	11	2025-09-15	2025-10-15
15	48	96	2025-09-16	2025-10-16
16	58	32	2025-09-17	2025-10-17
17	78	62	2025-09-18	2025-10-18
18	3	7	2025-09-19	2025-10-19
19	81	42	2025-09-20	2025-10-20
20	14	48	2025-09-21	2025-10-21
21	46	36	2025-09-22	2025-10-22
22	41	26	2025-09-23	2025-10-23
23	28	94	2025-09-24	2025-10-24
24	99	94	2025-09-25	2025-10-25
25	52	96	2025-09-26	2025-10-26
26	48	16	2025-09-27	2025-10-27
27	24	100	2025-09-28	2025-10-28
28	94	4	2025-09-01	2025-10-01
29	22	21	2025-09-02	2025-10-02
30	87	86	2025-09-03	2025-10-03
31	29	44	2025-09-04	2025-10-04
32	58	86	2025-09-05	2025-10-05
33	45	80	2025-09-06	2025-10-06
34	58	23	2025-09-07	2025-10-07
35	75	16	2025-09-08	2025-10-08
36	39	32	2025-09-09	2025-10-09
37	53	65	2025-09-10	2025-10-10
38	33	59	2025-09-11	2025-10-11
39	76	28	2025-09-12	2025-10-12
40	52	75	2025-09-13	2025-10-13
41	79	77	2025-09-14	2025-10-14
42	34	53	2025-09-15	2025-10-15
43	19	70	2025-09-16	2025-10-16
44	25	4	2025-09-17	2025-10-17
45	63	89	2025-09-18	2025-10-18
46	89	8	2025-09-19	2025-10-19
47	21	63	2025-09-20	2025-10-20
48	95	83	2025-09-21	2025-10-21
49	94	70	2025-09-22	2025-10-22
50	21	36	2025-09-23	2025-10-23
51	59	42	2025-09-24	2025-10-24
52	52	2	2025-09-25	2025-10-25
53	8	52	2025-09-26	2025-10-26
54	93	53	2025-09-27	2025-10-27
55	18	43	2025-09-28	2025-10-28
56	63	33	2025-09-01	2025-10-01
57	34	45	2025-09-02	2025-10-02
58	95	89	2025-09-03	2025-10-03
59	52	22	2025-09-04	2025-10-04
60	42	56	2025-09-05	2025-10-05
61	87	51	2025-09-06	2025-10-06
62	52	11	2025-09-07	2025-10-07
63	2	36	2025-09-08	2025-10-08
64	51	14	2025-09-09	2025-10-09
65	34	10	2025-09-10	2025-10-10
66	72	76	2025-09-11	2025-10-11
67	3	96	2025-09-12	2025-10-12
68	23	54	2025-09-13	2025-10-13
69	56	78	2025-09-14	2025-10-14
70	100	97	2025-09-15	2025-10-15
71	57	80	2025-09-16	2025-10-16
72	88	78	2025-09-17	2025-10-17
73	60	92	2025-09-18	2025-10-18
74	7	95	2025-09-19	2025-10-19
75	14	64	2025-09-20	2025-10-20
76	91	52	2025-09-21	2025-10-21
77	71	76	2025-09-22	2025-10-22
78	32	15	2025-09-23	2025-10-23
79	68	57	2025-09-24	2025-10-24
80	57	70	2025-09-25	2025-10-25
81	52	88	2025-09-26	2025-10-26
82	49	54	2025-09-27	2025-10-27
83	71	91	2025-09-28	2025-10-28
84	9	87	2025-09-01	2025-10-01
85	89	58	2025-09-02	2025-10-02
86	83	98	2025-09-03	2025-10-03
87	96	98	2025-09-04	2025-10-04
88	60	38	2025-09-05	2025-10-05
89	2	97	2025-09-06	2025-10-06
90	35	94	2025-09-07	2025-10-07
91	70	94	2025-09-08	2025-10-08
92	59	21	2025-09-09	2025-10-09
93	35	99	2025-09-10	2025-10-10
94	9	62	2025-09-11	2025-10-11
95	50	91	2025-09-12	2025-10-12
96	91	78	2025-09-13	2025-10-13
97	79	43	2025-09-14	2025-10-14
98	77	14	2025-09-15	2025-10-15
99	13	60	2025-09-16	2025-10-16
100	73	68	2025-09-17	2025-10-17
\.


--
-- TOC entry 4935 (class 0 OID 0)
-- Dependencies: 219
-- Name: kamar_id_kamar_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.kamar_id_kamar_seq', 100, true);


--
-- TOC entry 4936 (class 0 OID 0)
-- Dependencies: 223
-- Name: metode_pembayaran_id_metode_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.metode_pembayaran_id_metode_seq', 10, true);


--
-- TOC entry 4937 (class 0 OID 0)
-- Dependencies: 217
-- Name: penyewa_id_penyewa_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.penyewa_id_penyewa_seq', 200, true);


--
-- TOC entry 4938 (class 0 OID 0)
-- Dependencies: 221
-- Name: sewa_id_sewa_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sewa_id_sewa_seq', 100, true);


--
-- TOC entry 4766 (class 2606 OID 16953)
-- Name: kamar kamar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kamar
    ADD CONSTRAINT kamar_pkey PRIMARY KEY (id_kamar);


--
-- TOC entry 4770 (class 2606 OID 16979)
-- Name: metode_pembayaran metode_pembayaran_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.metode_pembayaran
    ADD CONSTRAINT metode_pembayaran_pkey PRIMARY KEY (id_metode);


--
-- TOC entry 4764 (class 2606 OID 16944)
-- Name: penyewa penyewa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.penyewa
    ADD CONSTRAINT penyewa_pkey PRIMARY KEY (id_penyewa);


--
-- TOC entry 4768 (class 2606 OID 16960)
-- Name: sewa sewa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sewa
    ADD CONSTRAINT sewa_pkey PRIMARY KEY (id_sewa);


--
-- TOC entry 4771 (class 2606 OID 16966)
-- Name: sewa sewa_id_kamar_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sewa
    ADD CONSTRAINT sewa_id_kamar_fkey FOREIGN KEY (id_kamar) REFERENCES public.kamar(id_kamar) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4772 (class 2606 OID 16961)
-- Name: sewa sewa_id_penyewa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sewa
    ADD CONSTRAINT sewa_id_penyewa_fkey FOREIGN KEY (id_penyewa) REFERENCES public.penyewa(id_penyewa) ON UPDATE CASCADE ON DELETE CASCADE;


-- Completed on 2025-10-22 19:19:49

--
-- PostgreSQL database dump complete
--

\unrestrict 2KwXFkPsv9Q1W5FgUzMGbiUMKeq8pzDYrEZbG9Sw0sQfOgVbIctaea8XCq0BVCP


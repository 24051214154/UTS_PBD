--
-- PostgreSQL database dump
--

\restrict bwlBdQxUhxpllFfRpR91VyyR3asdPNy3PHJCgfam0O5tgeJPc67koUmqDKgOu92

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-10-22 19:18:08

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
-- TOC entry 220 (class 1259 OID 16759)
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
-- TOC entry 219 (class 1259 OID 16758)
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
-- TOC entry 224 (class 1259 OID 16785)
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
-- TOC entry 223 (class 1259 OID 16784)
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
-- TOC entry 218 (class 1259 OID 16750)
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
-- TOC entry 217 (class 1259 OID 16749)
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
-- TOC entry 222 (class 1259 OID 16768)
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
-- TOC entry 221 (class 1259 OID 16767)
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
-- TOC entry 4758 (class 2604 OID 16762)
-- Name: kamar id_kamar; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kamar ALTER COLUMN id_kamar SET DEFAULT nextval('public.kamar_id_kamar_seq'::regclass);


--
-- TOC entry 4761 (class 2604 OID 16788)
-- Name: metode_pembayaran id_metode; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.metode_pembayaran ALTER COLUMN id_metode SET DEFAULT nextval('public.metode_pembayaran_id_metode_seq'::regclass);


--
-- TOC entry 4757 (class 2604 OID 16753)
-- Name: penyewa id_penyewa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.penyewa ALTER COLUMN id_penyewa SET DEFAULT nextval('public.penyewa_id_penyewa_seq'::regclass);


--
-- TOC entry 4760 (class 2604 OID 16771)
-- Name: sewa id_sewa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sewa ALTER COLUMN id_sewa SET DEFAULT nextval('public.sewa_id_sewa_seq'::regclass);


--
-- TOC entry 4921 (class 0 OID 16759)
-- Dependencies: 220
-- Data for Name: kamar; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.kamar (id_kamar, no_kamar, jenis_kamar, harga, status) FROM stdin;
1	K001	Reguler	750000.00	Disewa
2	K002	Reguler	750000.00	Tersedia
3	K003	VIP	1000000.00	Disewa
4	K004	VIP	1000000.00	Tersedia
5	K005	Exclusive	1500000.00	Tersedia
6	K006	Exclusive	1500000.00	Disewa
7	K007	Reguler	750000.00	Tersedia
8	K008	VIP	1000000.00	Disewa
9	K009	Exclusive	1500000.00	Tersedia
10	K010	Reguler	750000.00	Disewa
\.


--
-- TOC entry 4925 (class 0 OID 16785)
-- Dependencies: 224
-- Data for Name: metode_pembayaran; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.metode_pembayaran (id_metode, nama_metode, platform, keterangan) FROM stdin;
1	Cash	-	Pembayaran dilakukan langsung di tempat
2	Transfer	BCA	No. Rek 12345678 a.n Bu Endang
3	Transfer	Mandiri	No. Rek 87654321 a.n Bu Endang
4	E-Wallet	Dana	Pembayaran via e-wallet Dana
5	E-Wallet	OVO	Pembayaran via OVO
6	E-Wallet	ShopeePay	Pembayaran via ShopeePay
7	QRIS	-	Pembayaran dengan QRIS universal
8	Debit Card	BCA	Pembayaran via kartu debit BCA
9	Transfer	BRI	No. Rek 11112222 a.n Bu Endang
10	Cash	-	Dibayar langsung oleh penyewa
\.


--
-- TOC entry 4919 (class 0 OID 16750)
-- Dependencies: 218
-- Data for Name: penyewa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.penyewa (id_penyewa, nama_penyewa, no_hp, alamat) FROM stdin;
1	Ayu Lestari	0812345678	Jl. Mawar No.10
2	Dina Rahma	0819998877	Jl. Anggrek No.8
3	Nina Wati	0813456723	Jl. Kamboja No.3
4	Rara Sari	0815552211	Jl. Kenanga No.2
5	Lina Aulia	0816789922	Jl. Melati No.5
6	Bunga Fitri	0812334466	Jl. Flamboyan No.7
7	Fina Zahra	0812345623	Jl. Cempaka No.11
8	Nanda Putri	0817892234	Jl. Dahlia No.9
9	Tari Amalia	0819900221	Jl. Teratai No.4
10	Rika Damayanti	0811122233	Jl. Sakura No.1
11	Ayu Lestari	0812345678	Jl. Mawar No.10
12	Dina Rahma	0819998877	Jl. Anggrek No.8
13	Nina Wati	0813456723	Jl. Kamboja No.3
14	Rara Sari	0815552211	Jl. Kenanga No.2
15	Lina Aulia	0816789922	Jl. Melati No.5
16	Bunga Fitri	0812334466	Jl. Flamboyan No.7
17	Fina Zahra	0812345623	Jl. Cempaka No.11
18	Nanda Putri	0817892234	Jl. Dahlia No.9
19	Tari Amalia	0819900221	Jl. Teratai No.4
20	Rika Damayanti	0811122233	Jl. Sakura No.1
\.


--
-- TOC entry 4923 (class 0 OID 16768)
-- Dependencies: 222
-- Data for Name: sewa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sewa (id_sewa, id_penyewa, id_kamar, tanggal_mulai, tanggal_selesai) FROM stdin;
1	1	1	2025-09-01	2025-09-30
2	2	3	2025-09-05	2025-09-30
3	3	4	2025-09-10	2025-09-25
4	4	9	2025-09-12	2025-09-30
5	5	10	2025-09-15	2025-09-28
6	6	1	2025-09-18	2025-09-30
7	7	3	2025-09-20	2025-09-30
8	8	9	2025-09-22	2025-09-30
9	9	10	2025-09-25	2025-09-30
10	10	4	2025-09-28	2025-09-30
\.


--
-- TOC entry 4935 (class 0 OID 0)
-- Dependencies: 219
-- Name: kamar_id_kamar_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.kamar_id_kamar_seq', 10, true);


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

SELECT pg_catalog.setval('public.penyewa_id_penyewa_seq', 20, true);


--
-- TOC entry 4938 (class 0 OID 0)
-- Dependencies: 221
-- Name: sewa_id_sewa_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sewa_id_sewa_seq', 10, true);


--
-- TOC entry 4766 (class 2606 OID 16766)
-- Name: kamar kamar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kamar
    ADD CONSTRAINT kamar_pkey PRIMARY KEY (id_kamar);


--
-- TOC entry 4770 (class 2606 OID 16792)
-- Name: metode_pembayaran metode_pembayaran_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.metode_pembayaran
    ADD CONSTRAINT metode_pembayaran_pkey PRIMARY KEY (id_metode);


--
-- TOC entry 4764 (class 2606 OID 16757)
-- Name: penyewa penyewa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.penyewa
    ADD CONSTRAINT penyewa_pkey PRIMARY KEY (id_penyewa);


--
-- TOC entry 4768 (class 2606 OID 16773)
-- Name: sewa sewa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sewa
    ADD CONSTRAINT sewa_pkey PRIMARY KEY (id_sewa);


--
-- TOC entry 4771 (class 2606 OID 16779)
-- Name: sewa sewa_id_kamar_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sewa
    ADD CONSTRAINT sewa_id_kamar_fkey FOREIGN KEY (id_kamar) REFERENCES public.kamar(id_kamar) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4772 (class 2606 OID 16774)
-- Name: sewa sewa_id_penyewa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sewa
    ADD CONSTRAINT sewa_id_penyewa_fkey FOREIGN KEY (id_penyewa) REFERENCES public.penyewa(id_penyewa) ON UPDATE CASCADE ON DELETE CASCADE;


-- Completed on 2025-10-22 19:18:08

--
-- PostgreSQL database dump complete
--

\unrestrict bwlBdQxUhxpllFfRpR91VyyR3asdPNy3PHJCgfam0O5tgeJPc67koUmqDKgOu92


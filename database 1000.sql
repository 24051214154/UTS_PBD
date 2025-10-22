--
-- PostgreSQL database dump
--

\restrict x1j7rjNwlYPBBCJq2NjeHMTvxeeuM1PPhZ266fUfWO0tuJP8oxpPyQwulE6vAUs

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-10-22 19:20:18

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
-- TOC entry 220 (class 1259 OID 16991)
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
-- TOC entry 219 (class 1259 OID 16990)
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
-- TOC entry 224 (class 1259 OID 17017)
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
-- TOC entry 223 (class 1259 OID 17016)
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
-- TOC entry 218 (class 1259 OID 16982)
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
-- TOC entry 217 (class 1259 OID 16981)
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
-- TOC entry 222 (class 1259 OID 17000)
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
-- TOC entry 221 (class 1259 OID 16999)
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
-- TOC entry 4758 (class 2604 OID 16994)
-- Name: kamar id_kamar; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kamar ALTER COLUMN id_kamar SET DEFAULT nextval('public.kamar_id_kamar_seq'::regclass);


--
-- TOC entry 4761 (class 2604 OID 17020)
-- Name: metode_pembayaran id_metode; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.metode_pembayaran ALTER COLUMN id_metode SET DEFAULT nextval('public.metode_pembayaran_id_metode_seq'::regclass);


--
-- TOC entry 4757 (class 2604 OID 16985)
-- Name: penyewa id_penyewa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.penyewa ALTER COLUMN id_penyewa SET DEFAULT nextval('public.penyewa_id_penyewa_seq'::regclass);


--
-- TOC entry 4760 (class 2604 OID 17003)
-- Name: sewa id_sewa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sewa ALTER COLUMN id_sewa SET DEFAULT nextval('public.sewa_id_sewa_seq'::regclass);


--
-- TOC entry 4921 (class 0 OID 16991)
-- Dependencies: 220
-- Data for Name: kamar; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.kamar (id_kamar, no_kamar, jenis_kamar, harga, status) FROM stdin;
1	K0001	Reguler	750000.00	Disewa
2	K0002	VIP	1000000.00	Tersedia
3	K0003	Exclusive	1500000.00	Disewa
4	K0004	Reguler	750000.00	Tersedia
5	K0005	VIP	1000000.00	Disewa
6	K0006	Exclusive	1500000.00	Tersedia
7	K0007	Reguler	750000.00	Disewa
8	K0008	VIP	1000000.00	Tersedia
9	K0009	Exclusive	1500000.00	Disewa
10	K0010	Reguler	750000.00	Tersedia
11	K0011	VIP	1000000.00	Disewa
12	K0012	Exclusive	1500000.00	Tersedia
13	K0013	Reguler	750000.00	Disewa
14	K0014	VIP	1000000.00	Tersedia
15	K0015	Exclusive	1500000.00	Disewa
16	K0016	Reguler	750000.00	Tersedia
17	K0017	VIP	1000000.00	Disewa
18	K0018	Exclusive	1500000.00	Tersedia
19	K0019	Reguler	750000.00	Disewa
20	K0020	VIP	1000000.00	Tersedia
21	K0021	Exclusive	1500000.00	Disewa
22	K0022	Reguler	750000.00	Tersedia
23	K0023	VIP	1000000.00	Disewa
24	K0024	Exclusive	1500000.00	Tersedia
25	K0025	Reguler	750000.00	Disewa
26	K0026	VIP	1000000.00	Tersedia
27	K0027	Exclusive	1500000.00	Disewa
28	K0028	Reguler	750000.00	Tersedia
29	K0029	VIP	1000000.00	Disewa
30	K0030	Exclusive	1500000.00	Tersedia
31	K0031	Reguler	750000.00	Disewa
32	K0032	VIP	1000000.00	Tersedia
33	K0033	Exclusive	1500000.00	Disewa
34	K0034	Reguler	750000.00	Tersedia
35	K0035	VIP	1000000.00	Disewa
36	K0036	Exclusive	1500000.00	Tersedia
37	K0037	Reguler	750000.00	Disewa
38	K0038	VIP	1000000.00	Tersedia
39	K0039	Exclusive	1500000.00	Disewa
40	K0040	Reguler	750000.00	Tersedia
41	K0041	VIP	1000000.00	Disewa
42	K0042	Exclusive	1500000.00	Tersedia
43	K0043	Reguler	750000.00	Disewa
44	K0044	VIP	1000000.00	Tersedia
45	K0045	Exclusive	1500000.00	Disewa
46	K0046	Reguler	750000.00	Tersedia
47	K0047	VIP	1000000.00	Disewa
48	K0048	Exclusive	1500000.00	Tersedia
49	K0049	Reguler	750000.00	Disewa
50	K0050	VIP	1000000.00	Tersedia
51	K0051	Exclusive	1500000.00	Disewa
52	K0052	Reguler	750000.00	Tersedia
53	K0053	VIP	1000000.00	Disewa
54	K0054	Exclusive	1500000.00	Tersedia
55	K0055	Reguler	750000.00	Disewa
56	K0056	VIP	1000000.00	Tersedia
57	K0057	Exclusive	1500000.00	Disewa
58	K0058	Reguler	750000.00	Tersedia
59	K0059	VIP	1000000.00	Disewa
60	K0060	Exclusive	1500000.00	Tersedia
61	K0061	Reguler	750000.00	Disewa
62	K0062	VIP	1000000.00	Tersedia
63	K0063	Exclusive	1500000.00	Disewa
64	K0064	Reguler	750000.00	Tersedia
65	K0065	VIP	1000000.00	Disewa
66	K0066	Exclusive	1500000.00	Tersedia
67	K0067	Reguler	750000.00	Disewa
68	K0068	VIP	1000000.00	Tersedia
69	K0069	Exclusive	1500000.00	Disewa
70	K0070	Reguler	750000.00	Tersedia
71	K0071	VIP	1000000.00	Disewa
72	K0072	Exclusive	1500000.00	Tersedia
73	K0073	Reguler	750000.00	Disewa
74	K0074	VIP	1000000.00	Tersedia
75	K0075	Exclusive	1500000.00	Disewa
76	K0076	Reguler	750000.00	Tersedia
77	K0077	VIP	1000000.00	Disewa
78	K0078	Exclusive	1500000.00	Tersedia
79	K0079	Reguler	750000.00	Disewa
80	K0080	VIP	1000000.00	Tersedia
81	K0081	Exclusive	1500000.00	Disewa
82	K0082	Reguler	750000.00	Tersedia
83	K0083	VIP	1000000.00	Disewa
84	K0084	Exclusive	1500000.00	Tersedia
85	K0085	Reguler	750000.00	Disewa
86	K0086	VIP	1000000.00	Tersedia
87	K0087	Exclusive	1500000.00	Disewa
88	K0088	Reguler	750000.00	Tersedia
89	K0089	VIP	1000000.00	Disewa
90	K0090	Exclusive	1500000.00	Tersedia
91	K0091	Reguler	750000.00	Disewa
92	K0092	VIP	1000000.00	Tersedia
93	K0093	Exclusive	1500000.00	Disewa
94	K0094	Reguler	750000.00	Tersedia
95	K0095	VIP	1000000.00	Disewa
96	K0096	Exclusive	1500000.00	Tersedia
97	K0097	Reguler	750000.00	Disewa
98	K0098	VIP	1000000.00	Tersedia
99	K0099	Exclusive	1500000.00	Disewa
100	K0100	Reguler	750000.00	Tersedia
101	K0101	VIP	1000000.00	Disewa
102	K0102	Exclusive	1500000.00	Tersedia
103	K0103	Reguler	750000.00	Disewa
104	K0104	VIP	1000000.00	Tersedia
105	K0105	Exclusive	1500000.00	Disewa
106	K0106	Reguler	750000.00	Tersedia
107	K0107	VIP	1000000.00	Disewa
108	K0108	Exclusive	1500000.00	Tersedia
109	K0109	Reguler	750000.00	Disewa
110	K0110	VIP	1000000.00	Tersedia
111	K0111	Exclusive	1500000.00	Disewa
112	K0112	Reguler	750000.00	Tersedia
113	K0113	VIP	1000000.00	Disewa
114	K0114	Exclusive	1500000.00	Tersedia
115	K0115	Reguler	750000.00	Disewa
116	K0116	VIP	1000000.00	Tersedia
117	K0117	Exclusive	1500000.00	Disewa
118	K0118	Reguler	750000.00	Tersedia
119	K0119	VIP	1000000.00	Disewa
120	K0120	Exclusive	1500000.00	Tersedia
121	K0121	Reguler	750000.00	Disewa
122	K0122	VIP	1000000.00	Tersedia
123	K0123	Exclusive	1500000.00	Disewa
124	K0124	Reguler	750000.00	Tersedia
125	K0125	VIP	1000000.00	Disewa
126	K0126	Exclusive	1500000.00	Tersedia
127	K0127	Reguler	750000.00	Disewa
128	K0128	VIP	1000000.00	Tersedia
129	K0129	Exclusive	1500000.00	Disewa
130	K0130	Reguler	750000.00	Tersedia
131	K0131	VIP	1000000.00	Disewa
132	K0132	Exclusive	1500000.00	Tersedia
133	K0133	Reguler	750000.00	Disewa
134	K0134	VIP	1000000.00	Tersedia
135	K0135	Exclusive	1500000.00	Disewa
136	K0136	Reguler	750000.00	Tersedia
137	K0137	VIP	1000000.00	Disewa
138	K0138	Exclusive	1500000.00	Tersedia
139	K0139	Reguler	750000.00	Disewa
140	K0140	VIP	1000000.00	Tersedia
141	K0141	Exclusive	1500000.00	Disewa
142	K0142	Reguler	750000.00	Tersedia
143	K0143	VIP	1000000.00	Disewa
144	K0144	Exclusive	1500000.00	Tersedia
145	K0145	Reguler	750000.00	Disewa
146	K0146	VIP	1000000.00	Tersedia
147	K0147	Exclusive	1500000.00	Disewa
148	K0148	Reguler	750000.00	Tersedia
149	K0149	VIP	1000000.00	Disewa
150	K0150	Exclusive	1500000.00	Tersedia
151	K0151	Reguler	750000.00	Disewa
152	K0152	VIP	1000000.00	Tersedia
153	K0153	Exclusive	1500000.00	Disewa
154	K0154	Reguler	750000.00	Tersedia
155	K0155	VIP	1000000.00	Disewa
156	K0156	Exclusive	1500000.00	Tersedia
157	K0157	Reguler	750000.00	Disewa
158	K0158	VIP	1000000.00	Tersedia
159	K0159	Exclusive	1500000.00	Disewa
160	K0160	Reguler	750000.00	Tersedia
161	K0161	VIP	1000000.00	Disewa
162	K0162	Exclusive	1500000.00	Tersedia
163	K0163	Reguler	750000.00	Disewa
164	K0164	VIP	1000000.00	Tersedia
165	K0165	Exclusive	1500000.00	Disewa
166	K0166	Reguler	750000.00	Tersedia
167	K0167	VIP	1000000.00	Disewa
168	K0168	Exclusive	1500000.00	Tersedia
169	K0169	Reguler	750000.00	Disewa
170	K0170	VIP	1000000.00	Tersedia
171	K0171	Exclusive	1500000.00	Disewa
172	K0172	Reguler	750000.00	Tersedia
173	K0173	VIP	1000000.00	Disewa
174	K0174	Exclusive	1500000.00	Tersedia
175	K0175	Reguler	750000.00	Disewa
176	K0176	VIP	1000000.00	Tersedia
177	K0177	Exclusive	1500000.00	Disewa
178	K0178	Reguler	750000.00	Tersedia
179	K0179	VIP	1000000.00	Disewa
180	K0180	Exclusive	1500000.00	Tersedia
181	K0181	Reguler	750000.00	Disewa
182	K0182	VIP	1000000.00	Tersedia
183	K0183	Exclusive	1500000.00	Disewa
184	K0184	Reguler	750000.00	Tersedia
185	K0185	VIP	1000000.00	Disewa
186	K0186	Exclusive	1500000.00	Tersedia
187	K0187	Reguler	750000.00	Disewa
188	K0188	VIP	1000000.00	Tersedia
189	K0189	Exclusive	1500000.00	Disewa
190	K0190	Reguler	750000.00	Tersedia
191	K0191	VIP	1000000.00	Disewa
192	K0192	Exclusive	1500000.00	Tersedia
193	K0193	Reguler	750000.00	Disewa
194	K0194	VIP	1000000.00	Tersedia
195	K0195	Exclusive	1500000.00	Disewa
196	K0196	Reguler	750000.00	Tersedia
197	K0197	VIP	1000000.00	Disewa
198	K0198	Exclusive	1500000.00	Tersedia
199	K0199	Reguler	750000.00	Disewa
200	K0200	VIP	1000000.00	Tersedia
201	K0201	Exclusive	1500000.00	Disewa
202	K0202	Reguler	750000.00	Tersedia
203	K0203	VIP	1000000.00	Disewa
204	K0204	Exclusive	1500000.00	Tersedia
205	K0205	Reguler	750000.00	Disewa
206	K0206	VIP	1000000.00	Tersedia
207	K0207	Exclusive	1500000.00	Disewa
208	K0208	Reguler	750000.00	Tersedia
209	K0209	VIP	1000000.00	Disewa
210	K0210	Exclusive	1500000.00	Tersedia
211	K0211	Reguler	750000.00	Disewa
212	K0212	VIP	1000000.00	Tersedia
213	K0213	Exclusive	1500000.00	Disewa
214	K0214	Reguler	750000.00	Tersedia
215	K0215	VIP	1000000.00	Disewa
216	K0216	Exclusive	1500000.00	Tersedia
217	K0217	Reguler	750000.00	Disewa
218	K0218	VIP	1000000.00	Tersedia
219	K0219	Exclusive	1500000.00	Disewa
220	K0220	Reguler	750000.00	Tersedia
221	K0221	VIP	1000000.00	Disewa
222	K0222	Exclusive	1500000.00	Tersedia
223	K0223	Reguler	750000.00	Disewa
224	K0224	VIP	1000000.00	Tersedia
225	K0225	Exclusive	1500000.00	Disewa
226	K0226	Reguler	750000.00	Tersedia
227	K0227	VIP	1000000.00	Disewa
228	K0228	Exclusive	1500000.00	Tersedia
229	K0229	Reguler	750000.00	Disewa
230	K0230	VIP	1000000.00	Tersedia
231	K0231	Exclusive	1500000.00	Disewa
232	K0232	Reguler	750000.00	Tersedia
233	K0233	VIP	1000000.00	Disewa
234	K0234	Exclusive	1500000.00	Tersedia
235	K0235	Reguler	750000.00	Disewa
236	K0236	VIP	1000000.00	Tersedia
237	K0237	Exclusive	1500000.00	Disewa
238	K0238	Reguler	750000.00	Tersedia
239	K0239	VIP	1000000.00	Disewa
240	K0240	Exclusive	1500000.00	Tersedia
241	K0241	Reguler	750000.00	Disewa
242	K0242	VIP	1000000.00	Tersedia
243	K0243	Exclusive	1500000.00	Disewa
244	K0244	Reguler	750000.00	Tersedia
245	K0245	VIP	1000000.00	Disewa
246	K0246	Exclusive	1500000.00	Tersedia
247	K0247	Reguler	750000.00	Disewa
248	K0248	VIP	1000000.00	Tersedia
249	K0249	Exclusive	1500000.00	Disewa
250	K0250	Reguler	750000.00	Tersedia
251	K0251	VIP	1000000.00	Disewa
252	K0252	Exclusive	1500000.00	Tersedia
253	K0253	Reguler	750000.00	Disewa
254	K0254	VIP	1000000.00	Tersedia
255	K0255	Exclusive	1500000.00	Disewa
256	K0256	Reguler	750000.00	Tersedia
257	K0257	VIP	1000000.00	Disewa
258	K0258	Exclusive	1500000.00	Tersedia
259	K0259	Reguler	750000.00	Disewa
260	K0260	VIP	1000000.00	Tersedia
261	K0261	Exclusive	1500000.00	Disewa
262	K0262	Reguler	750000.00	Tersedia
263	K0263	VIP	1000000.00	Disewa
264	K0264	Exclusive	1500000.00	Tersedia
265	K0265	Reguler	750000.00	Disewa
266	K0266	VIP	1000000.00	Tersedia
267	K0267	Exclusive	1500000.00	Disewa
268	K0268	Reguler	750000.00	Tersedia
269	K0269	VIP	1000000.00	Disewa
270	K0270	Exclusive	1500000.00	Tersedia
271	K0271	Reguler	750000.00	Disewa
272	K0272	VIP	1000000.00	Tersedia
273	K0273	Exclusive	1500000.00	Disewa
274	K0274	Reguler	750000.00	Tersedia
275	K0275	VIP	1000000.00	Disewa
276	K0276	Exclusive	1500000.00	Tersedia
277	K0277	Reguler	750000.00	Disewa
278	K0278	VIP	1000000.00	Tersedia
279	K0279	Exclusive	1500000.00	Disewa
280	K0280	Reguler	750000.00	Tersedia
281	K0281	VIP	1000000.00	Disewa
282	K0282	Exclusive	1500000.00	Tersedia
283	K0283	Reguler	750000.00	Disewa
284	K0284	VIP	1000000.00	Tersedia
285	K0285	Exclusive	1500000.00	Disewa
286	K0286	Reguler	750000.00	Tersedia
287	K0287	VIP	1000000.00	Disewa
288	K0288	Exclusive	1500000.00	Tersedia
289	K0289	Reguler	750000.00	Disewa
290	K0290	VIP	1000000.00	Tersedia
291	K0291	Exclusive	1500000.00	Disewa
292	K0292	Reguler	750000.00	Tersedia
293	K0293	VIP	1000000.00	Disewa
294	K0294	Exclusive	1500000.00	Tersedia
295	K0295	Reguler	750000.00	Disewa
296	K0296	VIP	1000000.00	Tersedia
297	K0297	Exclusive	1500000.00	Disewa
298	K0298	Reguler	750000.00	Tersedia
299	K0299	VIP	1000000.00	Disewa
300	K0300	Exclusive	1500000.00	Tersedia
301	K0301	Reguler	750000.00	Disewa
302	K0302	VIP	1000000.00	Tersedia
303	K0303	Exclusive	1500000.00	Disewa
304	K0304	Reguler	750000.00	Tersedia
305	K0305	VIP	1000000.00	Disewa
306	K0306	Exclusive	1500000.00	Tersedia
307	K0307	Reguler	750000.00	Disewa
308	K0308	VIP	1000000.00	Tersedia
309	K0309	Exclusive	1500000.00	Disewa
310	K0310	Reguler	750000.00	Tersedia
311	K0311	VIP	1000000.00	Disewa
312	K0312	Exclusive	1500000.00	Tersedia
313	K0313	Reguler	750000.00	Disewa
314	K0314	VIP	1000000.00	Tersedia
315	K0315	Exclusive	1500000.00	Disewa
316	K0316	Reguler	750000.00	Tersedia
317	K0317	VIP	1000000.00	Disewa
318	K0318	Exclusive	1500000.00	Tersedia
319	K0319	Reguler	750000.00	Disewa
320	K0320	VIP	1000000.00	Tersedia
321	K0321	Exclusive	1500000.00	Disewa
322	K0322	Reguler	750000.00	Tersedia
323	K0323	VIP	1000000.00	Disewa
324	K0324	Exclusive	1500000.00	Tersedia
325	K0325	Reguler	750000.00	Disewa
326	K0326	VIP	1000000.00	Tersedia
327	K0327	Exclusive	1500000.00	Disewa
328	K0328	Reguler	750000.00	Tersedia
329	K0329	VIP	1000000.00	Disewa
330	K0330	Exclusive	1500000.00	Tersedia
331	K0331	Reguler	750000.00	Disewa
332	K0332	VIP	1000000.00	Tersedia
333	K0333	Exclusive	1500000.00	Disewa
334	K0334	Reguler	750000.00	Tersedia
335	K0335	VIP	1000000.00	Disewa
336	K0336	Exclusive	1500000.00	Tersedia
337	K0337	Reguler	750000.00	Disewa
338	K0338	VIP	1000000.00	Tersedia
339	K0339	Exclusive	1500000.00	Disewa
340	K0340	Reguler	750000.00	Tersedia
341	K0341	VIP	1000000.00	Disewa
342	K0342	Exclusive	1500000.00	Tersedia
343	K0343	Reguler	750000.00	Disewa
344	K0344	VIP	1000000.00	Tersedia
345	K0345	Exclusive	1500000.00	Disewa
346	K0346	Reguler	750000.00	Tersedia
347	K0347	VIP	1000000.00	Disewa
348	K0348	Exclusive	1500000.00	Tersedia
349	K0349	Reguler	750000.00	Disewa
350	K0350	VIP	1000000.00	Tersedia
351	K0351	Exclusive	1500000.00	Disewa
352	K0352	Reguler	750000.00	Tersedia
353	K0353	VIP	1000000.00	Disewa
354	K0354	Exclusive	1500000.00	Tersedia
355	K0355	Reguler	750000.00	Disewa
356	K0356	VIP	1000000.00	Tersedia
357	K0357	Exclusive	1500000.00	Disewa
358	K0358	Reguler	750000.00	Tersedia
359	K0359	VIP	1000000.00	Disewa
360	K0360	Exclusive	1500000.00	Tersedia
361	K0361	Reguler	750000.00	Disewa
362	K0362	VIP	1000000.00	Tersedia
363	K0363	Exclusive	1500000.00	Disewa
364	K0364	Reguler	750000.00	Tersedia
365	K0365	VIP	1000000.00	Disewa
366	K0366	Exclusive	1500000.00	Tersedia
367	K0367	Reguler	750000.00	Disewa
368	K0368	VIP	1000000.00	Tersedia
369	K0369	Exclusive	1500000.00	Disewa
370	K0370	Reguler	750000.00	Tersedia
371	K0371	VIP	1000000.00	Disewa
372	K0372	Exclusive	1500000.00	Tersedia
373	K0373	Reguler	750000.00	Disewa
374	K0374	VIP	1000000.00	Tersedia
375	K0375	Exclusive	1500000.00	Disewa
376	K0376	Reguler	750000.00	Tersedia
377	K0377	VIP	1000000.00	Disewa
378	K0378	Exclusive	1500000.00	Tersedia
379	K0379	Reguler	750000.00	Disewa
380	K0380	VIP	1000000.00	Tersedia
381	K0381	Exclusive	1500000.00	Disewa
382	K0382	Reguler	750000.00	Tersedia
383	K0383	VIP	1000000.00	Disewa
384	K0384	Exclusive	1500000.00	Tersedia
385	K0385	Reguler	750000.00	Disewa
386	K0386	VIP	1000000.00	Tersedia
387	K0387	Exclusive	1500000.00	Disewa
388	K0388	Reguler	750000.00	Tersedia
389	K0389	VIP	1000000.00	Disewa
390	K0390	Exclusive	1500000.00	Tersedia
391	K0391	Reguler	750000.00	Disewa
392	K0392	VIP	1000000.00	Tersedia
393	K0393	Exclusive	1500000.00	Disewa
394	K0394	Reguler	750000.00	Tersedia
395	K0395	VIP	1000000.00	Disewa
396	K0396	Exclusive	1500000.00	Tersedia
397	K0397	Reguler	750000.00	Disewa
398	K0398	VIP	1000000.00	Tersedia
399	K0399	Exclusive	1500000.00	Disewa
400	K0400	Reguler	750000.00	Tersedia
401	K0401	VIP	1000000.00	Disewa
402	K0402	Exclusive	1500000.00	Tersedia
403	K0403	Reguler	750000.00	Disewa
404	K0404	VIP	1000000.00	Tersedia
405	K0405	Exclusive	1500000.00	Disewa
406	K0406	Reguler	750000.00	Tersedia
407	K0407	VIP	1000000.00	Disewa
408	K0408	Exclusive	1500000.00	Tersedia
409	K0409	Reguler	750000.00	Disewa
410	K0410	VIP	1000000.00	Tersedia
411	K0411	Exclusive	1500000.00	Disewa
412	K0412	Reguler	750000.00	Tersedia
413	K0413	VIP	1000000.00	Disewa
414	K0414	Exclusive	1500000.00	Tersedia
415	K0415	Reguler	750000.00	Disewa
416	K0416	VIP	1000000.00	Tersedia
417	K0417	Exclusive	1500000.00	Disewa
418	K0418	Reguler	750000.00	Tersedia
419	K0419	VIP	1000000.00	Disewa
420	K0420	Exclusive	1500000.00	Tersedia
421	K0421	Reguler	750000.00	Disewa
422	K0422	VIP	1000000.00	Tersedia
423	K0423	Exclusive	1500000.00	Disewa
424	K0424	Reguler	750000.00	Tersedia
425	K0425	VIP	1000000.00	Disewa
426	K0426	Exclusive	1500000.00	Tersedia
427	K0427	Reguler	750000.00	Disewa
428	K0428	VIP	1000000.00	Tersedia
429	K0429	Exclusive	1500000.00	Disewa
430	K0430	Reguler	750000.00	Tersedia
431	K0431	VIP	1000000.00	Disewa
432	K0432	Exclusive	1500000.00	Tersedia
433	K0433	Reguler	750000.00	Disewa
434	K0434	VIP	1000000.00	Tersedia
435	K0435	Exclusive	1500000.00	Disewa
436	K0436	Reguler	750000.00	Tersedia
437	K0437	VIP	1000000.00	Disewa
438	K0438	Exclusive	1500000.00	Tersedia
439	K0439	Reguler	750000.00	Disewa
440	K0440	VIP	1000000.00	Tersedia
441	K0441	Exclusive	1500000.00	Disewa
442	K0442	Reguler	750000.00	Tersedia
443	K0443	VIP	1000000.00	Disewa
444	K0444	Exclusive	1500000.00	Tersedia
445	K0445	Reguler	750000.00	Disewa
446	K0446	VIP	1000000.00	Tersedia
447	K0447	Exclusive	1500000.00	Disewa
448	K0448	Reguler	750000.00	Tersedia
449	K0449	VIP	1000000.00	Disewa
450	K0450	Exclusive	1500000.00	Tersedia
451	K0451	Reguler	750000.00	Disewa
452	K0452	VIP	1000000.00	Tersedia
453	K0453	Exclusive	1500000.00	Disewa
454	K0454	Reguler	750000.00	Tersedia
455	K0455	VIP	1000000.00	Disewa
456	K0456	Exclusive	1500000.00	Tersedia
457	K0457	Reguler	750000.00	Disewa
458	K0458	VIP	1000000.00	Tersedia
459	K0459	Exclusive	1500000.00	Disewa
460	K0460	Reguler	750000.00	Tersedia
461	K0461	VIP	1000000.00	Disewa
462	K0462	Exclusive	1500000.00	Tersedia
463	K0463	Reguler	750000.00	Disewa
464	K0464	VIP	1000000.00	Tersedia
465	K0465	Exclusive	1500000.00	Disewa
466	K0466	Reguler	750000.00	Tersedia
467	K0467	VIP	1000000.00	Disewa
468	K0468	Exclusive	1500000.00	Tersedia
469	K0469	Reguler	750000.00	Disewa
470	K0470	VIP	1000000.00	Tersedia
471	K0471	Exclusive	1500000.00	Disewa
472	K0472	Reguler	750000.00	Tersedia
473	K0473	VIP	1000000.00	Disewa
474	K0474	Exclusive	1500000.00	Tersedia
475	K0475	Reguler	750000.00	Disewa
476	K0476	VIP	1000000.00	Tersedia
477	K0477	Exclusive	1500000.00	Disewa
478	K0478	Reguler	750000.00	Tersedia
479	K0479	VIP	1000000.00	Disewa
480	K0480	Exclusive	1500000.00	Tersedia
481	K0481	Reguler	750000.00	Disewa
482	K0482	VIP	1000000.00	Tersedia
483	K0483	Exclusive	1500000.00	Disewa
484	K0484	Reguler	750000.00	Tersedia
485	K0485	VIP	1000000.00	Disewa
486	K0486	Exclusive	1500000.00	Tersedia
487	K0487	Reguler	750000.00	Disewa
488	K0488	VIP	1000000.00	Tersedia
489	K0489	Exclusive	1500000.00	Disewa
490	K0490	Reguler	750000.00	Tersedia
491	K0491	VIP	1000000.00	Disewa
492	K0492	Exclusive	1500000.00	Tersedia
493	K0493	Reguler	750000.00	Disewa
494	K0494	VIP	1000000.00	Tersedia
495	K0495	Exclusive	1500000.00	Disewa
496	K0496	Reguler	750000.00	Tersedia
497	K0497	VIP	1000000.00	Disewa
498	K0498	Exclusive	1500000.00	Tersedia
499	K0499	Reguler	750000.00	Disewa
500	K0500	VIP	1000000.00	Tersedia
501	K0501	Exclusive	1500000.00	Disewa
502	K0502	Reguler	750000.00	Tersedia
503	K0503	VIP	1000000.00	Disewa
504	K0504	Exclusive	1500000.00	Tersedia
505	K0505	Reguler	750000.00	Disewa
506	K0506	VIP	1000000.00	Tersedia
507	K0507	Exclusive	1500000.00	Disewa
508	K0508	Reguler	750000.00	Tersedia
509	K0509	VIP	1000000.00	Disewa
510	K0510	Exclusive	1500000.00	Tersedia
511	K0511	Reguler	750000.00	Disewa
512	K0512	VIP	1000000.00	Tersedia
513	K0513	Exclusive	1500000.00	Disewa
514	K0514	Reguler	750000.00	Tersedia
515	K0515	VIP	1000000.00	Disewa
516	K0516	Exclusive	1500000.00	Tersedia
517	K0517	Reguler	750000.00	Disewa
518	K0518	VIP	1000000.00	Tersedia
519	K0519	Exclusive	1500000.00	Disewa
520	K0520	Reguler	750000.00	Tersedia
521	K0521	VIP	1000000.00	Disewa
522	K0522	Exclusive	1500000.00	Tersedia
523	K0523	Reguler	750000.00	Disewa
524	K0524	VIP	1000000.00	Tersedia
525	K0525	Exclusive	1500000.00	Disewa
526	K0526	Reguler	750000.00	Tersedia
527	K0527	VIP	1000000.00	Disewa
528	K0528	Exclusive	1500000.00	Tersedia
529	K0529	Reguler	750000.00	Disewa
530	K0530	VIP	1000000.00	Tersedia
531	K0531	Exclusive	1500000.00	Disewa
532	K0532	Reguler	750000.00	Tersedia
533	K0533	VIP	1000000.00	Disewa
534	K0534	Exclusive	1500000.00	Tersedia
535	K0535	Reguler	750000.00	Disewa
536	K0536	VIP	1000000.00	Tersedia
537	K0537	Exclusive	1500000.00	Disewa
538	K0538	Reguler	750000.00	Tersedia
539	K0539	VIP	1000000.00	Disewa
540	K0540	Exclusive	1500000.00	Tersedia
541	K0541	Reguler	750000.00	Disewa
542	K0542	VIP	1000000.00	Tersedia
543	K0543	Exclusive	1500000.00	Disewa
544	K0544	Reguler	750000.00	Tersedia
545	K0545	VIP	1000000.00	Disewa
546	K0546	Exclusive	1500000.00	Tersedia
547	K0547	Reguler	750000.00	Disewa
548	K0548	VIP	1000000.00	Tersedia
549	K0549	Exclusive	1500000.00	Disewa
550	K0550	Reguler	750000.00	Tersedia
551	K0551	VIP	1000000.00	Disewa
552	K0552	Exclusive	1500000.00	Tersedia
553	K0553	Reguler	750000.00	Disewa
554	K0554	VIP	1000000.00	Tersedia
555	K0555	Exclusive	1500000.00	Disewa
556	K0556	Reguler	750000.00	Tersedia
557	K0557	VIP	1000000.00	Disewa
558	K0558	Exclusive	1500000.00	Tersedia
559	K0559	Reguler	750000.00	Disewa
560	K0560	VIP	1000000.00	Tersedia
561	K0561	Exclusive	1500000.00	Disewa
562	K0562	Reguler	750000.00	Tersedia
563	K0563	VIP	1000000.00	Disewa
564	K0564	Exclusive	1500000.00	Tersedia
565	K0565	Reguler	750000.00	Disewa
566	K0566	VIP	1000000.00	Tersedia
567	K0567	Exclusive	1500000.00	Disewa
568	K0568	Reguler	750000.00	Tersedia
569	K0569	VIP	1000000.00	Disewa
570	K0570	Exclusive	1500000.00	Tersedia
571	K0571	Reguler	750000.00	Disewa
572	K0572	VIP	1000000.00	Tersedia
573	K0573	Exclusive	1500000.00	Disewa
574	K0574	Reguler	750000.00	Tersedia
575	K0575	VIP	1000000.00	Disewa
576	K0576	Exclusive	1500000.00	Tersedia
577	K0577	Reguler	750000.00	Disewa
578	K0578	VIP	1000000.00	Tersedia
579	K0579	Exclusive	1500000.00	Disewa
580	K0580	Reguler	750000.00	Tersedia
581	K0581	VIP	1000000.00	Disewa
582	K0582	Exclusive	1500000.00	Tersedia
583	K0583	Reguler	750000.00	Disewa
584	K0584	VIP	1000000.00	Tersedia
585	K0585	Exclusive	1500000.00	Disewa
586	K0586	Reguler	750000.00	Tersedia
587	K0587	VIP	1000000.00	Disewa
588	K0588	Exclusive	1500000.00	Tersedia
589	K0589	Reguler	750000.00	Disewa
590	K0590	VIP	1000000.00	Tersedia
591	K0591	Exclusive	1500000.00	Disewa
592	K0592	Reguler	750000.00	Tersedia
593	K0593	VIP	1000000.00	Disewa
594	K0594	Exclusive	1500000.00	Tersedia
595	K0595	Reguler	750000.00	Disewa
596	K0596	VIP	1000000.00	Tersedia
597	K0597	Exclusive	1500000.00	Disewa
598	K0598	Reguler	750000.00	Tersedia
599	K0599	VIP	1000000.00	Disewa
600	K0600	Exclusive	1500000.00	Tersedia
601	K0601	Reguler	750000.00	Disewa
602	K0602	VIP	1000000.00	Tersedia
603	K0603	Exclusive	1500000.00	Disewa
604	K0604	Reguler	750000.00	Tersedia
605	K0605	VIP	1000000.00	Disewa
606	K0606	Exclusive	1500000.00	Tersedia
607	K0607	Reguler	750000.00	Disewa
608	K0608	VIP	1000000.00	Tersedia
609	K0609	Exclusive	1500000.00	Disewa
610	K0610	Reguler	750000.00	Tersedia
611	K0611	VIP	1000000.00	Disewa
612	K0612	Exclusive	1500000.00	Tersedia
613	K0613	Reguler	750000.00	Disewa
614	K0614	VIP	1000000.00	Tersedia
615	K0615	Exclusive	1500000.00	Disewa
616	K0616	Reguler	750000.00	Tersedia
617	K0617	VIP	1000000.00	Disewa
618	K0618	Exclusive	1500000.00	Tersedia
619	K0619	Reguler	750000.00	Disewa
620	K0620	VIP	1000000.00	Tersedia
621	K0621	Exclusive	1500000.00	Disewa
622	K0622	Reguler	750000.00	Tersedia
623	K0623	VIP	1000000.00	Disewa
624	K0624	Exclusive	1500000.00	Tersedia
625	K0625	Reguler	750000.00	Disewa
626	K0626	VIP	1000000.00	Tersedia
627	K0627	Exclusive	1500000.00	Disewa
628	K0628	Reguler	750000.00	Tersedia
629	K0629	VIP	1000000.00	Disewa
630	K0630	Exclusive	1500000.00	Tersedia
631	K0631	Reguler	750000.00	Disewa
632	K0632	VIP	1000000.00	Tersedia
633	K0633	Exclusive	1500000.00	Disewa
634	K0634	Reguler	750000.00	Tersedia
635	K0635	VIP	1000000.00	Disewa
636	K0636	Exclusive	1500000.00	Tersedia
637	K0637	Reguler	750000.00	Disewa
638	K0638	VIP	1000000.00	Tersedia
639	K0639	Exclusive	1500000.00	Disewa
640	K0640	Reguler	750000.00	Tersedia
641	K0641	VIP	1000000.00	Disewa
642	K0642	Exclusive	1500000.00	Tersedia
643	K0643	Reguler	750000.00	Disewa
644	K0644	VIP	1000000.00	Tersedia
645	K0645	Exclusive	1500000.00	Disewa
646	K0646	Reguler	750000.00	Tersedia
647	K0647	VIP	1000000.00	Disewa
648	K0648	Exclusive	1500000.00	Tersedia
649	K0649	Reguler	750000.00	Disewa
650	K0650	VIP	1000000.00	Tersedia
651	K0651	Exclusive	1500000.00	Disewa
652	K0652	Reguler	750000.00	Tersedia
653	K0653	VIP	1000000.00	Disewa
654	K0654	Exclusive	1500000.00	Tersedia
655	K0655	Reguler	750000.00	Disewa
656	K0656	VIP	1000000.00	Tersedia
657	K0657	Exclusive	1500000.00	Disewa
658	K0658	Reguler	750000.00	Tersedia
659	K0659	VIP	1000000.00	Disewa
660	K0660	Exclusive	1500000.00	Tersedia
661	K0661	Reguler	750000.00	Disewa
662	K0662	VIP	1000000.00	Tersedia
663	K0663	Exclusive	1500000.00	Disewa
664	K0664	Reguler	750000.00	Tersedia
665	K0665	VIP	1000000.00	Disewa
666	K0666	Exclusive	1500000.00	Tersedia
667	K0667	Reguler	750000.00	Disewa
668	K0668	VIP	1000000.00	Tersedia
669	K0669	Exclusive	1500000.00	Disewa
670	K0670	Reguler	750000.00	Tersedia
671	K0671	VIP	1000000.00	Disewa
672	K0672	Exclusive	1500000.00	Tersedia
673	K0673	Reguler	750000.00	Disewa
674	K0674	VIP	1000000.00	Tersedia
675	K0675	Exclusive	1500000.00	Disewa
676	K0676	Reguler	750000.00	Tersedia
677	K0677	VIP	1000000.00	Disewa
678	K0678	Exclusive	1500000.00	Tersedia
679	K0679	Reguler	750000.00	Disewa
680	K0680	VIP	1000000.00	Tersedia
681	K0681	Exclusive	1500000.00	Disewa
682	K0682	Reguler	750000.00	Tersedia
683	K0683	VIP	1000000.00	Disewa
684	K0684	Exclusive	1500000.00	Tersedia
685	K0685	Reguler	750000.00	Disewa
686	K0686	VIP	1000000.00	Tersedia
687	K0687	Exclusive	1500000.00	Disewa
688	K0688	Reguler	750000.00	Tersedia
689	K0689	VIP	1000000.00	Disewa
690	K0690	Exclusive	1500000.00	Tersedia
691	K0691	Reguler	750000.00	Disewa
692	K0692	VIP	1000000.00	Tersedia
693	K0693	Exclusive	1500000.00	Disewa
694	K0694	Reguler	750000.00	Tersedia
695	K0695	VIP	1000000.00	Disewa
696	K0696	Exclusive	1500000.00	Tersedia
697	K0697	Reguler	750000.00	Disewa
698	K0698	VIP	1000000.00	Tersedia
699	K0699	Exclusive	1500000.00	Disewa
700	K0700	Reguler	750000.00	Tersedia
701	K0701	VIP	1000000.00	Disewa
702	K0702	Exclusive	1500000.00	Tersedia
703	K0703	Reguler	750000.00	Disewa
704	K0704	VIP	1000000.00	Tersedia
705	K0705	Exclusive	1500000.00	Disewa
706	K0706	Reguler	750000.00	Tersedia
707	K0707	VIP	1000000.00	Disewa
708	K0708	Exclusive	1500000.00	Tersedia
709	K0709	Reguler	750000.00	Disewa
710	K0710	VIP	1000000.00	Tersedia
711	K0711	Exclusive	1500000.00	Disewa
712	K0712	Reguler	750000.00	Tersedia
713	K0713	VIP	1000000.00	Disewa
714	K0714	Exclusive	1500000.00	Tersedia
715	K0715	Reguler	750000.00	Disewa
716	K0716	VIP	1000000.00	Tersedia
717	K0717	Exclusive	1500000.00	Disewa
718	K0718	Reguler	750000.00	Tersedia
719	K0719	VIP	1000000.00	Disewa
720	K0720	Exclusive	1500000.00	Tersedia
721	K0721	Reguler	750000.00	Disewa
722	K0722	VIP	1000000.00	Tersedia
723	K0723	Exclusive	1500000.00	Disewa
724	K0724	Reguler	750000.00	Tersedia
725	K0725	VIP	1000000.00	Disewa
726	K0726	Exclusive	1500000.00	Tersedia
727	K0727	Reguler	750000.00	Disewa
728	K0728	VIP	1000000.00	Tersedia
729	K0729	Exclusive	1500000.00	Disewa
730	K0730	Reguler	750000.00	Tersedia
731	K0731	VIP	1000000.00	Disewa
732	K0732	Exclusive	1500000.00	Tersedia
733	K0733	Reguler	750000.00	Disewa
734	K0734	VIP	1000000.00	Tersedia
735	K0735	Exclusive	1500000.00	Disewa
736	K0736	Reguler	750000.00	Tersedia
737	K0737	VIP	1000000.00	Disewa
738	K0738	Exclusive	1500000.00	Tersedia
739	K0739	Reguler	750000.00	Disewa
740	K0740	VIP	1000000.00	Tersedia
741	K0741	Exclusive	1500000.00	Disewa
742	K0742	Reguler	750000.00	Tersedia
743	K0743	VIP	1000000.00	Disewa
744	K0744	Exclusive	1500000.00	Tersedia
745	K0745	Reguler	750000.00	Disewa
746	K0746	VIP	1000000.00	Tersedia
747	K0747	Exclusive	1500000.00	Disewa
748	K0748	Reguler	750000.00	Tersedia
749	K0749	VIP	1000000.00	Disewa
750	K0750	Exclusive	1500000.00	Tersedia
751	K0751	Reguler	750000.00	Disewa
752	K0752	VIP	1000000.00	Tersedia
753	K0753	Exclusive	1500000.00	Disewa
754	K0754	Reguler	750000.00	Tersedia
755	K0755	VIP	1000000.00	Disewa
756	K0756	Exclusive	1500000.00	Tersedia
757	K0757	Reguler	750000.00	Disewa
758	K0758	VIP	1000000.00	Tersedia
759	K0759	Exclusive	1500000.00	Disewa
760	K0760	Reguler	750000.00	Tersedia
761	K0761	VIP	1000000.00	Disewa
762	K0762	Exclusive	1500000.00	Tersedia
763	K0763	Reguler	750000.00	Disewa
764	K0764	VIP	1000000.00	Tersedia
765	K0765	Exclusive	1500000.00	Disewa
766	K0766	Reguler	750000.00	Tersedia
767	K0767	VIP	1000000.00	Disewa
768	K0768	Exclusive	1500000.00	Tersedia
769	K0769	Reguler	750000.00	Disewa
770	K0770	VIP	1000000.00	Tersedia
771	K0771	Exclusive	1500000.00	Disewa
772	K0772	Reguler	750000.00	Tersedia
773	K0773	VIP	1000000.00	Disewa
774	K0774	Exclusive	1500000.00	Tersedia
775	K0775	Reguler	750000.00	Disewa
776	K0776	VIP	1000000.00	Tersedia
777	K0777	Exclusive	1500000.00	Disewa
778	K0778	Reguler	750000.00	Tersedia
779	K0779	VIP	1000000.00	Disewa
780	K0780	Exclusive	1500000.00	Tersedia
781	K0781	Reguler	750000.00	Disewa
782	K0782	VIP	1000000.00	Tersedia
783	K0783	Exclusive	1500000.00	Disewa
784	K0784	Reguler	750000.00	Tersedia
785	K0785	VIP	1000000.00	Disewa
786	K0786	Exclusive	1500000.00	Tersedia
787	K0787	Reguler	750000.00	Disewa
788	K0788	VIP	1000000.00	Tersedia
789	K0789	Exclusive	1500000.00	Disewa
790	K0790	Reguler	750000.00	Tersedia
791	K0791	VIP	1000000.00	Disewa
792	K0792	Exclusive	1500000.00	Tersedia
793	K0793	Reguler	750000.00	Disewa
794	K0794	VIP	1000000.00	Tersedia
795	K0795	Exclusive	1500000.00	Disewa
796	K0796	Reguler	750000.00	Tersedia
797	K0797	VIP	1000000.00	Disewa
798	K0798	Exclusive	1500000.00	Tersedia
799	K0799	Reguler	750000.00	Disewa
800	K0800	VIP	1000000.00	Tersedia
801	K0801	Exclusive	1500000.00	Disewa
802	K0802	Reguler	750000.00	Tersedia
803	K0803	VIP	1000000.00	Disewa
804	K0804	Exclusive	1500000.00	Tersedia
805	K0805	Reguler	750000.00	Disewa
806	K0806	VIP	1000000.00	Tersedia
807	K0807	Exclusive	1500000.00	Disewa
808	K0808	Reguler	750000.00	Tersedia
809	K0809	VIP	1000000.00	Disewa
810	K0810	Exclusive	1500000.00	Tersedia
811	K0811	Reguler	750000.00	Disewa
812	K0812	VIP	1000000.00	Tersedia
813	K0813	Exclusive	1500000.00	Disewa
814	K0814	Reguler	750000.00	Tersedia
815	K0815	VIP	1000000.00	Disewa
816	K0816	Exclusive	1500000.00	Tersedia
817	K0817	Reguler	750000.00	Disewa
818	K0818	VIP	1000000.00	Tersedia
819	K0819	Exclusive	1500000.00	Disewa
820	K0820	Reguler	750000.00	Tersedia
821	K0821	VIP	1000000.00	Disewa
822	K0822	Exclusive	1500000.00	Tersedia
823	K0823	Reguler	750000.00	Disewa
824	K0824	VIP	1000000.00	Tersedia
825	K0825	Exclusive	1500000.00	Disewa
826	K0826	Reguler	750000.00	Tersedia
827	K0827	VIP	1000000.00	Disewa
828	K0828	Exclusive	1500000.00	Tersedia
829	K0829	Reguler	750000.00	Disewa
830	K0830	VIP	1000000.00	Tersedia
831	K0831	Exclusive	1500000.00	Disewa
832	K0832	Reguler	750000.00	Tersedia
833	K0833	VIP	1000000.00	Disewa
834	K0834	Exclusive	1500000.00	Tersedia
835	K0835	Reguler	750000.00	Disewa
836	K0836	VIP	1000000.00	Tersedia
837	K0837	Exclusive	1500000.00	Disewa
838	K0838	Reguler	750000.00	Tersedia
839	K0839	VIP	1000000.00	Disewa
840	K0840	Exclusive	1500000.00	Tersedia
841	K0841	Reguler	750000.00	Disewa
842	K0842	VIP	1000000.00	Tersedia
843	K0843	Exclusive	1500000.00	Disewa
844	K0844	Reguler	750000.00	Tersedia
845	K0845	VIP	1000000.00	Disewa
846	K0846	Exclusive	1500000.00	Tersedia
847	K0847	Reguler	750000.00	Disewa
848	K0848	VIP	1000000.00	Tersedia
849	K0849	Exclusive	1500000.00	Disewa
850	K0850	Reguler	750000.00	Tersedia
851	K0851	VIP	1000000.00	Disewa
852	K0852	Exclusive	1500000.00	Tersedia
853	K0853	Reguler	750000.00	Disewa
854	K0854	VIP	1000000.00	Tersedia
855	K0855	Exclusive	1500000.00	Disewa
856	K0856	Reguler	750000.00	Tersedia
857	K0857	VIP	1000000.00	Disewa
858	K0858	Exclusive	1500000.00	Tersedia
859	K0859	Reguler	750000.00	Disewa
860	K0860	VIP	1000000.00	Tersedia
861	K0861	Exclusive	1500000.00	Disewa
862	K0862	Reguler	750000.00	Tersedia
863	K0863	VIP	1000000.00	Disewa
864	K0864	Exclusive	1500000.00	Tersedia
865	K0865	Reguler	750000.00	Disewa
866	K0866	VIP	1000000.00	Tersedia
867	K0867	Exclusive	1500000.00	Disewa
868	K0868	Reguler	750000.00	Tersedia
869	K0869	VIP	1000000.00	Disewa
870	K0870	Exclusive	1500000.00	Tersedia
871	K0871	Reguler	750000.00	Disewa
872	K0872	VIP	1000000.00	Tersedia
873	K0873	Exclusive	1500000.00	Disewa
874	K0874	Reguler	750000.00	Tersedia
875	K0875	VIP	1000000.00	Disewa
876	K0876	Exclusive	1500000.00	Tersedia
877	K0877	Reguler	750000.00	Disewa
878	K0878	VIP	1000000.00	Tersedia
879	K0879	Exclusive	1500000.00	Disewa
880	K0880	Reguler	750000.00	Tersedia
881	K0881	VIP	1000000.00	Disewa
882	K0882	Exclusive	1500000.00	Tersedia
883	K0883	Reguler	750000.00	Disewa
884	K0884	VIP	1000000.00	Tersedia
885	K0885	Exclusive	1500000.00	Disewa
886	K0886	Reguler	750000.00	Tersedia
887	K0887	VIP	1000000.00	Disewa
888	K0888	Exclusive	1500000.00	Tersedia
889	K0889	Reguler	750000.00	Disewa
890	K0890	VIP	1000000.00	Tersedia
891	K0891	Exclusive	1500000.00	Disewa
892	K0892	Reguler	750000.00	Tersedia
893	K0893	VIP	1000000.00	Disewa
894	K0894	Exclusive	1500000.00	Tersedia
895	K0895	Reguler	750000.00	Disewa
896	K0896	VIP	1000000.00	Tersedia
897	K0897	Exclusive	1500000.00	Disewa
898	K0898	Reguler	750000.00	Tersedia
899	K0899	VIP	1000000.00	Disewa
900	K0900	Exclusive	1500000.00	Tersedia
901	K0901	Reguler	750000.00	Disewa
902	K0902	VIP	1000000.00	Tersedia
903	K0903	Exclusive	1500000.00	Disewa
904	K0904	Reguler	750000.00	Tersedia
905	K0905	VIP	1000000.00	Disewa
906	K0906	Exclusive	1500000.00	Tersedia
907	K0907	Reguler	750000.00	Disewa
908	K0908	VIP	1000000.00	Tersedia
909	K0909	Exclusive	1500000.00	Disewa
910	K0910	Reguler	750000.00	Tersedia
911	K0911	VIP	1000000.00	Disewa
912	K0912	Exclusive	1500000.00	Tersedia
913	K0913	Reguler	750000.00	Disewa
914	K0914	VIP	1000000.00	Tersedia
915	K0915	Exclusive	1500000.00	Disewa
916	K0916	Reguler	750000.00	Tersedia
917	K0917	VIP	1000000.00	Disewa
918	K0918	Exclusive	1500000.00	Tersedia
919	K0919	Reguler	750000.00	Disewa
920	K0920	VIP	1000000.00	Tersedia
921	K0921	Exclusive	1500000.00	Disewa
922	K0922	Reguler	750000.00	Tersedia
923	K0923	VIP	1000000.00	Disewa
924	K0924	Exclusive	1500000.00	Tersedia
925	K0925	Reguler	750000.00	Disewa
926	K0926	VIP	1000000.00	Tersedia
927	K0927	Exclusive	1500000.00	Disewa
928	K0928	Reguler	750000.00	Tersedia
929	K0929	VIP	1000000.00	Disewa
930	K0930	Exclusive	1500000.00	Tersedia
931	K0931	Reguler	750000.00	Disewa
932	K0932	VIP	1000000.00	Tersedia
933	K0933	Exclusive	1500000.00	Disewa
934	K0934	Reguler	750000.00	Tersedia
935	K0935	VIP	1000000.00	Disewa
936	K0936	Exclusive	1500000.00	Tersedia
937	K0937	Reguler	750000.00	Disewa
938	K0938	VIP	1000000.00	Tersedia
939	K0939	Exclusive	1500000.00	Disewa
940	K0940	Reguler	750000.00	Tersedia
941	K0941	VIP	1000000.00	Disewa
942	K0942	Exclusive	1500000.00	Tersedia
943	K0943	Reguler	750000.00	Disewa
944	K0944	VIP	1000000.00	Tersedia
945	K0945	Exclusive	1500000.00	Disewa
946	K0946	Reguler	750000.00	Tersedia
947	K0947	VIP	1000000.00	Disewa
948	K0948	Exclusive	1500000.00	Tersedia
949	K0949	Reguler	750000.00	Disewa
950	K0950	VIP	1000000.00	Tersedia
951	K0951	Exclusive	1500000.00	Disewa
952	K0952	Reguler	750000.00	Tersedia
953	K0953	VIP	1000000.00	Disewa
954	K0954	Exclusive	1500000.00	Tersedia
955	K0955	Reguler	750000.00	Disewa
956	K0956	VIP	1000000.00	Tersedia
957	K0957	Exclusive	1500000.00	Disewa
958	K0958	Reguler	750000.00	Tersedia
959	K0959	VIP	1000000.00	Disewa
960	K0960	Exclusive	1500000.00	Tersedia
961	K0961	Reguler	750000.00	Disewa
962	K0962	VIP	1000000.00	Tersedia
963	K0963	Exclusive	1500000.00	Disewa
964	K0964	Reguler	750000.00	Tersedia
965	K0965	VIP	1000000.00	Disewa
966	K0966	Exclusive	1500000.00	Tersedia
967	K0967	Reguler	750000.00	Disewa
968	K0968	VIP	1000000.00	Tersedia
969	K0969	Exclusive	1500000.00	Disewa
970	K0970	Reguler	750000.00	Tersedia
971	K0971	VIP	1000000.00	Disewa
972	K0972	Exclusive	1500000.00	Tersedia
973	K0973	Reguler	750000.00	Disewa
974	K0974	VIP	1000000.00	Tersedia
975	K0975	Exclusive	1500000.00	Disewa
976	K0976	Reguler	750000.00	Tersedia
977	K0977	VIP	1000000.00	Disewa
978	K0978	Exclusive	1500000.00	Tersedia
979	K0979	Reguler	750000.00	Disewa
980	K0980	VIP	1000000.00	Tersedia
981	K0981	Exclusive	1500000.00	Disewa
982	K0982	Reguler	750000.00	Tersedia
983	K0983	VIP	1000000.00	Disewa
984	K0984	Exclusive	1500000.00	Tersedia
985	K0985	Reguler	750000.00	Disewa
986	K0986	VIP	1000000.00	Tersedia
987	K0987	Exclusive	1500000.00	Disewa
988	K0988	Reguler	750000.00	Tersedia
989	K0989	VIP	1000000.00	Disewa
990	K0990	Exclusive	1500000.00	Tersedia
991	K0991	Reguler	750000.00	Disewa
992	K0992	VIP	1000000.00	Tersedia
993	K0993	Exclusive	1500000.00	Disewa
994	K0994	Reguler	750000.00	Tersedia
995	K0995	VIP	1000000.00	Disewa
996	K0996	Exclusive	1500000.00	Tersedia
997	K0997	Reguler	750000.00	Disewa
998	K0998	VIP	1000000.00	Tersedia
999	K0999	Exclusive	1500000.00	Disewa
1000	K1000	Reguler	750000.00	Tersedia
\.


--
-- TOC entry 4925 (class 0 OID 17017)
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
8	Debit Card	BCA	Pembayaran via kartu debit BCA
9	Transfer	BRI	Rekening 555666777 a.n Bu Endang
10	Cash	-	Pembayaran dilakukan langsung oleh penyewa
\.


--
-- TOC entry 4919 (class 0 OID 16982)
-- Dependencies: 218
-- Data for Name: penyewa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.penyewa (id_penyewa, nama_penyewa, no_hp, alamat) FROM stdin;
1	Penyewa 1	0812000001	Jl. Kost Bu Endang No. 1
2	Penyewa 2	0812000002	Jl. Kost Bu Endang No. 2
3	Penyewa 3	0812000003	Jl. Kost Bu Endang No. 3
4	Penyewa 4	0812000004	Jl. Kost Bu Endang No. 4
5	Penyewa 5	0812000005	Jl. Kost Bu Endang No. 5
6	Penyewa 6	0812000006	Jl. Kost Bu Endang No. 6
7	Penyewa 7	0812000007	Jl. Kost Bu Endang No. 7
8	Penyewa 8	0812000008	Jl. Kost Bu Endang No. 8
9	Penyewa 9	0812000009	Jl. Kost Bu Endang No. 9
10	Penyewa 10	0812000010	Jl. Kost Bu Endang No. 10
11	Penyewa 11	0812000011	Jl. Kost Bu Endang No. 11
12	Penyewa 12	0812000012	Jl. Kost Bu Endang No. 12
13	Penyewa 13	0812000013	Jl. Kost Bu Endang No. 13
14	Penyewa 14	0812000014	Jl. Kost Bu Endang No. 14
15	Penyewa 15	0812000015	Jl. Kost Bu Endang No. 15
16	Penyewa 16	0812000016	Jl. Kost Bu Endang No. 16
17	Penyewa 17	0812000017	Jl. Kost Bu Endang No. 17
18	Penyewa 18	0812000018	Jl. Kost Bu Endang No. 18
19	Penyewa 19	0812000019	Jl. Kost Bu Endang No. 19
20	Penyewa 20	0812000020	Jl. Kost Bu Endang No. 20
21	Penyewa 21	0812000021	Jl. Kost Bu Endang No. 21
22	Penyewa 22	0812000022	Jl. Kost Bu Endang No. 22
23	Penyewa 23	0812000023	Jl. Kost Bu Endang No. 23
24	Penyewa 24	0812000024	Jl. Kost Bu Endang No. 24
25	Penyewa 25	0812000025	Jl. Kost Bu Endang No. 25
26	Penyewa 26	0812000026	Jl. Kost Bu Endang No. 26
27	Penyewa 27	0812000027	Jl. Kost Bu Endang No. 27
28	Penyewa 28	0812000028	Jl. Kost Bu Endang No. 28
29	Penyewa 29	0812000029	Jl. Kost Bu Endang No. 29
30	Penyewa 30	0812000030	Jl. Kost Bu Endang No. 30
31	Penyewa 31	0812000031	Jl. Kost Bu Endang No. 31
32	Penyewa 32	0812000032	Jl. Kost Bu Endang No. 32
33	Penyewa 33	0812000033	Jl. Kost Bu Endang No. 33
34	Penyewa 34	0812000034	Jl. Kost Bu Endang No. 34
35	Penyewa 35	0812000035	Jl. Kost Bu Endang No. 35
36	Penyewa 36	0812000036	Jl. Kost Bu Endang No. 36
37	Penyewa 37	0812000037	Jl. Kost Bu Endang No. 37
38	Penyewa 38	0812000038	Jl. Kost Bu Endang No. 38
39	Penyewa 39	0812000039	Jl. Kost Bu Endang No. 39
40	Penyewa 40	0812000040	Jl. Kost Bu Endang No. 40
41	Penyewa 41	0812000041	Jl. Kost Bu Endang No. 41
42	Penyewa 42	0812000042	Jl. Kost Bu Endang No. 42
43	Penyewa 43	0812000043	Jl. Kost Bu Endang No. 43
44	Penyewa 44	0812000044	Jl. Kost Bu Endang No. 44
45	Penyewa 45	0812000045	Jl. Kost Bu Endang No. 45
46	Penyewa 46	0812000046	Jl. Kost Bu Endang No. 46
47	Penyewa 47	0812000047	Jl. Kost Bu Endang No. 47
48	Penyewa 48	0812000048	Jl. Kost Bu Endang No. 48
49	Penyewa 49	0812000049	Jl. Kost Bu Endang No. 49
50	Penyewa 50	0812000050	Jl. Kost Bu Endang No. 50
51	Penyewa 51	0812000051	Jl. Kost Bu Endang No. 51
52	Penyewa 52	0812000052	Jl. Kost Bu Endang No. 52
53	Penyewa 53	0812000053	Jl. Kost Bu Endang No. 53
54	Penyewa 54	0812000054	Jl. Kost Bu Endang No. 54
55	Penyewa 55	0812000055	Jl. Kost Bu Endang No. 55
56	Penyewa 56	0812000056	Jl. Kost Bu Endang No. 56
57	Penyewa 57	0812000057	Jl. Kost Bu Endang No. 57
58	Penyewa 58	0812000058	Jl. Kost Bu Endang No. 58
59	Penyewa 59	0812000059	Jl. Kost Bu Endang No. 59
60	Penyewa 60	0812000060	Jl. Kost Bu Endang No. 60
61	Penyewa 61	0812000061	Jl. Kost Bu Endang No. 61
62	Penyewa 62	0812000062	Jl. Kost Bu Endang No. 62
63	Penyewa 63	0812000063	Jl. Kost Bu Endang No. 63
64	Penyewa 64	0812000064	Jl. Kost Bu Endang No. 64
65	Penyewa 65	0812000065	Jl. Kost Bu Endang No. 65
66	Penyewa 66	0812000066	Jl. Kost Bu Endang No. 66
67	Penyewa 67	0812000067	Jl. Kost Bu Endang No. 67
68	Penyewa 68	0812000068	Jl. Kost Bu Endang No. 68
69	Penyewa 69	0812000069	Jl. Kost Bu Endang No. 69
70	Penyewa 70	0812000070	Jl. Kost Bu Endang No. 70
71	Penyewa 71	0812000071	Jl. Kost Bu Endang No. 71
72	Penyewa 72	0812000072	Jl. Kost Bu Endang No. 72
73	Penyewa 73	0812000073	Jl. Kost Bu Endang No. 73
74	Penyewa 74	0812000074	Jl. Kost Bu Endang No. 74
75	Penyewa 75	0812000075	Jl. Kost Bu Endang No. 75
76	Penyewa 76	0812000076	Jl. Kost Bu Endang No. 76
77	Penyewa 77	0812000077	Jl. Kost Bu Endang No. 77
78	Penyewa 78	0812000078	Jl. Kost Bu Endang No. 78
79	Penyewa 79	0812000079	Jl. Kost Bu Endang No. 79
80	Penyewa 80	0812000080	Jl. Kost Bu Endang No. 80
81	Penyewa 81	0812000081	Jl. Kost Bu Endang No. 81
82	Penyewa 82	0812000082	Jl. Kost Bu Endang No. 82
83	Penyewa 83	0812000083	Jl. Kost Bu Endang No. 83
84	Penyewa 84	0812000084	Jl. Kost Bu Endang No. 84
85	Penyewa 85	0812000085	Jl. Kost Bu Endang No. 85
86	Penyewa 86	0812000086	Jl. Kost Bu Endang No. 86
87	Penyewa 87	0812000087	Jl. Kost Bu Endang No. 87
88	Penyewa 88	0812000088	Jl. Kost Bu Endang No. 88
89	Penyewa 89	0812000089	Jl. Kost Bu Endang No. 89
90	Penyewa 90	0812000090	Jl. Kost Bu Endang No. 90
91	Penyewa 91	0812000091	Jl. Kost Bu Endang No. 91
92	Penyewa 92	0812000092	Jl. Kost Bu Endang No. 92
93	Penyewa 93	0812000093	Jl. Kost Bu Endang No. 93
94	Penyewa 94	0812000094	Jl. Kost Bu Endang No. 94
95	Penyewa 95	0812000095	Jl. Kost Bu Endang No. 95
96	Penyewa 96	0812000096	Jl. Kost Bu Endang No. 96
97	Penyewa 97	0812000097	Jl. Kost Bu Endang No. 97
98	Penyewa 98	0812000098	Jl. Kost Bu Endang No. 98
99	Penyewa 99	0812000099	Jl. Kost Bu Endang No. 99
100	Penyewa 100	0812000100	Jl. Kost Bu Endang No. 100
101	Penyewa 101	0812000101	Jl. Kost Bu Endang No. 101
102	Penyewa 102	0812000102	Jl. Kost Bu Endang No. 102
103	Penyewa 103	0812000103	Jl. Kost Bu Endang No. 103
104	Penyewa 104	0812000104	Jl. Kost Bu Endang No. 104
105	Penyewa 105	0812000105	Jl. Kost Bu Endang No. 105
106	Penyewa 106	0812000106	Jl. Kost Bu Endang No. 106
107	Penyewa 107	0812000107	Jl. Kost Bu Endang No. 107
108	Penyewa 108	0812000108	Jl. Kost Bu Endang No. 108
109	Penyewa 109	0812000109	Jl. Kost Bu Endang No. 109
110	Penyewa 110	0812000110	Jl. Kost Bu Endang No. 110
111	Penyewa 111	0812000111	Jl. Kost Bu Endang No. 111
112	Penyewa 112	0812000112	Jl. Kost Bu Endang No. 112
113	Penyewa 113	0812000113	Jl. Kost Bu Endang No. 113
114	Penyewa 114	0812000114	Jl. Kost Bu Endang No. 114
115	Penyewa 115	0812000115	Jl. Kost Bu Endang No. 115
116	Penyewa 116	0812000116	Jl. Kost Bu Endang No. 116
117	Penyewa 117	0812000117	Jl. Kost Bu Endang No. 117
118	Penyewa 118	0812000118	Jl. Kost Bu Endang No. 118
119	Penyewa 119	0812000119	Jl. Kost Bu Endang No. 119
120	Penyewa 120	0812000120	Jl. Kost Bu Endang No. 120
121	Penyewa 121	0812000121	Jl. Kost Bu Endang No. 121
122	Penyewa 122	0812000122	Jl. Kost Bu Endang No. 122
123	Penyewa 123	0812000123	Jl. Kost Bu Endang No. 123
124	Penyewa 124	0812000124	Jl. Kost Bu Endang No. 124
125	Penyewa 125	0812000125	Jl. Kost Bu Endang No. 125
126	Penyewa 126	0812000126	Jl. Kost Bu Endang No. 126
127	Penyewa 127	0812000127	Jl. Kost Bu Endang No. 127
128	Penyewa 128	0812000128	Jl. Kost Bu Endang No. 128
129	Penyewa 129	0812000129	Jl. Kost Bu Endang No. 129
130	Penyewa 130	0812000130	Jl. Kost Bu Endang No. 130
131	Penyewa 131	0812000131	Jl. Kost Bu Endang No. 131
132	Penyewa 132	0812000132	Jl. Kost Bu Endang No. 132
133	Penyewa 133	0812000133	Jl. Kost Bu Endang No. 133
134	Penyewa 134	0812000134	Jl. Kost Bu Endang No. 134
135	Penyewa 135	0812000135	Jl. Kost Bu Endang No. 135
136	Penyewa 136	0812000136	Jl. Kost Bu Endang No. 136
137	Penyewa 137	0812000137	Jl. Kost Bu Endang No. 137
138	Penyewa 138	0812000138	Jl. Kost Bu Endang No. 138
139	Penyewa 139	0812000139	Jl. Kost Bu Endang No. 139
140	Penyewa 140	0812000140	Jl. Kost Bu Endang No. 140
141	Penyewa 141	0812000141	Jl. Kost Bu Endang No. 141
142	Penyewa 142	0812000142	Jl. Kost Bu Endang No. 142
143	Penyewa 143	0812000143	Jl. Kost Bu Endang No. 143
144	Penyewa 144	0812000144	Jl. Kost Bu Endang No. 144
145	Penyewa 145	0812000145	Jl. Kost Bu Endang No. 145
146	Penyewa 146	0812000146	Jl. Kost Bu Endang No. 146
147	Penyewa 147	0812000147	Jl. Kost Bu Endang No. 147
148	Penyewa 148	0812000148	Jl. Kost Bu Endang No. 148
149	Penyewa 149	0812000149	Jl. Kost Bu Endang No. 149
150	Penyewa 150	0812000150	Jl. Kost Bu Endang No. 150
151	Penyewa 151	0812000151	Jl. Kost Bu Endang No. 151
152	Penyewa 152	0812000152	Jl. Kost Bu Endang No. 152
153	Penyewa 153	0812000153	Jl. Kost Bu Endang No. 153
154	Penyewa 154	0812000154	Jl. Kost Bu Endang No. 154
155	Penyewa 155	0812000155	Jl. Kost Bu Endang No. 155
156	Penyewa 156	0812000156	Jl. Kost Bu Endang No. 156
157	Penyewa 157	0812000157	Jl. Kost Bu Endang No. 157
158	Penyewa 158	0812000158	Jl. Kost Bu Endang No. 158
159	Penyewa 159	0812000159	Jl. Kost Bu Endang No. 159
160	Penyewa 160	0812000160	Jl. Kost Bu Endang No. 160
161	Penyewa 161	0812000161	Jl. Kost Bu Endang No. 161
162	Penyewa 162	0812000162	Jl. Kost Bu Endang No. 162
163	Penyewa 163	0812000163	Jl. Kost Bu Endang No. 163
164	Penyewa 164	0812000164	Jl. Kost Bu Endang No. 164
165	Penyewa 165	0812000165	Jl. Kost Bu Endang No. 165
166	Penyewa 166	0812000166	Jl. Kost Bu Endang No. 166
167	Penyewa 167	0812000167	Jl. Kost Bu Endang No. 167
168	Penyewa 168	0812000168	Jl. Kost Bu Endang No. 168
169	Penyewa 169	0812000169	Jl. Kost Bu Endang No. 169
170	Penyewa 170	0812000170	Jl. Kost Bu Endang No. 170
171	Penyewa 171	0812000171	Jl. Kost Bu Endang No. 171
172	Penyewa 172	0812000172	Jl. Kost Bu Endang No. 172
173	Penyewa 173	0812000173	Jl. Kost Bu Endang No. 173
174	Penyewa 174	0812000174	Jl. Kost Bu Endang No. 174
175	Penyewa 175	0812000175	Jl. Kost Bu Endang No. 175
176	Penyewa 176	0812000176	Jl. Kost Bu Endang No. 176
177	Penyewa 177	0812000177	Jl. Kost Bu Endang No. 177
178	Penyewa 178	0812000178	Jl. Kost Bu Endang No. 178
179	Penyewa 179	0812000179	Jl. Kost Bu Endang No. 179
180	Penyewa 180	0812000180	Jl. Kost Bu Endang No. 180
181	Penyewa 181	0812000181	Jl. Kost Bu Endang No. 181
182	Penyewa 182	0812000182	Jl. Kost Bu Endang No. 182
183	Penyewa 183	0812000183	Jl. Kost Bu Endang No. 183
184	Penyewa 184	0812000184	Jl. Kost Bu Endang No. 184
185	Penyewa 185	0812000185	Jl. Kost Bu Endang No. 185
186	Penyewa 186	0812000186	Jl. Kost Bu Endang No. 186
187	Penyewa 187	0812000187	Jl. Kost Bu Endang No. 187
188	Penyewa 188	0812000188	Jl. Kost Bu Endang No. 188
189	Penyewa 189	0812000189	Jl. Kost Bu Endang No. 189
190	Penyewa 190	0812000190	Jl. Kost Bu Endang No. 190
191	Penyewa 191	0812000191	Jl. Kost Bu Endang No. 191
192	Penyewa 192	0812000192	Jl. Kost Bu Endang No. 192
193	Penyewa 193	0812000193	Jl. Kost Bu Endang No. 193
194	Penyewa 194	0812000194	Jl. Kost Bu Endang No. 194
195	Penyewa 195	0812000195	Jl. Kost Bu Endang No. 195
196	Penyewa 196	0812000196	Jl. Kost Bu Endang No. 196
197	Penyewa 197	0812000197	Jl. Kost Bu Endang No. 197
198	Penyewa 198	0812000198	Jl. Kost Bu Endang No. 198
199	Penyewa 199	0812000199	Jl. Kost Bu Endang No. 199
200	Penyewa 200	0812000200	Jl. Kost Bu Endang No. 200
201	Penyewa 201	0812000201	Jl. Kost Bu Endang No. 201
202	Penyewa 202	0812000202	Jl. Kost Bu Endang No. 202
203	Penyewa 203	0812000203	Jl. Kost Bu Endang No. 203
204	Penyewa 204	0812000204	Jl. Kost Bu Endang No. 204
205	Penyewa 205	0812000205	Jl. Kost Bu Endang No. 205
206	Penyewa 206	0812000206	Jl. Kost Bu Endang No. 206
207	Penyewa 207	0812000207	Jl. Kost Bu Endang No. 207
208	Penyewa 208	0812000208	Jl. Kost Bu Endang No. 208
209	Penyewa 209	0812000209	Jl. Kost Bu Endang No. 209
210	Penyewa 210	0812000210	Jl. Kost Bu Endang No. 210
211	Penyewa 211	0812000211	Jl. Kost Bu Endang No. 211
212	Penyewa 212	0812000212	Jl. Kost Bu Endang No. 212
213	Penyewa 213	0812000213	Jl. Kost Bu Endang No. 213
214	Penyewa 214	0812000214	Jl. Kost Bu Endang No. 214
215	Penyewa 215	0812000215	Jl. Kost Bu Endang No. 215
216	Penyewa 216	0812000216	Jl. Kost Bu Endang No. 216
217	Penyewa 217	0812000217	Jl. Kost Bu Endang No. 217
218	Penyewa 218	0812000218	Jl. Kost Bu Endang No. 218
219	Penyewa 219	0812000219	Jl. Kost Bu Endang No. 219
220	Penyewa 220	0812000220	Jl. Kost Bu Endang No. 220
221	Penyewa 221	0812000221	Jl. Kost Bu Endang No. 221
222	Penyewa 222	0812000222	Jl. Kost Bu Endang No. 222
223	Penyewa 223	0812000223	Jl. Kost Bu Endang No. 223
224	Penyewa 224	0812000224	Jl. Kost Bu Endang No. 224
225	Penyewa 225	0812000225	Jl. Kost Bu Endang No. 225
226	Penyewa 226	0812000226	Jl. Kost Bu Endang No. 226
227	Penyewa 227	0812000227	Jl. Kost Bu Endang No. 227
228	Penyewa 228	0812000228	Jl. Kost Bu Endang No. 228
229	Penyewa 229	0812000229	Jl. Kost Bu Endang No. 229
230	Penyewa 230	0812000230	Jl. Kost Bu Endang No. 230
231	Penyewa 231	0812000231	Jl. Kost Bu Endang No. 231
232	Penyewa 232	0812000232	Jl. Kost Bu Endang No. 232
233	Penyewa 233	0812000233	Jl. Kost Bu Endang No. 233
234	Penyewa 234	0812000234	Jl. Kost Bu Endang No. 234
235	Penyewa 235	0812000235	Jl. Kost Bu Endang No. 235
236	Penyewa 236	0812000236	Jl. Kost Bu Endang No. 236
237	Penyewa 237	0812000237	Jl. Kost Bu Endang No. 237
238	Penyewa 238	0812000238	Jl. Kost Bu Endang No. 238
239	Penyewa 239	0812000239	Jl. Kost Bu Endang No. 239
240	Penyewa 240	0812000240	Jl. Kost Bu Endang No. 240
241	Penyewa 241	0812000241	Jl. Kost Bu Endang No. 241
242	Penyewa 242	0812000242	Jl. Kost Bu Endang No. 242
243	Penyewa 243	0812000243	Jl. Kost Bu Endang No. 243
244	Penyewa 244	0812000244	Jl. Kost Bu Endang No. 244
245	Penyewa 245	0812000245	Jl. Kost Bu Endang No. 245
246	Penyewa 246	0812000246	Jl. Kost Bu Endang No. 246
247	Penyewa 247	0812000247	Jl. Kost Bu Endang No. 247
248	Penyewa 248	0812000248	Jl. Kost Bu Endang No. 248
249	Penyewa 249	0812000249	Jl. Kost Bu Endang No. 249
250	Penyewa 250	0812000250	Jl. Kost Bu Endang No. 250
251	Penyewa 251	0812000251	Jl. Kost Bu Endang No. 251
252	Penyewa 252	0812000252	Jl. Kost Bu Endang No. 252
253	Penyewa 253	0812000253	Jl. Kost Bu Endang No. 253
254	Penyewa 254	0812000254	Jl. Kost Bu Endang No. 254
255	Penyewa 255	0812000255	Jl. Kost Bu Endang No. 255
256	Penyewa 256	0812000256	Jl. Kost Bu Endang No. 256
257	Penyewa 257	0812000257	Jl. Kost Bu Endang No. 257
258	Penyewa 258	0812000258	Jl. Kost Bu Endang No. 258
259	Penyewa 259	0812000259	Jl. Kost Bu Endang No. 259
260	Penyewa 260	0812000260	Jl. Kost Bu Endang No. 260
261	Penyewa 261	0812000261	Jl. Kost Bu Endang No. 261
262	Penyewa 262	0812000262	Jl. Kost Bu Endang No. 262
263	Penyewa 263	0812000263	Jl. Kost Bu Endang No. 263
264	Penyewa 264	0812000264	Jl. Kost Bu Endang No. 264
265	Penyewa 265	0812000265	Jl. Kost Bu Endang No. 265
266	Penyewa 266	0812000266	Jl. Kost Bu Endang No. 266
267	Penyewa 267	0812000267	Jl. Kost Bu Endang No. 267
268	Penyewa 268	0812000268	Jl. Kost Bu Endang No. 268
269	Penyewa 269	0812000269	Jl. Kost Bu Endang No. 269
270	Penyewa 270	0812000270	Jl. Kost Bu Endang No. 270
271	Penyewa 271	0812000271	Jl. Kost Bu Endang No. 271
272	Penyewa 272	0812000272	Jl. Kost Bu Endang No. 272
273	Penyewa 273	0812000273	Jl. Kost Bu Endang No. 273
274	Penyewa 274	0812000274	Jl. Kost Bu Endang No. 274
275	Penyewa 275	0812000275	Jl. Kost Bu Endang No. 275
276	Penyewa 276	0812000276	Jl. Kost Bu Endang No. 276
277	Penyewa 277	0812000277	Jl. Kost Bu Endang No. 277
278	Penyewa 278	0812000278	Jl. Kost Bu Endang No. 278
279	Penyewa 279	0812000279	Jl. Kost Bu Endang No. 279
280	Penyewa 280	0812000280	Jl. Kost Bu Endang No. 280
281	Penyewa 281	0812000281	Jl. Kost Bu Endang No. 281
282	Penyewa 282	0812000282	Jl. Kost Bu Endang No. 282
283	Penyewa 283	0812000283	Jl. Kost Bu Endang No. 283
284	Penyewa 284	0812000284	Jl. Kost Bu Endang No. 284
285	Penyewa 285	0812000285	Jl. Kost Bu Endang No. 285
286	Penyewa 286	0812000286	Jl. Kost Bu Endang No. 286
287	Penyewa 287	0812000287	Jl. Kost Bu Endang No. 287
288	Penyewa 288	0812000288	Jl. Kost Bu Endang No. 288
289	Penyewa 289	0812000289	Jl. Kost Bu Endang No. 289
290	Penyewa 290	0812000290	Jl. Kost Bu Endang No. 290
291	Penyewa 291	0812000291	Jl. Kost Bu Endang No. 291
292	Penyewa 292	0812000292	Jl. Kost Bu Endang No. 292
293	Penyewa 293	0812000293	Jl. Kost Bu Endang No. 293
294	Penyewa 294	0812000294	Jl. Kost Bu Endang No. 294
295	Penyewa 295	0812000295	Jl. Kost Bu Endang No. 295
296	Penyewa 296	0812000296	Jl. Kost Bu Endang No. 296
297	Penyewa 297	0812000297	Jl. Kost Bu Endang No. 297
298	Penyewa 298	0812000298	Jl. Kost Bu Endang No. 298
299	Penyewa 299	0812000299	Jl. Kost Bu Endang No. 299
300	Penyewa 300	0812000300	Jl. Kost Bu Endang No. 300
301	Penyewa 301	0812000301	Jl. Kost Bu Endang No. 301
302	Penyewa 302	0812000302	Jl. Kost Bu Endang No. 302
303	Penyewa 303	0812000303	Jl. Kost Bu Endang No. 303
304	Penyewa 304	0812000304	Jl. Kost Bu Endang No. 304
305	Penyewa 305	0812000305	Jl. Kost Bu Endang No. 305
306	Penyewa 306	0812000306	Jl. Kost Bu Endang No. 306
307	Penyewa 307	0812000307	Jl. Kost Bu Endang No. 307
308	Penyewa 308	0812000308	Jl. Kost Bu Endang No. 308
309	Penyewa 309	0812000309	Jl. Kost Bu Endang No. 309
310	Penyewa 310	0812000310	Jl. Kost Bu Endang No. 310
311	Penyewa 311	0812000311	Jl. Kost Bu Endang No. 311
312	Penyewa 312	0812000312	Jl. Kost Bu Endang No. 312
313	Penyewa 313	0812000313	Jl. Kost Bu Endang No. 313
314	Penyewa 314	0812000314	Jl. Kost Bu Endang No. 314
315	Penyewa 315	0812000315	Jl. Kost Bu Endang No. 315
316	Penyewa 316	0812000316	Jl. Kost Bu Endang No. 316
317	Penyewa 317	0812000317	Jl. Kost Bu Endang No. 317
318	Penyewa 318	0812000318	Jl. Kost Bu Endang No. 318
319	Penyewa 319	0812000319	Jl. Kost Bu Endang No. 319
320	Penyewa 320	0812000320	Jl. Kost Bu Endang No. 320
321	Penyewa 321	0812000321	Jl. Kost Bu Endang No. 321
322	Penyewa 322	0812000322	Jl. Kost Bu Endang No. 322
323	Penyewa 323	0812000323	Jl. Kost Bu Endang No. 323
324	Penyewa 324	0812000324	Jl. Kost Bu Endang No. 324
325	Penyewa 325	0812000325	Jl. Kost Bu Endang No. 325
326	Penyewa 326	0812000326	Jl. Kost Bu Endang No. 326
327	Penyewa 327	0812000327	Jl. Kost Bu Endang No. 327
328	Penyewa 328	0812000328	Jl. Kost Bu Endang No. 328
329	Penyewa 329	0812000329	Jl. Kost Bu Endang No. 329
330	Penyewa 330	0812000330	Jl. Kost Bu Endang No. 330
331	Penyewa 331	0812000331	Jl. Kost Bu Endang No. 331
332	Penyewa 332	0812000332	Jl. Kost Bu Endang No. 332
333	Penyewa 333	0812000333	Jl. Kost Bu Endang No. 333
334	Penyewa 334	0812000334	Jl. Kost Bu Endang No. 334
335	Penyewa 335	0812000335	Jl. Kost Bu Endang No. 335
336	Penyewa 336	0812000336	Jl. Kost Bu Endang No. 336
337	Penyewa 337	0812000337	Jl. Kost Bu Endang No. 337
338	Penyewa 338	0812000338	Jl. Kost Bu Endang No. 338
339	Penyewa 339	0812000339	Jl. Kost Bu Endang No. 339
340	Penyewa 340	0812000340	Jl. Kost Bu Endang No. 340
341	Penyewa 341	0812000341	Jl. Kost Bu Endang No. 341
342	Penyewa 342	0812000342	Jl. Kost Bu Endang No. 342
343	Penyewa 343	0812000343	Jl. Kost Bu Endang No. 343
344	Penyewa 344	0812000344	Jl. Kost Bu Endang No. 344
345	Penyewa 345	0812000345	Jl. Kost Bu Endang No. 345
346	Penyewa 346	0812000346	Jl. Kost Bu Endang No. 346
347	Penyewa 347	0812000347	Jl. Kost Bu Endang No. 347
348	Penyewa 348	0812000348	Jl. Kost Bu Endang No. 348
349	Penyewa 349	0812000349	Jl. Kost Bu Endang No. 349
350	Penyewa 350	0812000350	Jl. Kost Bu Endang No. 350
351	Penyewa 351	0812000351	Jl. Kost Bu Endang No. 351
352	Penyewa 352	0812000352	Jl. Kost Bu Endang No. 352
353	Penyewa 353	0812000353	Jl. Kost Bu Endang No. 353
354	Penyewa 354	0812000354	Jl. Kost Bu Endang No. 354
355	Penyewa 355	0812000355	Jl. Kost Bu Endang No. 355
356	Penyewa 356	0812000356	Jl. Kost Bu Endang No. 356
357	Penyewa 357	0812000357	Jl. Kost Bu Endang No. 357
358	Penyewa 358	0812000358	Jl. Kost Bu Endang No. 358
359	Penyewa 359	0812000359	Jl. Kost Bu Endang No. 359
360	Penyewa 360	0812000360	Jl. Kost Bu Endang No. 360
361	Penyewa 361	0812000361	Jl. Kost Bu Endang No. 361
362	Penyewa 362	0812000362	Jl. Kost Bu Endang No. 362
363	Penyewa 363	0812000363	Jl. Kost Bu Endang No. 363
364	Penyewa 364	0812000364	Jl. Kost Bu Endang No. 364
365	Penyewa 365	0812000365	Jl. Kost Bu Endang No. 365
366	Penyewa 366	0812000366	Jl. Kost Bu Endang No. 366
367	Penyewa 367	0812000367	Jl. Kost Bu Endang No. 367
368	Penyewa 368	0812000368	Jl. Kost Bu Endang No. 368
369	Penyewa 369	0812000369	Jl. Kost Bu Endang No. 369
370	Penyewa 370	0812000370	Jl. Kost Bu Endang No. 370
371	Penyewa 371	0812000371	Jl. Kost Bu Endang No. 371
372	Penyewa 372	0812000372	Jl. Kost Bu Endang No. 372
373	Penyewa 373	0812000373	Jl. Kost Bu Endang No. 373
374	Penyewa 374	0812000374	Jl. Kost Bu Endang No. 374
375	Penyewa 375	0812000375	Jl. Kost Bu Endang No. 375
376	Penyewa 376	0812000376	Jl. Kost Bu Endang No. 376
377	Penyewa 377	0812000377	Jl. Kost Bu Endang No. 377
378	Penyewa 378	0812000378	Jl. Kost Bu Endang No. 378
379	Penyewa 379	0812000379	Jl. Kost Bu Endang No. 379
380	Penyewa 380	0812000380	Jl. Kost Bu Endang No. 380
381	Penyewa 381	0812000381	Jl. Kost Bu Endang No. 381
382	Penyewa 382	0812000382	Jl. Kost Bu Endang No. 382
383	Penyewa 383	0812000383	Jl. Kost Bu Endang No. 383
384	Penyewa 384	0812000384	Jl. Kost Bu Endang No. 384
385	Penyewa 385	0812000385	Jl. Kost Bu Endang No. 385
386	Penyewa 386	0812000386	Jl. Kost Bu Endang No. 386
387	Penyewa 387	0812000387	Jl. Kost Bu Endang No. 387
388	Penyewa 388	0812000388	Jl. Kost Bu Endang No. 388
389	Penyewa 389	0812000389	Jl. Kost Bu Endang No. 389
390	Penyewa 390	0812000390	Jl. Kost Bu Endang No. 390
391	Penyewa 391	0812000391	Jl. Kost Bu Endang No. 391
392	Penyewa 392	0812000392	Jl. Kost Bu Endang No. 392
393	Penyewa 393	0812000393	Jl. Kost Bu Endang No. 393
394	Penyewa 394	0812000394	Jl. Kost Bu Endang No. 394
395	Penyewa 395	0812000395	Jl. Kost Bu Endang No. 395
396	Penyewa 396	0812000396	Jl. Kost Bu Endang No. 396
397	Penyewa 397	0812000397	Jl. Kost Bu Endang No. 397
398	Penyewa 398	0812000398	Jl. Kost Bu Endang No. 398
399	Penyewa 399	0812000399	Jl. Kost Bu Endang No. 399
400	Penyewa 400	0812000400	Jl. Kost Bu Endang No. 400
401	Penyewa 401	0812000401	Jl. Kost Bu Endang No. 401
402	Penyewa 402	0812000402	Jl. Kost Bu Endang No. 402
403	Penyewa 403	0812000403	Jl. Kost Bu Endang No. 403
404	Penyewa 404	0812000404	Jl. Kost Bu Endang No. 404
405	Penyewa 405	0812000405	Jl. Kost Bu Endang No. 405
406	Penyewa 406	0812000406	Jl. Kost Bu Endang No. 406
407	Penyewa 407	0812000407	Jl. Kost Bu Endang No. 407
408	Penyewa 408	0812000408	Jl. Kost Bu Endang No. 408
409	Penyewa 409	0812000409	Jl. Kost Bu Endang No. 409
410	Penyewa 410	0812000410	Jl. Kost Bu Endang No. 410
411	Penyewa 411	0812000411	Jl. Kost Bu Endang No. 411
412	Penyewa 412	0812000412	Jl. Kost Bu Endang No. 412
413	Penyewa 413	0812000413	Jl. Kost Bu Endang No. 413
414	Penyewa 414	0812000414	Jl. Kost Bu Endang No. 414
415	Penyewa 415	0812000415	Jl. Kost Bu Endang No. 415
416	Penyewa 416	0812000416	Jl. Kost Bu Endang No. 416
417	Penyewa 417	0812000417	Jl. Kost Bu Endang No. 417
418	Penyewa 418	0812000418	Jl. Kost Bu Endang No. 418
419	Penyewa 419	0812000419	Jl. Kost Bu Endang No. 419
420	Penyewa 420	0812000420	Jl. Kost Bu Endang No. 420
421	Penyewa 421	0812000421	Jl. Kost Bu Endang No. 421
422	Penyewa 422	0812000422	Jl. Kost Bu Endang No. 422
423	Penyewa 423	0812000423	Jl. Kost Bu Endang No. 423
424	Penyewa 424	0812000424	Jl. Kost Bu Endang No. 424
425	Penyewa 425	0812000425	Jl. Kost Bu Endang No. 425
426	Penyewa 426	0812000426	Jl. Kost Bu Endang No. 426
427	Penyewa 427	0812000427	Jl. Kost Bu Endang No. 427
428	Penyewa 428	0812000428	Jl. Kost Bu Endang No. 428
429	Penyewa 429	0812000429	Jl. Kost Bu Endang No. 429
430	Penyewa 430	0812000430	Jl. Kost Bu Endang No. 430
431	Penyewa 431	0812000431	Jl. Kost Bu Endang No. 431
432	Penyewa 432	0812000432	Jl. Kost Bu Endang No. 432
433	Penyewa 433	0812000433	Jl. Kost Bu Endang No. 433
434	Penyewa 434	0812000434	Jl. Kost Bu Endang No. 434
435	Penyewa 435	0812000435	Jl. Kost Bu Endang No. 435
436	Penyewa 436	0812000436	Jl. Kost Bu Endang No. 436
437	Penyewa 437	0812000437	Jl. Kost Bu Endang No. 437
438	Penyewa 438	0812000438	Jl. Kost Bu Endang No. 438
439	Penyewa 439	0812000439	Jl. Kost Bu Endang No. 439
440	Penyewa 440	0812000440	Jl. Kost Bu Endang No. 440
441	Penyewa 441	0812000441	Jl. Kost Bu Endang No. 441
442	Penyewa 442	0812000442	Jl. Kost Bu Endang No. 442
443	Penyewa 443	0812000443	Jl. Kost Bu Endang No. 443
444	Penyewa 444	0812000444	Jl. Kost Bu Endang No. 444
445	Penyewa 445	0812000445	Jl. Kost Bu Endang No. 445
446	Penyewa 446	0812000446	Jl. Kost Bu Endang No. 446
447	Penyewa 447	0812000447	Jl. Kost Bu Endang No. 447
448	Penyewa 448	0812000448	Jl. Kost Bu Endang No. 448
449	Penyewa 449	0812000449	Jl. Kost Bu Endang No. 449
450	Penyewa 450	0812000450	Jl. Kost Bu Endang No. 450
451	Penyewa 451	0812000451	Jl. Kost Bu Endang No. 451
452	Penyewa 452	0812000452	Jl. Kost Bu Endang No. 452
453	Penyewa 453	0812000453	Jl. Kost Bu Endang No. 453
454	Penyewa 454	0812000454	Jl. Kost Bu Endang No. 454
455	Penyewa 455	0812000455	Jl. Kost Bu Endang No. 455
456	Penyewa 456	0812000456	Jl. Kost Bu Endang No. 456
457	Penyewa 457	0812000457	Jl. Kost Bu Endang No. 457
458	Penyewa 458	0812000458	Jl. Kost Bu Endang No. 458
459	Penyewa 459	0812000459	Jl. Kost Bu Endang No. 459
460	Penyewa 460	0812000460	Jl. Kost Bu Endang No. 460
461	Penyewa 461	0812000461	Jl. Kost Bu Endang No. 461
462	Penyewa 462	0812000462	Jl. Kost Bu Endang No. 462
463	Penyewa 463	0812000463	Jl. Kost Bu Endang No. 463
464	Penyewa 464	0812000464	Jl. Kost Bu Endang No. 464
465	Penyewa 465	0812000465	Jl. Kost Bu Endang No. 465
466	Penyewa 466	0812000466	Jl. Kost Bu Endang No. 466
467	Penyewa 467	0812000467	Jl. Kost Bu Endang No. 467
468	Penyewa 468	0812000468	Jl. Kost Bu Endang No. 468
469	Penyewa 469	0812000469	Jl. Kost Bu Endang No. 469
470	Penyewa 470	0812000470	Jl. Kost Bu Endang No. 470
471	Penyewa 471	0812000471	Jl. Kost Bu Endang No. 471
472	Penyewa 472	0812000472	Jl. Kost Bu Endang No. 472
473	Penyewa 473	0812000473	Jl. Kost Bu Endang No. 473
474	Penyewa 474	0812000474	Jl. Kost Bu Endang No. 474
475	Penyewa 475	0812000475	Jl. Kost Bu Endang No. 475
476	Penyewa 476	0812000476	Jl. Kost Bu Endang No. 476
477	Penyewa 477	0812000477	Jl. Kost Bu Endang No. 477
478	Penyewa 478	0812000478	Jl. Kost Bu Endang No. 478
479	Penyewa 479	0812000479	Jl. Kost Bu Endang No. 479
480	Penyewa 480	0812000480	Jl. Kost Bu Endang No. 480
481	Penyewa 481	0812000481	Jl. Kost Bu Endang No. 481
482	Penyewa 482	0812000482	Jl. Kost Bu Endang No. 482
483	Penyewa 483	0812000483	Jl. Kost Bu Endang No. 483
484	Penyewa 484	0812000484	Jl. Kost Bu Endang No. 484
485	Penyewa 485	0812000485	Jl. Kost Bu Endang No. 485
486	Penyewa 486	0812000486	Jl. Kost Bu Endang No. 486
487	Penyewa 487	0812000487	Jl. Kost Bu Endang No. 487
488	Penyewa 488	0812000488	Jl. Kost Bu Endang No. 488
489	Penyewa 489	0812000489	Jl. Kost Bu Endang No. 489
490	Penyewa 490	0812000490	Jl. Kost Bu Endang No. 490
491	Penyewa 491	0812000491	Jl. Kost Bu Endang No. 491
492	Penyewa 492	0812000492	Jl. Kost Bu Endang No. 492
493	Penyewa 493	0812000493	Jl. Kost Bu Endang No. 493
494	Penyewa 494	0812000494	Jl. Kost Bu Endang No. 494
495	Penyewa 495	0812000495	Jl. Kost Bu Endang No. 495
496	Penyewa 496	0812000496	Jl. Kost Bu Endang No. 496
497	Penyewa 497	0812000497	Jl. Kost Bu Endang No. 497
498	Penyewa 498	0812000498	Jl. Kost Bu Endang No. 498
499	Penyewa 499	0812000499	Jl. Kost Bu Endang No. 499
500	Penyewa 500	0812000500	Jl. Kost Bu Endang No. 500
501	Penyewa 501	0812000501	Jl. Kost Bu Endang No. 501
502	Penyewa 502	0812000502	Jl. Kost Bu Endang No. 502
503	Penyewa 503	0812000503	Jl. Kost Bu Endang No. 503
504	Penyewa 504	0812000504	Jl. Kost Bu Endang No. 504
505	Penyewa 505	0812000505	Jl. Kost Bu Endang No. 505
506	Penyewa 506	0812000506	Jl. Kost Bu Endang No. 506
507	Penyewa 507	0812000507	Jl. Kost Bu Endang No. 507
508	Penyewa 508	0812000508	Jl. Kost Bu Endang No. 508
509	Penyewa 509	0812000509	Jl. Kost Bu Endang No. 509
510	Penyewa 510	0812000510	Jl. Kost Bu Endang No. 510
511	Penyewa 511	0812000511	Jl. Kost Bu Endang No. 511
512	Penyewa 512	0812000512	Jl. Kost Bu Endang No. 512
513	Penyewa 513	0812000513	Jl. Kost Bu Endang No. 513
514	Penyewa 514	0812000514	Jl. Kost Bu Endang No. 514
515	Penyewa 515	0812000515	Jl. Kost Bu Endang No. 515
516	Penyewa 516	0812000516	Jl. Kost Bu Endang No. 516
517	Penyewa 517	0812000517	Jl. Kost Bu Endang No. 517
518	Penyewa 518	0812000518	Jl. Kost Bu Endang No. 518
519	Penyewa 519	0812000519	Jl. Kost Bu Endang No. 519
520	Penyewa 520	0812000520	Jl. Kost Bu Endang No. 520
521	Penyewa 521	0812000521	Jl. Kost Bu Endang No. 521
522	Penyewa 522	0812000522	Jl. Kost Bu Endang No. 522
523	Penyewa 523	0812000523	Jl. Kost Bu Endang No. 523
524	Penyewa 524	0812000524	Jl. Kost Bu Endang No. 524
525	Penyewa 525	0812000525	Jl. Kost Bu Endang No. 525
526	Penyewa 526	0812000526	Jl. Kost Bu Endang No. 526
527	Penyewa 527	0812000527	Jl. Kost Bu Endang No. 527
528	Penyewa 528	0812000528	Jl. Kost Bu Endang No. 528
529	Penyewa 529	0812000529	Jl. Kost Bu Endang No. 529
530	Penyewa 530	0812000530	Jl. Kost Bu Endang No. 530
531	Penyewa 531	0812000531	Jl. Kost Bu Endang No. 531
532	Penyewa 532	0812000532	Jl. Kost Bu Endang No. 532
533	Penyewa 533	0812000533	Jl. Kost Bu Endang No. 533
534	Penyewa 534	0812000534	Jl. Kost Bu Endang No. 534
535	Penyewa 535	0812000535	Jl. Kost Bu Endang No. 535
536	Penyewa 536	0812000536	Jl. Kost Bu Endang No. 536
537	Penyewa 537	0812000537	Jl. Kost Bu Endang No. 537
538	Penyewa 538	0812000538	Jl. Kost Bu Endang No. 538
539	Penyewa 539	0812000539	Jl. Kost Bu Endang No. 539
540	Penyewa 540	0812000540	Jl. Kost Bu Endang No. 540
541	Penyewa 541	0812000541	Jl. Kost Bu Endang No. 541
542	Penyewa 542	0812000542	Jl. Kost Bu Endang No. 542
543	Penyewa 543	0812000543	Jl. Kost Bu Endang No. 543
544	Penyewa 544	0812000544	Jl. Kost Bu Endang No. 544
545	Penyewa 545	0812000545	Jl. Kost Bu Endang No. 545
546	Penyewa 546	0812000546	Jl. Kost Bu Endang No. 546
547	Penyewa 547	0812000547	Jl. Kost Bu Endang No. 547
548	Penyewa 548	0812000548	Jl. Kost Bu Endang No. 548
549	Penyewa 549	0812000549	Jl. Kost Bu Endang No. 549
550	Penyewa 550	0812000550	Jl. Kost Bu Endang No. 550
551	Penyewa 551	0812000551	Jl. Kost Bu Endang No. 551
552	Penyewa 552	0812000552	Jl. Kost Bu Endang No. 552
553	Penyewa 553	0812000553	Jl. Kost Bu Endang No. 553
554	Penyewa 554	0812000554	Jl. Kost Bu Endang No. 554
555	Penyewa 555	0812000555	Jl. Kost Bu Endang No. 555
556	Penyewa 556	0812000556	Jl. Kost Bu Endang No. 556
557	Penyewa 557	0812000557	Jl. Kost Bu Endang No. 557
558	Penyewa 558	0812000558	Jl. Kost Bu Endang No. 558
559	Penyewa 559	0812000559	Jl. Kost Bu Endang No. 559
560	Penyewa 560	0812000560	Jl. Kost Bu Endang No. 560
561	Penyewa 561	0812000561	Jl. Kost Bu Endang No. 561
562	Penyewa 562	0812000562	Jl. Kost Bu Endang No. 562
563	Penyewa 563	0812000563	Jl. Kost Bu Endang No. 563
564	Penyewa 564	0812000564	Jl. Kost Bu Endang No. 564
565	Penyewa 565	0812000565	Jl. Kost Bu Endang No. 565
566	Penyewa 566	0812000566	Jl. Kost Bu Endang No. 566
567	Penyewa 567	0812000567	Jl. Kost Bu Endang No. 567
568	Penyewa 568	0812000568	Jl. Kost Bu Endang No. 568
569	Penyewa 569	0812000569	Jl. Kost Bu Endang No. 569
570	Penyewa 570	0812000570	Jl. Kost Bu Endang No. 570
571	Penyewa 571	0812000571	Jl. Kost Bu Endang No. 571
572	Penyewa 572	0812000572	Jl. Kost Bu Endang No. 572
573	Penyewa 573	0812000573	Jl. Kost Bu Endang No. 573
574	Penyewa 574	0812000574	Jl. Kost Bu Endang No. 574
575	Penyewa 575	0812000575	Jl. Kost Bu Endang No. 575
576	Penyewa 576	0812000576	Jl. Kost Bu Endang No. 576
577	Penyewa 577	0812000577	Jl. Kost Bu Endang No. 577
578	Penyewa 578	0812000578	Jl. Kost Bu Endang No. 578
579	Penyewa 579	0812000579	Jl. Kost Bu Endang No. 579
580	Penyewa 580	0812000580	Jl. Kost Bu Endang No. 580
581	Penyewa 581	0812000581	Jl. Kost Bu Endang No. 581
582	Penyewa 582	0812000582	Jl. Kost Bu Endang No. 582
583	Penyewa 583	0812000583	Jl. Kost Bu Endang No. 583
584	Penyewa 584	0812000584	Jl. Kost Bu Endang No. 584
585	Penyewa 585	0812000585	Jl. Kost Bu Endang No. 585
586	Penyewa 586	0812000586	Jl. Kost Bu Endang No. 586
587	Penyewa 587	0812000587	Jl. Kost Bu Endang No. 587
588	Penyewa 588	0812000588	Jl. Kost Bu Endang No. 588
589	Penyewa 589	0812000589	Jl. Kost Bu Endang No. 589
590	Penyewa 590	0812000590	Jl. Kost Bu Endang No. 590
591	Penyewa 591	0812000591	Jl. Kost Bu Endang No. 591
592	Penyewa 592	0812000592	Jl. Kost Bu Endang No. 592
593	Penyewa 593	0812000593	Jl. Kost Bu Endang No. 593
594	Penyewa 594	0812000594	Jl. Kost Bu Endang No. 594
595	Penyewa 595	0812000595	Jl. Kost Bu Endang No. 595
596	Penyewa 596	0812000596	Jl. Kost Bu Endang No. 596
597	Penyewa 597	0812000597	Jl. Kost Bu Endang No. 597
598	Penyewa 598	0812000598	Jl. Kost Bu Endang No. 598
599	Penyewa 599	0812000599	Jl. Kost Bu Endang No. 599
600	Penyewa 600	0812000600	Jl. Kost Bu Endang No. 600
601	Penyewa 601	0812000601	Jl. Kost Bu Endang No. 601
602	Penyewa 602	0812000602	Jl. Kost Bu Endang No. 602
603	Penyewa 603	0812000603	Jl. Kost Bu Endang No. 603
604	Penyewa 604	0812000604	Jl. Kost Bu Endang No. 604
605	Penyewa 605	0812000605	Jl. Kost Bu Endang No. 605
606	Penyewa 606	0812000606	Jl. Kost Bu Endang No. 606
607	Penyewa 607	0812000607	Jl. Kost Bu Endang No. 607
608	Penyewa 608	0812000608	Jl. Kost Bu Endang No. 608
609	Penyewa 609	0812000609	Jl. Kost Bu Endang No. 609
610	Penyewa 610	0812000610	Jl. Kost Bu Endang No. 610
611	Penyewa 611	0812000611	Jl. Kost Bu Endang No. 611
612	Penyewa 612	0812000612	Jl. Kost Bu Endang No. 612
613	Penyewa 613	0812000613	Jl. Kost Bu Endang No. 613
614	Penyewa 614	0812000614	Jl. Kost Bu Endang No. 614
615	Penyewa 615	0812000615	Jl. Kost Bu Endang No. 615
616	Penyewa 616	0812000616	Jl. Kost Bu Endang No. 616
617	Penyewa 617	0812000617	Jl. Kost Bu Endang No. 617
618	Penyewa 618	0812000618	Jl. Kost Bu Endang No. 618
619	Penyewa 619	0812000619	Jl. Kost Bu Endang No. 619
620	Penyewa 620	0812000620	Jl. Kost Bu Endang No. 620
621	Penyewa 621	0812000621	Jl. Kost Bu Endang No. 621
622	Penyewa 622	0812000622	Jl. Kost Bu Endang No. 622
623	Penyewa 623	0812000623	Jl. Kost Bu Endang No. 623
624	Penyewa 624	0812000624	Jl. Kost Bu Endang No. 624
625	Penyewa 625	0812000625	Jl. Kost Bu Endang No. 625
626	Penyewa 626	0812000626	Jl. Kost Bu Endang No. 626
627	Penyewa 627	0812000627	Jl. Kost Bu Endang No. 627
628	Penyewa 628	0812000628	Jl. Kost Bu Endang No. 628
629	Penyewa 629	0812000629	Jl. Kost Bu Endang No. 629
630	Penyewa 630	0812000630	Jl. Kost Bu Endang No. 630
631	Penyewa 631	0812000631	Jl. Kost Bu Endang No. 631
632	Penyewa 632	0812000632	Jl. Kost Bu Endang No. 632
633	Penyewa 633	0812000633	Jl. Kost Bu Endang No. 633
634	Penyewa 634	0812000634	Jl. Kost Bu Endang No. 634
635	Penyewa 635	0812000635	Jl. Kost Bu Endang No. 635
636	Penyewa 636	0812000636	Jl. Kost Bu Endang No. 636
637	Penyewa 637	0812000637	Jl. Kost Bu Endang No. 637
638	Penyewa 638	0812000638	Jl. Kost Bu Endang No. 638
639	Penyewa 639	0812000639	Jl. Kost Bu Endang No. 639
640	Penyewa 640	0812000640	Jl. Kost Bu Endang No. 640
641	Penyewa 641	0812000641	Jl. Kost Bu Endang No. 641
642	Penyewa 642	0812000642	Jl. Kost Bu Endang No. 642
643	Penyewa 643	0812000643	Jl. Kost Bu Endang No. 643
644	Penyewa 644	0812000644	Jl. Kost Bu Endang No. 644
645	Penyewa 645	0812000645	Jl. Kost Bu Endang No. 645
646	Penyewa 646	0812000646	Jl. Kost Bu Endang No. 646
647	Penyewa 647	0812000647	Jl. Kost Bu Endang No. 647
648	Penyewa 648	0812000648	Jl. Kost Bu Endang No. 648
649	Penyewa 649	0812000649	Jl. Kost Bu Endang No. 649
650	Penyewa 650	0812000650	Jl. Kost Bu Endang No. 650
651	Penyewa 651	0812000651	Jl. Kost Bu Endang No. 651
652	Penyewa 652	0812000652	Jl. Kost Bu Endang No. 652
653	Penyewa 653	0812000653	Jl. Kost Bu Endang No. 653
654	Penyewa 654	0812000654	Jl. Kost Bu Endang No. 654
655	Penyewa 655	0812000655	Jl. Kost Bu Endang No. 655
656	Penyewa 656	0812000656	Jl. Kost Bu Endang No. 656
657	Penyewa 657	0812000657	Jl. Kost Bu Endang No. 657
658	Penyewa 658	0812000658	Jl. Kost Bu Endang No. 658
659	Penyewa 659	0812000659	Jl. Kost Bu Endang No. 659
660	Penyewa 660	0812000660	Jl. Kost Bu Endang No. 660
661	Penyewa 661	0812000661	Jl. Kost Bu Endang No. 661
662	Penyewa 662	0812000662	Jl. Kost Bu Endang No. 662
663	Penyewa 663	0812000663	Jl. Kost Bu Endang No. 663
664	Penyewa 664	0812000664	Jl. Kost Bu Endang No. 664
665	Penyewa 665	0812000665	Jl. Kost Bu Endang No. 665
666	Penyewa 666	0812000666	Jl. Kost Bu Endang No. 666
667	Penyewa 667	0812000667	Jl. Kost Bu Endang No. 667
668	Penyewa 668	0812000668	Jl. Kost Bu Endang No. 668
669	Penyewa 669	0812000669	Jl. Kost Bu Endang No. 669
670	Penyewa 670	0812000670	Jl. Kost Bu Endang No. 670
671	Penyewa 671	0812000671	Jl. Kost Bu Endang No. 671
672	Penyewa 672	0812000672	Jl. Kost Bu Endang No. 672
673	Penyewa 673	0812000673	Jl. Kost Bu Endang No. 673
674	Penyewa 674	0812000674	Jl. Kost Bu Endang No. 674
675	Penyewa 675	0812000675	Jl. Kost Bu Endang No. 675
676	Penyewa 676	0812000676	Jl. Kost Bu Endang No. 676
677	Penyewa 677	0812000677	Jl. Kost Bu Endang No. 677
678	Penyewa 678	0812000678	Jl. Kost Bu Endang No. 678
679	Penyewa 679	0812000679	Jl. Kost Bu Endang No. 679
680	Penyewa 680	0812000680	Jl. Kost Bu Endang No. 680
681	Penyewa 681	0812000681	Jl. Kost Bu Endang No. 681
682	Penyewa 682	0812000682	Jl. Kost Bu Endang No. 682
683	Penyewa 683	0812000683	Jl. Kost Bu Endang No. 683
684	Penyewa 684	0812000684	Jl. Kost Bu Endang No. 684
685	Penyewa 685	0812000685	Jl. Kost Bu Endang No. 685
686	Penyewa 686	0812000686	Jl. Kost Bu Endang No. 686
687	Penyewa 687	0812000687	Jl. Kost Bu Endang No. 687
688	Penyewa 688	0812000688	Jl. Kost Bu Endang No. 688
689	Penyewa 689	0812000689	Jl. Kost Bu Endang No. 689
690	Penyewa 690	0812000690	Jl. Kost Bu Endang No. 690
691	Penyewa 691	0812000691	Jl. Kost Bu Endang No. 691
692	Penyewa 692	0812000692	Jl. Kost Bu Endang No. 692
693	Penyewa 693	0812000693	Jl. Kost Bu Endang No. 693
694	Penyewa 694	0812000694	Jl. Kost Bu Endang No. 694
695	Penyewa 695	0812000695	Jl. Kost Bu Endang No. 695
696	Penyewa 696	0812000696	Jl. Kost Bu Endang No. 696
697	Penyewa 697	0812000697	Jl. Kost Bu Endang No. 697
698	Penyewa 698	0812000698	Jl. Kost Bu Endang No. 698
699	Penyewa 699	0812000699	Jl. Kost Bu Endang No. 699
700	Penyewa 700	0812000700	Jl. Kost Bu Endang No. 700
701	Penyewa 701	0812000701	Jl. Kost Bu Endang No. 701
702	Penyewa 702	0812000702	Jl. Kost Bu Endang No. 702
703	Penyewa 703	0812000703	Jl. Kost Bu Endang No. 703
704	Penyewa 704	0812000704	Jl. Kost Bu Endang No. 704
705	Penyewa 705	0812000705	Jl. Kost Bu Endang No. 705
706	Penyewa 706	0812000706	Jl. Kost Bu Endang No. 706
707	Penyewa 707	0812000707	Jl. Kost Bu Endang No. 707
708	Penyewa 708	0812000708	Jl. Kost Bu Endang No. 708
709	Penyewa 709	0812000709	Jl. Kost Bu Endang No. 709
710	Penyewa 710	0812000710	Jl. Kost Bu Endang No. 710
711	Penyewa 711	0812000711	Jl. Kost Bu Endang No. 711
712	Penyewa 712	0812000712	Jl. Kost Bu Endang No. 712
713	Penyewa 713	0812000713	Jl. Kost Bu Endang No. 713
714	Penyewa 714	0812000714	Jl. Kost Bu Endang No. 714
715	Penyewa 715	0812000715	Jl. Kost Bu Endang No. 715
716	Penyewa 716	0812000716	Jl. Kost Bu Endang No. 716
717	Penyewa 717	0812000717	Jl. Kost Bu Endang No. 717
718	Penyewa 718	0812000718	Jl. Kost Bu Endang No. 718
719	Penyewa 719	0812000719	Jl. Kost Bu Endang No. 719
720	Penyewa 720	0812000720	Jl. Kost Bu Endang No. 720
721	Penyewa 721	0812000721	Jl. Kost Bu Endang No. 721
722	Penyewa 722	0812000722	Jl. Kost Bu Endang No. 722
723	Penyewa 723	0812000723	Jl. Kost Bu Endang No. 723
724	Penyewa 724	0812000724	Jl. Kost Bu Endang No. 724
725	Penyewa 725	0812000725	Jl. Kost Bu Endang No. 725
726	Penyewa 726	0812000726	Jl. Kost Bu Endang No. 726
727	Penyewa 727	0812000727	Jl. Kost Bu Endang No. 727
728	Penyewa 728	0812000728	Jl. Kost Bu Endang No. 728
729	Penyewa 729	0812000729	Jl. Kost Bu Endang No. 729
730	Penyewa 730	0812000730	Jl. Kost Bu Endang No. 730
731	Penyewa 731	0812000731	Jl. Kost Bu Endang No. 731
732	Penyewa 732	0812000732	Jl. Kost Bu Endang No. 732
733	Penyewa 733	0812000733	Jl. Kost Bu Endang No. 733
734	Penyewa 734	0812000734	Jl. Kost Bu Endang No. 734
735	Penyewa 735	0812000735	Jl. Kost Bu Endang No. 735
736	Penyewa 736	0812000736	Jl. Kost Bu Endang No. 736
737	Penyewa 737	0812000737	Jl. Kost Bu Endang No. 737
738	Penyewa 738	0812000738	Jl. Kost Bu Endang No. 738
739	Penyewa 739	0812000739	Jl. Kost Bu Endang No. 739
740	Penyewa 740	0812000740	Jl. Kost Bu Endang No. 740
741	Penyewa 741	0812000741	Jl. Kost Bu Endang No. 741
742	Penyewa 742	0812000742	Jl. Kost Bu Endang No. 742
743	Penyewa 743	0812000743	Jl. Kost Bu Endang No. 743
744	Penyewa 744	0812000744	Jl. Kost Bu Endang No. 744
745	Penyewa 745	0812000745	Jl. Kost Bu Endang No. 745
746	Penyewa 746	0812000746	Jl. Kost Bu Endang No. 746
747	Penyewa 747	0812000747	Jl. Kost Bu Endang No. 747
748	Penyewa 748	0812000748	Jl. Kost Bu Endang No. 748
749	Penyewa 749	0812000749	Jl. Kost Bu Endang No. 749
750	Penyewa 750	0812000750	Jl. Kost Bu Endang No. 750
751	Penyewa 751	0812000751	Jl. Kost Bu Endang No. 751
752	Penyewa 752	0812000752	Jl. Kost Bu Endang No. 752
753	Penyewa 753	0812000753	Jl. Kost Bu Endang No. 753
754	Penyewa 754	0812000754	Jl. Kost Bu Endang No. 754
755	Penyewa 755	0812000755	Jl. Kost Bu Endang No. 755
756	Penyewa 756	0812000756	Jl. Kost Bu Endang No. 756
757	Penyewa 757	0812000757	Jl. Kost Bu Endang No. 757
758	Penyewa 758	0812000758	Jl. Kost Bu Endang No. 758
759	Penyewa 759	0812000759	Jl. Kost Bu Endang No. 759
760	Penyewa 760	0812000760	Jl. Kost Bu Endang No. 760
761	Penyewa 761	0812000761	Jl. Kost Bu Endang No. 761
762	Penyewa 762	0812000762	Jl. Kost Bu Endang No. 762
763	Penyewa 763	0812000763	Jl. Kost Bu Endang No. 763
764	Penyewa 764	0812000764	Jl. Kost Bu Endang No. 764
765	Penyewa 765	0812000765	Jl. Kost Bu Endang No. 765
766	Penyewa 766	0812000766	Jl. Kost Bu Endang No. 766
767	Penyewa 767	0812000767	Jl. Kost Bu Endang No. 767
768	Penyewa 768	0812000768	Jl. Kost Bu Endang No. 768
769	Penyewa 769	0812000769	Jl. Kost Bu Endang No. 769
770	Penyewa 770	0812000770	Jl. Kost Bu Endang No. 770
771	Penyewa 771	0812000771	Jl. Kost Bu Endang No. 771
772	Penyewa 772	0812000772	Jl. Kost Bu Endang No. 772
773	Penyewa 773	0812000773	Jl. Kost Bu Endang No. 773
774	Penyewa 774	0812000774	Jl. Kost Bu Endang No. 774
775	Penyewa 775	0812000775	Jl. Kost Bu Endang No. 775
776	Penyewa 776	0812000776	Jl. Kost Bu Endang No. 776
777	Penyewa 777	0812000777	Jl. Kost Bu Endang No. 777
778	Penyewa 778	0812000778	Jl. Kost Bu Endang No. 778
779	Penyewa 779	0812000779	Jl. Kost Bu Endang No. 779
780	Penyewa 780	0812000780	Jl. Kost Bu Endang No. 780
781	Penyewa 781	0812000781	Jl. Kost Bu Endang No. 781
782	Penyewa 782	0812000782	Jl. Kost Bu Endang No. 782
783	Penyewa 783	0812000783	Jl. Kost Bu Endang No. 783
784	Penyewa 784	0812000784	Jl. Kost Bu Endang No. 784
785	Penyewa 785	0812000785	Jl. Kost Bu Endang No. 785
786	Penyewa 786	0812000786	Jl. Kost Bu Endang No. 786
787	Penyewa 787	0812000787	Jl. Kost Bu Endang No. 787
788	Penyewa 788	0812000788	Jl. Kost Bu Endang No. 788
789	Penyewa 789	0812000789	Jl. Kost Bu Endang No. 789
790	Penyewa 790	0812000790	Jl. Kost Bu Endang No. 790
791	Penyewa 791	0812000791	Jl. Kost Bu Endang No. 791
792	Penyewa 792	0812000792	Jl. Kost Bu Endang No. 792
793	Penyewa 793	0812000793	Jl. Kost Bu Endang No. 793
794	Penyewa 794	0812000794	Jl. Kost Bu Endang No. 794
795	Penyewa 795	0812000795	Jl. Kost Bu Endang No. 795
796	Penyewa 796	0812000796	Jl. Kost Bu Endang No. 796
797	Penyewa 797	0812000797	Jl. Kost Bu Endang No. 797
798	Penyewa 798	0812000798	Jl. Kost Bu Endang No. 798
799	Penyewa 799	0812000799	Jl. Kost Bu Endang No. 799
800	Penyewa 800	0812000800	Jl. Kost Bu Endang No. 800
801	Penyewa 801	0812000801	Jl. Kost Bu Endang No. 801
802	Penyewa 802	0812000802	Jl. Kost Bu Endang No. 802
803	Penyewa 803	0812000803	Jl. Kost Bu Endang No. 803
804	Penyewa 804	0812000804	Jl. Kost Bu Endang No. 804
805	Penyewa 805	0812000805	Jl. Kost Bu Endang No. 805
806	Penyewa 806	0812000806	Jl. Kost Bu Endang No. 806
807	Penyewa 807	0812000807	Jl. Kost Bu Endang No. 807
808	Penyewa 808	0812000808	Jl. Kost Bu Endang No. 808
809	Penyewa 809	0812000809	Jl. Kost Bu Endang No. 809
810	Penyewa 810	0812000810	Jl. Kost Bu Endang No. 810
811	Penyewa 811	0812000811	Jl. Kost Bu Endang No. 811
812	Penyewa 812	0812000812	Jl. Kost Bu Endang No. 812
813	Penyewa 813	0812000813	Jl. Kost Bu Endang No. 813
814	Penyewa 814	0812000814	Jl. Kost Bu Endang No. 814
815	Penyewa 815	0812000815	Jl. Kost Bu Endang No. 815
816	Penyewa 816	0812000816	Jl. Kost Bu Endang No. 816
817	Penyewa 817	0812000817	Jl. Kost Bu Endang No. 817
818	Penyewa 818	0812000818	Jl. Kost Bu Endang No. 818
819	Penyewa 819	0812000819	Jl. Kost Bu Endang No. 819
820	Penyewa 820	0812000820	Jl. Kost Bu Endang No. 820
821	Penyewa 821	0812000821	Jl. Kost Bu Endang No. 821
822	Penyewa 822	0812000822	Jl. Kost Bu Endang No. 822
823	Penyewa 823	0812000823	Jl. Kost Bu Endang No. 823
824	Penyewa 824	0812000824	Jl. Kost Bu Endang No. 824
825	Penyewa 825	0812000825	Jl. Kost Bu Endang No. 825
826	Penyewa 826	0812000826	Jl. Kost Bu Endang No. 826
827	Penyewa 827	0812000827	Jl. Kost Bu Endang No. 827
828	Penyewa 828	0812000828	Jl. Kost Bu Endang No. 828
829	Penyewa 829	0812000829	Jl. Kost Bu Endang No. 829
830	Penyewa 830	0812000830	Jl. Kost Bu Endang No. 830
831	Penyewa 831	0812000831	Jl. Kost Bu Endang No. 831
832	Penyewa 832	0812000832	Jl. Kost Bu Endang No. 832
833	Penyewa 833	0812000833	Jl. Kost Bu Endang No. 833
834	Penyewa 834	0812000834	Jl. Kost Bu Endang No. 834
835	Penyewa 835	0812000835	Jl. Kost Bu Endang No. 835
836	Penyewa 836	0812000836	Jl. Kost Bu Endang No. 836
837	Penyewa 837	0812000837	Jl. Kost Bu Endang No. 837
838	Penyewa 838	0812000838	Jl. Kost Bu Endang No. 838
839	Penyewa 839	0812000839	Jl. Kost Bu Endang No. 839
840	Penyewa 840	0812000840	Jl. Kost Bu Endang No. 840
841	Penyewa 841	0812000841	Jl. Kost Bu Endang No. 841
842	Penyewa 842	0812000842	Jl. Kost Bu Endang No. 842
843	Penyewa 843	0812000843	Jl. Kost Bu Endang No. 843
844	Penyewa 844	0812000844	Jl. Kost Bu Endang No. 844
845	Penyewa 845	0812000845	Jl. Kost Bu Endang No. 845
846	Penyewa 846	0812000846	Jl. Kost Bu Endang No. 846
847	Penyewa 847	0812000847	Jl. Kost Bu Endang No. 847
848	Penyewa 848	0812000848	Jl. Kost Bu Endang No. 848
849	Penyewa 849	0812000849	Jl. Kost Bu Endang No. 849
850	Penyewa 850	0812000850	Jl. Kost Bu Endang No. 850
851	Penyewa 851	0812000851	Jl. Kost Bu Endang No. 851
852	Penyewa 852	0812000852	Jl. Kost Bu Endang No. 852
853	Penyewa 853	0812000853	Jl. Kost Bu Endang No. 853
854	Penyewa 854	0812000854	Jl. Kost Bu Endang No. 854
855	Penyewa 855	0812000855	Jl. Kost Bu Endang No. 855
856	Penyewa 856	0812000856	Jl. Kost Bu Endang No. 856
857	Penyewa 857	0812000857	Jl. Kost Bu Endang No. 857
858	Penyewa 858	0812000858	Jl. Kost Bu Endang No. 858
859	Penyewa 859	0812000859	Jl. Kost Bu Endang No. 859
860	Penyewa 860	0812000860	Jl. Kost Bu Endang No. 860
861	Penyewa 861	0812000861	Jl. Kost Bu Endang No. 861
862	Penyewa 862	0812000862	Jl. Kost Bu Endang No. 862
863	Penyewa 863	0812000863	Jl. Kost Bu Endang No. 863
864	Penyewa 864	0812000864	Jl. Kost Bu Endang No. 864
865	Penyewa 865	0812000865	Jl. Kost Bu Endang No. 865
866	Penyewa 866	0812000866	Jl. Kost Bu Endang No. 866
867	Penyewa 867	0812000867	Jl. Kost Bu Endang No. 867
868	Penyewa 868	0812000868	Jl. Kost Bu Endang No. 868
869	Penyewa 869	0812000869	Jl. Kost Bu Endang No. 869
870	Penyewa 870	0812000870	Jl. Kost Bu Endang No. 870
871	Penyewa 871	0812000871	Jl. Kost Bu Endang No. 871
872	Penyewa 872	0812000872	Jl. Kost Bu Endang No. 872
873	Penyewa 873	0812000873	Jl. Kost Bu Endang No. 873
874	Penyewa 874	0812000874	Jl. Kost Bu Endang No. 874
875	Penyewa 875	0812000875	Jl. Kost Bu Endang No. 875
876	Penyewa 876	0812000876	Jl. Kost Bu Endang No. 876
877	Penyewa 877	0812000877	Jl. Kost Bu Endang No. 877
878	Penyewa 878	0812000878	Jl. Kost Bu Endang No. 878
879	Penyewa 879	0812000879	Jl. Kost Bu Endang No. 879
880	Penyewa 880	0812000880	Jl. Kost Bu Endang No. 880
881	Penyewa 881	0812000881	Jl. Kost Bu Endang No. 881
882	Penyewa 882	0812000882	Jl. Kost Bu Endang No. 882
883	Penyewa 883	0812000883	Jl. Kost Bu Endang No. 883
884	Penyewa 884	0812000884	Jl. Kost Bu Endang No. 884
885	Penyewa 885	0812000885	Jl. Kost Bu Endang No. 885
886	Penyewa 886	0812000886	Jl. Kost Bu Endang No. 886
887	Penyewa 887	0812000887	Jl. Kost Bu Endang No. 887
888	Penyewa 888	0812000888	Jl. Kost Bu Endang No. 888
889	Penyewa 889	0812000889	Jl. Kost Bu Endang No. 889
890	Penyewa 890	0812000890	Jl. Kost Bu Endang No. 890
891	Penyewa 891	0812000891	Jl. Kost Bu Endang No. 891
892	Penyewa 892	0812000892	Jl. Kost Bu Endang No. 892
893	Penyewa 893	0812000893	Jl. Kost Bu Endang No. 893
894	Penyewa 894	0812000894	Jl. Kost Bu Endang No. 894
895	Penyewa 895	0812000895	Jl. Kost Bu Endang No. 895
896	Penyewa 896	0812000896	Jl. Kost Bu Endang No. 896
897	Penyewa 897	0812000897	Jl. Kost Bu Endang No. 897
898	Penyewa 898	0812000898	Jl. Kost Bu Endang No. 898
899	Penyewa 899	0812000899	Jl. Kost Bu Endang No. 899
900	Penyewa 900	0812000900	Jl. Kost Bu Endang No. 900
901	Penyewa 901	0812000901	Jl. Kost Bu Endang No. 901
902	Penyewa 902	0812000902	Jl. Kost Bu Endang No. 902
903	Penyewa 903	0812000903	Jl. Kost Bu Endang No. 903
904	Penyewa 904	0812000904	Jl. Kost Bu Endang No. 904
905	Penyewa 905	0812000905	Jl. Kost Bu Endang No. 905
906	Penyewa 906	0812000906	Jl. Kost Bu Endang No. 906
907	Penyewa 907	0812000907	Jl. Kost Bu Endang No. 907
908	Penyewa 908	0812000908	Jl. Kost Bu Endang No. 908
909	Penyewa 909	0812000909	Jl. Kost Bu Endang No. 909
910	Penyewa 910	0812000910	Jl. Kost Bu Endang No. 910
911	Penyewa 911	0812000911	Jl. Kost Bu Endang No. 911
912	Penyewa 912	0812000912	Jl. Kost Bu Endang No. 912
913	Penyewa 913	0812000913	Jl. Kost Bu Endang No. 913
914	Penyewa 914	0812000914	Jl. Kost Bu Endang No. 914
915	Penyewa 915	0812000915	Jl. Kost Bu Endang No. 915
916	Penyewa 916	0812000916	Jl. Kost Bu Endang No. 916
917	Penyewa 917	0812000917	Jl. Kost Bu Endang No. 917
918	Penyewa 918	0812000918	Jl. Kost Bu Endang No. 918
919	Penyewa 919	0812000919	Jl. Kost Bu Endang No. 919
920	Penyewa 920	0812000920	Jl. Kost Bu Endang No. 920
921	Penyewa 921	0812000921	Jl. Kost Bu Endang No. 921
922	Penyewa 922	0812000922	Jl. Kost Bu Endang No. 922
923	Penyewa 923	0812000923	Jl. Kost Bu Endang No. 923
924	Penyewa 924	0812000924	Jl. Kost Bu Endang No. 924
925	Penyewa 925	0812000925	Jl. Kost Bu Endang No. 925
926	Penyewa 926	0812000926	Jl. Kost Bu Endang No. 926
927	Penyewa 927	0812000927	Jl. Kost Bu Endang No. 927
928	Penyewa 928	0812000928	Jl. Kost Bu Endang No. 928
929	Penyewa 929	0812000929	Jl. Kost Bu Endang No. 929
930	Penyewa 930	0812000930	Jl. Kost Bu Endang No. 930
931	Penyewa 931	0812000931	Jl. Kost Bu Endang No. 931
932	Penyewa 932	0812000932	Jl. Kost Bu Endang No. 932
933	Penyewa 933	0812000933	Jl. Kost Bu Endang No. 933
934	Penyewa 934	0812000934	Jl. Kost Bu Endang No. 934
935	Penyewa 935	0812000935	Jl. Kost Bu Endang No. 935
936	Penyewa 936	0812000936	Jl. Kost Bu Endang No. 936
937	Penyewa 937	0812000937	Jl. Kost Bu Endang No. 937
938	Penyewa 938	0812000938	Jl. Kost Bu Endang No. 938
939	Penyewa 939	0812000939	Jl. Kost Bu Endang No. 939
940	Penyewa 940	0812000940	Jl. Kost Bu Endang No. 940
941	Penyewa 941	0812000941	Jl. Kost Bu Endang No. 941
942	Penyewa 942	0812000942	Jl. Kost Bu Endang No. 942
943	Penyewa 943	0812000943	Jl. Kost Bu Endang No. 943
944	Penyewa 944	0812000944	Jl. Kost Bu Endang No. 944
945	Penyewa 945	0812000945	Jl. Kost Bu Endang No. 945
946	Penyewa 946	0812000946	Jl. Kost Bu Endang No. 946
947	Penyewa 947	0812000947	Jl. Kost Bu Endang No. 947
948	Penyewa 948	0812000948	Jl. Kost Bu Endang No. 948
949	Penyewa 949	0812000949	Jl. Kost Bu Endang No. 949
950	Penyewa 950	0812000950	Jl. Kost Bu Endang No. 950
951	Penyewa 951	0812000951	Jl. Kost Bu Endang No. 951
952	Penyewa 952	0812000952	Jl. Kost Bu Endang No. 952
953	Penyewa 953	0812000953	Jl. Kost Bu Endang No. 953
954	Penyewa 954	0812000954	Jl. Kost Bu Endang No. 954
955	Penyewa 955	0812000955	Jl. Kost Bu Endang No. 955
956	Penyewa 956	0812000956	Jl. Kost Bu Endang No. 956
957	Penyewa 957	0812000957	Jl. Kost Bu Endang No. 957
958	Penyewa 958	0812000958	Jl. Kost Bu Endang No. 958
959	Penyewa 959	0812000959	Jl. Kost Bu Endang No. 959
960	Penyewa 960	0812000960	Jl. Kost Bu Endang No. 960
961	Penyewa 961	0812000961	Jl. Kost Bu Endang No. 961
962	Penyewa 962	0812000962	Jl. Kost Bu Endang No. 962
963	Penyewa 963	0812000963	Jl. Kost Bu Endang No. 963
964	Penyewa 964	0812000964	Jl. Kost Bu Endang No. 964
965	Penyewa 965	0812000965	Jl. Kost Bu Endang No. 965
966	Penyewa 966	0812000966	Jl. Kost Bu Endang No. 966
967	Penyewa 967	0812000967	Jl. Kost Bu Endang No. 967
968	Penyewa 968	0812000968	Jl. Kost Bu Endang No. 968
969	Penyewa 969	0812000969	Jl. Kost Bu Endang No. 969
970	Penyewa 970	0812000970	Jl. Kost Bu Endang No. 970
971	Penyewa 971	0812000971	Jl. Kost Bu Endang No. 971
972	Penyewa 972	0812000972	Jl. Kost Bu Endang No. 972
973	Penyewa 973	0812000973	Jl. Kost Bu Endang No. 973
974	Penyewa 974	0812000974	Jl. Kost Bu Endang No. 974
975	Penyewa 975	0812000975	Jl. Kost Bu Endang No. 975
976	Penyewa 976	0812000976	Jl. Kost Bu Endang No. 976
977	Penyewa 977	0812000977	Jl. Kost Bu Endang No. 977
978	Penyewa 978	0812000978	Jl. Kost Bu Endang No. 978
979	Penyewa 979	0812000979	Jl. Kost Bu Endang No. 979
980	Penyewa 980	0812000980	Jl. Kost Bu Endang No. 980
981	Penyewa 981	0812000981	Jl. Kost Bu Endang No. 981
982	Penyewa 982	0812000982	Jl. Kost Bu Endang No. 982
983	Penyewa 983	0812000983	Jl. Kost Bu Endang No. 983
984	Penyewa 984	0812000984	Jl. Kost Bu Endang No. 984
985	Penyewa 985	0812000985	Jl. Kost Bu Endang No. 985
986	Penyewa 986	0812000986	Jl. Kost Bu Endang No. 986
987	Penyewa 987	0812000987	Jl. Kost Bu Endang No. 987
988	Penyewa 988	0812000988	Jl. Kost Bu Endang No. 988
989	Penyewa 989	0812000989	Jl. Kost Bu Endang No. 989
990	Penyewa 990	0812000990	Jl. Kost Bu Endang No. 990
991	Penyewa 991	0812000991	Jl. Kost Bu Endang No. 991
992	Penyewa 992	0812000992	Jl. Kost Bu Endang No. 992
993	Penyewa 993	0812000993	Jl. Kost Bu Endang No. 993
994	Penyewa 994	0812000994	Jl. Kost Bu Endang No. 994
995	Penyewa 995	0812000995	Jl. Kost Bu Endang No. 995
996	Penyewa 996	0812000996	Jl. Kost Bu Endang No. 996
997	Penyewa 997	0812000997	Jl. Kost Bu Endang No. 997
998	Penyewa 998	0812000998	Jl. Kost Bu Endang No. 998
999	Penyewa 999	0812000999	Jl. Kost Bu Endang No. 999
1000	Penyewa 1000	0812001000	Jl. Kost Bu Endang No. 1000
\.


--
-- TOC entry 4923 (class 0 OID 17000)
-- Dependencies: 222
-- Data for Name: sewa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sewa (id_sewa, id_penyewa, id_kamar, tanggal_mulai, tanggal_selesai) FROM stdin;
1	793	60	2025-09-02	2025-10-01
2	828	142	2025-09-03	2025-10-02
3	724	833	2025-09-04	2025-10-03
4	621	338	2025-09-05	2025-10-04
5	469	473	2025-09-06	2025-10-05
6	485	704	2025-09-07	2025-10-06
7	607	659	2025-09-08	2025-10-07
8	331	241	2025-09-09	2025-10-08
9	330	388	2025-09-10	2025-10-09
10	562	964	2025-09-11	2025-10-10
11	1000	238	2025-09-12	2025-10-11
12	369	984	2025-09-13	2025-10-12
13	491	971	2025-09-14	2025-10-13
14	176	534	2025-09-15	2025-10-14
15	826	597	2025-09-16	2025-10-15
16	770	466	2025-09-17	2025-10-16
17	522	703	2025-09-18	2025-10-17
18	831	842	2025-09-19	2025-10-18
19	633	436	2025-09-20	2025-10-19
20	943	700	2025-09-21	2025-10-20
21	871	993	2025-09-22	2025-10-21
22	387	360	2025-09-23	2025-10-22
23	747	294	2025-09-24	2025-10-23
24	126	360	2025-09-25	2025-10-24
25	497	124	2025-09-26	2025-10-25
26	324	255	2025-09-27	2025-10-26
27	624	220	2025-09-28	2025-10-27
28	446	30	2025-09-01	2025-09-30
29	680	441	2025-09-02	2025-10-01
30	913	179	2025-09-03	2025-10-02
31	957	734	2025-09-04	2025-10-03
32	119	221	2025-09-05	2025-10-04
33	989	511	2025-09-06	2025-10-05
34	650	714	2025-09-07	2025-10-06
35	88	509	2025-09-08	2025-10-07
36	596	971	2025-09-09	2025-10-08
37	30	938	2025-09-10	2025-10-09
38	460	720	2025-09-11	2025-10-10
39	9	61	2025-09-12	2025-10-11
40	808	335	2025-09-13	2025-10-12
41	109	821	2025-09-14	2025-10-13
42	521	931	2025-09-15	2025-10-14
43	619	738	2025-09-16	2025-10-15
44	275	411	2025-09-17	2025-10-16
45	571	888	2025-09-18	2025-10-17
46	310	617	2025-09-19	2025-10-18
47	934	593	2025-09-20	2025-10-19
48	574	828	2025-09-21	2025-10-20
49	277	819	2025-09-22	2025-10-21
50	550	799	2025-09-23	2025-10-22
51	599	226	2025-09-24	2025-10-23
52	911	284	2025-09-25	2025-10-24
53	6	114	2025-09-26	2025-10-25
54	605	369	2025-09-27	2025-10-26
55	78	550	2025-09-28	2025-10-27
56	930	441	2025-09-01	2025-09-30
57	612	792	2025-09-02	2025-10-01
58	333	815	2025-09-03	2025-10-02
59	163	239	2025-09-04	2025-10-03
60	165	304	2025-09-05	2025-10-04
61	783	718	2025-09-06	2025-10-05
62	796	878	2025-09-07	2025-10-06
63	183	328	2025-09-08	2025-10-07
64	794	135	2025-09-09	2025-10-08
65	18	247	2025-09-10	2025-10-09
66	528	937	2025-09-11	2025-10-10
67	190	290	2025-09-12	2025-10-11
68	581	733	2025-09-13	2025-10-12
69	796	985	2025-09-14	2025-10-13
70	588	16	2025-09-15	2025-10-14
71	175	407	2025-09-16	2025-10-15
72	149	722	2025-09-17	2025-10-16
73	183	263	2025-09-18	2025-10-17
74	928	227	2025-09-19	2025-10-18
75	785	733	2025-09-20	2025-10-19
76	265	966	2025-09-21	2025-10-20
77	649	352	2025-09-22	2025-10-21
78	481	303	2025-09-23	2025-10-22
79	250	225	2025-09-24	2025-10-23
80	57	99	2025-09-25	2025-10-24
81	48	517	2025-09-26	2025-10-25
82	955	567	2025-09-27	2025-10-26
83	392	576	2025-09-28	2025-10-27
84	560	354	2025-09-01	2025-09-30
85	680	79	2025-09-02	2025-10-01
86	349	163	2025-09-03	2025-10-02
87	321	863	2025-09-04	2025-10-03
88	946	981	2025-09-05	2025-10-04
89	925	409	2025-09-06	2025-10-05
90	682	188	2025-09-07	2025-10-06
91	200	45	2025-09-08	2025-10-07
92	513	660	2025-09-09	2025-10-08
93	329	195	2025-09-10	2025-10-09
94	423	604	2025-09-11	2025-10-10
95	883	734	2025-09-12	2025-10-11
96	994	364	2025-09-13	2025-10-12
97	82	547	2025-09-14	2025-10-13
98	35	414	2025-09-15	2025-10-14
99	968	116	2025-09-16	2025-10-15
100	338	645	2025-09-17	2025-10-16
101	783	556	2025-09-18	2025-10-17
102	888	258	2025-09-19	2025-10-18
103	182	750	2025-09-20	2025-10-19
104	904	216	2025-09-21	2025-10-20
105	343	986	2025-09-22	2025-10-21
106	610	63	2025-09-23	2025-10-22
107	531	622	2025-09-24	2025-10-23
108	777	529	2025-09-25	2025-10-24
109	617	610	2025-09-26	2025-10-25
110	360	213	2025-09-27	2025-10-26
111	945	222	2025-09-28	2025-10-27
112	66	873	2025-09-01	2025-09-30
113	620	564	2025-09-02	2025-10-01
114	747	894	2025-09-03	2025-10-02
115	582	935	2025-09-04	2025-10-03
116	445	633	2025-09-05	2025-10-04
117	971	774	2025-09-06	2025-10-05
118	283	63	2025-09-07	2025-10-06
119	845	539	2025-09-08	2025-10-07
120	36	248	2025-09-09	2025-10-08
121	110	882	2025-09-10	2025-10-09
122	558	729	2025-09-11	2025-10-10
123	839	998	2025-09-12	2025-10-11
124	247	685	2025-09-13	2025-10-12
125	763	584	2025-09-14	2025-10-13
126	254	908	2025-09-15	2025-10-14
127	621	781	2025-09-16	2025-10-15
128	775	100	2025-09-17	2025-10-16
129	499	129	2025-09-18	2025-10-17
130	17	685	2025-09-19	2025-10-18
131	107	664	2025-09-20	2025-10-19
132	893	108	2025-09-21	2025-10-20
133	853	69	2025-09-22	2025-10-21
134	627	81	2025-09-23	2025-10-22
135	884	509	2025-09-24	2025-10-23
136	424	819	2025-09-25	2025-10-24
137	858	290	2025-09-26	2025-10-25
138	417	739	2025-09-27	2025-10-26
139	91	125	2025-09-28	2025-10-27
140	667	457	2025-09-01	2025-09-30
141	128	681	2025-09-02	2025-10-01
142	772	900	2025-09-03	2025-10-02
143	551	273	2025-09-04	2025-10-03
144	490	351	2025-09-05	2025-10-04
145	482	502	2025-09-06	2025-10-05
146	752	4	2025-09-07	2025-10-06
147	536	534	2025-09-08	2025-10-07
148	600	333	2025-09-09	2025-10-08
149	939	720	2025-09-10	2025-10-09
150	348	875	2025-09-11	2025-10-10
151	760	468	2025-09-12	2025-10-11
152	208	125	2025-09-13	2025-10-12
153	565	806	2025-09-14	2025-10-13
154	559	693	2025-09-15	2025-10-14
155	514	758	2025-09-16	2025-10-15
156	462	404	2025-09-17	2025-10-16
157	518	954	2025-09-18	2025-10-17
158	113	503	2025-09-19	2025-10-18
159	238	494	2025-09-20	2025-10-19
160	516	606	2025-09-21	2025-10-20
161	902	99	2025-09-22	2025-10-21
162	881	933	2025-09-23	2025-10-22
163	863	224	2025-09-24	2025-10-23
164	254	522	2025-09-25	2025-10-24
165	597	845	2025-09-26	2025-10-25
166	776	196	2025-09-27	2025-10-26
167	332	570	2025-09-28	2025-10-27
168	226	972	2025-09-01	2025-09-30
169	789	260	2025-09-02	2025-10-01
170	920	546	2025-09-03	2025-10-02
171	986	424	2025-09-04	2025-10-03
172	563	885	2025-09-05	2025-10-04
173	519	755	2025-09-06	2025-10-05
174	976	240	2025-09-07	2025-10-06
175	232	841	2025-09-08	2025-10-07
176	237	96	2025-09-09	2025-10-08
177	552	775	2025-09-10	2025-10-09
178	388	724	2025-09-11	2025-10-10
179	460	187	2025-09-12	2025-10-11
180	402	938	2025-09-13	2025-10-12
181	62	809	2025-09-14	2025-10-13
182	685	481	2025-09-15	2025-10-14
183	39	334	2025-09-16	2025-10-15
184	300	417	2025-09-17	2025-10-16
185	575	826	2025-09-18	2025-10-17
186	94	871	2025-09-19	2025-10-18
187	423	305	2025-09-20	2025-10-19
188	542	75	2025-09-21	2025-10-20
189	466	95	2025-09-22	2025-10-21
190	865	387	2025-09-23	2025-10-22
191	155	90	2025-09-24	2025-10-23
192	995	577	2025-09-25	2025-10-24
193	245	967	2025-09-26	2025-10-25
194	96	151	2025-09-27	2025-10-26
195	221	829	2025-09-28	2025-10-27
196	526	218	2025-09-01	2025-09-30
197	745	598	2025-09-02	2025-10-01
198	517	674	2025-09-03	2025-10-02
199	370	796	2025-09-04	2025-10-03
200	606	561	2025-09-05	2025-10-04
201	400	223	2025-09-06	2025-10-05
202	362	854	2025-09-07	2025-10-06
203	556	508	2025-09-08	2025-10-07
204	426	487	2025-09-09	2025-10-08
205	381	967	2025-09-10	2025-10-09
206	486	373	2025-09-11	2025-10-10
207	935	395	2025-09-12	2025-10-11
208	932	928	2025-09-13	2025-10-12
209	240	156	2025-09-14	2025-10-13
210	897	543	2025-09-15	2025-10-14
211	658	505	2025-09-16	2025-10-15
212	270	985	2025-09-17	2025-10-16
213	615	247	2025-09-18	2025-10-17
214	485	455	2025-09-19	2025-10-18
215	33	473	2025-09-20	2025-10-19
216	66	258	2025-09-21	2025-10-20
217	367	994	2025-09-22	2025-10-21
218	174	538	2025-09-23	2025-10-22
219	906	887	2025-09-24	2025-10-23
220	827	824	2025-09-25	2025-10-24
221	280	10	2025-09-26	2025-10-25
222	705	675	2025-09-27	2025-10-26
223	336	500	2025-09-28	2025-10-27
224	512	492	2025-09-01	2025-09-30
225	500	715	2025-09-02	2025-10-01
226	775	650	2025-09-03	2025-10-02
227	602	643	2025-09-04	2025-10-03
228	10	808	2025-09-05	2025-10-04
229	201	840	2025-09-06	2025-10-05
230	292	791	2025-09-07	2025-10-06
231	743	659	2025-09-08	2025-10-07
232	466	899	2025-09-09	2025-10-08
233	272	406	2025-09-10	2025-10-09
234	945	821	2025-09-11	2025-10-10
235	955	77	2025-09-12	2025-10-11
236	379	354	2025-09-13	2025-10-12
237	309	112	2025-09-14	2025-10-13
238	343	54	2025-09-15	2025-10-14
239	431	609	2025-09-16	2025-10-15
240	680	708	2025-09-17	2025-10-16
241	522	373	2025-09-18	2025-10-17
242	167	139	2025-09-19	2025-10-18
243	338	31	2025-09-20	2025-10-19
244	729	1000	2025-09-21	2025-10-20
245	990	220	2025-09-22	2025-10-21
246	539	697	2025-09-23	2025-10-22
247	227	994	2025-09-24	2025-10-23
248	249	658	2025-09-25	2025-10-24
249	565	671	2025-09-26	2025-10-25
250	869	598	2025-09-27	2025-10-26
251	309	634	2025-09-28	2025-10-27
252	545	5	2025-09-01	2025-09-30
253	106	273	2025-09-02	2025-10-01
254	359	878	2025-09-03	2025-10-02
255	320	874	2025-09-04	2025-10-03
256	133	389	2025-09-05	2025-10-04
257	51	650	2025-09-06	2025-10-05
258	919	603	2025-09-07	2025-10-06
259	90	7	2025-09-08	2025-10-07
260	28	379	2025-09-09	2025-10-08
261	454	308	2025-09-10	2025-10-09
262	948	24	2025-09-11	2025-10-10
263	817	462	2025-09-12	2025-10-11
264	970	267	2025-09-13	2025-10-12
265	135	708	2025-09-14	2025-10-13
266	622	664	2025-09-15	2025-10-14
267	786	257	2025-09-16	2025-10-15
268	84	293	2025-09-17	2025-10-16
269	878	788	2025-09-18	2025-10-17
270	219	642	2025-09-19	2025-10-18
271	928	929	2025-09-20	2025-10-19
272	19	25	2025-09-21	2025-10-20
273	41	315	2025-09-22	2025-10-21
274	955	124	2025-09-23	2025-10-22
275	192	167	2025-09-24	2025-10-23
276	763	425	2025-09-25	2025-10-24
277	869	575	2025-09-26	2025-10-25
278	906	748	2025-09-27	2025-10-26
279	683	362	2025-09-28	2025-10-27
280	949	31	2025-09-01	2025-09-30
281	781	192	2025-09-02	2025-10-01
282	794	297	2025-09-03	2025-10-02
283	182	236	2025-09-04	2025-10-03
284	386	118	2025-09-05	2025-10-04
285	459	754	2025-09-06	2025-10-05
286	191	566	2025-09-07	2025-10-06
287	664	203	2025-09-08	2025-10-07
288	449	242	2025-09-09	2025-10-08
289	3	663	2025-09-10	2025-10-09
290	761	320	2025-09-11	2025-10-10
291	8	19	2025-09-12	2025-10-11
292	153	462	2025-09-13	2025-10-12
293	181	22	2025-09-14	2025-10-13
294	628	639	2025-09-15	2025-10-14
295	246	182	2025-09-16	2025-10-15
296	922	71	2025-09-17	2025-10-16
297	145	230	2025-09-18	2025-10-17
298	580	887	2025-09-19	2025-10-18
299	348	16	2025-09-20	2025-10-19
300	639	730	2025-09-21	2025-10-20
301	883	33	2025-09-22	2025-10-21
302	252	887	2025-09-23	2025-10-22
303	482	621	2025-09-24	2025-10-23
304	340	179	2025-09-25	2025-10-24
305	300	770	2025-09-26	2025-10-25
306	770	937	2025-09-27	2025-10-26
307	692	629	2025-09-28	2025-10-27
308	562	911	2025-09-01	2025-09-30
309	469	666	2025-09-02	2025-10-01
310	986	811	2025-09-03	2025-10-02
311	788	777	2025-09-04	2025-10-03
312	633	484	2025-09-05	2025-10-04
313	593	263	2025-09-06	2025-10-05
314	275	970	2025-09-07	2025-10-06
315	267	572	2025-09-08	2025-10-07
316	212	694	2025-09-09	2025-10-08
317	385	459	2025-09-10	2025-10-09
318	905	530	2025-09-11	2025-10-10
319	890	654	2025-09-12	2025-10-11
320	576	806	2025-09-13	2025-10-12
321	94	818	2025-09-14	2025-10-13
322	119	71	2025-09-15	2025-10-14
323	664	425	2025-09-16	2025-10-15
324	515	150	2025-09-17	2025-10-16
325	454	251	2025-09-18	2025-10-17
326	244	93	2025-09-19	2025-10-18
327	332	570	2025-09-20	2025-10-19
328	845	278	2025-09-21	2025-10-20
329	911	743	2025-09-22	2025-10-21
330	937	586	2025-09-23	2025-10-22
331	5	314	2025-09-24	2025-10-23
332	225	869	2025-09-25	2025-10-24
333	739	305	2025-09-26	2025-10-25
334	97	302	2025-09-27	2025-10-26
335	236	759	2025-09-28	2025-10-27
336	776	428	2025-09-01	2025-09-30
337	312	303	2025-09-02	2025-10-01
338	642	875	2025-09-03	2025-10-02
339	710	474	2025-09-04	2025-10-03
340	601	90	2025-09-05	2025-10-04
341	999	405	2025-09-06	2025-10-05
342	615	805	2025-09-07	2025-10-06
343	795	448	2025-09-08	2025-10-07
344	180	577	2025-09-09	2025-10-08
345	262	832	2025-09-10	2025-10-09
346	177	996	2025-09-11	2025-10-10
347	933	671	2025-09-12	2025-10-11
348	480	396	2025-09-13	2025-10-12
349	188	520	2025-09-14	2025-10-13
350	117	26	2025-09-15	2025-10-14
351	905	579	2025-09-16	2025-10-15
352	755	152	2025-09-17	2025-10-16
353	163	484	2025-09-18	2025-10-17
354	575	318	2025-09-19	2025-10-18
355	506	620	2025-09-20	2025-10-19
356	279	658	2025-09-21	2025-10-20
357	246	441	2025-09-22	2025-10-21
358	833	219	2025-09-23	2025-10-22
359	760	23	2025-09-24	2025-10-23
360	488	864	2025-09-25	2025-10-24
361	290	579	2025-09-26	2025-10-25
362	642	473	2025-09-27	2025-10-26
363	766	272	2025-09-28	2025-10-27
364	483	842	2025-09-01	2025-09-30
365	945	184	2025-09-02	2025-10-01
366	828	882	2025-09-03	2025-10-02
367	300	267	2025-09-04	2025-10-03
368	650	735	2025-09-05	2025-10-04
369	39	219	2025-09-06	2025-10-05
370	967	50	2025-09-07	2025-10-06
371	831	945	2025-09-08	2025-10-07
372	895	207	2025-09-09	2025-10-08
373	450	252	2025-09-10	2025-10-09
374	280	152	2025-09-11	2025-10-10
375	875	900	2025-09-12	2025-10-11
376	56	673	2025-09-13	2025-10-12
377	827	574	2025-09-14	2025-10-13
378	606	402	2025-09-15	2025-10-14
379	416	331	2025-09-16	2025-10-15
380	780	437	2025-09-17	2025-10-16
381	54	504	2025-09-18	2025-10-17
382	435	891	2025-09-19	2025-10-18
383	841	98	2025-09-20	2025-10-19
384	703	520	2025-09-21	2025-10-20
385	939	154	2025-09-22	2025-10-21
386	902	318	2025-09-23	2025-10-22
387	722	724	2025-09-24	2025-10-23
388	380	132	2025-09-25	2025-10-24
389	90	645	2025-09-26	2025-10-25
390	25	394	2025-09-27	2025-10-26
391	743	9	2025-09-28	2025-10-27
392	738	488	2025-09-01	2025-09-30
393	670	796	2025-09-02	2025-10-01
394	288	998	2025-09-03	2025-10-02
395	442	635	2025-09-04	2025-10-03
396	807	922	2025-09-05	2025-10-04
397	156	106	2025-09-06	2025-10-05
398	497	870	2025-09-07	2025-10-06
399	521	948	2025-09-08	2025-10-07
400	650	245	2025-09-09	2025-10-08
401	299	104	2025-09-10	2025-10-09
402	271	886	2025-09-11	2025-10-10
403	753	56	2025-09-12	2025-10-11
404	858	65	2025-09-13	2025-10-12
405	860	341	2025-09-14	2025-10-13
406	937	427	2025-09-15	2025-10-14
407	256	822	2025-09-16	2025-10-15
408	241	112	2025-09-17	2025-10-16
409	280	335	2025-09-18	2025-10-17
410	805	3	2025-09-19	2025-10-18
411	403	853	2025-09-20	2025-10-19
412	681	907	2025-09-21	2025-10-20
413	305	951	2025-09-22	2025-10-21
414	845	204	2025-09-23	2025-10-22
415	695	484	2025-09-24	2025-10-23
416	462	601	2025-09-25	2025-10-24
417	270	134	2025-09-26	2025-10-25
418	341	422	2025-09-27	2025-10-26
419	15	348	2025-09-28	2025-10-27
420	500	623	2025-09-01	2025-09-30
421	976	493	2025-09-02	2025-10-01
422	11	921	2025-09-03	2025-10-02
423	666	821	2025-09-04	2025-10-03
424	429	991	2025-09-05	2025-10-04
425	361	720	2025-09-06	2025-10-05
426	781	541	2025-09-07	2025-10-06
427	580	15	2025-09-08	2025-10-07
428	672	894	2025-09-09	2025-10-08
429	240	840	2025-09-10	2025-10-09
430	619	736	2025-09-11	2025-10-10
431	153	170	2025-09-12	2025-10-11
432	183	58	2025-09-13	2025-10-12
433	383	964	2025-09-14	2025-10-13
434	521	161	2025-09-15	2025-10-14
435	826	134	2025-09-16	2025-10-15
436	87	753	2025-09-17	2025-10-16
437	587	572	2025-09-18	2025-10-17
438	499	829	2025-09-19	2025-10-18
439	425	899	2025-09-20	2025-10-19
440	818	444	2025-09-21	2025-10-20
441	960	399	2025-09-22	2025-10-21
442	764	809	2025-09-23	2025-10-22
443	433	162	2025-09-24	2025-10-23
444	730	975	2025-09-25	2025-10-24
445	197	319	2025-09-26	2025-10-25
446	494	33	2025-09-27	2025-10-26
447	556	632	2025-09-28	2025-10-27
448	422	150	2025-09-01	2025-09-30
449	898	875	2025-09-02	2025-10-01
450	95	734	2025-09-03	2025-10-02
451	111	909	2025-09-04	2025-10-03
452	502	656	2025-09-05	2025-10-04
453	564	574	2025-09-06	2025-10-05
454	958	763	2025-09-07	2025-10-06
455	383	454	2025-09-08	2025-10-07
456	698	121	2025-09-09	2025-10-08
457	288	617	2025-09-10	2025-10-09
458	982	887	2025-09-11	2025-10-10
459	38	752	2025-09-12	2025-10-11
460	708	13	2025-09-13	2025-10-12
461	447	596	2025-09-14	2025-10-13
462	902	159	2025-09-15	2025-10-14
463	876	76	2025-09-16	2025-10-15
464	272	63	2025-09-17	2025-10-16
465	944	553	2025-09-18	2025-10-17
466	772	504	2025-09-19	2025-10-18
467	169	131	2025-09-20	2025-10-19
468	454	488	2025-09-21	2025-10-20
469	313	301	2025-09-22	2025-10-21
470	493	62	2025-09-23	2025-10-22
471	743	347	2025-09-24	2025-10-23
472	155	706	2025-09-25	2025-10-24
473	653	427	2025-09-26	2025-10-25
474	801	174	2025-09-27	2025-10-26
475	814	977	2025-09-28	2025-10-27
476	559	104	2025-09-01	2025-09-30
477	839	755	2025-09-02	2025-10-01
478	697	304	2025-09-03	2025-10-02
479	999	385	2025-09-04	2025-10-03
480	257	394	2025-09-05	2025-10-04
481	481	49	2025-09-06	2025-10-05
482	219	990	2025-09-07	2025-10-06
483	738	900	2025-09-08	2025-10-07
484	23	901	2025-09-09	2025-10-08
485	212	520	2025-09-10	2025-10-09
486	551	747	2025-09-11	2025-10-10
487	902	26	2025-09-12	2025-10-11
488	619	529	2025-09-13	2025-10-12
489	240	611	2025-09-14	2025-10-13
490	608	359	2025-09-15	2025-10-14
491	88	688	2025-09-16	2025-10-15
492	920	978	2025-09-17	2025-10-16
493	137	218	2025-09-18	2025-10-17
494	851	960	2025-09-19	2025-10-18
495	565	324	2025-09-20	2025-10-19
496	169	285	2025-09-21	2025-10-20
497	340	428	2025-09-22	2025-10-21
498	241	624	2025-09-23	2025-10-22
499	578	702	2025-09-24	2025-10-23
500	121	962	2025-09-25	2025-10-24
501	650	607	2025-09-26	2025-10-25
502	898	986	2025-09-27	2025-10-26
503	163	164	2025-09-28	2025-10-27
504	911	950	2025-09-01	2025-09-30
505	437	433	2025-09-02	2025-10-01
506	81	881	2025-09-03	2025-10-02
507	635	356	2025-09-04	2025-10-03
508	457	615	2025-09-05	2025-10-04
509	574	417	2025-09-06	2025-10-05
510	478	6	2025-09-07	2025-10-06
511	513	638	2025-09-08	2025-10-07
512	349	681	2025-09-09	2025-10-08
513	435	206	2025-09-10	2025-10-09
514	551	776	2025-09-11	2025-10-10
515	530	622	2025-09-12	2025-10-11
516	684	109	2025-09-13	2025-10-12
517	606	696	2025-09-14	2025-10-13
518	613	790	2025-09-15	2025-10-14
519	762	151	2025-09-16	2025-10-15
520	259	367	2025-09-17	2025-10-16
521	20	445	2025-09-18	2025-10-17
522	583	442	2025-09-19	2025-10-18
523	127	315	2025-09-20	2025-10-19
524	619	514	2025-09-21	2025-10-20
525	916	891	2025-09-22	2025-10-21
526	961	113	2025-09-23	2025-10-22
527	55	187	2025-09-24	2025-10-23
528	723	77	2025-09-25	2025-10-24
529	211	582	2025-09-26	2025-10-25
530	231	805	2025-09-27	2025-10-26
531	851	509	2025-09-28	2025-10-27
532	259	340	2025-09-01	2025-09-30
533	629	124	2025-09-02	2025-10-01
534	289	274	2025-09-03	2025-10-02
535	535	867	2025-09-04	2025-10-03
536	652	172	2025-09-05	2025-10-04
537	412	881	2025-09-06	2025-10-05
538	816	127	2025-09-07	2025-10-06
539	840	278	2025-09-08	2025-10-07
540	513	912	2025-09-09	2025-10-08
541	646	661	2025-09-10	2025-10-09
542	867	131	2025-09-11	2025-10-10
543	836	648	2025-09-12	2025-10-11
544	766	657	2025-09-13	2025-10-12
545	916	943	2025-09-14	2025-10-13
546	976	861	2025-09-15	2025-10-14
547	721	94	2025-09-16	2025-10-15
548	807	112	2025-09-17	2025-10-16
549	460	479	2025-09-18	2025-10-17
550	882	635	2025-09-19	2025-10-18
551	214	456	2025-09-20	2025-10-19
552	680	829	2025-09-21	2025-10-20
553	776	222	2025-09-22	2025-10-21
554	468	283	2025-09-23	2025-10-22
555	325	459	2025-09-24	2025-10-23
556	673	471	2025-09-25	2025-10-24
557	855	67	2025-09-26	2025-10-25
558	501	147	2025-09-27	2025-10-26
559	687	638	2025-09-28	2025-10-27
560	115	187	2025-09-01	2025-09-30
561	942	336	2025-09-02	2025-10-01
562	994	117	2025-09-03	2025-10-02
563	537	339	2025-09-04	2025-10-03
564	995	738	2025-09-05	2025-10-04
565	606	24	2025-09-06	2025-10-05
566	811	860	2025-09-07	2025-10-06
567	259	684	2025-09-08	2025-10-07
568	229	935	2025-09-09	2025-10-08
569	795	459	2025-09-10	2025-10-09
570	909	821	2025-09-11	2025-10-10
571	186	628	2025-09-12	2025-10-11
572	292	612	2025-09-13	2025-10-12
573	341	582	2025-09-14	2025-10-13
574	909	181	2025-09-15	2025-10-14
575	420	399	2025-09-16	2025-10-15
576	275	420	2025-09-17	2025-10-16
577	858	83	2025-09-18	2025-10-17
578	493	973	2025-09-19	2025-10-18
579	77	115	2025-09-20	2025-10-19
580	161	152	2025-09-21	2025-10-20
581	157	141	2025-09-22	2025-10-21
582	838	634	2025-09-23	2025-10-22
583	978	422	2025-09-24	2025-10-23
584	512	679	2025-09-25	2025-10-24
585	70	254	2025-09-26	2025-10-25
586	531	29	2025-09-27	2025-10-26
587	794	757	2025-09-28	2025-10-27
588	896	810	2025-09-01	2025-09-30
589	467	770	2025-09-02	2025-10-01
590	27	366	2025-09-03	2025-10-02
591	941	904	2025-09-04	2025-10-03
592	824	37	2025-09-05	2025-10-04
593	563	804	2025-09-06	2025-10-05
594	836	286	2025-09-07	2025-10-06
595	91	535	2025-09-08	2025-10-07
596	12	642	2025-09-09	2025-10-08
597	88	345	2025-09-10	2025-10-09
598	466	159	2025-09-11	2025-10-10
599	676	650	2025-09-12	2025-10-11
600	533	602	2025-09-13	2025-10-12
601	880	957	2025-09-14	2025-10-13
602	279	32	2025-09-15	2025-10-14
603	745	386	2025-09-16	2025-10-15
604	264	496	2025-09-17	2025-10-16
605	795	752	2025-09-18	2025-10-17
606	489	736	2025-09-19	2025-10-18
607	153	615	2025-09-20	2025-10-19
608	795	528	2025-09-21	2025-10-20
609	581	243	2025-09-22	2025-10-21
610	827	373	2025-09-23	2025-10-22
611	121	783	2025-09-24	2025-10-23
612	473	362	2025-09-25	2025-10-24
613	679	771	2025-09-26	2025-10-25
614	972	152	2025-09-27	2025-10-26
615	58	821	2025-09-28	2025-10-27
616	616	788	2025-09-01	2025-09-30
617	57	154	2025-09-02	2025-10-01
618	412	289	2025-09-03	2025-10-02
619	832	370	2025-09-04	2025-10-03
620	498	319	2025-09-05	2025-10-04
621	716	446	2025-09-06	2025-10-05
622	531	601	2025-09-07	2025-10-06
623	842	323	2025-09-08	2025-10-07
624	226	792	2025-09-09	2025-10-08
625	46	43	2025-09-10	2025-10-09
626	655	637	2025-09-11	2025-10-10
627	497	375	2025-09-12	2025-10-11
628	601	234	2025-09-13	2025-10-12
629	272	439	2025-09-14	2025-10-13
630	790	329	2025-09-15	2025-10-14
631	931	540	2025-09-16	2025-10-15
632	76	28	2025-09-17	2025-10-16
633	435	706	2025-09-18	2025-10-17
634	433	357	2025-09-19	2025-10-18
635	380	615	2025-09-20	2025-10-19
636	377	345	2025-09-21	2025-10-20
637	882	585	2025-09-22	2025-10-21
638	495	902	2025-09-23	2025-10-22
639	9	954	2025-09-24	2025-10-23
640	322	458	2025-09-25	2025-10-24
641	242	762	2025-09-26	2025-10-25
642	657	549	2025-09-27	2025-10-26
643	171	222	2025-09-28	2025-10-27
644	901	555	2025-09-01	2025-09-30
645	69	991	2025-09-02	2025-10-01
646	909	49	2025-09-03	2025-10-02
647	292	6	2025-09-04	2025-10-03
648	25	122	2025-09-05	2025-10-04
649	803	553	2025-09-06	2025-10-05
650	999	527	2025-09-07	2025-10-06
651	365	107	2025-09-08	2025-10-07
652	870	992	2025-09-09	2025-10-08
653	44	297	2025-09-10	2025-10-09
654	547	818	2025-09-11	2025-10-10
655	771	712	2025-09-12	2025-10-11
656	810	730	2025-09-13	2025-10-12
657	370	968	2025-09-14	2025-10-13
658	21	635	2025-09-15	2025-10-14
659	127	123	2025-09-16	2025-10-15
660	713	482	2025-09-17	2025-10-16
661	439	438	2025-09-18	2025-10-17
662	443	219	2025-09-19	2025-10-18
663	816	455	2025-09-20	2025-10-19
664	356	772	2025-09-21	2025-10-20
665	133	759	2025-09-22	2025-10-21
666	850	121	2025-09-23	2025-10-22
667	883	30	2025-09-24	2025-10-23
668	447	514	2025-09-25	2025-10-24
669	625	648	2025-09-26	2025-10-25
670	153	751	2025-09-27	2025-10-26
671	491	814	2025-09-28	2025-10-27
672	515	738	2025-09-01	2025-09-30
673	623	370	2025-09-02	2025-10-01
674	390	770	2025-09-03	2025-10-02
675	312	120	2025-09-04	2025-10-03
676	860	130	2025-09-05	2025-10-04
677	73	40	2025-09-06	2025-10-05
678	307	435	2025-09-07	2025-10-06
679	583	92	2025-09-08	2025-10-07
680	560	780	2025-09-09	2025-10-08
681	417	451	2025-09-10	2025-10-09
682	355	607	2025-09-11	2025-10-10
683	850	1000	2025-09-12	2025-10-11
684	387	267	2025-09-13	2025-10-12
685	135	161	2025-09-14	2025-10-13
686	151	982	2025-09-15	2025-10-14
687	393	981	2025-09-16	2025-10-15
688	228	7	2025-09-17	2025-10-16
689	458	934	2025-09-18	2025-10-17
690	644	832	2025-09-19	2025-10-18
691	413	711	2025-09-20	2025-10-19
692	807	19	2025-09-21	2025-10-20
693	971	785	2025-09-22	2025-10-21
694	549	391	2025-09-23	2025-10-22
695	938	162	2025-09-24	2025-10-23
696	153	503	2025-09-25	2025-10-24
697	333	525	2025-09-26	2025-10-25
698	171	823	2025-09-27	2025-10-26
699	847	331	2025-09-28	2025-10-27
700	776	195	2025-09-01	2025-09-30
701	408	338	2025-09-02	2025-10-01
702	288	417	2025-09-03	2025-10-02
703	73	803	2025-09-04	2025-10-03
704	550	372	2025-09-05	2025-10-04
705	744	128	2025-09-06	2025-10-05
706	392	546	2025-09-07	2025-10-06
707	648	650	2025-09-08	2025-10-07
708	389	89	2025-09-09	2025-10-08
709	191	672	2025-09-10	2025-10-09
710	179	507	2025-09-11	2025-10-10
711	517	356	2025-09-12	2025-10-11
712	866	440	2025-09-13	2025-10-12
713	753	338	2025-09-14	2025-10-13
714	554	274	2025-09-15	2025-10-14
715	18	795	2025-09-16	2025-10-15
716	886	861	2025-09-17	2025-10-16
717	587	141	2025-09-18	2025-10-17
718	134	933	2025-09-19	2025-10-18
719	746	111	2025-09-20	2025-10-19
720	768	734	2025-09-21	2025-10-20
721	994	400	2025-09-22	2025-10-21
722	376	188	2025-09-23	2025-10-22
723	855	255	2025-09-24	2025-10-23
724	674	352	2025-09-25	2025-10-24
725	311	890	2025-09-26	2025-10-25
726	406	323	2025-09-27	2025-10-26
727	534	750	2025-09-28	2025-10-27
728	757	45	2025-09-01	2025-09-30
729	868	44	2025-09-02	2025-10-01
730	159	288	2025-09-03	2025-10-02
731	603	250	2025-09-04	2025-10-03
732	186	665	2025-09-05	2025-10-04
733	947	403	2025-09-06	2025-10-05
734	519	710	2025-09-07	2025-10-06
735	552	100	2025-09-08	2025-10-07
736	634	145	2025-09-09	2025-10-08
737	615	484	2025-09-10	2025-10-09
738	954	476	2025-09-11	2025-10-10
739	516	483	2025-09-12	2025-10-11
740	664	892	2025-09-13	2025-10-12
741	777	335	2025-09-14	2025-10-13
742	170	890	2025-09-15	2025-10-14
743	462	614	2025-09-16	2025-10-15
744	768	426	2025-09-17	2025-10-16
745	680	141	2025-09-18	2025-10-17
746	274	504	2025-09-19	2025-10-18
747	826	981	2025-09-20	2025-10-19
748	83	330	2025-09-21	2025-10-20
749	195	433	2025-09-22	2025-10-21
750	731	274	2025-09-23	2025-10-22
751	448	267	2025-09-24	2025-10-23
752	746	483	2025-09-25	2025-10-24
753	261	940	2025-09-26	2025-10-25
754	798	27	2025-09-27	2025-10-26
755	518	307	2025-09-28	2025-10-27
756	153	261	2025-09-01	2025-09-30
757	395	811	2025-09-02	2025-10-01
758	261	850	2025-09-03	2025-10-02
759	728	560	2025-09-04	2025-10-03
760	846	9	2025-09-05	2025-10-04
761	414	40	2025-09-06	2025-10-05
762	752	894	2025-09-07	2025-10-06
763	607	916	2025-09-08	2025-10-07
764	382	480	2025-09-09	2025-10-08
765	931	770	2025-09-10	2025-10-09
766	533	419	2025-09-11	2025-10-10
767	675	87	2025-09-12	2025-10-11
768	399	885	2025-09-13	2025-10-12
769	964	630	2025-09-14	2025-10-13
770	507	410	2025-09-15	2025-10-14
771	741	58	2025-09-16	2025-10-15
772	647	46	2025-09-17	2025-10-16
773	351	868	2025-09-18	2025-10-17
774	646	947	2025-09-19	2025-10-18
775	157	239	2025-09-20	2025-10-19
776	504	256	2025-09-21	2025-10-20
777	870	928	2025-09-22	2025-10-21
778	134	780	2025-09-23	2025-10-22
779	480	912	2025-09-24	2025-10-23
780	942	209	2025-09-25	2025-10-24
781	856	939	2025-09-26	2025-10-25
782	268	960	2025-09-27	2025-10-26
783	338	456	2025-09-28	2025-10-27
784	682	306	2025-09-01	2025-09-30
785	966	663	2025-09-02	2025-10-01
786	312	198	2025-09-03	2025-10-02
787	739	243	2025-09-04	2025-10-03
788	38	809	2025-09-05	2025-10-04
789	366	157	2025-09-06	2025-10-05
790	301	835	2025-09-07	2025-10-06
791	417	370	2025-09-08	2025-10-07
792	28	891	2025-09-09	2025-10-08
793	233	338	2025-09-10	2025-10-09
794	208	4	2025-09-11	2025-10-10
795	110	441	2025-09-12	2025-10-11
796	116	770	2025-09-13	2025-10-12
797	29	589	2025-09-14	2025-10-13
798	685	960	2025-09-15	2025-10-14
799	331	797	2025-09-16	2025-10-15
800	184	55	2025-09-17	2025-10-16
801	464	622	2025-09-18	2025-10-17
802	173	592	2025-09-19	2025-10-18
803	681	474	2025-09-20	2025-10-19
804	218	53	2025-09-21	2025-10-20
805	153	501	2025-09-22	2025-10-21
806	910	973	2025-09-23	2025-10-22
807	515	486	2025-09-24	2025-10-23
808	405	82	2025-09-25	2025-10-24
809	34	133	2025-09-26	2025-10-25
810	440	625	2025-09-27	2025-10-26
811	542	357	2025-09-28	2025-10-27
812	917	174	2025-09-01	2025-09-30
813	851	21	2025-09-02	2025-10-01
814	465	812	2025-09-03	2025-10-02
815	56	415	2025-09-04	2025-10-03
816	635	171	2025-09-05	2025-10-04
817	523	186	2025-09-06	2025-10-05
818	238	431	2025-09-07	2025-10-06
819	922	938	2025-09-08	2025-10-07
820	647	732	2025-09-09	2025-10-08
821	3	688	2025-09-10	2025-10-09
822	153	305	2025-09-11	2025-10-10
823	529	198	2025-09-12	2025-10-11
824	827	389	2025-09-13	2025-10-12
825	65	689	2025-09-14	2025-10-13
826	837	419	2025-09-15	2025-10-14
827	707	218	2025-09-16	2025-10-15
828	281	89	2025-09-17	2025-10-16
829	587	233	2025-09-18	2025-10-17
830	994	768	2025-09-19	2025-10-18
831	260	837	2025-09-20	2025-10-19
832	705	762	2025-09-21	2025-10-20
833	896	274	2025-09-22	2025-10-21
834	201	937	2025-09-23	2025-10-22
835	761	537	2025-09-24	2025-10-23
836	230	903	2025-09-25	2025-10-24
837	877	922	2025-09-26	2025-10-25
838	129	60	2025-09-27	2025-10-26
839	767	472	2025-09-28	2025-10-27
840	749	314	2025-09-01	2025-09-30
841	494	692	2025-09-02	2025-10-01
842	258	279	2025-09-03	2025-10-02
843	743	392	2025-09-04	2025-10-03
844	172	890	2025-09-05	2025-10-04
845	5	642	2025-09-06	2025-10-05
846	92	849	2025-09-07	2025-10-06
847	115	796	2025-09-08	2025-10-07
848	613	941	2025-09-09	2025-10-08
849	121	467	2025-09-10	2025-10-09
850	222	150	2025-09-11	2025-10-10
851	138	662	2025-09-12	2025-10-11
852	649	323	2025-09-13	2025-10-12
853	822	635	2025-09-14	2025-10-13
854	625	816	2025-09-15	2025-10-14
855	9	92	2025-09-16	2025-10-15
856	1000	602	2025-09-17	2025-10-16
857	234	717	2025-09-18	2025-10-17
858	607	329	2025-09-19	2025-10-18
859	599	307	2025-09-20	2025-10-19
860	749	633	2025-09-21	2025-10-20
861	404	420	2025-09-22	2025-10-21
862	43	577	2025-09-23	2025-10-22
863	921	532	2025-09-24	2025-10-23
864	638	605	2025-09-25	2025-10-24
865	216	8	2025-09-26	2025-10-25
866	225	333	2025-09-27	2025-10-26
867	206	86	2025-09-28	2025-10-27
868	655	477	2025-09-01	2025-09-30
869	775	401	2025-09-02	2025-10-01
870	279	568	2025-09-03	2025-10-02
871	30	377	2025-09-04	2025-10-03
872	107	54	2025-09-05	2025-10-04
873	539	212	2025-09-06	2025-10-05
874	153	948	2025-09-07	2025-10-06
875	871	53	2025-09-08	2025-10-07
876	504	927	2025-09-09	2025-10-08
877	391	377	2025-09-10	2025-10-09
878	220	66	2025-09-11	2025-10-10
879	288	67	2025-09-12	2025-10-11
880	87	998	2025-09-13	2025-10-12
881	649	380	2025-09-14	2025-10-13
882	967	389	2025-09-15	2025-10-14
883	947	161	2025-09-16	2025-10-15
884	267	973	2025-09-17	2025-10-16
885	897	933	2025-09-18	2025-10-17
886	296	864	2025-09-19	2025-10-18
887	410	412	2025-09-20	2025-10-19
888	311	752	2025-09-21	2025-10-20
889	227	441	2025-09-22	2025-10-21
890	238	859	2025-09-23	2025-10-22
891	569	956	2025-09-24	2025-10-23
892	365	964	2025-09-25	2025-10-24
893	781	786	2025-09-26	2025-10-25
894	444	853	2025-09-27	2025-10-26
895	779	868	2025-09-28	2025-10-27
896	314	148	2025-09-01	2025-09-30
897	526	64	2025-09-02	2025-10-01
898	463	1000	2025-09-03	2025-10-02
899	361	804	2025-09-04	2025-10-03
900	466	483	2025-09-05	2025-10-04
901	315	703	2025-09-06	2025-10-05
902	439	784	2025-09-07	2025-10-06
903	672	206	2025-09-08	2025-10-07
904	946	457	2025-09-09	2025-10-08
905	327	676	2025-09-10	2025-10-09
906	962	950	2025-09-11	2025-10-10
907	976	745	2025-09-12	2025-10-11
908	255	614	2025-09-13	2025-10-12
909	74	153	2025-09-14	2025-10-13
910	950	472	2025-09-15	2025-10-14
911	969	555	2025-09-16	2025-10-15
912	165	447	2025-09-17	2025-10-16
913	805	111	2025-09-18	2025-10-17
914	115	19	2025-09-19	2025-10-18
915	22	666	2025-09-20	2025-10-19
916	60	943	2025-09-21	2025-10-20
917	639	879	2025-09-22	2025-10-21
918	828	584	2025-09-23	2025-10-22
919	709	975	2025-09-24	2025-10-23
920	765	266	2025-09-25	2025-10-24
921	6	570	2025-09-26	2025-10-25
922	87	48	2025-09-27	2025-10-26
923	859	497	2025-09-28	2025-10-27
924	230	232	2025-09-01	2025-09-30
925	193	143	2025-09-02	2025-10-01
926	495	189	2025-09-03	2025-10-02
927	753	112	2025-09-04	2025-10-03
928	772	196	2025-09-05	2025-10-04
929	417	438	2025-09-06	2025-10-05
930	591	952	2025-09-07	2025-10-06
931	353	943	2025-09-08	2025-10-07
932	146	445	2025-09-09	2025-10-08
933	772	652	2025-09-10	2025-10-09
934	571	193	2025-09-11	2025-10-10
935	431	658	2025-09-12	2025-10-11
936	377	491	2025-09-13	2025-10-12
937	409	706	2025-09-14	2025-10-13
938	581	781	2025-09-15	2025-10-14
939	97	263	2025-09-16	2025-10-15
940	326	698	2025-09-17	2025-10-16
941	990	932	2025-09-18	2025-10-17
942	505	941	2025-09-19	2025-10-18
943	615	69	2025-09-20	2025-10-19
944	665	703	2025-09-21	2025-10-20
945	441	807	2025-09-22	2025-10-21
946	307	244	2025-09-23	2025-10-22
947	952	365	2025-09-24	2025-10-23
948	126	837	2025-09-25	2025-10-24
949	997	326	2025-09-26	2025-10-25
950	795	89	2025-09-27	2025-10-26
951	429	985	2025-09-28	2025-10-27
952	94	341	2025-09-01	2025-09-30
953	121	507	2025-09-02	2025-10-01
954	666	257	2025-09-03	2025-10-02
955	668	223	2025-09-04	2025-10-03
956	965	902	2025-09-05	2025-10-04
957	580	380	2025-09-06	2025-10-05
958	325	436	2025-09-07	2025-10-06
959	38	36	2025-09-08	2025-10-07
960	191	216	2025-09-09	2025-10-08
961	445	707	2025-09-10	2025-10-09
962	373	818	2025-09-11	2025-10-10
963	866	728	2025-09-12	2025-10-11
964	288	146	2025-09-13	2025-10-12
965	833	483	2025-09-14	2025-10-13
966	228	288	2025-09-15	2025-10-14
967	258	423	2025-09-16	2025-10-15
968	950	175	2025-09-17	2025-10-16
969	154	214	2025-09-18	2025-10-17
970	780	848	2025-09-19	2025-10-18
971	675	273	2025-09-20	2025-10-19
972	131	380	2025-09-21	2025-10-20
973	86	215	2025-09-22	2025-10-21
974	84	467	2025-09-23	2025-10-22
975	371	501	2025-09-24	2025-10-23
976	600	304	2025-09-25	2025-10-24
977	462	508	2025-09-26	2025-10-25
978	994	38	2025-09-27	2025-10-26
979	954	256	2025-09-28	2025-10-27
980	766	804	2025-09-01	2025-09-30
981	33	606	2025-09-02	2025-10-01
982	983	849	2025-09-03	2025-10-02
983	108	520	2025-09-04	2025-10-03
984	754	209	2025-09-05	2025-10-04
985	885	93	2025-09-06	2025-10-05
986	7	315	2025-09-07	2025-10-06
987	137	191	2025-09-08	2025-10-07
988	492	950	2025-09-09	2025-10-08
989	642	602	2025-09-10	2025-10-09
990	24	638	2025-09-11	2025-10-10
991	721	364	2025-09-12	2025-10-11
992	191	296	2025-09-13	2025-10-12
993	650	636	2025-09-14	2025-10-13
994	341	486	2025-09-15	2025-10-14
995	209	875	2025-09-16	2025-10-15
996	569	511	2025-09-17	2025-10-16
997	712	322	2025-09-18	2025-10-17
998	516	700	2025-09-19	2025-10-18
999	912	453	2025-09-20	2025-10-19
1000	911	56	2025-09-21	2025-10-20
\.


--
-- TOC entry 4935 (class 0 OID 0)
-- Dependencies: 219
-- Name: kamar_id_kamar_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.kamar_id_kamar_seq', 1000, true);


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

SELECT pg_catalog.setval('public.penyewa_id_penyewa_seq', 1000, true);


--
-- TOC entry 4938 (class 0 OID 0)
-- Dependencies: 221
-- Name: sewa_id_sewa_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sewa_id_sewa_seq', 1000, true);


--
-- TOC entry 4766 (class 2606 OID 16998)
-- Name: kamar kamar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kamar
    ADD CONSTRAINT kamar_pkey PRIMARY KEY (id_kamar);


--
-- TOC entry 4770 (class 2606 OID 17024)
-- Name: metode_pembayaran metode_pembayaran_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.metode_pembayaran
    ADD CONSTRAINT metode_pembayaran_pkey PRIMARY KEY (id_metode);


--
-- TOC entry 4764 (class 2606 OID 16989)
-- Name: penyewa penyewa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.penyewa
    ADD CONSTRAINT penyewa_pkey PRIMARY KEY (id_penyewa);


--
-- TOC entry 4768 (class 2606 OID 17005)
-- Name: sewa sewa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sewa
    ADD CONSTRAINT sewa_pkey PRIMARY KEY (id_sewa);


--
-- TOC entry 4771 (class 2606 OID 17011)
-- Name: sewa sewa_id_kamar_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sewa
    ADD CONSTRAINT sewa_id_kamar_fkey FOREIGN KEY (id_kamar) REFERENCES public.kamar(id_kamar) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4772 (class 2606 OID 17006)
-- Name: sewa sewa_id_penyewa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sewa
    ADD CONSTRAINT sewa_id_penyewa_fkey FOREIGN KEY (id_penyewa) REFERENCES public.penyewa(id_penyewa) ON UPDATE CASCADE ON DELETE CASCADE;


-- Completed on 2025-10-22 19:20:19

--
-- PostgreSQL database dump complete
--

\unrestrict x1j7rjNwlYPBBCJq2NjeHMTvxeeuM1PPhZ266fUfWO0tuJP8oxpPyQwulE6vAUs


--
-- PostgreSQL database dump
--

\restrict 58KSThg2SIsqWp3P1QqzCfJaaEPEfrmXXc0p6g3Hmah7p2dWdgn9F2KOvLax9t3

-- Dumped from database version 18.2
-- Dumped by pg_dump version 18.2

-- Started on 2026-06-06 10:31:45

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

--
-- TOC entry 8 (class 2615 OID 46540)
-- Name: topology; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA topology;


ALTER SCHEMA topology OWNER TO postgres;

--
-- TOC entry 6113 (class 0 OID 0)
-- Dependencies: 8
-- Name: SCHEMA topology; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA topology IS 'PostGIS Topology schema';


--
-- TOC entry 2 (class 3079 OID 45458)
-- Name: postgis; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis WITH SCHEMA public;


--
-- TOC entry 6114 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION postgis; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis IS 'PostGIS geometry and geography spatial types and functions';


--
-- TOC entry 3 (class 3079 OID 46541)
-- Name: postgis_topology; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis_topology WITH SCHEMA topology;


--
-- TOC entry 6115 (class 0 OID 0)
-- Dependencies: 3
-- Name: EXTENSION postgis_topology; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis_topology IS 'PostGIS topology spatial types and functions';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 244 (class 1259 OID 46819)
-- Name: cartografia_catastral; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cartografia_catastral (
    id integer NOT NULL,
    unidad_espacial_id integer,
    tipo_mapa character varying(50),
    escala integer,
    fecha_creacion date,
    fecha_actualizacion date,
    archivo_shape character varying(500),
    archivo_geotiff character varying(500),
    geom public.geometry(Geometry,9377),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.cartografia_catastral OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 46818)
-- Name: cartografia_catastral_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cartografia_catastral_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cartografia_catastral_id_seq OWNER TO postgres;

--
-- TOC entry 6116 (class 0 OID 0)
-- Dependencies: 243
-- Name: cartografia_catastral_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cartografia_catastral_id_seq OWNED BY public.cartografia_catastral.id;


--
-- TOC entry 240 (class 1259 OID 46784)
-- Name: derechos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.derechos (
    id integer NOT NULL,
    interesado_id integer,
    unidad_espacial_id integer,
    tipo_derecho character varying(50),
    porcentaje_participacion numeric(5,2),
    fecha_adquisicion date,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.derechos OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 46783)
-- Name: derechos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.derechos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.derechos_id_seq OWNER TO postgres;

--
-- TOC entry 6117 (class 0 OID 0)
-- Dependencies: 239
-- Name: derechos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.derechos_id_seq OWNED BY public.derechos.id;


--
-- TOC entry 238 (class 1259 OID 46770)
-- Name: interesados; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.interesados (
    id integer NOT NULL,
    tipo_documento character varying(20),
    numero_documento character varying(50) NOT NULL,
    primer_nombre character varying(100),
    segundo_nombre character varying(100),
    primer_apellido character varying(100),
    segundo_apellido character varying(100),
    razon_social character varying(200),
    direccion text,
    telefono character varying(20),
    email character varying(200),
    tipo_persona character varying(20),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.interesados OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 46769)
-- Name: interesados_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.interesados_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.interesados_id_seq OWNER TO postgres;

--
-- TOC entry 6118 (class 0 OID 0)
-- Dependencies: 237
-- Name: interesados_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.interesados_id_seq OWNED BY public.interesados.id;


--
-- TOC entry 242 (class 1259 OID 46803)
-- Name: topografia_representacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.topografia_representacion (
    id integer NOT NULL,
    unidad_espacial_id integer,
    tipo_levantamiento character varying(50),
    fecha_levantamiento date,
    tecnica_medicion character varying(100),
    precision_horizontal numeric(10,3),
    precision_vertical numeric(10,3),
    archivo_plano character varying(500),
    archivo_nube_puntos character varying(500),
    geom public.geometry(MultiLineString,9377),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.topografia_representacion OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 46802)
-- Name: topografia_representacion_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.topografia_representacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.topografia_representacion_id_seq OWNER TO postgres;

--
-- TOC entry 6119 (class 0 OID 0)
-- Dependencies: 241
-- Name: topografia_representacion_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.topografia_representacion_id_seq OWNED BY public.topografia_representacion.id;


--
-- TOC entry 234 (class 1259 OID 46730)
-- Name: unidad_administrativa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.unidad_administrativa (
    id integer NOT NULL,
    codigo character varying(50) NOT NULL,
    nombre character varying(200) NOT NULL,
    tipo character varying(50),
    nivel integer,
    padre_id integer,
    geom public.geometry(MultiPolygon,9377),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.unidad_administrativa OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 46729)
-- Name: unidad_administrativa_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.unidad_administrativa_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.unidad_administrativa_id_seq OWNER TO postgres;

--
-- TOC entry 6120 (class 0 OID 0)
-- Dependencies: 233
-- Name: unidad_administrativa_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.unidad_administrativa_id_seq OWNED BY public.unidad_administrativa.id;


--
-- TOC entry 236 (class 1259 OID 46751)
-- Name: unidad_espacial; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.unidad_espacial (
    id integer NOT NULL,
    folio_matricula character varying(50),
    codigo_predial character varying(50),
    direccion text,
    area_terreno numeric(15,2),
    area_construida numeric(15,2),
    numero_habitantes integer,
    numero_edificaciones integer,
    unidad_administrativa_id integer,
    geom public.geometry(MultiPolygon,9377),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.unidad_espacial OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 46750)
-- Name: unidad_espacial_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.unidad_espacial_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.unidad_espacial_id_seq OWNER TO postgres;

--
-- TOC entry 6121 (class 0 OID 0)
-- Dependencies: 235
-- Name: unidad_espacial_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.unidad_espacial_id_seq OWNED BY public.unidad_espacial.id;


--
-- TOC entry 5903 (class 2604 OID 46822)
-- Name: cartografia_catastral id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cartografia_catastral ALTER COLUMN id SET DEFAULT nextval('public.cartografia_catastral_id_seq'::regclass);


--
-- TOC entry 5899 (class 2604 OID 46787)
-- Name: derechos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.derechos ALTER COLUMN id SET DEFAULT nextval('public.derechos_id_seq'::regclass);


--
-- TOC entry 5897 (class 2604 OID 46773)
-- Name: interesados id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.interesados ALTER COLUMN id SET DEFAULT nextval('public.interesados_id_seq'::regclass);


--
-- TOC entry 5901 (class 2604 OID 46806)
-- Name: topografia_representacion id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.topografia_representacion ALTER COLUMN id SET DEFAULT nextval('public.topografia_representacion_id_seq'::regclass);


--
-- TOC entry 5891 (class 2604 OID 46733)
-- Name: unidad_administrativa id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unidad_administrativa ALTER COLUMN id SET DEFAULT nextval('public.unidad_administrativa_id_seq'::regclass);


--
-- TOC entry 5894 (class 2604 OID 46754)
-- Name: unidad_espacial id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unidad_espacial ALTER COLUMN id SET DEFAULT nextval('public.unidad_espacial_id_seq'::regclass);


--
-- TOC entry 6107 (class 0 OID 46819)
-- Dependencies: 244
-- Data for Name: cartografia_catastral; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cartografia_catastral (id, unidad_espacial_id, tipo_mapa, escala, fecha_creacion, fecha_actualizacion, archivo_shape, archivo_geotiff, geom, created_at) FROM stdin;
\.


--
-- TOC entry 6103 (class 0 OID 46784)
-- Dependencies: 240
-- Data for Name: derechos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.derechos (id, interesado_id, unidad_espacial_id, tipo_derecho, porcentaje_participacion, fecha_adquisicion, created_at) FROM stdin;
\.


--
-- TOC entry 6101 (class 0 OID 46770)
-- Dependencies: 238
-- Data for Name: interesados; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.interesados (id, tipo_documento, numero_documento, primer_nombre, segundo_nombre, primer_apellido, segundo_apellido, razon_social, direccion, telefono, email, tipo_persona, created_at) FROM stdin;
\.


--
-- TOC entry 5883 (class 0 OID 45777)
-- Dependencies: 223
-- Data for Name: spatial_ref_sys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spatial_ref_sys (srid, auth_name, auth_srid, srtext, proj4text) FROM stdin;
\.


--
-- TOC entry 6105 (class 0 OID 46803)
-- Dependencies: 242
-- Data for Name: topografia_representacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.topografia_representacion (id, unidad_espacial_id, tipo_levantamiento, fecha_levantamiento, tecnica_medicion, precision_horizontal, precision_vertical, archivo_plano, archivo_nube_puntos, geom, created_at) FROM stdin;
\.


--
-- TOC entry 6097 (class 0 OID 46730)
-- Dependencies: 234
-- Data for Name: unidad_administrativa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.unidad_administrativa (id, codigo, nombre, tipo, nivel, padre_id, geom, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 6099 (class 0 OID 46751)
-- Dependencies: 236
-- Data for Name: unidad_espacial; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.unidad_espacial (id, folio_matricula, codigo_predial, direccion, area_terreno, area_construida, numero_habitantes, numero_edificaciones, unidad_administrativa_id, geom, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5885 (class 0 OID 46543)
-- Dependencies: 228
-- Data for Name: topology; Type: TABLE DATA; Schema: topology; Owner: postgres
--

COPY topology.topology (id, name, srid, "precision", hasz, useslargeids) FROM stdin;
\.


--
-- TOC entry 5886 (class 0 OID 46562)
-- Dependencies: 229
-- Data for Name: layer; Type: TABLE DATA; Schema: topology; Owner: postgres
--

COPY topology.layer (topology_id, layer_id, schema_name, table_name, feature_column, feature_type, level, child_id) FROM stdin;
\.


--
-- TOC entry 6122 (class 0 OID 0)
-- Dependencies: 243
-- Name: cartografia_catastral_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cartografia_catastral_id_seq', 1, false);


--
-- TOC entry 6123 (class 0 OID 0)
-- Dependencies: 239
-- Name: derechos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.derechos_id_seq', 1, false);


--
-- TOC entry 6124 (class 0 OID 0)
-- Dependencies: 237
-- Name: interesados_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.interesados_id_seq', 1, false);


--
-- TOC entry 6125 (class 0 OID 0)
-- Dependencies: 241
-- Name: topografia_representacion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.topografia_representacion_id_seq', 1, false);


--
-- TOC entry 6126 (class 0 OID 0)
-- Dependencies: 233
-- Name: unidad_administrativa_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.unidad_administrativa_id_seq', 1, false);


--
-- TOC entry 6127 (class 0 OID 0)
-- Dependencies: 235
-- Name: unidad_espacial_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.unidad_espacial_id_seq', 1, false);


--
-- TOC entry 6128 (class 0 OID 0)
-- Dependencies: 227
-- Name: topology_id_seq; Type: SEQUENCE SET; Schema: topology; Owner: postgres
--

SELECT pg_catalog.setval('topology.topology_id_seq', 1, false);


--
-- TOC entry 5936 (class 2606 OID 46828)
-- Name: cartografia_catastral cartografia_catastral_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cartografia_catastral
    ADD CONSTRAINT cartografia_catastral_pkey PRIMARY KEY (id);


--
-- TOC entry 5931 (class 2606 OID 46791)
-- Name: derechos derechos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.derechos
    ADD CONSTRAINT derechos_pkey PRIMARY KEY (id);


--
-- TOC entry 5927 (class 2606 OID 46782)
-- Name: interesados interesados_numero_documento_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.interesados
    ADD CONSTRAINT interesados_numero_documento_key UNIQUE (numero_documento);


--
-- TOC entry 5929 (class 2606 OID 46780)
-- Name: interesados interesados_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.interesados
    ADD CONSTRAINT interesados_pkey PRIMARY KEY (id);


--
-- TOC entry 5934 (class 2606 OID 46812)
-- Name: topografia_representacion topografia_representacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.topografia_representacion
    ADD CONSTRAINT topografia_representacion_pkey PRIMARY KEY (id);


--
-- TOC entry 5918 (class 2606 OID 46744)
-- Name: unidad_administrativa unidad_administrativa_codigo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unidad_administrativa
    ADD CONSTRAINT unidad_administrativa_codigo_key UNIQUE (codigo);


--
-- TOC entry 5920 (class 2606 OID 46742)
-- Name: unidad_administrativa unidad_administrativa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unidad_administrativa
    ADD CONSTRAINT unidad_administrativa_pkey PRIMARY KEY (id);


--
-- TOC entry 5923 (class 2606 OID 46763)
-- Name: unidad_espacial unidad_espacial_folio_matricula_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unidad_espacial
    ADD CONSTRAINT unidad_espacial_folio_matricula_key UNIQUE (folio_matricula);


--
-- TOC entry 5925 (class 2606 OID 46761)
-- Name: unidad_espacial unidad_espacial_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unidad_espacial
    ADD CONSTRAINT unidad_espacial_pkey PRIMARY KEY (id);


--
-- TOC entry 5937 (class 1259 OID 46837)
-- Name: idx_cartografia_geom; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_cartografia_geom ON public.cartografia_catastral USING gist (geom);


--
-- TOC entry 5932 (class 1259 OID 46836)
-- Name: idx_topografia_geom; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_topografia_geom ON public.topografia_representacion USING gist (geom);


--
-- TOC entry 5916 (class 1259 OID 46834)
-- Name: idx_unidad_administrativa_geom; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_unidad_administrativa_geom ON public.unidad_administrativa USING gist (geom);


--
-- TOC entry 5921 (class 1259 OID 46835)
-- Name: idx_unidad_espacial_geom; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_unidad_espacial_geom ON public.unidad_espacial USING gist (geom);


--
-- TOC entry 5943 (class 2606 OID 46829)
-- Name: cartografia_catastral cartografia_catastral_unidad_espacial_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cartografia_catastral
    ADD CONSTRAINT cartografia_catastral_unidad_espacial_id_fkey FOREIGN KEY (unidad_espacial_id) REFERENCES public.unidad_espacial(id);


--
-- TOC entry 5940 (class 2606 OID 46792)
-- Name: derechos derechos_interesado_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.derechos
    ADD CONSTRAINT derechos_interesado_id_fkey FOREIGN KEY (interesado_id) REFERENCES public.interesados(id);


--
-- TOC entry 5941 (class 2606 OID 46797)
-- Name: derechos derechos_unidad_espacial_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.derechos
    ADD CONSTRAINT derechos_unidad_espacial_id_fkey FOREIGN KEY (unidad_espacial_id) REFERENCES public.unidad_espacial(id);


--
-- TOC entry 5942 (class 2606 OID 46813)
-- Name: topografia_representacion topografia_representacion_unidad_espacial_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.topografia_representacion
    ADD CONSTRAINT topografia_representacion_unidad_espacial_id_fkey FOREIGN KEY (unidad_espacial_id) REFERENCES public.unidad_espacial(id);


--
-- TOC entry 5938 (class 2606 OID 46745)
-- Name: unidad_administrativa unidad_administrativa_padre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unidad_administrativa
    ADD CONSTRAINT unidad_administrativa_padre_id_fkey FOREIGN KEY (padre_id) REFERENCES public.unidad_administrativa(id);


--
-- TOC entry 5939 (class 2606 OID 46764)
-- Name: unidad_espacial unidad_espacial_unidad_administrativa_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unidad_espacial
    ADD CONSTRAINT unidad_espacial_unidad_administrativa_id_fkey FOREIGN KEY (unidad_administrativa_id) REFERENCES public.unidad_administrativa(id);


-- Completed on 2026-06-06 10:31:47

--
-- PostgreSQL database dump complete
--

\unrestrict 58KSThg2SIsqWp3P1QqzCfJaaEPEfrmXXc0p6g3Hmah7p2dWdgn9F2KOvLax9t3


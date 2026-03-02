--
-- NOTE:
--
-- File paths need to be edited. Search for $$PATH$$ and
-- replace it with the path to the directory containing
-- the extracted data files.
--
--
-- PostgreSQL database dump
--

-- Dumped from database version 14.19 (Ubuntu 14.19-0ubuntu0.22.04.1)
-- Dumped by pg_dump version 18.0

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'SQL_ASCII';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE train_db_test;
--
-- Name: train_db_test; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE train_db_test WITH TEMPLATE = template0 ENCODING = 'SQL_ASCII' LOCALE_PROVIDER = libc LOCALE = 'C';


ALTER DATABASE train_db_test OWNER TO postgres;

\unrestrict (null)
\connect train_db_test
\restrict (null)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'SQL_ASCII';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: assignment; Type: TABLE; Schema: public; Owner: blant
--

CREATE TABLE public.assignment (
    id integer NOT NULL,
    schedule_id integer NOT NULL,
    driver_id integer NOT NULL,
    direction_id integer,
    shift_start timestamp without time zone NOT NULL,
    shift_end timestamp without time zone NOT NULL,
    route character varying(50) NOT NULL,
    shift_type character varying(20) NOT NULL
);


ALTER TABLE public.assignment OWNER TO blant;

--
-- Name: assignment_id_seq; Type: SEQUENCE; Schema: public; Owner: blant
--

CREATE SEQUENCE public.assignment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.assignment_id_seq OWNER TO blant;

--
-- Name: assignment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: blant
--

ALTER SEQUENCE public.assignment_id_seq OWNED BY public.assignment.id;


--
-- Name: direction; Type: TABLE; Schema: public; Owner: blant
--

CREATE TABLE public.direction (
    id integer NOT NULL,
    name character varying(200) NOT NULL,
    start_station_id integer NOT NULL,
    end_station_id integer NOT NULL,
    start_idx integer NOT NULL,
    end_idx integer NOT NULL,
    color character varying(20),
    code character varying(10),
    travel_minutes double precision,
    created_at timestamp without time zone
);


ALTER TABLE public.direction OWNER TO blant;

--
-- Name: direction_hour_count; Type: TABLE; Schema: public; Owner: blant
--

CREATE TABLE public.direction_hour_count (
    id integer NOT NULL,
    direction_id integer NOT NULL,
    hour_interval_id integer NOT NULL,
    train_count integer,
    created_at timestamp without time zone
);


ALTER TABLE public.direction_hour_count OWNER TO blant;

--
-- Name: direction_hour_count_id_seq; Type: SEQUENCE; Schema: public; Owner: blant
--

CREATE SEQUENCE public.direction_hour_count_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.direction_hour_count_id_seq OWNER TO blant;

--
-- Name: direction_hour_count_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: blant
--

ALTER SEQUENCE public.direction_hour_count_id_seq OWNED BY public.direction_hour_count.id;


--
-- Name: direction_id_seq; Type: SEQUENCE; Schema: public; Owner: blant
--

CREATE SEQUENCE public.direction_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.direction_id_seq OWNER TO blant;

--
-- Name: direction_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: blant
--

ALTER SEQUENCE public.direction_id_seq OWNED BY public.direction.id;


--
-- Name: hour_interval; Type: TABLE; Schema: public; Owner: blant
--

CREATE TABLE public.hour_interval (
    id integer NOT NULL,
    label character varying(20) NOT NULL,
    start_hour integer NOT NULL,
    end_hour integer NOT NULL,
    order_index integer NOT NULL,
    created_at timestamp without time zone
);


ALTER TABLE public.hour_interval OWNER TO blant;

--
-- Name: hour_interval_id_seq; Type: SEQUENCE; Schema: public; Owner: blant
--

CREATE SEQUENCE public.hour_interval_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.hour_interval_id_seq OWNER TO blant;

--
-- Name: hour_interval_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: blant
--

ALTER SEQUENCE public.hour_interval_id_seq OWNED BY public.hour_interval.id;


--
-- Name: schedule; Type: TABLE; Schema: public; Owner: blant
--

CREATE TABLE public.schedule (
    id integer NOT NULL,
    name character varying(200) NOT NULL,
    created_by integer NOT NULL,
    created_at timestamp without time zone,
    schedule_data json NOT NULL,
    status character varying(20)
);


ALTER TABLE public.schedule OWNER TO blant;

--
-- Name: schedule_id_seq; Type: SEQUENCE; Schema: public; Owner: blant
--

CREATE SEQUENCE public.schedule_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.schedule_id_seq OWNER TO blant;

--
-- Name: schedule_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: blant
--

ALTER SEQUENCE public.schedule_id_seq OWNED BY public.schedule.id;


--
-- Name: station; Type: TABLE; Schema: public; Owner: blant
--

CREATE TABLE public.station (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    order_index integer NOT NULL,
    is_depot boolean,
    created_at timestamp without time zone
);


ALTER TABLE public.station OWNER TO blant;

--
-- Name: station_id_seq; Type: SEQUENCE; Schema: public; Owner: blant
--

CREATE SEQUENCE public.station_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.station_id_seq OWNER TO blant;

--
-- Name: station_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: blant
--

ALTER SEQUENCE public.station_id_seq OWNED BY public.station.id;


--
-- Name: train_run; Type: TABLE; Schema: public; Owner: blant
--

CREATE TABLE public.train_run (
    id integer NOT NULL,
    direction_id integer NOT NULL,
    train_id character varying(50) NOT NULL,
    departure_minutes double precision NOT NULL,
    arrival_minutes double precision NOT NULL,
    departure_time time without time zone NOT NULL,
    arrival_time time without time zone NOT NULL,
    created_at timestamp without time zone
);


ALTER TABLE public.train_run OWNER TO blant;

--
-- Name: train_run_id_seq; Type: SEQUENCE; Schema: public; Owner: blant
--

CREATE SEQUENCE public.train_run_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.train_run_id_seq OWNER TO blant;

--
-- Name: train_run_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: blant
--

ALTER SEQUENCE public.train_run_id_seq OWNED BY public.train_run.id;


--
-- Name: user; Type: TABLE; Schema: public; Owner: blant
--

CREATE TABLE public."user" (
    id integer NOT NULL,
    username character varying(80) NOT NULL,
    password_hash character varying(120) NOT NULL,
    role character varying(20) NOT NULL,
    name character varying(100) NOT NULL
);


ALTER TABLE public."user" OWNER TO blant;

--
-- Name: user_id_seq; Type: SEQUENCE; Schema: public; Owner: blant
--

CREATE SEQUENCE public.user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_id_seq OWNER TO blant;

--
-- Name: user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: blant
--

ALTER SEQUENCE public.user_id_seq OWNED BY public."user".id;


--
-- Name: assignment id; Type: DEFAULT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.assignment ALTER COLUMN id SET DEFAULT nextval('public.assignment_id_seq'::regclass);


--
-- Name: direction id; Type: DEFAULT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.direction ALTER COLUMN id SET DEFAULT nextval('public.direction_id_seq'::regclass);


--
-- Name: direction_hour_count id; Type: DEFAULT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.direction_hour_count ALTER COLUMN id SET DEFAULT nextval('public.direction_hour_count_id_seq'::regclass);


--
-- Name: hour_interval id; Type: DEFAULT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.hour_interval ALTER COLUMN id SET DEFAULT nextval('public.hour_interval_id_seq'::regclass);


--
-- Name: schedule id; Type: DEFAULT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.schedule ALTER COLUMN id SET DEFAULT nextval('public.schedule_id_seq'::regclass);


--
-- Name: station id; Type: DEFAULT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.station ALTER COLUMN id SET DEFAULT nextval('public.station_id_seq'::regclass);


--
-- Name: train_run id; Type: DEFAULT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.train_run ALTER COLUMN id SET DEFAULT nextval('public.train_run_id_seq'::regclass);


--
-- Name: user id; Type: DEFAULT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public."user" ALTER COLUMN id SET DEFAULT nextval('public.user_id_seq'::regclass);


--
-- Data for Name: assignment; Type: TABLE DATA; Schema: public; Owner: blant
--

\i $$PATH$$/3393.dat

--
-- Data for Name: direction; Type: TABLE DATA; Schema: public; Owner: blant
--

\i $$PATH$$/3391.dat

--
-- Data for Name: direction_hour_count; Type: TABLE DATA; Schema: public; Owner: blant
--

\i $$PATH$$/3397.dat

--
-- Data for Name: hour_interval; Type: TABLE DATA; Schema: public; Owner: blant
--

\i $$PATH$$/3395.dat

--
-- Data for Name: schedule; Type: TABLE DATA; Schema: public; Owner: blant
--

\i $$PATH$$/3387.dat

--
-- Data for Name: station; Type: TABLE DATA; Schema: public; Owner: blant
--

\i $$PATH$$/3389.dat

--
-- Data for Name: train_run; Type: TABLE DATA; Schema: public; Owner: blant
--

\i $$PATH$$/3399.dat

--
-- Data for Name: user; Type: TABLE DATA; Schema: public; Owner: blant
--

\i $$PATH$$/3385.dat

--
-- Name: assignment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: blant
--

SELECT pg_catalog.setval('public.assignment_id_seq', 8, true);


--
-- Name: direction_hour_count_id_seq; Type: SEQUENCE SET; Schema: public; Owner: blant
--

SELECT pg_catalog.setval('public.direction_hour_count_id_seq', 134, true);


--
-- Name: direction_id_seq; Type: SEQUENCE SET; Schema: public; Owner: blant
--

SELECT pg_catalog.setval('public.direction_id_seq', 33, true);


--
-- Name: hour_interval_id_seq; Type: SEQUENCE SET; Schema: public; Owner: blant
--

SELECT pg_catalog.setval('public.hour_interval_id_seq', 23, true);


--
-- Name: schedule_id_seq; Type: SEQUENCE SET; Schema: public; Owner: blant
--

SELECT pg_catalog.setval('public.schedule_id_seq', 2, true);


--
-- Name: station_id_seq; Type: SEQUENCE SET; Schema: public; Owner: blant
--

SELECT pg_catalog.setval('public.station_id_seq', 24, true);


--
-- Name: train_run_id_seq; Type: SEQUENCE SET; Schema: public; Owner: blant
--

SELECT pg_catalog.setval('public.train_run_id_seq', 1118, true);


--
-- Name: user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: blant
--

SELECT pg_catalog.setval('public.user_id_seq', 3, true);


--
-- Name: assignment assignment_pkey; Type: CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.assignment
    ADD CONSTRAINT assignment_pkey PRIMARY KEY (id);


--
-- Name: direction_hour_count direction_hour_count_direction_id_hour_interval_id_key; Type: CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.direction_hour_count
    ADD CONSTRAINT direction_hour_count_direction_id_hour_interval_id_key UNIQUE (direction_id, hour_interval_id);


--
-- Name: direction_hour_count direction_hour_count_pkey; Type: CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.direction_hour_count
    ADD CONSTRAINT direction_hour_count_pkey PRIMARY KEY (id);


--
-- Name: direction direction_pkey; Type: CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.direction
    ADD CONSTRAINT direction_pkey PRIMARY KEY (id);


--
-- Name: hour_interval hour_interval_label_key; Type: CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.hour_interval
    ADD CONSTRAINT hour_interval_label_key UNIQUE (label);


--
-- Name: hour_interval hour_interval_pkey; Type: CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.hour_interval
    ADD CONSTRAINT hour_interval_pkey PRIMARY KEY (id);


--
-- Name: schedule schedule_pkey; Type: CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.schedule
    ADD CONSTRAINT schedule_pkey PRIMARY KEY (id);


--
-- Name: station station_name_key; Type: CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.station
    ADD CONSTRAINT station_name_key UNIQUE (name);


--
-- Name: station station_pkey; Type: CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.station
    ADD CONSTRAINT station_pkey PRIMARY KEY (id);


--
-- Name: train_run train_run_pkey; Type: CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.train_run
    ADD CONSTRAINT train_run_pkey PRIMARY KEY (id);


--
-- Name: user user_pkey; Type: CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_pkey PRIMARY KEY (id);


--
-- Name: user user_username_key; Type: CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_username_key UNIQUE (username);


--
-- Name: assignment assignment_direction_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.assignment
    ADD CONSTRAINT assignment_direction_id_fkey FOREIGN KEY (direction_id) REFERENCES public.direction(id);


--
-- Name: assignment assignment_driver_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.assignment
    ADD CONSTRAINT assignment_driver_id_fkey FOREIGN KEY (driver_id) REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: assignment assignment_schedule_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.assignment
    ADD CONSTRAINT assignment_schedule_id_fkey FOREIGN KEY (schedule_id) REFERENCES public.schedule(id) ON DELETE CASCADE;


--
-- Name: direction direction_end_station_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.direction
    ADD CONSTRAINT direction_end_station_id_fkey FOREIGN KEY (end_station_id) REFERENCES public.station(id) ON DELETE CASCADE;


--
-- Name: direction_hour_count direction_hour_count_direction_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.direction_hour_count
    ADD CONSTRAINT direction_hour_count_direction_id_fkey FOREIGN KEY (direction_id) REFERENCES public.direction(id) ON DELETE CASCADE;


--
-- Name: direction_hour_count direction_hour_count_hour_interval_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.direction_hour_count
    ADD CONSTRAINT direction_hour_count_hour_interval_id_fkey FOREIGN KEY (hour_interval_id) REFERENCES public.hour_interval(id) ON DELETE CASCADE;


--
-- Name: direction direction_start_station_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.direction
    ADD CONSTRAINT direction_start_station_id_fkey FOREIGN KEY (start_station_id) REFERENCES public.station(id) ON DELETE CASCADE;


--
-- Name: schedule schedule_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.schedule
    ADD CONSTRAINT schedule_created_by_fkey FOREIGN KEY (created_by) REFERENCES public."user"(id);


--
-- Name: train_run train_run_direction_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: blant
--

ALTER TABLE ONLY public.train_run
    ADD CONSTRAINT train_run_direction_id_fkey FOREIGN KEY (direction_id) REFERENCES public.direction(id) ON DELETE CASCADE;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO PUBLIC;


--
-- PostgreSQL database dump complete
--


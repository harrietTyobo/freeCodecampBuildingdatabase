--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_type text,
    distance_from_earth integer,
    has_life boolean,
    number_of_stars numeric NOT NULL,
    has_atmosphere boolean,
    user_id integer,
    user_details_id integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    planet_id integer,
    name character varying(50) NOT NULL,
    moon_type text,
    distance_from_earth integer,
    has_life boolean,
    radius_km numeric NOT NULL,
    has_atmosphere boolean
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    star_id integer,
    name character varying(50) NOT NULL,
    planet_type text,
    distance_from_earth integer,
    has_life boolean,
    age numeric NOT NULL,
    has_atmosphere boolean
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    galaxy_id integer,
    name character varying(50) NOT NULL,
    star_type text,
    distance_from_earth integer,
    has_life boolean,
    age numeric NOT NULL,
    has_atmosphere boolean
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: user_details; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.user_details (
    user_details_id integer NOT NULL,
    name character varying NOT NULL,
    email character varying(80),
    phone_no integer,
    age integer,
    student boolean,
    female boolean,
    mass numeric
);


ALTER TABLE public.user_details OWNER TO freecodecamp;

--
-- Name: user_details_user_details_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.user_details_user_details_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_details_user_details_id_seq OWNER TO freecodecamp;

--
-- Name: user_details_user_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.user_details_user_details_id_seq OWNED BY public.user_details.user_details_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: user_details user_details_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.user_details ALTER COLUMN user_details_id SET DEFAULT nextval('public.user_details_user_details_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', NULL, NULL, NULL, 2000, NULL, NULL, 1);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', NULL, NULL, NULL, 8000, NULL, NULL, 2);
INSERT INTO public.galaxy VALUES (3, 'Sombrero', NULL, NULL, NULL, 6000, NULL, NULL, 3);
INSERT INTO public.galaxy VALUES (4, 'PLANET 4', NULL, NULL, NULL, 7000, NULL, NULL, 2);
INSERT INTO public.galaxy VALUES (5, 'PLANET 5', NULL, NULL, NULL, 30000, NULL, NULL, 1);
INSERT INTO public.galaxy VALUES (6, 'PLANET 6', NULL, NULL, NULL, 60000, NULL, NULL, 3);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 23, 'moon1', NULL, NULL, NULL, 2000, NULL);
INSERT INTO public.moon VALUES (2, 24, 'moon2', NULL, NULL, NULL, 292, NULL);
INSERT INTO public.moon VALUES (3, 25, 'moon3', NULL, NULL, NULL, 8000, NULL);
INSERT INTO public.moon VALUES (4, 29, 'moon4', NULL, NULL, NULL, 6000, NULL);
INSERT INTO public.moon VALUES (5, 28, 'moon5', NULL, NULL, NULL, 7000, NULL);
INSERT INTO public.moon VALUES (6, 27, 'moon6', NULL, NULL, NULL, 30000, NULL);
INSERT INTO public.moon VALUES (7, 32, 'moon7', NULL, NULL, NULL, 60000, NULL);
INSERT INTO public.moon VALUES (8, 31, 'moon8', NULL, NULL, NULL, 88, NULL);
INSERT INTO public.moon VALUES (9, 30, 'moon9', NULL, NULL, NULL, 9, NULL);
INSERT INTO public.moon VALUES (10, 29, 'moon10', NULL, NULL, NULL, 3, NULL);
INSERT INTO public.moon VALUES (11, 27, 'moon11', NULL, NULL, NULL, 8, NULL);
INSERT INTO public.moon VALUES (12, 28, 'moon12', NULL, NULL, NULL, 7, NULL);
INSERT INTO public.moon VALUES (13, 25, 'moon13', NULL, NULL, NULL, 8, NULL);
INSERT INTO public.moon VALUES (14, 26, 'moon14', NULL, NULL, NULL, 7, NULL);
INSERT INTO public.moon VALUES (15, 27, 'moon15', NULL, NULL, NULL, 6, NULL);
INSERT INTO public.moon VALUES (16, 28, 'moon16', NULL, NULL, NULL, 5, NULL);
INSERT INTO public.moon VALUES (17, 30, 'moon17', NULL, NULL, NULL, 3, NULL);
INSERT INTO public.moon VALUES (18, 29, 'moon18', NULL, NULL, NULL, 4, NULL);
INSERT INTO public.moon VALUES (19, 32, 'moon19', NULL, NULL, NULL, 4, NULL);
INSERT INTO public.moon VALUES (20, 33, 'moon20', NULL, NULL, NULL, 6, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (23, 12, 'galaxy 1', NULL, NULL, NULL, 2000, NULL);
INSERT INTO public.planet VALUES (24, 11, 'galaxy2', NULL, NULL, NULL, 292, NULL);
INSERT INTO public.planet VALUES (25, 10, 'galaxy3', NULL, NULL, NULL, 8000, NULL);
INSERT INTO public.planet VALUES (26, 9, 'galaxy4', NULL, NULL, NULL, 6000, NULL);
INSERT INTO public.planet VALUES (27, 8, 'galaxy5', NULL, NULL, NULL, 7000, NULL);
INSERT INTO public.planet VALUES (28, 7, 'galaxy6', NULL, NULL, NULL, 30000, NULL);
INSERT INTO public.planet VALUES (29, 12, 'galaxy7', NULL, NULL, NULL, 60000, NULL);
INSERT INTO public.planet VALUES (30, 11, 'galaxy8', NULL, NULL, NULL, 88, NULL);
INSERT INTO public.planet VALUES (31, 10, 'galaxy9', NULL, NULL, NULL, 9, NULL);
INSERT INTO public.planet VALUES (32, 9, 'galaxy10', NULL, NULL, NULL, 3, NULL);
INSERT INTO public.planet VALUES (33, 7, 'galaxy11', NULL, NULL, NULL, 8, NULL);
INSERT INTO public.planet VALUES (34, 8, 'galaxy12', NULL, NULL, NULL, 7, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (7, 1, 'star 1', NULL, NULL, NULL, 2000, NULL);
INSERT INTO public.star VALUES (8, 2, 'star 2', NULL, NULL, NULL, 8000, NULL);
INSERT INTO public.star VALUES (9, 3, 'Star 3', NULL, NULL, NULL, 6000, NULL);
INSERT INTO public.star VALUES (10, 2, 'star 4', NULL, NULL, NULL, 7000, NULL);
INSERT INTO public.star VALUES (11, 1, 'star5', NULL, NULL, NULL, 30000, NULL);
INSERT INTO public.star VALUES (12, 3, 'star6', NULL, NULL, NULL, 60000, NULL);


--
-- Data for Name: user_details; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.user_details VALUES (1, 'HARRIET', NULL, NULL, 12, NULL, NULL, NULL);
INSERT INTO public.user_details VALUES (2, 'ROSE', NULL, NULL, 8, NULL, NULL, NULL);
INSERT INTO public.user_details VALUES (3, 'BRIGE', NULL, NULL, 78, NULL, NULL, NULL);
INSERT INTO public.user_details VALUES (4, 'KATY', NULL, NULL, 34, NULL, NULL, NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 34, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 12, true);


--
-- Name: user_details_user_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.user_details_user_details_id_seq', 4, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: user_details user_details_email_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.user_details
    ADD CONSTRAINT user_details_email_key UNIQUE (email);


--
-- Name: user_details user_details_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.user_details
    ADD CONSTRAINT user_details_pkey PRIMARY KEY (user_details_id);


--
-- Name: galaxy galaxy_user_details_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_user_details_id_fkey FOREIGN KEY (user_details_id) REFERENCES public.user_details(user_details_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--


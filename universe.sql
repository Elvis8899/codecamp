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
    name character varying(30),
    stars integer,
    planets integer,
    distance_from_earth_ly numeric(6,2) NOT NULL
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
    name character varying(30),
    is_spherical boolean,
    planet_id integer NOT NULL,
    visitor_id integer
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
    name character varying(30),
    has_life boolean,
    description text,
    star_id integer NOT NULL,
    visitor_id integer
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
    name character varying(30),
    age_in_millions_of_years numeric(6,1),
    galaxy_id integer NOT NULL,
    color character varying(20)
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
-- Name: visitor; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.visitor (
    visitor_id integer NOT NULL,
    name character varying(30),
    age integer NOT NULL
);


ALTER TABLE public.visitor OWNER TO freecodecamp;

--
-- Name: visitor_visitor_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.visitor_visitor_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.visitor_visitor_id_seq OWNER TO freecodecamp;

--
-- Name: visitor_visitor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.visitor_visitor_id_seq OWNED BY public.visitor.visitor_id;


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
-- Name: visitor visitor_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.visitor ALTER COLUMN visitor_id SET DEFAULT nextval('public.visitor_visitor_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Galaxy 1', 1, 2, 20.00);
INSERT INTO public.galaxy VALUES (2, 'Galaxy 2', 1, 2, 12.00);
INSERT INTO public.galaxy VALUES (3, 'Galaxy 3', 1, 2, 230.00);
INSERT INTO public.galaxy VALUES (4, 'Galaxy 4', 1, 2, 204.00);
INSERT INTO public.galaxy VALUES (5, 'Galaxy 5', 1, 2, 202.00);
INSERT INTO public.galaxy VALUES (6, 'Galaxy 6', 1, 2, 88.00);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Planet 1', false, 1, NULL);
INSERT INTO public.moon VALUES (2, 'Planet 2', false, 1, NULL);
INSERT INTO public.moon VALUES (3, 'Planet 3', false, 2, NULL);
INSERT INTO public.moon VALUES (4, 'Planet 4', true, 2, NULL);
INSERT INTO public.moon VALUES (5, 'Planet 5', false, 3, NULL);
INSERT INTO public.moon VALUES (6, 'Planet 6', false, 3, NULL);
INSERT INTO public.moon VALUES (7, 'Planet 7', false, 4, NULL);
INSERT INTO public.moon VALUES (8, 'Planet 8', true, 4, NULL);
INSERT INTO public.moon VALUES (9, 'Planet 9', false, 5, NULL);
INSERT INTO public.moon VALUES (10, 'Planet 10', false, 5, NULL);
INSERT INTO public.moon VALUES (11, 'Planet 11', false, 6, NULL);
INSERT INTO public.moon VALUES (12, 'Planet 12', false, 6, NULL);
INSERT INTO public.moon VALUES (13, 'Planet 13', false, 6, NULL);
INSERT INTO public.moon VALUES (14, 'Planet 14', false, 6, NULL);
INSERT INTO public.moon VALUES (15, 'Planet 15', false, 6, NULL);
INSERT INTO public.moon VALUES (16, 'Planet 16', true, 6, NULL);
INSERT INTO public.moon VALUES (17, 'Planet 17', false, 6, NULL);
INSERT INTO public.moon VALUES (18, 'Planet 18', false, 6, NULL);
INSERT INTO public.moon VALUES (19, 'Planet 19', false, 6, NULL);
INSERT INTO public.moon VALUES (20, 'Planet 20', false, 6, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Planet 1', false, 'Description for Planet 1', 1, NULL);
INSERT INTO public.planet VALUES (2, 'Planet 2', false, 'Description for Planet 2', 1, NULL);
INSERT INTO public.planet VALUES (3, 'Planet 3', false, 'Description for Planet 3', 2, NULL);
INSERT INTO public.planet VALUES (4, 'Planet 4', false, 'Description for Planet 4', 2, NULL);
INSERT INTO public.planet VALUES (5, 'Planet 5', false, 'Description for Planet 5', 3, NULL);
INSERT INTO public.planet VALUES (6, 'Planet 6', false, 'Description for Planet 6', 3, NULL);
INSERT INTO public.planet VALUES (7, 'Planet 7', true, 'Description for Planet 7', 4, NULL);
INSERT INTO public.planet VALUES (8, 'Planet 8', true, 'Description for Planet 8', 4, NULL);
INSERT INTO public.planet VALUES (9, 'Planet 9', true, 'Description for Planet 9', 5, NULL);
INSERT INTO public.planet VALUES (10, 'Planet 10', true, 'Description for Planet 10', 5, NULL);
INSERT INTO public.planet VALUES (11, 'Planet 11', false, 'Description for Planet 11', 6, NULL);
INSERT INTO public.planet VALUES (12, 'Planet 12', false, 'Description for Planet 12', 6, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Star 1', 12.0, 1, 'White');
INSERT INTO public.star VALUES (2, 'Star 2', 132.0, 2, 'White');
INSERT INTO public.star VALUES (3, 'Star 3', 122.0, 3, 'Red');
INSERT INTO public.star VALUES (4, 'Star 4', 12.0, 4, 'Orange');
INSERT INTO public.star VALUES (5, 'Star 5', 125.0, 5, 'Blue');
INSERT INTO public.star VALUES (6, 'Star 6', 120.0, 6, 'White');


--
-- Data for Name: visitor; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.visitor VALUES (1, 'Jhon Doe', 34);
INSERT INTO public.visitor VALUES (2, 'Martt Both', 45);
INSERT INTO public.visitor VALUES (3, 'Jeff Jones', 70);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 7, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: visitor_visitor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.visitor_visitor_id_seq', 3, true);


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
-- Name: visitor visitor_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.visitor
    ADD CONSTRAINT visitor_name_key UNIQUE (name);


--
-- Name: visitor visitor_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.visitor
    ADD CONSTRAINT visitor_pkey PRIMARY KEY (visitor_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon moon_visitor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_visitor_id_fkey FOREIGN KEY (visitor_id) REFERENCES public.visitor(visitor_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: planet planet_visitor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_visitor_id_fkey FOREIGN KEY (visitor_id) REFERENCES public.visitor(visitor_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--


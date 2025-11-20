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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(70) NOT NULL,
    star_id integer,
    period_in_years integer,
    is_periodic boolean,
    description text
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(70) NOT NULL,
    description text,
    galaxy_type character varying(50),
    age_in_millions_of_years integer,
    distance_from_earth numeric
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
    name character varying(70) NOT NULL,
    planet_id integer,
    description text,
    is_spherical boolean,
    age_in_millions_of_years integer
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
    name character varying(70) NOT NULL,
    star_id integer,
    description text,
    planet_type character varying(50),
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years integer,
    distance_from_earth numeric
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
    name character varying(70) NOT NULL,
    galaxy_id integer,
    description text,
    star_type character varying(50),
    age_in_millions_of_years integer,
    distance_from_earth numeric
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 1, 76, true, 'Famous periodic comet visible from Earth every 76 years');
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 1, 2533, false, 'Bright comet discovered in 1995');
INSERT INTO public.comet VALUES (3, 'Encke', 1, 3, true, 'Short-period comet in our Solar System');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'The galaxy that contains our Solar System', 'Spiral', 13600, 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy to the Milky Way', 'Spiral', 10000, 2537000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum Galaxy', 'Third-largest galaxy in the Local Group', 'Spiral', 12000, 3000000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool Galaxy', 'Famous interacting grand-design spiral galaxy', 'Spiral', 400, 23000000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy', 'Unusual bright galaxy with a prominent dust lane', 'Elliptical/Spiral', 13000, 29000000);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'A satellite galaxy of the Milky Way', 'Dwarf Irregular', 11000, 163000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Earth''s only natural satellite', true, 4500);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'Mars''s inner moon', true, 4500);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'Mars''s outer moon', true, 4500);
INSERT INTO public.moon VALUES (4, 'Sirius c I', 6, 'Moon of Sirius c', true, 1000);
INSERT INTO public.moon VALUES (5, 'Sirius c II', 6, 'Second moon of Sirius c', true, 1000);
INSERT INTO public.moon VALUES (6, 'Sirius c III', 6, 'Third moon of Sirius c', true, 1000);
INSERT INTO public.moon VALUES (7, 'Sirius c IV', 6, 'Fourth moon of Sirius c', true, 1000);
INSERT INTO public.moon VALUES (8, 'Triangulum B I', 8, 'First moon of Triangulum B', true, 5000);
INSERT INTO public.moon VALUES (9, 'Triangulum B II', 8, 'Second moon of Triangulum B', true, 5000);
INSERT INTO public.moon VALUES (10, 'Triangulum B III', 8, 'Third moon of Triangulum B', true, 5000);
INSERT INTO public.moon VALUES (11, 'Triangulum B IV', 8, 'Fourth moon of Triangulum B', true, 5000);
INSERT INTO public.moon VALUES (12, 'Whirlpool X1a I', 9, 'First moon of Whirlpool X1a', true, 2000);
INSERT INTO public.moon VALUES (13, 'Whirlpool X1a II', 9, 'Second moon of Whirlpool X1a', true, 2000);
INSERT INTO public.moon VALUES (14, 'Whirlpool X1a III', 9, 'Third moon of Whirlpool X1a', true, 2000);
INSERT INTO public.moon VALUES (15, 'Sombrero-1 I', 10, 'First moon of Sombrero-1', true, 13000);
INSERT INTO public.moon VALUES (16, 'Sombrero-1 II', 10, 'Second moon of Sombrero-1', true, 13000);
INSERT INTO public.moon VALUES (17, 'Sombrero-1 III', 10, 'Third moon of Sombrero-1', true, 13000);
INSERT INTO public.moon VALUES (18, 'Large Magellanic-1 I', 11, 'First moon of Large Magellanic-1', true, 11000);
INSERT INTO public.moon VALUES (19, 'Large Magellanic-1 II', 11, 'Second moon of Large Magellanic-1', true, 11000);
INSERT INTO public.moon VALUES (20, 'Large Magellanic-2 I', 12, 'Moon of Large Magellanic-2', true, 11000);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Closest planet to the Sun', 'Terrestrial', false, true, 4500, 0);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Second planet from the Sun', 'Terrestrial', false, true, 4500, 0);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Our home planet', 'Terrestrial', true, true, 4500, 0);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'The red planet', 'Terrestrial', false, true, 4500, 0);
INSERT INTO public.planet VALUES (5, 'Proxima b', 2, 'Exoplanet around Proxima Centauri', 'Terrestrial', false, true, 4500, 4);
INSERT INTO public.planet VALUES (6, 'Sirius c', 3, 'Exoplanet around Sirius', 'Gas Giant', false, true, 1000, 8);
INSERT INTO public.planet VALUES (7, 'Alpha Andromedae I', 4, 'Planet orbiting Alpha Andromedae', 'Terrestrial', false, true, 300, 2537000);
INSERT INTO public.planet VALUES (8, 'Triangulum B', 5, 'Gas giant in Triangulum galaxy', 'Gas Giant', false, true, 5000, 3000000);
INSERT INTO public.planet VALUES (9, 'Whirlpool X1a', 6, 'Ice giant in Whirlpool Galaxy', 'Ice Giant', false, true, 2000, 23000000);
INSERT INTO public.planet VALUES (10, 'Sombrero-1', 5, 'Gas giant in Sombrero Galaxy', 'Gas Giant', false, true, 13000, 29000000);
INSERT INTO public.planet VALUES (11, 'Large Magellanic-1', 6, 'Terrestrial planet in LMC', 'Terrestrial', false, true, 11000, 163000);
INSERT INTO public.planet VALUES (12, 'Large Magellanic-2', 6, 'Second terrestrial planet in LMC', 'Terrestrial', false, true, 11000, 163000);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'The star at the center of our Solar System', 'G-type main-sequence', 4600, 0);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'Closest star to the Sun', 'Red dwarf', 4500, 4);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 'Brightest star in the night sky', 'A-type main-sequence', 242, 8);
INSERT INTO public.star VALUES (4, 'Alpha Andromedae', 2, 'Brightest star in Andromeda galaxy', 'B-type main-sequence', 300, 2537000);
INSERT INTO public.star VALUES (5, 'Triangulum A', 3, 'Prominent star in the Triangulum galaxy', 'G-type', 5000, 3000000);
INSERT INTO public.star VALUES (6, 'Whirlpool X1', 4, 'Fictional notable star in Whirlpool Galaxy', 'K-type', 2000, 23000000);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_unique UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: comet comet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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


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
-- Name: black_hole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.black_hole (
    black_hole_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    mass_solar_masses numeric(15,2) NOT NULL,
    schwarzschild_radius_km bigint,
    is_supermassive boolean NOT NULL,
    has_accretion_disk boolean
);


ALTER TABLE public.black_hole OWNER TO freecodecamp;

--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.black_hole_black_hole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.black_hole_black_hole_id_seq OWNER TO freecodecamp;

--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.black_hole_black_hole_id_seq OWNED BY public.black_hole.black_hole_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    distance_from_earth numeric(10,2) NOT NULL,
    galaxy_type text,
    number_of_stars integer,
    has_black_hole boolean NOT NULL,
    is_spiral boolean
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
    name character varying(50) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer NOT NULL,
    orbital_period_days integer,
    surface_temperature numeric(10,2),
    moon_type text,
    has_ice boolean NOT NULL,
    is_spherical boolean,
    distance_from_planet integer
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
    name character varying(50) NOT NULL,
    star_id integer NOT NULL,
    planet_type text NOT NULL,
    radius_km integer,
    distance_from_star integer NOT NULL,
    mass_earth_units numeric(10,2),
    has_atmosphere boolean NOT NULL,
    has_life boolean,
    number_of_moons integer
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
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    temperature_kelvin integer,
    mass_solar_units numeric(10,2),
    star_type text,
    is_visible boolean NOT NULL,
    has_planets boolean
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
-- Name: black_hole black_hole_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole ALTER COLUMN black_hole_id SET DEFAULT nextval('public.black_hole_black_hole_id_seq'::regclass);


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
-- Data for Name: black_hole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.black_hole VALUES (1, 'Sagittarius A*', 1, 4100000.00, 12000000, true, true);
INSERT INTO public.black_hole VALUES (2, 'M31*', 2, 100000000.00, 295000000, true, true);
INSERT INTO public.black_hole VALUES (3, 'NGC 4889', 4, 21000000000.00, 62000000000, true, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 0.00, 'Spiral galaxy with a central bar', 250000000, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 2.54, 'Spiral galaxy', 1000000000, true, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 2.73, 'Spiral galaxy', 40000000, false, true);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 23.16, 'Grand design spiral galaxy', 100000000, true, true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 29.35, 'Spiral galaxy with large central bulge', 800000000, true, false);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 500.00, 'Lenticular ring galaxy', 200000000, true, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 3474, 27, -23.00, 'Rocky moon', true, true, 384400);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 22, 0, -40.00, 'Irregular', true, false, 9376);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12, 1, -40.00, 'Irregular', true, false, 23463);
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643, 2, -143.00, 'Volcanic', false, true, 421700);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3121, 4, -160.00, 'Icy', true, true, 671034);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 5268, 7, -163.00, 'Icy-rocky', true, true, 1070412);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4820, 17, -139.00, 'Icy', true, true, 1882709);
INSERT INTO public.moon VALUES (8, 'Titan', 6, 5150, 16, -179.00, 'Icy with atmosphere', true, true, 1221870);
INSERT INTO public.moon VALUES (9, 'Rhea', 6, 1527, 5, -174.00, 'Icy', true, true, 527108);
INSERT INTO public.moon VALUES (10, 'Iapetus', 6, 1469, 79, -143.00, 'Icy', true, true, 3560820);
INSERT INTO public.moon VALUES (11, 'Dione', 6, 1123, 3, -186.00, 'Icy', true, true, 377396);
INSERT INTO public.moon VALUES (12, 'Tethys', 6, 1062, 2, -187.00, 'Icy', true, true, 294619);
INSERT INTO public.moon VALUES (13, 'Enceladus', 6, 504, 1, -198.00, 'Icy with geysers', true, true, 237948);
INSERT INTO public.moon VALUES (14, 'Mimas', 6, 396, 1, -200.00, 'Icy', true, true, 185539);
INSERT INTO public.moon VALUES (15, 'Titania', 7, 1578, 9, -213.00, 'Icy-rocky', true, true, 435910);
INSERT INTO public.moon VALUES (16, 'Oberon', 7, 1522, 13, -198.00, 'Icy-rocky', true, true, 583520);
INSERT INTO public.moon VALUES (17, 'Umbriel', 7, 1169, 4, -198.00, 'Icy', true, true, 266000);
INSERT INTO public.moon VALUES (18, 'Ariel', 7, 1157, 3, -213.00, 'Icy', true, true, 191020);
INSERT INTO public.moon VALUES (19, 'Triton', 8, 2706, 6, -235.00, 'Icy with geysers', true, true, 354759);
INSERT INTO public.moon VALUES (20, 'Proteus', 8, 420, 1, -223.00, 'Irregular', true, false, 117647);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 2439, 58, 0.06, false, false, 0);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 6051, 108, 0.82, true, false, 0);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 6371, 150, 1.00, true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 3389, 228, 0.11, true, false, 2);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas giant', 69911, 778, 317.80, true, false, 79);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas giant', 58232, 1433, 95.20, true, false, 82);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice giant', 25362, 2872, 14.50, true, false, 27);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice giant', 24622, 4495, 17.10, true, false, 14);
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 'Terrestrial', 7160, 7, 1.17, false, false, 0);
INSERT INTO public.planet VALUES (10, 'Proxima c', 2, 'Super-Earth', 9500, 200, 7.00, false, false, 0);
INSERT INTO public.planet VALUES (11, 'Alpha Centauri Bb', 5, 'Terrestrial', 6800, 6, 1.13, false, false, 0);
INSERT INTO public.planet VALUES (12, 'Kepler-442b', 5, 'Super-Earth', 8200, 112, 2.30, true, false, 0);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 4600, 5778, 1.00, 'G-type main-sequence star', true, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 4850, 3042, 0.12, 'Red dwarf', true, true);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 10, 3500, 20.00, 'Red supergiant', true, false);
INSERT INTO public.star VALUES (4, 'Sirius', 1, 242, 9940, 2.06, 'Main-sequence star', true, false);
INSERT INTO public.star VALUES (5, 'Alpha Centauri A', 1, 5300, 5790, 1.10, 'G-type main-sequence', true, true);
INSERT INTO public.star VALUES (6, 'Vega', 1, 455, 9602, 2.14, 'A-type main-sequence', true, false);


--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.black_hole_black_hole_id_seq', 3, true);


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
-- Name: black_hole black_hole_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_name_key UNIQUE (name);


--
-- Name: black_hole black_hole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_pkey PRIMARY KEY (black_hole_id);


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
-- Name: black_hole black_hole_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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


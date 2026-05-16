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
    name character varying(30) NOT NULL,
    galaxy_id integer NOT NULL,
    mass_in_solar_masses numeric NOT NULL,
    distance_from_earth numeric NOT NULL,
    has_accretion_disk boolean NOT NULL,
    description text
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
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    description text NOT NULL,
    galaxy_types character varying(50) NOT NULL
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
    name character varying(20) NOT NULL,
    moon_id integer NOT NULL,
    age_in_millions_of_years integer,
    planet_id integer,
    is_spherical boolean NOT NULL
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
    name character varying(20) NOT NULL,
    planet_id integer NOT NULL,
    age_in_millions_of_years integer,
    star_id integer,
    has_life boolean NOT NULL,
    planet_types character varying(50) NOT NULL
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
    name character varying(20) NOT NULL,
    star_id integer NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    galaxy_id integer,
    is_spherical boolean NOT NULL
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

INSERT INTO public.black_hole VALUES (1, 'Sagittarius A*', 1, 4300000, 26000, true, '银河系中心的超大质量黑洞，距离地球约2.6万光年。');
INSERT INTO public.black_hole VALUES (2, 'M87*', 2, 6500000000, 53000000, true, '人类首张直接成像的黑洞，位于室女座星系团M87星系中心。');
INSERT INTO public.black_hole VALUES (3, 'TON 618', 2, 66000000000, 10400000000, true, '已知质量最大的黑洞之一，质量约为太阳的660亿倍。');
INSERT INTO public.black_hole VALUES (4, 'Cygnus X-1', 1, 21, 6070, true, '银河系内的恒星级黑洞，是最早被确认的黑洞之一。');
INSERT INTO public.black_hole VALUES (5, 'V404 Cygni', 1, 9, 7800, true, '位于天鹅座的恒星级黑洞，会发生周期性的X射线爆发。');
INSERT INTO public.black_hole VALUES (6, 'Andromeda Central BH', 2, 110000000, 2540000, true, '仙女座星系中心的超大质量黑洞。');
INSERT INTO public.black_hole VALUES (7, 'Triangulum Central BH', 3, 100000, 3000000, false, '三角座星系中心的中等质量黑洞。');
INSERT INTO public.black_hole VALUES (8, 'LMC X-1', 4, 10, 160000, true, '位于大麦哲伦云的恒星级黑洞。');
INSERT INTO public.black_hole VALUES (9, 'Sagittarius A* Companion', 1, 100000, 26000, false, '银河系中心附近的候选中等质量黑洞。');
INSERT INTO public.black_hole VALUES (10, 'Sombrero Galaxy BH', 6, 1000000000, 29000000, true, '草帽星系中心的超大质量黑洞，质量约为太阳的10亿倍。');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Milky Way', 1, 13600, 0, '我们所在的棒旋星系，包含太阳系，直径约10万光年。', 'barred spiral');
INSERT INTO public.galaxy VALUES ('Andromeda', 2, 10000, 2540000, '距离银河系最近的大型螺旋星系，未来将与银河系碰撞合并。', 'spiral');
INSERT INTO public.galaxy VALUES ('Triangulum', 3, 8000, 3000000, '本星系群第三大星系，也是肉眼可见的最远天体之一。', 'spiral');
INSERT INTO public.galaxy VALUES ('Large Magellanic Cloud', 4, 13000, 158000, '银河系的伴星系之一，属于不规则矮星系。', 'irregular');
INSERT INTO public.galaxy VALUES ('Small Magellanic Cloud', 5, 12000, 200000, '银河系的另一个伴星系，同样是不规则矮星系。', 'irregular');
INSERT INTO public.galaxy VALUES ('Sombrero Galaxy', 6, 11000, 29000000, '因外形酷似宽边帽而得名，具有明亮的核球和巨大的尘埃带。', 'lenticular');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Moon', 1, 4500, 3, true);
INSERT INTO public.moon VALUES ('Phobos', 2, 4500, 4, false);
INSERT INTO public.moon VALUES ('Deimos', 3, 4500, 4, false);
INSERT INTO public.moon VALUES ('Io', 4, 4500, 5, true);
INSERT INTO public.moon VALUES ('Europa', 5, 4500, 5, true);
INSERT INTO public.moon VALUES ('Ganymede', 6, 4500, 5, true);
INSERT INTO public.moon VALUES ('Callisto', 7, 4500, 5, true);
INSERT INTO public.moon VALUES ('Mimas', 8, 4500, 6, true);
INSERT INTO public.moon VALUES ('Enceladus', 9, 4500, 6, true);
INSERT INTO public.moon VALUES ('Tethys', 10, 4500, 6, true);
INSERT INTO public.moon VALUES ('Dione', 11, 4500, 6, true);
INSERT INTO public.moon VALUES ('Rhea', 12, 4500, 6, true);
INSERT INTO public.moon VALUES ('Titan', 13, 4500, 6, true);
INSERT INTO public.moon VALUES ('Hyperion', 14, 4500, 6, false);
INSERT INTO public.moon VALUES ('Iapetus', 15, 4500, 6, true);
INSERT INTO public.moon VALUES ('Miranda', 16, 4500, 7, true);
INSERT INTO public.moon VALUES ('Ariel', 17, 4500, 7, true);
INSERT INTO public.moon VALUES ('Umbriel', 18, 4500, 7, true);
INSERT INTO public.moon VALUES ('Titania', 19, 4500, 7, true);
INSERT INTO public.moon VALUES ('Oberon', 20, 4500, 7, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Mercury', 1, 4500, 1, false, 'Terrestrial');
INSERT INTO public.planet VALUES ('Venus', 2, 4500, 1, false, 'Terrestrial');
INSERT INTO public.planet VALUES ('Earth', 3, 4500, 1, true, 'Terrestrial');
INSERT INTO public.planet VALUES ('Mars', 4, 4500, 1, false, 'Terrestrial');
INSERT INTO public.planet VALUES ('Jupiter', 5, 4500, 1, false, 'Gas Giant');
INSERT INTO public.planet VALUES ('Saturn', 6, 4500, 1, false, 'Gas Giant');
INSERT INTO public.planet VALUES ('Uranus', 7, 4500, 1, false, 'Ice Giant');
INSERT INTO public.planet VALUES ('Neptune', 8, 4500, 1, false, 'Ice Giant');
INSERT INTO public.planet VALUES ('Proxima b', 9, 4850, 2, false, 'Super-Earth');
INSERT INTO public.planet VALUES ('Sirius b', 10, 242, 3, false, 'White Dwarf Companion');
INSERT INTO public.planet VALUES ('Andromeda P1', 11, 10000, 4, false, 'Exoplanet');
INSERT INTO public.planet VALUES ('Triangulum P1', 12, 8000, 5, false, 'Exoplanet');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Sun', 1, 4600, 0, 1, true);
INSERT INTO public.star VALUES ('Alpha Centauri A', 2, 4850, 4.37, 1, true);
INSERT INTO public.star VALUES ('Sirius A', 3, 242, 8.6, 1, true);
INSERT INTO public.star VALUES ('Andromeda Star 1', 4, 10000, 2540000, 2, true);
INSERT INTO public.star VALUES ('Triangulum Star 1', 5, 8000, 3000000, 3, true);
INSERT INTO public.star VALUES ('Magellanic Star 1', 6, 13000, 158000, 4, true);


--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.black_hole_black_hole_id_seq', 10, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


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


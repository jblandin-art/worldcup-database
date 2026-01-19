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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    year integer NOT NULL,
    round character varying NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (161, 2018, 'Final', 395, 396, 4, 2);
INSERT INTO public.games VALUES (162, 2018, 'Third Place', 397, 398, 2, 0);
INSERT INTO public.games VALUES (163, 2018, 'Semi-Final', 396, 398, 2, 1);
INSERT INTO public.games VALUES (164, 2018, 'Semi-Final', 395, 397, 1, 0);
INSERT INTO public.games VALUES (165, 2018, 'Quarter-Final', 396, 404, 3, 2);
INSERT INTO public.games VALUES (166, 2018, 'Quarter-Final', 398, 406, 2, 0);
INSERT INTO public.games VALUES (167, 2018, 'Quarter-Final', 397, 408, 2, 1);
INSERT INTO public.games VALUES (168, 2018, 'Quarter-Final', 395, 410, 2, 0);
INSERT INTO public.games VALUES (169, 2018, 'Eighth-Final', 398, 412, 2, 1);
INSERT INTO public.games VALUES (170, 2018, 'Eighth-Final', 406, 414, 1, 0);
INSERT INTO public.games VALUES (171, 2018, 'Eighth-Final', 397, 416, 3, 2);
INSERT INTO public.games VALUES (172, 2018, 'Eighth-Final', 408, 418, 2, 0);
INSERT INTO public.games VALUES (173, 2018, 'Eighth-Final', 396, 420, 2, 1);
INSERT INTO public.games VALUES (174, 2018, 'Eighth-Final', 404, 422, 2, 1);
INSERT INTO public.games VALUES (175, 2018, 'Eighth-Final', 410, 424, 2, 1);
INSERT INTO public.games VALUES (176, 2018, 'Eighth-Final', 395, 426, 4, 3);
INSERT INTO public.games VALUES (177, 2014, 'Final', 427, 426, 1, 0);
INSERT INTO public.games VALUES (178, 2014, 'Third Place', 429, 408, 3, 0);
INSERT INTO public.games VALUES (179, 2014, 'Semi-Final', 426, 429, 1, 0);
INSERT INTO public.games VALUES (180, 2014, 'Semi-Final', 427, 408, 7, 1);
INSERT INTO public.games VALUES (181, 2014, 'Quarter-Final', 429, 436, 1, 0);
INSERT INTO public.games VALUES (182, 2014, 'Quarter-Final', 426, 397, 1, 0);
INSERT INTO public.games VALUES (183, 2014, 'Quarter-Final', 408, 412, 2, 1);
INSERT INTO public.games VALUES (184, 2014, 'Quarter-Final', 427, 395, 1, 0);
INSERT INTO public.games VALUES (185, 2014, 'Eighth-Final', 408, 444, 2, 1);
INSERT INTO public.games VALUES (186, 2014, 'Eighth-Final', 412, 410, 2, 0);
INSERT INTO public.games VALUES (187, 2014, 'Eighth-Final', 395, 448, 2, 0);
INSERT INTO public.games VALUES (188, 2014, 'Eighth-Final', 427, 450, 2, 1);
INSERT INTO public.games VALUES (189, 2014, 'Eighth-Final', 429, 418, 2, 1);
INSERT INTO public.games VALUES (190, 2014, 'Eighth-Final', 436, 454, 2, 1);
INSERT INTO public.games VALUES (191, 2014, 'Eighth-Final', 426, 414, 1, 0);
INSERT INTO public.games VALUES (192, 2014, 'Eighth-Final', 397, 458, 2, 1);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (395, 'France');
INSERT INTO public.teams VALUES (396, 'Croatia');
INSERT INTO public.teams VALUES (397, 'Belgium');
INSERT INTO public.teams VALUES (398, 'England');
INSERT INTO public.teams VALUES (404, 'Russia');
INSERT INTO public.teams VALUES (406, 'Sweden');
INSERT INTO public.teams VALUES (408, 'Brazil');
INSERT INTO public.teams VALUES (410, 'Uruguay');
INSERT INTO public.teams VALUES (412, 'Colombia');
INSERT INTO public.teams VALUES (414, 'Switzerland');
INSERT INTO public.teams VALUES (416, 'Japan');
INSERT INTO public.teams VALUES (418, 'Mexico');
INSERT INTO public.teams VALUES (420, 'Denmark');
INSERT INTO public.teams VALUES (422, 'Spain');
INSERT INTO public.teams VALUES (424, 'Portugal');
INSERT INTO public.teams VALUES (426, 'Argentina');
INSERT INTO public.teams VALUES (427, 'Germany');
INSERT INTO public.teams VALUES (429, 'Netherlands');
INSERT INTO public.teams VALUES (436, 'Costa Rica');
INSERT INTO public.teams VALUES (444, 'Chile');
INSERT INTO public.teams VALUES (448, 'Nigeria');
INSERT INTO public.teams VALUES (450, 'Algeria');
INSERT INTO public.teams VALUES (454, 'Greece');
INSERT INTO public.teams VALUES (458, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 192, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 458, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games games_opponent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games games_winner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_winner_id_fkey FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--


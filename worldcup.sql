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
    year integer NOT NULL,
    round character varying(40) NOT NULL,
    game_id integer NOT NULL,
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
    name character varying(50) NOT NULL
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

INSERT INTO public.games VALUES (2018, 'Final', 33, 148, 149, 4, 2);
INSERT INTO public.games VALUES (2018, 'Third Place', 34, 150, 151, 2, 0);
INSERT INTO public.games VALUES (2018, 'Semi-Final', 35, 149, 151, 2, 1);
INSERT INTO public.games VALUES (2018, 'Semi-Final', 36, 148, 150, 1, 0);
INSERT INTO public.games VALUES (2018, 'Quarter-Final', 37, 149, 152, 3, 2);
INSERT INTO public.games VALUES (2018, 'Quarter-Final', 38, 151, 153, 2, 0);
INSERT INTO public.games VALUES (2018, 'Quarter-Final', 39, 150, 154, 2, 1);
INSERT INTO public.games VALUES (2018, 'Quarter-Final', 40, 148, 155, 2, 0);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 41, 151, 156, 2, 1);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 42, 153, 157, 1, 0);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 43, 150, 158, 3, 2);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 44, 154, 159, 2, 0);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 45, 149, 160, 2, 1);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 46, 152, 161, 2, 1);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 47, 155, 162, 2, 1);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 48, 148, 163, 4, 3);
INSERT INTO public.games VALUES (2014, 'Final', 49, 164, 163, 1, 0);
INSERT INTO public.games VALUES (2014, 'Third Place', 50, 165, 154, 3, 0);
INSERT INTO public.games VALUES (2014, 'Semi-Final', 51, 163, 165, 1, 0);
INSERT INTO public.games VALUES (2014, 'Semi-Final', 52, 164, 154, 7, 1);
INSERT INTO public.games VALUES (2014, 'Quarter-Final', 53, 165, 166, 1, 0);
INSERT INTO public.games VALUES (2014, 'Quarter-Final', 54, 163, 150, 1, 0);
INSERT INTO public.games VALUES (2014, 'Quarter-Final', 55, 154, 156, 2, 1);
INSERT INTO public.games VALUES (2014, 'Quarter-Final', 56, 164, 148, 1, 0);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 57, 154, 167, 2, 1);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 58, 156, 155, 2, 0);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 59, 148, 168, 2, 0);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 60, 164, 169, 2, 1);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 61, 165, 159, 2, 1);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 62, 166, 170, 2, 1);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 63, 163, 157, 1, 0);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 64, 150, 171, 2, 1);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (148, 'France');
INSERT INTO public.teams VALUES (149, 'Croatia');
INSERT INTO public.teams VALUES (150, 'Belgium');
INSERT INTO public.teams VALUES (151, 'England');
INSERT INTO public.teams VALUES (152, 'Russia');
INSERT INTO public.teams VALUES (153, 'Sweden');
INSERT INTO public.teams VALUES (154, 'Brazil');
INSERT INTO public.teams VALUES (155, 'Uruguay');
INSERT INTO public.teams VALUES (156, 'Colombia');
INSERT INTO public.teams VALUES (157, 'Switzerland');
INSERT INTO public.teams VALUES (158, 'Japan');
INSERT INTO public.teams VALUES (159, 'Mexico');
INSERT INTO public.teams VALUES (160, 'Denmark');
INSERT INTO public.teams VALUES (161, 'Spain');
INSERT INTO public.teams VALUES (162, 'Portugal');
INSERT INTO public.teams VALUES (163, 'Argentina');
INSERT INTO public.teams VALUES (164, 'Germany');
INSERT INTO public.teams VALUES (165, 'Netherlands');
INSERT INTO public.teams VALUES (166, 'Costa Rica');
INSERT INTO public.teams VALUES (167, 'Chile');
INSERT INTO public.teams VALUES (168, 'Nigeria');
INSERT INTO public.teams VALUES (169, 'Algeria');
INSERT INTO public.teams VALUES (170, 'Greece');
INSERT INTO public.teams VALUES (171, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 64, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 171, true);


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


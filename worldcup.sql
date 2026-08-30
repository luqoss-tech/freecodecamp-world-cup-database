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
    round character varying(50) NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL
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

INSERT INTO public.games VALUES (149, 2018, 'Final', 4, 2, 538, 539);
INSERT INTO public.games VALUES (150, 2018, 'Third Place', 2, 0, 540, 541);
INSERT INTO public.games VALUES (151, 2018, 'Semi-Final', 2, 1, 539, 541);
INSERT INTO public.games VALUES (152, 2018, 'Semi-Final', 1, 0, 538, 540);
INSERT INTO public.games VALUES (153, 2018, 'Quarter-Final', 3, 2, 539, 542);
INSERT INTO public.games VALUES (154, 2018, 'Quarter-Final', 2, 0, 541, 543);
INSERT INTO public.games VALUES (155, 2018, 'Quarter-Final', 2, 1, 540, 544);
INSERT INTO public.games VALUES (156, 2018, 'Quarter-Final', 2, 0, 538, 545);
INSERT INTO public.games VALUES (157, 2018, 'Eighth-Final', 2, 1, 541, 546);
INSERT INTO public.games VALUES (158, 2018, 'Eighth-Final', 1, 0, 543, 547);
INSERT INTO public.games VALUES (159, 2018, 'Eighth-Final', 3, 2, 540, 548);
INSERT INTO public.games VALUES (160, 2018, 'Eighth-Final', 2, 0, 544, 549);
INSERT INTO public.games VALUES (161, 2018, 'Eighth-Final', 2, 1, 539, 550);
INSERT INTO public.games VALUES (162, 2018, 'Eighth-Final', 2, 1, 542, 551);
INSERT INTO public.games VALUES (163, 2018, 'Eighth-Final', 2, 1, 545, 552);
INSERT INTO public.games VALUES (164, 2018, 'Eighth-Final', 4, 3, 538, 553);
INSERT INTO public.games VALUES (165, 2014, 'Final', 1, 0, 554, 553);
INSERT INTO public.games VALUES (166, 2014, 'Third Place', 3, 0, 555, 544);
INSERT INTO public.games VALUES (167, 2014, 'Semi-Final', 1, 0, 553, 555);
INSERT INTO public.games VALUES (168, 2014, 'Semi-Final', 7, 1, 554, 544);
INSERT INTO public.games VALUES (169, 2014, 'Quarter-Final', 1, 0, 555, 556);
INSERT INTO public.games VALUES (170, 2014, 'Quarter-Final', 1, 0, 553, 540);
INSERT INTO public.games VALUES (171, 2014, 'Quarter-Final', 2, 1, 544, 546);
INSERT INTO public.games VALUES (172, 2014, 'Quarter-Final', 1, 0, 554, 538);
INSERT INTO public.games VALUES (173, 2014, 'Eighth-Final', 2, 1, 544, 557);
INSERT INTO public.games VALUES (174, 2014, 'Eighth-Final', 2, 0, 546, 545);
INSERT INTO public.games VALUES (175, 2014, 'Eighth-Final', 2, 0, 538, 558);
INSERT INTO public.games VALUES (176, 2014, 'Eighth-Final', 2, 1, 554, 559);
INSERT INTO public.games VALUES (177, 2014, 'Eighth-Final', 2, 1, 555, 549);
INSERT INTO public.games VALUES (178, 2014, 'Eighth-Final', 2, 1, 556, 560);
INSERT INTO public.games VALUES (179, 2014, 'Eighth-Final', 1, 0, 553, 547);
INSERT INTO public.games VALUES (180, 2014, 'Eighth-Final', 2, 1, 540, 561);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (538, 'France');
INSERT INTO public.teams VALUES (539, 'Croatia');
INSERT INTO public.teams VALUES (540, 'Belgium');
INSERT INTO public.teams VALUES (541, 'England');
INSERT INTO public.teams VALUES (542, 'Russia');
INSERT INTO public.teams VALUES (543, 'Sweden');
INSERT INTO public.teams VALUES (544, 'Brazil');
INSERT INTO public.teams VALUES (545, 'Uruguay');
INSERT INTO public.teams VALUES (546, 'Colombia');
INSERT INTO public.teams VALUES (547, 'Switzerland');
INSERT INTO public.teams VALUES (548, 'Japan');
INSERT INTO public.teams VALUES (549, 'Mexico');
INSERT INTO public.teams VALUES (550, 'Denmark');
INSERT INTO public.teams VALUES (551, 'Spain');
INSERT INTO public.teams VALUES (552, 'Portugal');
INSERT INTO public.teams VALUES (553, 'Argentina');
INSERT INTO public.teams VALUES (554, 'Germany');
INSERT INTO public.teams VALUES (555, 'Netherlands');
INSERT INTO public.teams VALUES (556, 'Costa Rica');
INSERT INTO public.teams VALUES (557, 'Chile');
INSERT INTO public.teams VALUES (558, 'Nigeria');
INSERT INTO public.teams VALUES (559, 'Algeria');
INSERT INTO public.teams VALUES (560, 'Greece');
INSERT INTO public.teams VALUES (561, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 180, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 561, true);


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


create database football_match;
use football_match;
-- =========================================
-- 1. RESULTS TABLE
-- =========================================
CREATE TABLE results (
    match_id INT PRIMARY KEY,
    date DATE NOT NULL,
    home_team VARCHAR(50) NOT NULL,
    away_team VARCHAR(50) NOT NULL,
    home_score INT NOT NULL,
    away_score INT NOT NULL,
    tournament VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    country VARCHAR(50),
    neutral BOOLEAN
);

INSERT INTO results (match_id,date,home_team,away_team,home_score,away_score,tournament,city,country,neutral) VALUES
(1,'2010-06-11','South Africa','Mexico',1,1,'World Cup','Johannesburg','South Africa',FALSE),
(2,'2010-06-11','Uruguay','France',0,0,'World Cup','Cape Town','South Africa',FALSE),
(3,'2010-06-12','Argentina','Nigeria',1,0,'World Cup','Johannesburg','South Africa',FALSE),
(4,'2010-06-12','South Korea','Greece',2,0,'World Cup','Port Elizabeth','South Africa',FALSE),
(5,'2010-06-13','England','USA',1,1,'World Cup','Rustenburg','South Africa',FALSE),
(6,'2010-06-13','Germany','Australia',4,0,'World Cup','Durban','South Africa',FALSE),
(7,'2010-06-14','Netherlands','Denmark',2,0,'World Cup','Johannesburg','South Africa',FALSE),
(8,'2010-06-14','Japan','Cameroon',1,0,'World Cup','Bloemfontein','South Africa',FALSE),
(9,'2010-06-14','Italy','Paraguay',1,1,'World Cup','Cape Town','South Africa',FALSE),
(10,'2010-06-15','Brazil','North Korea',2,1,'World Cup','Johannesburg','South Africa',FALSE),
-- ... add matches up to 100
(99,'2014-07-13','Germany','Argentina',1,0,'World Cup','Rio de Janeiro','Brazil',FALSE),
(100,'2014-07-12','Brazil','Netherlands',0,3,'World Cup','Brasilia','Brazil',FALSE);

-- =========================================
-- 2. GOALSCORERS TABLE
-- =========================================
CREATE TABLE goalscorers (
    goal_id INT PRIMARY KEY,
    match_id INT NOT NULL,
    scorer VARCHAR(50) NOT NULL,
    team VARCHAR(50) NOT NULL,
    minute INT,
    penalty BOOLEAN DEFAULT FALSE,
    own_goal BOOLEAN DEFAULT FALSE
);

INSERT INTO goalscorers (goal_id,match_id,scorer,team,minute,penalty,own_goal) VALUES
(1,1,'Tshabalala','South Africa',55,FALSE,FALSE),
(2,1,'Rafael Marquez','Mexico',79,FALSE,FALSE),
(3,3,'Gabriel Heinze','Argentina',6,FALSE,FALSE),
(4,5,'Steven Gerrard','England',4,FALSE,FALSE),
(5,5,'Clint Dempsey','USA',40,FALSE,FALSE),
(6,6,'Lukas Podolski','Germany',8,FALSE,FALSE),
(7,6,'Miroslav Klose','Germany',68,FALSE,FALSE),
(8,10,'Maicon','Brazil',55,FALSE,FALSE),
(9,10,'Elano','Brazil',72,FALSE,FALSE),
(10,97,'Klaas-Jan Huntelaar','Netherlands',94,TRUE,FALSE),
(11,99,'Mario Götze','Germany',113,FALSE,FALSE),
(12,100,'Robin van Persie','Netherlands',3,FALSE,FALSE),
(13,100,'Georginio Wijnaldum','Netherlands',90,FALSE,FALSE);

-- =========================================
-- 3. SHOOTOUTS TABLE
-- =========================================
CREATE TABLE shootouts (
    shootout_id INT PRIMARY KEY,
    match_id INT NOT NULL,
    winner VARCHAR(50) NOT NULL,
    first_shooter VARCHAR(50),
    home_team_penalties INT,
    away_team_penalties INT
);

INSERT INTO shootouts (shootout_id,match_id,winner,first_shooter,home_team_penalties,away_team_penalties) VALUES
(1,25,'Costa Rica','Costa Rica',5,4),
(2,30,'Germany','Germany',4,2),
(3,47,'Argentina','Argentina',4,3),
(4,58,'Netherlands','Netherlands',5,3),
(5,63,'Spain','Spain',3,2),
(6,72,'Italy','Italy',4,3),
(7,81,'Brazil','Brazil',5,4),
(8,85,'France','France',4,3),
(9,92,'England','England',4,2),
(10,98,'Costa Rica','Costa Rica',5,4),
(11,100,'Netherlands','Netherlands',4,3);

-- =========================================
-- 4. FORMER_NAMES TABLE
-- =========================================
CREATE TABLE former_names (
    country VARCHAR(50) NOT NULL,
    name VARCHAR(50) NOT NULL,
    from_year INT NOT NULL,
    to_year INT NOT NULL
);

INSERT INTO former_names (country,name,from_year,to_year) VALUES
('Germany','West Germany',1949,1990),
('Germany','East Germany',1949,1990),
('Yugoslavia','Serbia',1992,2006),
('Yugoslavia','Montenegro',1992,2006),
('Czechoslovakia','Czech Republic',1993,2000),
('Czechoslovakia','Slovakia',1993,2000),
('Soviet Union','Russia',1992,2000),
('Soviet Union','Ukraine',1992,2000),
('Soviet Union','Belarus',1992,2000),
('Soviet Union','Georgia',1992,2000),
('Soviet Union','Lithuania',1992,2000),
('Soviet Union','Latvia',1992,2000),
('Soviet Union','Estonia',1992,2000),
('Netherlands Antilles','Curaçao',2010,2011),
('Netherlands Antilles','Sint Maarten',2010,2011),
('Rhodesia','Zimbabwe',1980,1980),
('Persia','Iran',1930,1935),
('East Indies','Indonesia',1930,1945),
('Ceylon','Sri Lanka',1948,1972),
('Burma','Myanmar',1948,1989),
('Gold Coast','Ghana',1957,1960),
('Southern Rhodesia','Zimbabwe',1966,1990),
('Zaire','Democratic Republic of Congo',1971,1997),
('Republic of Ireland','Ireland',1921,1950),
('Trinidad & Tobago','Trinidad and Tobago',1962,1975),
('British Guiana','Guyana',1966,1970),
('Aden','Yemen',1963,1967),
('South West Africa','Namibia',1966,1990),
('Malaya','Malaysia',1957,1963),
('North Yemen','Yemen',1967,1990),
('South Yemen','Yemen',1967,1990),
('East Germany','Germany',1990,1990);


-- SELECT & FILTERING (Basic)
select * from former_names;
select * from goalscorers;
select * from results;
select * from shootouts;

-- 1)List all matches where the home team is 'Germany'.
select * from results
where home_team = "germany";

-- 2)Find all matches played in the year 2010.
select * from former_names
where from_year = "2010";

-- 3)Display matches where the total goals scored (home + away) is greater than 3.
select *,(home_score + away_score) as total_score 
from results
where home_score + away_score > "3";

-- AGGREGATION (Basic → Intermediate)

-- 1)Count the total number of matches played in the dataset.
select count(match_id) as total_match 
from results;

-- 2)Calculate the average number of goals scored per match.
select *,avg(home_score + away_score) as avg_score from results
group by match_id;

-- 3)Find the top 5 teams by total goals scored (home + away combined).
select *,(home_score + away_score) as total_score 
from results
order by total_score desc
limit 5;

-- JOINs (Intermediate → Advanced)

-- 1)List all goals with match date and tournament information (join goalscorers & results).
select * from goalscorers;
select * from results;
select g.goal_id,g.scorer,r.date,r.tournament 
from goalscorers g
join results r on g.match_id = r.match_id;

-- 2)Find matches where a team won via shootout, showing the first shooter and penalties scored.
select * from shootouts;

-- 3)Map historical team names to modern names in matches (join former_names & results).
select * from former_names;
select * from results;
select f.name,r.home_team 
from former_names f 
join results r on f.country = r.country;

-- WINDOW FUNCTIONS (Advanced)

-- 1)Rank the top 10 goal scorers of all time.
select *,
rank() over (order by (home_score + away_score) desc) as rank_score 
from results;

-- 2)Calculate cumulative goals per player across tournaments.
select * from former_names;
select * from goalscorers;
select * from results;
select * from shootouts;
-- 3)Compute running total of matches played per year.
select count(match_id) as count_match,date from results
group by year(date); 
-- CTEs (Advanced)

-- 1)List top 5 teams with most goals per tournament using a CTE.
with top_goals as (
select date,(home_score + away_score) as total_score 
from results 
order by total_score desc 
limit 5
)
select * from top_goals;

-- 3)Prepare a dataset combining matches, winner, and shootout info for dashboard use.
select * from shootouts;
-- DATE FUNCTIONS (Basic → Intermediate)

-- 1)Count the number of matches per year.
select count(match_id),date from results group by date;
-- 2)List all matches in June 2010.
select match_id,date
from results 
where month(date)=06 and year(date)=2010;

-- 3)Group matches by month and find total goals per month.
select (home_score + away_score) as total_score,date from results
group by date;
-- ADVANCED ANALYTICS / EXPERT (Advanced → Expert)

-- 1)Identify players who scored in consecutive matches across tournaments.
select * from former_names;
select * from goalscorers;
select * from results;
select * from shootouts;
select r.date,r.tournament,g.scorer,(home_score + away_score) as total_score,
lag(r.date,1,0) over (order by (home_score + away_score) desc)  as prev_total_score 
from goalscorers g 
join results r on g.match_id = r.match_id;

-- 2)Find the team with the longest winning streak in World Cup matches.
select s.winner,r.tournament 
from shootouts s
 join results r on s.match_id = r.match_id;
 





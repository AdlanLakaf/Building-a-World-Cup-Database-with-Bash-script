# Building-a-World-Cup-Database-with-Bash-script
# World Cup Database Project


![Bash](https://img.shields.io/badge/bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![freeCodeCamp](https://img.shields.io/badge/freecodecamp-27273D?style=for-the-badge&logo=freecodecamp&logoColor=white)


This project is part of the **[FreeCodeCamp Relational Database](https://www.freecodecamp.org/learn/relational-database/)** section.  
The goal is to build and query a PostgreSQL database for World Cup data, including games, teams, scores, and statistics.

---

## Project Overview

The database stores **information about World Cup matches**:

- Each team (`teams`) has a unique ID and a name.
- Each game (`games`) records the year, round, winner, opponent, and goals scored.
- Foreign keys ensure **data integrity** between games and teams.

---

## ![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)  Database Schema 

### `teams` Table

| Column    | Type        | Constraints           |
|-----------|------------|---------------------|
| team_id   | SERIAL      | PRIMARY KEY          |
| name      | VARCHAR(50) | UNIQUE NOT NULL      |

### `games` Table

| Column        | Type                  | Constraints                              |
|---------------|---------------------|-----------------------------------------|
| game_id       | SERIAL               | PRIMARY KEY                              |
| year          | INTEGER              | NOT NULL                                 |
| round         | VARCHAR(50)          | NOT NULL                                 |
| winner_id     | INTEGER              | NOT NULL, FOREIGN KEY → teams(team_id)  |
| opponent_id   | INTEGER              | NOT NULL, FOREIGN KEY → teams(team_id)  |
| winner_goals  | INTEGER              | NOT NULL                                 |
| opponent_goals| INTEGER              | NOT NULL                                 |

---
## ![Bash](https://img.shields.io/badge/bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)  Bash .sh files 
### Building and Querying the Database with Bash

We used a Bash script to manage the World Cup database workflow. The script:

Creates the teams and games tables with proper primary and foreign key constraints.

Reads the games.csv file and inserts teams and games, handling duplicates automatically.

Executes SQL queries directly from Bash to generate statistics such as total goals, averages, tournament winners, and lists of participating teams.

This setup allows the entire database creation, data insertion, and querying process to be automated efficiently.
## CSV Data

The project uses `games.csv`:

```csv
year,round,winner,opponent,winner_goals,opponent_goals
2018,Final,France,Croatia,4,2
...

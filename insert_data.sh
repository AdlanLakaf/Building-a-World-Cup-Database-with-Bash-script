#!/bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

INSERT_team() {
  local TEAM_NAME=$1
  local ESCAPED_TEAM_NAME=$(echo "$TEAM_NAME" | sed "s/'/''/g")
  
  # Insert team if not exists
  $PSQL "INSERT INTO teams(name) VALUES('$ESCAPED_TEAM_NAME') ON CONFLICT (name) DO NOTHING;" > /dev/null
}


# First pass: Insert all teams
while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $YEAR != "year" ]]
  then
    INSERT_team "$WINNER"
    INSERT_team "$OPPONENT"
  fi
done < games.csv

# Second pass: Insert games
while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $YEAR != "year" ]]
  then
    # Escape team names for SQL
    ESCAPED_WINNER=$(echo "$WINNER" | sed "s/'/''/g")
    ESCAPED_OPPONENT=$(echo "$OPPONENT" | sed "s/'/''/g")
    ESCAPED_ROUND=$(echo "$ROUND" | sed "s/'/''/g")
    
    W_TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$ESCAPED_WINNER'")
    L_TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$ESCAPED_OPPONENT'")
    
    $PSQL "INSERT INTO games(year,round,winner_id,opponent_id,winner_goals,opponent_goals) VALUES($YEAR,'$ESCAPED_ROUND',$W_TEAM_ID,$L_TEAM_ID,$WINNER_GOALS,$OPPONENT_GOALS);"
    
    echo "$YEAR | $ROUND | $WINNER | $OPPONENT | $WINNER_GOALS | $OPPONENT_GOALS"
  fi
done < games.csv
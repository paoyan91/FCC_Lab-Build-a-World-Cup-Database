#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

echo 'insert executing...';

#When you run your insert_data.sh script, it should add each unique team to the teams table. There should be 24 rows
# '1d' delete 1st line
sed '1d' games.csv | while IFS=',' read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do 
  # check if team name already exits yet and  add teams table(name) Add team for their ID
  # or with UNIQUE constraint just add them and let postgresql hanndle duplicate.

#Team_id added
  TEAM_INSERTED=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER'),('$OPPONENT') ON CONFLICT(name) DO NOTHING")  
# get thier ID
  WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
  OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
# Insert into games table
#year,round,winner_id,opponent_id,winner_goals,opponent_goals
  GAMES_INSERTED=$($PSQL "INSERT INTO games(year,round,winner_id,opponent_id,winner_goals,opponent_goals) VALUES($YEAR,'$ROUND',$WINNER_ID,$OPPONENT_ID,$WINNER_GOALS,$OPPONENT_GOALS)")
  
done

echo 'insert complete.'
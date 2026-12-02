#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# Number
if [[ $1 =~ ^[0-9]+$ ]]
then
  ELEMENT=$($PSQL "select e.atomic_number, e.symbol, e.name, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
  from elements e
  join properties p on e.atomic_number = p.atomic_number
  join types t on p.type_id = t.type_id
  where e.atomic_number = $1
  ")
else
  ELEMENT=$($PSQL "select e.atomic_number, e.symbol, e.name, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
  from elements e
  join properties p on e.atomic_number = p.atomic_number
  join types t on p.type_id = t.type_id
  where e.symbol = '$1' or name = '$1'
  ")
fi

if [[ -z $ELEMENT ]]
then
  echo "I could not find that element in the database."
else
  echo $ELEMENT | while IFS="|" read ATOMIC_NUMBER SYMBOL NAME TYPE MASS MELTING_POINT BOILING_POINT
  do
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
  done
fi
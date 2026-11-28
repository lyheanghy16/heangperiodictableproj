#!/bin/bash

# Connect to the periodic_table database
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# Check if an argument was provided
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# Search by atomic number, symbol, or name
if [[ $1 =~ ^[0-9]+$ ]]
then
  ELEMENT=$($PSQL "SELECT elements.atomic_number || '|' || elements.name || '|' || elements.symbol || '|' || types.type || '|' || properties.atomic_mass || '|' || properties.melting_point_celsius || '|' || properties.boiling_point_celsius FROM elements INNER JOIN properties USING (atomic_number) INNER JOIN types USING (type_id) WHERE elements.atomic_number = $1")
else
  ELEMENT=$($PSQL "SELECT elements.atomic_number || '|' || elements.name || '|' || elements.symbol || '|' || types.type || '|' || properties.atomic_mass || '|' || properties.melting_point_celsius || '|' || properties.boiling_point_celsius FROM elements INNER JOIN properties USING (atomic_number) INNER JOIN types USING (type_id) WHERE elements.symbol = '$1' OR elements.name = '$1'")
fi

# Handle invalid element input
if [[ -z $ELEMENT ]]
then
  echo "I could not find that element in the database."
  exit
fi

# Split the query result into variables
IFS="|" read -r ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING <<< "$ELEMENT"

# Display the element information
echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
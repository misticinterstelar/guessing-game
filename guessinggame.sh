#!/usr/bin/env bash
# File: guessinggame.sh

function get_file_count {
  ls -1 | wc -l | tr -d ' '
}

file_count=$(get_file_count)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while [[ $guess -ne $file_count ]]
do
  read -p "Enter your guess: " guess

  if [[ ! $guess =~ ^[0-9]+$ ]]
  then
    echo "Please enter a valid positive number."
    guess=-1
  elif [[ $guess -lt $file_count ]]
  then
    echo "Your guess is too low. Try again!"
  elif [[ $guess -gt $file_count ]]
  then
    echo "Your guess is too high. Try again!"
  else
    echo "Congratulations! You guessed the correct number of files: $file_count"
  fi
done
#!/usr/bin/env bash

# Function to count files
file_count() {
  find . -maxdepth 1 -type f | wc -l
}

num_files=$(file_count)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"
read guess

while [[ $guess -ne $num_files ]]
do
    if [[ $guess -lt $num_files ]]; then
        echo "Too low, try again:"
    else
        echo "Too high, try again:"
    fi
    read guess
done

echo "🎉 Congratulations! You guessed right: $num_files files."

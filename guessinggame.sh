#!/usr/bin/env bash

# guessinggame.sh
# Ask the user to guess how many files are in the current directory.

count=$(ls -1 | wc -l)   # number of (non-hidden) entries in current directory

prompt_message() {
    echo "I will ask you to guess how many files (non-hidden) are in the current directory."
    echo "Enter a non-negative integer as your guess."
}

get_guess_and_check() {
    while true; do
        read -p "Your guess: " guess
        # Validate numeric input
        if ! [[ $guess =~ ^[0-9]+$ ]]; then
            echo "That is not a valid non-negative integer. Try again."
            continue
        fi

        if (( guess < count )); then
            echo "Too low — try again."
        elif (( guess > count )); then
            echo "Too high — try again."
        else
            echo "Congratulations — that's correct!"
            break
        fi
    done
}

# Program start
prompt_message
get_guess_and_check

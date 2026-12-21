#!/bin/bash

echo "TheGoodGit"

if [ -z "$1"]; then
    # no parameters - print the help message
    echo "--- Welcome to TheGoodGit ---"
    echo "  its just another useless script that makes your git experience easier!"
else
    case "$1" in
    "acp") # add, commit, push (adds all the changes, commits them and pushes to the remote)
        git add .
        if [ -z "$var" ]; then # if the commit message is unset, just commit something.
            git commit -m "made something :D"
        else
            git commit -m "$2"
        fi
        git push
        ;;

    "c") echo "git commit -m test" ;;
    "psh") echo "git psh" ;;
    "pl") echo "git commit -m test" ;;
    esac
fi

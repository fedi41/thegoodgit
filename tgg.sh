#!/bin/bash

echo "TheGoodGit"

case "$1" in
"acp") # add, commit, push (adds all the changes, commits them and pushes to the remote)
    git add .
    if [[ -z "$var" ]]; then # if the commit message is unset, just commit something.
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

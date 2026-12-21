#!/bin/bash

echo "TheGoodGit"

DefaultMessage="made something :D"

cmd_acp() { # add, commit, push (adds all the changes, commits them and pushes to the remote)
    git add .
    if [ -z "$2" ]; then # if the commit message is unset, just commit something.
        git commit -m "$DefaultMessage"
    else
        git commit -m "$1"
    fi
    git push
}
c_acp() {
    git commit -m "$1"
}

if [ -z "$1"]; then
    # no parameters - print the help message
    echo "--- Welcome to TheGoodGit ---"
    echo "  its just another useless script that makes your git experience easier!"
    echo "  it groups commonly used commands together to make your workflow faster :D"
    echo "Note: its optional to provide a commit message, by default tgg will commit with this one:"
    echo "\"$DefaultMessage\""
    echo "COMMANDS:"
    echo "- tgg acp <commit_message> | adds all the changes, commits and pushes them."
    echo "- tgg c <commit_message>   | just commit with a message"
    echo "- tgg cd <repo url>        | clones a repo and cd's to its directory"

else
    case "$1" in
    "acp") cmd_acp "$2" ;;
    "c") cmd_c "$2" ;;
    esac
fi

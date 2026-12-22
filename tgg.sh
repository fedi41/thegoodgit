#!/bin/bash

DefaultMessage="made something :D"

cmd_upload() { # add, commit, push (adds all the changes, commits them and pushes to the remote)
    git add .
    if [ -z "$2" ]; then # if the commit message is unset, just commit something.
        git commit -m "$DefaultMessage"
    else
        git commit -m "$1"
    fi
    git push
}
cmd_get() {
    git clone "$1"
    repo=$(echo "$1" | sed -E 's|.*/([^/]+)(\.git)?$|\1|')
    cd "$repo/"
}
cmd_github_clone() {
    if [ -z "$1" || -z "$2" ]; then
        echo "please provide the username and the repo"
        exit 1
    fi
    git clone "https://github.com/$1/$2.git"
    cd "$2/"
}

if [ -z "$1" ]; then
    # no parameters - print the help message
    echo "--- Welcome to TheGoodGit ---"
    echo "  its just another useless script that makes your git experience easier!"
    echo "  it groups commonly used commands together to make your workflow faster :D"
    echo "Note: its optional to provide a commit message, by default tgg will commit with this one:"
    echo "\"$DefaultMessage\""
    echo "COMMANDS:"
    echo "- tgg upload <commit_message> | adds all the changes, commits and pushes them."
    echo "- tgg c <commit_message>      | just commit with a message"
    echo "- tgg gh <user> <repo>        | clones a repo from github and cd's to its directory"
    echo "- tgg clone <url>             | clones a repo and cd's to its directory"

else
    case "$1" in
    "upload") cmd_upload "$2" ;;
    "get") cmd_get "$2" ;;
    "gh") cmd_github_clone "$2" "$3" ;;
    esac
fi

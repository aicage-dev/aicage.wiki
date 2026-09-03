#!/bin/sh

# parse agent from this scripts filename (format 'aicage-<agent>.*')
name=${0##*/}
agent=${name#aicage-}
agent=${agent%%.*}

# run agent in aicage container while passing arguments
exec /home/stefan/development/github/aicage/aicage/.venv/bin/aicage --menu none "$agent" "$@"

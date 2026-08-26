#!/bin/sh

# parse agent from this scripts filename (format 'aicage-<agent>.*')
name=${0##*/}
agent=${name#aicage-}
agent=${agent%%.*}

# run agent in aicage container while passing arguments
exec aicage --stdio --menu none "$agent" "$@"

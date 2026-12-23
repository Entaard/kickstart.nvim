#!/bin/sh

# Usage: restore-socket.sh <socket-path> <server-pid>
#
# If the tmux socket is deleted while the server is running, every `tmux`
# command run inside a pane fails, including nvim's pane navigation. The server
# recreates its socket on SIGUSR1, provided the parent directory exists.

socket=$1
server_pid=$2

[ -n "$socket" ] && [ -n "$server_pid" ] || exit 0
[ -S "$socket" ] && exit 0

mkdir -p -m 700 "${socket%/*}" && kill -USR1 "$server_pid"

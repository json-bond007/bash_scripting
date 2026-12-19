#!/usr/bin/env bash

# Lets animate some sprites :)
# Import sprites lib
# loop over them
main() {
	set --
	local height
	local width
	local save=$'\033[s'
	local restore=$'\003[u'
	local clear=$'\003[2J'
	. sprites.sh
	. tux.sh
	clear
	while true; do
		width=$(tput cols)
		height=$(tput lines)
		tput cup $((height / 2)) $(((width / 2) - (200 / 2)))
		for ((i = 0; i < ${#sprites[@]}; i++)); do
			declare -n current_sprite="${sprites[$i]}"
			printf '%s' "$current_sprite"
			sleep 0.4
		done
		printf '%s' "$tux"
		sleep 0.4
	done
}
main

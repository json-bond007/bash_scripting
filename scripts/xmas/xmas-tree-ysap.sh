#!/usr/bin/env bash

# Made following the tutorial at: https://www.youtube.com/watch?v=NENq-G2PsTo
if [[ -w tree.sh ]]; then
	. tree.sh
else
	source <(curl -fsSL curl -fsSL https://raw.githubusercontent.com/json-bond007/bash_scripting/refs/heads/main/scripts/xmas/tree.sh)
fi
# Colors
reset=$(tput sgr0)
tree_green=$(tput setaf 002)
yellow=$(tput setaf 003)
gray=$(tput setaf 59)
xmas_tree_height=22
xmas_tree_width=35
dim=(
	$(tput rdim)
	$(
		tput dim
		tput blink
	)
)
# lights color
lights=(
	$(tput setaf 111)
	$(tput setaf 208)
	$(tput setaf 198)
	$(tput setaf 155)
)
# center
# main void function
tput clear
xmas_tree=${xmas_tree//&/${yellow}\&${tree_green}}
xmas_tree=${xmas_tree//'/${yellow}\'${tree_green}/}
xmas_tree=${xmas_tree//\"/${yellow}\"${tree_green}}
xmas_tree=${xmas_tree//,/${yellow}\,${tree_green}}
xmas_tree=${xmas_tree//\(/${yellow}\(${tree_green}}
xmas_tree=${xmas_tree//\)/${yellow}\)${tree_green}}
xmas_tree=${xmas_tree//~/${yellow}\~${tree_green}}
xmas_tree=${xmas_tree//\`/${yellow}\`${tree_green}}
xmas_tree=${xmas_tree//;/${yellow}\;${tree_green}}
xmas_tree=${xmas_tree//./${yellow}\.${tree_green}}
xmas_tree=${xmas_tree//_/${yellow}_${tree_green}}
xmas_tree=${xmas_tree//:/${yellow}\:${tree_green}}
xmas_tree=${xmas_tree//-/${yellow}-${tree_green}}
old_xmas_tree=$xmas_tree
len=${#lights[@]}
cleanup() {
	tput rmcup
}
trap cleanup exit
tput civis
real_time=$EPOCHSECONDS
# redraw() {
cols=$(tput cols)
lines=$(tput lines)
x_offset=$(((cols - xmas_tree_width) / 2))   # pad before first char
y_offset=$(((lines - xmas_tree_height) / 2)) # blank lines before first row
# }
# trap redraw WINCH
i=0
while true; do
	#redraw
	xmas_tree=$old_xmas_tree
	elapsed_time=$((EPOCHSECONDS - real_time))
	# make it blink just like real incandescent lights
	if ((elapsed_time > 10)); then
		xmas_tree=${xmas_tree//0/${gray}${dim[1]}0${reset}${tree_green}}
		xmas_tree=${xmas_tree//@/${gray}${dim[1]}0${reset}${tree_green}}
		xmas_tree=${xmas_tree//ñ/${gray}${dim[1]}0${reset}${tree_green}}
		xmas_tree=${xmas_tree//ñ1/${gray}${dim[1]}0${reset}${tree_green}}
		xmas_tree=${xmas_tree//o/${gray}${dim[1]}0${reset}${tree_green}}
		real_time=$EPOCHSECONDS
		# xmas_tree=${xmas_tree//0/${gray}${dim[1 ^ 1]}0${tree_green}}
		# xmas_tree=${xmas_tree//@/${gray}${dim[1 ^ 1]}@${tree_green}}
		sleep 0.5
	else
		xmas_tree=${yellow}${xmas_tree}
		xmas_tree=${xmas_tree//v/${yellow}v$tree_green }
		xmas_tree=${xmas_tree//0/${lights[$i % ${len}]}@${tree_green}}
		xmas_tree=${xmas_tree//@/${lights[($i + 1) % $len]}@${tree_green}}
		xmas_tree=${xmas_tree//ñ/${lights[($i + 2) % $len]}@${tree_green}}
		xmas_tree=${xmas_tree//o/${lights[($i + 3) % $len]}@${tree_green}}
		xmas_tree=${xmas_tree//ñ1/${lights[($i + 4) % $len]}@${tree_green}}
	fi
	# The tree must be renderd in the center of grid(terminal T_total_cells=cols*lines)
	#  For each new line after a \n
	#  TODO make ltrim rtrim function and normalize, then count
	mapfile -d $'\n' -t xmas_tree_lines < <(printf '%s' "$xmas_tree")
	for ((j = 0; j < ${#xmas_tree_lines[@]}; j++)); do
		tput cup $((y_offset + j)) $(($x_offset - 7))
		printf '%s\n' "${xmas_tree_lines[$j]}"
	done
	echo "${reset}"
	# wrap the values of i to the max number in the array
	i=$(((i + 1) % 4))
	sleep 1
done

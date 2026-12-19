#!/usr/bin/env bash

# Made following the tutorial at: https://www.youtube.com/watch?v=NENq-G2PsTo
. tree.sh
# Colors
reset=$(tput sgr0)
tree_green=$(tput setaf 002)
yellow=$(tput setaf 003)
gray=$(tput setaf 59)
xmas_tree_height=23
xmas_tree_width=44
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
echo "e"
while true; do
	#redraw
	xmas_tree=$old_xmas_tree
	elapsed_time=$(($EPOCHSECONDS - real_time))
	# make it blink just like real incandescent lights
	if ((elapsed_time > 10)); then
		xmas_tree=${xmas_tree//0/${gray}${dim[1]}0${reset}${tree_green}}
		xmas_tree=${xmas_tree//@/${gray}${dim[1]}@${reset}${tree_green}}
		real_time=$EPOCHSECONDS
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
	tput cup $y_offset $x_offset
	printf '%s' "$xmas_tree"
	# xmas_tree=${xmas_tree//0/${gray}${dim[1 ^ 1]}0${tree_green}}
	# xmas_tree=${xmas_tree//@/${gray}${dim[1 ^ 1]}@${tree_green}}
	echo "${reset}"
	# wrap the values of i to the max number in the array
	i=$(((i + 1) % 4))
	sleep 1
done

#!/usr/bin/env bash
# Script del examen de ASO bash shell scripting
shopt -s globstar
shopt -s extglob
basename() {
	local files
	files=${1%"${1##*[!/]}"}
	files=${files##*/}
	files=${files%"${2/"$files"/}"}
	printf -v mybasename '%s\n' "${files:-/}"
}
dirname() {
	local files=${1:-.}
	[[ $files != *[!/]* ]] && {
		printf '/\n'
		return
	}
	files=${files%%"${files##*[!/]}"}
	[[ $files != */* ]] && {
		printf '.\n'
		return
	}
	files=${files%/*}
	files=${files%%"${files##*[!/]}"}
	printf -v mypath '%s\n' "${files:-/}"
}

rename-file() {
	local myfiles="$1"
	basename "$myfiles"
	dirname "$myfiles"
	if [[ -f "myfiles" ]] && [[ -w "mypath" ]]; then
		mtime="$(stat -c '%y' $myfiles)"
		mtime="${mtime%%.*}"
		newname="mypath{mtime}_${mybasename}"
		echo "$myfiles""${newname}" && {
			return 0 && printf '%s\n' "File Renamed: ${myfiles} -> ${newname}"
		}
	else
		return 1 && echo "$myfiles is not a regular file or doesnt exist"
	fi
}

main() {
	if ((${#files} > 1)); then
		for ((i = 0; ${#files[@]} >= i; i++)); do
			if [[ -f "${files[$i]}" ]]; then
				rename-file "${files}"
			elif [[ -d "${files[$i]}" ]] && [[ -w "${files[$i]}" ]]; then
				# Second for loop to itinerate over the files inside the dir
				dir_files=("${files[$i]}/*")
				for ((j = 0; ${#dir_files[@]} >= j; j++)); do
					if [[ -f ${dir_files[$j]} ]]; then
						rename-file "${dir_files[@]}"
					else
						continue
					fi
				done
			else
				continue && return 1
			fi
		done
	else
		rename-file "${files[@]}"
	fi
}

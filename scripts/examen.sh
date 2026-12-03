#!/usr/bin/env bash
# Script for ASO exam in pure bash
shopt -s globstar
shopt -s extglob
shopt -s dotglob
shopt -s nullglob
enable finfo
basename() {
	local files
	files=${1%"${1##*[!/]}"}
	files=${files##*/}
	files=${files%"${2/"$files"/}"}
	printf -v mybasename '%s' "${files:-/}"
}
dirname() {
	local files=${1:-.}
	[[ $files != *[!/]* ]] && {
		printf -v mypath '/'
		return
	}
	files=${files%%"${files##*[!/]}"}
	[[ $files != */* ]] && {
		printf -v mypath '.'
		return
	}
	files=${files%/*}
	files=${files%%"${files##*[!/]}"}
	printf -v mypath '%s' "${files:-/}"
}

rename-file() {
	local myfiles="$1"
	basename "$myfiles"
	dirname "$myfiles"
	: "${mypath:-"$PWD"}"
	if [[ -f "$myfiles" && -w "$mypath" ]]; then
		mtime="$(finfo -m "$myfiles")"
		printf -v mtime_new '%(%Y-%m-%d_%H:%M:%S)T' "$mtime"
		[[ "." == "$mypath" ]] && newname="${mtime_new}_${mybasename}" || newname="$mypath${mtime_new}_${mybasename}"
		echo "$myfiles" "${newname}" && {
			return 0 && printf '%s\n' "File Renamed: ${myfiles} -> ${newname}"
		}
	else
		return 1 && echo "$myfiles is not a regular file or doesnt exist"
	fi
}

main() {
	local -a files dir_files
	files=("$@")
	# if less than one then straigh up rename
	# else rename
	if ((${#files[@]} > 1)); then
		for ((i = 0; ${#files[@]} > i; i++)); do
			if [[ -f "${files[$i]}" && "${files[$i]}" != @([0-9][0-9][0-9][0-9])-@([1-9]|1[0-2])-@(0[1-9]|[12][0-9]|3[01])-@(?([1-2])[0-9]):@([0-5][0-9]):@([0-5][0-9])*([a-zA-Z]).+([a-zA-Z]) ]]; then
				rename-file "${files[$i]}"
			elif [[ -d "${files[$i]}" ]] && [[ -w "${files[$i]}" ]]; then
				# Second for loop to itinerate over the files inside the dir
				dir_files=("${files[$i]}"/*)
				for ((j = 0; ${#dir_files[@]} > j; j++)); do
					if [[ -f "${dir_files[$j]}" ]]; then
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
		rename-file "${files[0]}"
	fi
}

main "$@"
shopt -u globstar
shopt -u extglob
shopt -u dotglob
shopt -u nullglob

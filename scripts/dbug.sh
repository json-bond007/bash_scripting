#!/usr/bin/env bash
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
		mtime="$(stat -c '%y' "$myfiles")"
		mtime="${mtime%%.*}"
		[[ "." == "$mypath" ]] && newname="${mtime}_${mybasename}" || newname="$mypath${mtime}_${mybasename}"
		echo "$myfiles" "${newname}" && {
			return 0 && printf '%s\n' "File Renamed: ${myfiles} -> ${newname}"
		}
	else
		return 1 && echo "$myfiles is not a regular file or doesnt exist"
	fi
}

rename-file "$1"

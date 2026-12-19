#!/usr/bin/env bash
x=2
letters=($x b c d)
main() {

	elem2=$1"[2]"
	echo ${!elem2}
}
main letters

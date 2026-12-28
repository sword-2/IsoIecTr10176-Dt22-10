#!/bin/sh
source file/ExistsFile.sh #This path relative to the calling script diversity.sh. It is not relative to the location of the sourced file. The golang import skipped the complexity of knowing the location of calling program.

RmFile() { #capital letter starting function name mimics Golang import (source) vs private variable
	#Return value mostly text to operator
	ExistsFile "${1}"
	status1=$? #Exit code

	if [ "${status1}" -eq 0 ]; then
	#if [ -f $1 ]; then
		printf '\nRmFile(): file exists (%s), removing it' "${1}"
		rm "${1}"
		return 0
	elif [ "${status1}" -eq 1 ]; then
		printf '\nRmFile(): file not observed to exist (%s), nothing to remove' "${1}"
		return 1
	else
		printf '\nRmFile(): unknown error when checking existence of file (%s)' "${1}"
		return 2
	fi
}

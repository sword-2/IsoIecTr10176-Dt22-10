#!/bin/sh

ExistsFile() { # capital letter starting function name mimics Golang method to distinguish what can be imported (sourced) vs private
	#Return content is both text message and exit code. Exit codes nebuously defined in bash manual: https://www.gnu.org/software/bash/manual/html_node/Exit-Status.html
	if [  -f $1 ]; then
		printf '\nExistsFile(): output file (%s) exists.' "${1}"
		return 0
	else
		printf '\nExistsFile(): output file (%s) NOT observed to exist' "${1}"
		return 1
	fi
}

#!/bin/sh


#This script tests some small code units to verify they are functioning in one environment. These code units may be used to compare diversity among selected programming langauges.

#Source, import, include commonly used code
	#file functions
		for f in "${HOME}"/intl/2-apps_tools/bash/file/*.sh; do
			source "$f"
		done

main() {
	#Actual tests
	pth='file/temp.txt'
	data='some dummy data to put in temp file'
	WriteString "${pth}" "${data}"
	RmFile "${pth}" #Try to remove the temporary file
	ExistsFile "${pth}" #See if temporary file still exists.

	#ec=$?
	#printf '\nexit code from ExistsFile was (%d)' ${ec}
}

main "$@"; exit 0

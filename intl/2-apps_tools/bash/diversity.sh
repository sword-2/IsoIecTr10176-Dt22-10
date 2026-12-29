#!/bin/sh

#Source, import, include local common bash code
	#get funtion source_mod that can source one file or whole directory with /*.sh
	source "${HOME}"/intl/2-apps_tools/bash/source/source_mod.sh 
	source_mod "$HOME/intl/2-apps_tools/bash/file/" '*' #simple file functions
	#source_mod "$HOME/intl/2-apps_tools/bash/variables/Pray.sh" '1' #variables for this unit

#This script tests some small code units to verify they are functioning in one environment. These code units may be used to compare diversity among selected programming langauges.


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

#!/bin/sh
#shebang was to bash instead of dash last time it was checked in local environment

#Source / import / include some other code
source_mod() {
	#Arguments:
		#$1 path to a directory
		#$2 - whether to load all in path or just one file. '*' for all, '1' for one.
	
	case "$2" in
		'1')
			source "$1"
			if [ $? -ne 0 ]; then
				printf '\nError: sourcing file %s' "$1"
				return 1
			else
				printf '\nSuccessfully sourced file %s' "$1"
				return 0
			fi
			;;
		'*')
			for f in "$1"*.sh; do
    			source "$f"
				if [ $? -ne 0 ]; then
					printf '\nError: sourcing file %s, returning early' "$f"
					return 1
				fi
			done
			printf '\nSuccessfully sourced any files in directory %s, if present' "$1"
			return 0
			;;
		*)
			printf '\nunexpected argument in $2 %s. Expected * or 1' "$2"
			return 1
		;;
	esac
}

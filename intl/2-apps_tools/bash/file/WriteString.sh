#!/bin/sh

WriteString() { # capital letter starting function name mimics Golang method to distinguish what can be imported (sourced) vs private
	#Arguments
		#$1 - path to file
		#$2 - data to write
	printf '\nWriteString(): writing to path %s' "${1}" 
		printf '%s' "${2}" > "${1}" #Overwrite file instead of append

	return 0 #assume it went well
}

#Methods not attempted ...
	#touch "${1}" #not attempted as redirection operator (>) chosen first to combine touch and append.

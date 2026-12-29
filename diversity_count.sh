#!/bin/sh
#Count differences between file(s)
#Code copied from here (https://stackoverflow.com/questions/27236891/diff-command-to-get-number-of-different-lines-only)


diversity_count() {
	ExistsFile_Go='CaesarUS/2-apps_tools/Google/Go/file/ExistsDir.go'
	ExistsFile_bash='intl/2-apps_tools/bash/file/ExistsFile.sh'
	ExistsFile_fpc='CaesarEU/2-apps_tools/fpc/file/ExistsFileUnit.pas'
	go_bash=$(diff -y --suppress-common-lines ${ExistsFile_Go} ${ExistsFile_bash} | wc -l)
	bash_fpc=$(diff -y --suppress-common-lines ${ExistsFile_bash} ${ExistsFile_fpc} | wc -l)
	go_fpc=$(diff -y --suppress-common-lines ${ExistsFile_Go} ${ExistsFile_fpc} | wc -l)

	printf '\nThe way diff command was used to count differnces in ExistsFile resulted in go->bash (%d), bash->fpc (%d), and go-fpc (%d)\n' $go_bash $bash_fpc $go_fpc
}


diversity_count "$@"; exit 0

//Remove a file

package file

import (
	"fmt"
	"os"
	//"errors"
)



//returns true if file removed, else false. And possible error too
func RmFile(path *string) (bool, error) {

	_, err := ExistsFile(path)	// Check if file exists
	if err != nil {
		fmt.Println("RmFile(): error on path ", *path)
		return false, err
	} else {
		// Attempt to remove the file
		if err3 := os.Remove(*path); err != nil {
			fmt.Errorf("RmFile(): failed to remove file: %w, returning early", err3)
			return false, err3
		}
		fmt.Println("RmFile(): removed file ", *path)
		return true, nil
	}
}

//Does a file/path exist

package file

import (
	"fmt"
	"os"
	"errors"
)

//returns true if path exists, else false. And possible error too
func ExistsFile(path *string) (bool, error) {

	// Check if file exists
		_, err := os.Stat(*path)
		if os.IsNotExist(err) {
			// Path does not exist
			fmt.Println("ExistsFile(): ", *path, " does not exists")
			return false, nil
		} else if err != nil {
			//Some other error occurred while checking
			fmt.Println("ExistsFile(): error ")
			return false, errors.New(err.Error())
		} else {
			fmt.Println("ExistsFile(): ", *path, " does exists")
			return true, nil
		}


}

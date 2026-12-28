//file writing - string

package file

import (
	"fmt"
	"os"
)


// Write string to file
func WriteString(path *string, data *string) error {

	//create
		file, err := os.Create(*path) // Create or truncate the file as opposed to append
		if err != nil {
			fmt.Println("WriteString(): error on os.Create: ", *path)
			return err
		}
		defer file.Close()

	//write
		_, err = file.WriteString(*data)
		if err != nil {
			fmt.Println("WriteString(): error on WriteString(): ", *path)
			return err
		}
		fmt.Println("WriteString(): wrote data to path: ", *path)
	return nil
}


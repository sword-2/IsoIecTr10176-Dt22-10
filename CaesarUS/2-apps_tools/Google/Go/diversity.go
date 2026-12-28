// diversity.go.

// diversity.go - verify selected small code modules are curently operating

package main //package keyword is like the free pascal 'program' statement

import (  //import like the free pascal compiler's "uses" statement
	//"fmt"
	//"os"
	gfs "writingGo/file" //gross simplification of linux cat
	//gprt "writingGo/print" //gross simplification of linux cat
)


func main() {
	//fmt.Println("diversity.go - debugging - main()\n")

	//Actual tests
		var pth string ="file/temp.txt"
		var data string ="some dummy data to put in temp file"
	gfs.WriteString(&pth, &data)
	gfs.RmFile(&pth)
	gfs.ExistsFile(&pth)

}


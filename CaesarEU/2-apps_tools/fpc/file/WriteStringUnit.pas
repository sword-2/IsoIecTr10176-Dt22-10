{$mode delphi}
unit WriteStringUnit;

//Write a String to a path
//FPC had something already here - https://www.freepascal.org/docs-html/current/rtl/system/write.html

interface

uses
	SysUtils;

procedure WriteString(var pth: string; var data: string);

implementation

procedure WriteString(var pth: string; var data: string);
var
  textFile: System.TextFile;

begin
try
	WriteLn('WriteString(): writing to path ', pth);

    // Assign the file variable to a filename
    AssignFile(textFile, pth);

    // Create the file if it does not exist, and open for writing
    Rewrite(textFile);

    // Write text to the file
    WriteLn(textFile, data);

  except
    on E: EInOutError do
      WriteLn('Error occurred. Details: ', E.ClassName, '/', E.Message);
  end;  

// Always close the file
  CloseFile(textFile);

  //Optional Pause to see the output
  //ReadLn;
end;
end.

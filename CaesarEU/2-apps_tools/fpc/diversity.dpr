{$mode delphi}{$H+}
//Verify some small code blocks run as part of upload to github

program diversity;

uses	//fpc 'uses' statement similar to golang 'import' except files are picked from a subfolder instead of whole sub-folder being named
SysUtils,
Types,
ExistsFileUnit,
WriteStringUnit,
RmFileUnit;

var
	pth: string;
	data: string;

begin
	try
		//WriteLn('diversity.dpr - beginning of code statements.'); //gross debugging w/o gdb 
		pth := 'file/temp.txt';
		data := 'some dummy data to put in temp file';

		WriteString(pth, data);
		ExistsFileMod(pth);
		RmFile(pth); //Try to remove the temporary file
		ExistsFileMod(pth);
 
	WriteLn('diversity.dpr - end of code statements.'); //gross debugging w/o gdb
	
	except
		on E: Exception do //any exception
			begin
			WriteLn('diversity(): exception occurred: ', E.Message);
			end;
	end; //end try/except



end.

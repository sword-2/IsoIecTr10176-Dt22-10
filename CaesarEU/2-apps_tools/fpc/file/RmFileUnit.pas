{$mode delphi}
unit RmFileUnit;
{
	Remove file
	FPC already already had a DeleteFile
		definition here - https://www.freepascal.org/daily/doc/rtl/sysutils/deletefile.html
}

interface

uses
	SysUtils;

function RmFile(var pth: string): Boolean;

implementation

function RmFile(var pth: string): Boolean;
begin

	if DeleteFile(pth) Then
		begin
    		Writeln ('RmFile deleted file.');
			Result := true;
		end
	else
		begin
    		Writeln ('RmFile did not delete file, some error occurred.');
			Result := false;
		end;

end;
end.

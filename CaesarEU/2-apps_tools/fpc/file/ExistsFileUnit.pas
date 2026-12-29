{$mode delphi}
unit ExistsFileUnit;
{
	Does file, directory, or path exist?
	FPC already already claimed the name ExistsFile so the local function changed to ExistsFileMod
		definition here - https://www.freepascal.org/docs-html/current/rtl/sysutils/fileexists.html
}

interface

uses
	SysUtils;

function ExistsFileMod(var pth: string): Boolean;

implementation

function ExistsFileMod(var pth: string): Boolean;
begin

	if FileExists(pth) Then
		begin
			Writeln ('ExistsFileMod(): output file (', pth, ') exists.');
			Result := true;
		end
	else
		begin
			Writeln ('ExistsFileMod(): output file (', pth, ') does NOT exists.');
			Result := false;
		end;

end;
end.

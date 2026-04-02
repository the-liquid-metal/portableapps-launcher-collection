${SegmentFile}

${Segment.OnInit}
	System::Call kernel32::GetCurrentProcess()i.s
	System::Call kernel32::IsWow64Process(is,*i.r0)
	${If} $0 == 0
		StrCpy $Bits 32
	${Else}
		StrCpy $Bits 64
	${EndIf}
!macroend

${SegmentInit}
	${ReadLauncherConfig} $ProgramExecutable Launch ProgramExecutable
	
	; Workaround when 32-bit GNU Octave is not installed.
	;${IfNot} $ProgramExecutable == ""
	;	${IfNot} ${FileExists} "$EXEDIR\App\$ProgramExecutable"
	;	; Copy whatever is set in ProgramExecutable64 since 32-bit is not installed.
	;	${ReadLauncherConfig} $0 Launch ProgramExecutable64
	;	WriteINIStr $LauncherFile Launch ProgramExecutable $0
	;	${EndIf}
	;${EndIf}

	${If} $Bits == 64
		; Workaround when 32-bit GNU Octave is not installed.
		${IfNot} $ProgramExecutable == ""
			${IfNot} ${FileExists} "$EXEDIR\App\$ProgramExecutable"
			; Copy whatever is set in ProgramExecutable64 since 32-bit is not installed.
			${ReadLauncherConfig} $0 Launch ProgramExecutable64
			WriteINIStr $LauncherFile Launch ProgramExecutable $0
			${EndIf}
		${EndIf}
		
		${If} ${FileExists} $EXEDIR\App\Octave64\mingw64\bin\octave-gui.exe	
			;${StrRep} $0 $ProgramExecutable64 "32" "64"
			;WriteINIStr $LauncherFile Launch ProgramExecutable64 $0
			; Copy whatever is set in ProgramExecutable64
			;WriteINIStr $LauncherFile Launch ProgramExecutable $ProgramExecutable64
			${SetEnvironmentVariablesPath} MSYSTEM MINGW64
			${SetEnvironmentVariablesPath} FullAppDir $EXEDIR\App\Octave64\mingw64
		${Else}
			; Fallback to 32-bit when 64-bit is not installed.
			${ReadLauncherConfig} $ProgramExecutable Launch ProgramExecutable
			; Copy whatever is set in ProgramExecutable
			WriteINIStr $LauncherFile Launch ProgramExecutable64 $ProgramExecutable
			${SetEnvironmentVariablesPath} MSYSTEM MINGW32
			${SetEnvironmentVariablesPath} FullAppDir $EXEDIR\App\Octave32\mingw32
		${EndIf}
	${Else}
		${SetEnvironmentVariablesPath} MSYSTEM MINGW32
		${SetEnvironmentVariablesPath} FullAppDir $EXEDIR\App\Octave32\mingw32
	${EndIf}	
!macroend
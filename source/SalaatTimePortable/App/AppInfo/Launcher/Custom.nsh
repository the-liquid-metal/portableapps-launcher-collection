${SegmentFile}

Var CUSTOM_ComputerName
Var CUSTOM_LoggedInUser

!include x64.nsh

${SegmentPostPrimary}
	${IfThen} ${RunningX64} ${|} ${DisableX64FSRedirection} ${|}

	;if this key exist, overwrite its value: HKLM	SOFTWARE\Microsoft\Windows\CurrentVersion\Run	SalaatTime	""C:\Portable Apps\SalaatTime\App\SalaatTime\SalaatTime.exe""
	ClearErrors
	ReadRegStr $0 HKEY_CURRENT_USER Software\Microsoft\Windows\CurrentVersion\Run "SalaatTime"
	${If} ${Errors}
		${DebugMsg} "Do nothing, user didn't set SalaatTime to run at start-up."
		IfFileExists '$SYSDIR\Tasks\SalaatTimeSkipUAC' 0 +6
			;stop SalaatTimeSkipUAC task
			nsExec::ExecToStack /TIMEOUT=10000 'schtasks.exe /End /TN SalaatTimeSkipUAC'
			Pop $R9
			${DebugMsg} "nsExec return value for _SalaatTimeSkipUAC End/Stop_: $R9"

			;delete SalaatTimeSkipUAC task
			nsExec::ExecToStack /TIMEOUT=10000 'schtasks.exe /Delete /TN SalaatTimeSkipUAC /F'
			Pop $R9
			${DebugMsg} "nsExec return value for _SalaatTimeSkipUAC Delete_: $R9"
	${Else}
		${DebugMsg} "Overwrite SalaatTime start-up run with empty string." ;It will be run by Task Scheduler below (skipping UAC warning)
		WriteRegStr HKEY_CURRENT_USER SOFTWARE\Microsoft\Windows\CurrentVersion\run "SalaatTime" '""' ;'"$EXEDIR\${AppID}.exe"'

		;create SalaatTimeSkipUAC task
		;Get Computer name
		System::Call "kernel32::GetComputerName(t .r0, *i ${NSIS_MAX_STRLEN} r1) i.r2"
		StrCpy $CUSTOM_ComputerName $0
		${WriteRuntimeData} Custom_SalaatTimeSkipUAC CUSTOM_ComputerName '$CUSTOM_ComputerName' ;just to manually check the read value

		;Get user name
		System::Call "advapi32::GetUserName(t .r0, *i ${NSIS_MAX_STRLEN} r1) i.r2"
		StrCpy $CUSTOM_LoggedInUser $0
		${WriteRuntimeData} Custom_SalaatTimeSkipUAC CUSTOM_LoggedInUser '$CUSTOM_LoggedInUser' ;just to manually check the read value

		;Edit SalaatTimeSkipUAC copy in App\SalaatTime folder
		;RegistrationInfo Date
		;${XMLWriteText} "$AppDirectory\SalaatTime\SalaatTimeSkipUAC" '/Task[@version="1.2"][@xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task"]/RegistrationInfo/Date' "${CUSTOM_Now}"

		;Computer\User
		${XMLWriteText} "$AppDirectory\SalaatTime\SalaatTimeSkipUAC" '/Task[@version="1.2"][@xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task"]/Principals/Principal[@id="Author"]/UserId' "$CUSTOM_ComputerName\$CUSTOM_LoggedInUser"

		;Target executable
		${XMLWriteText} "$AppDirectory\SalaatTime\SalaatTimeSkipUAC" '/Task[@version="1.2"][@xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task"]/Actions[@Context="Author"]/Exec/Command' '"$EXEDIR\${AppID}.exe"'

		;Executable argument
		;${XMLWriteText} "$AppDirectory\SalaatTime\SalaatTimeSkipUAC" '/Task[@version="1.2"][@xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task"]/Actions[@Context="Author"]/Exec/Arguments' "/startminimized"

		;Create task from XML file
		nsExec::ExecToStack /TIMEOUT=10000 `SCHTASKS.EXE /Create /XML "$AppDirectory\SalaatTime\SalaatTimeSkipUAC" /tn SalaatTimeSkipUAC /f`
		Pop $R9
	${EndIf}

	${IfThen} ${RunningX64} ${|} ${EnableX64FSRedirection} ${|}
!macroend

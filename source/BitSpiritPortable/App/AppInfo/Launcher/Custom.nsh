${SegmentFile}

Var CUSTOM_ComputerName
Var CUSTOM_LoggedInUser

!include x64.nsh

!define /date CUSTOM_TaskDate "%Y-%m-%d"
!define /date CUSTOM_TaskTime "%H:%M:%S"
!define CUSTOM_Now '${CUSTOM_TaskDate}T${CUSTOM_TaskTime}' ;eg. 2016-02-29T14:23:29.383

${SegmentPostPrimary}
	${IfThen} ${RunningX64} ${|} ${DisableX64FSRedirection} ${|}

	;if this key exist, overwrite its value: HKCU\Software\Microsoft\Windows\CurrentVersion\Run CBitSpirit "\"C:\\Portable Apps\\BitSpirit\\App\\BitSpirit\\BitSpirit.exe\" /start /nosplash"
	ClearErrors
	ReadRegStr $0 HKEY_CURRENT_USER Software\Microsoft\Windows\CurrentVersion\Run "CBitSpirit"
	${If} ${Errors}
		${DebugMsg} "Do nothing, user didn't set BitSpirit to run at start-up."
		IfFileExists '$SYSDIR\Tasks\BitSpiritSkipUAC' 0 +6
			;stop BitSpiritSkipUAC task
			nsExec::ExecToStack /TIMEOUT=10000 'schtasks.exe /End /TN BitSpiritSkipUAC'
			Pop $R9
			${DebugMsg} "nsExec return value for _BitSpiritSkipUAC End/Stop_: $R9"

			;delete BitSpiritSkipUAC task
			nsExec::ExecToStack /TIMEOUT=10000 'schtasks.exe /Delete /TN BitSpiritSkipUAC /F'
			Pop $R9
			${DebugMsg} "nsExec return value for _BitSpiritSkipUAC Delete_: $R9"
	${Else}
		${DebugMsg} "Overwrite BitSpirit start-up run with empty string." ;It will be run by Task Scheduler below, skipping UAC warning
		WriteRegStr HKEY_CURRENT_USER SOFTWARE\Microsoft\Windows\CurrentVersion\run "CBitSpirit" '""' ;'"$EXEDIR\${AppID}.exe"'

		;create BitSpiritSkipUAC task
		;Get Computer name
		System::Call "kernel32::GetComputerName(t .r0, *i ${NSIS_MAX_STRLEN} r1) i.r2"
		StrCpy $CUSTOM_ComputerName $0
		${WriteRuntimeData} Custom_BitSpiritSkipUAC CUSTOM_ComputerName '$CUSTOM_ComputerName' ;just to manually check the read value

		;Get user name
		System::Call "advapi32::GetUserName(t .r0, *i ${NSIS_MAX_STRLEN} r1) i.r2"
		StrCpy $CUSTOM_LoggedInUser $0
		${WriteRuntimeData} Custom_BitSpiritSkipUAC CUSTOM_LoggedInUser '$CUSTOM_LoggedInUser' ;just to manually check the read value

		;Edit BitSpiritSkipUAC copy in App\BitSpirit folder
		;RegistrationInfo Date
		;${XMLWriteText} "$AppDirectory\BitSpirit\BitSpiritSkipUAC" '/Task[@version="1.2"][@xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task"]/RegistrationInfo/Date' "${CUSTOM_Now}"

		;Computer\User
		${XMLWriteText} "$AppDirectory\BitSpirit\BitSpiritSkipUAC" '/Task[@version="1.2"][@xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task"]/Principals/Principal[@id="Author"]/UserId' "$CUSTOM_ComputerName\$CUSTOM_LoggedInUser"

		;Target executable
		${XMLWriteText} "$AppDirectory\BitSpirit\BitSpiritSkipUAC" '/Task[@version="1.2"][@xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task"]/Actions[@Context="Author"]/Exec/Command' '"$EXEDIR\${AppID}.exe"'

		;Executable argument
		;${XMLWriteText} "$AppDirectory\BitSpirit\BitSpiritSkipUAC" '/Task[@version="1.2"][@xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task"]/Actions[@Context="Author"]/Exec/Arguments' "/startminimized"

		;Create task from XML file
		nsExec::ExecToStack /TIMEOUT=10000 `SCHTASKS.EXE /Create /XML "$AppDirectory\BitSpirit\BitSpiritSkipUAC" /tn BitSpiritSkipUAC /f`
		Pop $R9
	${EndIf}

	${IfThen} ${RunningX64} ${|} ${EnableX64FSRedirection} ${|}
!macroend

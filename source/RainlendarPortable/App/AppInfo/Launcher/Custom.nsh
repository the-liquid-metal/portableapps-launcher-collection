${SegmentFile}

${SegmentPre}
	; setup alternating (32/64 bit) Rainlendar2 directory env. variable
	${SetEnvironmentVariablesPath} PAL:CUSTOM_RLAPPDIR '$AppDirectory\Rainlendar$Bits'

	; Env. var for "\" ASCII: "%5c", eg. C:%5cUsers%5cthumbapps%5c.rainlendar2%5cskins%5cStaticaColor2014_LL.r2skin
	ExpandEnvStrings $1 "%PAL:LastPortableAppsBaseDir%"
	${WordReplace} $1 "\" "%5c" "+" $2
	System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("PAL:LastPortableAppsBaseDir:BackSlashASCII", "$2").r0'
	
	ExpandEnvStrings $1 "%PAL:PortableAppsBaseDir%"
	${WordReplace} $1 "\" "%5c" "+" $2
	System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("PAL:PortableAppsBaseDir:BackSlashASCII", "$2").r0'
	
		ExpandEnvStrings $1 "%PAL:LastPackagePartialDir%"
	${WordReplace} $1 "\" "%5c" "+" $2
	System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("PAL:LastPackagePartialDir:BackSlashASCII", "$2").r0'
	
	ExpandEnvStrings $1 "%PAL:PackagePartialDir%"
	${WordReplace} $1 "\" "%5c" "+" $2
	System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("PAL:PackagePartialDir:BackSlashASCII", "$2").r0'
!macroend

${SegmentPostPrimary}
	;if this key exist, overwrite its value: HKCU\Software\Microsoft\Windows\CurrentVersion\Run Rainlendar2 "app"
	ClearErrors
	ReadRegStr $0 HKEY_CURRENT_USER SOFTWARE\Microsoft\Windows\CurrentVersion\Run Rainlendar2
	${If} ${Errors}
		${DebugMsg} "Do nothing, user didn't set Rainlendar to run at start-up."
	${Else}
		${DebugMsg} "Overwrite, Rainlendar start-up run."
		WriteRegStr HKEY_CURRENT_USER SOFTWARE\Microsoft\Windows\CurrentVersion\run Rainlendar2 "$EXEDIR\${AppID}.exe"
	${EndIf}
!macroend

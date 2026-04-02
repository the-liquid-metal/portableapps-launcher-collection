;(c)GNU GPL latest version, adapted from (c)PortableAppz

${SegmentFile}

!define Custom_AppDir '$AppDirectory\Application'
!define Custom_CommonFiles '$PortableAppsDirectory\CommonFiles' ;standard PortableApps.com common folder
!define Custom_AppPluginDir '${Custom_AppDir}\plugins' ;browser's plugins folder

Var Custom_AdditionalParameters ;variable to hold additional parameters in portable app. ini file

${SegmentPre}
	;setting up PPAPI/pepper switches and write them to $EXEDIR\$BaseName.ini
	;set in Pre before ExecString
	${If} ${FileExists} "${Custom_CommonFiles}\Flash64\pepflashplayer.dll"
		StrCpy $Custom_AdditionalParameters '--ppapi-flash-path="${Custom_CommonFiles}\Flash64\pepflashplayer.dll"'
		${GetFileVersion} "${Custom_CommonFiles}\Flash64\pepflashplayer.dll" $0
		StrCpy $Custom_AdditionalParameters '$Custom_AdditionalParameters --ppapi-flash-version=$0'
	${Else}
		;if not in CommonFiles, then in some custom, hard-coded folder
		${If} ${FileExists} "${Custom_AppPluginDir}\pepflashplayer.dll"
			StrCpy $Custom_AdditionalParameters '--ppapi-flash-path="${Custom_AppPluginDir}\pepflashplayer.dll"'
			${GetFileVersion} "${Custom_AppPluginDir}\pepflashplayer.dll" $0
			StrCpy $Custom_AdditionalParameters '$Custom_AdditionalParameters --ppapi-flash-version=$0'
		${Endif}
	${Endif}

	${IfNot} ${FileExists} '$EXEDIR\$BaseName.ini'
		;copy AppNamePortable.ini to $BaseName.ini
		CopyFiles /silent '$EXEDIR\Other\Source\AppNamePortable.ini' '$EXEDIR\$BaseName.ini'
		FileOpen $R9 '$EXEDIR\$BaseName.ini' w ;delete contents
		FileClose $R9
	${Endif}

	;write AdditionalParameters
	${ConfigWrite} '$EXEDIR\$BaseName.ini' 'AdditionalParameters=' '$Custom_AdditionalParameters' $R9
!macroend

${SegmentPostPrimary}
	;=== Automatically remove old version folder, on exit
	${GetFileVersion} '${Custom_AppDir}\vivaldi.exe' $3
	${DebugMsg} "Current updated version: $3"
	FindFirst $0 $1 "${Custom_AppDir}\*.*"
		loop:
			StrCmp $1 "" done
			${If} ${FileExists} "${Custom_AppDir}\$1\*"
				${DebugMsg} "Subdir. found: ${Custom_AppDir}\$1"
				;=== asssuming #.#.#.# version format, if name contains 3 dots then it is
				${WordFind} "$1" "." "*" $R9
				${DebugMsg} "Number of dots: $R9"
				${If} $R9 == '3'
					${VersionCompare} "$3" "$1" $R8
					${If} $R8 == '1' ;=== current launcher is newer, i.e. found subdir. is older
						${DebugMsg} "Folder to remove: ${Custom_AppDir}\$1"
						RMDir /r '${Custom_AppDir}\$1' ;=== remove found subdir
					${EndIf}
				${EndIf}
			${EndIf}
			FindNext $0 $1
			Goto loop
		done:
	FindClose $0

	;=== clean up Vivaldi auto restart User Data
	RMDir /r '$AppDirectory\User Data'
	
	;=== clean up possible Vivaldi auto restart mess
	;=== no local Google Chrome installation
	${IfNot} ${RegistryKeyExists} 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Google Chrome'
		DeleteRegKey HKCU 'SOFTWARE\Google\Chrome'
		DeleteRegKey /ifempty HKCU 'SOFTWARE\Google'
	${EndIf}

	;=== no local Vivaldi installation
	${IfNot} ${RegistryKeyExists} 'HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\Vivaldi'
		DeleteRegKey HKCU 'SOFTWARE\Vivaldi'
		RMDir /r '$LOCALAPPDATA\Vivaldi'
	${EndIf}

	;=== no local Chromium installation
	${IfNot} ${RegistryKeyExists} 'HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\Chromium'
		DeleteRegKey HKCU 'SOFTWARE\Chromium'
		RMDir /r '$LOCALAPPDATA\Chromium\User Data'
		RMDir '$LOCALAPPDATA\Chromium'
	${EndIf}

	RMDir /r '$LOCALAPPDATA\IE Tab'

	;=== clean up folders/files
	;RMDir [/r] [/REBOOTOK] directory_name
	;Without /r, the directory will only be removed if it is completely empty.
	RMDir /r '$DataDirectory\Vivaldi\User Data\PepperFlash'
	RMDir /r '$DataDirectory\Vivaldi\User Data\Default\Pepper Data'
	RMDir /r '$DataDirectory\Vivaldi\User Data\Default\Cache'
	RMDir /r '$DataDirectory\Vivaldi\User Data\Default\Media Cache'
	
	;=== kill update_notifier.exe
	nsExec::ExecToStack '"TASKKILL.EXE" /im update_notifier.exe /f'
!macroend

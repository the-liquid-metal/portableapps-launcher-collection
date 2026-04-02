${SegmentFile}

${SegmentPrePrimary}
	${If} $Bits = 32
		${SetEnvironmentVariablesPath} PAL:CUSTOM_BLUEGRIFFONDIR '$AppDirectory\BlueGriffon'
	${Else}
		${SetEnvironmentVariablesPath} PAL:CUSTOM_BLUEGRIFFONDIR '$AppDirectory\BlueGriffon64'
	${EndIf}
!macroend

${SegmentPreExec}
	${If} ${FileExists} "$DataDirectory\BlueGriffon\Profiles\default\bgLocations.sqlite"
		;=== commit FileWrite modifications to bgLocations table
		StrCpy $R0 1
		${Do}
			ClearErrors
			ReadINIStr $0 '$DataDirectory\CustomBlueGriffonSettings.ini' bgLocQuery $R0
			${IfThen} ${Errors} ${|} ${ExitDo} ${|}
			nsExec::ExecToStack `"$AppDirectory\bin\sqlite3.exe" "$DataDirectory\BlueGriffon\Profiles\default\bgLocations.sqlite" "UPDATE bgLocations SET query = '$0' WHERE id = '$R0';"`
			IntOp $R0 $R0 + 1
		${Loop}
		;reset ini file
		DeleteINISec '$DataDirectory\CustomBlueGriffonSettings.ini' bgLocQuery
	${EndIf}
!macroend

${SegmentPostPrimary}
	${If} ${FileExists} "$DataDirectory\BlueGriffon\Profiles\default\bgLocations.sqlite"
		;=== extract values to INI for FileWrite from bgLocations table
		StrCpy $R0 1
		${Do}
			nsExec::ExecToStack `"$AppDirectory\bin\sqlite3.exe" "$DataDirectory\BlueGriffon\Profiles\default\bgLocations.sqlite" "SELECT query FROM bgLocations WHERE id = '$R0';"`
				Pop $0 # return value/error/timeout
				Pop $1 # printed text, up to ${NSIS_MAX_STRLEN}
				${IfThen} $1 == '' ${|} ${ExitDo} ${|}
				WriteINIStr '$DataDirectory\CustomBlueGriffonSettings.ini' bgLocQuery $R0 $1
			IntOp $R0 $R0 + 1
		${Loop}
	${EndIf}
!macroend

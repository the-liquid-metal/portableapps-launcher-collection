${SegmentFile}

!define CUSTOM_SQLITE3 '$AppDirectory\bin\sqlite3.exe'

${SegmentPre}
	;=== Windows XP Folders and Locations + Windows 7 and Vista
	${SetEnvironmentVariablesPath} DESKTOP $DESKTOP
!macroend

${SegmentPreExec}
	ClearErrors
	ReadINIStr $0 '$DataDirectory\CustomGDriveSettings.INI' data local_sync_root_path
	${IfNot} ${Errors}
		;=== commit FileWrite modifications to 'data' table
		; in %LOCALAPPDATA%\Google\Drive -- moved there during PrePrimary
		ExpandEnvStrings $1 '%LOCALAPPDATA%\Google\Drive'
		nsExec::ExecToStack `"${CUSTOM_SQLITE3}" "$1\user_default\sync_config.db" "UPDATE data SET data_value = '$0' WHERE entry_key = 'local_sync_root_path';"`
		nsExec::ExecToStack `"${CUSTOM_SQLITE3}" "$1\user_default\sync_config.db" "UPDATE data SET data_value = '$0' WHERE entry_key = 'root_config__0';"`
		nsExec::ExecToStack `"${CUSTOM_SQLITE3}" "$1\user_default\sync_config.db" "UPDATE data SET data_key = '$0' WHERE entry_key = 'root_config__1';"`
		nsExec::ExecToStack `"${CUSTOM_SQLITE3}" "$1\user_default\sync_config.db" "UPDATE data SET data_key = '$0' WHERE entry_key = 'root_config__2';"`
	${EndIf}
!macroend

${SegmentPostPrimary}
	;=== extract values to INI for FileWrite
	;from settings table
	nsExec::ExecToStack `"${CUSTOM_SQLITE3}" "$DataDirectory\Drive\user_default\sync_config.db" "SELECT data_value FROM data WHERE entry_key = 'local_sync_root_path';"` ; eg. \\?\C:\TEST\GoogleDrivePortable\Data\Google Drive
		Pop $R9 # return value/error/timeout
		Pop $R8 # printed text, up to ${NSIS_MAX_STRLEN}
		WriteINIStr '$DataDirectory\CustomGDriveSettings.ini' data local_sync_root_path $R8
!macroend

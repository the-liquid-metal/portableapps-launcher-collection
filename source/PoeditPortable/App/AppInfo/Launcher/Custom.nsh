${SegmentFile}

${SegmentPre}
	; redirect Windows' data folders
	${SetEnvironmentVariablesPath} USERPROFILE '$DataDirectory\Home'
	${SetEnvironmentVariablesPath} APPDATA '$DataDirectory\Home\AppData\Roaming'
	${SetEnvironmentVariablesPath} LOCALAPPDATA '$DataDirectory\Home\AppData\Local'
!macroend

${SegmentPostPrimary}
	; remove any leftovers from temporary %USERPROFILE% folder...
    RMDir /r '$DataDirectory\Home'
	
	; prepare %USERPROFILE% folder for next launch...
	CreateDirectory '$DataDirectory\Home\AppData\Roaming'
	CreateDirectory '$DataDirectory\Home\AppData\Local'	
!macroend

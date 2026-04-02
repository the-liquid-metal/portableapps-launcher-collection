${SegmentFile}

${SegmentPre}
	;If MDE is placed in a folder on a drive other than the users local AppData folder, MDE will create an AppData folder where the MDE.exe program is placed. Settings and other user configuration files will then be stored at this location.
	;https://github.com/mike-ward/Markdown-Edit/wiki/02.-Installing
	ReadEnvStr $0 SYSTEMDRIVE
	ReadEnvStr $1 PAL:Drive
	${If} $0 == $1
		${SetEnvironmentVariablesPath} PAL:CUSTOM_MDEAPPDATA '$APPDATA\Markdown Edit'
	${Else}
		${SetEnvironmentVariablesPath} PAL:CUSTOM_MDEAPPDATA '$AppDirectory\MarkdownEdit\AppData'
	${EndIf}
!macroend

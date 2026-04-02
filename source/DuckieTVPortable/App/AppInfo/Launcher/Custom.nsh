${SegmentFile}

!addplugindir '${PACKAGE}\App\AppInfo\Launcher\CUSTOM_PLUGIN'

${SegmentPre}
	; setup alternating (32bit/64bit) DuckieTV directory env. variable
	${SetEnvironmentVariablesPath} PAL:CUSTOM_DUCKIETVAPPDIR '$AppDirectory\DuckieTV$Bits'
!macroend

 ${SegmentPrePrimary}
	; write default user data dir. path after package.json moved to %PAL:CUSTOM_DUCKIETVAPPDIR%
	; somehow FileWrite works only arbitrarily... :(
	StrCpy $0 '$DataDirectory\DuckieTV-Standalone'
	${WordReplace} $0 "\" "/" "+" $1
	nsJSON::Set /file '$DataDirectory\package.json'
	nsJSON::Set `chromium-args` /value `"--user-data-dir='$1'"`
	nsJSON::Serialize /format /file '$DataDirectory\package.json'
!macroend

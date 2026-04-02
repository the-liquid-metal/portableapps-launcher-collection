${SegmentFile}

${SegmentPostPrimary}
	${If} ${FileExists} '$APPDATA\Microsoft\Windows\Start Menu\Programs\Startup\WebMon.lnk'
		CreateShortcut '$APPDATA\Microsoft\Windows\Start Menu\Programs\Startup\WebMon.lnk' '"$EXEDIR\${AppID}.exe"'
	${EndIf}
!macroend

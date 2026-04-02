${SegmentFile}

${SegmentPostPrimary}
	;C:\Users\OneWindows\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\Trillian.lnk
	${If} ${FileExists} `$AppData\Microsoft\Windows\Start Menu\Programs\Startup\Trillian.lnk`
		CreateShortcut `$AppData\Microsoft\Windows\Start Menu\Programs\Startup\Trillian.lnk` `"$EXEDIR\${AppID}.exe"`
	${EndIf}
!macroend

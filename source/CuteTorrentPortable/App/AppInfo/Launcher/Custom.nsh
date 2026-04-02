${SegmentFile}

${SegmentPostPrimary}
	;HKCU\Software\Microsoft\Windows\CurrentVersion\Run\CuteTorrent: ""C:\Program Files\CuteTorrent\CuteTorrent.exe" -m"
	ClearErrors
	ReadRegStr $0 HKCU SOFTWARE\Microsoft\Windows\CurrentVersion\Run "CuteTorrent"
	${IfNot} ${Errors}
		${DebugMsg} "Overwrite, CuteTorrent start-up run."
		WriteRegStr HKCU SOFTWARE\Microsoft\Windows\CurrentVersion\run "CuteTorrent" '"$EXEDIR\${AppID}.exe" -m'
	${EndIf}
!macroend

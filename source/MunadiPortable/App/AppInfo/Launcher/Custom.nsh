${SegmentFile}

${SegmentPostPrimary}

	;if this key exist, overwrite its value: HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Run	Muandi	""C:\Portable Apps\Munadi\App\Munadi\Munadi.exe" -startup"
	ClearErrors
	ReadRegStr $0 HKEY_CURRENT_USER SOFTWARE\Microsoft\Windows\CurrentVersion\Run 'Muandi'
	${If} ${Errors}
		${DebugMsg} "Do nothing, user didn't set Munadi to run at start-up."
	${Else}
		${DebugMsg} "Overwrite, Munadi start-up run."
		WriteRegStr HKEY_CURRENT_USER SOFTWARE\Microsoft\Windows\CurrentVersion\Run 'Muandi' '"$EXEDIR\${AppID}.exe" -startup'
	${EndIf}
!macroend

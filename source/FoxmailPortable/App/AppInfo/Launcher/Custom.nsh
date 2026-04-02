${SegmentFile}

${SegmentPostPrimary}
	ClearErrors
	ReadRegStr $0 HKCU SOFTWARE\Microsoft\Windows\CurrentVersion\Run "Foxmail"
	${IfNot} ${Errors}
		${DebugMsg} "Overwrite, Foxmail start-up run."
		WriteRegStr HKCU SOFTWARE\Microsoft\Windows\CurrentVersion\run "Foxmail" '"$EXEDIR\${AppID}.exe" -min'
	${EndIf}

	;Force cleanup leftovers...
	${IfNot} ${RegistryKeyExists} 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Foxmail'
		DeleteRegKey HKLM SOFTWARE\Classes\Foxmail.eml
	${Endif}

	Delete "$SENDTO\Foxmail.lnk"
!macroend

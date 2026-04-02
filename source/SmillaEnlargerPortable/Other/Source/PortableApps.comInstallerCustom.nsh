/*

!macro CustomCodePostInstall
	;put the user.ini file in instdir to disable splash screen
	SetOutPath $INSTDIR
	IfFileExists "$INSTDIR\$BaseName.ini" 0 +2
		WriteINIStr "$INSTDIR\$BaseName.ini" $BaseName DisableSplashScreen true
		File /x thumbs.db "..\..\$BaseName.ini"
!macroend


!macro CustomCodePostInstall
	CreateDirectory $INSTDIR\profile

	SetOutPath $INSTDIR
	File /x thumbs.db "..\..\launcher.visualelementsmanifest.xml"
	File /x thumbs.db "..\..\Resources.pri"
	File /x thumbs.db "..\..\installation_status.xml"
	File /x thumbs.db "..\..\installer_prefs.json"
;	File /x thumbs.db "..\..\Opera Developer.bat"

	SetOutPath $INSTDIR\Assets
	File /r /x thumbs.db "..\..\Assets\*.*"

	SetOutPath $INSTDIR\26.0.1656.24
	File /r /x thumbs.db "..\..\26.0.1656.24\*.*"

;	File /r /x thumbs.db "..\..\*.*"
;	RMDir /r $INSTDIR\Data
;	CreateDirectory $INSTDIR\Data\cache
;	CreateDirectory $INSTDIR\profile
!macroend

*/
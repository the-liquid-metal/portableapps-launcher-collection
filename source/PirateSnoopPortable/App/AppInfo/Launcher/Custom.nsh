;(c)GNU GPL latest version, adapted from (c)PortableAppz, adding Silverlight

${SegmentFile}

!define Custom_CommonFiles "$PortableAppsDirectory\CommonFiles" ;standard PortableApps.com common folder
!define Custom_AppPluginDir "$AppDirectory\PirateSnoop\Iron\plugins" ;browser's plugins folder
var Custom_AdditionalParameters ;variable to hold additional parameters in portable app. ini file


${SegmentPreExec}
    ;setting up NPAPI (NPSWF.dll) paths
    ;set in PreExec segment, after HKCU\SOFTWARE\MozillaPlugins backed up in PrePrimary
	${If} ${FileExists} "${Custom_CommonFiles}\Flash\NPSWF.dll"
		WriteRegStr HKCU "SOFTWARE\MozillaPlugins\@adobe.com/FlashPlayer" "Path" "${Custom_CommonFiles}\Flash\NPSWF.dll"
	${Else}
		;if not in CommonFiles, then in some custom, hard-coded folder
		${If} ${FileExists} "${Custom_AppPluginDir}\NPSWF.dll"
			WriteRegStr HKCU "SOFTWARE\MozillaPlugins\@adobe.com/FlashPlayer" "Path" "${Custom_AppPluginDir}\NPSWF.dll"
		${Endif}
	${Endif}

	;setting up Java
	${If} ${FileExists} "${Custom_CommonFiles}\Java\bin\plugin2\npjp2.dll"
		WriteRegStr HKCU "SOFTWARE\MozillaPlugins\@java.com/JavaPlugin" "Path" "${Custom_CommonFiles}\Java\bin\plugin2\npjp2.dll"
	${Else}
		${If} ${FileExists} "${Custom_CommonFiles}\Java\bin\new_plugin\npjp2.dll"
			WriteRegStr HKCU "SOFTWARE\MozillaPlugins\@java.com/JavaPlugin" "Path" "${Custom_CommonFiles}\Java\bin\new_plugin\npjp2.dll"
		${Endif}		
	${Endif}

	;setting up Silverlight
	;HKLM\SOFTWARE\MozillaPlugins\@Microsoft.com/NpCtrl,version=1.0\Path: "c:\Program Files\Microsoft Silverlight\5.1.40728.0\npctrl.dll"
	;HKLM\SOFTWARE\Wow6432Node\MozillaPlugins\@Microsoft.com/NpCtrl,version=1.0\Path: "c:\Program Files (x86)\Microsoft Silverlight\5.1.40728.0\npctrl.dll"
	${If} ${FileExists} "${Custom_CommonFiles}\Silverlight\npctrl.dll"
		WriteRegStr HKCU "SOFTWARE\MozillaPlugins\@Microsoft.com/NpCtrl,version=1.0" "Path" "${Custom_CommonFiles}\Silverlight\npctrl.dll"
	${Else}
		;if not in CommonFiles, then in some custom, hard-coded folder
		${If} ${FileExists} "${Custom_AppPluginDir}\npctrl.dll"
			WriteRegStr HKCU "SOFTWARE\MozillaPlugins\@Microsoft.com/NpCtrl,version=1.0" "Path" "${Custom_AppPluginDir}\npctrl.dll"
		${Endif}
	${Endif}
!macroend

${SegmentPostPrimary}
	;force clean up Java RE leftovers
	;RMDir [/r] [/REBOOTOK] directory_name
	;Without /r, the directory will only be removed if it is completely empty.
	${IfNot} ${RegistryKeyExists} 'HKLM\SOFTWARE\JavaSoft\Java Runtime Environment'
		RMDir /r $APPDATA\Oracle
		RMDir /r $APPDATA\Sun
		RMDir /r $PROFILE\.oracle_jre_usage
		;ReadEnvStr $0 "SYSTEMDRIVE"
		RMDir /r  $PROFILE\AppData\LocalLow\Sun
	${EndIf}
		
	;force cleanup of Silverlight leftovers
	;or HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{89F4137D-6C26-4A84-BDB8-2E5A4BB71E00}\UninstallString: "MsiExec.exe /X{89F4137D-6C26-4A84-BDB8-2E5A4BB71E00}"
 	${IfNot} ${RegistryKeyExists} 'HKLM\SOFTWARE\Microsoft\Silverlight'
		RMDir /r  $PROFILE\AppData\LocalLow\Microsoft\Silverlight
	${EndIf}
!macroend
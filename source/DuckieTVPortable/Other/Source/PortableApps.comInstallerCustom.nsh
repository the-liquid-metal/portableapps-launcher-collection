/*
From PortableApps.com Format™ 3.4 (2016-08-19)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!define CUSTOM_APPINFOINI '$INSTDIR\App\AppInfo\appinfo.ini'

Var CUSTOM_PREVVER

!macro CustomCodePreInstall
	ReadINIStr $CUSTOM_PREVVER ${CUSTOM_APPINFOINI} Version PackageVersion
!macroend

!macro CustomCodePostInstall
	${If} $CUSTOM_PREVVER != ''
		${VersionCompare} '$CUSTOM_PREVVER' '1.1.4.0' $R9 ; 0: equal, 1: 1.1.4.0 older, 2: 1.1.4.0 newer
		${If} $R9 == '2'
			; Delete old unused launcher
			Delete '$INSTDIR\DuckieTV64Portable.exe'

			; Delete unused registries settings
			Delete '$INSTDIR\Data\settings\DuckieTV.reg'
			Delete '$INSTDIR\Data\settings\Chromium.reg'

			; Remove unused data folders
			RMDir /r '$INSTDIR\Data\DuckieTV'
			
			; Rename DuckieTV-Standalone -> Default and put it in the new DuckieTV-Standalone
			Rename '$INSTDIR\Data\DuckieTV-Standalone' '$INSTDIR\Data\Default'
			CopyFiles /silent '$INSTDIR\App\DefaultData\*' '$INSTDIR\Data'
			CopyFiles /silent '$INSTDIR\Data\Default\*' '$INSTDIR\Data\DuckieTV-Standalone\Default'
			RMDir /r '$INSTDIR\Data\Default'
		${EndIf}
	${EndIf}
!macroend

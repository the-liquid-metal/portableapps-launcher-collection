/*
From PortableApps.com Format™ 3.4 (2016-08-19)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!define CUSTOM_APPINFOINI '$INSTDIR\App\AppInfo\appinfo.ini'

Var CUSTOM_PREVVER

!macro CustomCodePreInstall
	; get current version
	ReadINIStr $CUSTOM_PREVVER ${CUSTOM_APPINFOINI} Version PackageVersion
!macroend

!macro CustomCodePostInstall
	${If} $CUSTOM_PREVVER != ''
		${VersionCompare} '$CUSTOM_PREVVER' '5.3.956.136' $R9 ; 0: equal, 1: 5.3.956.136 is older, 2: 5.3.956.136 is newer
		${If} $R9 == '2'
			; Delete old launcher
			Delete '$INSTDIR\RapidTyping64Portable.exe'
			
			; Delete old setup.ini
			Delete '$INSTDIR\Data\setup.ini'

			; Rename directories so we won't move it back and forth to App dir...
			Rename '$INSTDIR\Data\AccountDir' '$INSTDIR\Data\Students'
			Rename '$INSTDIR\Data\LessonDir' '$INSTDIR\Data\Lessons'
			Rename '$INSTDIR\Data\ProfileDir' '$INSTDIR\Data\Profile'
		${EndIf}
	${EndIf}
!macroend

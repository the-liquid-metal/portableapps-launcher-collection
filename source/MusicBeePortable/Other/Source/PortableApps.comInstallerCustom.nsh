/*
From PortableApps.com Format™ 3.4 (2016-08-19)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

Var CUSTOM_UPGFLAG

!macro CustomCodePreInstall
	ReadINIStr $0 '$INSTDIR\App\AppInfo\appinfo.ini' Version PackageVersion
	${If} $0 != ''
		${VersionCompare} "$0" "3.0.6276.35911" $1 ;0: equal, 1: newer than 3.0.6276.35911, 2: older than 3.0.6276.35911
		${If} $1 = 2
			; a flag to upgrade or not
			StrCpy $CUSTOM_UPGFLAG 'true'
		${Endif}
	${Endif}
!macroend

!macro CustomCodePostInstall
	${If} $CUSTOM_UPGFLAG == 'true'
		CopyFiles /SILENT '$INSTDIR\App\DefaultData\*.*' '$INSTDIR\Data'
	${Endif}
!macroend

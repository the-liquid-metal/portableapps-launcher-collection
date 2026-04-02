/*
From PortableApps.com Format™ 3.0 (2014-10-10)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!define CUSTOM_INST_DATADIR '$INSTDIR\Data'
!define CUSTOM_INST_APPDIR '$INSTDIR\App'

Var CUSTOM_PREVVER

!macro CustomCodePreInstall
	ReadINIStr $CUSTOM_PREVVER '$INSTDIR\App\AppInfo\appinfo.ini' Version PackageVersion
	${If} $CUSTOM_PREVVER != ''
		${VersionCompare} "$CUSTOM_PREVVER" "2.1.2.0" $1 ;0: equal, 1: newer than 2.1.2.0, 2: older than 2.1.2.0
		${If} $1 = 2
			${If} ${FileExists} '${CUSTOM_INST_DATADIR}\BlueGriffon\*'
				;=== set default profile dir to Data\BlueGriffon\Profiles\Default
				ReadINIStr $0 '${CUSTOM_INST_DATADIR}\BlueGriffon\profiles.ini' Profile0 Path ;default to first profile available, Profile0
				${If} $0 != 'Profiles/default'
					${WordReplace} "$0" "/" "\" "+" $1 ;replace slash with backslash
					Rename '${CUSTOM_INST_DATADIR}\BlueGriffon\$1' '${CUSTOM_INST_DATADIR}\BlueGriffon\Profiles\default'
					WriteINIStr '${CUSTOM_INST_DATADIR}\BlueGriffon\profiles.ini' Profile0 Path 'Profiles/default'
				${Endif}
			${Endif}
		${Endif}
	${Endif}
!macroend

!macro CustomCodePostInstall
	${If} $CUSTOM_PREVVER != ''
		${VersionCompare} '$CUSTOM_PREVVER' '3.0.1.0' $R9 ; 0: equal, 1: 3.0.1.0 is older, 2: 3.0.1.0 is newer
		${If} $R9 == '2'
			; update application.ini
			CopyFiles /silent '${CUSTOM_INST_APPDIR}\DefaultData\application.ini' '${CUSTOM_INST_DATADIR}\'
		${EndIf}
	${EndIf}
!macroend

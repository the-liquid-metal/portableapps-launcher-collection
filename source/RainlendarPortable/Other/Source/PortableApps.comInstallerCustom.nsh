/*
From PortableApps.com Format™ 3.4 (2016-08-19)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!addincludedir '.\CUSTOM_INCLUDE'
!include NewTextReplace.nsh

!define CUSTOM_APPINFOFILE '$INSTDIR\App\AppInfo\appinfo.ini'

!define CUSTOM_RLAPPDIR32 '$INSTDIR\App\Rainlendar32'
!define CUSTOM_RLAPPDIR64 '$INSTDIR\App\Rainlendar64'
!define CUSTOM_RLDATADIR '$INSTDIR\Data\rainlendar2'

var CUSTOM_PREVVER

!macro CustomCodePreInstall
	ReadINIStr $CUSTOM_PREVVER '${CUSTOM_APPINFOFILE}' Version PackageVersion
!macroend

!macro CustomCodePostInstall
	${If} ${FileExists} '${CUSTOM_RLDATADIR}\*' ; older version exists
		${VersionCompare} "2.13.1.0" "$CUSTOM_PREVVER" $1 ; 0=equal, 1=CUSTOM_PREVVER is newer, 2=CUSTOM_CURVER is newer
		${If} $1 != '2' ; only for ver. 2.13.1.0 or older
			CopyFiles /silent '${CUSTOM_RLDATADIR}\locale\*' '${CUSTOM_RLAPPDIR32}\locale'
			CopyFiles /silent '${CUSTOM_RLDATADIR}\locale\*' '${CUSTOM_RLAPPDIR64}\locale'
			RMDir /r '${CUSTOM_RLDATADIR}\locale'
			CopyFiles /silent '${CUSTOM_RLDATADIR}\skins\*' '${CUSTOM_RLAPPDIR32}\skins'
			CopyFiles /silent '${CUSTOM_RLDATADIR}\skins\*' '${CUSTOM_RLAPPDIR64}\skins'
			RMDir /r '${CUSTOM_RLDATADIR}\skins'
			
			; replace paths in rainlendar2.ini
			ExpandEnvStrings $0 "%USERPROFILE%\.rainlendar2"
			${WordReplace} $0 "\" "\\" "+" $1
			StrCpy $0 "${CUSTOM_RLDATADIR}"
			${WordReplace} $0 "\" "\\" "+" $2
			${textreplace::ReplaceInFile} "${CUSTOM_RLDATADIR}\rainlendar2.ini" "${CUSTOM_RLDATADIR}\rainlendar2.ini" "$1" "$2" "" $R9
			
			; remove old 64 bit launcher
			Delete '$INSTDIR\RainlendarLite64Portable.exe'
		${EndIf}
	${EndIf}
!macroend

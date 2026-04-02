/*
From PortableApps.com Format™ 3.0 (2014-10-10)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!define CUSTOM_DATADIR '$INSTDIR\Data'

Var CUSTOM_UPGRADEFLAG


!macro CustomCodePreInstall
	ClearErrors
	ReadINIStr $0 '$INSTDIR\App\AppInfo\appinfo.ini' Version PackageVersion
	${IfNot} ${Errors}
		${VersionCompare} "$0" "2.3.9.5265" $1 ;0: equal, 1: newer than 2.3.9.5265, 2: older than 2.3.9.5265
		;Decide to upgrade or not
		${If} $1 = 2
			StrCpy $CUSTOM_UPGRADEFLAG 'Yes'
		${Endif}
	${Endif}
!macroend

!macro CustomCodePostInstall
	;Upgrade default data set, just for release older than 2.3.9.5265 only
	${If} $CUSTOM_UPGRADEFLAG == 'Yes'
		StrCpy $1 '${CUSTOM_DATADIR}'
		${WordReplace} $1 "\" "\\" "+" $2
		; "sSettingSavePath"="D:\\My Data\\thumbapps\\Documents"
		WriteINIStr '${CUSTOM_DATADIR}\settings\GomPlayer.reg' 'HKEY_CURRENT_USER\Software\GRETECH\GomPlayer\OPTION' '"sSettingSavePath"' '"$2"'
		StrCpy $2 '$2\\'
		; "sNavUserPath"="D:\\My Data\\thumbapps\\Documents\\"
		WriteINIStr '${CUSTOM_DATADIR}\settings\GomPlayer.reg' 'HKEY_CURRENT_USER\Software\GRETECH\GomPlayer\OPTION' '"sNavUserPath"' '"$2"'
		StrCpy $2 '$2GomGallery\\'
		; "sGallerySavePath"="D:\\My Data\\thumbapps\\Documents\\GomPlayer\\"
		WriteINIStr '${CUSTOM_DATADIR}\settings\GomPlayer.reg' 'HKEY_CURRENT_USER\Software\GRETECH\GomPlayer\OPTION' '"sGallerySavePath"' '"$2"'
		StrCpy $2 '$2Capture\\'
		; "sVCapFolder"="D:\\My Data\\thumbapps\\Documents\\GomPlayer\\Capture\\"
		WriteINIStr '${CUSTOM_DATADIR}\settings\GomPlayer.reg' 'HKEY_CURRENT_USER\Software\GRETECH\GomPlayer\OPTION' '"sVCapFolder"' '"$2"'
		WriteINIStr '${CUSTOM_DATADIR}\settings\GomPlayer.reg' 'HKEY_CURRENT_USER\Software\GRETECH\GomPlayer\OPTION' '"sDmbCapFolder"' '"$2"'
		WriteINIStr '${CUSTOM_DATADIR}\settings\GomPlayer.reg' 'HKEY_CURRENT_USER\Software\GRETECH\GomPlayer\OPTION' '"sACapFolder"' '"$2"'
	${EndIf}
!macroend

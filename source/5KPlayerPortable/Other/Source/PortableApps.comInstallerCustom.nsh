/*
From PortableApps.com Format™ 3.0 (2014-10-10)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!addincludedir '.\CUSTOM_INCLUDE'
!addplugindir '.\CUSTOM_PLUGIN'

!include MyXML.nsh

!define CUSTOM_DATADIR '$INSTDIR\Data'
!define CUSTOM_APPDIR '$INSTDIR\App'
!define CUSTOM_APPINFOINI '$INSTDIR\App\AppInfo\appinfo.ini'

Var CUSTOM_PREVVER

!macro CustomCodePreInstall
	ReadINIStr $CUSTOM_PREVVER ${CUSTOM_APPINFOINI} Version PackageVersion
!macroend

!macro CustomCodePostInstall
	${VersionCompare} '$CUSTOM_PREVVER' '4.2.0.0' $R9 ; 0: equal, 1: 4.2.0.0 older, 2: 4.2.0.0 newer
	${If} $R9 == '2'
		${If} ${FileExists} '${CUSTOM_DATADIR}\5KPlayer\*'
			${XMLWriteText} '${CUSTOM_DATADIR}\5KPlayer\preferences.xml' '/SettingConfigXml/ScreenShotPath' '${CUSTOM_DATADIR}\Screenshot'
			${XMLWriteText} '${CUSTOM_DATADIR}\5KPlayer\preferences.xml' '/SettingConfigXml/DownloadVideoPath' '${CUSTOM_DATADIR}\Download Videos'
			${XMLWriteText} '${CUSTOM_DATADIR}\5KPlayer\preferences.xml' '/SettingConfigXml/ConvertAudioPath' '${CUSTOM_DATADIR}\Download Music'
			${XMLWriteText} '${CUSTOM_DATADIR}\5KPlayer\preferences.xml' '/SettingConfigXml/MirrorVideosPath' '${CUSTOM_DATADIR}\Mirror Videos'
			${XMLWriteText} '${CUSTOM_DATADIR}\5KPlayer\preferences.xml' '/SettingConfigXml/UpdateType' 'Never'
		${EndIf}
	${EndIf}
	
	${VersionCompare} '$CUSTOM_PREVVER' '4.5.0.0' $R9 ; 0: equal, 1: 4.5.0.0 older, 2: 4.5.0.0 newer
	${If} $R9 == '2'
		${If} ${FileExists} '${CUSTOM_DATADIR}\5KPlayer\*'
			CopyFiles /silent '${CUSTOM_APPDIR}\DefaultData\5KPlayer\Config.ini' '${CUSTOM_DATADIR}\5KPlayer'
		${EndIf}
	${EndIf}

	${VersionCompare} '$CUSTOM_PREVVER' '5.1.0.0' $R9 ; 0: equal, 1: 5.1.0.0 older, 2: 5.1.0.0 newer or current one is older
	${If} $R9 == '2'
		${If} ${FileExists} '${CUSTOM_DATADIR}\5KPlayer\*'
			; read current setting in preferences
			${XMLReadText} '${CUSTOM_DATADIR}\5KPlayer\preferences.xml' '/SettingConfigXml/MirrorVideosPath' $0
			${WordReplace} $0 "\" "/" "+" $1
			; write it into config
			WriteINIStr '${CUSTOM_DATADIR}\5KPlayer\Config.ini' Setting AirPath $1
		${EndIf}
	${EndIf}

	;=== remove empty folder
	RMDir /r '${CUSTOM_DATADIR}\vlc'
!macroend

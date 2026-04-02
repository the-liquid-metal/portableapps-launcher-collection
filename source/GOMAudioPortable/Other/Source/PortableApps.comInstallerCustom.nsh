/*
From PortableApps.com Format™ 3.0 (2014-10-10)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/
!include x64.nsh

!define CUSTOM_APPDIR '$INSTDIR\App\GOMAudio'
!define CUSTOM_SETTINGSDIR '$INSTDIR\Data\settings'
!define CUSTOM_LANGDIR '$INSTDIR\App\GOMAudio\lang'
!define CUSTOM_OFFLHTML '$INSTDIR\App\GOMAudio\offlinehtml'

!macro CustomCodePreInstall
	;=== v 2.2.6 upgrade only
	ReadINIStr $0 '$INSTDIR\App\AppInfo\appinfo.ini' Version PackageVersion
	${If} $0 != ''
		${VersionCompare} "$0" "2.2.6.0" $1 ;0: equal, 1: newer than 2.2.6.0, 2: older than 2.2.6.0
		${If} $1 = 2
			StrCpy $2 '$INSTDIR\Data\GomSyncLyricEditor'
			${WordReplace} $2 "\" "\\" "+" $3
			WriteINIStr '${CUSTOM_SETTINGSDIR}\GomAudio.reg' 'HKEY_CURRENT_USER\Software\GRETECH\GomAudio\Option' '"strSaveDir"' '"$3"'
			
			StrCpy $2 '$INSTDIR\Data'
			${WordReplace} $2 "\" "\\" "+" $3
			WriteINIStr '${CUSTOM_SETTINGSDIR}\GomAudio.reg' 'HKEY_CURRENT_USER\Software\GRETECH\GomAudio\Option' '"strLoadDir"' '"$3"'
			WriteINIStr '${CUSTOM_SETTINGSDIR}\GomAudio.reg' 'HKEY_CURRENT_USER\Software\GRETECH\GomAudio\Option' '"strDownPath"' '"$3"'
			WriteINIStr '${CUSTOM_SETTINGSDIR}\GomAudio.reg' 'HKEY_CURRENT_USER\Software\GRETECH\GomAudio\Option' '"sOutputPath"' '"$3"'
			WriteINIStr '${CUSTOM_SETTINGSDIR}\GomAudio.reg' 'HKEY_CURRENT_USER\Software\GRETECH\GomAudio\Option' '"sSkinPath"' '"$3"'
		${Endif}
	${Endif}
!macroend

!macro CustomCodePostInstall
	;=== extract new default data files to overwrite directly to Data folder
	${IfNot} ${FileExists} '$INSTDIR\Data\GomAudio_PD\*'
		CreateDirectory '$INSTDIR\Data\GomAudio_PD'
	${Endif}
	CopyFiles /silent '$INSTDIR\App\GomAudio_PD\*' '$INSTDIR\Data\GomAudio_PD'
	RMDir /r '$INSTDIR\App\GomAudio_PD' ;remove after copy

	;=== copy language specific files
	StrCpy $0 $LANGUAGE
	${Select} $0
		${Case} 2052 ;chinese simple
			; CopyFiles /silent '${CUSTOM_LANGDIR}\GOMA_chs.ini' '${CUSTOM_APPDIR}\GOMA.ini'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_logo_jp.gif' '${CUSTOM_OFFLHTML}\intro_logo.gif'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_cn.mp3' '${CUSTOM_APPDIR}\intro.mp3'
		${Case} 1028 ;chinese trad
			; CopyFiles /silent '${CUSTOM_LANGDIR}\GOMA_cht.ini' '${CUSTOM_APPDIR}\GOMA.ini'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_logo_jp.gif' '${CUSTOM_OFFLHTML}\intro_logo.gif'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_cn.mp3' '${CUSTOM_APPDIR}\intro.mp3'
		${Case} 1041 ;japanese
			; CopyFiles /silent '${CUSTOM_LANGDIR}\GOMA_jp.ini' '${CUSTOM_APPDIR}\GOMA.ini'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_logo_jp.gif' '${CUSTOM_OFFLHTML}\intro_logo.gif'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_cn.mp3' '${CUSTOM_APPDIR}\intro.mp3'
		${Case} 1049 ;russian
			; CopyFiles /silent '${CUSTOM_LANGDIR}\GOMA_ru.ini' '${CUSTOM_APPDIR}\GOMA.ini'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_logo.gif' '${CUSTOM_OFFLHTML}\intro_logo.gif'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_en.mp3' '${CUSTOM_APPDIR}\intro.mp3'
		${Case2} 1034 3082 ;Spanish SpanishInternational
			; CopyFiles /silent '${CUSTOM_LANGDIR}\GOMA_sp.ini' '${CUSTOM_APPDIR}\GOMA.ini'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_logo.gif' '${CUSTOM_OFFLHTML}\intro_logo.gif'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_en.mp3' '${CUSTOM_APPDIR}\intro.mp3'
		${Case} 1054 ;thailand
			; CopyFiles /silent '${CUSTOM_LANGDIR}\GOMA_tha.ini' '${CUSTOM_APPDIR}\GOMA.ini'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_logo.gif' '${CUSTOM_OFFLHTML}\intro_logo.gif'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_en.mp3' '${CUSTOM_APPDIR}\intro.mp3'
		${CaseElse} ;others/default
			; CopyFiles /silent '${CUSTOM_LANGDIR}\GOMA_en.ini' '${CUSTOM_APPDIR}\GOMA.ini'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_logo.gif' '${CUSTOM_OFFLHTML}\intro_logo.gif'
			CopyFiles /silent '${CUSTOM_LANGDIR}\intro_en.mp3' '${CUSTOM_APPDIR}\intro.mp3'
	${EndSelect}
	
	;=== remove previous versions folders
	${If} ${FileExists} '$INSTDIR\Data\GomAudio_AU\*'
		RMDir /r '$INSTDIR\Data\GomAudio_AU'
	${Endif}	
!macroend

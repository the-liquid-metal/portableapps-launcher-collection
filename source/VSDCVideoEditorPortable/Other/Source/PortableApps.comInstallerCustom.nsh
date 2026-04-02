/*
From PortableApps.com Format™ 3.0 (2014-10-10)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!define CUSTOM_INST_APPDIR '$INSTDIR\App'
!define CUSTOM_INST_DATADIR '$INSTDIR\Data'

!define CUSTOM_APPINFOINI '$INSTDIR\App\AppInfo\appinfo.ini'

Var CUSTOM_PREVVER

!macro CustomCodePreInstall
	ReadINIStr $CUSTOM_PREVVER ${CUSTOM_APPINFOINI} Version PackageVersion
!macroend

!macro CustomCodePostInstall
	;=== to make sure paths will only be upgraded once
	ReadINIStr $0 '${CUSTOM_INST_DATADIR}\PortableApps.comInstaller\custom.ini' upgrade datapath
	
	${If} $0 != yes
		;=== upgrade paths
		${If} ${FileExists} '${CUSTOM_INST_DATADIR}\ScreenRecorder\*'
			CreateDirectory '${CUSTOM_INST_DATADIR}\Videos\ScreenRecorder'
			CopyFiles /silent '${CUSTOM_INST_DATADIR}\FlashIntegro_Docs\ScreenRecorder\*' '${CUSTOM_INST_DATADIR}\Videos\ScreenRecorder'
			RMDir /r '${CUSTOM_INST_DATADIR}\FlashIntegro_Docs\ScreenRecorder'
			StrCpy $0 '${CUSTOM_INST_DATADIR}\Videos\ScreenRecorder\'
			${WordReplace} $0 "\" "\\" "+" $1
			WriteINIStr '${CUSTOM_INST_DATADIR}\settings\SR_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\ScreenRecorder' '"ProjectPath"' '"$1"'
		${EndIf}

		${If} ${FileExists} '${CUSTOM_INST_DATADIR}\Recorded Videos\*'
			Rename '${CUSTOM_INST_DATADIR}\Recorded Videos' '${CUSTOM_INST_DATADIR}\Videos\Recorded Videos'
			StrCpy $0 '${CUSTOM_INST_DATADIR}\Videos\Recorded Videos\'
			${WordReplace} $0 "\" "\\" "+" $1
			WriteINIStr '${CUSTOM_INST_DATADIR}\settings\SR_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\ScreenRecorder' '"DefStoragePath"' '"$1"'
		${EndIf}

		${If} ${FileExists} '${CUSTOM_INST_DATADIR}\FlashIntegro_Docs\VideoEditor\*'
			Rename '${CUSTOM_INST_DATADIR}\FlashIntegro_Docs\VideoEditor' '${CUSTOM_INST_DATADIR}\Videos\VideoEditor'
			StrCpy $0 '${CUSTOM_INST_DATADIR}\Videos\VideoEditor\'
			${WordReplace} $0 "\" "\\" "+" $1
			WriteINIStr '${CUSTOM_INST_DATADIR}\settings\VE_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\VideoEditor' '"ProjectPath"' '"$1"'
		${EndIf}

		${If} ${FileExists} '${CUSTOM_INST_DATADIR}\FlashIntegro_AD\VideoEditor\*'
			CopyFiles /silent '${CUSTOM_INST_DATADIR}\VideoEditor\*' '${CUSTOM_INST_DATADIR}\FlashIntegro_AD\VideoEditor'
			RMDir /r '${CUSTOM_INST_DATADIR}\VideoEditor'
			StrCpy $0 '${CUSTOM_INST_DATADIR}\FlashIntegro_AD\VideoEditor\'
			${WordReplace} $0 "\" "\\" "+" $1
			WriteINIStr '${CUSTOM_INST_DATADIR}\settings\VE_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\VideoEditor' '"AppDataPath"' '"$1"'
		${EndIf}

		${IfNot} ${FileExists} '${CUSTOM_INST_DATADIR}\Videos\*'
			CreateDirectory '${CUSTOM_INST_DATADIR}\Videos'
		${EndIf}
		StrCpy $0 '${CUSTOM_INST_DATADIR}\Videos\'
		${WordReplace} $0 "\" "\\" "+" $1
		WriteINIStr '${CUSTOM_INST_DATADIR}\settings\VE_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\VideoEditor' '"VideoFolder"' '"$1"'

		${IfNot} ${FileExists} '${CUSTOM_INST_DATADIR}\Pictures\*'
			CreateDirectory '${CUSTOM_INST_DATADIR}\Pictures'
		${EndIf}
		StrCpy $0 '${CUSTOM_INST_DATADIR}\Pictures\'
		${WordReplace} $0 "\" "\\" "+" $1
		WriteINIStr '${CUSTOM_INST_DATADIR}\settings\VE_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\VideoEditor' '"ScreenShotFolder"' '"$1"'

		${If} ${FileExists} '${CUSTOM_INST_DATADIR}\VideoWebDownloader_Vids\*'
			Rename '${CUSTOM_INST_DATADIR}\VideoWebDownloader_Vids' '${CUSTOM_INST_DATADIR}\Videos\VideoWebDownloader'
			StrCpy $0 '${CUSTOM_INST_DATADIR}\Videos\VideoWebDownloader\'
			${WordReplace} $0 "\" "\\" "+" $1
			WriteINIStr '${CUSTOM_INST_DATADIR}\settings\VE_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\VideoEditor' '"WebOutputFolder"' '"$1"'
		${EndIf}

		${If} ${FileExists} '${CUSTOM_INST_DATADIR}\VideoWebDownloader_Pics\*'
			Rename '${CUSTOM_INST_DATADIR}\VideoWebDownloader_Pics' '${CUSTOM_INST_DATADIR}\Pictures\VideoWebDownloader'
			StrCpy $0 '${CUSTOM_INST_DATADIR}\Pictures\VideoWebDownloader\'
			${WordReplace} $0 "\" "\\" "+" $1
			WriteINIStr '${CUSTOM_INST_DATADIR}\settings\VE_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\VideoEditor' '"WebThumbnailFolder"' '"$1"'
		${EndIf}

		;=== speculative registry data path redirection
		CreateDirectory '${CUSTOM_INST_DATADIR}\FlashIntegro_AD\ScreenRecorder'
		CopyFiles '${CUSTOM_INST_DATADIR}\ScreenRecorder\*' '${CUSTOM_INST_DATADIR}\FlashIntegro_AD\ScreenRecorder'
		RMDir /r '${CUSTOM_INST_DATADIR}\ScreenRecorder'
		StrCpy $0 '${CUSTOM_INST_DATADIR}\FlashIntegro_AD\ScreenRecorder\'
		${WordReplace} $0 "\" "\\" "+" $1
		WriteINIStr '${CUSTOM_INST_DATADIR}\settings\SR_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\ScreenRecorder' '"AppDataPath"' '"$1"'

		CreateDirectory '${CUSTOM_INST_DATADIR}\FlashIntegro_AD\VideoCapture'
		CopyFiles '${CUSTOM_INST_DATADIR}\VideoCapture\*' '${CUSTOM_INST_DATADIR}\FlashIntegro_AD\VideoCapture'
		RMDir /r '${CUSTOM_INST_DATADIR}\VideoCapture'
		StrCpy $0 '${CUSTOM_INST_DATADIR}\FlashIntegro_AD\VideoCapture\'
		${WordReplace} $0 "\" "\\" "+" $1
		WriteINIStr '${CUSTOM_INST_DATADIR}\settings\VC_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\VideoCapture' '"AppDataPath"' '"$1"'

		Rename '${CUSTOM_INST_DATADIR}\FlashIntegro_Docs\VideoCapture' '${CUSTOM_INST_DATADIR}\Videos\VideoCapture'
		StrCpy $0 '${CUSTOM_INST_DATADIR}\Videos\VideoCapture\'
		${WordReplace} $0 "\" "\\" "+" $1
		WriteINIStr '${CUSTOM_INST_DATADIR}\settings\VC_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\VideoCapture' '"ProjectPath"' '"$1"'
		;this one not speculative, just easier to put this here that's all
		WriteINIStr '${CUSTOM_INST_DATADIR}\settings\VC_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\VideoCapture' '"DefStoragePath"' '"$1"'

		RMDir /r '${CUSTOM_INST_DATADIR}\FlashIntegro_Docs'
		;=== mark that it had been updated
		WriteINIStr '${CUSTOM_INST_DATADIR}\PortableApps.comInstaller\custom.ini' upgrade datapath yes
	${EndIf}

	${If} $CUSTOM_PREVVER != ''
		${VersionCompare} '$CUSTOM_PREVVER' '5.7.8.721' $R9 ; 0: equal, 1: 5.7.8.721 is older, 2: 5.7.8.721 is newer
		${If} $R9 == '2'
			CreateDirectory '${CUSTOM_INST_DATADIR}\Music\VoiceRecorder'
			StrCpy $0 '${CUSTOM_INST_DATADIR}\Music\VoiceRecorder\'
			${WordReplace} $0 "\" "\\" "+" $1
			WriteINIStr '${CUSTOM_INST_DATADIR}\settings\VE_hkcu.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\VideoEditor' '"AudioRecorderFolder"' '"$1"'
			CopyFiles /silent '${CUSTOM_INST_APPDIR}\DefaultData\settings\VoiceRecorder.reg' '${CUSTOM_INST_DATADIR}\settings'
			WriteINIStr '${CUSTOM_INST_DATADIR}\settings\VoiceRecorder.reg' 'HKEY_CURRENT_USER\SOFTWARE\FlashIntegro\VoiceRecorder' '"DstFolder"' '"$1"'
		${EndIf}
	${EndIf}
!macroend

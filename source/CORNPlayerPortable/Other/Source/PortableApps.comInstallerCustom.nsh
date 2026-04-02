/*
From PortableApps.com Format™ 3.4 (2016-08-19)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!define CUSTOM_APPINFOINI '$INSTDIR\App\AppInfo\appinfo.ini'
!define CUSTOM_DEFDATADIR '$INSTDIR\App\DefaultData'
!define CUSTOM_DATADIR '$INSTDIR\Data'

Var CUSTOM_PREVVER

; http://nsis.sourceforge.net/Write_to_text_file_line_number
/*
Push hello
Push 24
Push "$INSTDIR\file.txt"
Call WriteToFileLine
*/
Function WriteToFileLine
Exch $0 ;file
Exch
Exch $1 ;line number
Exch 2
Exch $2 ;string to write
Exch 2
Push $3
Push $4
Push $5
Push $6
Push $7
 
 GetTempFileName $7
 FileOpen $4 $0 r
 FileOpen $5 $7 w
 StrCpy $3 0
 
Loop:
ClearErrors
FileRead $4 $6
IfErrors Exit
 IntOp $3 $3 + 1
 StrCmp $3 $1 0 +3
FileWrite $5 "$2$\r$\n$6" # THIS CODE ADD NEW TEXT IN LINE x WITHOUT REMOVING OLD TEXT INSTED ADD OLD TEXT IN NEW LINE
; FileWrite $5 "$2$\r$\n"   # THIS WAY WILL REPLACE LINE x WITHOUT ADDING OLD TEXT IN NEW LINE 
Goto Loop
FileWrite $5 $6
Goto Loop
Exit:
 
 FileClose $5
 FileClose $4
 
SetDetailsPrint none
Delete $0
Rename $7 $0
SetDetailsPrint both
 
Pop $7
Pop $6
Pop $5
Pop $4
Pop $3
Pop $2
Pop $1
Pop $0
FunctionEnd


!macro CustomCodePreInstall
	ReadINIStr $CUSTOM_PREVVER ${CUSTOM_APPINFOINI} Version PackageVersion
!macroend

!macro CustomCodePostInstall
	${If} $CUSTOM_PREVVER != ''
		${VersionCompare} '$CUSTOM_PREVVER' '1.0.2.17' $R9 ; 0: equal, 1: 1.0.2.17 is older, 2: 1.0.2.17 is newer
		${If} $R9 == '2'
			RMDir /r '${CUSTOM_DATADIR}\thumb'
			CreateDirectory '${CUSTOM_DATADIR}\Audio Downloaded'
			CreateDirectory '${CUSTOM_DATADIR}\screenshot'
			CreateDirectory '${CUSTOM_DATADIR}\Video Downloaded'
			CopyFiles /silent '${CUSTOM_DEFDATADIR}\config.conf' '${CUSTOM_DATADIR}'
			${ConfigWrite} '${CUSTOM_DATADIR}\config.conf' 'player_path_screenshot=' '${CUSTOM_DATADIR}\screenshot' $R9
			${ConfigWrite} '${CUSTOM_DATADIR}\config.conf' 'player_path_screenshot_in_file_path=' '0' $R9
			${ConfigWrite} '${CUSTOM_DATADIR}\config.conf' 'default_path_youtube_download_movie=' '${CUSTOM_DATADIR}\Video Downloaded' $R9
			${ConfigWrite} '${CUSTOM_DATADIR}\config.conf' 'path_youtube_download_movie=' '${CUSTOM_DATADIR}\Video Downloaded' $R9
			${ConfigWrite} '${CUSTOM_DATADIR}\config.conf' 'default_path_youtube_download_audio=' '${CUSTOM_DATADIR}\Audio Downloaded' $R9
			${ConfigWrite} '${CUSTOM_DATADIR}\config.conf' 'path_youtube_download_audio=' '${CUSTOM_DATADIR}\Audio Downloaded' $R9
		${EndIf}
		
		${VersionCompare} '$CUSTOM_PREVVER' '1.0.2.1205' $R9 ; 0: equal, 1: 1.0.2.1205 is older, 2: 1.0.2.1205 is newer
		${If} $R9 == '2'
			CreateDirectory '${CUSTOM_DATADIR}\Torrent Downloaded'
			CopyFiles /silent '${CUSTOM_DATADIR}\config.conf' '${CUSTOM_DATADIR}\cornplayer.ini'
			Delete '${CUSTOM_DATADIR}\config.conf'
			; add [CORNPlayer] at top of cornplayer.ini
			Push [CORNPlayer]
			Push 1
			Push '${CUSTOM_DATADIR}\cornplayer.ini'
			Call WriteToFileLine
			; end of use of WriteToFileLine function
			WriteINIStr '${CUSTOM_DATADIR}\cornplayer.ini' CORNPlayer path_torrent_download '${CUSTOM_DATADIR}\Torrent Downloaded'
			WriteINIStr '${CUSTOM_DATADIR}\cornplayer.ini' CORNPlayer default_path_torrent_download '${CUSTOM_DATADIR}\Torrent Downloaded'
		${EndIf}
	${EndIf}
!macroend

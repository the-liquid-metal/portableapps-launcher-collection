/*
From PortableApps.com Format™ 3.0 (2014-10-10)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!macro CustomCodePostInstall
	;===change download and torrent files folders to Data
	${If} ${FileExists} '$INSTDIR\Data\FreeTorrentDownload_Docs\*'
		StrCpy $0 '$INSTDIR\Data\FreeTorrentDownload_Docs\Downloads'
		${WordReplace} "$0" "\" "/" "+" $1
		WriteINIStr '$INSTDIR\Data\settings\FreeTorrentDownload.reg' 'HKEY_CURRENT_USER\Software\DVDVideoSoft\FreeTorrentDownload' '"DirectoryForNewDownloads"' '"$1"'

		StrCpy $0 '$INSTDIR\Data\FreeTorrentDownload_Docs\Torrents'
		${WordReplace} "$0" "\" "/" "+" $1
		WriteINIStr '$INSTDIR\Data\settings\FreeTorrentDownload.reg' 'HKEY_CURRENT_USER\Software\DVDVideoSoft\FreeTorrentDownload' '"DirectoryForNewTorrents"' '"$1"'
	${EndIf}
!macroend

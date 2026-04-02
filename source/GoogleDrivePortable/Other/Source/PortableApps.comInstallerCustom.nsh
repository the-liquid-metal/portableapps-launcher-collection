/*
From PortableApps.com Format™ 3.4 (2016-08-19)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!define CUSTOM_APPDIR '$INSTDIR\App'
!define CUSTOM_DATADIR '$INSTDIR\Data'
!define CUSTOM_SQLITE3 '${CUSTOM_APPDIR}\bin\sqlite3.exe'
!define CUSTOM_DEFAULTDATADB '${CUSTOM_APPDIR}\DefaultData\Drive\user_default\sync_config.db'

!macro CustomCodePostInstall
	;=== set default path for sync data, eg. \\?\D:\Users\thumbapps\Google Drive -> GoogleDrivePortable\Data\Google Drive
	StrCpy $0 '$INSTDIR\Data\Google Drive'
	nsExec::ExecToStack `"${CUSTOM_SQLITE3}" "${CUSTOM_DEFAULTDATADB}" "UPDATE data SET data_value = '\\?\$0' WHERE entry_key = 'local_sync_root_path';"`
	nsExec::ExecToStack `"${CUSTOM_SQLITE3}" "${CUSTOM_DEFAULTDATADB}" "UPDATE data SET data_value = '\\?\$0' WHERE entry_key = 'root_config__0';"`
	nsExec::ExecToStack `"${CUSTOM_SQLITE3}" "${CUSTOM_DEFAULTDATADB}" "UPDATE data SET data_key = '\\?\$0' WHERE entry_key = 'root_config__1';"`
	nsExec::ExecToStack `"${CUSTOM_SQLITE3}" "${CUSTOM_DEFAULTDATADB}" "UPDATE data SET data_key = '\\?\$0' WHERE entry_key = 'root_config__2';"`
	;=== set to selective sync, not all
	nsExec::ExecToStack `"${CUSTOM_SQLITE3}" "${CUSTOM_DEFAULTDATADB}" "UPDATE data SET data_value = '1' WHERE entry_key = 'selective_sync';"`
	nsExec::ExecToStack `"${CUSTOM_SQLITE3}" "${CUSTOM_DEFAULTDATADB}" "UPDATE data SET data_value = '0' WHERE data_key = 'default_sync_all';"`
!macroend

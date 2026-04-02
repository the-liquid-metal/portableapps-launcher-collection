/*
From PortableApps.com Format™ 3.4 (2016-08-19)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!define CUSTOM_SETTINGSDIR '$INSTDIR\Data\settings'
!define CUSTOM_DATADIR '$INSTDIR\Data'

!macro CustomCodePostInstall
	;===upgrade old version
	${If} ${FileExists} '${CUSTOM_SETTINGSDIR}\MediaMonkey.reg' ;if this reg file exist, then it's older version
		Delete '${CUSTOM_SETTINGSDIR}\geissplugin.reg'
		Delete '${CUSTOM_SETTINGSDIR}\MediaMonkey.reg'
		Delete '${CUSTOM_SETTINGSDIR}\Winamp.reg'
		
		Rename '${CUSTOM_DATADIR}\MediaMonkey_LAD\Previews' '${CUSTOM_DATADIR}\MediaMonkey\Previews'
		Rename '${CUSTOM_DATADIR}\MediaMonkey_LAD\VirtualCD' '${CUSTOM_DATADIR}\MediaMonkey\VirtualCD'
		RMDir /r '${CUSTOM_DATADIR}\MediaMonkey_LAD'
		
		RMDir /r '${CUSTOM_DATADIR}\MediaMonkey_AU'
	${EndIf}
!macroend

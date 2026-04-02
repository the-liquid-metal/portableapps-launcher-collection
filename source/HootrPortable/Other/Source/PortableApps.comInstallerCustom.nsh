/*
From PortableApps.com Format™ 3.0 (2014-10-10)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!addincludedir '.\CUSTOM_INCLUDE'
!addplugindir '.\CUSTOM_PLUGIN'

!include MyXML.nsh

!define CUSTOM_DATADIR '$INSTDIR\Data'

!macro CustomCodePostInstall
	;=== rename Vermin to Hootr
	${If} ${FileExists} '${CUSTOM_DATADIR}\Vermin\*'
		Rename '${CUSTOM_DATADIR}\Vermin' '${CUSTOM_DATADIR}\Hootr'
	${EndIf}

	;=== portablize the macro dir in config.xml
	${If} ${FileExists} '${CUSTOM_DATADIR}\Hootr\Data\config.xml'
		${XMLWriteText} '${CUSTOM_DATADIR}\Hootr\Data\config.xml' '/AppConfig/WebServerPath' '${CUSTOM_DATADIR}\Hootr\Web\'
		${XMLWriteText} '${CUSTOM_DATADIR}\Hootr\Data\config.xml' '/AppConfig/CDRipPath' '${CUSTOM_DATADIR}\Hootr\CDRips\'
	${EndIf}
!macroend

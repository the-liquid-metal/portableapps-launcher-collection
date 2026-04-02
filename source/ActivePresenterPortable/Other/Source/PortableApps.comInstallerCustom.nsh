/*
From PortableApps.com Format™ 3.4 (2016-08-19)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!addplugindir '.\CUSTOM_PLUGIN'

!define CUSTOM_APPINFOINI '$INSTDIR\App\AppInfo\appinfo.ini'
!define CUSTOM_APCONFIGFILE '$INSTDIR\Data\ActivePresenter\ActivePresenter.apconfig'

Var CUSTOM_PREVVER

!macro CustomCodePreInstall
	ReadINIStr $CUSTOM_PREVVER ${CUSTOM_APPINFOINI} Version PackageVersion
!macroend

!macro CustomCodePostInstall
	${If} $CUSTOM_PREVVER != ''
		${VersionCompare} '$CUSTOM_PREVVER' '7.0.0.0' $R9 ; 0: equal, 1: 7.0.0.0 is older, 2: 7.0.0.0 is newer
		${If} $R9 == '2'
			CreateDirectory '$INSTDIR\Data\Templates'
			
			nsJSON::Set /file '${CUSTOM_APCONFIGFILE}'
			; set new values
			nsJSON::Set `config.version` /value `"7.0.0"`
			nsJSON::Set `template.location` /value `"INITDATADIR\\Templates\\"`
			nsJSON::Serialize /format /file '${CUSTOM_APCONFIGFILE}'
		${EndIf}
	${EndIf}
!macroend

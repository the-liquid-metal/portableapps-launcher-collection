/*
From PortableApps.com Format™ 3.4 (2016-08-19)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

; Borrowed from PAL > Registry.nsh segment
!include Registry.nsh

!macro _LL_RegistryKeyExists _a _b _t _f
	!insertmacro _LOGICLIB_TEMP
	${registry::KeyExists} `${_b}` $_LOGICLIB_TEMP
	!insertmacro _= $_LOGICLIB_TEMP 0 `${_t}` `${_f}`
!macroend
!define RegistryKeyExists `"" LL_RegistryKeyExists`
; end of borrowed from PAL > Registry.nsh segment

!define CUSTOM_APPINFOINI '$INSTDIR\App\AppInfo\appinfo.ini'

!define CUSTOM_DATADIR '$INSTDIR\Data'
!define CUSTOM_APPDIR '$INSTDIR\App'

Var CUSTOM_PREVVER


!macro CustomCodePreInstall
	ReadINIStr $CUSTOM_PREVVER ${CUSTOM_APPINFOINI} Version PackageVersion
!macroend

!macro CustomCodePostInstall
	;===update default data on upgrades
	${If} ${FileExists} '${CUSTOM_DATADIR}\settings\*'
		;=== Update os upgrade command line
		${GetFileVersion} '${CUSTOM_APPDIR}\Application\vivaldi.exe' $0
		WriteINIStr '${CUSTOM_APPDIR}\Appinfo\Launcher\${AppID}.ini' FileWrite5 Replace '%PAL:AppDir:DoubleBackslash%\\Application\\$0\\Installer\\setup.exe'
	${EndIf}
	
	${If} $CUSTOM_PREVVER != ''
		;===upgrade version older than 1.6.689.34
		${VersionCompare} '$CUSTOM_PREVVER' '1.6.689.34' $R9 ; 0: equal, 1: 1.6.689.34 is older, 2: 1.6.689.34 is newer
		${If} $R9 == '2'
			${If} ${FileExists} '${CUSTOM_APPDIR}\Vivaldi-bin\Dictionaries\*'
				Rename '${CUSTOM_APPDIR}\Vivaldi-bin\Dictionaries' '${CUSTOM_APPDIR}\Application\Dictionaries'
			${EndIf}

			${If} ${FileExists} '${CUSTOM_DATADIR}\settings\*'
				CopyFiles /silent '${CUSTOM_APPDIR}\DefaultData\settings\*.*' '${CUSTOM_DATADIR}\settings'
			${EndIf}
		${EndIf}

		;===upgrade version older than 1.12.955.36
		${VersionCompare} '$CUSTOM_PREVVER' '1.12.955.36' $R9 ; 0: equal, 1: 1.12.955.36 is older, 2: 1.12.955.36 is newer
		${If} $R9 == '2'
			${IfNot} ${RegistryKeyExists} 'HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\Vivaldi' ;no local Vivaldi installation
				DeleteRegValue HKCU 'SOFTWARE\Microsoft\Windows\CurrentVersion\Run' 'Vivaldi Update Notifier'
			${EndIf}
		${EndIf}
	${EndIf}
!macroend

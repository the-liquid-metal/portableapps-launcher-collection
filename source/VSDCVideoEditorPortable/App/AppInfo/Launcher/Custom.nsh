${SegmentFile}

/* Copyright 2015-2010 PortableApps.com, Azure Zanculmarktum/PerkedleApps, ThumbApps
 * Website: http://portableapps.com/development
 * Main developer and contact: Chris Morgan
 *
 * Website: http://perkedleapps.blogspot.com (now defunct/deleted)
 * Main developer and contact: Azure Zanculmarktum
 * Website: http://thumbApps.blogspot.com
 *
 * This software is OSI Certified Open Source Software.
 * OSI Certified is a certification mark of the Open Source Initiative.
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301, USA.
 */
 

Var UsesAltnDLLMode
Var DllSect

${SegmentInit}
	ClearErrors
	${ReadLauncherConfig} $UsesAltnDLLMode Activate AlternatingDLL
	${If} $UsesAltnDLLMode == true
		${DebugMsg} "Alternating DLL mode (32/64-bit) sections enabled."
	    ${If} $Bits = 64
	    	StrCpy $DllSect 'x64dll' ;in 64-bit will only load 64-bit DLL
	    ${Else}
	    	StrCpy $DllSect 'dll' ;in 32-bit will only load 32-bit DLL
	    ${EndIf}
	${ElseIf} ${Errors}
		StrCpy $DllSect 'dll' ;if not activated, will run 'dll' section
	${ElseIf} $UsesAltnDLLMode != false
	${AndIfNot} ${Errors}
		${InvalidValueError} [Activate]:AlternatingDLL $UsesAltnDLLMode
	${EndIf}
!macroend

${SegmentPre}
	;Adding special folders env. vars.
	${SetEnvironmentVariablesPath} MUSIC $MUSIC
	${SetEnvironmentVariablesPath} PICTURES $PICTURES
	${SetEnvironmentVariablesPath} VIDEOS $VIDEOS
!macroend

${SegmentPrePrimary}
	StrCpy $R0 1
	${Do}
		; === check for local DLL, if exist unload, and log it for post re-reg. ===
		ClearErrors
		${ReadLauncherConfig} $0 $DllSect$R0 Key
		${IfThen} ${Errors} ${|} ${ExitDo} ${|}
		ClearErrors
		${DebugMsg} "Validate $0."
		${ValidateRegistryKey} $0
		ClearErrors
		${DebugMsg} "Check if $0 exists."
		${If} ${RegistryKeyExists} $0
			${registry::Read} $0 "" $1 $R9 ; $R9 is not used, just to satisfy macro's parameter
			${DebugMsg} "Local DLL file is $1."
			${WriteRuntimeData} ExistDLLlocal DLLlocal$R0 $1
			ClearErrors
			${DebugMsg} "Unregistering local DLL $1."
			;ExecWait '$SYSDIR\regsvr32.exe /s /u "$1"' $R9 ; usual regsvr32 dll unload
			nsExec::ExecToStack '$SYSDIR\regsvr32.exe /s /u "$1"' ; replace all ExecWait, since it's not working from within PortableApps.com dev. platform :(
			Pop $R9
			${DebugMsg} "Error msg: $R9."
			${If} $R9 <> 0 ; 0 = success
				${DebugMsg} "Unregistering local DLL $1, 2nd try."
				ClearErrors
				;ExecWait '$SYSDIR\regsvr32.exe /s /u /i "$1"' $R9 ; use dll's dllinstall export function
				nsExec::ExecToStack '$SYSDIR\regsvr32.exe /s /u /i "$1"' ; use dll's dllinstall export function
				Pop $R9
				${DebugMsg} "Error msg: $R9."
				${If} $R9 <> 0 ; 0 = success
					${DebugMsg} "Unregistering local DLL $1, 3rd try."
					ClearErrors
					System::Call '"$1"::DllUnregisterServer' ; system plugin calling dll's DllUnregisterServer
					${If} ${Errors}
						${DebugMsg} "Unregistering local DLL $1, last try."
						ClearErrors
						System::Call '"$1"::DllCanUnloadNow' ; system plugin calling dll's DllCanUnloadNow
						${If} ${Errors}
							${WriteRuntimeData} FailedDLLlocal $1 true
							${DebugMsg} "Failed to unregister local DLL $1."
						${EndIf}
					${EndIf}
				${EndIf}
			${EndIf}
		${EndIf}

		; === load portable DLL; after unloading local DLL; or if local DLL not exist ===
		ClearErrors
		${ReadLauncherConfig} $2 $DllSect$R0 DLL
		${IfThen} ${Errors} ${|} ${ExitDo} ${|}
	
		${DebugMsg} "Registering portable DLL $2."
		${ParseLocations} $2
		ClearErrors
		;ExecWait '$SYSDIR\regsvr32.exe /s "$2"' $R9 ; usual regsvr32 dll loading
		nsExec::ExecToStack '$SYSDIR\regsvr32.exe /s "$2"'
		Pop $R9
		${DebugMsg} "Error msg: $R9."
		${If} $R9 <> 0 ; 0 = success
			${DebugMsg} "Registering portable DLL $2, 2nd try."
			ClearErrors
			;ExecWait '$SYSDIR\regsvr32.exe /s /i "$2"' $R9 ; use dll's dllinstall export function
			nsExec::ExecToStack '$SYSDIR\regsvr32.exe /s /i "$2"'
			Pop $R9
			${DebugMsg} "Error msg: $R9."
			${If} $R9 <> 0 ; 0 = success
				${DebugMsg} "Registering portable DLL $2, 3rd try."
				ClearErrors
				System::Call '"$2"::DllRegisterServer' ; system plugin calling dll's DllRegisterServer
				${If} ${Errors}
					${DebugMsg} "Registering portable DLL $2, last try."
					ClearErrors
					System::Call '"$2"::DllInstall' ; system plugin calling dll's DllInstall
					${If} ${Errors}
						${WriteRuntimeData} FailedDLL $2 true
						${DebugMsg} "Failed to register portable DLL $2."
					${EndIf}
				${EndIf}
			${EndIf}
		${EndIf}

		IntOp $R0 $R0 + 1
	${Loop}
!macroend

${SegmentPostPrimary}
	StrCpy $R0 1
	${Do}
		; === unregister portable dll ===
		ClearErrors
		${ReadLauncherConfig} $0 $DllSect$R0 DLL
		${IfThen} ${Errors} ${|} ${ExitDo} ${|}
		${ParseLocations} $0 ; parse it first, since it was recorded parsed in preprimary
		ClearErrors
		${ReadRuntimeData} $R9 FailedDLL $0
		${If} ${Errors} ; didn't fail
			ClearErrors
			${DebugMsg} "Unregistering portable DLL $0."
			;ExecWait '$SYSDIR\regsvr32.exe /s /u "$0"' $R9 ; usual regsvr32 dll unload
			nsExec::ExecToStack '$SYSDIR\regsvr32.exe /s /u "$0"'
			Pop $R9
			${DebugMsg} "Error msg: $R9."
			${If} $R9 <> 0 ; 0 = success
				${DebugMsg} "Unregistering portable DLL $0, 2nd try."
				ClearErrors
				;ExecWait '$SYSDIR\regsvr32.exe /s /u /i "$0"' $R9 ; using dll' dllinstall export function
				nsExec::ExecToStack '$SYSDIR\regsvr32.exe /s /u /i "$0"'
				Pop $R9
				${DebugMsg} "Error msg: $R9."
				${If} $R9 <> 0 ; 0 = success
					${DebugMsg} "Unregistering portable DLL $0, 3rd try."
					ClearErrors
					System::Call '"$0"::DllUnregisterServer' ; system plugin calling dll' DllUnregisterServer
					${If} ${Errors}
						${DebugMsg} "Unregistering portable DLL $0, last try."
						ClearErrors
						System::Call '"$0"::DllCanUnloadNow' ; system plugin calling dll' DllCanUnloadNow
						${If} ${Errors}
							${WriteRuntimeData} FailedUnRegDLL $0 true
							${DebugMsg} "Failed to unregister portable DLL $0."
						${EndIf}
					${EndIf}
				${EndIf}
			${EndIf}
		${EndIf}

		; === re-register local DLL, if exist ===
		ClearErrors
		${ReadRuntimeData} $1 ExistDLLlocal DLLlocal$R0
		${IfNot} ${Errors}
			${DebugMsg} "Re-registering local DLL $1."
			;ExecWait '$SYSDIR\regsvr32.exe /s "$1"' $R9 ; usual regsvr32 dll loading
			nsExec::ExecToStack '$SYSDIR\regsvr32.exe /s "$1"'
			Pop $R9
			${DebugMsg} "Error msg: $R9."
			${If} $R9 <> 0 ; 0 = success
				${DebugMsg} "Re-registering local DLL $1, 2nd try."
				ClearErrors
				;ExecWait '$SYSDIR\regsvr32.exe /s /i "$1"' $R9 ; using dll's dllinstall export function
				nsExec::ExecToStack '$SYSDIR\regsvr32.exe /s /i "$1"'
				Pop $R9
				${DebugMsg} "Error msg: $R9."
				${If} $R9 <> 0 ; 0 = success
					${DebugMsg} "Re-registering local DLL $1, 3rd try."
					ClearErrors
					System::Call '"$1"::DllRegisterServer' ; system plugin calling dll's DllRegisterServer
					${If} ${Errors}
						${DebugMsg} "Re-registering local DLL $1, last try."
						ClearErrors
						System::Call '"$1"::DllInstall' ; system plugin calling dll's DllInstall
						${If} ${Errors}
							${WriteRuntimeData} FailedReRegDLLlocal $1 true
							${DebugMsg} "Failed to re-register local DLL $1."
						${EndIf}
					${EndIf}
				${EndIf}
			${EndIf}
		${EndIf}

		IntOp $R0 $R0 + 1
	${Loop}

	${DebugMsg} "removing stubborn leftovers" ; run this if no local installation present.
	${IfNot} ${RegistryKeyExists} 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\VSDC Free Video Editor_is1'
		;DeleteRegKey [/ifempty] root_key subkey
		;HKCR or HKEY_CLASSES_ROOT 
		;HKLM or HKEY_LOCAL_MACHINE 
		;HKCU or HKEY_CURRENT_USER 
		;DeleteRegKey /ifempty
		DeleteRegKey HKLM 'SOFTWARE\Classes\.key'
		DeleteRegKey HKLM 'SOFTWARE\Classes\Filter'
		DeleteRegKey HKLM 'SOFTWARE\Volatile\00\HKEY_CLASSES_ROOT\CLSID\{CF49D4E0-1115-11CE-B03A-0020AF0BA770}'
		DeleteRegKey /ifempty HKLM 'SOFTWARE\Volatile\00\HKEY_CLASSES_ROOT\CLSID'
		DeleteRegKey /ifempty HKLM 'SOFTWARE\Volatile\00\HKEY_CLASSES_ROOT'
		DeleteRegKey /ifempty HKLM 'SOFTWARE\Volatile\00'
		DeleteRegKey /ifempty HKLM 'SOFTWARE\Volatile'
		
		;ReadEnvStr $0 "SYSTEMDRIVE"
		;RMDir [/r] [/REBOOTOK] directory_name
		;Without /r, the directory will only be removed if it is completely empty.
		RMDir /r '$Documents\FlashIntegro'
		RMDir /r '$Music\FlashIntegro'
		RMDir /r '$Pictures\FlashIntegro'
		RMDir /r '$Videos\FlashIntegro'
		${GetRoot} '$Documents\FlashIntegro' $0 ; or we can use $PROFILE
		RMDir /r '$0\My' ; eg. D:\My
	${EndIf}
!macroend

${SegmentFile}

/* Copyright 2010-~ PortableApps.com, Azure Zanculmarktum/PerkedleApps, thumbapps
 * Website: http://portableapps.com/development
 * Main developer and contact: Chris Morgan
 *
 * Website: http://perkedleapps.blogspot.com (now defunct/deleted)
 * Main developer and contact: Azure Zanculmarktum
 *
 * Website: http://thumbapps.org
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
 
Var CustomBolAthanAutorunRegExists

Var UsesAltnDLLMode
Var DllSect

!define Custom_RegValBkup::BackupLocal "!insertmacro Custom_RegValBkup::BackupLocal"
!macro Custom_RegValBkup::BackupLocal _regpath _val _flag
	${registry::Read} '${_regpath}' '${_val}' $0 $1 ;$var1    "[string]"; $var2    "[TYPE]"
	${If} $1 == '' ;Value does not exist
		StrCpy ${_flag} false
	${Else}
		StrCpy ${_flag} true
		${WriteRuntimeData} '${_regpath}\${_val}' string $0
		${WriteRuntimeData} '${_regpath}\${_val}' type $1
	${EndIf}
!macroend

!define Custom_RegValBkup::RestoreLocal "!insertmacro Custom_RegValBkup::RestoreLocal"
!macro Custom_RegValBkup::RestoreLocal _regpath _val _flag
	${registry::DeleteValue} '${_regpath}' '${_val}' $R9 ;we don't keep the reg value
	${If} ${_flag} == true
		${ReadRuntimeData} '$0' '${_regpath}\${_val}' string
		${ReadRuntimeData} '$1' '${_regpath}\${_val}' type
		${registry::Write} '${_regpath}' '${_val}' '$0' '$1' $R9
	${EndIf}
!macroend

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


${SegmentPrePrimary}
	; default values
	FileOpen $0 '$DataDirectory\extra\autoupgrade' w
	FileWrite $0 0
	FileClose $0

	FileOpen $0 '$DataDirectory\extra\startup' w
	FileWrite $0 0
	FileClose $0
	
	; custom reg. value backup
	; HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run	Athan	"C:\0TEST\AthanPortable\App\Athan\Athan.exe"
	; HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run	Athan	"C:\0TEST\AthanPortable\App\Athan\Athan.exe"
	${Custom_RegValBkup::BackupLocal} 'HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run' 'Athan' $CustomBolAthanAutorunRegExists
	
	; dll segment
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
	; custom reg. value restore
	${Custom_RegValBkup::RestoreLocal} 'HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run' 'Athan' $CustomBolAthanAutorunRegExists
	
	; dll segment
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
!macroend

;Copyleft (C) 2016-... ThumbApps of VersatileApps.org

;Website: http://thumbapps.org/

;This software is OSI Certified Open Source Software.
;OSI Certified is a certification mark of the Open Source Initiative.

;This program is free software; you can redistribute it and/or
;modify it under the terms of the GNU General Public License
;as published by the Free Software Foundation; either version 2
;of the License, or (at your option) any later version.

;This program is distributed in the hope that it will be useful,
;but WITHOUT ANY WARRANTY; without even the implied warranty of
;MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;GNU General Public License for more details.

;You should have received a copy of the GNU General Public License
;along with this program; if not, write to the Free Software
;Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301, USA.

/*
You can't call NSIS native command: Execwait[!]--from within 
PortableApps.com dev. platform; instead use nsExec.
Also notice that 'MessageBox' is not working too.
~ThumbApps
*/

/*
Execute: "C:\Program Files\Nmap\vcredist_x86.exe" /q
Execute: "C:\Program Files\Nmap\winpcap-nmap-4.13.exe"
Execute: regedt32 /S "C:\Program Files\Nmap\nmap_performance.reg" ;handled in defaultdata\settings
Execute: "C:\Program Files\Nmap\vcredist2008_x86.exe" /q
*/

${SegmentFile}

!define PROGRAMDIRECTORY "$AppDirectory\Nmap" ;or "$EXEDIR\App\Nmap"
!define WINPCAPINSTALLER "winpcap-nmap-4.13.exe" ;change this filename for new version/update
!define MSVCREDIST2013 "vcredist_x86.exe" ;change this filename for new version/update
!define MSVCREDIST2008 "vcredist2008_x86.exe" ;change this filename for new version/update

Var WINPCAP_UNINSTALL ;declare variable for holding the value of a registry key
Var MSVCREDIST2013_UNINSTALL ;declare variable for holding the value of a registry key
Var MSVCREDIST2008_UNINSTALL ;declare variable for holding the value of a registry key

${SegmentPrePrimary}
	;Check for MS-Visual C++ 2013 Redist
	${DebugMsg} "Check for MS-Visual C++ Redist, PROGRAMDIRECTORY is ${PROGRAMDIRECTORY}, MSVCREDIST2013 is ${MSVCREDIST2013}"
	;HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{13A4EE12-23EA-3371-91EE-EFB36DDFFF3E}\DisplayName: "Microsoft Visual C++ 2013 x86 Minimum Runtime - 12.0.21005"
	ClearErrors
	ReadRegStr $MSVCREDIST2013_UNINSTALL HKLM "SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{13A4EE12-23EA-3371-91EE-EFB36DDFFF3E}" "UninstallString"

	;Install vcredist_x86.exe silently
	${IfNot} ${Errors}
		StrCpy $MSVCREDIST2013_UNINSTALL ""
	${Else}
		;MessageBox might not showed from within PortableApps.com launcher due to an unknown bug
		MessageBox MB_YESNO|MB_ICONQUESTION "Nmap needs Microsoft Visual C++ 2013 Redistributable to run.\nIt will be uninstalled when you exit Nmap.\n\nDo you want to install MS VC++ 2013?" /SD IDYES IDNO ExitVC2013If
		nsExec::ExecToStack `"${PROGRAMDIRECTORY}\${MSVCREDIST2013}" /q /norestart`
		Pop $R9
		${DebugMsg} "nsExec return value for ${PROGRAMDIRECTORY}\${MSVCREDIST2013}: $R9"

		;=== remember the uninstall string for when we are done
		ReadRegStr $MSVCREDIST2013_UNINSTALL HKLM "SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{13A4EE12-23EA-3371-91EE-EFB36DDFFF3E}" "UninstallString"
		Goto +3
		
		ExitVC2013If:
		StrCpy $MSVCREDIST2013_UNINSTALL ""
	${EndIf}

	${DebugMsg} 'VC++ 2013vuninstall string is $\"$MSVCREDIST2013_UNINSTALL$\"'


	${DebugMsg} "Check for WinPcap"
	;HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\WinPcapInst
	ClearErrors
	${If} ${RegistryKeyExists} HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\WinPcapInst
		${DebugMsg} "Local WinPcap present."
		StrCpy	$WINPCAP_UNINSTALL ""
	${Else}
		MessageBox MB_YESNO "If you want to capture packets from the network you will need to install WinPcap.\nIt will be uninstalled when you exit Nmap.\n\nDo you want to install WinPcap?" /SD IDYES IDNO ExitWPCapIf

		${DebugMsg} "Installing WinPcap, our installer is ${PROGRAMDIRECTORY}\${WINPCAPINSTALLER}"
		;ExecWait '"$PROGRAMDIRECTORY\$WINPCAPINSTALLER"' $R9
		;${DebugMsg} "ExecWait error message: $R9"
		;nsExec::ExecToStack [OPTIONS] '"PATH" param1 param2 paramN'
		nsExec::ExecToStack '"${PROGRAMDIRECTORY}\${WINPCAPINSTALLER}" /S'
		Pop $R9
		${DebugMsg} "nsExec return value for ${WINPCAPINSTALLER}: $R9"

		;===remember the uninstall string for when we are done
		ReadRegStr $WINPCAP_UNINSTALL HKLM "SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\WinPcapInst" "QuietUninstallString"
		Goto +3

		ExitWPCapIf:
		StrCpy	$WINPCAP_UNINSTALL ""
	${EndIf}

	${DebugMsg} 'WinPcap uninstall string is $\"$WINPCAP_UNINSTALL$\"'


	;Registry value modifications
	/*
	[HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters]
	"MaxUserPort"=dword:0000fffe
	"TcpTimedWaitDelay"=dword:0000001e
	"StrictTimeWaitSeqCheck"=dword:00000001
	*/


	;Check for MS-Visual C++ 2008 Redist
	${DebugMsg} "Check for MS-Visual C++ Redist, PROGRAMDIRECTORY is ${PROGRAMDIRECTORY}, MSVCREDIST2008 is ${MSVCREDIST2008}"
	;HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{9BE518E6-ECC6-35A9-88E4-87755C07200F}\DisplayName: "Microsoft Visual C++ 2008 Redistributable - x86 9.0.30729.6161"
	ClearErrors
	ReadRegStr $MSVCREDIST2008_UNINSTALL HKLM "SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{9BE518E6-ECC6-35A9-88E4-87755C07200F}" "UninstallString"

	;Install vcredist2008_x86.exe silently
	${IfNot} ${Errors}
		StrCpy	$MSVCREDIST2008_UNINSTALL ""
	${Else}
		MessageBox MB_YESNO|MB_ICONQUESTION "Nmap needs Microsoft Visual C++ 2008 Redistributable to run.\nIt will be uninstalled when you exit Nmap.\n\nDo you want to install MS VC++ 2008?" /SD IDYES IDNO ExitVC2008If
		nsExec::ExecToStack `"${PROGRAMDIRECTORY}\${MSVCREDIST2008}" /q /norestart`
		Pop $R9
		${DebugMsg} "nsExec return value for ${PROGRAMDIRECTORY}\${MSVCREDIST2008}: $R9"

		;=== remember the uninstall string for when we are done
		ReadRegStr $MSVCREDIST2008_UNINSTALL HKLM "SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{9BE518E6-ECC6-35A9-88E4-87755C07200F}" "UninstallString"
		Goto +3
		
		ExitVC2008If:
		StrCpy	$MSVCREDIST2008_UNINSTALL ""
	${EndIf}

	${DebugMsg} 'VC++ 2008 uninstall string is $\"$MSVCREDIST2008_UNINSTALL$\"'
!macroend


${SegmentPostPrimary}
	StrCmp $MSVCREDIST2008_UNINSTALL "" +5 ;=== if we installed it, uninstall it
	nsExec::ExecToStack `"${PROGRAMDIRECTORY}\${MSVCREDIST2008}" /q /uninstall /norestart` ;ExecWait $MSVCREDIST2008_UNINSTALL, can't use ExecWait from within PortableApps.com launcher due to an unknown bug
	Pop $R9
	${DebugMsg} "nsExec return value for ${PROGRAMDIRECTORY}\${MSVCREDIST2008}: $R9"
	${DebugMsg} '$\"${MSVCREDIST2008}$\" uninstalled'

	;Registry value modifications backup
	/*
	[HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters]
	"MaxUserPort"=dword:0000fffe
	"TcpTimedWaitDelay"=dword:0000001e
	"StrictTimeWaitSeqCheck"=dword:00000001
	*/

	StrCmp $WINPCAP_UNINSTALL "" +7 ;=== if we installed it, uninstall it
	nsSCM::Stop /NOUNLOAD 'npf'
	nsSCM::Remove /NOUNLOAD 'npf'
	nsExec::ExecToStack '$WINPCAP_UNINSTALL'
	Pop $R9
	${DebugMsg} "nsExec return value for $WINPCAP_UNINSTALL: $R9"
	${DebugMsg} '$\"${WINPCAPINSTALLER}$\" uninstalled'

	StrCmp $MSVCREDIST2013_UNINSTALL "" +5 ;=== if we installed it, uninstall it
	nsExec::ExecToStack `"${PROGRAMDIRECTORY}\${MSVCREDIST2013}" /q /uninstall /norestart`
	Pop $R9
	${DebugMsg} "nsExec return value for ${PROGRAMDIRECTORY}\${MSVCREDIST2013}: $R9"
	${DebugMsg} '$\"${MSVCREDIST2013}$\" uninstalled'
!macroend

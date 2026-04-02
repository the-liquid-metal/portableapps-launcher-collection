${SegmentFile}

!include x64.nsh

!define CUSTOM_OVPNBINDIR '$AppDirectory\OpenVPN\bin'

!define CUSTOM_TAPINSTALLER "tap-windows.exe" ;check this filename for each new version/update

Var CUSTOM_OPENVPNSERVICEEXISTS
Var CUSTOM_OPENVPNSERVICELEGACYEXISTS


${Segment.OnInit}
	${DebugMsg} "Open access to 64 bit registry"
	${If} ${RunningX64}
		SetRegView 64
		${DisableX64FSRedirection}
	${EndIf}
!macroend

${SegmentPrePrimary}
	${DebugMsg} "Prepare 32/64 bit binaries"
	CopyFiles /silent '${CUSTOM_OVPNBINDIR}\$Bits\*' '${CUSTOM_OVPNBINDIR}'

	${DebugMsg} "Install TAP-Windows, if not available"
	; We don't uninstall it at exit since from our experience, after several run it would fail to install anymore...
	; HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\TAP-Windows\UninstallString: "C:\Program Files\TAP-Windows\Uninstall.exe"
 	${IfNot} ${RegistryKeyExists} 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\TAP-Windows'
		nsExec::ExecToStack '"${CUSTOM_OVPNBINDIR}\${CUSTOM_TAPINSTALLER}" /S'
	${EndIf}
	
	${DebugMsg} "Run OpenVPN services"
	; HKLM\SYSTEM\CurrentControlSet\services\OpenVPNServiceLegacy
	; HKLM\SYSTEM\CurrentControlSet\services\OpenVPNServiceInteractive
	${IfNot} ${RegistryKeyExists} 'HKLM\SYSTEM\CurrentControlSet\services\OpenVPNServiceLegacy'
		nsExec::ExecToStack '"${CUSTOM_OVPNBINDIR}\openvpnserv.exe" -install'
		nsExec::ExecToStack '"${CUSTOM_OVPNBINDIR}\openvpnserv.exe" -start OpenVPNServiceLegacy'
		nsExec::ExecToStack '"${CUSTOM_OVPNBINDIR}\openvpnserv.exe" -start OpenVPNServiceInteractive'
		StrCpy $CUSTOM_OPENVPNSERVICELEGACYEXISTS false
	${Else}
		${DebugMsg} "Use local available services"
	${EndIf}

	; HKLM\SYSTEM\CurrentControlSet\services\OpenVpnService
	${IfNot} ${RegistryKeyExists} 'HKLM\SYSTEM\CurrentControlSet\services\OpenVpnService'
		nsExec::ExecToStack '"${CUSTOM_OVPNBINDIR}\openvpnserv2.exe" -install'
		nsExec::ExecToStack '"${CUSTOM_OVPNBINDIR}\openvpnserv2.exe" -start OpenVpnService'
		StrCpy $CUSTOM_OPENVPNSERVICEEXISTS false
	${Else}
		${DebugMsg} "Use local available services"
	${EndIf}
!macroend

${SegmentPostPrimary}
	${DebugMsg} "Remove all OpenVPN services"
	${If} $CUSTOM_OPENVPNSERVICEEXISTS == false
		nsExec::ExecToStack '"${CUSTOM_OVPNBINDIR}\openvpnserv2.exe" -remove'
	${EndIf}

	${If} $CUSTOM_OPENVPNSERVICELEGACYEXISTS == false
		nsExec::ExecToStack '"${CUSTOM_OVPNBINDIR}\openvpnserv.exe" -remove'
		;remove some "stubborn" leftovers
		DeleteRegKey HKLM 'SYSTEM\ControlSet001\Services\OpenVPNServiceLegacy'
		DeleteRegKey HKLM 'SYSTEM\CurrentControlSet\Services\OpenVPNServiceLegacy'
	${EndIf}
!macroend

${SegmentPost}
	${DebugMsg} "Restore to 32 bit registry"
	${If} ${RunningX64}
		SetRegView 32
		${EnableX64FSRedirection}
	${EndIf}
!macroend

${SegmentFile}

!addplugindir `${PACKAGE}\Other\Source\Plugins`

Var Firewall

${SegmentPrePrimary}

	UserInfo::GetAccountType
	Pop $0
	${If} $0 == Admin

		${ReadUserConfig} $Firewall Firewall
		${If} $Firewall == true
			nsisFirewallW::AddAuthorizedApplication "$AppDirectory\$ProgramExecutable" "$AppNamePortable"
			Pop $0
			${IfNot} $0 = 0
				; add to firewall has failed
				MessageBox MB_OK|MB_SETFOREGROUND|MB_ICONEXCLAMATION "An error occured adding $AppNamePortable to the Windows Firewall: $0"
				Return
			${EndIf}
		${EndIf}

	${EndIf}

!macroend

${SegmentPostPrimary}

	UserInfo::GetAccountType
	Pop $0
	${If} $0 == Admin

		${If} $Firewall == true
			nsisFirewallW::RemoveAuthorizedApplication "$AppDirectory\$ProgramExecutable"
			Pop $0
			${IfNot} $0 = 0
				; remove from firewall has failed
				MessageBox MB_OK|MB_SETFOREGROUND|MB_ICONEXCLAMATION "An error occured removing $AppNamePortable from the Windows Firewall: $0"
				Return
			${EndIf}
		${EndIf}

	${EndIf}

!macroend

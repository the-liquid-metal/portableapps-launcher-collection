${SegmentFile}

!include x64.nsh
!define CUSTOM_TASKSDIR '$SYSDIR\Tasks'
; !define CUSTOM_STARTUPDIR '$APPDATA\Microsoft\Windows\Start Menu\Programs\Startup'

Var Custom_bolCurUsrSnipaste_lnkFileExists ;start up link for current user flag
Var Custom_bolAllUsrSnipaste_lnkFileExists ;start up link for all users flag

${SegmentPre}
	; setup alternating (32bit/64bit) Snipaste directory env. variable
	${SetEnvironmentVariablesPath} PAL:CUSTOM_SNPAPPDIR '$AppDirectory\Snipaste$Bits'
!macroend

${SegmentPrePrimary}
	${IfThen} ${RunningX64} ${|} ${DisableX64FSRedirection} ${|}
		${IfNot} ${FileExists} '$SMSTARTUP\Snipaste.lnk'
			StrCpy $Custom_bolCurUsrSnipaste_lnkFileExists false
		${Else}
			StrCpy $Custom_bolCurUsrSnipaste_lnkFileExists true
			Rename '$SMSTARTUP\Snipaste.lnk' '$SMSTARTUP\Snipaste-BackupBy${AppID}.lnk'
		${EndIf}

		SetShellVarContext all
		${IfNot} ${FileExists} '$SMSTARTUP\Snipaste.lnk'
			StrCpy $Custom_bolAllUsrSnipaste_lnkFileExists false
		${Else}
			StrCpy $Custom_bolAllUsrSnipaste_lnkFileExists true
			Rename '$SMSTARTUP\Snipaste.lnk' '$SMSTARTUP\Snipaste-BackupBy${AppID}.lnk'
		${EndIf}
		SetShellVarContext current
	${IfThen} ${RunningX64} ${|} ${EnableX64FSRedirection} ${|}
!macroend

${SegmentPostPrimary}
	; these will only be done if user run Snipaste portable with right-click 'run as admin'
	${If} ${RunningX64}
		${DisableX64FSRedirection}
		ReadINIStr $0 '$DataDirectory\config.ini' General start_on_boot
		${If} $0 == 'true'
			${If} ${FileExists} '${CUSTOM_TASKSDIR}\Snipaste (Run As Admin) @8363'
				nsExec::ExecToStack `"$SYSDIR\SCHTASKS.EXE" /delete /tn "Snipaste (Run As Admin) @8363" /f`
			${EndIf}
		${EndIf}
		${EnableX64FSRedirection}
	${Else}
		; on 32 bit
		ReadINIStr $0 '$DataDirectory\config.ini' General start_on_boot
		${If} $0 == 'true'
			${If} ${FileExists} '${CUSTOM_TASKSDIR}\Snipaste (Run As Admin) @47CF'
				nsExec::ExecToStack `"$SYSDIR\SCHTASKS.EXE" /delete /tn "Snipaste (Run As Admin) @47CF" /f`
			${EndIf}
		${EndIf}
	${EndIf}
	
	${IfThen} ${RunningX64} ${|} ${DisableX64FSRedirection} ${|}
		Delete '$SMSTARTUP\Snipaste.lnk'
		${If} $Custom_bolCurUsrSnipaste_lnkFileExists = true
			Rename '$SMSTARTUP\Snipaste-BackupBy${AppID}.lnk' '$SMSTARTUP\Snipaste.lnk'
		${EndIf}

		SetShellVarContext all
		Delete '$SMSTARTUP\Snipaste.lnk'
		${If} $Custom_bolAllUsrSnipaste_lnkFileExists = true
			Rename '$SMSTARTUP\Snipaste-BackupBy${AppID}.lnk' '$SMSTARTUP\Snipaste.lnk'
		${EndIf}
		SetShellVarContext current
	${IfThen} ${RunningX64} ${|} ${EnableX64FSRedirection} ${|}
!macroend

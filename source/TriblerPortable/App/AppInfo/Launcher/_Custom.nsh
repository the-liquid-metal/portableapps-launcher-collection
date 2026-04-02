;Adapted from (c)Wiresharsk, by John T. Haller.

${SegmentFile}

!define CUSTOM_PROGRAMDIRECTORY "$AppDirectory\Tribler" ;or "$EXEDIR\App\Tribler"
!define CUSTOM_MSVCREDIST_08_x86 "vcredist08_x86.exe" ;change this filename for new version/update
!define CUSTOM_MSVCREDIST_10_x86 "vcredist10_x86.exe" ;change this filename for new version/update

Var CUSTOM_MSVCREDIST_08_x86_UNINSTALL ;declare variable for holding the value of a registry key
Var CUSTOM_MSVCREDIST_10_x86_UNINSTALL ;declare variable for holding the value of a registry key

${SegmentPrePrimary}
	;HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{FF66E9F6-83E7-3A3E-AF14-8DE9A809A6A4}\UninstallString: "MsiExec.exe /X{FF66E9F6-83E7-3A3E-AF14-8DE9A809A6A4}"
	;Microsoft Visual C++ 2008 Redistributable - x86 9.0.21022
	ClearErrors
	ReadRegStr $CUSTOM_MSVCREDIST_08_x86_UNINSTALL HKLM "SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{FF66E9F6-83E7-3A3E-AF14-8DE9A809A6A4}" "UninstallString"

	${IfNot} ${Errors}
		StrCpy	$CUSTOM_MSVCREDIST_08_x86_UNINSTALL ""
	${Else}
		MessageBox MB_YESNO|MB_ICONQUESTION "Tribler needs Microsoft Visual C++ 2008 Redistributable x86 to run.\nIt will be uninstalled when you exit Tribler.\n\nDo you want to install MS VC++ 2008?" /SD IDYES IDNO ExitVC08If
		nsExec::ExecToStack `"${CUSTOM_PROGRAMDIRECTORY}\${CUSTOM_MSVCREDIST_08_x86}" /q /norestart`
		Pop $R9
		${DebugMsg} "nsExec return value for ${CUSTOM_MSVCREDIST_08_x86}: $R9"

		;=== remember the uninstall string for when we are done
		ReadRegStr $CUSTOM_MSVCREDIST_08_x86_UNINSTALL HKLM "SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{FF66E9F6-83E7-3A3E-AF14-8DE9A809A6A4}" "UninstallString"
		ExitVC08If:
	${EndIf}

	;Check for MS-Visual C++ Redist
	;HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{196BB40D-1578-3D01-B289-BEFC77A11A1E}\UninstallString: "MsiExec.exe /X{196BB40D-1578-3D01-B289-BEFC77A11A1E}"
	;Microsoft Visual C++ 2010 x86 Redistributable - 10.0.30319
 
	ClearErrors
	ReadRegStr $CUSTOM_MSVCREDIST_10_x86_UNINSTALL HKLM "SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{196BB40D-1578-3D01-B289-BEFC77A11A1E}" "UninstallString"
	${IfNot} ${Errors}
		StrCpy	$CUSTOM_MSVCREDIST_10_x86_UNINSTALL ""
	${Else}
		MessageBox MB_YESNO|MB_ICONQUESTION "Tribler needs Microsoft Visual C++ 2010 x86 Redistributable to run.\nIt will be uninstalled when you exit Tribler.\n\nDo you want to install MS VC++?" /SD IDYES IDNO ExitVC10If
		nsExec::ExecToStack `"${CUSTOM_PROGRAMDIRECTORY}\${CUSTOM_MSVCREDIST_10_x86}" /q /norestart`
		Pop $R9
		${DebugMsg} "nsExec return value for ${CUSTOM_MSVCREDIST_10_x86}: $R9"

		;=== remember the uninstall string for when we are done
		ReadRegStr $CUSTOM_MSVCREDIST_10_x86_UNINSTALL HKLM "SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{196BB40D-1578-3D01-B289-BEFC77A11A1E}" "UninstallString"
		ExitVC10If:
	${EndIf}
!macroend


${SegmentPostPrimary}
	StrCmp $CUSTOM_MSVCREDIST_08_x86_UNINSTALL "" +4 ;=== if we installed it, uninstall it
	nsExec::ExecToStack /timeout=10000 `"${CUSTOM_PROGRAMDIRECTORY}\${CUSTOM_MSVCREDIST_08_x86}" /q /uninstall /norestart` ;ExecWait $CUSTOM_MSVCREDIST_10_x86_UNINSTALL
	Pop $R9
	${DebugMsg} "nsExec return value for ${CUSTOM_MSVCREDIST_08_x86}: $R9"

	StrCmp $CUSTOM_MSVCREDIST_10_x86_UNINSTALL "" +4 ;=== if we installed it, uninstall it
	nsExec::ExecToStack /timeout=10000 `"${CUSTOM_PROGRAMDIRECTORY}\${CUSTOM_MSVCREDIST_10_x86}" /q /uninstall /norestart` ;ExecWait $CUSTOM_MSVCREDIST_10_x86_UNINSTALL
	Pop $R9
	${DebugMsg} "nsExec return value for ${CUSTOM_MSVCREDIST_10_x86}: $R9"
!macroend

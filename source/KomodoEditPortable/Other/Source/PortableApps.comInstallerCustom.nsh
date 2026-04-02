/*
From PortableApps.com Format™ 3.0 (2014-10-10)
Custom Code may be included with your installer by including a file called PortableApps.comInstallerCustom.nsh within the Other\Source directory. This file is coded in NSIS and can include 3 macros: CustomCodePreInstall (which is run before installation), CustomCodePostInstall (which is run after installation) and CustomCodeOptionalCleanup (which is run at the beginning of installation if the optional section of an installer is not selected, intended for use in app upgrades when the existing app may have had the optional section included). In addition to the standard NSIS functions, the following NSIS features are available: ConfigRead, ConfigReadS, ConfigWrite, ConfigWriteS, GetParent, GetRoot, VersionCompare and the LogicLib features of NSIS. Please ensure that the file is Unicode encoded (not ANSI/DOS).
*/

!define CUSTOM_APPINFOINI '$INSTDIR\App\AppInfo\appinfo.ini'
!define CUSTOM_DATAKOEDDIR '$INSTDIR\Data\KomodoEdit'
!define CUSTOM_INSTDEBUGINI '$INSTDIR\Data\CUSTOM_INSTDEBUGINI.ini' ; ini file to store debug log...
!define CUSTOM_LAUNCHERINI '$INSTDIR\App\AppInfo\Launcher\KomodoEditPortable.ini'

Var CUSTOM_PREVVER ; store two digits of previous version, eg. 10.2.0.17657 -> 10.2
Var CUSTOM_CURVER ; store two digits of current version

; === http://nsis.sourceforge.net/Validation_Function

!define Validate "!insertmacro Validate"
!macro Validate ResultVar String CharacterSet
	Push "${String}"
	Push "${CharacterSet}"
	Call ValidateInternal
	Pop "${ResultVar}"
!macroend

!define ALPHA "abcdefghijklmnopqrstuvwxyz "
!define NUMERIC "1234567890"
!define SPECIAL "~!@#$%^&*()_+|`\=-}{$\":?><][';/.," # workaround for syntax highlighting - '
 
;Push "value to check"
;Push "comparisonlist"
Function ValidateInternal 
  Push $0
  Push $1
  Push $2
  Push $3 ;value length
  Push $4 ;count 1
  Push $5 ;tmp var 1
  Push $6 ;list length
  Push $7 ;count 2
  Push $8 ;tmp var 2
  Exch 9
  Pop $1 ;list
  Exch 9
  Pop $2 ;value
  StrCpy $0 1
  StrLen $3 $2
  StrLen $6 $1
  StrCpy $4 0
  lbl_loop:
    StrCpy $5 $2 1 $4
    StrCpy $7 0
    lbl_loop2:
      StrCpy $8 $1 1 $7
      StrCmp $5 $8 lbl_loop_next 0
      IntOp $7 $7 + 1
      IntCmp $7 $6 lbl_loop2 lbl_loop2 lbl_error
  lbl_loop_next:
  IntOp $4 $4 + 1
  IntCmp $4 $3 lbl_loop lbl_loop lbl_done
  lbl_error:
  StrCpy $0 0
  lbl_done:
  Pop $6
  Pop $5
  Pop $4
  Pop $3
  Pop $2
  Pop $1
  Exch 2
  Pop $7
  Pop $8
  Exch $0
FunctionEnd
; ===end of http://nsis.sourceforge.net/Validation_Function

!macro CustomCodePreInstall
	; update from previous version
	ReadINIStr $0 '${CUSTOM_APPINFOINI}' Version PackageVersion
	${WordFind} "$0" "." "+2{" $CUSTOM_PREVVER
		WriteINIStr '${CUSTOM_INSTDEBUGINI}' 'UpdateDebug' 'CUSTOM_PREVVER' '$CUSTOM_PREVVER'
!macroend

!macro CustomCodePostInstall
	; extract included packages in app\docs.komodoide.com.7z to app\docs.komodoide.com folder, then delete app\docs.komodoide.com.7z
	nsExec::ExecToStack `"$INSTDIR\App\7z.exe" x -r "$INSTDIR\App\docs.komodoide.com.7z" -o"$INSTDIR\App" * -aoa -y`
	Delete "$INSTDIR\App\7z.exe"
	Delete "$INSTDIR\App\7z.dll"
	Delete "$INSTDIR\App\docs.komodoide.com.7z"
	
	; update from previous version
	ReadINIStr $0 '${CUSTOM_APPINFOINI}' Version PackageVersion
	${WordFind} "$0" "." "+2{" $CUSTOM_CURVER
		WriteINIStr '${CUSTOM_INSTDEBUGINI}' 'UpdateDebug' 'CUSTOM_CURVER' '$CUSTOM_CURVER'
	${VersionCompare} "$CUSTOM_PREVVER" "$CUSTOM_CURVER" $1 ; 0=equal, 1=CUSTOM_PREVVER is newer, 2=CUSTOM_CURVER is newer
		WriteINIStr '${CUSTOM_INSTDEBUGINI}' 'UpdateDebug' 'Prev vs Cur result' '$1'
	${If} $1 == '2' ; CUSTOM_CURVER newer and not equal to CUSTOM_PREVVER
		; upgrade data folder to newer version
		Rename '${CUSTOM_DATAKOEDDIR}\$CUSTOM_PREVVER' '${CUSTOM_DATAKOEDDIR}\$CUSTOM_CURVER'
		; upgrade version in launcher INI file
		WriteINIStr '${CUSTOM_LAUNCHERINI}' Environment KOMODOEDITVER '$CUSTOM_CURVER'
	${EndIf}
	
	; remove any other older folders of older versions...
	StrCpy $R0 1 ; initialize counter
	FindFirst $0 $1 "${CUSTOM_DATAKOEDDIR}\*"
		loop:
			StrCmp $1 "" done
			${If} ${FileExists} "${CUSTOM_DATAKOEDDIR}\$1\*"
					WriteINIStr '${CUSTOM_INSTDEBUGINI}' 'UpdateDebug' 'Found subdir $R0' '${CUSTOM_DATAKOEDDIR}\$1'
				StrCpy $2 $1 1 ; copy sample first char. of subdir name to $2
				${Validate} $R9 '$2' ${NUMERIC}
				${If} $R9 = 1 ; 1: numeric, 0: not numeric--alphabet, special chars. incl. parent dir. ".." and current dir "."
					${VersionCompare} "$1" "$CUSTOM_CURVER" $2
					${If} $2 == '2' ;=== current version is newer; or found subdir. is older
						RMDir /r '${CUSTOM_DATAKOEDDIR}\$1' ;=== remove found older subdir.
							WriteINIStr '${CUSTOM_INSTDEBUGINI}' 'UpdateDebug' 'Deleted subdir $R0' '${CUSTOM_DATAKOEDDIR}\$1'
					${EndIf}
				${EndIf}
			${EndIf}
			FindNext $0 $1
			IntOp $R0 $R0 + 1
			Goto loop
		done:
	FindClose $0
!macroend

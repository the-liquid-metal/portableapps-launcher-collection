${SegmentFile}

	!addincludedir `${PACKAGE}\Other\Source\Include`
	!include MoveFiles.nsh

	Var DownloadDirectory
	Var InstallerFilename
	Var PackageVersion
	Var DisplayVersion

	Function "GetFilename"
		StrCpy $R0 $R7
	FunctionEnd

${SegmentInit}

	${ReadUserConfig} $DownloadDirectory DownloadDirectory
	${IfNot} $DownloadDirectory == ""
		${GetRoot} "$EXEDIR" $1
		StrCpy $DownloadDirectory "$1\$DownloadDirectory"
	${Else}
		StrCpy $DownloadDirectory "$EXEDIR"
	${EndIf}

	${If} ${FileExists} "$DownloadDirectory\mp3tagv*setup.exe"
		${Locate} "$DownloadDirectory" "/M=mp3tagv*setup.exe /L=F /G=0" "GetFilename"
		StrCpy $InstallerFilename "$R0"
		${GetFileVersion} "$DownloadDirectory\$InstallerFilename" $0
		StrCpy $PackageVersion $0
		StrCpy $1 "$0" "" 5
		StrCpy $2 "$0" 4
		${If} $1 = "0.0"
			StrCpy $DisplayVersion "$2"
		${ElseIf} $1 = "1.0"
			StrCpy $DisplayVersion "$2a"
		${ElseIf} $1 = "2.0"
			StrCpy $DisplayVersion "$2b"
		${EndIf}

		${If} ${Cmd} ${|} MessageBox MB_YESNO|MB_SETFOREGROUND|MB_ICONQUESTION \
			"Would you like to install Mp3tag $DisplayVersion?" IDYES ${|}

			nsExec::Exec `"$EXEDIR\App\bin\7z.exe" x "-o$EXEDIR\App\Mp3tag" "$DownloadDirectory\$InstallerFilename" -aoa -y`

			RMDir /r "$EXEDIR\App\Mp3tag\$$PLUGINSDIR"
			Delete "$EXEDIR\App\Mp3tag\$$R0"
			Delete "$EXEDIR\App\Mp3tag\Mp3tagShell32.dll"
			Delete "$EXEDIR\App\Mp3tag\Mp3tagShell64.dll"
			Delete "$EXEDIR\App\Mp3tag\Mp3tagUninstall.exe.nsis"

			RMDir /r "$EXEDIR\App\DefaultData\data"
			RMDir /r "$EXEDIR\App\DefaultData\export"
			CreateDirectory "$EXEDIR\App\DefaultData\data"
			CreateDirectory "$EXEDIR\App\DefaultData\export"

			CopyFiles /SILENT "$EXEDIR\App\Mp3tag\data\*.*" "$EXEDIR\App\DefaultData\data"
			CopyFiles /SILENT "$EXEDIR\App\Mp3tag\export\*.*" "$EXEDIR\App\DefaultData\export"

			${If} ${FileExists} "$EXEDIR\Data\settings"
				${MoveFiles} FORCE "*" "$EXEDIR\App\Mp3tag\data\actions" "$EXEDIR\Data\data\actions"
				${MoveFiles} FORCE "*" "$EXEDIR\App\Mp3tag\data\sources" "$EXEDIR\Data\data\sources"
				${MoveFiles} FORCE "*" "$EXEDIR\App\Mp3tag\export" "$EXEDIR\Data\export"
			${EndIf}
			RMDir /r "$EXEDIR\App\Mp3tag\data"
			RMDir /r "$EXEDIR\App\Mp3tag\export"

			WriteINIStr "$EXEDIR\App\AppInfo\appinfo.ini" "Version" "PackageVersion" "$PackageVersion"
			WriteINIStr "$EXEDIR\App\AppInfo\appinfo.ini" "Version" "DisplayVersion" "$DisplayVersion Dev Test 2"
		${EndIf}
	${EndIf}

!macroend

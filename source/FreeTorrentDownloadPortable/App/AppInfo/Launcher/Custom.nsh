${SegmentFile}

${SegmentPostPrimary}
	;copy $DOCUMENTS\FreeTorrentDownload
	CopyFiles /SILENT '$DOCUMENTS\FreeTorrentDownload\*.*' '$DataDirectory\FreeTorrentDownload_Docs'
	
	;check for local Free Torrent Download installation
	;HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Free Torrent Download_is1\UninstallString: "C:\Program Files\Common Files\DVDVideoSoft\lib\Uninstall.exe /app FreeTorrentDownload"
	${IfNot} ${RegistryKeyExists} 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Free Torrent Download_is1'
		;remove $DOCUMENTS\FreeTorrentDownload, since PortableApps.com Launcher can't detect this
		RMDir /r '$DOCUMENTS\FreeTorrentDownload'
	${EndIf}

	;"FreeTorrentDownload.exe" /minimized
	ClearErrors
	ReadRegStr $0 HKCU SOFTWARE\Microsoft\Windows\CurrentVersion\Run "FreeTorrentDownload"
	${IfNot} ${Errors}
		${DebugMsg} "Overwrite, FTD start-up run."
		WriteRegStr HKCU SOFTWARE\Microsoft\Windows\CurrentVersion\run "FreeTorrentDownload" '"$EXEDIR\${AppID}.exe" /minimized'
	${EndIf}
!macroend

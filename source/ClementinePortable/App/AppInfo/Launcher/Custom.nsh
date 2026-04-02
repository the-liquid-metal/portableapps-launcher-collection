${SegmentFile}

!define CUSTOM_PLAYLISTSDIR '$DataDirectory\Playlists'

${SegmentPrePrimary}
	; update playlists paths, if all music and playlists stored in Data dir
	FindFirst $0 $1 "${CUSTOM_PLAYLISTSDIR}\*.*"
		loop:
			StrCmp $1 "" done
				ExpandEnvStrings $2 '%PAL:LastDrive%%PAL:LastPackagePartialDir:ForwardSlash%/'
				ExpandEnvStrings $3 '%PAL:Drive%%PAL:PackagePartialDir:ForwardSlash%/'
				${ReplaceInFile} $1 $2 $3
				
				ExpandEnvStrings $2 '%PAL:LastPortableAppsBaseDir:ForwardSlash%/'
				ExpandEnvStrings $3 '%PAL:PortableAppsBaseDir:ForwardSlash%/'
				${ReplaceInFile} $1 $2 $3
								
				ExpandEnvStrings $2 '%PAL:LastDrive%/'
				ExpandEnvStrings $3 '%PAL:Drive%/'
				${ReplaceInFile} $1 $2 $3
			FindNext $0 $1
			Goto loop
		done:
	FindClose $0
!macroend

${SegmentPostPrimary}
    ; Cleanup...
	ExpandEnvStrings $0 '%PAL:Drive%'
	RMDir /r '$0\data'
	RMDir /r '$DataDirectory\Clementine\cache'
!macroend

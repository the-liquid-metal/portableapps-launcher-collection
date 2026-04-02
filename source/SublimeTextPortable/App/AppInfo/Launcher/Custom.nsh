${SegmentFile}

${SegmentPrePrimary}
	${If} $Bits = 32
		System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("SUBLIMETEXTAPPDIR", "$AppDirectory\SublimeText").r0'
	${Else}
		System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("SUBLIMETEXTAPPDIR", "$AppDirectory\SublimeText64").r0'
	${EndIf}
!macroend

${SegmentPostPrimary}
	; cleanup Backup folder...
	RMDir /r '$DataDirectory\Sublime Text\Backup'
!macroend

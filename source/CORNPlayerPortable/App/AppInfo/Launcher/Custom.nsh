${SegmentFile}

${SegmentPre}
	${If} $Bits = 32
		System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("CORNPLAYERAPPDATADIR", "$APPDATA\CORNPlayerW.x86").r0'
		; System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("CORNPLAYERAPPDIR", "$AppDirectory\CORNPlayer").r0'
	${Else}
		System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("CORNPLAYERAPPDATADIR", "$APPDATA\CORNPlayerW.x64").r0'
		; System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("CORNPLAYERAPPDIR", "$AppDirectory\CORNPlayer64").r0'
	${EndIf}
!macroend

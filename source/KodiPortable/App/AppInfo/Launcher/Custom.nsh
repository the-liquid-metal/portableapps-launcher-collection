${SegmentFile}

${SegmentPre}
	; Setup alternating (32bit/64bit) working directory env. variable
	${If} $Bits = 32
		System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("KODIAPPDIR", "$AppDirectory\Kodi").r0'
	${Else}
		System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("KODIAPPDIR", "$AppDirectory\Kodi64").r0'
	${EndIf}
!macroend

${SegmentFile}

${SegmentPrePrimary}
	;Create environment var. for App\RapidTyping or App\RapidTyping64
	${If} $Bits = 32
		System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("RAPIDTPAPPDIR", "$AppDirectory\RapidTyping").r0'
	${Else}
		System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("RAPIDTPAPPDIR", "$AppDirectory\RapidTyping64").r0'
	${EndIf}
!macroend

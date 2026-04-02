${SegmentFile}

${SegmentPrePrimary}
	;Create environment var. for App\Tixati or App\Tixati64
	${If} $Bits = 32
		System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("TIXATIAPPDIR", "$AppDirectory\Tixati").r0'
	${Else}
		System::Call 'Kernel32::SetEnvironmentVariable(t, t) i("TIXATIAPPDIR", "$AppDirectory\Tixati64").r0'
	${EndIf}
!macroend

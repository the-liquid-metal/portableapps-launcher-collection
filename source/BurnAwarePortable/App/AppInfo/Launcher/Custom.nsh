${SegmentFile}

${SegmentPrePrimary}
	ClearErrors
	ReadEnvStr $R9 'PAL:LanguageCustom'
	${If} $R9 != English
		IfFileExists "$AppDirectory\BurnAwareFree\$R9.lng" +4 0
			Delete "$AppDirectory\BurnAwareFree\*.lng" ; Delete any previous lang, if any.
			CopyFiles /silent "$AppDirectory\BurnAwareFree\lang\$R9.lng" "$AppDirectory\BurnAwareFree"
			${DebugMsg} "$R9.lng copied..."
	${Endif}
!macroend

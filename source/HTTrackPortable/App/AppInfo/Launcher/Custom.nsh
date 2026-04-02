${SegmentFile}

${SegmentPre}
	; WinXP or older can only use the 32 bit version
	${If} ${AtMostWinXP}
		${If} $Bits = 64
			Rename '$AppDirectory\64-bit' '$AppDirectory\64-bit-BackupBy${AppID}'
			Rename '$AppDirectory\32-bit' '$AppDirectory\64-bit'
		${EndIf}
	${EndIf}
!macroend

${SegmentPostPrimary}
	; WinXP or older can only use the 32 bit version
	${If} ${AtMostWinXP}
		${If} $Bits = 64
			Rename '$AppDirectory\64-bit' '$AppDirectory\32-bit'
			Rename '$AppDirectory\64-bit-BackupBy${AppID}' '$AppDirectory\64-bit'
		${EndIf}
	${EndIf}
!macroend

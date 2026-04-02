${SegmentFile}

!addplugindir '${PACKAGE}\App\AppInfo\Launcher\CUSTOM_PLUGIN'

!define CUSTOM_APCONFIGFILE '$DataDirectory\ActivePresenter\ActivePresenter.apconfig'

 ${SegmentPrePrimary}
	nsJSON::Set /file '${CUSTOM_APCONFIGFILE}'
	; set default values
	nsJSON::Set `general.checkforupdate` /value `"false"`
	nsJSON::Set `updates.auto` /value `"false"`
	nsJSON::Set `updates.lastcheck` /value `"9999999999"`
	nsJSON::Serialize /format /file '${CUSTOM_APCONFIGFILE}'
!macroend

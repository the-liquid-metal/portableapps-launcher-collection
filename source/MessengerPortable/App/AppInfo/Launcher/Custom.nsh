${SegmentFile}

!addplugindir '${PACKAGE}\App\AppInfo\Launcher\CUSTOM_PLUGIN'

!define CUSTOM_DATAMESSENGERDIR '$DataDirectory\Messenger'

 ${SegmentPrePrimary}
	nsJSON::Set /file '${CUSTOM_DATAMESSENGERDIR}\prefs.json'
	nsJSON::Set `updates-auto-check` /value `false`
	nsJSON::Serialize /format /file '${CUSTOM_DATAMESSENGERDIR}\prefs.json'
!macroend

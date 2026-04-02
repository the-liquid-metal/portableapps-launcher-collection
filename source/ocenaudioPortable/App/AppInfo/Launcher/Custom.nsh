${SegmentFile}

!addincludedir '${PACKAGE}\App\AppInfo\Launcher\CUSTOM_INCLUDE'

!include CustomSQLiteMacros.nsh

${SegmentPre}
	; setup alternating (32bit/64bit) ocenaudio app dir. env. variable
	${SetEnvironmentVariablesPath} PAL:CUSTOM_OCENAUDIR '$AppDirectory\ocenaudio$Bits'
	
	; Win XP/Vista can only use the 32 bit version
	${If} $Bits = 64
		${If} ${IsWinXP}
		${OrIf} ${IsWinVista}
			${ReadLauncherConfig} $ProgramExecutable Launch ProgramExecutable
			${SetEnvironmentVariablesPath} PAL:CUSTOM_OCENAUDIR '$AppDirectory\ocenaudio32'
		${EndIf}
	${EndIf}
!macroend

${SegmentPrePrimary}
	# set default values
	# send dotted name or spaces with additional '' to macro -- except dumpfile or sqlfile since they're already quoted in macro
	${CustomSqliteSetSpecificRow} '$DataDirectory\ocenaudio\ocenaudio.settings' 'libbase_settings' 'value' 0 'key' "'br.com.ocenaudio.application.checkversion.30604'"

	# for a new installation
	${IfNot} ${FileExists} '$DataDirectory\ocenaudio\ocenaudio.config'
		# set initial value 'Data\Plugins\vst'
		StrCpy $0 '$DataDirectory\Plugins\vst'
		${CustomSqliteSetSpecificRow} '$DataDirectory\ocenaudio\ocenaudio.settings' 'libbase_settings' 'value' "'$0'" 'key' "'br.com.ocenaudio.fx.vsthost.systemsearchpath'"
		# set initial value 'Data\Audio'
		StrCpy $0 '$DataDirectory\Audio'
		${WordReplace} $0 "\" "/" "+" $1
		${CustomSqliteSetSpecificRow} '$DataDirectory\ocenaudio\ocenaudio.settings' 'libbase_settings' 'value' "'$1'" 'key' "'libqtocen.currentdirectory'"
		# set initial value 'Data\Audio'
		StrCpy $0 '$DataDirectory\Audio'
		${WordReplace} $0 "\" "/" "+" $1
		${CustomSqliteSetSpecificRow} '$DataDirectory\ocenaudio\ocenaudio.settings' 'libbase_settings' 'value' "'$1'" 'key' "'libqtocen.savefiledialog.savedir'"
	${EndIf}
!macroend

${SegmentPreExec}
	ExpandEnvStrings $3 '%PAL:CUSTOM_OCENAUDIR%\settings'
	${If} ${FileExists} '$DataDirectory\settings\CustomOcenaudioSettings.ini'
		# commit FileWrite modifications to ocenaudio.settings sqlite file
		# to libbase_settings table:
		# libqtocen.currentdirectory
		${CustomSqliteUpdateSpecificRow} '$3\ocenaudio.settings' 'libbase_settings' 'value' 'key' "'libqtocen.currentdirectory'" '$DataDirectory\settings\CustomOcenaudioSettings.ini'
		# libqtocen.savefiledialog.savedir
		${CustomSqliteUpdateSpecificRow} '$3\ocenaudio.settings' 'libbase_settings' 'value' 'key' "'libqtocen.savefiledialog.savedir'" '$DataDirectory\settings\CustomOcenaudioSettings.ini'
		# libqtocen.savefiledialog.savedir
		${CustomSqliteUpdateSpecificRow} '$3\ocenaudio.settings' 'libbase_settings' 'value' 'key' "'br.com.ocenaudio.fx.vsthost.systemsearchpath'" '$DataDirectory\settings\CustomOcenaudioSettings.ini'

		# commit FileWrite modifications to ocenaudio.history sqlite file
		# to libocen_ocendb_catalog_v2 table
		${CustomSqliteUpdateRows} '$3\ocenaudio.history' 'libocen_ocendb_catalog_v2' 'filename' '_rowid_' '$DataDirectory\settings\CustomOcenaudioSettings.ini'
		# to libocen_ocendb_recent_files table
		${CustomSqliteUpdateRows} '$3\ocenaudio.history' 'libocen_ocendb_recent_files' 'filename' '_rowid_' '$DataDirectory\settings\CustomOcenaudioSettings.ini'
		# to libocen_ocendb_recent2_files table
		${CustomSqliteUpdateRows} '$3\ocenaudio.history' 'libocen_ocendb_recent2_files' 'filename' '_rowid_' '$DataDirectory\settings\CustomOcenaudioSettings.ini'
	${EndIf}
	; the .ini file grows with blank lines with successive writings, we delete it so next write will be on blank space
	Delete '$DataDirectory\settings\CustomOcenaudioSettings.ini'
!macroend

${SegmentPostPrimary}
	# extract values from libbase_settings table in ocenaudio.settings sqlite file to CustomOcenaudioSettings.ini for FileWrite
	# libqtocen.currentdirectory
	${CustomSqliteDumpSpecificRow} '$DataDirectory\ocenaudio\ocenaudio.settings' 'libbase_settings' 'value' 'key' "'libqtocen.currentdirectory'" '$DataDirectory\settings\CustomOcenaudioSettings.ini'
	# libqtocen.savefiledialog.savedir
	${CustomSqliteDumpSpecificRow} '$DataDirectory\ocenaudio\ocenaudio.settings' 'libbase_settings' 'value' 'key' "'libqtocen.savefiledialog.savedir'" '$DataDirectory\settings\CustomOcenaudioSettings.ini'
	# br.com.ocenaudio.fx.vsthost.systemsearchpath
	${CustomSqliteDumpSpecificRow} '$DataDirectory\ocenaudio\ocenaudio.settings' 'libbase_settings' 'value' 'key' "'br.com.ocenaudio.fx.vsthost.systemsearchpath'" '$DataDirectory\settings\CustomOcenaudioSettings.ini'

	# extract values from ocenaudio.history sqlite file to CustomOcenaudioSettings.ini for FileWrite
	# from libocen_ocendb_catalog_v2 table
	${CustomSqliteDumpRows} '$DataDirectory\ocenaudio\ocenaudio.history' 'libocen_ocendb_catalog_v2' 'filename' '_rowid_' '$DataDirectory\settings\CustomOcenaudioSettings.ini'
	# from libocen_ocendb_recent_files table
	${CustomSqliteDumpRows} '$DataDirectory\ocenaudio\ocenaudio.history' 'libocen_ocendb_recent_files' 'filename' '_rowid_' '$DataDirectory\settings\CustomOcenaudioSettings.ini'
	# from libocen_ocendb_recent2_files table
	${CustomSqliteDumpRows} '$DataDirectory\ocenaudio\ocenaudio.history' 'libocen_ocendb_recent2_files' 'filename' '_rowid_' '$DataDirectory\settings\CustomOcenaudioSettings.ini'
!macroend

!macro CustomCodePreInstall

		${If} ${FileExists} "$INSTDIR\App\AppInfo\appinfo.ini"

			ReadINIStr $0 "$INSTDIR\App\AppInfo\appinfo.ini" "Version" "PackageVersion"
			${VersionCompare} $0 "1.0.6.0" $1
			${If} $1 == 2 ; upgrading from version before 1.0.6.0
			${AndIf} ${FileExists} "$INSTDIR\Data\settings\wavosaur.cfg"
				Rename "$INSTDIR\Data\settings" "$INSTDIR\Data\wavosaur"
				CreateDirectory "$INSTDIR\Data\settings"
				Rename "$INSTDIR\Data\wavosaur\WavosaurPortableSettings.ini" "$INSTDIR\Data\settings\WavosaurPortableSettings.ini"
				ReadINIStr $0 "$INSTDIR\Data\settings\WavosaurPortableSettings.ini" "WavosaurPortableSettings" "LastPath"
				${IfNot} $0 == ""
					WriteINIStr "$INSTDIR\Data\settings\WavosaurPortableSettings.ini" "WavosaurPortableSettings" "LastDirectory" "\$0"
					DeleteINIStr "$INSTDIR\Data\settings\WavosaurPortableSettings.ini" "WavosaurPortableSettings" "LastPath"
				${EndIf}
			${EndIf}

			ReadINIStr $0 "$INSTDIR\App\AppInfo\appinfo.ini" "Version" "PackageVersion"
			${VersionCompare} $0 "1.0.9.0" $1
			${If} $1 == 2 ; upgrading from version before 1.0.9.0
			${AndIf} ${FileExists} "$INSTDIR\Data\wavosaur\wavosaur.cfg"
				FileOpen $0 "$INSTDIR\Data\wavosaur\wavosaur.cfg" a
				FileSeek $0 0 END
				FileWrite $0 "$\r[General]$\r[MidiInCommand]"
				FileClose $0
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "AutoCheckForUpdate" "0"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "1" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "2" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "3" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "4" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "5" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "6" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "7" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "8" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "9" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "10" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "11" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "12" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "13" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "14" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "15" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "16" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "17" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "18" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "19" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "20" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "21" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "22" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "23" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "24" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "25" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "26" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "27" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "28" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "29" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "30" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "31" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "32" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "33" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "34" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "35" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "36" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "37" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "38" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "39" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "40" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "41" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "42" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "43" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "44" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "45" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "46" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "47" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "48" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "49" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "50" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "51" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "52" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "53" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "54" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "55" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "56" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "57" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "58" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "59" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "60" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "61" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "62" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "63" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "64" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "65" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "66" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "67" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "68" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "69" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "70" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "71" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "72" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "73" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "74" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "75" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "76" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "77" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "78" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "79" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "80" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "81" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "82" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "83" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "84" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "General" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "85" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "86" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "87" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "88" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "89" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "90" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "91" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "92" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "93" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "94" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "95" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "96" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "97" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "98" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "99" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "100" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "101" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "102" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "103" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "104" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "105" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "106" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "107" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "108" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "109" $0
				${LineRead} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "110" $1
				${TrimNewLines} "$0" $0
				${TrimNewLines} "$1" $1
				WriteINIStr "$INSTDIR\Data\wavosaur\wavosaur.cfg" "MidiInCommand" "$0" "$1"
				${LineFind} "$INSTDIR\Data\wavosaur\wavosaur.cfg" "" "1:111" "DeleteLines"
			${EndIf}

		${EndIf}

!macroend

Function DeleteLines
	StrCpy $0 SkipWrite
	Push $0
FunctionEnd

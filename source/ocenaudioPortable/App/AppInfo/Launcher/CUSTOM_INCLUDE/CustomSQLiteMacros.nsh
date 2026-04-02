; Copyright 2019 thumbapps.org

; Website: https://thumbapps.org

; This software is OSI Certified Open Source Software.
; OSI Certified is a certification mark of the Open Source Initiative.

; This program is free software; you can redistribute it and/or
; modify it under the terms of the GNU General Public License
; as published by the Free Software Foundation; either version 2
; of the License, or (at your option) any later version.

; This program is distributed in the hope that it will be useful,
; but WITHOUT ANY WARRANTY; without even the implied warranty of
; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
; GNU General Public License for more details.

; You should have received a copy of the GNU General Public License
; along with this program; if not, write to the Free Software
; Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301, USA.

; assumed we have 'App\bin\sqlite3.exe'
; if the content has dot or space make sure to add '' in the macro, 
; eg. SET ${column} = '$0' in CustomSqliteUpdateSpecificRow 
; or SET ${column} = '$1' in CustomSqliteUpdateRows


; ===single value macros -- the value extracted/updated is in the row under the 'column' parameter
; rowcolumn		column
; --------------------------
; ...			...
; ...			...
; rowname		<the value>

!macro CustomSqliteDumpSpecificRow sqlfile table column rowcolumn rowname dumpfile
	nsExec::ExecToStack /TIMEOUT=1000 `"$AppDirectory\bin\sqlite3.exe" "${sqlfile}" "SELECT ${column} FROM ${table} WHERE ${rowcolumn} = ${rowname};"`
		Pop $R9 # return value/error/timeout
		Pop $R8 # printed text, up to ${NSIS_MAX_STRLEN}
	WriteINIStr '${dumpfile}' ${table} ${rowname} $R8
!macroend
!define CustomSqliteDumpSpecificRow '!insertmacro CustomSqliteDumpSpecificRow'

!macro CustomSqliteUpdateSpecificRow sqlfile table column rowcolumn rowname dumpfile
	ReadINIStr $0 '${dumpfile}' ${table} ${rowname}
	nsExec::Exec `"$AppDirectory\bin\sqlite3.exe" "${sqlfile}" "UPDATE ${table} SET ${column} = '$0' WHERE ${rowcolumn} = ${rowname};"`
!macroend
!define CustomSqliteUpdateSpecificRow '!insertmacro CustomSqliteUpdateSpecificRow'

!macro CustomSqliteSetSpecificRow sqlfile table column target rowcolumn rowname
	nsExec::Exec `"$AppDirectory\bin\sqlite3.exe" "${sqlfile}" "UPDATE ${table} SET ${column} = ${target} WHERE ${rowcolumn} = ${rowname};"`
!macroend
!define CustomSqliteSetSpecificRow '!insertmacro CustomSqliteSetSpecificRow'
; end of single value macros



; ===multiple values macros
; row				column
; ------------------------------
; row1				<the value1>
; row2				<the value2>
; and so on...		and so on...

!macro CustomSqliteDumpRows sqlfile table column row dumpfile
	StrCpy $0 1
	${Do}
		ClearErrors
		nsExec::ExecToStack /TIMEOUT=1000 `"$AppDirectory\bin\sqlite3.exe" "${sqlfile}" "SELECT ${column} FROM ${table} WHERE ${row} = $0;"`
		Pop $R9 # return value/error/timeout
		Pop $R8 # printed text, up to ${NSIS_MAX_STRLEN}
		${If} $R8 == '' ; empty
			${ExitDo}
		${EndIf}
		WriteINIStr '${dumpfile}' ${table} $0 $R8
		IntOp $0 $0 + 1
	${Loop}
!macroend
!define CustomSqliteDumpRows '!insertmacro CustomSqliteDumpRows'

!macro CustomSqliteUpdateRows sqlfile table column row dumpfile
	StrCpy $0 1
	${Do}
		ClearErrors
		ReadINIStr $1 '${dumpfile}' ${table} $0
		${If} ${Errors} ; end of .ini section
			${ExitDo}
		${EndIf}
		nsExec::Exec `"$AppDirectory\bin\sqlite3.exe" "${sqlfile}" "UPDATE ${table} SET ${column} = '$1' WHERE ${row} = $0;"`
		IntOp $0 $0 + 1
	${Loop}
!macroend
!define CustomSqliteUpdateRows '!insertmacro CustomSqliteUpdateRows'
; end of multiple values macros

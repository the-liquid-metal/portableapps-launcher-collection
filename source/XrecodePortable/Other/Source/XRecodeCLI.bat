@echo off

REM *****************************************************************************************************
REM Detect OS bit-ness on running system.  Assumes 32-bit if 64-bit components do not exist.
REM Windows bitness not hardware/system bitness, since 32 bit Windows can run on x64 hardware
REM source: bphlpt http://ryanvm.net/forum/viewtopic.php?t=9672
REM vmanda: if someone manually created the SysWOW64 folder, checking for the presence of cmd.exe
REM into this folder, add one more checkpoint to the script, minimizing the chance of mistakes.
REM *****************************************************************************************************

SET "CUSTOM_BITS=64"

IF NOT EXIST "%SYSTEMROOT%\SysWOW64\cmd.exe" (
	IF NOT DEFINED PROCESSOR_ARCHITEW6432 SET "CUSTOM_BITS=32"
	)

IF "%CUSTOM_BITS%"=="64" (
	cd .\App\XRECODECLI64
	REM open empty command prompt in the folder
	%ComSpec%
	) 
	ELSE (
	cd .\App\XRECODECLI32
	%ComSpec%
	)

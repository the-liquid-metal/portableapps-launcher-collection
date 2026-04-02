${SegmentFile}

${SegmentPreExecPrimary}
    ${If} $Bits = 64
        IfFileExists $SYSDIR\vpncmd.exe.BackupBy$AppID 0 +3
        Delete $SYSDIR\vpncmd.exe
        Rename $SYSDIR\vpncmd.exe.BackupBy$AppID $SYSDIR\vpncmd.exe
        IfFileExists $SYSDIR\vpncmd.exe 0 +2
        Rename $SYSDIR\vpncmd.exe $SYSDIR\vpncmd.exe.BackupBy$AppID
        CopyFiles /SILENT '$AppDirectory\SoftEther VPN Client\win_ed\64-bit\vpncmd.exe' $SYSDIR
        ; === check if local service available ===
        ;${ValidateRegistryKey} 'HKLM\SYSTEM\CurrentControlSet\services\SEVPNCLIENT'
        ${If} ${RegistryKeyExists} HKLM\SYSTEM\CurrentControlSet\services\SEVPNCLIENT
            ${WriteRuntimeData} ExistServicelocal Servicelocal1 SEVPNCLIENT
        ${Else}
            ; === run service (install will autostart it) ===
            ExecWait `"$AppDirectory\SoftEther VPN Client\vpnclient_x64.exe" /install`
            ;ExecWait `"$AppDirectory\SoftEther VPN Client\vpnclient_x64.exe" /start`
        ${Endif}
    ${Else}
        IfFileExists $SYSDIR\vpncmd.exe.BackupBy$AppID 0 +3
        Delete $SYSDIR\vpncmd.exe
        Rename $SYSDIR\vpncmd.exe.BackupBy$AppID $SYSDIR\vpncmd.exe
        IfFileExists $SYSDIR\vpncmd.exe 0 +2
        Rename $SYSDIR\vpncmd.exe $SYSDIR\vpncmd.exe.BackupBy$AppID
        CopyFiles /SILENT '$AppDirectory\SoftEther VPN Client\win_ed\32-bit\vpncmd.exe' $SYSDIR
        ; === check if local service available ===
        ;${ValidateRegistryKey} 'HKLM\SYSTEM\CurrentControlSet\services\SEVPNCLIENT'
        ${If} ${RegistryKeyExists} HKLM\SYSTEM\CurrentControlSet\services\SEVPNCLIENT
            ${WriteRuntimeData} ExistServicelocal Servicelocal1 SEVPNCLIENT
        ${Else}
            ; === run service (install will autostart it) ===
            ExecWait `"$AppDirectory\SoftEther VPN Client\vpnclient.exe" /install`
            ;ExecWait `"$AppDirectory\SoftEther VPN Client\vpnclient.exe" /start`
        ${Endif}
    ${Endif}
!macroend

${SegmentPostPrimary}
    ${If} $Bits = 64
        ClearErrors
        ${ReadRuntimeData} $0 ExistServicelocal Servicelocal1
        ${If} ${Errors}
            ; === stop and uninstall service ===
            ExecWait `"$AppDirectory\SoftEther VPN Client\vpnclient_x64.exe" /stop`
            ExecWait `"$AppDirectory\SoftEther VPN Client\vpnclient_x64.exe" /uninstall`
        ${Endif}
        ; ==== remove vpncmd.exe from Windows\System32 ===
        Delete $SYSDIR\vpncmd.exe
        Rename $SYSDIR\vpncmd.exe.BackupBy$AppID $SYSDIR\vpncmd.exe
    ${Else}
        ClearErrors
        ${ReadRuntimeData} $0 ExistServicelocal Servicelocal1
        ${If} ${Errors}
            ; === stop and uninstall service ===
            ExecWait `"$AppDirectory\SoftEther VPN Client\vpnclient.exe" /stop`
            ExecWait `"$AppDirectory\SoftEther VPN Client\vpnclient.exe" /uninstall`
        ${Endif}
        ; ==== remove vpncmd.exe from Windows\System32 ===
        Delete $SYSDIR\vpncmd.exe
        Rename $SYSDIR\vpncmd.exe.BackupBy$AppID $SYSDIR\vpncmd.exe
    ${Endif}
!macroend

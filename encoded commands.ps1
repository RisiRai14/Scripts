Get-WinEvent -LogName "Microsoft-Windows-PowerShell/Operational" | Where-Object {
        $_.Message -match "EncodedCommand"
} 
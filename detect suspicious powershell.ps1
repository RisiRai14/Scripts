cls
Get-WinEvent -LogName "Microsoft-Windows-Powershell/Operational" | Where-Object {$_.Id -eq 4104} | select -Last 1 | ft -AutoSize -Wrap
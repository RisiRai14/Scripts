cls
Get-WinEvent -LogName "Microsoft-Windows-Windows Defender/Operational" | select TimeCreated, Id, Message -First 5 | ft -AutoSize -Wrap
cls
$date = Get-Date -Format "yyyyMMdd"
New-Item -ItemType Directory -Path "c:\logs" -Name "SystemLogs" -Force

Get-WinEvent -LogName System -MaxEvents 10 | Out-File "C:\logs\SystemLogs\System-Log-$date.txt" 
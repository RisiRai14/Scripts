$cmd = "Get-Service"
$bytes = [System.Text.Encoding]::Unicode.GetBytes($cmd)
$encoded = [Convert]::ToBase64String($bytes)
$encoded

#to execute this encoded data
powershell.exe -enc RwBlAHQALQBTAGUAcgB2AGkAYwBlAA==
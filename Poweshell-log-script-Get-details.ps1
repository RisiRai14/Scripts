#Eventlogs - the legacy way
Get-EventLog -LogName Security -Newest 2 | Format-Table -AutoSize -Wrap

#event logs - recommended way
Get-WinEvent -LogName Security -MaxEvents 2 | Format-Table -AutoSize -Wrap in

#to filter
Get-Command *winevent*

#take the help
Get-Help Get-WinEvent

#Detecting Powershell Activity
Get-WinEvent -LogName "Microsoft-Windows-Powershell/Operational" -MaxEvents 2 | ft -AutoSize -Wrap

#encoded command
Get-WinEvent -LogName "Microsoft-Windows-Powershell/Operational" | Where-Object {$_.Message -match "EncodedCommand"}

##### to create encoded command #####
# 1.to get command(s)
Get-Process

# 2.encode this command
$cmd = "Get-Process"
$bytes = [System.Text.Encoding]::Unicode.GetBytes($cmd)

# 3.to print the encoded data
$encoded 

# 4.to execute the encoded data
# powershell.exe -enc RwB1AHQALQBQAHIAbwBjAGUAcwBzAA==

# list defender logs
cls
Get-WinEvent -LogName "Microsoft-Windows-Windows Defender/Operational" | select TimeCreated, Id, Message -First 5 | ft -AutoSize -Wrap

# LIST Users information - administrator
Get-WinEvent -LogName security | Where-Object {$_.Message -match "administrator"}
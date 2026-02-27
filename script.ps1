# CREATING A FOLDER
New-Item -ItemType Directory -Path c:\ -Name autoTask -Force

# CREATING A SCRIPT
New-Item -ItemType File -Path C:\autoTask -Name monitor.ps1  #or
#notepad.exe c:\autoTask -Name monitor.ps1

#################### AUTOMATING THE SCRIPT ###########################

# create action
$action = New-ScheduledTaskAction -Execute "Poweshell.exe" -Argument "-ExecutionPolicy Bypass -file C:\autoTask\monitor.ps1"

# create trigger
$trigger = New-ScheduledTaskTrigger -Once -At  (Get-Date).AddMinutes(1) -RepetitionInterval (New-TimeSpan -Minutes 15) -RepetitionDuration (New-TimeSpan -Days 365)

# SCHEDULE THE TASK IN TASK SCHEDULER 
Register-ScheduledTask -TaskName "MonitorMySystem" -Action $action -Trigger $trigger -User "SYSTEM" -RunLevel Highest

# TO Verify
Get-ScheduledTask -TaskName MonitorMySystem


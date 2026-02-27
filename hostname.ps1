cls
write-host "Logged user is : " -NoNewline
write-host $(whoami) -ForegroundColor Yellow -BackgroundColor Black

$myip = (Get-NetIPAddress | Where-Object {($_.ifIndex -eq 12 )-and ($_.PrefixOrigin -eq "DHCP") }).IPAddress
write-host "Your IP Address is : " -NoNewline
write-host $myip -ForegroundColor Yellow -BackgroundColor Black

write-host "Your hostname is : " -NoNewline
write-host $(hostname) -ForegroundColor Yellow -BackgroundColor Black

write-host "Today's Date & Time is : " -NoNewline
write-host $(get-date) -ForegroundColor Yellow -BackgroundColor Black
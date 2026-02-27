cls
Get-NetTCPConnection | Where-Object {$_.State -eq "Established"} | Select-Object LocalAddress, LocalPort, RemoteAddress, RemotePort 


#to list related member of a PS cmdlet
Get-NetTCPConnection | Get-member

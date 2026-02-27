Get-NetTCPConnection | Where-Object {$_.RemotePort -eq 443}


Get-WinEvent -FilterHashtable @{LogName='Security'; ID=4625}


Get-NetTCPConnection | Where-Object {$_.RemotePort -eq 443} | Select-Object LocalAddress, RemoteAddress, OwningProcess


Get-Process -Id 2624
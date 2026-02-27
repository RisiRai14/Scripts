cls

Get-CimInstance win32_logonsession | Where-Object {$_.LogonType -in 3, 10}
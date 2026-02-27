# last 2 hrs login/logout events
cls
$start = (Get-Date).AddHours(-2)
Get-WinEvent -FilterHashtable @{
        Logname ="Security"
        ID = 4624, 4634, 4647
        starttime = $start
} | Out-GridView
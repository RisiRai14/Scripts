#latest successful logins
cls
Get-WinEvent -FilterHashtable @{
        Logname="Security"
        ID=4624
} -MaxEvents 1 | Format-Table -AutoSize -Wrap

#latest failed logins
cls
Get-WinEvent -FilterHashtable @{
        Logname="Security"
        ID=4625
} -MaxEvents 1 | Format-Table -AutoSize -Wrap




# last two logoff events
cls
Get-WinEvent -FilterHashtable @{
        Logname="Security"
        ID=4624, 4634
} -MaxEvents 2 | Format-Table -AutoSize -Wrap
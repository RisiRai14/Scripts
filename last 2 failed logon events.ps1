Get-WinEvent -FilterHashtable @{
    LogName='Security'
    Id=4625
} -MaxEvents 2 | Format-Table -AutoSize -Wrap

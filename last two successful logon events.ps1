Get-WinEvent -FilterHashtable @{
    LogName='Security'
    Id=4624
} -MaxEvents 2 | Format-Table -AutoSize -Wrap
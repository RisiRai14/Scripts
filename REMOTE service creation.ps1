cls

Get-WinEvent -FilterHashtable @{
        logName = "System"
        ID = 7045

}  -MaxEvents 1 |  ft -AutoSize -Wrap
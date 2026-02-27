Get-WinEvent -LogName Security | Where-Object {
        $_.Message -match "Administrator"
}
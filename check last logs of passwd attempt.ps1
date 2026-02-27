cls
Get-ADUser -Filter * -Properties lastlogondate | select name, lastlogondate | sort lastlogondate -Descending
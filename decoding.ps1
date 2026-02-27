$encoded = “VwByAGkAdABlAC0ASABvAHMAdAAgACcAVwBlAGwAYwBvAG0AZQAgAHQAbwAgAFAAcgBvAGo
AZQBjAHQAIAA1ACcA”

$bytes = [Convert]::FromBase64String($encoded)
$decoded = [System.Text.Encoding]::Unicode.GetString($bytes)

$decoded
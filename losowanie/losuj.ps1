$ErrorActionPreference = 'Stop'

$gra = Get-Content -LiteralPath './losowanie/gry.txt' | Get-Random

Write-Output "Wylosowana gra: $gra"


param(
    [int]$AppId
)

$ErrorActionPreference = 'Stop'

$url = "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$AppId"

$dane = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

Write-Output "ID gry: $AppId"
Write-Output "Liczba graczy online: $($dane.response.player_count)"


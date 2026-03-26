param([Parameter(Position=0)][string]$url)

$url = $url -replace ' ', '%20'
$url = $url -replace 'https//', 'https://'
$url = $url -replace 'http//', 'http://'

# Strip the vlc:// prefix (first 6 characters)
$url = $url.Substring(6)

$vlcExe = Join-Path -Path $PSScriptRoot -ChildPath "vlc.exe"
Start-Process -FilePath $vlcExe -ArgumentList "--open", $url

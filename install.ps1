param(
    [string]$Game
)
$ErrorActionPreference = 'Stop' # (a step that fails stops the script, so it never says installed when it did not)

# Copies the addon into the game's AddOns folder. Pass -Game if WoW is installed somewhere else.
# Default: the Lutris copy on Linux (~/Games/battlenet/...), else the usual Windows folder.
if (-not $Game) {
    $lutris = Join-Path $HOME 'Games/battlenet/drive_c/Program Files (x86)/World of Warcraft/_forever_'
    $Game = if (Test-Path $lutris) { $lutris } else { 'C:\Program Files (x86)\World of Warcraft\_forever_' }
}
# (without the game folder the files went loose into the current folder on Linux, and it still said installed)
if (-not (Test-Path -LiteralPath $Game -PathType Container)) {
    throw "WoW not found at $Game. Run it again with -Game and the path of your _forever_ folder."
}
$src = Join-Path $PSScriptRoot 'QuietHUD'
$dst = Join-Path $Game 'Interface/AddOns/QuietHUD'
New-Item -ItemType Directory -Path $dst -Force | Out-Null
# A TOC the addon no longer ships goes: the game and WowUp both take QuietHUD_Camelot.toc over QuietHUD.toc, so one left
# from before 1.7.5 would load the old file list (QuietHUD ships one TOC since Dec 8).
Get-ChildItem -LiteralPath $dst -Filter '*.toc' -File | Where-Object { -not (Test-Path -LiteralPath (Join-Path $src $_.Name)) } |
    Remove-Item -Force
Copy-Item (Join-Path $src '*') -Destination $dst -Recurse -Force
"Installed to $dst. Fully restart WoW so it reads the addon manifest."

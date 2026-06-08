$ErrorActionPreference = 'Stop'

while (Get-Process -Name 'Obsidian' -ErrorAction SilentlyContinue) {
    Start-Sleep -Seconds 1
}
Start-Sleep -Milliseconds 800

$vaultRoot = Split-Path -Parent $PSScriptRoot
$graphPath = Join-Path $vaultRoot '.obsidian\graph.json'
$graph = Get-Content -Raw -Encoding UTF8 -LiteralPath $graphPath | ConvertFrom-Json

$graph.colorGroups = @(
    [pscustomobject]@{
        query = 'tag:#AI整理'
        color = [pscustomobject]@{
            a = 1
            rgb = 5017087
        }
    },
    [pscustomobject]@{
        query = 'tag:#共同探讨'
        color = [pscustomobject]@{
            a = 1
            rgb = 16096779
        }
    }
)
$graph.'collapse-color-groups' = $false

$json = $graph | ConvertTo-Json -Depth 20
[IO.File]::WriteAllText($graphPath, $json + [Environment]::NewLine, (New-Object Text.UTF8Encoding($false)))

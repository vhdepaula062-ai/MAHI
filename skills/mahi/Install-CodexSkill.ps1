$ErrorActionPreference = 'Stop'
$homeDir = [Environment]::GetFolderPath('UserProfile')
$dest = Join-Path $homeDir '.agents\skills\mahi'
if(Test-Path -LiteralPath $dest){throw 'A skill mahi ja existe. Revise e atualize manualmente para nao sobrescrever alteracoes.'}
New-Item -ItemType Directory -Path $dest | Out-Null
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'SKILL.md') -Destination $dest
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'agents') -Destination $dest -Recurse
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'examples') -Destination $dest -Recurse
Set-Content -LiteralPath (Join-Path $dest '.mahi-repo-install') -Value 'MAHI-Community'
Write-Host 'Skill instalada. Novo chat ou reinicie o cliente se necessario. Codex CLI: $mahi; ChatGPT desktop: @mahi.'

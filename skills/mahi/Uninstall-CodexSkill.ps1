$ErrorActionPreference = 'Stop'
$homeDir = [Environment]::GetFolderPath('UserProfile')
$dest = Join-Path $homeDir '.agents\skills\mahi'
if(-not (Test-Path -LiteralPath $dest)){Write-Host 'Skill nao encontrada.';return}
if((Resolve-Path -LiteralPath $dest).Path -ne $dest -or ((Get-Item -LiteralPath $dest).Attributes -band [IO.FileAttributes]::ReparsePoint)){throw 'Destino redirecionado; nao removido.'}
$marker=Join-Path $dest '.mahi-repo-install'
if(-not (Test-Path -LiteralPath $marker) -or (Get-Content -LiteralPath $marker -Raw).Trim() -ne 'MAHI-Community'){throw 'Instalacao nao identificada. Remova manualmente apenas os arquivos da skill apos revisar.'}
if((Read-Host "Digite REMOVER para apagar somente a skill em $dest") -cne 'REMOVER'){Write-Host 'Cancelado.';return}
Remove-Item -LiteralPath $dest -Recurse -Confirm
Write-Host 'Concluido. Nenhum projeto ou historico da MAHI foi alterado.'

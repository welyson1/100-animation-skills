#requires -Version 7.0
# Copia documentos locais. Sem rede, links, dependências, perfis ou instalações globais.
[CmdletBinding(SupportsShouldProcess, DefaultParameterSetName='All')]
param(
    [Parameter(Mandatory)]
    [ValidateSet('Codex','ClaudeCode')]
    [string]$Agent,

    [Parameter(Mandatory)]
    [string]$Project,

    [Parameter(Mandatory, ParameterSetName='Single')]
    [string[]]$Skill,

    [Parameter(Mandatory, ParameterSetName='Group')]
    [ValidateSet('vox','diagram','apple','doc3d','map','story','saas','iman','type','widget')]
    [string]$Style,

    [Parameter(Mandatory, ParameterSetName='All')]
    [switch]$All
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Test-PlainEntry([string]$ItemPath) {
    $item = Get-Item -LiteralPath $ItemPath -Force
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
        throw "Link ou ponto de montagem recusado em $ItemPath"
    }
}

$projectInfo = Get-Item -LiteralPath $Project -Force
if ($projectInfo.PSProvider.Name -ne 'FileSystem' -or !$projectInfo.PSIsContainer) {
    throw 'Escolha uma pasta de projeto existente.'
}
Test-PlainEntry $projectInfo.FullName
$agentRoot = Join-Path $projectInfo.FullName $(if ($Agent -eq 'Codex') { '.agents' } else { '.claude' })
$dest = Join-Path $agentRoot 'skills'
foreach ($dir in @($agentRoot,$dest)) {
    if (Test-Path -LiteralPath $dir) {
        Test-PlainEntry $dir
        if (!(Test-Path -LiteralPath $dir -PathType Container)) { throw "Pasta inválida em $dir" }
    }
}

$source = Join-Path $PSScriptRoot 'skills'
Test-PlainEntry $source
$available = @(Get-ChildItem -LiteralPath $source -Force -Directory | Sort-Object Name | Select-Object -ExpandProperty Name)
if ($available.Count -ne 100) { throw 'Cópia incompleta. Esperava 100 skills na distribuição.' }
switch ($PSCmdlet.ParameterSetName) {
    'All' {
        if (!$All) { throw 'Escolha -All, -Style ou -Skill.' }
        $names = $available
    }
    'Group' {
        $names = @($available | Where-Object { $_.StartsWith($Style.ToLowerInvariant() + '-') })
        if ($names.Count -ne 10) { throw 'Grupo incompleto.' }
    }
    'Single' {
        $names = @($Skill | Sort-Object -Unique)
    }
}
if (!$names.Count) { throw 'Nenhuma skill selecionada.' }

# Verifique todo o lote antes da primeira cópia. Não deduza nomes de caminhos da entrada.
$files = @('SKILL.md','agents/openai.yaml')
foreach ($name in $names) {
    if ($name -cnotmatch '^[a-z0-9]+(-[a-z0-9]+)*$' -or $name -cnotin $available) {
        throw "Nome de skill desconhecido ou inválido — $name"
    }
    $from = Join-Path $source $name
    $to = Join-Path $dest $name
    if (Test-Path -LiteralPath $to) { throw "Destino existente. Nenhuma cópia iniciada — $to" }
    Test-PlainEntry $from
    Test-PlainEntry (Join-Path $from 'agents')
    foreach ($rel in $files) {
        $file = Join-Path $from $rel
        Test-PlainEntry $file
        if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Arquivo ausente — $file" }
    }
    $md = [IO.File]::ReadAllText((Join-Path $from 'SKILL.md'))
    if ($md -cnotmatch "^---\r?\nname: $name\r?\n") { throw "Nome interno divergente — $name" }
}
if (!$PSCmdlet.ShouldProcess($dest, "Copiar $($names.Count) skills para $Agent")) { return }
[void][IO.Directory]::CreateDirectory($dest)
foreach ($name in $names) {
    $to = Join-Path $dest $name
    if (Test-Path -LiteralPath $to) { throw "Destino criado durante a cópia — $to" }
    [void][IO.Directory]::CreateDirectory((Join-Path $to 'agents'))
    foreach ($rel in $files) {
        $original = Join-Path $source $name $rel
        $copy = Join-Path $to $rel
        [IO.File]::Copy($original,$copy,$false)
        if ((Get-FileHash -LiteralPath $original).Hash -ne (Get-FileHash -LiteralPath $copy).Hash) {
            throw "Falha de integridade — $copy"
        }
    }
}
if ($names.Count -eq 1) {
    Write-Output "Uma skill copiada e conferida em $dest"
} else {
    Write-Output "$($names.Count) skills copiadas e conferidas em $dest"
}

#requires -Version 7.0
# Verificação offline do formato estrito gerado neste repositório. Sem módulos externos.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$base = Split-Path -Parent $PSScriptRoot
function Read-RepoText([string]$path) {
    $file = Join-Path $base $path
    if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Arquivo ausente — $path" }
    return [IO.File]::ReadAllText($file, [Text.UTF8Encoding]::new($false,$true)).Replace([string][char]13,'')
}
function Assert-Repo([bool]$yes,[string]$label) {
    if (!$yes) { throw "Falha — $label" }
}
$index = Read-RepoText 'README.md'
$repo = 'welyson1/100-animation-skills'
$repoUrl = "https://github.com/$repo"
$inventory = @('.gitattributes','.gitignore','.claude-plugin/marketplace.json','.claude-plugin/plugin.json',
    'README.md','docs/catalogo.csv','docs/fontes.md','docs/producao.md','docs/validacao.md','install.ps1','scripts/validate.ps1')
$rows = @(Import-Csv -LiteralPath (Join-Path $base 'docs/catalogo.csv') -Encoding utf8)
$dirs = @(Get-ChildItem -LiteralPath (Join-Path $base 'skills') -Directory -Force)
Assert-Repo ($rows.Count -eq 100 -and $dirs.Count -eq 100) 'Total de entradas'
foreach ($field in 'id','nome','titulo','exemplo','entrada','previa','campo_catalogo','sha256_prompt_utf8','caminho') {
    Assert-Repo (@($rows | Group-Object -Property $field).Count -eq 100) "Unicidade de $field"
}
$groups = @('banking','notebook','focus','oracle','atlas','neon','zenith','cube','rhythm','zaneflix')
$prefixes = @('vox','diagram','apple','doc3d','map','story','saas','iman','type','widget')
$titles = @('Vox Documentary','Diagram Explainers','Apple Style','3D Documentary','Maps','2D Storytelling','Premium SaaS','Iman Gadzhi Style','Kinetic Text','Widgets & Pop-Ups')
$server = 'https://www.zanehoyer.com/'
$prompts = @{}
$checks = @{}
$videos = 0
$images = 0
for ($i=0; $i -lt 100; $i++) {
    $x = $rows[$i]
    $g = [int][Math]::Floor($i/10)
    $j = $i % 10
    $code = '{0:00}.{1:00}' -f ($g+1),($j+1)
    $n = $x.nome
    $inventory += @("skills/$n/SKILL.md","skills/$n/agents/openai.yaml")
    $expectedUrl = $server + '#/' + $groups[$g] + '/' + ($j+1)
    Assert-Repo ($x.id -ceq $code -and $x.estilo -ceq $titles[$g] -and $x.grupo -ceq $prefixes[$g]) "$code grupo"
    Assert-Repo ($n -cmatch '^[a-z0-9]+(-[a-z0-9]+)*$' -and $n.Length -le 64 -and $n.StartsWith($x.grupo+'-') -and $n -cin $dirs.Name) "$code nome"
    Assert-Repo ($x.caminho -ceq "skills/$n/SKILL.md" -and $x.entrada -ceq $expectedUrl) "$n caminho e URL"
    Assert-Repo ($x.campo_catalogo -ceq "[$g].slots[$j].text" -and $x.sha256_prompt_utf8 -cmatch '^[0-9a-f]{64}$') "$n referência do texto"
    Assert-Repo ($x.previa.StartsWith($server+'media/') -and $x.previa.EndsWith('.jpg') -and $x.arquivo_prompt.EndsWith('.txt')) "$n prévia e identificador"
    $fps = if ($i -eq 90) { 60 } else { 30 }
    $duration = [double]::Parse($x.segundos,[Globalization.CultureInfo]::InvariantCulture)
    Assert-Repo ([int]$x.fps_prompt -eq $fps -and $duration*$fps -eq [int]$x.quadros) "$n base de tempo"
    $body = Read-RepoText $x.caminho
    $front = [regex]::Match($body, '\A---\nname: ([a-z0-9-]+)\ndescription: ("[^\n]+")\n---\n\n# ')
    Assert-Repo ($front.Success -and $front.Groups[1].Value -ceq $n) "$n cabeçalho"
    $description = ConvertFrom-Json -InputObject $front.Groups[2].Value
    Assert-Repo ($description.Length -le 1024 -and $description.Contains($x.titulo) -and $description.Contains($x.uso) -and $description.Contains($x.estilo)) "$n descrição"
    $ui = Read-RepoText "skills/$n/agents/openai.yaml"
    $yaml = [regex]::Match($ui,'\Ainterface:\n  display_name: ("[^\n]+")\n  short_description: ("[^\n]+")\n  default_prompt: ("[^\n]+")\n?\z')
    Assert-Repo $yaml.Success "$n metadados de interface"
    $label = ConvertFrom-Json -InputObject $yaml.Groups[1].Value
    $short = ConvertFrom-Json -InputObject $yaml.Groups[2].Value
    $call = ConvertFrom-Json -InputObject $yaml.Groups[3].Value
    Assert-Repo ($label.Contains($x.titulo) -and $short.Length -ge 25 -and $short.Length -le 64 -and $call.Contains('$'+$n+' ') -and $call.Contains($x.exemplo)) "$n rótulo e chamada"
    $prompt = [regex]::Match($body,'(?m)^> .*\[[^\]]+\].*$').Value
    $check = [regex]::Match($body,'(?m)^- \*\*Verificação específica\*\* .+$').Value
    Assert-Repo ($prompt.Length -gt 60 -and $check.Length -gt 38 -and !$prompts.ContainsKey($prompt) -and !$checks.ContainsKey($check)) "$n modelo e conferência distintos"
    $prompts[$prompt]=$true
    $checks[$check]=$true
    foreach ($needle in @($x.titulo,$x.estilo,$x.exemplo,$x.entrada,$x.previa,$x.arquivo_prompt,$x.campo_catalogo,$x.id,"$fps fps","$($x.quadros) quadros",'Montagem','Em 9:16','## Entrega')) {
        Assert-Repo ($body.Contains($needle)) "$n conteúdo — $needle"
    }
    if ($j -eq 0) {
        Assert-Repo ($x.midia -ceq 'vídeo' -and !$x.imagem_alta -and $x.video.StartsWith($server+'media/') -and $x.video.EndsWith('.mp4?v=silent5') -and $body.Contains($x.video) -and $body.Contains('dez quadros')) "$n vídeo"
        $videos++
    } else {
        Assert-Repo ($x.midia -ceq 'imagem' -and !$x.video -and $x.imagem_alta.StartsWith($server+'sources/') -and $body.Contains($x.imagem_alta) -and $body.Contains('descrição escrita') -and !$body.Contains('.mp4?')) "$n imagem"
        $images++
    }
    $line = @($index.Split([char]10) | Where-Object { $_.StartsWith('| '+$code+' |') })
    Assert-Repo ($line.Count -eq 1) "$n linha do índice"
    foreach ($key in @(('/'+$n),('$'+$n),$x.caminho,$x.entrada,$x.titulo,$x.uso,$x.exemplo,$x.midia)) {
        Assert-Repo ($line[0].Contains($key)) "$n índice — $key"
    }
    $members = @(Get-ChildItem -LiteralPath (Join-Path $base 'skills' $n) -Recurse -File -Force)
    Assert-Repo ($members.Count -eq 2) "$n arquivos inesperados"
}
$manifest = ConvertFrom-Json -InputObject (Read-RepoText '.claude-plugin/plugin.json')
$market = ConvertFrom-Json -InputObject (Read-RepoText '.claude-plugin/marketplace.json')
Assert-Repo ($manifest.name -ceq 'viral' -and $market.name -ceq '100-animation-skills' -and $market.plugins.Count -eq 1 -and $market.plugins[0].name -ceq $manifest.name -and $market.plugins[0].source -ceq './') 'Manifestos do plugin'
Assert-Repo ($manifest.repository -ceq $repoUrl -and $market.owner.name -ceq 'welyson1') 'Destino do plugin'
foreach ($sample in @("git clone $repoUrl.git", "cd $($market.name)", "Leia $repoUrl e copie apenas skills/vox-banking",
    ('$skill-installer Instale ' + $repoUrl + '/tree/main/skills/vox-banking'),
    "/plugin marketplace add $repo", "/plugin install $($manifest.name)@$($market.name)", "/$($manifest.name):map-coverage ",
    '.agents/skills/vox-banking/SKILL.md','.claude/skills/vox-banking/SKILL.md')) {
    Assert-Repo ($index.Contains($sample)) 'Exemplos de instalação e URL no README'
}
$samples = [regex]::Matches($index,'\./install\.ps1 -Agent (\w+) -Project \$projeto -(All|Skill|Style)(?: ([a-z0-9,-]+))?')
Assert-Repo ($samples.Count -eq 7) 'Demonstrações do instalador local'
foreach ($sample in $samples) {
    Assert-Repo ($sample.Groups[1].Value -cin @('Codex','ClaudeCode')) 'Agente no README'
    $value = $sample.Groups[3].Value
    switch ($sample.Groups[2].Value) {
        'Skill' { foreach ($skill in $value.Split(',')) { Assert-Repo ($skill -cin $rows.nome) 'Skill de exemplo' } }
        'Style' { Assert-Repo ($value -cin $prefixes) 'Estilo de exemplo' }
        'All'   { Assert-Repo (!$value) 'Argumento após -All' }
    }
}
foreach ($path in $inventory) {
    Assert-Repo (Test-Path -LiteralPath (Join-Path $base $path) -PathType Leaf) 'Arquivo previsto no inventário'
}
if ((Test-Path -LiteralPath (Join-Path $base '.git')) -and (Get-Command git -CommandType Application -ErrorAction SilentlyContinue)) {
    $tracked = @(git -C $base ls-files)
    Assert-Repo ($LASTEXITCODE -eq 0 -and $tracked.Count -eq $inventory.Count) 'Quantidade de arquivos no índice Git'
    Assert-Repo (@(Compare-Object -CaseSensitive $inventory $tracked).Count -eq 0) 'Inventário do índice Git'
    Write-Output "OK | $($tracked.Count) caminhos rastreados pelo Git"
}
foreach ($rel in 'README.md','docs/fontes.md','docs/producao.md','docs/validacao.md') {
    $doc = Read-RepoText $rel
    $parent = Split-Path -Parent (Join-Path $base $rel)
    foreach ($link in [regex]::Matches($doc,'\]\((?!https?://)([^)]+)\)')) {
        $s = $link.Groups[1].Value
        if ($s.StartsWith('#')) {
            Assert-Repo ($doc.Contains('<a name="'+$s.Substring(1)+'"></a>')) "Âncora $s"
        } else {
            Assert-Repo (Test-Path -LiteralPath (Join-Path $parent $s)) "$rel aponta para $s"
        }
    }
}
Assert-Repo ($videos -eq 10 -and $images -eq 90) 'Cobertura de mídia'
Write-Output "OK | 100 skills | 10 estilos | $videos vídeos | $images imagens | 100 modelos e 100 verificações distintos"
Write-Output 'OK | 100 nomes, cabeçalhos, metadados, fontes, chamadas, linhas do índice e caminhos locais | 2 manifestos'
Write-Output "OK | $($inventory.Count) arquivos previstos | instalação e destino $repo"
Write-Output 'Validação estática offline. Não testa agentes, rede ou renderizadores.'

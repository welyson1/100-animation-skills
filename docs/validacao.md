# Validação para revisão

O pacote é composto por instruções de animação em português. Os testes abaixo cobrem a estrutura dos arquivos e a cópia local, em Windows com PowerShell 7.7. A [metodologia de consulta](fontes.md) descreve separadamente o exame das referências.

## Resultados locais

| Ensaio | Resultado |
| --- | --- |
| Estrutura | 100 pastas independentes em `skills/`, dez por grupo. Cada pasta tem `SKILL.md` e `agents/openai.yaml`. |
| Identidade | 100 identificadores válidos, títulos, rotas, exemplos, modelos de prompt e verificações específicas distintos. |
| Catálogo | 100 endereços de entrada com grupo e posição, 100 prévias, dez demonstrações e 90 links para imagens em alta. Cem assinaturas de texto distintas. |
| Índice | Uma linha por skill com link para o arquivo, título, chamada por barra, chamada do Codex, exemplo e fonte. Conferência dos caminhos relativos e das âncoras do README. |
| Metadados | Nomes de pasta e cabeçalho coincidem. Metadados de interface incluem a chamada correta. O nome e o caminho do plugin coincidem nos dois manifestos JSON. |
| Instalação de projeto | 100 pastas e 200 arquivos copiados em cada árvore temporária, `.agents/skills` e `.claude/skills`. O instalador comparou o SHA-256 de cada arquivo copiado com o da origem. |
| Descoberta nativa no Codex | Codex Desktop 0.179.0-alpha.5.1, diretório de configuração isolado e projeto Git de ensaio. A operação local [skills/list](https://developers.openai.com/codex/app-server/) retornou os 100 nomes esperados, todos habilitados, com 100 chamadas de interface correspondentes e zero erros de leitura. O teste não iniciou uma conversa. |
| Seleção | Uma skill, duas skills, um grupo de dez no formato do Claude Code e os dez filtros de grupo no formato do Codex. |
| Segurança da cópia | Simulação sem criação de pastas, recusa de nome com caminho ascendente e cancelamento de lote com destino existente antes de copiar a primeira skill. |

## Inventário de publicação

O destino planejado é [welyson1/100-animation-skills](https://github.com/welyson1/100-animation-skills), na branch `main`. A conferência local do pacote é independente da publicação no GitHub.

| Conteúdo | Arquivos |
| --- | ---: |
| 100 pastas com instruções e metadados de interface | 200 |
| README, catálogo CSV e três documentos de apoio | 5 |
| Manifestos do plugin e do marketplace | 2 |
| Instalador e validador em PowerShell | 2 |
| Regras de atributos e exclusões do Git | 2 |
| **Total** | **211** |

A revisão de publicação examinou as árvores, os textos e os metadados dos commits. O pacote inclui endereços públicos de referência e resumos autorais, sem imagens, vídeos ou prompts integrais de terceiros. A autoria de publicação usa o nome de usuário do GitHub e o endereço de privacidade da conta. A varredura por padrões de credenciais e dados locais complementa a revisão de conteúdo. Ela não garante a detecção de todo dado sensível.

## Repetição sem rede

Na raiz do repositório, use PowerShell 7 para executar o [validador local](../scripts/validate.ps1).

```powershell
./scripts/validate.ps1
```

O validador lê o subconjunto de YAML adotado aqui, com campos em linhas únicas e textos entre aspas duplas. Confere os JSON, as 100 linhas do [CSV](catalogo.csv), as diferenças entre vídeo e imagem, os links locais e os comandos de instalação do README. Com Git disponível e uma pasta `.git`, também compara os caminhos do índice Git com a lista prevista. No ZIP, verifica a presença dos arquivos esperados. A auditoria do histórico e de credenciais foi feita separadamente.

Para repetir a cópia use uma pasta temporária nova, fora dos projetos de trabalho.

```powershell
$alvo = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $alvo
./install.ps1 -Agent Codex -Project $alvo -All
./install.ps1 -Agent ClaudeCode -Project $alvo -All
Get-ChildItem -LiteralPath $alvo -Recurse -File -Force | Group-Object Extension
```

O resultado esperado é de 200 arquivos Markdown e 200 YAML somando as duas estruturas. Uma segunda cópia sobre o mesmo destino deve ser recusada.

## O que ainda exige teste em aplicação

- **Codex** — numa nova sessão em um projeto de ensaio, selecione `$vox-banking` e peça somente um prompt de 6 segundos sobre um ingresso de teatro. Confira a vista superior, os objetos em sequência e a mudança de tema.
- **Claude Code** — abra a pasta de ensaio, chame `/widget-turn` e peça um storyboard de 5 segundos para uma curva à direita. Verifique se o indicador permanece fixo e a rota corre sob ele.
- **Plugin** — em um projeto sem as cópias avulsas, adicione o marketplace local e confira a forma `/viral:type-idea`. A validação dos manifestos ainda não confirma a descoberta pelo cliente.
- **Distribuição e vídeo** — a instalação a partir da URL pública depende da publicação. Não houve testes de renderização das cem cenas nem de geração de voz. Nenhuma compatibilidade com outros agentes é declarada.

[Voltar ao índice](../README.md)

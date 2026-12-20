# 100 Animation Skills

**100 skills independentes em português · 10 estilos · 10 vídeos de referência · 90 referências em imagem**

Escolha uma animação pelo movimento que resolve sua ideia. Junte o comando e uma frase com seu tema. Cada pasta contém direção visual, um modelo de prompt editável, indicações de tempo, instruções de produção e um teste específico para a cena.

**Destino de publicação** — [welyson1/100-animation-skills](https://github.com/welyson1/100-animation-skills). As instruções pelo GitHub dependem da publicação dos arquivos na branch `main`. Esta revisão foi validada localmente.

```text
/vox-banking Como nasceu o cinema de rua? Use os recortes anexos em 6 s, 9:16.
```

```text
$saas-pipeline Mostre uma consulta virando rascunho comercial. Use dados fictícios.
```

[Escolher por estilo](#estilos) · [Instalar](#instalar) · [Ver as 100 fontes em CSV](docs/catalogo.csv) · [Adaptar uma ideia](docs/producao.md) · [Consultar os testes](docs/validacao.md)

## Como usar

| Ambiente | Chamada depois da instalação | Exemplo |
| --- | --- | --- |
| Claude Code, pasta de projeto | `/nome` | `/type-cut Destaque hoje em Comece hoje mesmo` |
| Codex CLI ou extensão de IDE, pasta de projeto | `$nome` ou seleção com `/skills` | `$type-cut Destaque hoje em Comece hoje mesmo` |
| Claude Code, plugin opcional | `/viral:nome` | `/viral:type-cut Destaque hoje em Comece hoje mesmo` |

As barras do índice são comandos do Claude Code com a pasta individual instalada. Em Codex, use a coluna **Codex**. O nome da pasta é o identificador. Os dez estilos agrupam as cem chamadas e servem de filtro na instalação.

- **Só o prompt** — acrescente “escreva apenas o prompt para 8 segundos em português”.
- **Storyboard** — peça os planos com tempos, textos, ações e efeitos sonoros.
- **Animação** — informe duração, proporção, entregáveis e materiais próprios. O agente cria uma composição e verifica o vídeo quando dispõe das ferramentas locais necessárias. A coleção contém instruções e modelos. O renderizador, as vozes e os arquivos originais da biblioteca ficam fora do pacote.

<a name="estilos"></a>

## Escolha pelo que precisa mostrar

| Estilo · 10 skills por grupo | Filtro | Melhor ponto de partida | Primeira chamada |
| --- | --- | --- | --- |
| [Vox Documentary](#grupo-vox) | `vox` | Um caso, um documento ou uma comparação que precisa de evidência. | `/vox-banking` |
| [Diagram Explainers](#grupo-diagram) | `diagram` | Uma pergunta, uma sequência de etapas ou uma relação entre partes. | `/diagram-anatomy` |
| [Apple Style](#grupo-apple) | `apple` | Uma única interação ou uma apresentação limpa de produto. | `/apple-work` |
| [3D Documentary](#grupo-doc3d) | `doc3d` | Uma descoberta que depende de profundidade, luz e matéria. | `/doc3d-oracle` |
| [Maps](#grupo-map) | `map` | O lugar, o percurso ou a cobertura é parte da explicação. | `/map-med` |
| [2D Storytelling](#grupo-story) | `story` | Uma reação, uma relação entre pessoas ou uma mudança no ambiente. | `/story-rain` |
| [Premium SaaS](#grupo-saas) | `saas` | Um fluxo de trabalho ou um benefício demonstrável de software. | `/saas-zenith` |
| [Iman Gadzhi Style](#grupo-iman) | `iman` | Uma ideia abstrata que ganha força com um símbolo. | `/iman-cube` |
| [Kinetic Text](#grupo-type) | `type` | Uma frase cujo significado pode ser encenado pela tipografia. | `/type-rhythm` |
| [Widgets & Pop-Ups](#grupo-widget) | `widget` | Um componente compacto, um seletor ou uma atualização de estado. | `/widget-stream` |

Para duas séries no mesmo eixo, escolha [vox-sunset](skills/vox-sunset/SKILL.md). Para sete pontos dentro de um painel compacto, use [widget-week](skills/widget-week/SKILL.md). Para mostrar a viagem inteira, escolha [map-route-night](skills/map-route-night/SKILL.md). Se só interessa a curva seguinte, use [widget-turn](skills/widget-turn/SKILL.md).

<a name="instalar"></a>

## Instalação a partir do repositório

**Para testar antes da publicação**, abra a pasta local ou extraia o ZIP de revisão e entre na pasta que contém `install.ps1`. Pule a clonagem. **Depois da publicação**, use o endereço HTTPS do [repositório no GitHub](https://github.com/welyson1/100-animation-skills).

```sh
git clone https://github.com/welyson1/100-animation-skills.git
cd 100-animation-skills
```

Para testar sem alterar seu projeto habitual, use um projeto vazio separado. Escolha **uma** das formas abaixo. Evite ativar o plugin e as cópias avulsas no mesmo projeto.

### Pastas de projeto com PowerShell 7

Na raiz da coleção, indique um projeto existente. O exemplo usa a pasta `meu-video` ao lado da coleção. Troque esse caminho pelo seu. O segundo comando simula a cópia de uma skill para o Codex.

```powershell
$projeto = (Get-Item -LiteralPath '../meu-video').FullName
./install.ps1 -Agent Codex -Project $projeto -Skill vox-banking -WhatIf
```

Escolha uma linha da tabela para copiar os arquivos.

| Objetivo | Comando em PowerShell 7 |
| --- | --- |
| Uma skill no Codex | `./install.ps1 -Agent Codex -Project $projeto -Skill vox-banking` |
| Duas skills no Codex | `./install.ps1 -Agent Codex -Project $projeto -Skill saas-pipeline,type-cut` |
| Um estilo no Codex | `./install.ps1 -Agent Codex -Project $projeto -Style map` |
| Toda a coleção no Codex | `./install.ps1 -Agent Codex -Project $projeto -All` |
| Uma skill no Claude Code | `./install.ps1 -Agent ClaudeCode -Project $projeto -Skill vox-banking` |
| Toda a coleção no Claude Code | `./install.ps1 -Agent ClaudeCode -Project $projeto -All` |

Combine `-Agent Codex` ou `-Agent ClaudeCode` com `-Skill`, `-Style` ou `-All`. Use a coluna **Filtro** para instalar um estilo. O [instalador local](install.ps1) verifica nomes, destinos e integridade. Copia somente `SKILL.md` e `agents/openai.yaml`. Se uma das pastas selecionadas já existir, o lote para antes da primeira cópia. Ele não baixa arquivos nem altera configurações globais.

### Cópia manual ou pelo agente

Copie a pasta inteira `skills/vox-banking` para o destino correspondente. Para instalar todas, copie as 100 pastas **dentro** de `skills/` sem criar um nível extra. Preserve pastas preexistentes.

| Agente | Exemplo de caminho final no projeto | Especificação |
| --- | --- | --- |
| Codex | `.agents/skills/vox-banking/SKILL.md` | [Documentação da OpenAI](https://developers.openai.com/codex/skills/) |
| Claude Code | `.claude/skills/vox-banking/SKILL.md` | [Documentação da Anthropic](https://code.claude.com/docs/en/skills) |

Com o repositório publicado, é possível indicar a URL de **uma pasta** ao `$skill-installer` em um Codex que já disponha dessa ferramenta. Essa opção segue o destino pessoal do instalador. O exemplo presume a branch `main`. A instalação remota ainda não foi testada.

```text
$skill-installer Instale https://github.com/welyson1/100-animation-skills/tree/main/skills/vox-banking
```

Para limitar a cópia ao projeto, também é possível pedir ao agente que leia o repositório pelo endereço principal.

```text
Leia https://github.com/welyson1/100-animation-skills e copie apenas skills/vox-banking
para .agents/skills/vox-banking neste projeto do Codex. Preserve pastas existentes.
Confira o nome no SKILL.md e não execute arquivos do repositório.
```

Abra uma nova sessão na raiz do projeto. Confira `$vox-banking` no Codex ou `/vox-banking` no Claude Code se escolheu essa skill. Para atualizar, compare a pasta de origem com a cópia do projeto e preserve edições locais. Para desativar, retire do diretório de skills apenas as pastas que você adicionou.

### Plugin opcional para Claude Code

O [marketplace](.claude-plugin/marketplace.json) aponta para o [plugin local](.claude-plugin/plugin.json) que agrupa as cem skills. Depois da publicação, use os comandos abaixo no Claude Code. Para um ensaio local, o argumento do primeiro comando pode ser o caminho absoluto da pasta extraída. O segundo comando usa o nome do marketplace e o nome do plugin declarados nos manifestos.

```text
/plugin marketplace add welyson1/100-animation-skills
/plugin install viral@100-animation-skills
/viral:map-coverage Mostre os municípios atendidos a partir da tabela anexa
```

[Instalação de plugins no Claude Code](https://code.claude.com/docs/en/discover-plugins) · [Formato de marketplace](https://code.claude.com/docs/en/plugin-marketplaces)

**Alcance dos testes** — o Codex reconheceu as 100 skills habilitadas com zero erros de leitura no projeto de ensaio. Para Claude Code, foram verificadas a estrutura, a cópia dos arquivos e a consistência dos manifestos. O uso interativo, o carregamento no Claude Code, a distribuição remota e a renderização das cem cenas ainda precisam de testes de ponta a ponta. Veja [o registro de validação](docs/validacao.md). Não há suporte declarado para outros agentes.

## Fontes e leitura do índice

As referências vêm da [Library of Viral Animations de Zane Hoyer](https://www.zanehoyer.com/). A organização em pastas e o índice de comandos seguem o [projeto de Artem Novitckii](https://github.com/artemnovitckii/claude-animation-skills). Esta coleção independente usa modelos de prompt novos em português. Cada título abre a skill e a última coluna leva à entrada pública com o prompt original.

**Vídeo** indica uma demonstração examinada por amostragem. **Imagem** indica que o movimento foi descrito no prompt e a prévia é estática. Veja [método, limites e créditos](docs/fontes.md). As ideias na coluna “Experimente com” são propostas de adaptação.

<a name="grupo-vox"></a>

## Vox Documentary

Relate um fato por meio de uma peça de arquivo. Dê ao papel uma textura discreta, use uma única cor de marcação e aproxime a câmera da evidência que muda a leitura.

| ID | Skill e referência | Claude Code | Codex | Quando usar | Experimente com | Fonte |
| --- | --- | --- | --- | --- | --- | --- |
| 01.01 | [The Birth of Banking](skills/vox-banking/SKILL.md) | `/vox-banking` | `$vox-banking` | Abrir um caso com documentos | Como nasceu a feira do bairro em recortes de jornal | [vídeo](https://www.zanehoyer.com/#/banking/1) |
| 01.02 | [The Aviator](skills/vox-aviator/SKILL.md) | `/vox-aviator` | `$vox-aviator` | Biografia entre duas datas | A trajetória da primeira piloto da nossa escola | [imagem](https://www.zanehoyer.com/#/banking/2) |
| 01.03 | [After Sunset](skills/vox-sunset/SKILL.md) | `/vox-sunset` | `$vox-sunset` | Comparar duas séries | Compare o consumo de energia de duas casas ao anoitecer | [imagem](https://www.zanehoyer.com/#/banking/3) |
| 01.04 | [Market Turmoil](skills/vox-news/SKILL.md) | `/vox-news` | `$vox-news` | Destacar um trecho de notícia | Destaque o prazo no comunicado que anexei | [imagem](https://www.zanehoyer.com/#/banking/4) |
| 01.05 | [The Catch](skills/vox-catch/SKILL.md) | `/vox-catch` | `$vox-catch` | Revelar partes de um todo | Desmonte uma câmera e identifique as lentes | [imagem](https://www.zanehoyer.com/#/banking/5) |
| 01.06 | [On Air](skills/vox-air/SKILL.md) | `/vox-air` | `$vox-air` | Repartir tempo ou quantidade | Reparta uma hora entre pesquisa, gravação e edição | [imagem](https://www.zanehoyer.com/#/banking/6) |
| 01.07 | [Sounding Line](skills/vox-depth/SKILL.md) | `/vox-depth` | `$vox-depth` | Explicar uma medição | Mostre como o sonar mede a profundidade de um lago | [imagem](https://www.zanehoyer.com/#/banking/7) |
| 01.08 | [The Festival Split](skills/vox-budget/SKILL.md) | `/vox-budget` | `$vox-budget` | Distribuir orçamento | Divida cem fichas entre palco, som e luz | [imagem](https://www.zanehoyer.com/#/banking/8) |
| 01.09 | [The Night Shift](skills/vox-shift/SKILL.md) | `/vox-shift` | `$vox-shift` | Apresentar uma dupla | Apresente a dupla que mantém a fábrica acordada | [imagem](https://www.zanehoyer.com/#/banking/9) |
| 01.10 | [Two Careers](skills/vox-careers/SKILL.md) | `/vox-careers` | `$vox-careers` | Trajetórias paralelas | Compare as temporadas de dois atletas fictícios | [imagem](https://www.zanehoyer.com/#/banking/10) |

[Voltar aos estilos](#estilos)

<a name="grupo-diagram"></a>

## Diagram Explainers

Transforme uma pergunta em relações visíveis. Escolha um percurso de leitura e faça cada anotação nascer da pista anterior.

| ID | Skill e referência | Claude Code | Codex | Quando usar | Experimente com | Fonte |
| --- | --- | --- | --- | --- | --- | --- |
| 02.01 | [Anatomy Notebook](skills/diagram-anatomy/SKILL.md) | `/diagram-anatomy` | `$diagram-anatomy` | Introduzir uma pergunta de pesquisa | Por que as folhas mudam de cor no outono? | [vídeo](https://www.zanehoyer.com/#/notebook/1) |
| 02.02 | [The Lost Expedition](skills/diagram-clues/SKILL.md) | `/diagram-clues` | `$diagram-clues` | Reconstruir pistas em ordem | Quatro fotos explicam o sumiço de uma bicicleta | [imagem](https://www.zanehoyer.com/#/notebook/2) |
| 02.03 | [Weekend Log](skills/diagram-log/SKILL.md) | `/diagram-log` | `$diagram-log` | Diário ou retrospectiva | Um sábado de campo em três fotos e uma lista | [imagem](https://www.zanehoyer.com/#/notebook/3) |
| 02.04 | [From Script to Screen](skills/diagram-timeline/SKILL.md) | `/diagram-timeline` | `$diagram-timeline` | Cronologia de marcos | Do primeiro rascunho ao lançamento do podcast | [imagem](https://www.zanehoyer.com/#/notebook/4) |
| 02.05 | [Desert Archive](skills/diagram-compass/SKILL.md) | `/diagram-compass` | `$diagram-compass` | Expedição com destino | De um abrigo até o pico pelo mapa da trilha | [imagem](https://www.zanehoyer.com/#/notebook/5) |
| 02.06 | [Rainbow Trout](skills/diagram-trout/SKILL.md) | `/diagram-trout` | `$diagram-trout` | Ficha ilustrada de espécie ou peça | Faça uma prancha sobre as asas da libélula | [imagem](https://www.zanehoyer.com/#/notebook/6) |
| 02.07 | [The Editing Process](skills/diagram-flow/SKILL.md) | `/diagram-flow` | `$diagram-flow` | Caminhos que se juntam | Como texto e áudio viram uma aula | [imagem](https://www.zanehoyer.com/#/notebook/7) |
| 02.08 | [The Shoot Schedule](skills/diagram-schedule/SKILL.md) | `/diagram-schedule` | `$diagram-schedule` | Cronograma com sobreposição | Mostre onde gravação e edição se sobrepõem | [imagem](https://www.zanehoyer.com/#/notebook/8) |
| 02.09 | [The Last Signal](skills/diagram-signal/SKILL.md) | `/diagram-signal` | `$diagram-signal` | Investigar uma falha | Em qual elo a encomenda saiu da rota? | [imagem](https://www.zanehoyer.com/#/notebook/9) |
| 02.10 | [City In Bloom](skills/diagram-goals/SKILL.md) | `/diagram-goals` | `$diagram-goals` | Progresso de metas | Mostre o avanço de três metas da horta coletiva | [imagem](https://www.zanehoyer.com/#/notebook/10) |

[Voltar aos estilos](#estilos)

<a name="grupo-apple"></a>

## Apple Style

Isole o produto e trabalhe com respiro, cantos consistentes e luz ampla. A reação do componente deve explicar o gesto.

| ID | Skill e referência | Claude Code | Codex | Quando usar | Experimente com | Fonte |
| --- | --- | --- | --- | --- | --- | --- |
| 03.01 | [Time to Work](skills/apple-work/SKILL.md) | `/apple-work` | `$apple-work` | Anunciar uma ativação | Mostre um alerta de obra surgindo no telefone | [vídeo](https://www.zanehoyer.com/#/focus/1) |
| 03.02 | [Focus Timer](skills/apple-timer/SKILL.md) | `/apple-timer` | `$apple-timer` | Sincronizar contador e arco | Transforme quinze minutos de leitura em um arco | [imagem](https://www.zanehoyer.com/#/focus/2) |
| 03.03 | [The Studio Bundle](skills/apple-bundle/SKILL.md) | `/apple-bundle` | `$apple-bundle` | Apresentar um pacote | Apresente um tablet com capa e caneta | [imagem](https://www.zanehoyer.com/#/focus/3) |
| 03.04 | [Hold to Confirm](skills/apple-hold/SKILL.md) | `/apple-hold` | `$apple-hold` | Confirmar por pressão | Demonstre a confirmação por pressão em um protótipo | [imagem](https://www.zanehoyer.com/#/focus/4) |
| 03.05 | [Listening Streak](skills/apple-streak/SKILL.md) | `/apple-streak` | `$apple-streak` | Mostrar frequência de uso | Celebre sete dias de treino com um contador | [imagem](https://www.zanehoyer.com/#/focus/5) |
| 03.06 | [Motion Suite](skills/apple-suite/SKILL.md) | `/apple-suite` | `$apple-suite` | Apresentar um conjunto de funções | Apresente seis ferramentas de desenho em duas linhas | [imagem](https://www.zanehoyer.com/#/focus/6) |
| 03.07 | [Made in Frame](skills/apple-category/SKILL.md) | `/apple-category` | `$apple-category` | Escolher uma categoria | Selecione retrato em uma biblioteca de fotos | [imagem](https://www.zanehoyer.com/#/focus/7) |
| 03.08 | [Modes Carousel](skills/apple-modes/SKILL.md) | `/apple-modes` | `$apple-modes` | Trocar de modo por gesto | Deslize entre os modos da câmera até noturno | [imagem](https://www.zanehoyer.com/#/focus/8) |
| 03.09 | [Gear Search](skills/apple-search/SKILL.md) | `/apple-search` | `$apple-search` | Pesquisar um catálogo visual | Procure um microfone entre os itens do estúdio | [imagem](https://www.zanehoyer.com/#/focus/9) |
| 03.10 | [Start a Project](skills/apple-menu/SKILL.md) | `/apple-menu` | `$apple-menu` | Abrir e fechar um menu | Abra o menu de projeto e destaque novo roteiro | [imagem](https://www.zanehoyer.com/#/focus/10) |

[Voltar aos estilos](#estilos)

<a name="grupo-doc3d"></a>

## 3D Documentary

Deixe um objeto físico conduzir a descoberta. Use escala reconhecível, luz de recorte e mudança de foco para revelar o contexto.

| ID | Skill e referência | Claude Code | Codex | Quando usar | Experimente com | Fonte |
| --- | --- | --- | --- | --- | --- | --- |
| 04.01 | [Book of the Oracle](skills/doc3d-oracle/SKILL.md) | `/doc3d-oracle` | `$doc3d-oracle` | Revelar um objeto raro | Uma bússola antiga emerge de um diário de bordo | [vídeo](https://www.zanehoyer.com/#/oracle/1) |
| 04.02 | [Alpine Rescue](skills/doc3d-rescue/SKILL.md) | `/doc3d-rescue` | `$doc3d-rescue` | Apresentar uma personagem selecionada | Apresente a socorrista de uma expedição fictícia | [imagem](https://www.zanehoyer.com/#/oracle/2) |
| 04.03 | [Summit Club](skills/doc3d-summit/SKILL.md) | `/doc3d-summit` | `$doc3d-summit` | Celebrar uma conquista em miniatura | Uma montanhista chega ao cume em miniatura | [imagem](https://www.zanehoyer.com/#/oracle/3) |
| 04.04 | [Signal 88](skills/doc3d-radio/SKILL.md) | `/doc3d-radio` | `$doc3d-radio` | Conectar aparelhos por um sinal | Siga o sinal do rádio até o alto-falante | [imagem](https://www.zanehoyer.com/#/oracle/4) |
| 04.05 | [The Last Rental](skills/doc3d-rental/SKILL.md) | `/doc3d-rental` | `$doc3d-rental` | Encontrar a exceção entre iguais | Encontre a única peça vermelha de uma coleção | [imagem](https://www.zanehoyer.com/#/oracle/5) |
| 04.06 | [Forest Arcade](skills/doc3d-arcade/SKILL.md) | `/doc3d-arcade` | `$doc3d-arcade` | Reativar algo abandonado | Reative uma cabine de jogos esquecida numa estufa | [imagem](https://www.zanehoyer.com/#/oracle/6) |
| 04.07 | [Pocket Racer](skills/doc3d-racer/SKILL.md) | `/doc3d-racer` | `$doc3d-racer` | Mostrar que um comando funciona | Mostre o que acontece ao girar o volante de brinquedo | [imagem](https://www.zanehoyer.com/#/oracle/7) |
| 04.08 | [Terminal 04](skills/doc3d-terminal/SKILL.md) | `/doc3d-terminal` | `$doc3d-terminal` | Revelar uma cena dentro de si | Mostre a sala de controle dentro de seu próprio monitor | [imagem](https://www.zanehoyer.com/#/oracle/8) |
| 04.09 | [The Surveyor](skills/doc3d-surveyor/SKILL.md) | `/doc3d-surveyor` | `$doc3d-surveyor` | Marcar um percurso de campo | Uma cientista acompanha os marcos da geleira | [imagem](https://www.zanehoyer.com/#/oracle/9) |
| 04.10 | [The Last Tape](skills/doc3d-tape/SKILL.md) | `/doc3d-tape` | `$doc3d-tape` | Reconstruir uma gravação | O gravador volta a tocar a fita da família | [imagem](https://www.zanehoyer.com/#/oracle/10) |

[Voltar aos estilos](#estilos)

<a name="grupo-map"></a>

## Maps

Comece por um ponto que dê escala e termine com a relação entre o ponto e o território. Escolha uma só convenção para cor e direção.

| ID | Skill e referência | Claude Code | Codex | Quando usar | Experimente com | Fonte |
| --- | --- | --- | --- | --- | --- | --- |
| 05.01 | [Eastern Mediterranean](skills/map-med/SKILL.md) | `/map-med` | `$map-med` | Localizar uma região pelo deslocamento | Parta de um veleiro e revele a baía no mapa | [vídeo](https://www.zanehoyer.com/#/atlas/1) |
| 05.02 | [Iceland After Dark](skills/map-iceland/SKILL.md) | `/map-iceland` | `$map-iceland` | Revelar um litoral | Ilumine o litoral de uma ilha ao anoitecer | [imagem](https://www.zanehoyer.com/#/atlas/2) |
| 05.03 | [Signal Acquired](skills/map-point/SKILL.md) | `/map-point` | `$map-point` | Destacar um ponto na vista aérea | Localize a estação de trem numa cidade imaginária | [imagem](https://www.zanehoyer.com/#/atlas/3) |
| 05.04 | [Australia](skills/map-coverage/SKILL.md) | `/map-coverage` | `$map-coverage` | Mostrar cobertura territorial | Revele as cidades atendidas usando a lista anexa | [imagem](https://www.zanehoyer.com/#/atlas/4) |
| 05.05 | [The Night Route](skills/map-route-night/SKILL.md) | `/map-route-night` | `$map-route-night` | Antecipar um trajeto | Mostre o caminho entre depósito e obra | [imagem](https://www.zanehoyer.com/#/atlas/5) |
| 05.06 | [Island Hop](skills/map-islands/SKILL.md) | `/map-islands` | `$map-islands` | Ligar escalas de uma viagem | Una as três escalas de uma viagem de barco | [imagem](https://www.zanehoyer.com/#/atlas/6) |
| 05.07 | [New Zealand](skills/map-relief/SKILL.md) | `/map-relief` | `$map-relief` | Destacar territórios separados | Compare as duas ilhas de um arquipélago | [imagem](https://www.zanehoyer.com/#/atlas/7) |
| 05.08 | [North Atlantic](skills/map-currents/SKILL.md) | `/map-currents` | `$map-currents` | Explicar um campo em movimento | Anime as correntes marinhas dos dados fornecidos | [imagem](https://www.zanehoyer.com/#/atlas/8) |
| 05.09 | [Paris In Relief](skills/map-paris/SKILL.md) | `/map-paris` | `$map-paris` | Transformar planta em maquete | Faça uma maquete do bairro crescer em torno do rio | [imagem](https://www.zanehoyer.com/#/atlas/9) |
| 05.10 | [The Italian Peninsula](skills/map-peninsula/SKILL.md) | `/map-peninsula` | `$map-peninsula` | Dar materialidade a uma região | Destaque a península e as ilhas em um mapa de papel | [imagem](https://www.zanehoyer.com/#/atlas/10) |

[Voltar aos estilos](#estilos)

<a name="grupo-story"></a>

## 2D Storytelling

Construa um pequeno acontecimento com uma intenção, um gesto e uma consequência. Use contraste de planos para estabelecer de onde vem a ação.

| ID | Skill e referência | Claude Code | Codex | Quando usar | Experimente com | Fonte |
| --- | --- | --- | --- | --- | --- | --- |
| 06.01 | [Signal in the Rain](skills/story-rain/SKILL.md) | `/story-rain` | `$story-rain` | Encenar contato à distância | Duas pessoas se reconhecem numa estação sob chuva | [vídeo](https://www.zanehoyer.com/#/neon/1) |
| 06.02 | [The Star Chart](skills/story-orbit/SKILL.md) | `/story-orbit` | `$story-orbit` | Apresentar alguém por uma órbita | Apresente uma astrônoma pelo reflexo de um planeta | [imagem](https://www.zanehoyer.com/#/neon/2) |
| 06.03 | [Greywater](skills/story-ferry/SKILL.md) | `/story-ferry` | `$story-ferry` | Narrar uma chegada | Um viajante chega ao último telefone do porto | [imagem](https://www.zanehoyer.com/#/neon/3) |
| 06.04 | [The Last Cinema](skills/story-cinema/SKILL.md) | `/story-cinema` | `$story-cinema` | Descobrir um local adormecido | O letreiro do antigo cinema volta a acender | [imagem](https://www.zanehoyer.com/#/neon/4) |
| 06.05 | [The First Flight](skills/story-flight/SKILL.md) | `/story-flight` | `$story-flight` | Abrir um capítulo | Use a sombra de um avião para abrir um capítulo | [imagem](https://www.zanehoyer.com/#/neon/5) |
| 06.06 | [The Last Broadcast](skills/story-radio/SKILL.md) | `/story-radio` | `$story-radio` | Comunicar que alguém escutou | Uma mensagem distante faz a operadora parar | [imagem](https://www.zanehoyer.com/#/neon/6) |
| 06.07 | [Four Tickets](skills/story-tickets/SKILL.md) | `/story-tickets` | `$story-tickets` | Explicar uma troca | Troque quatro bilhetes por uma entrada | [imagem](https://www.zanehoyer.com/#/neon/7) |
| 06.08 | [Chasing Light](skills/story-light/SKILL.md) | `/story-light` | `$story-light` | Sugerir vínculo sem diálogo | Dois amigos quase tocam as mãos na parede | [imagem](https://www.zanehoyer.com/#/neon/8) |
| 06.09 | [A Wall of Ice](skills/story-ice/SKILL.md) | `/story-ice` | `$story-ice` | Conduzir o olhar até uma lembrança | Uma foto de infância se revela por trás do reflexo | [imagem](https://www.zanehoyer.com/#/neon/9) |
| 06.10 | [Catch Vera](skills/story-chase/SKILL.md) | `/story-chase` | `$story-chase` | Fazer o título perseguir a ação | As letras perseguem uma ciclista na descida | [imagem](https://www.zanehoyer.com/#/neon/10) |

[Voltar aos estilos](#estilos)

<a name="grupo-saas"></a>

## Premium SaaS

Escolha uma tarefa do usuário. Mostre o estado anterior, a ação e o resultado em uma superfície de produto com profundidade discreta.

| ID | Skill e referência | Claude Code | Codex | Quando usar | Experimente com | Fonte |
| --- | --- | --- | --- | --- | --- | --- |
| 07.01 | [Zenith](skills/saas-zenith/SKILL.md) | `/saas-zenith` | `$saas-zenith` | Escolher uma ferramenta central | Destaque a ação de exportar entre oito atalhos | [vídeo](https://www.zanehoyer.com/#/zenith/1) |
| 07.02 | [Audience Growth](skills/saas-growth/SKILL.md) | `/saas-growth` | `$saas-growth` | Contar uma evolução | Conte a evolução das inscrições da planilha | [imagem](https://www.zanehoyer.com/#/zenith/2) |
| 07.03 | [Open Channel](skills/saas-channel/SKILL.md) | `/saas-channel` | `$saas-channel` | Ativar uma rede | Envie um aviso de teste a três equipes | [imagem](https://www.zanehoyer.com/#/zenith/3) |
| 07.04 | [Sound Pipeline](skills/saas-pipeline/SKILL.md) | `/saas-pipeline` | `$saas-pipeline` | Demonstrar uma transformação | Conecte uma consulta a um rascunho comercial | [imagem](https://www.zanehoyer.com/#/zenith/4) |
| 07.05 | [Triple Speed](skills/saas-speed/SKILL.md) | `/saas-speed` | `$saas-speed` | Revelar uma métrica | Revele o tempo de exportação medido no teste | [imagem](https://www.zanehoyer.com/#/zenith/5) |
| 07.06 | [Sound Library](skills/saas-library/SKILL.md) | `/saas-library` | `$saas-library` | Destacar uma seleção em acervo | Selecione duas amostras na coleção de áudio | [imagem](https://www.zanehoyer.com/#/zenith/6) |
| 07.07 | [Find a Moment](skills/saas-search/SKILL.md) | `/saas-search` | `$saas-search` | Mostrar uma consulta | Busque uma fala na transcrição da entrevista | [imagem](https://www.zanehoyer.com/#/zenith/7) |
| 07.08 | [Coastal Light](skills/saas-daylight/SKILL.md) | `/saas-daylight` | `$saas-daylight` | Comparar momentos do dia | Compare a mesma fachada em quatro horários | [imagem](https://www.zanehoyer.com/#/zenith/8) |
| 07.09 | [Northern Escapes](skills/saas-destinations/SKILL.md) | `/saas-destinations` | `$saas-destinations` | Destacar um destino | Escolha a última pousada de uma fileira | [imagem](https://www.zanehoyer.com/#/zenith/9) |
| 07.10 | [Fresh Pears](skills/saas-quantity/SKILL.md) | `/saas-quantity` | `$saas-quantity` | Responder a uma mudança de quantidade | Mude o pedido de uma para duas caixas de peras | [imagem](https://www.zanehoyer.com/#/zenith/10) |

[Voltar aos estilos](#estilos)

<a name="grupo-iman"></a>

## Iman Gadzhi Style

Traduza uma decisão abstrata em uma metáfora visual concreta. Recorte a silhueta com luz dirigida e escolha uma cor para a mudança.

| ID | Skill e referência | Claude Code | Codex | Quando usar | Experimente com | Fonte |
| --- | --- | --- | --- | --- | --- | --- |
| 08.01 | [Three Moves Ahead](skills/iman-cube/SKILL.md) | `/iman-cube` | `$iman-cube` | Traduzir planejamento em ação | Mostre como planejar três jogadas muda o resultado | [vídeo](https://www.zanehoyer.com/#/cube/1) |
| 08.02 | [Attention Drain](skills/iman-focus/SKILL.md) | `/iman-focus` | `$iman-focus` | Mostrar perda de atenção | Cada notificação consome um pouco de atenção | [imagem](https://www.zanehoyer.com/#/cube/2) |
| 08.03 | [Creative Block](skills/iman-block/SKILL.md) | `/iman-block` | `$iman-block` | Abrir com um obstáculo | Um caderno em branco interrompe uma grande ideia | [imagem](https://www.zanehoyer.com/#/cube/3) |
| 08.04 | [The Opening Move](skills/iman-opening/SKILL.md) | `/iman-opening` | `$iman-opening` | Ilustrar uma escolha estratégica | Mostre a escolha que abre uma nova rota | [imagem](https://www.zanehoyer.com/#/cube/4) |
| 08.05 | [Rare Elements](skills/iman-elements/SKILL.md) | `/iman-elements` | `$iman-elements` | Comparar três atributos | Compare preço, prazo e qualidade de uma proposta | [imagem](https://www.zanehoyer.com/#/cube/5) |
| 08.06 | [Three Channels](skills/iman-channels/SKILL.md) | `/iman-channels` | `$iman-channels` | Indicar uma sequência pendente | Mostre dois canais ativos e um aguardando conexão | [imagem](https://www.zanehoyer.com/#/cube/6) |
| 08.07 | [The Rough Cut](skills/iman-cut/SKILL.md) | `/iman-cut` | `$iman-cut` | Unificar entradas | Transforme voz, música e cena em uma montagem | [imagem](https://www.zanehoyer.com/#/cube/7) |
| 08.08 | [The Offer](skills/iman-offer/SKILL.md) | `/iman-offer` | `$iman-offer` | Ligar problema e proposta | Ligue a fila de pedidos à proposta de agendamento | [imagem](https://www.zanehoyer.com/#/cube/8) |
| 08.09 | [Proof of Concept](skills/iman-proof/SKILL.md) | `/iman-proof` | `$iman-proof` | Indicar estágio alcançado | Mostre a passagem do protótipo ao primeiro teste | [imagem](https://www.zanehoyer.com/#/cube/9) |
| 08.10 | [Audience Retention](skills/iman-retention/SKILL.md) | `/iman-retention` | `$iman-retention` | Interpretar retenção | Destaque na curva o ponto de queda de audiência | [imagem](https://www.zanehoyer.com/#/cube/10) |

[Voltar aos estilos](#estilos)

<a name="grupo-type"></a>

## Kinetic Text

Faça o movimento executar o sentido da frase. Escolha uma palavra de ênfase, uma direção dominante e uma pausa de leitura.

| ID | Skill e referência | Claude Code | Codex | Quando usar | Experimente com | Fonte |
| --- | --- | --- | --- | --- | --- | --- |
| 09.01 | [Keep the Rhythm](skills/type-rhythm/SKILL.md) | `/type-rhythm` | `$type-rhythm` | Editar no ritmo de uma frase | Corte as pausas ao ritmo da frase Menos espera, mais ação | [vídeo](https://www.zanehoyer.com/#/rhythm/1) |
| 09.02 | [An Idea Takes Shape](skills/type-idea/SKILL.md) | `/type-idea` | `$type-idea` | Completar uma ideia | Complete a frase Uma ideia ganha corpo | [imagem](https://www.zanehoyer.com/#/rhythm/2) |
| 09.03 | [Made to Move](skills/type-move/SKILL.md) | `/type-move` | `$type-move` | Dar impulso a um verbo | Dê impulso à palavra avançar | [imagem](https://www.zanehoyer.com/#/rhythm/3) |
| 09.04 | [The Right Angle](skills/type-angle/SKILL.md) | `/type-angle` | `$type-angle` | Revelar texto por geometria | Revele Novo ponto de vista com uma régua | [imagem](https://www.zanehoyer.com/#/rhythm/4) |
| 09.05 | [Every Cut Counts](skills/type-cut/SKILL.md) | `/type-cut` | `$type-cut` | Selecionar a palavra decisiva | Selecione apenas hoje em Comece hoje mesmo | [imagem](https://www.zanehoyer.com/#/rhythm/5) |
| 09.06 | [In Sync](skills/type-sync/SKILL.md) | `/type-sync` | `$type-sync` | Sincronizar controles | Sincronize os controles de Som em dia | [imagem](https://www.zanehoyer.com/#/rhythm/6) |
| 09.07 | [A Fresh Take](skills/type-ribbon/SKILL.md) | `/type-ribbon` | `$type-ribbon` | Apresentar uma assinatura | Desdobre a marca geométrica do coletivo | [imagem](https://www.zanehoyer.com/#/rhythm/7) |
| 09.08 | [Between Scenes](skills/type-scenes/SKILL.md) | `/type-scenes` | `$type-scenes` | Dar uma pausa contemplativa | Escreva Entre dois vales diante da serra | [imagem](https://www.zanehoyer.com/#/rhythm/8) |
| 09.09 | [First Draft](skills/type-draft/SKILL.md) | `/type-draft` | `$type-draft` | Mostrar o primeiro rascunho | Digite Primeiro ensaio e volte ao começo | [imagem](https://www.zanehoyer.com/#/rhythm/9) |
| 09.10 | [One Thousand](skills/type-1000/SKILL.md) | `/type-1000` | `$type-1000` | Celebrar um marco numérico | Celebre os primeiros mil livros doados | [imagem](https://www.zanehoyer.com/#/rhythm/10) |

[Voltar aos estilos](#estilos)

<a name="grupo-widget"></a>

## Widgets & Pop-Ups

Mostre uma mudança local clara. Escolha uma ação, um elemento móvel e um sinal inequívoco do estado final.

| ID | Skill e referência | Claude Code | Codex | Quando usar | Experimente com | Fonte |
| --- | --- | --- | --- | --- | --- | --- |
| 10.01 | [ZANEFLIX](skills/widget-stream/SKILL.md) | `/widget-stream` | `$widget-stream` | Abrir uma prévia sem corte | Do catálogo de cursos à primeira aula em tela cheia | [vídeo](https://www.zanehoyer.com/#/zaneflix/1) |
| 10.02 | [Travel Fund](skills/widget-wallet/SKILL.md) | `/widget-wallet` | `$widget-wallet` | Apresentar saldo e cartões | Mostre dois cartões fictícios e o saldo da viagem | [imagem](https://www.zanehoyer.com/#/zaneflix/2) |
| 10.03 | [Plays This Week](skills/widget-week/SKILL.md) | `/widget-week` | `$widget-week` | Ler uma semana em sete pontos | Marque os sete dias de visitas da semana | [imagem](https://www.zanehoyer.com/#/zaneflix/3) |
| 10.04 | [Astra Model Picker](skills/widget-picker/SKILL.md) | `/widget-picker` | `$widget-picker` | Escolher uma opção no menu | Selecione o modelo de relatório semanal | [imagem](https://www.zanehoyer.com/#/zaneflix/4) |
| 10.05 | [Autumn](skills/widget-autumn/SKILL.md) | `/widget-autumn` | `$widget-autumn` | Mostrar uma variação de temperatura | Mostre a temperatura passando de oito a doze graus | [imagem](https://www.zanehoyer.com/#/zaneflix/5) |
| 10.06 | [Field Kit](skills/widget-kit/SKILL.md) | `/widget-kit` | `$widget-kit` | Apresentar quatro peças | Abra quatro módulos do kit de gravação | [imagem](https://www.zanehoyer.com/#/zaneflix/6) |
| 10.07 | [Weekend Routes](skills/widget-routes/SKILL.md) | `/widget-routes` | `$widget-routes` | Abrir três alternativas | Ofereça três passeios em cartões de fotografia | [imagem](https://www.zanehoyer.com/#/zaneflix/7) |
| 10.08 | [Edit Modes](skills/widget-edit/SKILL.md) | `/widget-edit` | `$widget-edit` | Ativar a ferramenta central | Ative a tesoura na barra de edição | [imagem](https://www.zanehoyer.com/#/zaneflix/8) |
| 10.09 | [Night Mode](skills/widget-night/SKILL.md) | `/widget-night` | `$widget-night` | Trocar o tema da tela | Passe pelo automático até o modo noturno | [imagem](https://www.zanehoyer.com/#/zaneflix/9) |
| 10.10 | [Next Turn](skills/widget-turn/SKILL.md) | `/widget-turn` | `$widget-turn` | Antecipar a próxima curva | Antecipe uma conversão à esquerda em 350 metros | [imagem](https://www.zanehoyer.com/#/zaneflix/10) |

[Voltar aos estilos](#estilos)

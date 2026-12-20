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

As referências vêm da [Library of Viral Animations de Zane Hoyer](https://www.zanehoyer.com/). A organização em pastas e o índice de comandos seguem o [projeto de Artem Novitckii](https://github.com/artemnovitckii/claude-animation-skills). Esta coleção independente usa modelos de prompt novos em português. O título de cada skill abre as instruções. Abaixo dele, use o comando com `/` no Claude Code ou com `$` no Codex.

**Clique na miniatura** para abrir o vídeo ou a imagem em alta resolução. As 100 prévias são imagens estáticas carregadas do site de Zane Hoyer. O link abaixo dos comandos leva ao prompt original.

As dez referências com **vídeo** foram examinadas por amostragem. Nas demais 90, a **imagem** mostra a composição e o prompt descreve o movimento. A última coluna traz uma sugestão de uso e uma ideia para experimentar. Veja [método, limites e créditos](docs/fontes.md).

<a name="grupo-vox"></a>

## Vox Documentary

Relate um fato por meio de uma peça de arquivo. Dê ao papel uma textura discreta, use uma única cor de marcação e aproxime a câmera da evidência que muda a leitura.

| ID | Prévia | Skill e comandos | Quando usar e exemplo |
| --- | :---: | --- | --- |
| 01.01 | [<img src="https://www.zanehoyer.com/media/banking.jpg" alt="Prévia de The Birth of Banking" width="256">](https://www.zanehoyer.com/media/banking.mp4?v=silent5) | **[The Birth of Banking](skills/vox-banking/SKILL.md)**<br>`/vox-banking`<br>`$vox-banking`<br>[vídeo e prompt](https://www.zanehoyer.com/#/banking/1) | **Abrir um caso com documentos**<br>Como nasceu a feira do bairro em recortes de jornal |
| 01.02 | [<img src="https://www.zanehoyer.com/media/the-aviator-sm.jpg" alt="Prévia de The Aviator" width="256">](https://www.zanehoyer.com/sources/the-aviator.png) | **[The Aviator](skills/vox-aviator/SKILL.md)**<br>`/vox-aviator`<br>`$vox-aviator`<br>[imagem e prompt](https://www.zanehoyer.com/#/banking/2) | **Biografia entre duas datas**<br>A trajetória da primeira piloto da nossa escola |
| 01.03 | [<img src="https://www.zanehoyer.com/media/after-sunset-sm.jpg" alt="Prévia de After Sunset" width="256">](https://www.zanehoyer.com/sources/after-sunset.png) | **[After Sunset](skills/vox-sunset/SKILL.md)**<br>`/vox-sunset`<br>`$vox-sunset`<br>[imagem e prompt](https://www.zanehoyer.com/#/banking/3) | **Comparar duas séries**<br>Compare o consumo de energia de duas casas ao anoitecer |
| 01.04 | [<img src="https://www.zanehoyer.com/media/market-turmoil-sm.jpg" alt="Prévia de Market Turmoil" width="256">](https://www.zanehoyer.com/sources/market-turmoil.png) | **[Market Turmoil](skills/vox-news/SKILL.md)**<br>`/vox-news`<br>`$vox-news`<br>[imagem e prompt](https://www.zanehoyer.com/#/banking/4) | **Destacar um trecho de notícia**<br>Destaque o prazo no comunicado que anexei |
| 01.05 | [<img src="https://www.zanehoyer.com/media/the-catch-sm.jpg" alt="Prévia de The Catch" width="256">](https://www.zanehoyer.com/sources/the-catch.png) | **[The Catch](skills/vox-catch/SKILL.md)**<br>`/vox-catch`<br>`$vox-catch`<br>[imagem e prompt](https://www.zanehoyer.com/#/banking/5) | **Revelar partes de um todo**<br>Desmonte uma câmera e identifique as lentes |
| 01.06 | [<img src="https://www.zanehoyer.com/media/on-air-sm.jpg" alt="Prévia de On Air" width="256">](https://www.zanehoyer.com/sources/on-air.png) | **[On Air](skills/vox-air/SKILL.md)**<br>`/vox-air`<br>`$vox-air`<br>[imagem e prompt](https://www.zanehoyer.com/#/banking/6) | **Repartir tempo ou quantidade**<br>Reparta uma hora entre pesquisa, gravação e edição |
| 01.07 | [<img src="https://www.zanehoyer.com/media/sounding-line-sm.jpg" alt="Prévia de Sounding Line" width="256">](https://www.zanehoyer.com/sources/sounding-line.png) | **[Sounding Line](skills/vox-depth/SKILL.md)**<br>`/vox-depth`<br>`$vox-depth`<br>[imagem e prompt](https://www.zanehoyer.com/#/banking/7) | **Explicar uma medição**<br>Mostre como o sonar mede a profundidade de um lago |
| 01.08 | [<img src="https://www.zanehoyer.com/media/the-festival-split-sm.jpg" alt="Prévia de The Festival Split" width="256">](https://www.zanehoyer.com/sources/the-festival-split.png) | **[The Festival Split](skills/vox-budget/SKILL.md)**<br>`/vox-budget`<br>`$vox-budget`<br>[imagem e prompt](https://www.zanehoyer.com/#/banking/8) | **Distribuir orçamento**<br>Divida cem fichas entre palco, som e luz |
| 01.09 | [<img src="https://www.zanehoyer.com/media/the-night-shift-v6-sm.jpg" alt="Prévia de The Night Shift" width="256">](https://www.zanehoyer.com/sources/the-night-shift-v6.jpg) | **[The Night Shift](skills/vox-shift/SKILL.md)**<br>`/vox-shift`<br>`$vox-shift`<br>[imagem e prompt](https://www.zanehoyer.com/#/banking/9) | **Apresentar uma dupla**<br>Apresente a dupla que mantém a fábrica acordada |
| 01.10 | [<img src="https://www.zanehoyer.com/media/two-careers-v6-sm.jpg" alt="Prévia de Two Careers" width="256">](https://www.zanehoyer.com/sources/two-careers-v6.jpg) | **[Two Careers](skills/vox-careers/SKILL.md)**<br>`/vox-careers`<br>`$vox-careers`<br>[imagem e prompt](https://www.zanehoyer.com/#/banking/10) | **Trajetórias paralelas**<br>Compare as temporadas de dois atletas fictícios |

[Voltar aos estilos](#estilos)

<a name="grupo-diagram"></a>

## Diagram Explainers

Transforme uma pergunta em relações visíveis. Escolha um percurso de leitura e faça cada anotação nascer da pista anterior.

| ID | Prévia | Skill e comandos | Quando usar e exemplo |
| --- | :---: | --- | --- |
| 02.01 | [<img src="https://www.zanehoyer.com/media/notebook.jpg" alt="Prévia de Anatomy Notebook" width="256">](https://www.zanehoyer.com/media/notebook.mp4?v=silent5) | **[Anatomy Notebook](skills/diagram-anatomy/SKILL.md)**<br>`/diagram-anatomy`<br>`$diagram-anatomy`<br>[vídeo e prompt](https://www.zanehoyer.com/#/notebook/1) | **Introduzir uma pergunta de pesquisa**<br>Por que as folhas mudam de cor no outono? |
| 02.02 | [<img src="https://www.zanehoyer.com/media/the-lost-expedition-v6-sm.jpg" alt="Prévia de The Lost Expedition" width="256">](https://www.zanehoyer.com/sources/the-lost-expedition-v6.jpg) | **[The Lost Expedition](skills/diagram-clues/SKILL.md)**<br>`/diagram-clues`<br>`$diagram-clues`<br>[imagem e prompt](https://www.zanehoyer.com/#/notebook/2) | **Reconstruir pistas em ordem**<br>Quatro fotos explicam o sumiço de uma bicicleta |
| 02.03 | [<img src="https://www.zanehoyer.com/media/weekend-log-sm.jpg" alt="Prévia de Weekend Log" width="256">](https://www.zanehoyer.com/sources/weekend-log.png) | **[Weekend Log](skills/diagram-log/SKILL.md)**<br>`/diagram-log`<br>`$diagram-log`<br>[imagem e prompt](https://www.zanehoyer.com/#/notebook/3) | **Diário ou retrospectiva**<br>Um sábado de campo em três fotos e uma lista |
| 02.04 | [<img src="https://www.zanehoyer.com/media/from-script-to-screen-sm.jpg" alt="Prévia de From Script to Screen" width="256">](https://www.zanehoyer.com/sources/from-script-to-screen.png) | **[From Script to Screen](skills/diagram-timeline/SKILL.md)**<br>`/diagram-timeline`<br>`$diagram-timeline`<br>[imagem e prompt](https://www.zanehoyer.com/#/notebook/4) | **Cronologia de marcos**<br>Do primeiro rascunho ao lançamento do podcast |
| 02.05 | [<img src="https://www.zanehoyer.com/media/desert-archive-sm.jpg" alt="Prévia de Desert Archive" width="256">](https://www.zanehoyer.com/sources/desert-archive.png) | **[Desert Archive](skills/diagram-compass/SKILL.md)**<br>`/diagram-compass`<br>`$diagram-compass`<br>[imagem e prompt](https://www.zanehoyer.com/#/notebook/5) | **Expedição com destino**<br>De um abrigo até o pico pelo mapa da trilha |
| 02.06 | [<img src="https://www.zanehoyer.com/media/rainbow-trout-sm.jpg" alt="Prévia de Rainbow Trout" width="256">](https://www.zanehoyer.com/sources/rainbow-trout.png) | **[Rainbow Trout](skills/diagram-trout/SKILL.md)**<br>`/diagram-trout`<br>`$diagram-trout`<br>[imagem e prompt](https://www.zanehoyer.com/#/notebook/6) | **Ficha ilustrada de espécie ou peça**<br>Faça uma prancha sobre as asas da libélula |
| 02.07 | [<img src="https://www.zanehoyer.com/media/the-editing-process-sm.jpg" alt="Prévia de The Editing Process" width="256">](https://www.zanehoyer.com/sources/the-editing-process.png) | **[The Editing Process](skills/diagram-flow/SKILL.md)**<br>`/diagram-flow`<br>`$diagram-flow`<br>[imagem e prompt](https://www.zanehoyer.com/#/notebook/7) | **Caminhos que se juntam**<br>Como texto e áudio viram uma aula |
| 02.08 | [<img src="https://www.zanehoyer.com/media/the-shoot-schedule-sm.jpg" alt="Prévia de The Shoot Schedule" width="256">](https://www.zanehoyer.com/sources/the-shoot-schedule.png) | **[The Shoot Schedule](skills/diagram-schedule/SKILL.md)**<br>`/diagram-schedule`<br>`$diagram-schedule`<br>[imagem e prompt](https://www.zanehoyer.com/#/notebook/8) | **Cronograma com sobreposição**<br>Mostre onde gravação e edição se sobrepõem |
| 02.09 | [<img src="https://www.zanehoyer.com/media/the-last-signal-v6-sm.jpg" alt="Prévia de The Last Signal" width="256">](https://www.zanehoyer.com/sources/the-last-signal-v6.jpg) | **[The Last Signal](skills/diagram-signal/SKILL.md)**<br>`/diagram-signal`<br>`$diagram-signal`<br>[imagem e prompt](https://www.zanehoyer.com/#/notebook/9) | **Investigar uma falha**<br>Em qual elo a encomenda saiu da rota? |
| 02.10 | [<img src="https://www.zanehoyer.com/media/city-in-bloom-sm.jpg" alt="Prévia de City In Bloom" width="256">](https://www.zanehoyer.com/sources/city-in-bloom.png) | **[City In Bloom](skills/diagram-goals/SKILL.md)**<br>`/diagram-goals`<br>`$diagram-goals`<br>[imagem e prompt](https://www.zanehoyer.com/#/notebook/10) | **Progresso de metas**<br>Mostre o avanço de três metas da horta coletiva |

[Voltar aos estilos](#estilos)

<a name="grupo-apple"></a>

## Apple Style

Isole o produto e trabalhe com respiro, cantos consistentes e luz ampla. A reação do componente deve explicar o gesto.

| ID | Prévia | Skill e comandos | Quando usar e exemplo |
| --- | :---: | --- | --- |
| 03.01 | [<img src="https://www.zanehoyer.com/media/focus.jpg" alt="Prévia de Time to Work" width="256">](https://www.zanehoyer.com/media/focus.mp4?v=silent5) | **[Time to Work](skills/apple-work/SKILL.md)**<br>`/apple-work`<br>`$apple-work`<br>[vídeo e prompt](https://www.zanehoyer.com/#/focus/1) | **Anunciar uma ativação**<br>Mostre um alerta de obra surgindo no telefone |
| 03.02 | [<img src="https://www.zanehoyer.com/media/focus-timer-sm.jpg" alt="Prévia de Focus Timer" width="256">](https://www.zanehoyer.com/sources/focus-timer.png) | **[Focus Timer](skills/apple-timer/SKILL.md)**<br>`/apple-timer`<br>`$apple-timer`<br>[imagem e prompt](https://www.zanehoyer.com/#/focus/2) | **Sincronizar contador e arco**<br>Transforme quinze minutos de leitura em um arco |
| 03.03 | [<img src="https://www.zanehoyer.com/media/the-studio-bundle-sm.jpg" alt="Prévia de The Studio Bundle" width="256">](https://www.zanehoyer.com/sources/the-studio-bundle.png) | **[The Studio Bundle](skills/apple-bundle/SKILL.md)**<br>`/apple-bundle`<br>`$apple-bundle`<br>[imagem e prompt](https://www.zanehoyer.com/#/focus/3) | **Apresentar um pacote**<br>Apresente um tablet com capa e caneta |
| 03.04 | [<img src="https://www.zanehoyer.com/media/hold-to-confirm-sm.jpg" alt="Prévia de Hold to Confirm" width="256">](https://www.zanehoyer.com/sources/hold-to-confirm.png) | **[Hold to Confirm](skills/apple-hold/SKILL.md)**<br>`/apple-hold`<br>`$apple-hold`<br>[imagem e prompt](https://www.zanehoyer.com/#/focus/4) | **Confirmar por pressão**<br>Demonstre a confirmação por pressão em um protótipo |
| 03.05 | [<img src="https://www.zanehoyer.com/media/listening-streak-sm.jpg" alt="Prévia de Listening Streak" width="256">](https://www.zanehoyer.com/sources/listening-streak.png) | **[Listening Streak](skills/apple-streak/SKILL.md)**<br>`/apple-streak`<br>`$apple-streak`<br>[imagem e prompt](https://www.zanehoyer.com/#/focus/5) | **Mostrar frequência de uso**<br>Celebre sete dias de treino com um contador |
| 03.06 | [<img src="https://www.zanehoyer.com/media/motion-suite-sm.jpg" alt="Prévia de Motion Suite" width="256">](https://www.zanehoyer.com/sources/motion-suite.png) | **[Motion Suite](skills/apple-suite/SKILL.md)**<br>`/apple-suite`<br>`$apple-suite`<br>[imagem e prompt](https://www.zanehoyer.com/#/focus/6) | **Apresentar um conjunto de funções**<br>Apresente seis ferramentas de desenho em duas linhas |
| 03.07 | [<img src="https://www.zanehoyer.com/media/made-in-frame-sm.jpg" alt="Prévia de Made in Frame" width="256">](https://www.zanehoyer.com/sources/made-in-frame.png) | **[Made in Frame](skills/apple-category/SKILL.md)**<br>`/apple-category`<br>`$apple-category`<br>[imagem e prompt](https://www.zanehoyer.com/#/focus/7) | **Escolher uma categoria**<br>Selecione retrato em uma biblioteca de fotos |
| 03.08 | [<img src="https://www.zanehoyer.com/media/modes-carousel-sm.jpg" alt="Prévia de Modes Carousel" width="256">](https://www.zanehoyer.com/sources/modes-carousel.png) | **[Modes Carousel](skills/apple-modes/SKILL.md)**<br>`/apple-modes`<br>`$apple-modes`<br>[imagem e prompt](https://www.zanehoyer.com/#/focus/8) | **Trocar de modo por gesto**<br>Deslize entre os modos da câmera até noturno |
| 03.09 | [<img src="https://www.zanehoyer.com/media/gear-search-sm.jpg" alt="Prévia de Gear Search" width="256">](https://www.zanehoyer.com/sources/gear-search.png) | **[Gear Search](skills/apple-search/SKILL.md)**<br>`/apple-search`<br>`$apple-search`<br>[imagem e prompt](https://www.zanehoyer.com/#/focus/9) | **Pesquisar um catálogo visual**<br>Procure um microfone entre os itens do estúdio |
| 03.10 | [<img src="https://www.zanehoyer.com/media/start-a-project-sm.jpg" alt="Prévia de Start a Project" width="256">](https://www.zanehoyer.com/sources/start-a-project.png) | **[Start a Project](skills/apple-menu/SKILL.md)**<br>`/apple-menu`<br>`$apple-menu`<br>[imagem e prompt](https://www.zanehoyer.com/#/focus/10) | **Abrir e fechar um menu**<br>Abra o menu de projeto e destaque novo roteiro |

[Voltar aos estilos](#estilos)

<a name="grupo-doc3d"></a>

## 3D Documentary

Deixe um objeto físico conduzir a descoberta. Use escala reconhecível, luz de recorte e mudança de foco para revelar o contexto.

| ID | Prévia | Skill e comandos | Quando usar e exemplo |
| --- | :---: | --- | --- |
| 04.01 | [<img src="https://www.zanehoyer.com/media/oracle.jpg" alt="Prévia de Book of the Oracle" width="256">](https://www.zanehoyer.com/media/oracle.mp4?v=silent5) | **[Book of the Oracle](skills/doc3d-oracle/SKILL.md)**<br>`/doc3d-oracle`<br>`$doc3d-oracle`<br>[vídeo e prompt](https://www.zanehoyer.com/#/oracle/1) | **Revelar um objeto raro**<br>Uma bússola antiga emerge de um diário de bordo |
| 04.02 | [<img src="https://www.zanehoyer.com/media/alpine-rescue-sm.jpg" alt="Prévia de Alpine Rescue" width="256">](https://www.zanehoyer.com/sources/alpine-rescue.png) | **[Alpine Rescue](skills/doc3d-rescue/SKILL.md)**<br>`/doc3d-rescue`<br>`$doc3d-rescue`<br>[imagem e prompt](https://www.zanehoyer.com/#/oracle/2) | **Apresentar uma personagem selecionada**<br>Apresente a socorrista de uma expedição fictícia |
| 04.03 | [<img src="https://www.zanehoyer.com/media/summit-club-sm.jpg" alt="Prévia de Summit Club" width="256">](https://www.zanehoyer.com/sources/summit-club.png) | **[Summit Club](skills/doc3d-summit/SKILL.md)**<br>`/doc3d-summit`<br>`$doc3d-summit`<br>[imagem e prompt](https://www.zanehoyer.com/#/oracle/3) | **Celebrar uma conquista em miniatura**<br>Uma montanhista chega ao cume em miniatura |
| 04.04 | [<img src="https://www.zanehoyer.com/media/signal-88-v6-sm.jpg" alt="Prévia de Signal 88" width="256">](https://www.zanehoyer.com/sources/signal-88-v6.jpg) | **[Signal 88](skills/doc3d-radio/SKILL.md)**<br>`/doc3d-radio`<br>`$doc3d-radio`<br>[imagem e prompt](https://www.zanehoyer.com/#/oracle/4) | **Conectar aparelhos por um sinal**<br>Siga o sinal do rádio até o alto-falante |
| 04.05 | [<img src="https://www.zanehoyer.com/media/the-last-rental-v6-sm.jpg" alt="Prévia de The Last Rental" width="256">](https://www.zanehoyer.com/sources/the-last-rental-v6.jpg) | **[The Last Rental](skills/doc3d-rental/SKILL.md)**<br>`/doc3d-rental`<br>`$doc3d-rental`<br>[imagem e prompt](https://www.zanehoyer.com/#/oracle/5) | **Encontrar a exceção entre iguais**<br>Encontre a única peça vermelha de uma coleção |
| 04.06 | [<img src="https://www.zanehoyer.com/media/forest-arcade-sm.jpg" alt="Prévia de Forest Arcade" width="256">](https://www.zanehoyer.com/sources/forest-arcade.png) | **[Forest Arcade](skills/doc3d-arcade/SKILL.md)**<br>`/doc3d-arcade`<br>`$doc3d-arcade`<br>[imagem e prompt](https://www.zanehoyer.com/#/oracle/6) | **Reativar algo abandonado**<br>Reative uma cabine de jogos esquecida numa estufa |
| 04.07 | [<img src="https://www.zanehoyer.com/media/pocket-racer-v6-sm.jpg" alt="Prévia de Pocket Racer" width="256">](https://www.zanehoyer.com/sources/pocket-racer-v6.jpg) | **[Pocket Racer](skills/doc3d-racer/SKILL.md)**<br>`/doc3d-racer`<br>`$doc3d-racer`<br>[imagem e prompt](https://www.zanehoyer.com/#/oracle/7) | **Mostrar que um comando funciona**<br>Mostre o que acontece ao girar o volante de brinquedo |
| 04.08 | [<img src="https://www.zanehoyer.com/media/terminal-04-v6-sm.jpg" alt="Prévia de Terminal 04" width="256">](https://www.zanehoyer.com/sources/terminal-04-v6.jpg) | **[Terminal 04](skills/doc3d-terminal/SKILL.md)**<br>`/doc3d-terminal`<br>`$doc3d-terminal`<br>[imagem e prompt](https://www.zanehoyer.com/#/oracle/8) | **Revelar uma cena dentro de si**<br>Mostre a sala de controle dentro de seu próprio monitor |
| 04.09 | [<img src="https://www.zanehoyer.com/media/the-surveyor-sm.jpg" alt="Prévia de The Surveyor" width="256">](https://www.zanehoyer.com/sources/the-surveyor.png) | **[The Surveyor](skills/doc3d-surveyor/SKILL.md)**<br>`/doc3d-surveyor`<br>`$doc3d-surveyor`<br>[imagem e prompt](https://www.zanehoyer.com/#/oracle/9) | **Marcar um percurso de campo**<br>Uma cientista acompanha os marcos da geleira |
| 04.10 | [<img src="https://www.zanehoyer.com/media/the-last-tape-sm.jpg" alt="Prévia de The Last Tape" width="256">](https://www.zanehoyer.com/sources/the-last-tape.png) | **[The Last Tape](skills/doc3d-tape/SKILL.md)**<br>`/doc3d-tape`<br>`$doc3d-tape`<br>[imagem e prompt](https://www.zanehoyer.com/#/oracle/10) | **Reconstruir uma gravação**<br>O gravador volta a tocar a fita da família |

[Voltar aos estilos](#estilos)

<a name="grupo-map"></a>

## Maps

Comece por um ponto que dê escala e termine com a relação entre o ponto e o território. Escolha uma só convenção para cor e direção.

| ID | Prévia | Skill e comandos | Quando usar e exemplo |
| --- | :---: | --- | --- |
| 05.01 | [<img src="https://www.zanehoyer.com/media/atlas.jpg" alt="Prévia de Eastern Mediterranean" width="256">](https://www.zanehoyer.com/media/atlas.mp4?v=silent5) | **[Eastern Mediterranean](skills/map-med/SKILL.md)**<br>`/map-med`<br>`$map-med`<br>[vídeo e prompt](https://www.zanehoyer.com/#/atlas/1) | **Localizar uma região pelo deslocamento**<br>Parta de um veleiro e revele a baía no mapa |
| 05.02 | [<img src="https://www.zanehoyer.com/media/iceland-after-dark-sm.jpg" alt="Prévia de Iceland After Dark" width="256">](https://www.zanehoyer.com/sources/iceland-after-dark.png) | **[Iceland After Dark](skills/map-iceland/SKILL.md)**<br>`/map-iceland`<br>`$map-iceland`<br>[imagem e prompt](https://www.zanehoyer.com/#/atlas/2) | **Revelar um litoral**<br>Ilumine o litoral de uma ilha ao anoitecer |
| 05.03 | [<img src="https://www.zanehoyer.com/media/signal-acquired-v6-sm.jpg" alt="Prévia de Signal Acquired" width="256">](https://www.zanehoyer.com/sources/signal-acquired-v6.jpg) | **[Signal Acquired](skills/map-point/SKILL.md)**<br>`/map-point`<br>`$map-point`<br>[imagem e prompt](https://www.zanehoyer.com/#/atlas/3) | **Destacar um ponto na vista aérea**<br>Localize a estação de trem numa cidade imaginária |
| 05.04 | [<img src="https://www.zanehoyer.com/media/australia-sm.jpg" alt="Prévia de Australia" width="256">](https://www.zanehoyer.com/sources/australia.png) | **[Australia](skills/map-coverage/SKILL.md)**<br>`/map-coverage`<br>`$map-coverage`<br>[imagem e prompt](https://www.zanehoyer.com/#/atlas/4) | **Mostrar cobertura territorial**<br>Revele as cidades atendidas usando a lista anexa |
| 05.05 | [<img src="https://www.zanehoyer.com/media/the-night-route-sm.jpg" alt="Prévia de The Night Route" width="256">](https://www.zanehoyer.com/sources/the-night-route.png) | **[The Night Route](skills/map-route-night/SKILL.md)**<br>`/map-route-night`<br>`$map-route-night`<br>[imagem e prompt](https://www.zanehoyer.com/#/atlas/5) | **Antecipar um trajeto**<br>Mostre o caminho entre depósito e obra |
| 05.06 | [<img src="https://www.zanehoyer.com/media/island-hop-sm.jpg" alt="Prévia de Island Hop" width="256">](https://www.zanehoyer.com/sources/island-hop.png) | **[Island Hop](skills/map-islands/SKILL.md)**<br>`/map-islands`<br>`$map-islands`<br>[imagem e prompt](https://www.zanehoyer.com/#/atlas/6) | **Ligar escalas de uma viagem**<br>Una as três escalas de uma viagem de barco |
| 05.07 | [<img src="https://www.zanehoyer.com/media/new-zealand-sm.jpg" alt="Prévia de New Zealand" width="256">](https://www.zanehoyer.com/sources/new-zealand.png) | **[New Zealand](skills/map-relief/SKILL.md)**<br>`/map-relief`<br>`$map-relief`<br>[imagem e prompt](https://www.zanehoyer.com/#/atlas/7) | **Destacar territórios separados**<br>Compare as duas ilhas de um arquipélago |
| 05.08 | [<img src="https://www.zanehoyer.com/media/north-atlantic-sm.jpg" alt="Prévia de North Atlantic" width="256">](https://www.zanehoyer.com/sources/north-atlantic.png) | **[North Atlantic](skills/map-currents/SKILL.md)**<br>`/map-currents`<br>`$map-currents`<br>[imagem e prompt](https://www.zanehoyer.com/#/atlas/8) | **Explicar um campo em movimento**<br>Anime as correntes marinhas dos dados fornecidos |
| 05.09 | [<img src="https://www.zanehoyer.com/media/paris-in-relief-sm.jpg" alt="Prévia de Paris In Relief" width="256">](https://www.zanehoyer.com/sources/paris-in-relief.png) | **[Paris In Relief](skills/map-paris/SKILL.md)**<br>`/map-paris`<br>`$map-paris`<br>[imagem e prompt](https://www.zanehoyer.com/#/atlas/9) | **Transformar planta em maquete**<br>Faça uma maquete do bairro crescer em torno do rio |
| 05.10 | [<img src="https://www.zanehoyer.com/media/the-italian-peninsula-sm.jpg" alt="Prévia de The Italian Peninsula" width="256">](https://www.zanehoyer.com/sources/the-italian-peninsula.png) | **[The Italian Peninsula](skills/map-peninsula/SKILL.md)**<br>`/map-peninsula`<br>`$map-peninsula`<br>[imagem e prompt](https://www.zanehoyer.com/#/atlas/10) | **Dar materialidade a uma região**<br>Destaque a península e as ilhas em um mapa de papel |

[Voltar aos estilos](#estilos)

<a name="grupo-story"></a>

## 2D Storytelling

Construa um pequeno acontecimento com uma intenção, um gesto e uma consequência. Use contraste de planos para estabelecer de onde vem a ação.

| ID | Prévia | Skill e comandos | Quando usar e exemplo |
| --- | :---: | --- | --- |
| 06.01 | [<img src="https://www.zanehoyer.com/media/neon.jpg" alt="Prévia de Signal in the Rain" width="256">](https://www.zanehoyer.com/media/neon.mp4?v=silent5) | **[Signal in the Rain](skills/story-rain/SKILL.md)**<br>`/story-rain`<br>`$story-rain`<br>[vídeo e prompt](https://www.zanehoyer.com/#/neon/1) | **Encenar contato à distância**<br>Duas pessoas se reconhecem numa estação sob chuva |
| 06.02 | [<img src="https://www.zanehoyer.com/media/the-star-chart-sm.jpg" alt="Prévia de The Star Chart" width="256">](https://www.zanehoyer.com/sources/the-star-chart.jpg) | **[The Star Chart](skills/story-orbit/SKILL.md)**<br>`/story-orbit`<br>`$story-orbit`<br>[imagem e prompt](https://www.zanehoyer.com/#/neon/2) | **Apresentar alguém por uma órbita**<br>Apresente uma astrônoma pelo reflexo de um planeta |
| 06.03 | [<img src="https://www.zanehoyer.com/media/greywater-sm.jpg" alt="Prévia de Greywater" width="256">](https://www.zanehoyer.com/sources/greywater.jpg) | **[Greywater](skills/story-ferry/SKILL.md)**<br>`/story-ferry`<br>`$story-ferry`<br>[imagem e prompt](https://www.zanehoyer.com/#/neon/3) | **Narrar uma chegada**<br>Um viajante chega ao último telefone do porto |
| 06.04 | [<img src="https://www.zanehoyer.com/media/the-last-cinema-sm.jpg" alt="Prévia de The Last Cinema" width="256">](https://www.zanehoyer.com/sources/the-last-cinema.jpg) | **[The Last Cinema](skills/story-cinema/SKILL.md)**<br>`/story-cinema`<br>`$story-cinema`<br>[imagem e prompt](https://www.zanehoyer.com/#/neon/4) | **Descobrir um local adormecido**<br>O letreiro do antigo cinema volta a acender |
| 06.05 | [<img src="https://www.zanehoyer.com/media/the-first-flight-sm.jpg" alt="Prévia de The First Flight" width="256">](https://www.zanehoyer.com/sources/the-first-flight.jpg) | **[The First Flight](skills/story-flight/SKILL.md)**<br>`/story-flight`<br>`$story-flight`<br>[imagem e prompt](https://www.zanehoyer.com/#/neon/5) | **Abrir um capítulo**<br>Use a sombra de um avião para abrir um capítulo |
| 06.06 | [<img src="https://www.zanehoyer.com/media/the-last-broadcast-sm.jpg" alt="Prévia de The Last Broadcast" width="256">](https://www.zanehoyer.com/sources/the-last-broadcast.jpg) | **[The Last Broadcast](skills/story-radio/SKILL.md)**<br>`/story-radio`<br>`$story-radio`<br>[imagem e prompt](https://www.zanehoyer.com/#/neon/6) | **Comunicar que alguém escutou**<br>Uma mensagem distante faz a operadora parar |
| 06.07 | [<img src="https://www.zanehoyer.com/media/four-tickets-sm.jpg" alt="Prévia de Four Tickets" width="256">](https://www.zanehoyer.com/sources/four-tickets.jpg) | **[Four Tickets](skills/story-tickets/SKILL.md)**<br>`/story-tickets`<br>`$story-tickets`<br>[imagem e prompt](https://www.zanehoyer.com/#/neon/7) | **Explicar uma troca**<br>Troque quatro bilhetes por uma entrada |
| 06.08 | [<img src="https://www.zanehoyer.com/media/chasing-light-sm.jpg" alt="Prévia de Chasing Light" width="256">](https://www.zanehoyer.com/sources/chasing-light.jpg) | **[Chasing Light](skills/story-light/SKILL.md)**<br>`/story-light`<br>`$story-light`<br>[imagem e prompt](https://www.zanehoyer.com/#/neon/8) | **Sugerir vínculo sem diálogo**<br>Dois amigos quase tocam as mãos na parede |
| 06.09 | [<img src="https://www.zanehoyer.com/media/a-wall-of-ice-sm.jpg" alt="Prévia de A Wall of Ice" width="256">](https://www.zanehoyer.com/sources/a-wall-of-ice.jpg) | **[A Wall of Ice](skills/story-ice/SKILL.md)**<br>`/story-ice`<br>`$story-ice`<br>[imagem e prompt](https://www.zanehoyer.com/#/neon/9) | **Conduzir o olhar até uma lembrança**<br>Uma foto de infância se revela por trás do reflexo |
| 06.10 | [<img src="https://www.zanehoyer.com/media/catch-vera-sm.jpg" alt="Prévia de Catch Vera" width="256">](https://www.zanehoyer.com/sources/catch-vera.jpg) | **[Catch Vera](skills/story-chase/SKILL.md)**<br>`/story-chase`<br>`$story-chase`<br>[imagem e prompt](https://www.zanehoyer.com/#/neon/10) | **Fazer o título perseguir a ação**<br>As letras perseguem uma ciclista na descida |

[Voltar aos estilos](#estilos)

<a name="grupo-saas"></a>

## Premium SaaS

Escolha uma tarefa do usuário. Mostre o estado anterior, a ação e o resultado em uma superfície de produto com profundidade discreta.

| ID | Prévia | Skill e comandos | Quando usar e exemplo |
| --- | :---: | --- | --- |
| 07.01 | [<img src="https://www.zanehoyer.com/media/zenith.jpg" alt="Prévia de Zenith" width="256">](https://www.zanehoyer.com/media/zenith.mp4?v=silent5) | **[Zenith](skills/saas-zenith/SKILL.md)**<br>`/saas-zenith`<br>`$saas-zenith`<br>[vídeo e prompt](https://www.zanehoyer.com/#/zenith/1) | **Escolher uma ferramenta central**<br>Destaque a ação de exportar entre oito atalhos |
| 07.02 | [<img src="https://www.zanehoyer.com/media/audience-growth-sm.jpg" alt="Prévia de Audience Growth" width="256">](https://www.zanehoyer.com/sources/audience-growth.jpg) | **[Audience Growth](skills/saas-growth/SKILL.md)**<br>`/saas-growth`<br>`$saas-growth`<br>[imagem e prompt](https://www.zanehoyer.com/#/zenith/2) | **Contar uma evolução**<br>Conte a evolução das inscrições da planilha |
| 07.03 | [<img src="https://www.zanehoyer.com/media/open-channel-sm.jpg" alt="Prévia de Open Channel" width="256">](https://www.zanehoyer.com/sources/open-channel.jpg) | **[Open Channel](skills/saas-channel/SKILL.md)**<br>`/saas-channel`<br>`$saas-channel`<br>[imagem e prompt](https://www.zanehoyer.com/#/zenith/3) | **Ativar uma rede**<br>Envie um aviso de teste a três equipes |
| 07.04 | [<img src="https://www.zanehoyer.com/media/sound-pipeline-sm.jpg" alt="Prévia de Sound Pipeline" width="256">](https://www.zanehoyer.com/sources/sound-pipeline.jpg) | **[Sound Pipeline](skills/saas-pipeline/SKILL.md)**<br>`/saas-pipeline`<br>`$saas-pipeline`<br>[imagem e prompt](https://www.zanehoyer.com/#/zenith/4) | **Demonstrar uma transformação**<br>Conecte uma consulta a um rascunho comercial |
| 07.05 | [<img src="https://www.zanehoyer.com/media/triple-speed-sm.jpg" alt="Prévia de Triple Speed" width="256">](https://www.zanehoyer.com/sources/triple-speed.jpg) | **[Triple Speed](skills/saas-speed/SKILL.md)**<br>`/saas-speed`<br>`$saas-speed`<br>[imagem e prompt](https://www.zanehoyer.com/#/zenith/5) | **Revelar uma métrica**<br>Revele o tempo de exportação medido no teste |
| 07.06 | [<img src="https://www.zanehoyer.com/media/sound-library-sm.jpg" alt="Prévia de Sound Library" width="256">](https://www.zanehoyer.com/sources/sound-library.jpg) | **[Sound Library](skills/saas-library/SKILL.md)**<br>`/saas-library`<br>`$saas-library`<br>[imagem e prompt](https://www.zanehoyer.com/#/zenith/6) | **Destacar uma seleção em acervo**<br>Selecione duas amostras na coleção de áudio |
| 07.07 | [<img src="https://www.zanehoyer.com/media/find-a-moment-sm.jpg" alt="Prévia de Find a Moment" width="256">](https://www.zanehoyer.com/sources/find-a-moment.jpg) | **[Find a Moment](skills/saas-search/SKILL.md)**<br>`/saas-search`<br>`$saas-search`<br>[imagem e prompt](https://www.zanehoyer.com/#/zenith/7) | **Mostrar uma consulta**<br>Busque uma fala na transcrição da entrevista |
| 07.08 | [<img src="https://www.zanehoyer.com/media/coastal-light-sm.jpg" alt="Prévia de Coastal Light" width="256">](https://www.zanehoyer.com/sources/coastal-light.jpg) | **[Coastal Light](skills/saas-daylight/SKILL.md)**<br>`/saas-daylight`<br>`$saas-daylight`<br>[imagem e prompt](https://www.zanehoyer.com/#/zenith/8) | **Comparar momentos do dia**<br>Compare a mesma fachada em quatro horários |
| 07.09 | [<img src="https://www.zanehoyer.com/media/northern-escapes-sm.jpg" alt="Prévia de Northern Escapes" width="256">](https://www.zanehoyer.com/sources/northern-escapes.jpg) | **[Northern Escapes](skills/saas-destinations/SKILL.md)**<br>`/saas-destinations`<br>`$saas-destinations`<br>[imagem e prompt](https://www.zanehoyer.com/#/zenith/9) | **Destacar um destino**<br>Escolha a última pousada de uma fileira |
| 07.10 | [<img src="https://www.zanehoyer.com/media/fresh-pears-sm.jpg" alt="Prévia de Fresh Pears" width="256">](https://www.zanehoyer.com/sources/fresh-pears.jpg) | **[Fresh Pears](skills/saas-quantity/SKILL.md)**<br>`/saas-quantity`<br>`$saas-quantity`<br>[imagem e prompt](https://www.zanehoyer.com/#/zenith/10) | **Responder a uma mudança de quantidade**<br>Mude o pedido de uma para duas caixas de peras |

[Voltar aos estilos](#estilos)

<a name="grupo-iman"></a>

## Iman Gadzhi Style

Traduza uma decisão abstrata em uma metáfora visual concreta. Recorte a silhueta com luz dirigida e escolha uma cor para a mudança.

| ID | Prévia | Skill e comandos | Quando usar e exemplo |
| --- | :---: | --- | --- |
| 08.01 | [<img src="https://www.zanehoyer.com/media/three-moves-v3.jpg" alt="Prévia de Three Moves Ahead" width="256">](https://www.zanehoyer.com/media/three-moves-v3.mp4?v=silent5) | **[Three Moves Ahead](skills/iman-cube/SKILL.md)**<br>`/iman-cube`<br>`$iman-cube`<br>[vídeo e prompt](https://www.zanehoyer.com/#/cube/1) | **Traduzir planejamento em ação**<br>Mostre como planejar três jogadas muda o resultado |
| 08.02 | [<img src="https://www.zanehoyer.com/media/attention-drain-sm.jpg" alt="Prévia de Attention Drain" width="256">](https://www.zanehoyer.com/sources/attention-drain.jpg) | **[Attention Drain](skills/iman-focus/SKILL.md)**<br>`/iman-focus`<br>`$iman-focus`<br>[imagem e prompt](https://www.zanehoyer.com/#/cube/2) | **Mostrar perda de atenção**<br>Cada notificação consome um pouco de atenção |
| 08.03 | [<img src="https://www.zanehoyer.com/media/creative-block-sm.jpg" alt="Prévia de Creative Block" width="256">](https://www.zanehoyer.com/sources/creative-block.jpg) | **[Creative Block](skills/iman-block/SKILL.md)**<br>`/iman-block`<br>`$iman-block`<br>[imagem e prompt](https://www.zanehoyer.com/#/cube/3) | **Abrir com um obstáculo**<br>Um caderno em branco interrompe uma grande ideia |
| 08.04 | [<img src="https://www.zanehoyer.com/media/the-opening-move-v6-sm.jpg" alt="Prévia de The Opening Move" width="256">](https://www.zanehoyer.com/sources/the-opening-move-v6.jpg) | **[The Opening Move](skills/iman-opening/SKILL.md)**<br>`/iman-opening`<br>`$iman-opening`<br>[imagem e prompt](https://www.zanehoyer.com/#/cube/4) | **Ilustrar uma escolha estratégica**<br>Mostre a escolha que abre uma nova rota |
| 08.05 | [<img src="https://www.zanehoyer.com/media/rare-elements-sm.jpg" alt="Prévia de Rare Elements" width="256">](https://www.zanehoyer.com/sources/rare-elements.jpg) | **[Rare Elements](skills/iman-elements/SKILL.md)**<br>`/iman-elements`<br>`$iman-elements`<br>[imagem e prompt](https://www.zanehoyer.com/#/cube/5) | **Comparar três atributos**<br>Compare preço, prazo e qualidade de uma proposta |
| 08.06 | [<img src="https://www.zanehoyer.com/media/three-channels-sm.jpg" alt="Prévia de Three Channels" width="256">](https://www.zanehoyer.com/sources/three-channels.jpg) | **[Three Channels](skills/iman-channels/SKILL.md)**<br>`/iman-channels`<br>`$iman-channels`<br>[imagem e prompt](https://www.zanehoyer.com/#/cube/6) | **Indicar uma sequência pendente**<br>Mostre dois canais ativos e um aguardando conexão |
| 08.07 | [<img src="https://www.zanehoyer.com/media/the-rough-cut-sm.jpg" alt="Prévia de The Rough Cut" width="256">](https://www.zanehoyer.com/sources/the-rough-cut.jpg) | **[The Rough Cut](skills/iman-cut/SKILL.md)**<br>`/iman-cut`<br>`$iman-cut`<br>[imagem e prompt](https://www.zanehoyer.com/#/cube/7) | **Unificar entradas**<br>Transforme voz, música e cena em uma montagem |
| 08.08 | [<img src="https://www.zanehoyer.com/media/the-offer-sm.jpg" alt="Prévia de The Offer" width="256">](https://www.zanehoyer.com/sources/the-offer.jpg) | **[The Offer](skills/iman-offer/SKILL.md)**<br>`/iman-offer`<br>`$iman-offer`<br>[imagem e prompt](https://www.zanehoyer.com/#/cube/8) | **Ligar problema e proposta**<br>Ligue a fila de pedidos à proposta de agendamento |
| 08.09 | [<img src="https://www.zanehoyer.com/media/proof-of-concept-v6-sm.jpg" alt="Prévia de Proof of Concept" width="256">](https://www.zanehoyer.com/sources/proof-of-concept-v6.jpg) | **[Proof of Concept](skills/iman-proof/SKILL.md)**<br>`/iman-proof`<br>`$iman-proof`<br>[imagem e prompt](https://www.zanehoyer.com/#/cube/9) | **Indicar estágio alcançado**<br>Mostre a passagem do protótipo ao primeiro teste |
| 08.10 | [<img src="https://www.zanehoyer.com/media/audience-retention-v6-sm.jpg" alt="Prévia de Audience Retention" width="256">](https://www.zanehoyer.com/sources/audience-retention-v6.jpg) | **[Audience Retention](skills/iman-retention/SKILL.md)**<br>`/iman-retention`<br>`$iman-retention`<br>[imagem e prompt](https://www.zanehoyer.com/#/cube/10) | **Interpretar retenção**<br>Destaque na curva o ponto de queda de audiência |

[Voltar aos estilos](#estilos)

<a name="grupo-type"></a>

## Kinetic Text

Faça o movimento executar o sentido da frase. Escolha uma palavra de ênfase, uma direção dominante e uma pausa de leitura.

| ID | Prévia | Skill e comandos | Quando usar e exemplo |
| --- | :---: | --- | --- |
| 09.01 | [<img src="https://www.zanehoyer.com/media/rhythm.jpg" alt="Prévia de Keep the Rhythm" width="256">](https://www.zanehoyer.com/media/rhythm.mp4?v=silent5) | **[Keep the Rhythm](skills/type-rhythm/SKILL.md)**<br>`/type-rhythm`<br>`$type-rhythm`<br>[vídeo e prompt](https://www.zanehoyer.com/#/rhythm/1) | **Editar no ritmo de uma frase**<br>Corte as pausas ao ritmo da frase Menos espera, mais ação |
| 09.02 | [<img src="https://www.zanehoyer.com/media/an-idea-takes-shape-sm.jpg" alt="Prévia de An Idea Takes Shape" width="256">](https://www.zanehoyer.com/sources/an-idea-takes-shape.jpg) | **[An Idea Takes Shape](skills/type-idea/SKILL.md)**<br>`/type-idea`<br>`$type-idea`<br>[imagem e prompt](https://www.zanehoyer.com/#/rhythm/2) | **Completar uma ideia**<br>Complete a frase Uma ideia ganha corpo |
| 09.03 | [<img src="https://www.zanehoyer.com/media/made-to-move-sm.jpg" alt="Prévia de Made to Move" width="256">](https://www.zanehoyer.com/sources/made-to-move.jpg) | **[Made to Move](skills/type-move/SKILL.md)**<br>`/type-move`<br>`$type-move`<br>[imagem e prompt](https://www.zanehoyer.com/#/rhythm/3) | **Dar impulso a um verbo**<br>Dê impulso à palavra avançar |
| 09.04 | [<img src="https://www.zanehoyer.com/media/the-right-angle-v6-sm.jpg" alt="Prévia de The Right Angle" width="256">](https://www.zanehoyer.com/sources/the-right-angle-v6.jpg) | **[The Right Angle](skills/type-angle/SKILL.md)**<br>`/type-angle`<br>`$type-angle`<br>[imagem e prompt](https://www.zanehoyer.com/#/rhythm/4) | **Revelar texto por geometria**<br>Revele Novo ponto de vista com uma régua |
| 09.05 | [<img src="https://www.zanehoyer.com/media/every-cut-counts-sm.jpg" alt="Prévia de Every Cut Counts" width="256">](https://www.zanehoyer.com/sources/every-cut-counts.jpg) | **[Every Cut Counts](skills/type-cut/SKILL.md)**<br>`/type-cut`<br>`$type-cut`<br>[imagem e prompt](https://www.zanehoyer.com/#/rhythm/5) | **Selecionar a palavra decisiva**<br>Selecione apenas hoje em Comece hoje mesmo |
| 09.06 | [<img src="https://www.zanehoyer.com/media/in-sync-sm.jpg" alt="Prévia de In Sync" width="256">](https://www.zanehoyer.com/sources/in-sync.jpg) | **[In Sync](skills/type-sync/SKILL.md)**<br>`/type-sync`<br>`$type-sync`<br>[imagem e prompt](https://www.zanehoyer.com/#/rhythm/6) | **Sincronizar controles**<br>Sincronize os controles de Som em dia |
| 09.07 | [<img src="https://www.zanehoyer.com/media/a-fresh-take-sm.jpg" alt="Prévia de A Fresh Take" width="256">](https://www.zanehoyer.com/sources/a-fresh-take.jpg) | **[A Fresh Take](skills/type-ribbon/SKILL.md)**<br>`/type-ribbon`<br>`$type-ribbon`<br>[imagem e prompt](https://www.zanehoyer.com/#/rhythm/7) | **Apresentar uma assinatura**<br>Desdobre a marca geométrica do coletivo |
| 09.08 | [<img src="https://www.zanehoyer.com/media/between-scenes-sm.jpg" alt="Prévia de Between Scenes" width="256">](https://www.zanehoyer.com/sources/between-scenes.jpg) | **[Between Scenes](skills/type-scenes/SKILL.md)**<br>`/type-scenes`<br>`$type-scenes`<br>[imagem e prompt](https://www.zanehoyer.com/#/rhythm/8) | **Dar uma pausa contemplativa**<br>Escreva Entre dois vales diante da serra |
| 09.09 | [<img src="https://www.zanehoyer.com/media/first-draft-sm.jpg" alt="Prévia de First Draft" width="256">](https://www.zanehoyer.com/sources/first-draft.jpg) | **[First Draft](skills/type-draft/SKILL.md)**<br>`/type-draft`<br>`$type-draft`<br>[imagem e prompt](https://www.zanehoyer.com/#/rhythm/9) | **Mostrar o primeiro rascunho**<br>Digite Primeiro ensaio e volte ao começo |
| 09.10 | [<img src="https://www.zanehoyer.com/media/one-thousand-sm.jpg" alt="Prévia de One Thousand" width="256">](https://www.zanehoyer.com/sources/one-thousand.jpg) | **[One Thousand](skills/type-1000/SKILL.md)**<br>`/type-1000`<br>`$type-1000`<br>[imagem e prompt](https://www.zanehoyer.com/#/rhythm/10) | **Celebrar um marco numérico**<br>Celebre os primeiros mil livros doados |

[Voltar aos estilos](#estilos)

<a name="grupo-widget"></a>

## Widgets & Pop-Ups

Mostre uma mudança local clara. Escolha uma ação, um elemento móvel e um sinal inequívoco do estado final.

| ID | Prévia | Skill e comandos | Quando usar e exemplo |
| --- | :---: | --- | --- |
| 10.01 | [<img src="https://www.zanehoyer.com/media/zaneflix-v3.jpg" alt="Prévia de ZANEFLIX" width="256">](https://www.zanehoyer.com/media/zaneflix-v3.mp4?v=silent5) | **[ZANEFLIX](skills/widget-stream/SKILL.md)**<br>`/widget-stream`<br>`$widget-stream`<br>[vídeo e prompt](https://www.zanehoyer.com/#/zaneflix/1) | **Abrir uma prévia sem corte**<br>Do catálogo de cursos à primeira aula em tela cheia |
| 10.02 | [<img src="https://www.zanehoyer.com/media/travel-fund-sm.jpg" alt="Prévia de Travel Fund" width="256">](https://www.zanehoyer.com/sources/travel-fund.jpg) | **[Travel Fund](skills/widget-wallet/SKILL.md)**<br>`/widget-wallet`<br>`$widget-wallet`<br>[imagem e prompt](https://www.zanehoyer.com/#/zaneflix/2) | **Apresentar saldo e cartões**<br>Mostre dois cartões fictícios e o saldo da viagem |
| 10.03 | [<img src="https://www.zanehoyer.com/media/plays-this-week-sm.jpg" alt="Prévia de Plays This Week" width="256">](https://www.zanehoyer.com/sources/plays-this-week.jpg) | **[Plays This Week](skills/widget-week/SKILL.md)**<br>`/widget-week`<br>`$widget-week`<br>[imagem e prompt](https://www.zanehoyer.com/#/zaneflix/3) | **Ler uma semana em sete pontos**<br>Marque os sete dias de visitas da semana |
| 10.04 | [<img src="https://www.zanehoyer.com/media/astra-model-picker-sm.jpg" alt="Prévia de Astra Model Picker" width="256">](https://www.zanehoyer.com/sources/astra-model-picker.jpg) | **[Astra Model Picker](skills/widget-picker/SKILL.md)**<br>`/widget-picker`<br>`$widget-picker`<br>[imagem e prompt](https://www.zanehoyer.com/#/zaneflix/4) | **Escolher uma opção no menu**<br>Selecione o modelo de relatório semanal |
| 10.05 | [<img src="https://www.zanehoyer.com/media/autumn-sm.jpg" alt="Prévia de Autumn" width="256">](https://www.zanehoyer.com/sources/autumn.jpg) | **[Autumn](skills/widget-autumn/SKILL.md)**<br>`/widget-autumn`<br>`$widget-autumn`<br>[imagem e prompt](https://www.zanehoyer.com/#/zaneflix/5) | **Mostrar uma variação de temperatura**<br>Mostre a temperatura passando de oito a doze graus |
| 10.06 | [<img src="https://www.zanehoyer.com/media/field-kit-sm.jpg" alt="Prévia de Field Kit" width="256">](https://www.zanehoyer.com/sources/field-kit.jpg) | **[Field Kit](skills/widget-kit/SKILL.md)**<br>`/widget-kit`<br>`$widget-kit`<br>[imagem e prompt](https://www.zanehoyer.com/#/zaneflix/6) | **Apresentar quatro peças**<br>Abra quatro módulos do kit de gravação |
| 10.07 | [<img src="https://www.zanehoyer.com/media/weekend-routes-sm.jpg" alt="Prévia de Weekend Routes" width="256">](https://www.zanehoyer.com/sources/weekend-routes.jpg) | **[Weekend Routes](skills/widget-routes/SKILL.md)**<br>`/widget-routes`<br>`$widget-routes`<br>[imagem e prompt](https://www.zanehoyer.com/#/zaneflix/7) | **Abrir três alternativas**<br>Ofereça três passeios em cartões de fotografia |
| 10.08 | [<img src="https://www.zanehoyer.com/media/edit-modes-sm.jpg" alt="Prévia de Edit Modes" width="256">](https://www.zanehoyer.com/sources/edit-modes.jpg) | **[Edit Modes](skills/widget-edit/SKILL.md)**<br>`/widget-edit`<br>`$widget-edit`<br>[imagem e prompt](https://www.zanehoyer.com/#/zaneflix/8) | **Ativar a ferramenta central**<br>Ative a tesoura na barra de edição |
| 10.09 | [<img src="https://www.zanehoyer.com/media/night-mode-sm.jpg" alt="Prévia de Night Mode" width="256">](https://www.zanehoyer.com/sources/night-mode.jpg) | **[Night Mode](skills/widget-night/SKILL.md)**<br>`/widget-night`<br>`$widget-night`<br>[imagem e prompt](https://www.zanehoyer.com/#/zaneflix/9) | **Trocar o tema da tela**<br>Passe pelo automático até o modo noturno |
| 10.10 | [<img src="https://www.zanehoyer.com/media/next-turn-sm.jpg" alt="Prévia de Next Turn" width="256">](https://www.zanehoyer.com/sources/next-turn.jpg) | **[Next Turn](skills/widget-turn/SKILL.md)**<br>`/widget-turn`<br>`$widget-turn`<br>[imagem e prompt](https://www.zanehoyer.com/#/zaneflix/10) | **Antecipar a próxima curva**<br>Antecipe uma conversão à esquerda em 350 metros |

[Voltar aos estilos](#estilos)

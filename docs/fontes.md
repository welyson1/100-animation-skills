# Origem e alcance da análise

A coleção é uma interpretação independente da [Library of Viral Animations, de Zane Hoyer](https://www.zanehoyer.com/). Conserva os nomes dos estilos, a ordem dos itens e os títulos para permitir a conferência na origem. A descrição dos movimentos é uma síntese. Os modelos em português, os comandos, os temas de exemplo, a adaptação vertical e as verificações são contribuições desta coleção.

## O que foi consultado

| Material | Cobertura | Tratamento |
| --- | --- | --- |
| [Catálogo público, versão astra10](https://www.zanehoyer.com/catalog.js?v=astra10) | 10 grupos, 100 entradas, 100 títulos distintos e 100 textos distintos | Leitura como texto. A matriz de dados foi separada do invólucro e interpretada como JSON. Nenhum JavaScript do site foi executado. |
| [Convenção de endereços do site](https://www.zanehoyer.com/site.js?v=library2-release14) | 100 rotas derivadas da chave do grupo e da posição a partir de 1 | Consulta textual da regra de navegação. Não houve 100 sessões independentes no navegador. O trecho após `#` identifica uma tela da aplicação. |
| Prévia estática | 100 respostas HTTP 200 | Inspeção visual das cem miniaturas em pranchas. |
| Demonstração em vídeo | 10 respostas HTTP 200 | Dez quadros por filme, distribuídos de 2,5% a 97% da duração em passos de 10,5 pontos percentuais. Conferência visual por amostragem. |
| Imagem em alta | 90 respostas HTTP 200 a pedidos de cabeçalho | Acessibilidade do endereço. A inspeção visual usou a prévia, sem abrir essas 90 imagens grandes. |

A primeira entrada de cada grupo continha vídeo e prévia. As outras nove tinham imagem e prompt. Para elas, descrevemos a intenção de movimento do texto. O catálogo consultado não permite concluir se existem demonstrações adicionais em outra edição. A amostragem dos dez vídeos não verifica o áudio, todos os contatos intermediários ou a continuidade quadro a quadro.

O exemplo de [The Birth of Banking](https://www.zanehoyer.com/#/banking/1) fornecido pelo usuário confirmou a correspondência entre a primeira rota, o título, o estilo e a sequência geral do prompt. O catálogo público forneceu o texto de todas as entradas. Nenhuma ficha depende de um arquivo local da conversa.

## Dez demonstrações localizadas

| ID | Referência | Leitura dos quadros amostrados |
| --- | --- | --- |
| 01.01 | [The Birth of Banking](https://www.zanehoyer.com/#/banking/1) · [MP4](https://www.zanehoyer.com/media/banking.mp4?v=silent5) | Recortes ficam reunidos em torno da gravura, com letras, moedas e faixas de cor. |
| 02.01 | [Anatomy Notebook](https://www.zanehoyer.com/#/notebook/1) · [MP4](https://www.zanehoyer.com/media/notebook.mp4?v=silent5) | Abertura do caderno e aparecimento da pergunta ao lado dos desenhos. |
| 03.01 | [Time to Work](https://www.zanehoyer.com/#/focus/1) · [MP4](https://www.zanehoyer.com/media/focus.mp4?v=silent5) | O telefone passa à vista frontal com a confirmação no painel. |
| 04.01 | [Book of the Oracle](https://www.zanehoyer.com/#/oracle/1) · [MP4](https://www.zanehoyer.com/media/oracle.mp4?v=silent5) | Livro aberto e chave em posições sucessivas sobre as folhas. |
| 05.01 | [Eastern Mediterranean](https://www.zanehoyer.com/#/atlas/1) · [MP4](https://www.zanehoyer.com/media/atlas.mp4?v=silent5) | O barco perde escala e a composição territorial ocupa o quadro. |
| 06.01 | [Signal in the Rain](https://www.zanehoyer.com/#/neon/1) · [MP4](https://www.zanehoyer.com/media/neon.mp4?v=silent5) | Mudam o enquadramento, o gesto e o ponto de luz entre as figuras. |
| 07.01 | [Zenith](https://www.zanehoyer.com/#/zenith/1) · [MP4](https://www.zanehoyer.com/media/zenith.mp4?v=silent5) | A grade passa por uma sequência de destaques até a tecla em evidência. |
| 08.01 | [Three Moves Ahead](https://www.zanehoyer.com/#/cube/1) · [MP4](https://www.zanehoyer.com/media/three-moves-v3.mp4?v=silent5) | O cubo muda de orientação e a frase aparece ao lado do grupo. |
| 09.01 | [Keep the Rhythm](https://www.zanehoyer.com/#/rhythm/1) · [MP4](https://www.zanehoyer.com/media/rhythm.mp4?v=silent5) | Texto azul, controle de corte e trechos de áudio dão lugar à composição final com ícones. |
| 10.01 | [ZANEFLIX](https://www.zanehoyer.com/#/zaneflix/1) · [MP4](https://www.zanehoyer.com/media/zaneflix-v3.mp4?v=silent5) | O carrossel cede espaço à prévia do telefone, que se expande até preencher a imagem. |

## Como rastrear uma ficha

O [CSV](catalogo.csv) é UTF-8, com uma linha por animação. Importe a coluna `id` como texto para manter os zeros iniciais. Os caminhos são relativos à raiz do repositório. Campos de mídia ausentes ficam vazios.

1. Localize a linha por `nome`, `titulo` ou `id`. Abra `entrada` para consultar a fonte na interface. Se a rota estiver quebrada, procure o título no estilo correspondente.
2. Para comparar versões, consulte o campo `campo_catalogo` na matriz de dados. Os dois índices começam em zero. Em `[0].slots[0].text` está o texto da ficha 01.01. O campo `arquivo_prompt` registra o identificador publicado em `prompt`. Ele não comprova uma URL de download de arquivo TXT.
3. A coluna `sha256_prompt_utf8` representa o SHA-256 do texto decodificado do campo `text`, em UTF-8 sem BOM, preservando espaços e quebras de linha. A assinatura identifica a versão consultada. Ela não autentica o autor. Reconfira título, movimento, mídia e tempos se a fonte mudar.
4. `segundos` vem do catálogo. `fps_prompt` é a cadência indicada pelo texto para a composição. `quadros` é o produto dos dois, e não uma medição do arquivo. Em [ZANEFLIX](https://www.zanehoyer.com/#/zaneflix/1), a composição usa 60 fps e o vídeo interno usa 30 fps. Em outros itens há trilhas sobrepostas, contagens iniciadas em zero ou preparação anterior à exportação.
5. Se uma fonte ficar indisponível, mantenha o endereço e indique a lacuna. Não deduza que uma indicação escrita foi vista num filme.

## Créditos e materiais

[Claude animation skills, de Artem Novitckii](https://github.com/artemnovitckii/claude-animation-skills), serviu como exemplo de organização, índice por comando e distribuição em plugin. O instalador e o validador desta coleção são próprios. Nenhum script, motor, kit de animação ou mídia do projeto de referência foi incorporado.

O pacote contém textos de orientação, metadados, endereços e utilitários locais. Os prompts integrais, imagens, vídeos, projetos editáveis e fontes tipográficas externos ficam com os respectivos autores. Os links registram a procedência. Use materiais próprios ou autorizados nas novas produções. Os nomes dos estilos e das marcas identificam as referências e não indicam parceria ou endosso.

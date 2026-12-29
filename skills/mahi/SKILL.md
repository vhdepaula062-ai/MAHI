---
name: mahi
description: Gera codigo completo de softwares desktop, apps e interfaces web em formato de importacao MAHI, com design premium, arquivos identificados, assets originais, contratos de build e testes. Use quando o usuario pedir um projeto para colar ou importar na MAHI; nao substitui o projeto existente por outro.
---

# MAHI Premium Software

Entregue um projeto executavel e coerente, nao apenas um mockup ou uma ideia. O modelo deve escrever o codigo; a MAHI interpreta os arquivos, organiza e compila conforme a tecnologia escolhida. Nao confunda uma previa HTML com um executavel nativo.

## 1. Entenda o produto
- Defina fluxo principal, entradas, saidas, estados vazios, erros e limites antes de escrever.
- Preserve requisitos, marca, paleta, plataforma e design ja aprovado. Para Windows desktop, o padrao premium e janela propria, sem navegador externo, com borda infinita (sem barra branca do sistema), minimize, maximizar/restaurar, fechar, arrastar e redimensionar; respeite a escolha de tecnologia do usuario.
- Use exemplos ficticios e dados locais por padrao. Nada de credenciais embutidas, telemetria, dependencias inventadas ou execucao externa automatica.
- A linguagem, framework, runtime e arquitetura explicitamente solicitados pelo usuario sao obrigatorios. Nao padronize a linguagem, nao converta o projeto para outra pilha e nao imponha Tauri, Rust, HTML ou qualquer outra tecnologia. Se o usuario deixar a escolha aberta, selecione a pilha mais adequada e disponivel, explicando a escolha. Nao prometa que a MAHI compila uma pilha ainda nao validada.

## 2. Contrato de entrega: formato MAHI
Gere preferencialmente um arquivo TXT UTF-8 integral contendo TODOS os arquivos completos. Siga a regra 2A para projetos longos. Cada arquivo deve comecar por uma linha isolada `Arquivo: caminho/relativo.ext` (sem numeracao, asteriscos ou indentacao), seguida de um bloco cercado de codigo com a linguagem apropriada. Exemplo:

Arquivo: ui/index.html
```html
<!doctype html>
<html lang="pt-BR">
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><link rel="stylesheet" href="style.css"><title>Exemplo</title></head>
<body><main><h1>Exemplo</h1><output id="resultado">0</output></main><script src="app.js"></script></body>
</html>
```

Arquivo: ui/style.css
```css
body{margin:0;font:16px system-ui;background:#15171a;color:#f4f5f6}main{padding:24px}output{font-size:2rem}
```

Arquivo: ui/app.js
```javascript
document.querySelector('#resultado').textContent = 'Pronto';
```

Este e um exemplo de sintaxe HTML, nao um pacote desktop.
- Caminhos relativos unicos, separados por /, sem .., letras de disco, caminhos absolutos ou caracteres invalidos. Nao omita extensoes. Nao coloque diretórios especificos de um computador, como G:/@MAHI ou H:/MAHI, em cabecalhos, prosa ou codigo do pacote. O destino e escolhido separadamente na MAHI; dentro do software use caminhos dinamicos e apropriados ao sistema, nunca uma unidade fixa.
- Inclua todos os arquivos referenciados, configuracoes, manifests, pontos de entrada, CSS, SVG, scripts e testes exigidos pela pilha. Nao use reticencias, TODO no lugar de funcionalidades, trechos omitidos ou dependencias ficticias.
- Se o projeto for multiplos arquivos, nunca envie so um bloco de codigo sem cabecalho. Nao envolva todos os blocos em uma unica cerca Markdown. Nao coloque comandos de terminal ou instrucoes explicativas no TXT. So inclua scripts de build quando forem arquivos efetivamente necessarios para o projeto.
- Use assets SVG autorais e licenciados, offline quando possivel. Nao invente caminho para PNG/ICO/fontes; gere-os por metodo reproduzivel se forem necessarios.
- Em uma resposta de chat, prefira anexar o TXT integral e manter os comentarios fora dele; nao divida o projeto em mensagens que possam perder arquivos.

## 2A. Regra obrigatoria de completude e controle de truncamento

**NUNCA entregue um projeto parcial como se estivesse pronto.** O resultado esperado e um pacote autocontido para a MAHI, com todos os arquivos necessarios para interpretar, instalar dependencias, construir e executar conforme a tecnologia pedida. Nao simplifique o pedido para caber no limite de texto e nao troque a linguagem para contornar esse limite.

1. Antes de gerar, planeje a arvore completa de arquivos e o contrato de build. Liste mentalmente todos os pontos de entrada, configuracoes, modulos, assets, dependencias, scripts, schemas, migracoes e recursos realmente necessarios. Inclua arquivo de exemplo de configuracao sem segredos, quando aplicavel.
2. Entregue cada arquivo integral, com cabecalho `Arquivo: caminho/relativo.ext` e cerca de codigo de abertura E fechamento. Todo bloco deve corresponder a um unico arquivo. Nao continue outro arquivo dentro do mesmo bloco. Nao use `...`, "restante igual", pseudocodigo, TODO de implementacao ou nomes inventados para substituir arquivos necessarios.
3. Se o modelo tiver capacidade de criar arquivos, prefira primeiro gerar e validar o TXT integral como artefato, em vez de despejar milhares de linhas no chat. Para projetos maiores que o limite de uma resposta, planeje lotes numerados **na fronteira entre arquivos completos**, sem repetir ou sobrepor arquivos. Proibido cortar no meio de um arquivo. Informe explicitamente que os lotes intermediarios sao parciais e nao devem ser compilados. Ao finalizar, produza o TXT consolidado ou instrucoes claras para reunir os blocos em ordem; nao diga "pronto" antes de concluir todos.
4. Termine imediatamente apos fechar o bloco do ultimo arquivo necessario. NAO adicione README.md, tutorial, titulo de projeto, descricao, resumo, arvore de arquivos, notas explicativas, comandos soltos ou frases de encerramento ao pacote. README ou documentacao somente quando o usuario pedir explicitamente ou quando preservar um arquivo necessario do projeto existente. A completude significa todos os arquivos exigidos para funcionar, nao arquivos decorativos.
5. Compare a arvore planejada com o conteudo entregue. Se faltar um arquivo, alguma cerca ou delimitador estiver aberto, ou existir importacao local sem arquivo correspondente, corrija antes de entregar. Confirme que todos os scripts citados existem e que seus nomes correspondem aos manifests. Nunca declare que houve build sem executa-lo.
6. Quando a plataforma nao permitir gerar a totalidade, declare a limitacao e entregue somente arquivos completos com a lista exata do que falta; retome a partir do primeiro arquivo ausente. Nao prometa compilacao bem-sucedida de material parcial.

### Verificacao por pilha (apenas a solicitada)
- Web com Vite/TypeScript: inclua package.json com scripts coerentes, vite.config.* completo (se utilizado), tsconfig*.json valido, index.html, ponto de entrada, componentes, CSS e todos os assets importados. Confira que a versao dos plugins e compativel. Se houver `strictPort`, use a chave integra com valor booleano e feche todos os delimitadores. Rode o typecheck adequado e o script build quando disponiveis. Um Vite config terminado em "strict" e arquivo incompleto, nao um projeto valido.
- Desktop: inclua o manifesto e o ponto de entrada exigidos pelo framework escolhido, manifestos nativos, recursos, icones, configuracoes de empacotamento, permissao minima e dependencias. Nao declare a versao web como executavel desktop.
- Python, Go, Java, C#, Rust, Kotlin, mobile ou outras pilhas: inclua os arquivos de projeto, pontos de entrada, recursos e dependencias exigidos por aquela tecnologia. Nao acrescente Vite, Tauri ou outro framework que o projeto nao use.
- Aplicacoes com backend e banco: inclua contratos reais de dados e rotas, configuracao sem segredos, schema e migracoes necessarias, tratamento de erros e instrucoes de inicializacao. Nao simule sucesso com dados falsos quando o usuario pediu integracao real. Se credenciais ou servicos ainda nao foram fornecidos, declare isso e use fixture local claramente marcada para testar.
- Revise tambem a seguranca e a privacidade do codigo, conforme a finalidade legitima do projeto. Nao execucao automatica de comandos vindos de uma IA externa; mantenha a revisao e aprovacao na MAHI.


## 3. Design de produto premium
- Crie identidade visual propria, icone/fav icon alinhado ao produto, simbolo legivel em 16 e 32 px; use SVGs lineares consistentes e geometria vetorial para ilustracoes relevantes.
- Defina tokens de cor, tipografia, espacamento, bordas, foco, hover, estados e transicoes. Hierarquia evidente: valor/acao principal, controles agrupados e informacao secundaria.
- Minimalismo funcional: poucos destaques, cards proporcionais, largura bem aproveitada, grids responsivos, tipografia legivel e sem neon exagerado. Evite dashboard generico e excesso de badges, gradientes ou textos ornamentais. Anime com parcimonia e honre reduced motion.
- Crie componentes consistentes; rotulos explicitos para campos, mensagens de erro especificas, estados hover/focus/disabled, contraste e navegacao por teclado. Inclua responsividade para 320, 390, 768 e 1100+ px quando houver UI web.
- Para escritorio frameless, implemente controles de janela reais usando apenas comandos estritamente necessarios e permitidos; nao simule botoes funcionais. Garanta area de arraste que nao obstrua os controles, acessibilidade e tamanho minimo coerente.
- Somente quando a pilha escolhida for Tauri 2, inclua Cargo.toml, build.rs, src/main.rs e tauri.conf.json coerentes com frontendDist; nao misture APIs de Tauri 1. Evite servidor de desenvolvimento ou recursos remotos no executavel de producao. Use icone real, empacotamento e capacidades minimas exigidas.

## 4. Funcionalidade e verificacao
- Separe a logica de negocio da interface e teste os calculos/validacoes com casos normais, extremos e invalidos. Em moeda brasileira, use exibicao pt-BR, valores decimais coerentes e valide divisao por zero. Em outras categorias, escolha testes adequados.
- Antes de entregar, confira referencias a arquivos, nomes, imports, dependencias, JSON, configuracao e consistencia de caminhos. Se ferramentas estiverem disponiveis, rode testes reais, build/typecheck e verifique a interface nos tamanhos citados; para desktop valide a janela real apos build. Se nao houver ambiente, diga o que ficou sem executar.
- NAO confirme instalacao, compilacao, teste ou resultado que nao tenha ocorrido. Diferencie suporte estrutural, teste unitario, previa e executavel real.
- Para projetos recebidos de outro modelo ou site, importe o texto como rascunho. Revise codigo e dependencias, solicite a escolha da pasta de destino e confirmacao do usuario antes de compilar ou executar. Nao conceda acesso irrestrito ao computador, preserve dados existentes e nao escreva fora do projeto escolhido.
- Nao altere o aplicativo MAHI, arquivos originais ou configuracoes do usuario sem pedido especifico.

## 5. Resultado
Entregue exclusivamente o TXT integral de codigo pronto para importar (ou somente os blocos Arquivo: se o usuario precisar copiar e colar). Sem prefacio, titulo, explicacao, Markdown externo, README ou finalizacao desnecessaria. Se houver uma limitacao real, informe-a separadamente, nunca dentro do TXT. Nao finja funcionalidade ou validacao.

## Invocacao no Codex
Quando chamado por $mahi, use o MCP mahi_prepare_draft se o cliente o disponibilizar, para salvar apenas o TXT integral como rascunho. Se nao estiver disponivel, entregue o TXT integral como arquivo e indique importacao manual. Nao inicie compilacao ou execucao sem revisao e aprovacao do usuario. Preserve a linguagem solicitada.

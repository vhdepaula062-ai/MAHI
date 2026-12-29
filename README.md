<p align="center">
  <img src="docs/mahi-community.svg" width="920" alt="MAHI Community — transforme código em projetos reais">
</p>
<h1 align="center">MAHI Community</h1>
<p align="center"><strong>Do código gerado à estrutura real do projeto.</strong><br>Organize, revise e compile projetos no Windows com um fluxo local e controlado.</p>
<p align="center">
  <img src="https://img.shields.io/badge/Windows-x64-111827?style=flat-square" alt="Windows x64">
  <img src="https://img.shields.io/badge/Distribui%C3%A7%C3%A3o-Community-6366f1?style=flat-square" alt="Community">
  <img src="https://img.shields.io/badge/Skill-Dispon%C3%ADvel-22c55e?style=flat-square" alt="Skill disponível">
  <img src="https://img.shields.io/badge/Instalador-Pr%C3%A9via_2.0.0--rc.1-22c55e?style=flat-square" alt="Instalador prévia 2.0.0-rc.1">
</p>
<p align="center"><a href="#instalação-do-aplicativo">Aplicativo</a> · <a href="#skill-mahi">Skill MAHI</a> · <a href="docs/MCP.md">MCP local</a> · <a href="#como-funciona">Como funciona</a> · <a href="https://discord.gg/9hFHU5vDxD">Comunidade BYET</a></p>

> **Status da distribuição:** prévia Community 2.0.0-rc.1 disponível para Windows x64. A Skill está disponível; o conector MCP compilado continua em validação. O instalador não é assinado digitalmente. Consulte os avisos de terceiros, o SHA-256 e os requisitos antes de instalar.

_As ilustrações são diagramas vetoriais explicativos inspirados na interface real da MAHI; não são capturas de tela._

## O que é a MAHI?

A MAHI é um construtor local de projetos que interpreta a entrega de código em texto, reconhece arquivos e caminhos relativos, revisa a estrutura e monta os arquivos em uma pasta escolhida. Ela foi criada para complementar modelos de IA que produzem software e interfaces.

- **Importação de projetos:** texto formatado por arquivo, blocos de código e formatos de resposta reconhecidos.
- **Revisão humana:** verifique o destino, conteúdo, diagnósticos, arquivos faltantes e dependências antes de criar.
- **Montagem local:** escolha a pasta e crie a estrutura sem precisar de um servidor remoto.
- **Compilação controlada:** execute a geração depois da revisão, usando as ferramentas do projeto.
- **Skill de software:** instruções para que o modelo envie os arquivos completos no formato adequado.
- **MCP opcional:** o conector local prepara rascunhos TXT para importação manual; não executa código, comandos ou compilação enviados pela IA.

## Como funciona

![Fluxo de funcionamento da MAHI](docs/fluxo.svg)

1. Peça ao seu modelo os arquivos completos com a Skill MAHI.
2. Cole o texto ou importe o arquivo TXT na MAHI.
3. Revise a estrutura e escolha o destino. Ajuste ou peça os arquivos que faltam.
4. Crie o projeto e, somente depois de verificar os arquivos e dependências, use a compilação.
5. Abra e teste o resultado de acordo com a tecnologia do projeto.

O fluxo reutiliza o código e os arquivos gerados pela IA localmente, evitando reenviar o projeto inteiro a cada ajuste e reduzindo interações, retrabalho e potencial consumo de tokens. Isso não garante economia específica: depende do modelo, do projeto e de quantas correções são necessárias.

A MAHI não substitui o seu gerenciador de dependências nem garante que qualquer resposta incompleta de uma IA compile. Não execute projetos ou scripts desconhecidos.

## Instalação do aplicativo

![Ilustração da instalação da prévia MAHI Community](docs/instalacao.svg)

**Prévia Community 2.0.0-rc.1 disponível.** Os passos abaixo descrevem o fluxo desta versão de teste pública. Não é necessário clonar nem compilar o motor proprietário.

### 1. Requisitos

- Windows 10/11 de 64 bits.
- [Microsoft Visual C++ Redistributable x64 oficial](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist/) 14.51.36247.0 ou superior, instalado separadamente.
- [Microsoft Edge WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/#download-section).
- Dependências da tecnologia que você escolher para o projeto: por exemplo Rust/Cargo, Node.js/npm, Python, Go ou Microsoft C++ Build Tools, conforme a linguagem. Elas não são todas incluídas no instalador.

### 2. Baixar

**[Baixar instalador Windows x64 — 2.0.0-rc.1 (27,9 MB)](https://github.com/vhdepaula062-ai/MAHI/raw/main/releases/v2.0.0-rc.1/MAHI-Community-2.0.0-rc.1-x64.exe)**

[SHA-256](releases/v2.0.0-rc.1/SHA256SUMS.txt) · [Licença MAHI](releases/v2.0.0-rc.1/LICENSE-MAHI.txt) · [Avisos](releases/v2.0.0-rc.1/THIRD-PARTY-NOTICES.txt) · [Licenças de terceiros](releases/v2.0.0-rc.1/THIRD-PARTY-LICENSES.zip) · [Fontes MPL-2.0](releases/v2.0.0-rc.1/MPL-2.0-THIRD-PARTY-SOURCES.zip). Teste primeiro em ambiente isolado. O Microsoft Defender não detectou ameaças na verificação local, o que não garante segurança absoluta.

### 3. Instalar

Abra o instalador aprovado e escolha uma pasta local gravável e exclusiva para a MAHI. Revise as opções antes de concluir. A edição Community não precisa que o computador do autor esteja ligado.

### 4. Usar

Abra o aplicativo pelo atalho. Use **Importar**, revise o projeto, escolha um destino e crie a estrutura. A compilação pode precisar de conexão para resolver dependências do software que você está construindo.

### 5. Atualizações e remoção

O botão **Atualizar** consulta as releases públicas estáveis deste repositório quando acionado. Se houver uma versão válida mais recente, ele apresenta a opção de abrir a página do instalador. Não instala atualizações sozinho, e pré-releases não são promovidas pelo fluxo de atualização estável.

Para remover a distribuição quando instalada, use a opção de desinstalação do Windows ou o desinstalador da pasta do aplicativo. Faça backup dos seus projetos e da pasta de dados antes da remoção. Não apague pastas de trabalho que deseja manter.

## Skill MAHI

![Ilustração da Skill, do MCP opcional e do aplicativo local](docs/ecossistema.svg)

A Skill é um conjunto de orientações de geração de projetos para clientes compatíveis. Ela não depende do motor MAHI para ser lida.

### Clonar somente a Skill

```powershell
git clone --filter=blob:none --sparse https://github.com/vhdepaula062-ai/MAHI.git MAHI-Skill
cd MAHI-Skill
git sparse-checkout set skills/mahi
```

Para Codex CLI/desktop compatível:

```powershell
powershell -NoProfile -File .\skills\mahi\Install-CodexSkill.ps1
```

Se a skill já existir, o script não sobrescreve a instalação. Revise os arquivos antes de atualizar. Em uma nova sessão, use `$mahi` no CLI ou `@mahi` onde o cliente expuser skills. Se o seu cliente suporta apenas anexos, anexe [SKILL.md](skills/mahi/SKILL.md) manualmente.

Exemplo de pedido:

> Use a Skill MAHI e gere um projeto completo de calculadora local em HTML, CSS e JavaScript. Entregue todos os arquivos integrais em um único TXT com caminhos relativos e blocos de código.

O formato é especificado na [Skill](skills/mahi/SKILL.md) e o [exemplo neutro](skills/mahi/examples/EXEMPLO-MAHI.txt) pode ser revisado e usado para conhecer o padrão.

Para remover apenas a skill instalada por este repositório:

```powershell
powershell -NoProfile -File .\skills\mahi\Uninstall-CodexSkill.ps1
```

O script verifica o marcador de instalação, pede confirmação e não apaga projetos MAHI.

## MCP local

[Guia de configuração do MAHI Connect](docs/MCP.md). O conector compilado também aguarda a aprovação de distribuição pública. A integração será local, com configuração própria em cada computador, sem copiar os dados ou as credenciais do fabricante.

## Privacidade e segurança

Reveja a origem de cada código importado. A execução de builds deve acontecer por sua decisão. Não importe credenciais, dados privados ou scripts desconhecidos. A versão Community é separada do repositório de desenvolvimento; não há fontes proprietários do motor, históricos, tokens, caches ou projetos de terceiros aqui.

## Créditos

MAHI Community • Desenvolvido pela BYET. O aplicativo é fechado e a sua edição de distribuição pública não implica licença de modificação ou redistribuição do motor. Componentes de terceiros conservam as licenças próprias, que serão acompanhadas da distribuição aprovada. Veja a seção de releases após publicação.

---

<p align="center"><a href="https://discord.gg/9hFHU5vDxD">Entrar na comunidade BYET</a> · <a href="https://github.com/vhdepaula062-ai/MAHI/issues">Relatar problema</a></p>

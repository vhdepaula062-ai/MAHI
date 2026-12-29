# MAHI Connect — integração MCP local

A ponte MAHI Connect é opcional e será distribuída separadamente em formato compilado, depois da validação. Ainda não existe um conector público para baixar neste repositório.

## O que o conector faz

O servidor MCP usa STDIO (processo local). A ferramenta `mahi_prepare_draft` recebe um projeto textual e grava um rascunho TXT inerte para a pessoa revisar. Não abre um shell, não lê arquivos pessoais por solicitação da IA e não executa a compilação automaticamente. O aplicativo MAHI precisa ser instalado separadamente.

## Configuração quando o pacote estiver disponível

1. Baixe a versão aprovada de MAHI Connect na seção [Releases](https://github.com/vhdepaula062-ai/MAHI/releases).
2. Verifique o SHA-256 publicado e extraia a pasta em um local gravável.
3. Se o pacote incluir `CONFIGURAR-MCP.cmd`, execute-o localmente para exibir o JSON de configuração. Alternativamente, execute o conector com `--config`.
4. No cliente MCP que suporta servidores STDIO, registre o programa local. Não sobrescreva outras configurações. Exemplos abaixo.
5. Inicie nova sessão no cliente. Peça um projeto completo e revise a chamada da ferramenta.
6. Abra a pasta de rascunhos do MAHI Connect, selecione o TXT na MAHI, confira os arquivos e só então crie ou compile o projeto.

### Exemplo (Codex, depois de extrair o conector)

```powershell
# Na pasta do MAHI Connect:
$exe = (Resolve-Path .\mahi-connect.exe).Path
codex mcp get mahi --json
# Se não existir uma entrada chamada mahi:
codex mcp add mahi -- $exe
codex mcp get mahi --json
```

### Exemplo de configuração STDIO

Modelo genérico, ajuste ao cliente MCP escolhido e ao caminho local do executável:

```json
{
  "mcpServers": {
    "mahi": {
      "command": "C:\\caminho\\para\\mahi-connect.exe",
      "args": []
    }
  }
}
```

A estrutura exata do JSON depende de cada cliente. Não use credenciais de outra pessoa nem expose a porta de um servidor. Clientes web sem suporte a processos MCP locais não ligam o STDIO diretamente; exporte o TXT manualmente.

### Desconectar

```powershell
codex mcp get mahi --json
# Confirme que é o conector local que deseja desconectar:
codex mcp remove mahi
```

Isso remove o registro do servidor no cliente, não seus rascunhos ou projetos.

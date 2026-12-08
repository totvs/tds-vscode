# Configurações

Este documento descreve todas as configurações da extensão **TDS-VSCode** com prefixo `totvsLanguageServer`.

As configurações podem ser alteradas em `File > Preferences > Settings` (atalho `Ctrl + ,`), filtrando por `totvsLanguageServer`, ou editando diretamente os arquivos `settings.json` (do usuário ou da área de trabalho).

## Índice de configurações

### Inicialização do Language Server

| Configuração                      | Tipo  | Padrão | Descrição                                                                          |
| --------------------------------- | ----- | ------ | ---------------------------------------------------------------------------------- |
| `totvsLanguageServer.launch.args` | array | `[]`   | Matriz contendo argumentos extras para passar ao binário do TOTVS Language Server. |

### Compilação de pastas (filtro de extensões)

| Configuração                                        | Tipo    | Padrão       | Descrição                                         |
| --------------------------------------------------- | ------- | ------------ | ------------------------------------------------- |
| `totvsLanguageServer.folder.enableExtensionsFilter` | boolean | `true`       | Compila apenas arquivos com extensões permitidas. |
| `totvsLanguageServer.folder.extensionsAllowed`      | array   | Lista abaixo | Extensões permitidas para compilar a lista.       |

Extensões permitidas padrão:

```
.PRW, .PRX, .PRG, .PPX, .PPP, .TLPP, .APW, .APH, .APL, .AHU,
.TRES, .PNG, .BMP, .RES, .4GL, .PER, .JS, .RPTDESIGN
```

### Rastreamento (trace)

| Configuração                       | Tipo   | Padrão | Descrição                                                                                          |
| ---------------------------------- | ------ | ------ | -------------------------------------------------------------------------------------------------- |
| `totvsLanguageServer.trace.server` | string | `off`  | Rastreia a comunicação entre o **VS Code/Kiro** e o Language Server. Valores: `off`, `messages`, `verbose`. |
| `totvsLanguageServer.trace.debug`  | string | `off`  | Rastreia a comunicação entre o **VS Code/Kiro** e o Debug Adapter. Valores: `off`, `messages`, `verbose`.   |

### Interface e notificações

| Configuração                              | Tipo    | Padrão | Descrição                                                 |
| ----------------------------------------- | ------- | ------ | --------------------------------------------------------- |
| `totvsLanguageServer.welcomePage`         | boolean | `true` | Mostrar página de boas-vindas na primeira inicialização.  |
| `totvsLanguageServer.askEncodingChange`   | boolean | `true` | Requisitar alteração na codificação para Windows-1252.    |
| `totvsLanguageServer.askCompileResult`    | boolean | `true` | Pedir para exibir tabela com resultados da compilação.    |
| `totvsLanguageServer.showBanner`          | boolean | `true` | Apresenta banner na inicialização.                        |
| `totvsLanguageServer.reconnectLastServer` | boolean | `true` | Reconectar ao último servidor conectado na inicialização. |

### Compilação

| Configuração                                               | Tipo    | Padrão  | Descrição                               |
| ---------------------------------------------------------- | ------- | ------- | --------------------------------------- |
| `totvsLanguageServer.clearConsoleBeforeCompile`            | boolean | `false` | Limpar o console antes da compilação.   |
| `totvsLanguageServer.showConsoleOnCompile`                 | boolean | `true`  | Exibir console na compilação.           |
| `totvsLanguageServer.compilation.generatePpoFile`          | boolean | `false` | Gera arquivo PPO.                       |
| `totvsLanguageServer.compilation.showPreCompiler`          | boolean | `false` | Mostrar comando pré-compilador.         |
| `totvsLanguageServer.compilation.commitWithErrorOrWarning` | boolean | `false` | Comitar a compilação com erros/alertas. |
| `totvsLanguageServer.compilation.tempDir`                  | string  | `""`    | Diretório temporário.                   |

### Depuração e execução Web

| Configuração                              | Tipo    | Padrão  | Descrição                                           |
| ----------------------------------------- | ------- | ------- | --------------------------------------------------- |
| `totvsLanguageServer.web-agent.agent`     | string  | `""`    | Executável do web-agent.                            |
| `totvsLanguageServer.web-agent.arguments` | array   | `[]`    | Argumentos extras do web-agent.                     |
| `totvsLanguageServer.web.navigator`       | string  | `""`    | Navegador da Web (depuração com SmartClientHtml).   |
| `totvsLanguageServer.web.arguments`       | array   | `[]`    | Argumentos para navegador web.                      |
| `totvsLanguageServer.web.open.external`   | boolean | `false` | Não mostrar aviso de abertura de navegador externo. |

### Editor

| Configuração                                   | Tipo    | Padrão                | Descrição                                                                                                                                    |
| ---------------------------------------------- | ------- | --------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- |
| `totvsLanguageServer.editor.show.notification` | string  | `none`                | Nível de notificação a ser exibido no 'pop-up'. Valores: `none`, `only errors`, `errors and warnings`, `errors warnings and infos`, `all`.   |
| `totvsLanguageServer.editor.autocomplete`      | string  | `LS`                  | Alterna o modo de preenchimento automático. Valores: `Off`, `Basic`, `LS`.                                                                   |
| `totvsLanguageServer.editor.hover`             | string  | `markDown`            | Controla como a apresentação é exibida ao passar o mouse. Valores: `off`, `plaintext`, `markDown` (usa PDoc se disponível).                  |
| `totvsLanguageServer.editor.signatureHelp`     | boolean | `true`                | Controla a ativação da ajuda de assinatura.                                                                                                  |
| `totvsLanguageServer.editor.codeLens`          | boolean | `true`                | Controla a ativação do CodeLens.                                                                                                             |
| `totvsLanguageServer.editor.linter.behavior`   | string  | `enableOnlyOpenFiles` | Habilitar o Linter. Valores: `enable` (todos os arquivos da área de trabalho), `enableOnlyOpenFiles` (apenas arquivos em edição), `disable`. |
| `totvsLanguageServer.linter.callTreeSitter`    | boolean | `true`                | **Experimental.** Novo motor de análise do Linter (_Tree-sitter_). Em caso de problemas, abra um chamado e desligue (`false`).               |
| `totvsLanguageServer.editor.index.cache`       | string  | `onMemory`            | Persistência do cache de navegação. Valores: `off` (alguns recursos de DSS podem ficar indisponíveis), `onMemory`, `onDisk`.                 |

### Formatação

| Configuração                             | Tipo   | Padrão      | Descrição                                                          |
| ---------------------------------------- | ------ | ----------- | ------------------------------------------------------------------ |
| `totvsLanguageServer.formatter.provider` | string | `ls`        | Provedor de formatação. Valores: `ls`, `extension` (experimental). |

### Dobra de código (*folding*)

A Dobra de código (*folding*) em fontes AdvPL/TLPP/4GL é controlado pelas configurações **nativas do VS Code/Kiro** (não há chave `totvsLanguageServer` específica para isso). As principais são:

| Configuração               | Tipo    | Padrão        | Descrição                                                                                                                      |
| -------------------------- | ------- | ------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| `editor.folding`           | boolean | `true`        | Liga/desliga o _folding_ no editor. Com `false`, os controles de dobra desaparecem e nada pode ser dobrado.                     |
| `editor.foldingStrategy`   | string  | `auto`        | Origem das regiões. `auto`: usa o provedor da linguagem (ex.: o do Language Server) se existir, senão a indentação — **experimental** para AdvPL/TLPP/4GL. `indentation`: usa apenas a indentação (ignora provedores). |

Ambas podem ser globais ou  por linguagem:

```json
{
  "editor.folding": true,
  "editor.foldingStrategy": "indentation",
  "[advpl]": {
    "editor.foldingStrategy": "auto"
  }
}
```

> Observações:
>
> - Com `editor.folding: false`, não há _folding_, independentemente de qualquer provedor.
> - Com `editor.foldingStrategy: "indentation"`, eventuais regiões fornecidas pelo Language Server são ignoradas; vale apenas a indentação.
> - **O uso de `editor.foldingStrategy: "auto"` (folding provido pelo Language Server) é _experimental_ para AdvPL/TLPP/4GL.** Caso observe regiões incorretas, use `"indentation"`.
> - Para AdvPL, sem provedor da linguagem ativo, o **VS Code/Kiro** aplica o _folding_ por indentação, _brackets_ e comentários. Em 4GL há também marcadores de `FUNCTION`/`MAIN`/`#region` na configuração de linguagem.
> - Configurações relacionadas: `editor.showFoldingControls` (`always`/`mouseover`/`never`), `editor.foldingHighlight`, `editor.foldingImportsByDefault`.

### Servidor MCP

Veja detalhes em [TOTVS MCP](./mcp.md#configura%C3%A7%C3%B5es).

| Configuração                      | Tipo    | Padrão    | Descrição                                                                                                     |
| --------------------------------- | ------- | --------- | ------------------------------------------------------------------------------------------------------------- |
| `totvsLanguageServer.mcp.enable`  | boolean | `true`    | Habilita o servidor MCP embutido (somente _loopback_, com _token_). **Experimental.**                         |
| `totvsLanguageServer.mcp.log`     | string  | `message` | Nível de _log_ do canal de saída `TOTVS MCP`. Valores: `off`, `message`, `verbose`, `debug`.                    |
| `totvsLanguageServer.mcp.logFile` | string  | `""`      | Arquivo para gravar o _log_ completo (nível `verbose`). Se informar só o nome, usa a pasta raiz do projeto. Vazio desativa. |

### Sistema de arquivos

| Configuração                              | Tipo   | Padrão   | Descrição                                                                                      |
| ----------------------------------------- | ------ | -------- | ---------------------------------------------------------------------------------------------- |
| `totvsLanguageServer.filesystem.encoding` | string | `cp1252` | Definir a codificação do sistema de arquivos. Valores: `cp1252`, `cp1251` (alfabeto cirílico). |

### Área de trabalho e telemetria

| Configuração                                | Tipo    | Padrão  | Descrição                                                        |
| ------------------------------------------- | ------- | ------- | ---------------------------------------------------------------- |
| `totvsLanguageServer.workspaceServerConfig` | boolean | `false` | Usa a área de trabalho para manter as configurações do servidor. |
| `totvsLanguageServer.usageInfoConfig`       | boolean | `false` | Alterna a indicação de uso (telemetria).                         |

## Precedência das configurações

O mesmo valor pode ser definido em mais de um lugar. Vale o de maior precedência (a lista abaixo vai da menor para a maior):

1. Valor padrão da extensão (coluna **Padrão** das tabelas acima).
2. **Usuário** (`settings.json` global, comando `Preferences: Open User Settings (JSON)`).
3. **Remoto** (`settings.json` do ambiente remoto, em SSH, WSL ou _container_).
4. **Área de trabalho** (`.vscode/settings.json` da pasta ou o arquivo `.code-workspace`).
5. **Pasta da área de trabalho** (`.vscode/settings.json` de cada pasta, em áreas _multi-root_).

Políticas definidas pelo administrador prevalecem sobre todas as anteriores. Dentro de um mesmo nível, a configuração por linguagem (por exemplo, `"[advpl]": { ... }`) prevalece sobre a geral.

> Configurações com escopo `window` (a maioria das chaves `totvsLanguageServer`) são lidas somente nos níveis usuário, remoto e área de trabalho. Em áreas _multi-root_, o valor definido no `settings.json` de uma pasta é ignorado. Somente chaves de escopo `resource`, como `totvsLanguageServer.folder.extensionsAllowed`, aceitam valor por pasta.

Detalhes na documentação do VS Code: [Settings precedence](https://code.visualstudio.com/docs/configure/settings#_settings-precedence).

## Exemplo com valores padrão

O bloco abaixo reproduz todas as configurações `totvsLanguageServer` com seus valores padrão. Copie para o seu `settings.json` e ajuste conforme necessário.

```json
{
  "totvsLanguageServer.launch.args": [],
  "totvsLanguageServer.folder.enableExtensionsFilter": true,
  "totvsLanguageServer.folder.extensionsAllowed": [
    ".PRW",
    ".PRX",
    ".PRG",
    ".PPX",
    ".PPP",
    ".TLPP",
    ".APW",
    ".APH",
    ".APL",
    ".AHU",
    ".TRES",
    ".PNG",
    ".BMP",
    ".RES",
    ".4GL",
    ".PER",
    ".JS",
    ".RPTDESIGN"
  ],
  "totvsLanguageServer.trace.server": "off",
  "totvsLanguageServer.trace.debug": "off",
  "totvsLanguageServer.welcomePage": true,
  "totvsLanguageServer.askEncodingChange": true,
  "totvsLanguageServer.askCompileResult": true,
  "totvsLanguageServer.clearConsoleBeforeCompile": false,
  "totvsLanguageServer.showConsoleOnCompile": true,
  "totvsLanguageServer.showBanner": true,
  "totvsLanguageServer.reconnectLastServer": true,
  "totvsLanguageServer.compilation.generatePpoFile": false,
  "totvsLanguageServer.compilation.showPreCompiler": false,
  "totvsLanguageServer.compilation.commitWithErrorOrWarning": false,
  "totvsLanguageServer.compilation.tempDir": "",
  "totvsLanguageServer.web-agent.agent": "",
  "totvsLanguageServer.web-agent.arguments": [],
  "totvsLanguageServer.web.navigator": "",
  "totvsLanguageServer.web.arguments": [],
  "totvsLanguageServer.web.open.external": false,
  "totvsLanguageServer.editor.show.notification": "none",
  "totvsLanguageServer.editor.autocomplete": "LS",
  "totvsLanguageServer.editor.hover": "markDown",
  "totvsLanguageServer.editor.signatureHelp": true,
  "totvsLanguageServer.editor.codeLens": true,
  "totvsLanguageServer.editor.linter.behavior": "enableOnlyOpenFiles",
  "totvsLanguageServer.editor.index.cache": "onMemory",
  "totvsLanguageServer.formatter.provider": "ls",
  "totvsLanguageServer.mcp.enable": true,
  "totvsLanguageServer.mcp.log": "message",
  "totvsLanguageServer.mcp.logFile": "",
  "totvsLanguageServer.filesystem.encoding": "cp1252",
  "totvsLanguageServer.workspaceServerConfig": false,
  "totvsLanguageServer.usageInfoConfig": false
}
```

## Combinações que alteram o comportamento

Determinadas combinações de configuração afetam o comportamento de processos e outras configurações.

### totvsLanguageServer.editor.linter.behavior

```json
{
  totvsLanguageServer.editor.linter.behavior=disable
}
```

Quando desabilitado o processo do Linter, processos dependentes do Linter, tais como `Outline`, navegação, `hover`, podem não responder como esperado.

```json
{
  "totvsLanguageServer.editor.linter.behavior": "enableOnlyOpenFiles"
}
```

Quando em `enableOnlyOpenFiles` o processo do Linter será executado somente nos arquivos abertos para edição e processos dependentes do Linter, tais como `Outline`, navegação, `hover`, serão aplicados somente nesses arquivos.

### totvsLanguageServer.editor.index.cache

```json
{
  "totvsLanguageServer.editor.index.cache": "off"
}
```

Quando desligado o cache da indexação de símbolos, processos dependentes da indexação, tais como `Outline`, navegação, `hover`, podem não responder como esperado.

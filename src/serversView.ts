import * as vscode from "vscode";
import * as fs from "fs";
import * as path from "path";
import Utils, { ServersConfig } from "./utils";
import { inputConnectionParameters } from "./inputConnectionParameters";
import { inputAuthenticationParameters } from "./inputAuthenticationParameters";
import { ResponseError } from "vscode-languageclient";
import serverProvider, { serverDragAndDropController } from "./serverItemProvider";
import {
  ConnTypeIds,
  sendValidationRequest,
  IValidationInfo,
  sendDisconnectRequest,
  ITokenInfo,
  sendConnectRequest,
  sendAuthenticateRequest,
  IAuthenticationInfo,
  sendReconnectRequest,
  IReconnectInfo,
  ENABLE_CODE_PAGE,
  sendLogMsg,
} from "./protocolMessages";
import { EnvSection, ServerGroupItem, ServerItem, ServerTreeItem } from "./serverItem";
import { processSelectResourceMessage } from "./utilities/processSelectResource";
import { languageClient } from "./extension";
import { clearOIDCToken } from "./oidcauth/OIDCAuthHandler";

const compile = require("template-literal");

const localizeHTML = {
  "tds.webview.newServer.title": vscode.l10n.t("New Server"),
  "tds.webview.newServer.name": vscode.l10n.t("Server Name"),
  "tds.webview.newServer.address": vscode.l10n.t("Address"),
  "tds.webview.newServer.port": vscode.l10n.t("Port"),
  "tds.webview.newServer.group": vscode.l10n.t("Folder/Group (optional)"),
  "tds.webview.newServer.group.examples": vscode.l10n.t("Examples: ERP, ERP/REST"),
  "tds.webview.newServer.save": vscode.l10n.t("Save"),
  "tds.webview.newServer.saveClose": vscode.l10n.t("Save/Close"),
  "tds.webview.newServer.secure": vscode.l10n.t("Secure(SSL)"),
  "tds.webview.dir.include": vscode.l10n.t("Includes directory"),
  "tds.webview.dir.include2": vscode.l10n.t("Allow multiple directories"),
};

export class ServersExplorer {
  constructor(context: vscode.ExtensionContext) {
    let currentPanel: vscode.WebviewPanel | undefined = undefined;
    setWorkspaceState(context.workspaceState);

    vscode.commands.registerCommand("totvs-developer-studio.add", () => {
      if (vscode.workspace.workspaceFolders === undefined) {
        vscode.window.showErrorMessage(vscode.l10n.t("No folder opened."));
        return;
      }

      if (currentPanel) {
        currentPanel.reveal();
      } else {
        currentPanel = vscode.window.createWebviewPanel(
          "totvs-developer-studio.add",
          vscode.l10n.t("New Server"),
          vscode.ViewColumn.One,
          {
            enableScripts: true,
            localResourceRoots: [
              vscode.Uri.file(
                path.join(context.extensionPath, "src", "server")
              ),
            ],
            retainContextWhenHidden: true,
          }
        );

        currentPanel.webview.html = getWebViewContent(context, localizeHTML);
        currentPanel.onDidDispose(
          () => {
            currentPanel = undefined;
          },
          null,
          context.subscriptions
        );

        currentPanel.webview.onDidReceiveMessage(
          (message) => {
            if (!processSelectResourceMessage(currentPanel.webview, message)) {
              switch (message.command) {
                case "checkDir":
                  let checkedDir = Utils.checkDir(message.selectedDir);
                  currentPanel.webview.postMessage({
                    command: "checkedDir",
                    checkedDir: checkedDir,
                  });
                  break;
                case "saveServer":
                  if (message.serverName && message.port && message.address) {
                    const serverId = createServer(
                      message.serverType,
                      message.serverName,
                      message.port,
                      message.address,
                      0,
                      "",
                      true,
                      message.includes,
                      message.group
                    );
                    if (serverId !== undefined) {
                      sendValidationRequest(message.address, message.port, message.serverType).then(
                        (validInfoNode: IValidationInfo) => {
                          ServersConfig.updateBuildVersion(
                            serverId,
                            validInfoNode.build,
                            validInfoNode.secure
                          );

                          currentPanel?.dispose();
                          return;
                        },
                        (err: ResponseError<object>) => {
                          vscode.window.showErrorMessage(err.message);
                        }
                      );
                    }
                  } else {
                    vscode.window.showErrorMessage(
                      vscode.l10n.t("Add Server Fail. Name, port and Address are need")
                    );
                  }

                  if (currentPanel) {
                    if (message.close) {
                      currentPanel.dispose();
                    }
                  }
              }
            }
          },
          undefined,
          context.subscriptions
        );
      }
    });

    vscode.commands.registerCommand("totvs-developer-studio.config", () => {
      if (vscode.workspace.workspaceFolders === undefined) {
        vscode.window.showErrorMessage(vscode.l10n.t("No folder opened."));
        return;
      }
      const servers = ServersConfig.getServerConfigFile();
      if (servers) {
        vscode.window.showTextDocument(vscode.Uri.file(servers));
      }
    });

    // check if there is an open folder
    if (vscode.workspace.workspaceFolders === undefined) {
      vscode.window.showErrorMessage(vscode.l10n.t("No folder opened."));
      return;
    }

    const options: vscode.TreeViewOptions<ServerTreeItem> = {
      treeDataProvider: serverProvider,
      dragAndDropController: serverDragAndDropController,
    };
    // Use only createTreeView here so the drag-and-drop controller remains active.
    context.subscriptions.push(
      vscode.window.createTreeView("totvs_server", options)
    );

    vscode.commands.registerCommand(
      "totvs-developer-studio.connect",
      (serverItem: ServerItem) => {
        let ix = serverProvider.localServerItems.indexOf(serverItem);
        if (ix >= 0) {
          //Verifica se ha um buildVersion cadastrado.
          if (serverItem.buildVersion) {
            inputConnectionParameters(
              context,
              serverItem,
              ConnTypeIds.CONNT_DEBUGGER,
              false
            );
          } else {
            //Há build no servidor
            vscode.window.withProgress(
              {
                location: vscode.ProgressLocation.Window,
                title: vscode.l10n.t("Validating server {0}", serverItem.name),
              },
              async (progress, token) => {
                progress.report({ increment: 0 });
                await doValidation(context, serverItem);
                progress.report({ increment: 100 });
              }
            );
          }
        }
      }
    );

    vscode.commands.registerCommand(
      "totvs-developer-studio.reconnect",
      (serverItem: ServerItem) => {
        let ix = serverProvider.localServerItems.indexOf(serverItem);
        if (ix >= 0) {
          //Verifica se ha um buildVersion cadastrado.
          if (serverItem.buildVersion) {
            inputConnectionParameters(
              context,
              serverItem,
              ConnTypeIds.CONNT_DEBUGGER,
              true
            );
          } else {
            vscode.window.showErrorMessage(
              vscode.l10n.t("Could not reconnect to server {0}", serverItem.name)
            );
          }
        }
      }
    );

    vscode.commands.registerCommand(
      "totvs-developer-studio.disconnect",
      (serverItem: ServerItem) => {
        // Desconexao explicita: a pasta deixa de reconectar neste servidor/ambiente.
        forgetWorkspaceServer(serverItem.id, serverItem.environment);
        if (serverItem.isConnected) {
          vscode.window.withProgress(
            {
              location: vscode.ProgressLocation.Window,
              title: vscode.l10n.t("Disconnecting from the server [{0}]", serverItem.name),
            },
            async (progress, token) => {
              progress.report({ increment: 0 });
              await doDisconnect(serverItem);
              progress.report({ increment: 100 });
            }
          );
        } else {
          serverProvider.connectedServerItem = undefined;
        }
      }
    );

    vscode.commands.registerCommand(
      "totvs-developer-studio.selectenv",
      (environment: EnvSection) => {
        inputConnectionParameters(
          context,
          environment,
          ConnTypeIds.CONNT_DEBUGGER,
          true
        );
      }
    );

    vscode.commands.registerCommand(
      "totvs-developer-studio.delete",
      (serverItem: ServerItem) => {
        let ix = serverProvider.localServerItems.indexOf(serverItem);
        if (ix >= 0) {
          ServersConfig.deleteServer(serverItem.id);
        }
      }
    );

    vscode.commands.registerCommand(
      "totvs-developer-studio.delete.environment",
      (environmentItem: EnvSection) => {
        ServersConfig.deleteEnvironmentServer(environmentItem);
      }
    );

    vscode.commands.registerCommand(
      "totvs-developer-studio.clear-oidc-token",
      async (serverItem: ServerItem) => {
        const environment = serverItem.environment;
        const userName = serverItem.username;
        languageClient.info(`Comando para limpar token OIDC chamado para server: ${serverItem.name}, environment: ${environment}, userName: ${userName}`);
        const cleared = await clearOIDCToken(serverItem, serverItem.address, environment, userName);
        if (cleared) {
          vscode.window.showInformationMessage(
            vscode.l10n.t("Totvs Identity token successfully removed for server {0}.", serverItem.name)
          );
        } else {
          vscode.window.showWarningMessage(
            vscode.l10n.t("No Totvs Identity token found for server {0}.", serverItem.name)
          );
        }
      }
    );

    vscode.commands.registerCommand(
      "totvs-developer-studio.rename",
      (serverItem: ServerItem) => {
        let ix = serverProvider.localServerItems.indexOf(serverItem);
        if (ix >= 0) {
          vscode.window
            .showInputBox({
              placeHolder: vscode.l10n.t("Rename the server"),
              value:
                typeof serverItem.label === "string"
                  ? serverItem.label
                  : (serverItem.label as vscode.TreeItemLabel).label,
            })
            .then((newName: string) => {
              ServersConfig.updateServerName(serverItem.id, newName);
            });
        }
      }
    );

    vscode.commands.registerCommand(
      "totvs-developer-studio.moveToRoot",
      (serverItem: ServerItem) => {
        if (serverProvider.localServerItems.indexOf(serverItem) >= 0) {
          ServersConfig.updateServerGroup(serverItem.id, undefined);
        }
      }
    );

    vscode.commands.registerCommand(
      "totvs-developer-studio.moveToGroup",
      async (serverItem: ServerItem) => {
        if (serverProvider.localServerItems.indexOf(serverItem) >= 0) {
          const newGroup = await vscode.window.showInputBox({
            title: vscode.l10n.t("Move server to group"),
            placeHolder: vscode.l10n.t("Folder/Group (optional)"),
            prompt: vscode.l10n.t(
              "Use / to create subgroups. Leave empty to move the server to root."
            ),
            value: serverItem.group ?? "",
            ignoreFocusOut: true,
          });

          if (newGroup !== undefined) {
            ServersConfig.updateServerGroup(serverItem.id, newGroup);
          }
        }
      }
    );

    vscode.commands.registerCommand(
      "totvs-developer-studio.removeGroup",
      (groupItem: ServerGroupItem) => {
        if (groupItem?.groupPath) {
          ServersConfig.clearGroup(groupItem.groupPath);
        }
      }
    );

    function createServer(
      typeServer: string,
      serverName: string,
      port: number,
      address: string,
      secure: number,
      buildVersion: string,
      showSucess: boolean,
      includes: string[],
      group?: string
    ): string | undefined {
      const serverId = ServersConfig.createNewServer(
        typeServer,
        serverName,
        port,
        address,
        buildVersion,
        secure,
        includes,
        group
      );

      if (serverId !== undefined && showSucess) {
        vscode.window.showInformationMessage(
          vscode.l10n.t("Server saved. Name: {0}", serverName)
        );
      }

      return serverId;
    }

    function getWebViewContent(context, localizeHTML) {
      const htmlOnDiskPath = vscode.Uri.file(
        path.join(context.extensionPath, "src", "server", "addServer.html")
      );
      const cssOnDIskPath = vscode.Uri.file(
        path.join(context.extensionPath, "resources", "css", "form.css")
      );

      const chooseResourcePath = vscode.Uri.file(
        path.join(
          context.extensionPath,
          "resources",
          "script",
          "chooseResource.js"
        )
      );

      const htmlContent = fs.readFileSync(
        htmlOnDiskPath.with({ scheme: "vscode-resource" }).fsPath
      );
      const cssContent = fs.readFileSync(
        cssOnDIskPath.with({ scheme: "vscode-resource" }).fsPath
      );

      const chooseResourceContent = fs.readFileSync(
        chooseResourcePath.with({ scheme: "vscode-resource" }).fsPath
      );

      let runTemplate = compile(htmlContent);

      return runTemplate({
        css: cssContent,
        localize: localizeHTML,
        chooseResourceScript: chooseResourceContent
      });
    }
  }
}

export function doFinishConnectProcess(
  serverItem: ServerItem,
  token: string,
  environment: string
) {
  sendLogMsg(`doFinishConnectProcess acionado`);
  ServersConfig.saveConnectionToken(serverItem.id, token, environment);
  ServersConfig.saveSelectServer(
    serverItem.id,
    token,
    environment,
    serverItem.username
  );
  rememberWorkspaceServer(serverItem.id, environment);

  runCommandUpdateMonitor();
  //let isSafeRPO = serverItem.isSafeRPO; // this is not working returning => undefined
  let isSafeRPO = serverItem.buildVersion.localeCompare("7.00.191205P") > 0;
  // custom context tds-vscode.isSafeRPO
  vscode.commands.executeCommand(
    "setContext",
    "tds-vscode.isSafeRPO",
    isSafeRPO
  );
}

/*
 * O comando é registrado na tela do monitor, portanto, caso ela nao sido aberta, o comando nao existira, entao faz a busca antes de mais nada.
 * Segundo a documentacao, comandos que começam com "_" sao tratados com internos.
 * doc: https://vshaxe.github.io/vscode-extern/VscodeCommands.html
 */
function executeCommand(commandId: string) {
  return vscode.commands.getCommands(false).then((commands: string[]) => {
    let index = commands.indexOf(commandId);
    if (index > -1) {
      vscode.commands.executeCommand(commandId);
    }
  });
}

function runCommandUpdateMonitor() {
  executeCommand("_totvs-developer-studio.updateMonitorPanel");
}

export function connectServer(
  serverItem: ServerItem,
  environment: string,
  connType: ConnTypeIds
) {
  if (serverItem.isConnected && serverItem.environment === environment) {
    vscode.window.showInformationMessage(
      vscode.l10n.t("The server selected is already connected.")
    );
  } else {
    if (serverProvider.connectedServerItem !== undefined) {
      vscode.commands.executeCommand(
        "totvs-developer-studio.disconnect",
        serverProvider.connectedServerItem
      );
    }

    vscode.window.withProgress(
      {
        location: vscode.ProgressLocation.Window,
        title: vscode.l10n.t("Connecting to the server {0}", serverItem.name),
      },
      async (progress, token) => {
        progress.report({ increment: 0 });
        await doConnect(serverItem, environment, connType);
        progress.report({ increment: 100 });
      }
    );
  }
}

export function authenticate(
  serverItem: ServerItem,
  environment: string,
  username: string,
  password: string
) {
  const enconding: string =
    vscode.env.language === "ru"
      ? ENABLE_CODE_PAGE.CP1251
      : ENABLE_CODE_PAGE.CP1252;

  vscode.window.withProgress(
    {
      location: vscode.ProgressLocation.Window,
      title: vscode.l10n.t("Authenticating user [{0}] in server [{1}]", username, serverItem.name),
    },
    async (progress, token) => {
      progress.report({ increment: 0 });
      await sendAuthenticateRequest(
        serverItem,
        environment,
        username,
        password,
        enconding
      )
        .then(
          (result: IAuthenticationInfo) => {
            //let token: string = result.token;
            //return result.sucess ? token : "";
            //return result;
           if (!result.isOidcAuth && result.token) {
            serverItem.username = username;
            doFinishConnectProcess(serverItem, result.token, environment);
          }
          },
          (error: any) => {
            vscode.window.showErrorMessage(error);
          }
        );
        // .then((result: IAuthenticationInfo) => {
        //   if (!result.isOidcAuth && result.token) {
        //     serverItem.username = username;
        //     doFinishConnectProcess(serverItem, result.token, environment);
        //   }
        //});

      progress.report({ increment: 100 });
    }
  );
}

function doReconnect(
  serverItem: ServerItem,
  environment: string,
  connType: ConnTypeIds
): Thenable<boolean> {
  const token = ServersConfig.getSavedTokens(serverItem.id, environment);

  if (token) {
    return sendReconnectRequest(serverItem, token, connType).then(
      (ri: IReconnectInfo) => {
        if (ri.sucess) {
          doFinishConnectProcess(serverItem, ri.token, environment);
        }
        return ri.sucess;
      }
    );
  } else {
    return Promise.resolve(false);
  }
}

export function reconnectServer(
  serverItem: ServerItem,
  environment: string,
  connType: ConnTypeIds
) {
  const connectedServerItem = serverProvider.connectedServerItem;

  if (connectedServerItem !== undefined) {
    async () =>
      await vscode.commands.executeCommand(
        "totvs-developer-studio.disconnect",
        connectedServerItem
      );
  }

  vscode.window.withProgress(
    {
      location: vscode.ProgressLocation.Window,
      title: vscode.l10n.t("Reconnecting to the server {0}", serverItem.name),
    },
    async (progress, token) => {
      progress.report({ increment: 0 });
      await doReconnect(serverItem, environment, connType);
      progress.report({ increment: 100 });
    }
  );
}

export function reconnectLastServer() {
  const lastConnectedServer = ServersConfig.lastConnectedServer();
  if (lastConnectedServer) {
    reconnectServer(
      lastConnectedServer,
      lastConnectedServer.environment,
      ConnTypeIds.CONNT_DEBUGGER
    );
  }
}

/*
 * Servidor por pasta/workspace.
 * O VS Code reinicia o "extension host" ao trocar de pasta, o que encerra a
 * conexao. Guardamos no workspaceState o servidor e o ambiente usados em cada
 * pasta, para reconectar neles ao reabri-la (configuracao
 * "totvsLanguageServer.reconnectWorkspaceServer").
 */
const WORKSPACE_SERVER_KEY = "tds-vscode.workspaceServer";

interface IWorkspaceServer {
  serverId: string;
  environment: string;
}

let workspaceState: vscode.Memento | undefined = undefined;

export function setWorkspaceState(memento: vscode.Memento) {
  workspaceState = memento;
}

function hasWorkspace(): boolean {
  return (
    vscode.workspace.workspaceFolders !== undefined &&
    vscode.workspace.workspaceFolders.length > 0
  );
}

function rememberWorkspaceServer(serverId: string, environment: string) {
  if (workspaceState && hasWorkspace() && serverId && environment) {
    const value: IWorkspaceServer = { serverId: serverId, environment: environment };
    workspaceState.update(WORKSPACE_SERVER_KEY, value);
  }
}

function forgetWorkspaceServer(serverId: string, environment: string) {
  if (workspaceState && hasWorkspace()) {
    const value = workspaceState.get<IWorkspaceServer>(WORKSPACE_SERVER_KEY);
    if (
      value &&
      value.serverId === serverId &&
      value.environment === environment
    ) {
      workspaceState.update(WORKSPACE_SERVER_KEY, undefined);
    }
  }
}

/**
 * Reconecta ao servidor/ambiente usado por ultimo na pasta/workspace aberta.
 * @returns true se havia servidor registrado para a pasta e a reconexao foi disparada.
 */
export function reconnectWorkspaceServer(memento: vscode.Memento): boolean {
  setWorkspaceState(memento);
  if (!hasWorkspace()) {
    return false;
  }

  const value = memento.get<IWorkspaceServer>(WORKSPACE_SERVER_KEY);
  if (!value || !value.serverId || !value.environment) {
    return false;
  }

  const serverItem: ServerItem = ServersConfig.getServerById(value.serverId);
  if (!serverItem) {
    memento.update(WORKSPACE_SERVER_KEY, undefined);
    return false;
  }

  vscode.window.withProgress(
    {
      location: vscode.ProgressLocation.Window,
      title: vscode.l10n.t("Reconnecting to the server {0}", serverItem.name),
    },
    async () => {
      const ok = await doReconnect(
        serverItem,
        value.environment,
        ConnTypeIds.CONNT_DEBUGGER
      ).then(
        (result) => result,
        () => false
      );
      if (!ok) {
        vscode.window.showWarningMessage(
          vscode.l10n.t(
            "Could not reconnect to the server {0} ({1}) used in this folder. Connect manually.",
            serverItem.name,
            value.environment
          )
        );
      }
    }
  );
  return true;
}

class NodeError {
  code: number;
  message: string;
}

function handleError(nodeError: NodeError) {
  vscode.window.showErrorMessage(nodeError.code + ": " + nodeError.message);
}

async function doDisconnect(serverItem: ServerItem) {
  await sendDisconnectRequest(serverItem).then(
    (ti: ITokenInfo) => {
      // Independente do resultado retornado pelo LS, no final do processo de
      // desconexao o servidor deve ser considerado desconectado. Limpar o
      // connectedServerItem dispara o refresh da tree view, atualizando icones
      // e os contextValue usados nos "when" dos menus de contexto.
      serverProvider.connectedServerItem = undefined;

      executeCommand("_totvs-developer-studio.clearMonitorPanel");
    },
    (err: ResponseError<object>) => {
      serverProvider.connectedServerItem = undefined;
      handleError(err);
    }
  );
}

async function doValidation(
  context: vscode.ExtensionContext,
  serverItem: ServerItem
) {
  await sendValidationRequest(serverItem.address, serverItem.port, serverItem.type).then(
    (validationInfo: IValidationInfo) => {
      //retornou uma versao valida no servidor.
      const updated = ServersConfig.updateBuildVersion(
        serverItem.id,
        validationInfo.build,
        validationInfo.secure
      );
      serverItem.buildVersion = validationInfo.build;
      if (updated) {
        //continua a autenticacao.
        inputConnectionParameters(
          context,
          serverItem,
          ConnTypeIds.CONNT_DEBUGGER,
          false
        );
      }
      return;
    },
    (err: ResponseError<object>) => {
      vscode.window.showErrorMessage(err.message);
    }
  );
}

async function doConnect(
  serverItem: ServerItem,
  environment: string,
  connType: ConnTypeIds
) {
  await sendConnectRequest(serverItem, environment, connType).then(
    (result: ITokenInfo) => {
      if (result.sucess) {
        if (result.needAuthentication) {
          serverItem.token = result.token;
          inputAuthenticationParameters(serverItem, environment);
        } else {
          doFinishConnectProcess(serverItem, result.token, environment);
        }
      }
      return result.sucess;
    },
    (error) => {
      vscode.window.showErrorMessage(error);
    }
  );
}

export function createNewProtheusServer(
  serverName: string,
  port: number,
  address: string,
  secure: boolean,
  buildVersion: string,
  environment: string,
  username: string,
): Promise<boolean> {
  return new Promise<boolean>((resolve, reject) => {
    const serverId = ServersConfig.createNewServer(
      "totvs_server_protheus",
      serverName,
      port,
      address,
      buildVersion,
      secure,
      [],
      undefined
    );
    if (serverId !== undefined) {
      ServersConfig.saveServerEnvironmentUsername(serverId, environment, username);
      resolve(true);
    } else {
      resolve(false);
    }
  });
}

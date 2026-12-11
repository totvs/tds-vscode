import * as path from "path";
import * as vscode from "vscode";
import { TotvsLanguageClientA } from "./TotvsLanguageClientA";

// Extensões de fontes AdvPL/TLPP/4GL que devem ser notificadas ao LS.
// Includes (.ch, .th) ficam de fora propositalmente.
const SOURCE_EXTENSIONS: ReadonlySet<string> = new Set([
  ".prw",
  ".prg",
  ".prx",
  ".ppx",
  ".ppp",
  ".tlpp",
  ".ahu",
  ".apl",
  ".apw",
  ".4gl",
  ".per",
]);

/**
 * Mantém apenas URIs `file:` com extensão de fonte, sem duplicadas
 * (preservando a ordem original).
 */
export function filterOpenedSources(uris: string[]): string[] {
  const result: string[] = [];
  const seen = new Set<string>();

  for (const value of uris) {
    let uri: vscode.Uri;
    try {
      uri = vscode.Uri.parse(value, true);
    } catch {
      continue;
    }

    if (uri.scheme !== "file") {
      continue;
    }

    const ext = path.extname(uri.path).toLowerCase();
    if (!SOURCE_EXTENSIONS.has(ext)) {
      continue;
    }

    const key = uri.toString();
    if (!seen.has(key)) {
      seen.add(key);
      result.push(key);
    }
  }

  return result;
}

/**
 * Lista os fontes abertos em abas (inclusive as ainda não carregadas
 * após a restauração da sessão).
 */
export function collectOpenedSources(): string[] {
  const uris: string[] = [];

  for (const group of vscode.window.tabGroups.all) {
    for (const tab of group.tabs) {
      if (tab.input instanceof vscode.TabInputText) {
        uris.push(tab.input.uri.toString());
      }
    }
  }

  return filterOpenedSources(uris);
}

/**
 * Carrega os fontes abertos em abas que ainda não são `TextDocument`.
 * O próprio language client envia `textDocument/didOpen` ao LS para cada
 * documento carregado que casa com o `documentSelector`.
 */
export async function openTabSources(client: TotvsLanguageClientA): Promise<void> {
  try {
    const loaded = new Set(
      vscode.workspace.textDocuments.map((d) => d.uri.toString())
    );
    const uris = collectOpenedSources().filter((u) => !loaded.has(u));

    const results = await Promise.allSettled(
      uris.map((u) => vscode.workspace.openTextDocument(vscode.Uri.parse(u)))
    );

    let opened = 0;
    results.forEach((result, index) => {
      if (result.status === "fulfilled") {
        opened++;
      } else {
        client.error(`Falha ao abrir ${uris[index]}`, result.reason, false);
      }
    });

    client.outputChannel.appendLine(
      `                     Opened sources sent to LS: ${opened}`
    );
  } catch (e) {
    client.error("Falha ao enviar fontes abertos ao LS", e, false);
  }
}

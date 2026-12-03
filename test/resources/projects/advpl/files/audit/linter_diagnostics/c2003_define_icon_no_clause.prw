// Do not submit this file to the repository if any corrections are made.
#include "protheus.ch"

// DEFINE ICON <oIcon> sem clausulas: aceito pelo #xcommand de protheus.ch
// ("DEFINE ICON <oIcon> [ <resource: ...> ] [ <file: ...> ] [ WHEN ... ]"), mas gera
// C2003 Syntax Error na linha do comando no modo padrao: o resultado do #xcommand e "<oIcon> := <cResName>" e, sem
// clausulas, vira "oIcon := ". No tree-sitter (fonte sem pre-processamento) nao ha erro e o teste e pulado.
User Function C2003Icon()
	Local oIcon

	DEFINE ICON oIcon
Return oIcon

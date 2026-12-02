// Do not submit this file to the repository if any corrections are made.
#include "protheus.ch"

// DEFINE ICON <oIcon> sem clausulas: aceito pelo #xcommand de protheus.ch
// ("DEFINE ICON <oIcon> [ <resource: ...> ] [ <file: ...> ] [ WHEN ... ]"), mas gera
// C2003 Syntax Error na linha do comando (padrao e tree-sitter).
User Function C2003Icon()
	Local oIcon

	DEFINE ICON oIcon
Return oIcon

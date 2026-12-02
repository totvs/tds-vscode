// Do not submit this file to the repository if any corrections are made.
#include "protheus.ch"

// DEFINE MESSAGE sem BAR, sem objeto e sem clausulas: aceito pelo #xcommand de protheus.ch
// ("DEFINE MESSAGE [ BAR ] [<oMsg>] [ OF ... ] ..."), mas gera C2003 Syntax Error na linha
// do comando (padrao e tree-sitter).
User Function C2003Message()
	DEFINE MESSAGE
Return

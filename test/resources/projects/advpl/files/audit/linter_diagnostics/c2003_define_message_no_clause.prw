// Do not submit this file to the repository if any corrections are made.
#include "protheus.ch"

// DEFINE MESSAGE sem BAR, sem objeto e sem clausulas: aceito pelo #xcommand de protheus.ch
// ("DEFINE MESSAGE [ BAR ] [<oMsg>] [ OF ... ] ..."), mas gera C2003 Syntax Error na linha do comando no
// modo padrao: o resultado e "[<oMsg>:=] <oWnd>:oMsgBar := TMsgBar():New(...)" e, sem OF, comeca com ":".
// No tree-sitter (fonte sem pre-processamento) nao ha erro e o teste e pulado.
User Function C2003Message()
	DEFINE MESSAGE
Return

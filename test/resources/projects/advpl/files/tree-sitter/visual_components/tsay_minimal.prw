// Non-functional sources. For testing purposes only.
// Componente visual TSay pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTSayMinimal()
	Local oSay

	// SAY: linha, coluna e texto
	@ 010, 010 SAY "Name:"

	// SAY com objeto: linha, coluna, objeto, PROMPT e texto
	@ 025, 010 SAY oSay PROMPT "Name:"

Return

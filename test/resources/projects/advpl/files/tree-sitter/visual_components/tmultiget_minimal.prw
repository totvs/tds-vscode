// Non-functional sources. For testing purposes only.
// Componente visual TMultiGet pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMultiGetMinimal()
	Local oMultiGet
	Local cMemo     := ""

	// GET MULTILINE: linha, coluna, variavel e MULTILINE
	@ 010, 010 GET cMemo MULTILINE

	// GET MULTILINE com objeto
	@ 060, 010 GET oMultiGet VAR cMemo MULTILINE

Return

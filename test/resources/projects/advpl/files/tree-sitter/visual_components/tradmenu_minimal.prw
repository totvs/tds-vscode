// Non-functional sources. For testing purposes only.
// Componente visual TRadMenu pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTRadMenuMinimal()
	Local oRadio
	Local nRadio    := 1

	// RADIO: linha, coluna e variavel
	@ 010, 010 RADIO nRadio

	// RADIO com objeto
	@ 040, 010 RADIO oRadio VAR nRadio

Return

// Non-functional sources. For testing purposes only.
// Componente visual TScrollBox pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTScrollBoxMinimal()
	Local oScrollBox

	// SCROLLBOX sem objeto
	@ 010, 010 SCROLLBOX

	// SCROLLBOX com objeto
	@ 120, 010 SCROLLBOX oScrollBox

Return

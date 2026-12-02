// Non-functional sources. For testing purposes only.
// Componente visual TMenu pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMenuMinimal()
	Local oMenu

	// MENU sem objeto ... ENDMENU
	MENU
	ENDMENU

	// MENU com objeto ... ENDMENU
	MENU oMenu
	ENDMENU

	// ACTIVATE POPUP: somente o objeto
	ACTIVATE POPUP oMenu

Return

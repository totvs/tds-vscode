// Non-functional sources. For testing purposes only.
// Componente visual TScrollBar pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTScrollBarMinimal()
	Local oScrollBar

	// SCROLLBAR sem objeto
	@ 010, 010 SCROLLBAR

	// SCROLLBAR com objeto
	@ 030, 010 SCROLLBAR oScrollBar

Return

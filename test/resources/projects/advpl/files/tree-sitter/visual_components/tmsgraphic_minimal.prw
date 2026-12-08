// Non-functional sources. For testing purposes only.
// Componente visual TMsGraphic pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMsGraphicMinimal()
	Local oGraphic

	// MSGRAPHIC sem objeto
	@ 010, 010 MSGRAPHIC

	// MSGRAPHIC com objeto
	@ 100, 010 MSGRAPHIC oGraphic

Return

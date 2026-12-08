// Non-functional sources. For testing purposes only.
// Componente visual MsCalendGrid pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMsCalendGridMinimal()
	Local oCalendGrid

	// CALENDGRID sem objeto
	@ 010, 010 CALENDGRID

	// CALENDGRID com objeto
	@ 080, 010 CALENDGRID oCalendGrid

Return

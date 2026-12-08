// Non-functional sources. For testing purposes only.
// Componente visual TMenuItem pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMenuItemMinimal()
	Local oMenu
	Local oMenuItem
	Local oSeparator

	MENU oMenu
		// MENUITEM: somente o titulo
		MENUITEM "&Open"

		// MENUITEM com objeto: objeto, PROMPT e titulo
		MENUITEM oMenuItem PROMPT "&Save"

		// SEPARATOR sem objeto
		SEPARATOR

		// SEPARATOR com objeto
		SEPARATOR oSeparator
	ENDMENU

Return

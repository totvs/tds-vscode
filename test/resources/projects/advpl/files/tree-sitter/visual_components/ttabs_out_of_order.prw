// Non-functional sources. For testing purposes only.
// Componente visual TTabs pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTTabsOutOfOrder()
	Local oDlg
	Local oTabs

	// TABS: SIZE, OPTION, PIXEL, PROMPT e OF (inverso do #xcommand)
	@ 010, 010 TABS oTabs ;
		SIZE 150, 015 ;
		OPTION 1 ;
		PIXEL ;
		PROMPT "Tab 1", "Tab 2" ;
		OF oDlg

Return

// Non-functional sources. For testing purposes only.
// Componente visual TTabs pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTTabsOptional()
	Local oDlg
	Local oTabs

	// TABS com 3 opcionais na ordem do #xcommand: OF, PROMPT e ACTION
	@ 010, 010 TABS oTabs ;
		OF oDlg ;
		PROMPT "Tab 1", "Tab 2" ;
		ACTION {|| .T.}

Return

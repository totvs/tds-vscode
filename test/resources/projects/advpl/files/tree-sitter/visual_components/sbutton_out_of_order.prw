// Non-functional sources. For testing purposes only.
// Componente visual SButton pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcSButtonOutOfOrder()
	Local oDlg
	Local oSButton

	// DEFINE SBUTTON: WHEN, ENABLE, OF, TYPE e FROM (inverso do #xcommand)
	DEFINE SBUTTON oSButton ;
		WHEN .T. ;
		ENABLE ;
		OF oDlg ;
		TYPE 1 ;
		FROM 010, 010

Return

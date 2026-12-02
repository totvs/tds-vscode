// Non-functional sources. For testing purposes only.
// Componente visual MsWorkTime pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMsWorkTimeOutOfOrder()
	Local oDlg
	Local oWorkTime

	// WORKTIME: ON CHANGE, OF, VALUE e SIZE (inverso do #xcommand)
	@ 010, 010 WORKTIME oWorkTime ;
		ON CHANGE {|| .T.} ;
		OF oDlg ;
		VALUE "" ;
		SIZE 150, 020

Return

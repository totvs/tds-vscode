// Non-functional sources. For testing purposes only.
// Componente visual MSDialog pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMSDialogOutOfOrder()
	Local oDlg

	// DEFINE MSDIALOG: PIXEL, FROM ... TO e TITLE (inverso do #xcommand)
	DEFINE MSDIALOG oDlg ;
		PIXEL ;
		FROM 000, 000 TO 200, 400 ;
		TITLE "Dialog"

	// ACTIVATE MSDIALOG: ON INIT, VALID e CENTERED (inverso do #xcommand)
	ACTIVATE MSDIALOG oDlg ;
		ON INIT {|| .T.} ;
		VALID .T. ;
		CENTERED

Return

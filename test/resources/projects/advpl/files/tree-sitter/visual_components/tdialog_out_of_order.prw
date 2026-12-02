// Non-functional sources. For testing purposes only.
// Componente visual TDialog pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTDialogOutOfOrder()
	Local oDialog

	// DEFINE DIALOG: PIXEL, FROM ... TO e TITLE (inverso do #xcommand)
	DEFINE DIALOG oDialog ;
		PIXEL ;
		FROM 000, 000 TO 200, 300 ;
		TITLE "Dialog"

	// ACTIVATE DIALOG: ON INIT, VALID e CENTERED (inverso do #xcommand)
	ACTIVATE DIALOG oDialog ;
		ON INIT {|| .T.} ;
		VALID .T. ;
		CENTERED

Return

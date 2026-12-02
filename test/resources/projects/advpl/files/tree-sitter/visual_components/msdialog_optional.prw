// Non-functional sources. For testing purposes only.
// Componente visual MSDialog pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMSDialogOptional()
	Local oDlg

	// DEFINE MSDIALOG com 3 opcionais na ordem do #xcommand: TITLE, FROM ... TO e PIXEL
	DEFINE MSDIALOG oDlg ;
		TITLE "Dialog" ;
		FROM 000, 000 TO 200, 400 ;
		PIXEL

	// ACTIVATE MSDIALOG com 3 opcionais na ordem do #xcommand: CENTERED, VALID e ON INIT
	ACTIVATE MSDIALOG oDlg ;
		CENTERED ;
		VALID .T. ;
		ON INIT {|| .T.}

Return

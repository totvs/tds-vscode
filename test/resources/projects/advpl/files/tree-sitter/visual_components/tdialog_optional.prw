// Non-functional sources. For testing purposes only.
// Componente visual TDialog pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTDialogOptional()
	Local oDialog

	// DEFINE DIALOG com 3 opcionais na ordem do #xcommand: TITLE, FROM ... TO e PIXEL
	DEFINE DIALOG oDialog ;
		TITLE "Dialog" ;
		FROM 000, 000 TO 200, 300 ;
		PIXEL

	// ACTIVATE DIALOG com 3 opcionais na ordem do #xcommand: CENTERED, VALID e ON INIT
	ACTIVATE DIALOG oDialog ;
		CENTERED ;
		VALID .T. ;
		ON INIT {|| .T.}

Return

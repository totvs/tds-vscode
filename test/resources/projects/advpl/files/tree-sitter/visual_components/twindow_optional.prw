// Non-functional sources. For testing purposes only.
// Componente visual TWindow pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTWindowOptional()
	Local oWnd

	// DEFINE WINDOW com 3 opcionais na ordem do #xcommand: FROM ... TO, TITLE e PIXEL
	DEFINE WINDOW oWnd ;
		FROM 000, 000 TO 400, 600 ;
		TITLE "Window" ;
		PIXEL

	// ACTIVATE WINDOW com 3 opcionais na ordem do #xcommand: MAXIMIZED, ON INIT e VALID
	ACTIVATE WINDOW oWnd ;
		MAXIMIZED ;
		ON INIT {|| .T.} ;
		VALID .T.

Return

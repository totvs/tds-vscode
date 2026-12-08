// Non-functional sources. For testing purposes only.
// Componente visual TWindow pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTWindowOutOfOrder()
	Local oWnd

	// DEFINE WINDOW: PIXEL, TITLE e FROM ... TO (inverso do #xcommand)
	DEFINE WINDOW oWnd ;
		PIXEL ;
		TITLE "Window" ;
		FROM 000, 000 TO 400, 600

	// ACTIVATE WINDOW: VALID, ON INIT e MAXIMIZED (inverso do #xcommand)
	ACTIVATE WINDOW oWnd ;
		VALID .T. ;
		ON INIT {|| .T.} ;
		MAXIMIZED

Return

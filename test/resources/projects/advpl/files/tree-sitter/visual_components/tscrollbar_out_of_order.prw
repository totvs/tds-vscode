// Non-functional sources. For testing purposes only.
// Componente visual TScrollBar pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTScrollBarOutOfOrder()
	Local oDlg
	Local oScrollBar

	// SCROLLBAR: OF, PIXEL, SIZE, RANGE e VERTICAL (inverso do #xcommand)
	@ 010, 010 SCROLLBAR oScrollBar ;
		OF oDlg ;
		PIXEL ;
		SIZE 010, 180 ;
		RANGE 0, 100 ;
		VERTICAL

Return

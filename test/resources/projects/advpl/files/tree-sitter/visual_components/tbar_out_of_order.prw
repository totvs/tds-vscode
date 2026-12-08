// Non-functional sources. For testing purposes only.
// Componente visual TBar pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTBarOutOfOrder()
	Local oCursor
	Local oDlg
	Local oBar

	// DEFINE BUTTONBAR: NOAUTOADJUST, CURSOR, OF e SIZE (inverso do #xcommand)
	DEFINE BUTTONBAR oBar ;
		NOAUTOADJUST ;
		CURSOR oCursor ;
		OF oDlg ;
		SIZE 025, 025

Return

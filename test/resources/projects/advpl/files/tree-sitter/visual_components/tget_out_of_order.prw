// Non-functional sources. For testing purposes only.
// Componente visual TGet pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTGetOutOfOrder()
	Local oDlg
	Local oFont
	Local cName     := Space(40)
	Local oGet
	Local cPass     := Space(10)

	// GET: WHEN, SIZE, VALID, PICTURE e OF (inverso do #xcommand)
	@ 010, 060 GET oGet VAR cName ;
		WHEN .T. ;
		SIZE 100, 010 ;
		VALID !Empty(cName) ;
		PICTURE "@!" ;
		OF oDlg

	// GET: PASSWORD, PIXEL, FONT, COLOR e OF
	@ 025, 060 GET cPass ;
		PASSWORD ;
		PIXEL ;
		FONT oFont ;
		COLOR CLR_BLACK, CLR_WHITE ;
		OF oDlg

Return

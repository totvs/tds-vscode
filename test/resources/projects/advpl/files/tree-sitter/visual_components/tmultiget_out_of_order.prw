// Non-functional sources. For testing purposes only.
// Componente visual TMultiGet pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMultiGetOutOfOrder()
	Local oDlg
	Local oMultiGet
	Local cMemo     := ""

	// GET MULTILINE: SIZE, HSCROLL, MULTILINE e OF (inverso do #command)
	@ 010, 010 GET oMultiGet VAR cMemo ;
		SIZE 200, 040 ;
		HSCROLL ;
		MULTILINE ;
		OF oDlg

Return

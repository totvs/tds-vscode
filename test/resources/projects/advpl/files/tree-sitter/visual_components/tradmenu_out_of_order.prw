// Non-functional sources. For testing purposes only.
// Componente visual TRadMenu pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTRadMenuOutOfOrder()
	Local oDlg
	Local oRadio
	Local nRadio    := 1

	// RADIO: PIXEL, SIZE, OF e ITEMS (inverso do #xcommand)
	@ 010, 010 RADIO oRadio VAR nRadio ;
		PIXEL ;
		SIZE 060, 030 ;
		OF oDlg ;
		ITEMS "Option 1", "Option 2"

Return

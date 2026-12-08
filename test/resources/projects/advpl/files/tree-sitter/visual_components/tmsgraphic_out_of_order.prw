// Non-functional sources. For testing purposes only.
// Componente visual TMsGraphic pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMsGraphicOutOfOrder()
	Local oDlg
	Local oGraphic

	// MSGRAPHIC: COLOR, OF e SIZE (inverso do #xcommand)
	@ 010, 010 MSGRAPHIC oGraphic ;
		COLOR CLR_BLACK, CLR_WHITE ;
		OF oDlg ;
		SIZE 150, 080

Return

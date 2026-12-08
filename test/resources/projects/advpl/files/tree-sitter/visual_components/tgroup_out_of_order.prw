// Non-functional sources. For testing purposes only.
// Componente visual TGroup pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTGroupOutOfOrder()
	Local oDlg
	Local oGroup

	// GROUP: DESIGN, PIXEL, OF e LABEL (inverso do #xcommand)
	@ 010, 010 GROUP oGroup TO 100, 200 ;
		DESIGN ;
		PIXEL ;
		OF oDlg ;
		LABEL "Group"

Return

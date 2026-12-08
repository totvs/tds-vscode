// Non-functional sources. For testing purposes only.
// Componente visual MsCalendGrid pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMsCalendGridOutOfOrder()
	Local oDlg
	Local oCalendGrid

	// CALENDGRID: FILLALLLINES, DEFCOLOR, OF e SIZE (inverso do #xcommand)
	@ 010, 010 CALENDGRID oCalendGrid ;
		FILLALLLINES ;
		DEFCOLOR CLR_YELLOW ;
		OF oDlg ;
		SIZE 200, 060

Return

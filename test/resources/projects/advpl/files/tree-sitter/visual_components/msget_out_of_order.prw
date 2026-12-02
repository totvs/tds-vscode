// Non-functional sources. For testing purposes only.
// Componente visual MsGet pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMsGetOutOfOrder()
	Local oDlg
	Local oMsGet
	Local cName     := Space(40)

	// MSGET: F3, PIXEL, SIZE e OF (inverso do #xcommand)
	@ 010, 010 MSGET oMsGet VAR cName ;
		F3 "SA1" ;
		PIXEL ;
		SIZE 100, 010 ;
		OF oDlg

Return

// Non-functional sources. For testing purposes only.
// Componente visual MsCalendGrid pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMsCalendGridOptional()
	Local oDlg
	Local oCalendGrid

	// CALENDGRID com 3 opcionais na ordem do #xcommand: SIZE, DATEINI e OF
	@ 010, 010 CALENDGRID oCalendGrid ;
		SIZE 200, 060 ;
		DATEINI Date() ;
		OF oDlg

Return

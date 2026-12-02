// Non-functional sources. For testing purposes only.
// Componente visual TPanel pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTPanelOutOfOrder()
	Local oDlg
	Local oFont
	Local oPanel

	// MSPANEL: RAISED, SIZE, FONT e OF (inverso do #xcommand)
	@ 010, 010 MSPANEL oPanel ;
		RAISED ;
		SIZE 100, 060 ;
		FONT oFont ;
		OF oDlg

Return

// Non-functional sources. For testing purposes only.
// Componente visual TMenu pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMenuOptional()
	Local oDlg
	Local oMenu

	// MENU com 3 opcionais na ordem do #xcommand: POPUP, FROM e OF
	MENU oMenu ;
		POPUP ;
		FROM 000, 000 ;
		OF oDlg
	ENDMENU

	// ACTIVATE POPUP com 2 opcionais na ordem do #xcommand: AT e OF
	ACTIVATE POPUP oMenu ;
		AT 010, 010 ;
		OF oDlg

Return

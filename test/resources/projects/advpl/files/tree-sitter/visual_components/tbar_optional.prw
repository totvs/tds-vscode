// Non-functional sources. For testing purposes only.
// Componente visual TBar pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTBarOptional()
	Local oDlg
	Local oBar

	// DEFINE BUTTONBAR com 3 opcionais na ordem do #xcommand: SIZE, TOP e OF
	DEFINE BUTTONBAR oBar ;
		SIZE 025, 025 ;
		TOP ;
		OF oDlg

Return

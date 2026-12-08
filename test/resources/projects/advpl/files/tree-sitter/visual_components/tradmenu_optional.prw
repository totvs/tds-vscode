// Non-functional sources. For testing purposes only.
// Componente visual TRadMenu pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTRadMenuOptional()
	Local oDlg
	Local oRadio
	Local nRadio    := 1

	// RADIO com 3 opcionais na ordem do #xcommand: ITEMS, OF e ON CHANGE
	@ 010, 010 RADIO oRadio VAR nRadio ;
		ITEMS "Option 1", "Option 2" ;
		OF oDlg ;
		ON CHANGE {|| .T.}

Return

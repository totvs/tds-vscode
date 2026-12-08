// Non-functional sources. For testing purposes only.
// Componente visual SButton pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcSButtonOptional()
	Local oDlg
	Local oSButton

	// DEFINE SBUTTON com 3 opcionais na ordem do #xcommand: FROM, TYPE e OF
	DEFINE SBUTTON oSButton ;
		FROM 010, 010 ;
		TYPE 1 ;
		OF oDlg

Return

// Non-functional sources. For testing purposes only.
// Componente visual TMsGraphic pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMsGraphicOptional()
	Local oDlg
	Local oFont
	Local oGraphic

	// MSGRAPHIC com 3 opcionais na ordem do #xcommand: SIZE, FONT e OF
	@ 010, 010 MSGRAPHIC oGraphic ;
		SIZE 150, 080 ;
		FONT oFont ;
		OF oDlg

Return

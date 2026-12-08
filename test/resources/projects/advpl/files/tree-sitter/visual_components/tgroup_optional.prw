// Non-functional sources. For testing purposes only.
// Componente visual TGroup pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTGroupOptional()
	Local oDlg
	Local oGroup

	// GROUP com 3 opcionais na ordem do #xcommand: LABEL, OF e PIXEL
	@ 010, 010 GROUP oGroup TO 100, 200 ;
		LABEL "Group" ;
		OF oDlg ;
		PIXEL

Return

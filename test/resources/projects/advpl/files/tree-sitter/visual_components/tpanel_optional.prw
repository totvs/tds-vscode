// Non-functional sources. For testing purposes only.
// Componente visual TPanel pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTPanelOptional()
	Local oDlg
	Local oPanel

	// MSPANEL com 3 opcionais na ordem do #xcommand: PROMPT, OF e SIZE
	@ 010, 010 MSPANEL oPanel PROMPT "Panel" ;
		OF oDlg ;
		SIZE 100, 060

Return

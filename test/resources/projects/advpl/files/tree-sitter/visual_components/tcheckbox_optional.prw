// Non-functional sources. For testing purposes only.
// Componente visual TCheckBox pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTCheckBoxOptional()
	Local oDlg
	Local oCheckBox
	Local lActive   := .T.

	// CHECKBOX com 3 opcionais na ordem do #xcommand: PROMPT, OF e SIZE
	@ 010, 010 CHECKBOX oCheckBox VAR lActive ;
		PROMPT "Active" ;
		OF oDlg ;
		SIZE 060, 010

Return

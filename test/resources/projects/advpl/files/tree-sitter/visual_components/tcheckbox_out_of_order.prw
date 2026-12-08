// Non-functional sources. For testing purposes only.
// Componente visual TCheckBox pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTCheckBoxOutOfOrder()
	Local oCheckBox
	Local lActive   := .T.

	// CHECKBOX: WHEN, PIXEL, SIZE e PROMPT (inverso do #xcommand)
	@ 010, 010 CHECKBOX oCheckBox VAR lActive ;
		WHEN .T. ;
		PIXEL ;
		SIZE 060, 010 ;
		PROMPT "Active"

Return

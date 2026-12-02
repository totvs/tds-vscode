// Non-functional sources. For testing purposes only.
// Componente visual TCheckBox pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTCheckBoxMinimal()
	Local oCheckBox
	Local lActive   := .T.

	// CHECKBOX: linha, coluna e variavel
	@ 010, 010 CHECKBOX lActive

	// CHECKBOX com objeto: linha, coluna, objeto, VAR e variavel
	@ 025, 010 CHECKBOX oCheckBox VAR lActive

Return

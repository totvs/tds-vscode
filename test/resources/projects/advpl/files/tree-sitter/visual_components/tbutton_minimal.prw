// Non-functional sources. For testing purposes only.
// Componente visual TButton pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTButtonMinimal()
	Local oButton
	Local oResButton

	// BUTTON: linha, coluna e titulo
	@ 010, 010 BUTTON "OK"

	// BUTTON com objeto: linha, coluna, objeto, PROMPT e titulo
	@ 030, 010 BUTTON oButton PROMPT "OK"

	// BUTTON RESOURCE: linha, coluna, objeto, RESOURCE e recurso
	@ 050, 010 BUTTON oResButton RESOURCE "OK"

Return

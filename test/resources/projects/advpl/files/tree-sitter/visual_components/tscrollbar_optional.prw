// Non-functional sources. For testing purposes only.
// Componente visual TScrollBar pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTScrollBarOptional()
	Local oScrollBar

	// SCROLLBAR com 3 opcionais na ordem do #xcommand: HORIZONTAL, RANGE e SIZE
	@ 010, 010 SCROLLBAR oScrollBar ;
		HORIZONTAL ;
		RANGE 0, 100 ;
		SIZE 180, 010

Return

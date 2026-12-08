// Non-functional sources. For testing purposes only.
// Componente visual Cursor pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcCursorOptional()
	Local oCursor

	// DEFINE CURSOR com 2 opcionais na ordem do #xcommand: RESOURCE e cursor predefinido
	DEFINE CURSOR oCursor ;
		RESOURCE "HAND" ;
		HAND

Return

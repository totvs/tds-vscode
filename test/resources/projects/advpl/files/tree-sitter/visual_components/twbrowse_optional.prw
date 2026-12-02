// Non-functional sources. For testing purposes only.
// Componente visual TWBrowse pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTWBrowseOptional()
	Local oBrowse
	Local aFields   := {"A1_COD", "A1_NOME"}

	// LISTBOX ... FIELDS com 3 opcionais na ordem do #xcommand: ALIAS, HEADERS e SIZE
	@ 010, 010 LISTBOX oBrowse FIELDS aFields[1], aFields[2] ;
		ALIAS "SA1" ;
		HEADERS "Code", "Name" ;
		SIZE 200, 060

Return

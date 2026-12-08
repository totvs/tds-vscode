// Non-functional sources. For testing purposes only.
// Componente visual TWBrowse pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTWBrowseOutOfOrder()
	Local oBrowse
	Local aFields   := {"A1_COD", "A1_NOME"}

	// LISTBOX ... FIELDS: PIXEL, SIZE, HEADERS e ALIAS (inverso do #xcommand)
	@ 010, 010 LISTBOX oBrowse FIELDS aFields[1], aFields[2] ;
		PIXEL ;
		SIZE 200, 060 ;
		HEADERS "Code", "Name" ;
		ALIAS "SA1"

Return

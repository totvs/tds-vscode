// Non-functional sources. For testing purposes only.
// Componente visual TWBrowse pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTWBrowseMinimal()
	Local oBrowse
	Local aFields   := {"A1_COD", "A1_NOME"}

	// LISTBOX ... FIELDS: linha, coluna, objeto e campos
	@ 010, 010 LISTBOX oBrowse FIELDS aFields[1], aFields[2]

Return

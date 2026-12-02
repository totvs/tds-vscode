// Non-functional sources. For testing purposes only.
// Componente visual TListBox pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTListBoxMinimal()
	Local oListBox
	Local nItem     := 1

	// LISTBOX: linha, coluna e variavel
	@ 010, 010 LISTBOX nItem

	// LISTBOX com objeto
	@ 060, 010 LISTBOX oListBox VAR nItem

Return

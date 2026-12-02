// Non-functional sources. For testing purposes only.
// Componente visual TListBox pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTListBoxOutOfOrder()
	Local oDlg
	Local aOptions  := {"1=First", "2=Second", "3=Third"}
	Local oListBox
	Local nItem     := 1

	// LISTBOX: SORT, PIXEL, OF e ITEMS (inverso do #xcommand)
	@ 010, 010 LISTBOX oListBox VAR nItem ;
		SORT ;
		PIXEL ;
		OF oDlg ;
		ITEMS aOptions

Return

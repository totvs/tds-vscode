// Non-functional sources. For testing purposes only.
// Componente visual TListBox pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTListBoxOptional()
	Local oDlg
	Local aOptions  := {"1=First", "2=Second", "3=Third"}
	Local oListBox
	Local nItem     := 1

	// LISTBOX com 3 opcionais na ordem do #xcommand: ITEMS, SIZE e OF
	@ 010, 010 LISTBOX oListBox VAR nItem ;
		ITEMS aOptions ;
		SIZE 060, 040 ;
		OF oDlg

Return

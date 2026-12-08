// Non-functional sources. For testing purposes only.
// Componente visual TComboBox pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTComboBoxOptional()
	Local oDlg
	Local oComboBox
	Local oMsComboBox
	Local cOption   := "1"
	Local cMsOption := "1"
	Local aOptions  := {"1=First", "2=Second", "3=Third"}

	// COMBOBOX com 3 opcionais na ordem do #xcommand: ITEMS, SIZE e OF
	@ 010, 010 COMBOBOX oComboBox VAR cOption ;
		ITEMS aOptions ;
		SIZE 060, 010 ;
		OF oDlg

	// MSCOMBOBOX com 3 opcionais na ordem do #xcommand: ITEMS, SIZE e OF
	@ 040, 010 MSCOMBOBOX oMsComboBox VAR cMsOption ;
		ITEMS aOptions ;
		SIZE 060, 010 ;
		OF oDlg

Return

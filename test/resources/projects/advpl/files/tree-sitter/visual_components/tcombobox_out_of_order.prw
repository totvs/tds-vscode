// Non-functional sources. For testing purposes only.
// Componente visual TComboBox pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTComboBoxOutOfOrder()
	Local oDlg
	Local oComboBox
	Local oMsComboBox
	Local cOption   := "1"
	Local cMsOption := "1"
	Local aOptions  := {"1=First", "2=Second", "3=Third"}

	// COMBOBOX: PIXEL, OF, SIZE e ITEMS (inverso do #xcommand)
	@ 010, 010 COMBOBOX oComboBox VAR cOption ;
		PIXEL ;
		OF oDlg ;
		SIZE 060, 010 ;
		ITEMS aOptions

	// MSCOMBOBOX: PIXEL, OF, SIZE e ITEMS (inverso do #xcommand)
	@ 040, 010 MSCOMBOBOX oMsComboBox VAR cMsOption ;
		PIXEL ;
		OF oDlg ;
		SIZE 060, 010 ;
		ITEMS aOptions

Return

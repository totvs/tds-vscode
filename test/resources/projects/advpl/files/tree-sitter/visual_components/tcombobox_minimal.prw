// Non-functional sources. For testing purposes only.
// Componente visual TComboBox pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTComboBoxMinimal()
	Local oComboBox
	Local oMsComboBox
	Local cOption   := "1"
	Local cMsOption := "1"

	// COMBOBOX: linha, coluna e variavel
	@ 010, 010 COMBOBOX cOption

	// COMBOBOX com objeto
	@ 025, 010 COMBOBOX oComboBox VAR cOption

	// MSCOMBOBOX: linha, coluna e variavel
	@ 040, 010 MSCOMBOBOX cMsOption

	// MSCOMBOBOX com objeto
	@ 055, 010 MSCOMBOBOX oMsComboBox VAR cMsOption

Return

// Non-functional sources. For testing purposes only.
// Componente visual TMultiGet pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMultiGetOptional()
	Local oDlg
	Local oMultiGet
	Local cMemo     := ""

	// GET MULTILINE com 3 opcionais na ordem do #command: OF, MULTILINE e SIZE
	@ 010, 010 GET oMultiGet VAR cMemo ;
		OF oDlg ;
		MULTILINE ;
		SIZE 200, 040

Return

// Non-functional sources. For testing purposes only.
// Componente visual TFolder pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTFolderOptional()
	Local oDlg
	Local oFolder

	// FOLDER com 3 opcionais na ordem do #xcommand: OF, PROMPT e PIXEL
	@ 010, 010 FOLDER oFolder ;
		OF oDlg ;
		PROMPT "Page 1", "Page 2" ;
		PIXEL

Return

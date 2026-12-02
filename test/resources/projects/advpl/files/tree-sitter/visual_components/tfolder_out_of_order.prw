// Non-functional sources. For testing purposes only.
// Componente visual TFolder pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTFolderOutOfOrder()
	Local oDlg
	Local oFolder

	// FOLDER: SIZE, OPTION, PIXEL, PROMPT e OF (inverso do #xcommand)
	@ 010, 010 FOLDER oFolder ;
		SIZE 150, 080 ;
		OPTION 1 ;
		PIXEL ;
		PROMPT "Page 1", "Page 2" ;
		OF oDlg

Return

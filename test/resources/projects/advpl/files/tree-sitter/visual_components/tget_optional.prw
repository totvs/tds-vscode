// Non-functional sources. For testing purposes only.
// Componente visual TGet pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTGetOptional()
	Local oDlg
	Local cName     := Space(40)
	Local oGet
	Local cCode     := Space(10)

	// GET com 2 opcionais na ordem do #xcommand: PICTURE e VALID
	@ 010, 060 GET cName ;
		PICTURE "@!" ;
		VALID !Empty(cName)

	// GET com 3 opcionais na ordem do #xcommand: OF, SIZE e WHEN
	@ 025, 060 GET oGet VAR cCode ;
		OF oDlg ;
		SIZE 100, 010 ;
		WHEN .T.

Return

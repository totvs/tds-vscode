// Non-functional sources. For testing purposes only.
// Componente visual MsGet pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMsGetOptional()
	Local oDlg
	Local oMsGet
	Local cName     := Space(40)

	// MSGET com 3 opcionais na ordem do #xcommand: OF, PICTURE e VALID
	@ 010, 010 MSGET oMsGet VAR cName ;
		OF oDlg ;
		PICTURE "@!" ;
		VALID !Empty(cName)

Return

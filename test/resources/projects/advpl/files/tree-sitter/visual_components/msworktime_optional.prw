// Non-functional sources. For testing purposes only.
// Componente visual MsWorkTime pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMsWorkTimeOptional()
	Local oDlg
	Local oWorkTime

	// WORKTIME com 3 opcionais na ordem do #xcommand: SIZE, RESOLUTION e OF
	@ 010, 010 WORKTIME oWorkTime ;
		SIZE 150, 020 ;
		RESOLUTION 4 ;
		OF oDlg

Return

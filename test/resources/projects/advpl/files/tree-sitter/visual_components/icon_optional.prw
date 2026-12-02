// Non-functional sources. For testing purposes only.
// Componente visual Icon pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcIconOptional()
	Local oIcon
	Local oDlg
	Local oIconCtrl

	// DEFINE ICON com 2 opcionais na ordem do #xcommand: RESOURCE e FILE
	DEFINE ICON oIcon ;
		RESOURCE "ICON" ;
		FILE "icon.ico"

	// @ ..ICON com 3 opcionais na ordem do #xcommand: RESOURCE, BORDER e OF
	@ 030, 010 ICON oIconCtrl ;
		RESOURCE "ICON" ;
		BORDER ;
		OF oDlg

Return

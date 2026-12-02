// Non-functional sources. For testing purposes only.
// Componente visual Icon pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcIconOutOfOrder()
	Local oIcon
	Local oDlg
	Local oIconCtrl

	// DEFINE ICON: WHEN, FILE e RESOURCE (inverso do #xcommand)
	DEFINE ICON oIcon ;
		WHEN .T. ;
		FILE "icon.ico" ;
		RESOURCE "ICON"

	// @ ..ICON: PIXEL, COLOR, OF e ON CLICK (inverso do #xcommand)
	@ 030, 010 ICON oIconCtrl ;
		PIXEL ;
		COLOR CLR_BLACK, CLR_WHITE ;
		OF oDlg ;
		ON CLICK {|| .T.}

Return

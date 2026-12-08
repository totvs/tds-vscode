// Non-functional sources. For testing purposes only.
// Componente visual TSay pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTSayOutOfOrder()
	Local oDlg
	Local oFont
	Local oSay

	// SAY: SIZE, COLOR, PIXEL, FONT, OF e PICTURE (inverso do #xcommand)
	@ 010, 010 SAY oSay PROMPT "Name:" ;
		SIZE 050, 010 ;
		COLOR CLR_BLUE, CLR_WHITE ;
		PIXEL ;
		FONT oFont ;
		OF oDlg ;
		PICTURE "@!"

	// SAY: SIZE, OF e PICTURE
	@ 025, 010 SAY "Code:" ;
		SIZE 050, 010 ;
		OF oDlg ;
		PICTURE "@!"

Return

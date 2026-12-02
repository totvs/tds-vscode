// Non-functional sources. For testing purposes only.
// Componente visual TSay pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTSayOptional()
	Local oDlg
	Local oFont
	Local oSay

	// SAY com 2 opcionais na ordem do #xcommand: PICTURE e SIZE
	@ 010, 010 SAY oSay PROMPT "Name:" ;
		PICTURE "@!" ;
		SIZE 050, 010

	// SAY com 3 opcionais na ordem do #xcommand: OF, FONT e COLOR
	@ 025, 010 SAY "Code:" ;
		OF oDlg ;
		FONT oFont ;
		COLOR CLR_BLUE, CLR_WHITE

Return

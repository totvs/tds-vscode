// Non-functional sources. For testing purposes only.
// Componente visual TFont pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTFontOptional()
	Local oFont

	// DEFINE FONT com 3 opcionais na ordem do #xcommand: NAME, SIZE e BOLD
	DEFINE FONT oFont ;
		NAME "Arial" ;
		SIZE 0, -12 ;
		BOLD

Return

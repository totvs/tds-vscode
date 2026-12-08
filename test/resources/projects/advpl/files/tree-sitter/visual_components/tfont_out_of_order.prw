// Non-functional sources. For testing purposes only.
// Componente visual TFont pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTFontOutOfOrder()
	Local oFont

	// DEFINE FONT: WEIGHT, ITALIC, SIZE e NAME (inverso do #xcommand)
	DEFINE FONT oFont ;
		WEIGHT 700 ;
		ITALIC ;
		SIZE 0, -12 ;
		NAME "Arial"

Return

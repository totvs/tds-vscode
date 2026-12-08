// Non-functional sources. For testing purposes only.
// Componente visual Brush pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcBrushOutOfOrder()
	Local oBrush

	// DEFINE BRUSH: RESOURCE, COLOR e STYLE (inverso do #xcommand)
	DEFINE BRUSH oBrush ;
		RESOURCE "BRUSH" ;
		COLOR CLR_WHITE ;
		STYLE "SOLID"

Return

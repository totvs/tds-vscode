// Non-functional sources. For testing purposes only.
// Componente visual Brush pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcBrushOptional()
	Local oBrush

	// DEFINE BRUSH com 3 opcionais na ordem do #xcommand: STYLE, COLOR e FILE
	DEFINE BRUSH oBrush ;
		STYLE "SOLID" ;
		COLOR CLR_WHITE ;
		FILE "brush.bmp"

Return

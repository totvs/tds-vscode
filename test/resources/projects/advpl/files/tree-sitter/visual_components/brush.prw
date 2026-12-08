// Non-functional sources. For testing purposes only.
// Componente visual Brush pela sintaxe de comando (DEFINE BRUSH).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcBrush()
	Local oBrush

	/* protheus.ch:
	   #xcommand DEFINE BRUSH [ <oBrush> ] ;
	        [ STYLE <cStyle> ] ;
	        [ COLOR <nRGBColor> ] ;
	        [ <file:FILE,FILENAME,DISK> <cBmpFile> ] ;
	        [ <resource:RESOURCE,NAME,RESNAME> <cBmpRes> ]
	*/
	DEFINE BRUSH oBrush ;
		STYLE "SOLID" ;
		COLOR CLR_WHITE ;
		FILE "brush.bmp" ;
		RESOURCE "BRUSH"

Return

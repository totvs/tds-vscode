// Non-functional sources. For testing purposes only.
// Componente visual TFont pela sintaxe de comando (DEFINE FONT).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTFont()
	Local oFont

	// TFont
	/* font.ch:
	   #xcommand DEFINE FONT <oFont> ;
	                [ NAME <cName> ] ;
	                [ SIZE <nWidth>, <nHeight> ] ;
	                [ <from:FROM USER> ] ;
	                [ <bold: BOLD> ] ;
	                [ <italic: ITALIC> ] ;
	                [ <underline: UNDERLINE> ] ;
	                [ WEIGHT <nWeight> ] ;
	                [ OF <oDevice> ] ;
	                [ NESCAPEMENT <nEscapement> ]
	*/
	DEFINE FONT oFont ;
		NAME "Arial" ;
		SIZE 0, -12 ;
		BOLD ;
		ITALIC ;
		UNDERLINE ;
		WEIGHT 700 ;
		NESCAPEMENT 0

Return

// Non-functional sources. For testing purposes only.
// Componente visual Cursor pela sintaxe de comando (DEFINE CURSOR).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcCursor()
	Local oCursor

	// Cursor, pincel e icone usados pelos componentes
	/* protheus.ch:
	   #xcommand DEFINE CURSOR <oCursor> ;
	        [ <resource: RESOURCE, RESNAME, NAME> <cResName> ] ;
	        [ <predef: ARROW, ICON, SIZENS, SIZEWE, SIZENWSE,;
	       SIZENESW, IBEAM, CROSS, SIZE, UPARROW, WAIT, HAND> ]
	*/
	DEFINE CURSOR oCursor ;
		RESOURCE "HAND" ;
		HAND

Return

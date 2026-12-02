// Non-functional sources. For testing purposes only.
// Componente visual TBar pela sintaxe de comando (DEFINE BUTTONBAR).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTBar()
	Local oCursor
	Local oDlg
	Local oBar

	// TBar
	/* protheus.ch:
	   #xcommand DEFINE BUTTONBAR [ <oBar> ] ;
	        [ <size: SIZE, BUTTONSIZE, SIZEBUTTON > <nWidth>, <nHeight> ] ;
	        [ <_3d: 3D, 3DLOOK> ] ;
	        [ <mode: TOP, LEFT, RIGHT, BOTTOM, FLOAT> ] ;
	        [ <wnd: OF, WINDOW, DIALOG> <oWnd> ] ;
	        [ CURSOR <oCursor> ] ;
	        [ <lNoAutoAdjust: NOAUTOADJUST> ]
	*/
	DEFINE BUTTONBAR oBar ;
		SIZE 025, 025 ;
		3D ;
		TOP ;
		OF oDlg ;
		CURSOR oCursor ;
		NOAUTOADJUST

Return

// Non-functional sources. For testing purposes only.
// Componente visual TScrollBox pela sintaxe de comando (@ SCROLLBOX).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTScrollBox()
	Local oDlg
	Local oScrollBox

	// TScrollBox
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> SCROLLBOX [ <oSbr> ] ;
	        [ <h: HORIZONTAL> ] ;
	        [ <v: VERTICAL> ] ;
	        [ SIZE <nHeight>,<nWidth> ] ;
	        [ OF <oWnd> ] ;
	        [ <lBorder: BORDER> ]
	*/
	@ 300, 005 SCROLLBOX oScrollBox ;
		VERTICAL ;
		SIZE 060, 100 ;
		OF oDlg ;
		BORDER

Return

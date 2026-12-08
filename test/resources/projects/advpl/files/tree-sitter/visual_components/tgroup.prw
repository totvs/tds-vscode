// Non-functional sources. For testing purposes only.
// Componente visual TGroup pela sintaxe de comando (@ GROUP TO).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTGroup()
	Local oDlg
	Local oGroup

	// TGroup
	/* protheus.ch:
	   #xcommand @ <nTop>, <nLeft> [ GROUP <oGroup> ] TO <nBottom>, <nRight > ;
	        [ <label:LABEL,PROMPT> <cLabel> ] ;
	        [ OF <oWnd> ] ;
	        [ COLOR <nClrFore> [,<nClrBack>] ] ;
	        [ <lPixel: PIXEL> ] ;
	        [ <lDesign: DESIGN> ]
	*/
	@ 240, 005 GROUP oGroup TO 290, 200 ;
		LABEL "Group" ;
		OF oDlg ;
		COLOR CLR_BLACK, CLR_WHITE ;
		PIXEL ;
		DESIGN

Return

// Non-functional sources. For testing purposes only.
// Componente visual TMenu pela sintaxe de comando (MENU, ENDMENU, ACTIVATE POPUP).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMenu()
	Local oDlg
	Local oMenu

	// TMenu / TMenuItem
	/* ptmenu.ch:
	   #xcommand MENU [ <oMenu> ] ;
	                [ <popup: POPUP> ] ;
	                [ IMAGE <cImage> ] ;
	                [ FROM <nTop>,<nLeft> ];
	                [ SIZE <nHeight>,<nWidth> ];
	                [ OF <oWnd> ]
	*/
	MENU oMenu ;
		POPUP ;
		IMAGE "MENU" ;
		FROM 000, 000 ;
		SIZE 100, 100 ;
		OF oDlg

	/* ptmenu.ch:
	   #xcommand ENDMENU
	*/
	ENDMENU

	/* ptmenu.ch:
	   #xcommand ACTIVATE <menu:POPUP,MENU> <oMenu> ;
	                [ AT <nRow>, <nCol> ] ;
	                [ <of: OF, WINDOW, DIALOG> <oWnd> ]
	*/
	ACTIVATE POPUP oMenu ;
		AT 010, 010 ;
		OF oDlg

Return

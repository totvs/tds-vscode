// Non-functional sources. For testing purposes only.
// Componente visual TTabs pela sintaxe de comando (@ TABS).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTTabs()
	Local oDlg
	Local oTabs

	// TTabs
	/* folder.ch:
	   #xcommand @ <nRow>, <nCol> TABS [<oTabs>] ;
	                [ <of: OF, WINDOW, DIALOG> <oWnd> ] ;
	                [ <prm: PROMPT, PROMPTS, ITEMS> <cPrompt,...> ] ;
	                [ <act: ACTION, EXECUTE> <uAction> ] ;
	                [ <lPixel: PIXEL> ] ;
	                [ <lDesign: DESIGN> ] ;
	                [ <color: COLOR, COLORS> <nClrFore> [,<nClrBack>] ] ;
	                [ OPTION <nOption> ] ;
	                [ SIZE <nWidth>, <nHeight> ] ;
	                [ MESSAGE <cMsg> ]
	*/
	@ 390, 005 TABS oTabs ;
		OF oDlg ;
		PROMPT "Tab 1", "Tab 2" ;
		ACTION {|| .T.} ;
		PIXEL ;
		DESIGN ;
		COLOR CLR_BLACK, CLR_WHITE ;
		OPTION 1 ;
		SIZE 150, 015 ;
		MESSAGE "Tabs"

Return

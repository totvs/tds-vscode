// Non-functional sources. For testing purposes only.
// Componente visual TPanel pela sintaxe de comando (@ MSPANEL).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTPanel()
	Local oFont
	Local oDlg
	Local oPanel

	// TPanel
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> MSPANEL <oPanel> [ <label: PROMPT,VAR > <cText> ] ;
	        [ <dlg: OF,WINDOW,DIALOG > <oWnd> ] ;
	        [ FONT <oFont> ]  ;
	        [ <lCenter: CENTERED, CENTER > ] ;
	        [ <lRight:  RIGHT >  ] ;
	        [ <color: COLOR,COLORS > <nClrText> [,<nClrBack> ] ] ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ <lLowered: LOWERED >  ] ;
	        [ <lRaised: RAISED > ]
	*/
	@ 300, 110 MSPANEL oPanel ;
		PROMPT "Panel" ;
		OF oDlg ;
		FONT oFont ;
		CENTERED ;
		RIGHT ;
		COLOR CLR_BLACK, CLR_WHITE ;
		SIZE 100, 060 ;
		LOWERED ;
		RAISED

Return

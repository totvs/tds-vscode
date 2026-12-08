// Non-functional sources. For testing purposes only.
// Componente visual TSay pela sintaxe de comando (@ SAY).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTSay()
	Local oFont
	Local oDlg
	Local oSay

	// TSay
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> SAY [ <oSay> <label: PROMPT,VAR > ] <cText> ;
	        [ PICTURE <cPict> ] ;
	        [ <dlg: OF,WINDOW,DIALOG > <oWnd> ] ;
	        [ FONT <oFont> ]  ;
	        [ <lCenter: CENTERED, CENTER > ] ;
	        [ <lRight:  RIGHT >  ] ;
	        [ <lBorder: BORDER > ] ;
	        [ <lPixel: PIXEL, PIXELS > ] ;
	        [ <color: COLOR,COLORS > <nClrText> [,<nClrBack> ] ] ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ <design: DESIGN >  ] ;
	        [ <update: UPDATE >  ] ;
	        [ <lShaded: SHADED, SHADOW > ] ;
	        [ <lBox:  BOX   >  ] ;
	        [ <lRaised: RAISED > ] ;
	        [ <lHtml: HTML > ]
	*/
	@ 005, 005 SAY oSay ;
		PROMPT "Name:" ;
		PICTURE "@!" ;
		OF oDlg ;
		FONT oFont ;
		CENTERED ;
		RIGHT ;
		BORDER ;
		PIXEL ;
		COLOR CLR_BLUE, CLR_WHITE ;
		SIZE 060, 010 ;
		DESIGN ;
		UPDATE ;
		SHADED ;
		BOX ;
		RAISED ;
		HTML

Return

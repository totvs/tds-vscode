// Non-functional sources. For testing purposes only.
// Componente visual TMeter pela sintaxe de comando (@ METER).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMeter()
	Local oFont
	Local oDlg
	Local oMeter
	Local nMeter    := 0

	// TMeter
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> METER [ <oMeter> VAR ] <nActual> ;
	       [ TOTAL <nTotal> ] ;
	       [ SIZE <nWidth>, <nHeight> ];
	       [ OF <oWnd> ] ;
	       [ <update: UPDATE > ] ;
	       [ <lPixel: PIXEL > ] ;
	       [ FONT <oFont> ] ;
	       [ PROMPT <cPrompt> ] ;
	       [ <lNoPercentage: NOPERCENTAGE > ] ;
	       [ <color: COLOR, COLORS> <nClrPane>, <nClrText> ] ;
	       [ BARCOLOR <nClrBar>, <nClrBText> ] ;
	       [ <lDesign: DESIGN> ]
	*/
	@ 245, 010 METER oMeter VAR nMeter ;
		TOTAL 100 ;
		SIZE 180, 010 ;
		OF oDlg ;
		UPDATE ;
		PIXEL ;
		FONT oFont ;
		PROMPT "Progress" ;
		NOPERCENTAGE ;
		COLOR CLR_WHITE, CLR_BLACK ;
		BARCOLOR CLR_GREEN, CLR_WHITE ;
		DESIGN

Return

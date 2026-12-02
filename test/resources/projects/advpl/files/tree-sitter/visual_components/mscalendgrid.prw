// Non-functional sources. For testing purposes only.
// Componente visual MsCalendGrid pela sintaxe de comando (@ CALENDGRID).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMsCalendGrid()
	Local oDlg
	Local oCalendGrid

	// MsCalendGrid
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> CALENDGRID [ <oCalendGrid> ] ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ DATEINI <dDataIni> ] ;
	        [ RESOLUTION <nResolution > ] ;
	        [ <of:OF, WINDOW, DIALOG> <oWnd> ];
	        [ WHEN <WhenFunc> ] ;
	        [ <change: ON CLICK> <uClick> ] ;
	        [ <change: ON RCLICK> <uRClick> ] ;
	        [ DEFCOLOR <nDefColor> ] ;
	        [ <lFillAll : FILLALLLINES > ]
	*/
	@ 440, 005 CALENDGRID oCalendGrid ;
		SIZE 200, 060 ;
		DATEINI Date() ;
		RESOLUTION 1 ;
		OF oDlg ;
		WHEN .T. ;
		ON CLICK {|| .T.} ;
		ON RCLICK {|| .T.} ;
		DEFCOLOR CLR_YELLOW ;
		FILLALLLINES

Return

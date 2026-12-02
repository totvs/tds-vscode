// Non-functional sources. For testing purposes only.
// Componente visual MsWorkTime pela sintaxe de comando (@ WORKTIME).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMsWorkTime()
	Local oDlg
	Local oWorkTime

	// MsWorkTime
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> WORKTIME [ <oWorktime> ] ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ RESOLUTION <nResolution> ] ;
	        [ VALUE <cValue> ] ;
	        [ <of:OF, WINDOW, DIALOG> <oWnd> ] ;
	        [ WHEN <WhenFunc> ] ;
	        [ <change: ON CLICK, ON CHANGE> <uClick> ]
	*/
	@ 410, 005 WORKTIME oWorkTime ;
		SIZE 150, 020 ;
		RESOLUTION 4 ;
		VALUE "" ;
		OF oDlg ;
		WHEN .T. ;
		ON CHANGE {|| .T.}

Return

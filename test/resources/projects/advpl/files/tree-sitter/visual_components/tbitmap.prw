// Non-functional sources. For testing purposes only.
// Componente visual TBitmap pela sintaxe de comando (@ BITMAP, @ REPOSITORY).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTBitmap()
	Local oCursor
	Local oDlg
	Local oBitmap
	Local oRepository

	// TBitmap
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> BITMAP [ <oBmp> ] ;
	        [ <resource: NAME, RESNAME, RESOURCE> <cResName> ] ;
	        [ <file: FILE, FILENAME, DISK> <cBmpFile> ] ;
	        [ <NoBorder:NOBORDER, NO BORDER> ] ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ <of: OF, WINDOW, DIALOG> <oWnd> ] ;
	        [ <lClick: ON CLICK, ON LEFT CLICK> <uLClick> ] ;
	        [ <rClick: ON RIGHT CLICK> <uRClick> ] ;
	        [ <scroll: SCROLL> ] ;
	        [ <adjust: ADJUST> ] ;
	        [ CURSOR <oCursor> ] ;
	        [ <pixel: PIXEL>   ] ;
	        [ MESSAGE <cMsg>   ] ;
	        [ <update: UPDATE> ] ;
	        [ WHEN <uWhen> ] ;
	        [ VALID <uValid> ] ;
	        [ <lDesign: DESIGN> ]
	*/
	@ 180, 070 BITMAP oBitmap ;
		RESOURCE "LOGO" ;
		FILE "logo.bmp" ;
		NOBORDER ;
		SIZE 050, 050 ;
		OF oDlg ;
		ON CLICK {|| .T.} ;
		ON RIGHT CLICK {|| .T.} ;
		SCROLL ;
		ADJUST ;
		CURSOR oCursor ;
		PIXEL ;
		MESSAGE "Bitmap" ;
		UPDATE ;
		WHEN .T. ;
		VALID .T. ;
		DESIGN

	// TBitmap (repositorio de imagens)
	/* sigawin.ch:
	   #xcommand @ <nRow>, <nCol> REPOSITORY [ <oBmp> ] ;
	                    [ <resource: ENTRY, RESOURCE> <cResName> ] ;
	                    [ <NoBorder:NOBORDER, NO BORDER> ] ;
	                    [ SIZE <nWidth>, <nHeight> ] ;
	                    [ <of: OF, WINDOW, DIALOG> <oWnd> ] ;
	                    [ <lClick: ON CLICK, ON LEFT CLICK> <uLClick> ] ;
	                    [ <rClick: ON RIGHT CLICK> <uRClick> ] ;
	                    [ <scroll: SCROLL> ] ;
	                    [ <adjust: ADJUST> ] ;
	                    [ CURSOR <oCursor> ] ;
	                    [ <pixel: PIXEL>   ] ;
	                    [ MESSAGE <cMsg>   ] ;
	                    [ <update: UPDATE> ] ;
	                    [ WHEN <uWhen> ] ;
	                    [ VALID <uValid> ] ;
	                    [ <lDesign: DESIGN> ] ;
	                    [ <filename: FROM FILE> <cFileName> ]
	*/
	@ 180, 130 REPOSITORY oRepository ;
		RESOURCE "LOGO" ;
		NOBORDER ;
		SIZE 050, 050 ;
		OF oDlg ;
		ON CLICK {|| .T.} ;
		ON RIGHT CLICK {|| .T.} ;
		SCROLL ;
		ADJUST ;
		CURSOR oCursor ;
		PIXEL ;
		MESSAGE "Repository" ;
		UPDATE ;
		WHEN .T. ;
		VALID .T. ;
		DESIGN ;
		FROM FILE "logo.bmp"

Return

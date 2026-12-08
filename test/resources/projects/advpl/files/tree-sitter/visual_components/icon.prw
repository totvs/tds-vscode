// Non-functional sources. For testing purposes only.
// Componente visual Icon pela sintaxe de comando (DEFINE ICON, @ ICON).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcIcon()
	Local oIcon
	Local oDlg
	Local oIconCtrl

	/* protheus.ch:
	   #xcommand DEFINE ICON <oIcon> ;
	        [ <resource: NAME, RESOURCE, RESNAME> <cResName> ] ;
	        [ <file: FILE, FILENAME, DISK> <cIcoFile> ] ;
	        [ WHEN <WhenFunc> ]
	*/
	DEFINE ICON oIcon ;
		RESOURCE "ICON" ;
		FILE "icon.ico" ;
		WHEN .T.

	// Icone
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> ICON [ <oIcon> ] ;
	        [ <resource: NAME, RESOURCE, RESNAME> <cResName> ] ;
	        [ <file: FILE, FILENAME, DISK> <cIcoFile> ] ;
	        [ <border:BORDER> ] ;
	        [ ON CLICK <uClick> ] ;
	        [ <of: OF, WINDOW, DIALOG> <oWnd> ] ;
	        [ <update: UPDATE> ] ;
	        [ WHEN <uWhen> ] ;
	        [ COLOR <nClrFore> [,<nClrBack>] ] ;
	        [ <pixel: PIXEL> ]
	*/
	@ 440, 220 ICON oIconCtrl ;
		RESOURCE "ICON" ;
		FILE "icon.ico" ;
		BORDER ;
		ON CLICK {|| .T.} ;
		OF oDlg ;
		UPDATE ;
		WHEN .T. ;
		COLOR CLR_BLACK, CLR_WHITE ;
		PIXEL

Return

// Non-functional sources. For testing purposes only.
// Componente visual TWindow pela sintaxe de comando (DEFINE WINDOW, ACTIVATE WINDOW).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTWindow()
	Local oWnd

	// TWindow
	/* protheus.ch:
	   #xcommand DEFINE WINDOW [<oWnd>] ;
	        [ MDICHILD ] ;
	        [ FROM <nTop>, <nLeft> TO <nBottom>, <nRight> ] ;
	        [ TITLE <cTitle> ] ;
	        [ BRUSH <oBrush> ] ;
	        [ CURSOR <oCursor> ] ;
	        [ MENU <oMenu> ] ;
	        [ ICON <oIco> ] ;
	        [ OF <oParent> ] ;
	        [ <vscroll: VSCROLL, VERTICAL SCROLL> ] ;
	        [ <hscroll: HSCROLL, HORIZONTAL SCROLL> ] ;
	        [ <color: COLOR, COLORS> <nClrFore> [,<nClrBack>] ] ;
	        [ <pixel: PIXEL> ] ;
	        [ STYLE <nStyle> ] ;
	        [ <HelpId: HELPID, HELP ID> <nHelpId> ] ;
	        [ BORDER <border: NONE, SINGLE> ] ;
	        [ <NoSysMenu:  NOSYSMENU, NO SYSMENU> ] ;
	        [ <NoCaption:  NOCAPTION, NO CAPTION, NO TITLE> ] ;
	        [ <NoIconize:  NOICONIZE, NOMINIMIZE> ] ;
	        [ <NoMaximize: NOZOOM, NO ZOOM, NOMAXIMIZE, NO MAXIMIZE> ]
	*/
	DEFINE WINDOW oWnd ;
		FROM 000, 000 TO 400, 600 ;
		TITLE "Window" ;
		STYLE 0 ;
		COLOR CLR_BLACK, CLR_WHITE ;
		OF oMainWnd ;
		PIXEL

	/* protheus.ch:
	   #xcommand ACTIVATE WINDOW <oWnd> ;
	        [ <show: ICONIZED, NORMAL, MAXIMIZED> ] ;
	        [ ON [ LEFT ] CLICK <uLClick> ] ;
	        [ ON LBUTTONUP <uLButtonUp> ] ;
	        [ ON RIGHT CLICK <uRClick> ] ;
	        [ ON MOVE <uMove> ] ;
	        [ ON RESIZE <uResize> ] ;
	        [ ON PAINT <uPaint> ] ;
	        [ ON KEYDOWN <uKeyDown> ] ;
	        [ ON INIT <uInit> ] ;
	        [ ON UP <uUp> ] ;
	        [ ON DOWN <uDown> ] ;
	        [ ON PAGEUP <uPgUp> ] ;
	        [ ON PAGEDOWN <uPgDn> ] ;
	        [ ON LEFT <uLeft> ] ;
	        [ ON RIGHT <uRight> ] ;
	        [ ON PAGELEFT <uPgLeft> ] ;
	        [ ON PAGERIGHT <uPgRight> ] ;
	        [ ON DROPFILES <uDropFiles> ] ;
	        [ VALID <uValid> ]
	*/
	ACTIVATE WINDOW oWnd ;
		MAXIMIZED ;
		ON LEFT CLICK {|| .T.} ;
		ON LBUTTONUP {|| .T.} ;
		ON RIGHT CLICK {|| .T.} ;
		ON MOVE {|| .T.} ;
		ON RESIZE {|| .T.} ;
		ON PAINT {|| .T.} ;
		ON KEYDOWN {|| .T.} ;
		ON INIT {|| .T.} ;
		ON UP {|| .T.} ;
		ON DOWN {|| .T.} ;
		ON PAGEUP {|| .T.} ;
		ON PAGEDOWN {|| .T.} ;
		ON LEFT {|| .T.} ;
		ON RIGHT {|| .T.} ;
		ON PAGELEFT {|| .T.} ;
		ON PAGERIGHT {|| .T.} ;
		ON DROPFILES {|| .T.} ;
		VALID .T.

Return

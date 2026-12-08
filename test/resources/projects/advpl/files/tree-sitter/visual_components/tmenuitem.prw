// Non-functional sources. For testing purposes only.
// Componente visual TMenuItem pela sintaxe de comando (MENU, MENUITEM, SEPARATOR, ENDMENU).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMenuItem()
	Local oDlg
	Local oMenu
	Local oMenuItem
	Local oSeparator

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
		   #xcommand MENUITEM [ <oMenuItem> PROMPT ] [<cPrompt>] ;
		                [ MESSAGE <cMsg> ] ;
		                [ <checked: CHECK, CHECKED, MARK> ] ;
		                [ <enable: ENABLED, DISABLED> ] ;
		                [ <file: FILE, FILENAME, DISK> <cBmpFile> ] ;
		                [ <resource: RESOURCE, RESNAME, NAME> <cResName> ] ;
		                [ ACTION <uAction,...> ] ;
		                [ BLOCK <bAction> ] ;
		                [ <of: OF, MENU, SYSMENU> <oMenu> ] ;
		                [ ACCELERATOR <nState>, <nVirtKey> ] ;
		                [ <help: HELP> ] ;
		                [ <HelpId: HELP ID, HELPID> <nHelpId> ] ;
		                [ WHEN <uWhen> ] ;
		                [ <break: BREAK> ]
		*/
		MENUITEM oMenuItem PROMPT "&Open" ;
			MESSAGE "Open" ;
			CHECKED ;
			ENABLED ;
			FILE "open.bmp" ;
			RESOURCE "OPEN" ;
			ACTION MsgInfo("Open", "Info") ;
			BLOCK {|| .T.} ;
			OF oMenu ;
			ACCELERATOR 0, 79 ;
			HELP ;
			HELPID 10 ;
			WHEN .T. ;
			BREAK

		/* ptmenu.ch:
		   #xcommand SEPARATOR [<oMenuItem>]
		*/
		SEPARATOR oSeparator

	/* ptmenu.ch:
	   #xcommand ENDMENU
	*/
	ENDMENU

Return

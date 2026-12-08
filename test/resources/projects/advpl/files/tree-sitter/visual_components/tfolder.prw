// Non-functional sources. For testing purposes only.
// Componente visual TFolder pela sintaxe de comando (@ FOLDER).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTFolder()
	Local oDlg
	Local oFolder

	// TFolder
	/* folder.ch:
	   #xcommand @ <nRow>, <nCol> FOLDER [<oFolder>] ;
	                [ <of: OF, WINDOW, DIALOG> <oWnd> ] ;
	                [ <prm: PROMPT, PROMPTS, ITEMS> <cPrompt,...> ] ;
	                [ <dlg: DIALOG, DIALOGS, PAGE, PAGES> <cDlgName1> [,<cDlgNameN>] ] ;
	                [ <lPixel: PIXEL> ] ;
	                [ <lDesign: DESIGN> ] ;
	                [ <color: COLOR, COLORS> <nClrFore> [,<nClrBack>] ] ;
	                [ OPTION <nOption> ] ;
	                [ SIZE <nWidth>, <nHeight> ] ;
	                [ MESSAGE <cMsg> ]
	*/
	@ 300, 220 FOLDER oFolder ;
		OF oDlg ;
		PROMPT "Page 1", "Page 2" ;
		DIALOGS "PAGE1", "PAGE2" ;
		PIXEL ;
		DESIGN ;
		COLOR CLR_BLACK, CLR_WHITE ;
		OPTION 1 ;
		SIZE 150, 080 ;
		MESSAGE "Folder"

Return

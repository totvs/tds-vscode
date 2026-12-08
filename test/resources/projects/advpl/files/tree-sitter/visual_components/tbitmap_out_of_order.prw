// Non-functional sources. For testing purposes only.
// Componente visual TBitmap pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTBitmapOutOfOrder()
	Local oDlg
	Local oBitmap
	Local oRepository

	// BITMAP: PIXEL, OF, SIZE e FILE (inverso do #xcommand)
	@ 010, 010 BITMAP oBitmap ;
		PIXEL ;
		OF oDlg ;
		SIZE 050, 050 ;
		FILE "logo.bmp"

	// REPOSITORY: FROM FILE, PIXEL, OF e NOBORDER (inverso do #xcommand)
	@ 070, 010 REPOSITORY oRepository ;
		FROM FILE "logo.bmp" ;
		PIXEL ;
		OF oDlg ;
		NOBORDER

Return

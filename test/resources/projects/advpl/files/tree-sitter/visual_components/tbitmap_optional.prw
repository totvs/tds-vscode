// Non-functional sources. For testing purposes only.
// Componente visual TBitmap pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTBitmapOptional()
	Local oDlg
	Local oBitmap
	Local oRepository

	// BITMAP com 3 opcionais na ordem do #xcommand: RESOURCE, SIZE e OF
	@ 010, 010 BITMAP oBitmap ;
		RESOURCE "LOGO" ;
		SIZE 050, 050 ;
		OF oDlg

	// REPOSITORY com 3 opcionais na ordem do #xcommand: RESOURCE, SIZE e OF
	@ 070, 010 REPOSITORY oRepository ;
		RESOURCE "LOGO" ;
		SIZE 050, 050 ;
		OF oDlg

Return

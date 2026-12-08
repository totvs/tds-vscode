// Non-functional sources. For testing purposes only.
// Componente visual TBitmap pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTBitmapMinimal()
	Local oBitmap
	Local oRepository

	// BITMAP sem objeto
	@ 010, 010 BITMAP

	// BITMAP com objeto
	@ 010, 070 BITMAP oBitmap

	// REPOSITORY sem objeto
	@ 070, 010 REPOSITORY

	// REPOSITORY com objeto
	@ 070, 070 REPOSITORY oRepository

Return

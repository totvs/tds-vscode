// Non-functional sources. For testing purposes only.
// Componente visual TBtnBmp pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTBtnBmpMinimal()
	Local oBtnBmp
	Local oBarButton

	// BTNBMP sem objeto
	@ 010, 010 BTNBMP

	// BTNBMP com objeto
	@ 030, 010 BTNBMP oBtnBmp

	// DEFINE BUTTON (botao da TBar) sem objeto
	DEFINE BUTTON

	// DEFINE BUTTON (botao da TBar) com objeto
	DEFINE BUTTON oBarButton

Return

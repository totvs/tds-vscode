// Non-functional sources. For testing purposes only.
// Componente visual Icon pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcIconMinimal()
	Local oIcon
	Local oIconCtrl

	// DEFINE ICON: objeto e RESOURCE (sem clausulas gera C2003; ver testC2003DefineIconNoClause)
	DEFINE ICON oIcon RESOURCE "ICON"

	// @ ..ICON sem objeto
	@ 010, 010 ICON

	// @ ..ICON com objeto
	@ 030, 010 ICON oIconCtrl

Return

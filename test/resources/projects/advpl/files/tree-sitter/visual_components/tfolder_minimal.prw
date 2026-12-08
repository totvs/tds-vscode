// Non-functional sources. For testing purposes only.
// Componente visual TFolder pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTFolderMinimal()
	Local oFolder

	// FOLDER sem objeto
	@ 010, 010 FOLDER

	// FOLDER com objeto
	@ 100, 010 FOLDER oFolder

Return

// Non-functional sources. For testing purposes only.
// Componente visual TGroup pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTGroupMinimal()
	Local oGroup

	// @ ... TO sem objeto (GROUP omitido)
	@ 010, 010 TO 100, 200

	// @ ... GROUP <objeto> TO
	@ 110, 010 GROUP oGroup TO 200, 200

Return

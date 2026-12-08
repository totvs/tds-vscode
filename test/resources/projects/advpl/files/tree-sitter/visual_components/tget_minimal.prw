// Non-functional sources. For testing purposes only.
// Componente visual TGet pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTGetMinimal()
	Local cName     := Space(40)
	Local oGet

	// GET: linha, coluna e variavel
	@ 010, 060 GET cName

	// GET com objeto: linha, coluna, objeto, VAR e variavel
	@ 025, 060 GET oGet VAR cName

Return

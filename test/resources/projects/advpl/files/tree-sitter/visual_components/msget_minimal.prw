// Non-functional sources. For testing purposes only.
// Componente visual MsGet pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMsGetMinimal()
	Local oMsGet
	Local cName     := Space(40)

	// MSGET: linha, coluna e variavel
	@ 010, 010 MSGET cName

	// MSGET com objeto: linha, coluna, objeto, VAR e variavel
	@ 025, 010 MSGET oMsGet VAR cName

Return

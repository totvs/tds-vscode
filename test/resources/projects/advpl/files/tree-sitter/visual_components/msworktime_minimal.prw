// Non-functional sources. For testing purposes only.
// Componente visual MsWorkTime pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMsWorkTimeMinimal()
	Local oWorkTime

	// WORKTIME sem objeto
	@ 010, 010 WORKTIME

	// WORKTIME com objeto
	@ 040, 010 WORKTIME oWorkTime

Return

// Non-functional sources. For testing purposes only.
// Componente visual TTimer pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTTimerMinimal()
	Local oTimer

	// DEFINE TIMER sem objeto
	DEFINE TIMER

	// DEFINE TIMER com objeto
	DEFINE TIMER oTimer

	// ACTIVATE TIMER: somente o objeto (sem opcionais)
	ACTIVATE TIMER oTimer

Return

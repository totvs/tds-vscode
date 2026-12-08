// Non-functional sources. For testing purposes only.
// Componente visual TMeter pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMeterMinimal()
	Local oMeter
	Local nMeter    := 0

	// METER: linha, coluna e variavel
	@ 010, 010 METER nMeter

	// METER com objeto
	@ 025, 010 METER oMeter VAR nMeter

Return

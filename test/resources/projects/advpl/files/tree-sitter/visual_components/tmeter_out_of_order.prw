// Non-functional sources. For testing purposes only.
// Componente visual TMeter pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMeterOutOfOrder()
	Local oDlg
	Local oMeter
	Local nMeter    := 0

	// METER: NOPERCENTAGE, PIXEL, OF e TOTAL (inverso do #xcommand)
	@ 010, 010 METER oMeter VAR nMeter ;
		NOPERCENTAGE ;
		PIXEL ;
		OF oDlg ;
		TOTAL 100

Return

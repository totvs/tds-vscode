// Non-functional sources. For testing purposes only.
// Componente visual TMeter pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMeterOptional()
	Local oDlg
	Local oMeter
	Local nMeter    := 0

	// METER com 3 opcionais na ordem do #xcommand: TOTAL, SIZE e OF
	@ 010, 010 METER oMeter VAR nMeter ;
		TOTAL 100 ;
		SIZE 180, 010 ;
		OF oDlg

Return

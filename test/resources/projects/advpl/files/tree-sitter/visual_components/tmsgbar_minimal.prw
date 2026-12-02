// Non-functional sources. For testing purposes only.
// Componente visual TMsgBar pela sintaxe de comando: parametros minimos (com e sem objeto, quando opcional).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMsgBarMinimal()
	Local oMsgBar

	// DEFINE MESSAGE sem BAR, objeto e clausulas gera C2003: coberto em advpls_test_audit
	// (testC2003DefineMessageNoClause)

	// DEFINE MESSAGE BAR com objeto
	DEFINE MESSAGE BAR oMsgBar

Return

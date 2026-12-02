// Non-functional sources. For testing purposes only.
// Componente visual TRadMenu pela sintaxe de comando: clausula 3D.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTRadMenu3D()
	Local oRadio
	Local nRadio    := 1

	// RADIO com a clausula 3D (<lLook3d: 3D>, protheus.ch)
	@ 010, 010 RADIO oRadio VAR nRadio ;
		3D

Return

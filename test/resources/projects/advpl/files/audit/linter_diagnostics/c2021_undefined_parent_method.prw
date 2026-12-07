// Do not submit this file to the repository if any corrections are made.
#include "protheus.ch"

// C2021: o compilador so valida a chamada herdada ":Metodo()" escrita na linha seguinte a declaracao
// "METHOD ... CLASS ..." (inheritedCallOpt, advpl/advyacc.cpp): com classe pai do binario (TSay)
// sem o metodo, emite "Undefined inherited parent method". "_Super:X()" e "::X()" no corpo nao sao
// validados na compilacao.
Class C2021c From TSay
	Method New()
EndClass

Method New() Class C2021c
	:NaoExiste()                             // C2021: Undefined inherited parent method TSAY:NAOEXISTE
Return Self

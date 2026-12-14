#include "protheus.ch"

web Function ContaDeUmADez()
	Local nContador := 0

	For nContador := 1 To 10
		ConOut(CValToChar(nContador))
	Next

	ContaDeUmADez()

Return Nil

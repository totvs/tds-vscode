// Do not submit this file to the repository if any corrections are made.
// C2009: o pre-processador so emite o erro quando o @ (passagem por referencia) precede um campo
// de alias (@SA1->A1_COD, @FIELD->X); @ com variavel local nao gera diagnostico.
Function C2009()
	Local nA := 1
	nA := Max(@SA1->A1_COD, 1)               // C2009: invalid use of @ (pass by reference) operator
Return nA

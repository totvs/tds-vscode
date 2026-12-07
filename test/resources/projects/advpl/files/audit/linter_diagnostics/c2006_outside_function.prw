// Do not submit this file to the repository if any corrections are made.
// C2006: o pre-processador so emite o erro para comandos fora de funcao (Local, If/While/For/Do/Begin/Try,
// End*/Next, Else/ElseIf/Loop/Exit); uma atribuicao (nA := 1) nao gera diagnostico.
Local nA := 1                                // C2006: statement not allowed outside procedure or function

Function C2006()
Return Nil

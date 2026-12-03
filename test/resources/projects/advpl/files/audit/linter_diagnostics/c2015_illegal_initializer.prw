// Do not submit this file to the repository if any corrections are made.
// C2015: o compilador so emite o erro quando a inicializacao de um Static tem macro no lado esquerdo
// (advyacc.cpp, eAssign com left eMacroExpr: "&nome." ou "&(expr)"; "&nome" gera eMacro e nao e acusado).
// Static inicializado com chamada de funcao e valido.
Static &cName. := 1                          // C2015: illegal initializer (macro na inicializacao)

Function C2015()
Return Nil

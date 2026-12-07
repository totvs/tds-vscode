// Do not submit this file to the repository if any corrections are made.
// C2091 "Invalid Function Name": FUNCTION/PROCEDURE (sem prefixo) com o mesmo nome do fonte. No
// pre-processador a verificacao esta comentada (advplpre/advplprecls.cpp, apprFunction/apprProcedure:
// "srcToken[1] == origName" -> exception(2091)); no LS a verificacao (WorkspaceFile::checkFunctionNamedAsSource)
// tambem esta comentada. O teste e pulado nos dois modos.
Function C2091()                             // C2091: Invalid Function Name (mesmo nome do fonte c2091.prw)
Return Nil

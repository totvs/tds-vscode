// Do not submit this file to the repository if any corrections are made.
#include "protheus.ch"

// C2033: END TRY sem TRY aberto. No modo padrao o compilador publica C2003 (linha do END TRY); no
// tree-sitter o LS emite C2033 (WorkspaceFile::checkControlBlocks). Ver testC2033EndTry.
Function C2033()
	End Try                                  // C2033: END TRY does not match TRY
Return Nil

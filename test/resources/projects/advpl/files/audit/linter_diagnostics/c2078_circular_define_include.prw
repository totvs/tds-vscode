// Do not submit this file to the repository if any corrections are made.
#include "c2078_circular.ch"

// C2078: ciclo entre um define do include (CIRC_CH_A -> CIRC_CH_B, em c2078_circular.ch) e um define do
// proprio fonte (CIRC_CH_B -> CIRC_CH_A). O erro sai na linha que usa o define. No tree-sitter o define
// do .ch vem do cache (WorkspaceFile::checkCircularDefines).
#define CIRC_CH_B CIRC_CH_A

Function C2078Include()
	Local nA := CIRC_CH_A                    // C2078: Circular #translate/#command/#define
Return nA



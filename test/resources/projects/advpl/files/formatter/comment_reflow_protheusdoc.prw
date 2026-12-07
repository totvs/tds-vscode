// Não enviar ao repositório se aplicar formatação
#include "protheus.ch"

/*/{Protheus.doc} protheusDocSample
Esta descricao de ProtheusDOC e propositalmente bem mais longa do que o limite de noventa colunas para provar que o bloco nao sofre reflow.
@author  Equipe de Testes
@since   26/10/2026
@version 12.1.2210
@param cNome, character, nome do parametro de exemplo que tambem excede com folga o limite de noventa colunas configurado no teste
@return lOk, logical, indica se a operacao foi concluida com sucesso ou nao, texto longo o suficiente para ultrapassar o limite
/*/

user function protheusDocSample(cNome)
	local lOk := .T.
	conout(cNome)
return lOk

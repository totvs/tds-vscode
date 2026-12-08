#INCLUDE "FINA060.ch"
#INCLUDE "PROTHEUS.ch"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWLIBVERSION.CH"
#INCLUDE "FWMBROWSE.CH"

Static lGxxxxxxx 	:= .T.
Static a2xxxxx		:= {}
Static d8xxxxxx  	:= CTOD("22/06/2015")

Static _oQxxxxxxxx
Static _oRxxxxxxxx
Static _l9xxxxxx 	  := .F.
Static _lHxxxxxxx	  := .F.
Static _lAxxxxxx	  := .F.
Static _lSxxxxxxxx	:= .F.
Static _lIxxxxxxx	  := .F.
Static _lBxxxxxx	  := .F.
Static _lJxxxxxxx	  := .F.
Static _lTxxxxxxxx	:= .F.
Static _lKxxxxxxx	  := .F.
Static _lLxxxxxxx   := .F.
Static _lMxxxxxxx   := .F.
Static _lNxxxxxxx   := .F.
Static __lCxxxxxx   := Nil
Static _oOxxxxxxx	  := Nil
//Motor de retenções
//=====================
Static __l3xxxxx 	  := .F.
Static __l0xxxx 	  := .F.
Static __lDxxxxxx 	:= .F.
Static __l1xxxx 	  := .F.
Static __lExxxxxx 	:= .F.
Static __lFxxxxxx	  := .F.
Static __a2xxxx 	  := {}
Static __n4xxxxx    := 0

// rever a necessidade
Static __nGxxxxxx   := 0
Static __nHxxxxxx   := 0
Static __nIxxxxxx   := 0
Static __nJxxxxxx   := 0
Static __n3xxxx     := 0
Static __nKxxxxxx   := 0
Static _lUxxxxxxxx  := Nil
Static _c5xxxxx     := Nil
Static _l6xxxxx     := .F.
Static _l7xxxxx     := .F.
Static __FLxxxxxx   As Logical
//=====================
Static _lPxxxxxxx   As Logical

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ F0xxxxx	³ Autor ³ Andrea V. Santiago    ³ Data ³ 10/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transfere portador , situa‡„o e cria Bordero    			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ F0xxxxx()												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F0xxxxx(nExxxxxxxxx,lQxxxxxxx)

Local c8xxxxx		:= ""
Local bVxxxxxxxx	:= {||}
Local aRxxxxxxx		:= {}
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA SE A FUNCAO QUE ESTA CHAMANDO E A FINA740³
//³NECESSARIO PARA NAO DUPLICAR VARIAVEL             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If ! ISINCALLSTACK('FINA740') .Or. AllTrim(ProcName(8)) <> "FINA740"
	Private lSxxxxxxx := .T.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa 	  ³
//³ ----------- Elementos contidos por dimens„o ------------	  ³
//³ 1. Nome a aparecer no cabe‡alho 							  ³
//³ 2. Nome da Rotina associada									  ³
//³ 3. Usado pela rotina										  ³
//³ 4. Tipo de Transa‡„o a ser efetuada							  ³
//³	 1 - Pesquisa e Posiciona em uma Cota‡„o					  ³
//³	 4 - Analisa e/ou encerra uma cota‡„o						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__l3xxxxx		:= ExistFunc("FTemMotor") .And. FTemMotor()
Private aRotina := MenuDef()
Private cWxxxxxxxx :=""
Private c9xxxxx

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Relativas ao Entidades Bancarias (Junho/2012) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cAxxxxx	  := Criavar("E1_BCOCHQ")
Private cBxxxxx	  := Criavar("E1_AGECHQ")
Private cCxxxxx	  := Criavar("E1_CTACHQ")

If cPaisLoc == "ARG"
	Private cDxxxxx   := Criavar("E1_POSTAL")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CARREGA FUNCAO PERGUNTE                               ³
//³ ----------------------------------------------------- ³
//³ mv_par01 - Mostra lan‡amento Contabil				  ³
//³ mv_par02 - Aglutina Lancamentos     				  ³
//³ mv_par03 - Contabiliza Transferencia 				  ³
//³ mv_par04 - Baixar Titulos Descont.   				  ³
//³ mv_par05 - Considera Filiais abaixo  				  ³
//³ mv_par06 - Filial de                 				  ³
//³ mv_par07 - Filial ate               				  ³
//³ mv_par08 - Considera Abatimentos (So Transferencia)   ³
//³ mv_par09 - Considera Acrescimos e Decrescimos		  ³
//³ mv_par10 - Considera Retencao Bancaria				  ³
//³ mv_par11 - Marcar Títulos Aut.?                       ³
//³ mv_par12 - Seleciona Tipos?                           ³
//³ mv_par13 - Seleciona Filiais?                         ³
//  MV_PAR14 - Contabiliza Online? 1=Sim;2=Não
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetKey (VK_F12,{|a,b| AcessaPerg("FIN060",.T.)})

pergunte("FIN060",.F.)

PRIVATE c4xxxx		:= GetMark( )
PRIVATE lMxxxxxx	:= .F.
PRIVATE n5xxxx		:= 0			  //para ponto de entrda
PRIVATE nTxxxxxxx	:= 0			  //idem
PRIVATE nUxxxxxxx	:= 0			  //idem
PRIVATE V0xxx	  	:= 0
PRIVATE V6xxxx   	:= 0
PRIVATE P0x   := 0
PRIVATE C7xxxx   := 0
PRIVATE C0xx   := 0
PRIVATE nNxxxxxx 	:= 0
PRIVATE a1xxx		:= {}
PRIVATE c2xxx		:= ""
PRIVATE dOxxxxxx	:= dDataBase
PRIVATE nExxxxx		:= SE1->(Indexord())
PRIVATE lPxxxxxx	:= GetMv("MV_CONSBCO")
PRIVATE n8xxxx		:= 1
Private nVxxxxxxx	:= 1
Private n3xxx		:= 2
Private nQxxxxxx	:= 0
PRIVATE cYxxxxxxxx	:= PesqPict("SE1","E1_VALOR",16,n8xxxx)
PRIVATE cZxxxxxxxx	:= PesqPict("SE1","E1_VALOR",TamSx3("E1_VALOR")[1],n8xxxx)
PRIVATE nFxxxxx		:= 0
PRIVATE nRxxxxxx	:= 0
PRIVATE n9xxxx		:= 0
PRIVATE nWxxxxxxx	:= 1
PRIVATE I1x			:= 0
Private n8xxxxxxxxxx:= 0
Private nFxxxxxxxxx	:= 0
Private nGxxxxxxxxx	:= 0
Private nHxxxxxxxxx	:= 0
Private aYxxxxxxx 	:= {}
Private n1xx    	:= 0 // Variaveis Relativas a gravacao dos impostos (Junho/2013) ³
Private nGxxxxx   	:= 0
Private n4xxx    	:= 0
Private n5xxx 		:= 0
Private nZxxxxxxx 	:= 0
Private nHxxxxx		:= 0
Private n10xxxxxxx	:= 0
Private a10xxxxxx	:= Array(7)
Private a11xxxxxx	:= Array(7)
Private lSxxxxxx  	:= FRaRtImp()     //Define se ha retencao de impostos PCC/IRPJ no R.A
Private a12xxxxxx	:= {}
Private cCadastro	:= "Borderô de Cobranças - Impostos"

DEFAULT nExxxxxxxxx := 0
DEFAULT lQxxxxxxx   := .F.

_l9xxxxxx 	:= TableInDic("FKD") .and. TableInDic("FKC") .And. ExistFunc("FVALACESS")
_l7xxxxx	:= FwLibVersion() >= "20210517"

LoteCont( "FIN" )
dbSelectArea("SE1")

If GetNewPar("MV_CNABIMP",.F.)
	Help(" ",1,"CNABIMP")//Não é permitido colocar títulos em borderô que gerem impostos, com o parâmetro MV_CNABIMP ativado.
	Return
Endif

// Validação para uso da api de boletos
If FindFunction("F713VldUso") .And. FindFunction("F713VldBco")
    _l6xxxxx := F713VldUso()
EndIf

If __FLxxxxxx == Nil
	__FLxxxxxx := FindFunction("F713TemPix")
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aplicacao de filtro para nao exibir os titulos do tipo RA ³
//³ das notas de adiantamento - Manejo de Anticipo            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "MEX" .And. X3Usado("ED_OPERADT")
	c8xxxxx := 'E1_TIPO != "'+Substr(MVRECANT,1,3)+'" .Or. '
	c8xxxxx += '!Upper(Alltrim(E1_ORIGEM)) $ "FINA087A|'+IIF(FindFunction('OriCobrDiv'),OriCobrDiv(),"")+'" .Or. '
	c8xxxxx += 'GetAdvFVal("SED","ED_OPERADT",xFilial("SED")+E1_NATUREZ,1,"") != "1" '
	bVxxxxxxxx := { || FilBrowse("SE1",@aRxxxxxxx,@c8xxxxx)}
	DbSelectArea("SE1")
	Eval(bVxxxxxxxx)
EndIf

If nExxxxxxxxx > 0 .And. lSxxxxxxx

	dbSelectArea('SE1')
	bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nExxxxxxxxx,2 ] + "(a,b,c,d,e) }" )
	Eval( bBlock, Alias(), (Alias())->(Recno()),nExxxxxxxxx,lQxxxxxxx)

ElseIf nExxxxxxxxx = 0  .And. lSxxxxxxx

	IF ExistBlock("F060BROW")
		ExecBlock("F060BROW",.f.,.f.)
	Endif

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Intervencao para o Requisito de Entidades Bancarias ³
    //³ Junho de 2012                                       ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If hasSmartX()
		setSmartX()
	EndIf

    If cPaisLoc == "ARG"
       mBrowse( 6, 1,22,75,"SE1",,,,,,FBxxxxxxxxx(),,,,{ || o:=GetMBrowse() ,o:SetNoBrowse( .T. ) } )
    Else
       mBrowse( 6, 1,22,75,"SE1",,,,,,FBxxxxxxxxx(),,,, )
    EndIf
Else
	lSxxxxxxx := .T.
Endif

dbSelectArea("SE1")
dbSetOrder(1)	// devolve ordem principal
EvalGeneric()

//Limpa as variáveis estáticas utilizadas para o motor de retenções
LKxxxxxxxx()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F0xxxxxxxx³ Autor ³ Eveli Morasco 	    ³ Data ³ 06/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Define os borderos a serem enviados ao banco 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ F0xxxxxxxx(ExpC1,ExpN1,ExpN2) 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = N£mero do registro 								  ³±±
±±³			 ³ ExpN2 = Op‡„o selecionada no menu		--				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA060													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F0xxxxxxxx(cAxxxx,n2xx,n6xxx,lQxxxxxxx)

Local cIxxxxx		:= Space(06)
Local cJxxxxx		:= ""
Local c13xxxxxx		:= " "
Local cTxxxxxx		:= ""
Local c14xxxxxx 	:= Space(15)
Local cUxxxxxx		:= ""
Local c15xxxxxx		:= ""
Local c11xxxxxxx	:= ""
Local cVxxxxxx		:= ""
Local cBxxxx		:= ""
Local cWxxxxxx		:= ""
Local c16xxxxxx		:= ""
Local c17xxxxxx		:= ""
Local cYxxxxxx		:= ""
Local c18xxxxxx		:= " "
Local cZxxxxxx		:= ""
Local nKxxxxx		:= 0
local nC			:= 0
Local n10xxxxx		:= 0
Local n19xxxxxx		:= 0
Local nCxxxx		:= 0
Local nLxxxxx		:= 0
Local nI			:= 0
Local nMxxxxx		:= 0
Local nNxxxxx		:= 0
Local nOxxxxx		:= 0
Local n1axxxxxx		:= 0
Local n3xx			:= 0
Local n7xxx			:= 0
Local n8xxx 		:= 0
Local nDxxxx    	:= 0
Local n11xxxxx	 	:= 0
Local nPxxxxx  		:= 0
Local d9xxx			:= dDatabase
Local aAxxx			:= {}
Local aQxxxxx		:= {}
Local aRxxxxx		:= {} //{"24"+OemToAnsi(STR0057),"48"+OemToAnsi(STR0057),"72"+OemToAnsi(STR0057),"96"+OemToAnsi(STR0057),"1 "+OemToAnsi(STR0059),OemToAnsi(STR0058)+"1"+OemToAnsi(STR0059)} // " Horas" # .....# " Semana" # "Mais de " # " Semana"
Local a1bxxxxxx		:= RetFeriados()
Local a4xx			:= {}
Local a12xxxxx 		:= {}
Local a1cxxxxxx		:= GetBrwFils()
Local oExxxx		:= NIL
Local o1dxxxxxx		:= NIL
Local o5xx			:= NIL
Local lBxxx			:= .F.
Local lSxxxxx		:= .F.
Local lFxxxx		:= .F.
Local l13xxxxx		:= .F.
Local lTxxxxx		:= .F.
Local l1exxxxxx		:= ExistBlock("FA060SE5")
Local l14xxxxx		:= ExistBlock("F060BOR")
Local l1fxxxxxx 	:= Existblock("F060PROC")
Local l15xxxxx 		:= ExistBlock("F060ABT")
Local l1gxxxxxx 	:= ExistBlock("F060SEA2")
Local lIxxxxxxxxx	:= ExistBlock("F060SITUAC")
Local l1hxxxxxx		:= ExistBlock("F060QRCP")
Local l16xxxxx		:= Existblock("F060Trb")
Local c1ixxxxxx		:= Alltrim(GetNewPar("MV_RMORIG",""))
// Local E12xxxxxxx	:= "" (nao utilizada: o nome so aparece em strings SQL/filtro)
Local c6xx			:= ""

// Requisito de Entidades Bancarias
Local lJxxxxxxxxx	:= (cPaisLoc == "ARG")
Local n17xxxxx    	:= If( lJxxxxxxxxx, 14, 0 )   // V0xxx somado a nPxxxxx, na montagem da tela do Bordero

//Impostos
Local l13xxxxxxx	:= .F.
Local l18xxxxx 		:= FPccBxCr() //Controla o P0x C7xxxx e C0xx na baixa  (1-Retem PCC na Baixa ou 2-Retem PCC na Emissão(default) )
Local a1jxxxxxx		:= {} //Armazena valores de titulos aculumados por baixas, acumulados por titulo no borderô corrente e  borderô gerados anteriormente acumulados.
Local n1kxxxxxx		:= GetNewPar("MV_VL10925",5000)
Local nUxxxxx		:= 0
Local nVxxxxx		:= 0
Local n1lxxxxxx		:= 0
Local c9xxxxxxxxxx	:= ""
Local c19xxxxx 		:= ""
Local c1mxxxxxx		:= ""
Local c1nxxxxxx		:= ""
Local c1axxxxx		:= ""
Local c1oxxxxxx		:= ""
Local aGxxxx     	:= {}
Local n1bxxxxx   	:= 0
Local l14xxxxxxx 	:= .F.
Local n1pxxxxxx  	:= 0
Local lHxxxx     	:= .F.
Local lIxxxx		:= .F.
Local l1cxxxxx   	:= .F.
Local l1qxxxxxx  	:= .F.
Local n15xxxxxxx	:= 0
Local nWxxxxx		:= 0
Local nYxxxxx		:= 0
Local n1dxxxxx		:= 0
Local aJxxxx		:= {}
Local nCxxx			:= 0
Local l1rxxxxxx		:= .F.
Local lZxxxxx		:= .T.
Local lKxxxx		:= .T.

//Gestao
Local l1sxxxxxx		:= Existblock("FA060QRY")
Local l10xxxx		:= Iif( lGxxxxxxx, FWSizeFilial() > 2, .F. )	// Indica se usa Gestao Corporativa
Local l16xxxxxxx	:= Iif( l10xxxx, FWModeAccess("SE1",1) == "E", FWModeAccess("SE1",3) == "E")
Local c1txxxxxx		:= ""
Local nj			:= 0
Local a11xxxx		:= {}
Local c17xxxxxxx	:= ""
Local c1exxxxx		:= cFilAnt

//Reestruturacao SE5
Local o1fxxxxx		:= NIL
Local o12xxxx		:= NIL
Local o13xxxx		:= NIL
Local o14xxxx		:= NIL
Local o15xxxx		:= NIL
Local c1uxxxxxx 	:= ""
Local l7xx 			:= .T.
Local c1vxxxxxx		:= ""
Local c1wxxxxxx		:= ""
Local c16xxxx		:= FunName()
Local a1yxxxxxx		:= {}
Local n17xxxx		:= 0
Local nX			:= 0
Local a8xx          := {}
Local a1gxxxxx		:= {}

//Integração SIGAPFS
Local l1hxxxxx      := ExistFunc("JurVldSA6") .And. SuperGetMv("MV_JFILBCO", .F., .F.) //Indica se filtra as contas correntes vinculadas ao escritório logado - SIGAPFS
Local l1ixxxxx      := SuperGetMv("MV_JURXFIN",,.F.) // Habilita a integracao entre os modulos SIGAFIN - Financeiro e SIGAPFS - Juridico
Local c18xxxx       := IIF(l1hxxxxx, JurGetDados("NS7", 4, xFilial("NS7") + cFilant + cEmpAnt, "NS7_COD"), "")
Local cLxxxx        := IIF(l1hxxxxx, "SA6JUR", "SA6")
// Motor de Retenção
Local a19xxxx		:= {}
Local n1axxxx		:= 0
Local n1bxxxx 		:= 0
Local nMxxxx		:= 0
Local c1zxxxxxx		:= ""
Local c20xxxxxx		:= ""
Local l18xxxxxxx	:= .F.
Local l19xxxxxxx	:= .F.
Local l1axxxxxxx	:= .T.
Local l1cxxxx		:= .F.
Local cNxxxx 		:= ""
Local cOxxxx 		:= ""
Local c1bxxxxxxx	:= ""
Local c21xxxxxx 	:= FN022LSTCB(1)
Local o22xxxxxx     := Nil
Local n1dxxxx       := If(_l6xxxxx, 22, 0)
Local n1exxxx       := If(_l6xxxxx, 2, 0)
Local l1jxxxxx      := .F.
Local c1fxxxx       := ""
Local c23xxxxxx     := ""
Local c24xxxxxx  	:= If(_l6xxxxx, Criavar("EA_ESPECIE",.F.), "")
Local c1cxxxxxxx 	:= If(_l6xxxxx, Criavar("EA_SUBCTA",.F.), "")
Local c25xxxxxx		:= ""
Local oPxxxx		As Object
Local o1kxxxxx		As Object
Local oQxxxx		As Object 
Local l1dxxxxxxx 	As Logical

l1dxxxxxxx := FindFunction("FinVldBco")

Private lBolApi       := .F.
PRIVATE c1lxxxxx	:= Criavar("EF_BANCO",.F.)
Private c1mxxxxx    := CriaVar("EF_AGENCIA",.F.)
Private c26xxxxxx   := Criavar("EF_CONTA",.F.)
Private c1exxxxxxx  := ""
Private o1gxxxx     := Nil
PRIVATE a1fxxxxxxx	:= {}
PRIVATE d1nxxxxx	:= dDataBase
PRIVATE d1oxxxxx	:= dDataBase
PRIVATE d1hxxxx		:= dDataBase
PRIVATE d1pxxxxx	:= dDataBase
PRIVATE cRxxxx		:= Space(Len(SE1->E1_CLIENTE))
PRIVATE c1ixxxx		:= Replicate("Z",Len(SE1->E1_CLIENTE))
PRIVATE c1jxxxx		:= Space(Len(SE1->E1_PREFIXO))
PRIVATE c1qxxxxx	:= Replicate("Z",Len(SE1->E1_PREFIXO))
PRIVATE cSxxxx		:= Space(Len(SE1->E1_NUM))
PRIVATE c1kxxxx		:= Replicate("Z",Len(SE1->E1_NUM))
PRIVATE n27xxxxxx	:= 0
PRIVATE n9xxxx		:= 0
private nRxxxxxx	:= 0
PRIVATE nTxxxx		:= 0
PRIVATE n1lxxxx		:= 0
PRIVATE n28xxxxxx	:= 0
Private nExxxxx		:= SE1->(Indexord())
PRIVATE cUxxxx		:= "" //Utilizada pela FINATIPOS()
PRIVATE n9xx		:= 0
PRIVATE dVxxxx		:= dDataBase
Private l1gxxxxxxx	:= .F.
Private l29xxxxxx	:= .F.
Private a1mxxxx		:= {}

//Reestruturacao SE5
Private n1rxxxxx	:= 0
Private n1sxxxxx	:= 0
Private n1txxxxx	:= 0
Private n1uxxxxx	:= 0
Private n2axxxxxx 	:= 0
Private n2bxxxxxx	:= 0
Private n2cxxxxxx 	:= 0
Private n2dxxxxxx 	:= 0
Private n2exxxxxx 	:= 0
Private n2fxxxxxx 	:= 0
Private n2gxxxxxx	:= 0
Private n2hxxxxxx 	:= 0
Private n2ixxxxxx 	:= 0
Private nWxxxx	 	:= 0
Private n2jxxxxxx 	:= 0
Private n1nxxxx 	:= 0

DEFAULT lQxxxxxxx := .F.

If _lUxxxxxxxx == Nil .Or. _c5xxxxx == Nil
	_lUxxxxxxxx := FindFunction("TitTemPIX")
	If _lUxxxxxxxx .And. FindFunction("F022SITPIX")
		_c5xxxxx := F022SITPIX()
		c21xxxxxx += _c5xxxxx+"|"
	Endif
Endif

If _c5xxxxx == Nil .Or. Empty(_c5xxxxx)
	_c5xxxxx := "0"
Endif


_lHxxxxxxx	:= ExistBlock("F060EXIT")
_lAxxxxxx	:= ExistBlock("FA60FIL")
_lSxxxxxxxx	:= ExistBlock("F060CPBOR")
_lIxxxxxxx	:= ExistTemplate("FA60BDE")
_lBxxxxxx	:= ExistBlock("FA60BDE")

a2xxxxx := {}

If dDataBase >= d8xxxxxx
	n1kxxxxxx	:= 0
EndIf

If lJxxxxxxxxx
   	cAxxxxx := Criavar("E1_BCOCHQ")
   	cBxxxxx := Criavar("E1_AGECHQ")
   	cCxxxxx := Criavar("E1_CTACHQ")
	If cPaisLoc == "ARG"
		cDxxxxx := Criavar("E1_POSTAL")
	Endif
EndIf

nExxxxx := SE1->(IndexOrd())
If cPaisLoc == "CHI"
	aRxxxxx := {"0"+OemToAnsi(STR0057),"24"+OemToAnsi(STR0057),"48"+OemToAnsi(STR0057),"72"+OemToAnsi(STR0057),"96"+OemToAnsi(STR0057),"1 "+OemToAnsi(STR0059),OemToAnsi(STR0058)+"1"+OemToAnsi(STR0059)} // " Horas" # .....# " Semana" # "Mais de " # " Semana"
Else
	aRxxxxx := {"24"+OemToAnsi(STR0057),"48"+OemToAnsi(STR0057),"72"+OemToAnsi(STR0057),"96"+OemToAnsi(STR0057),"1 "+OemToAnsi(STR0059),OemToAnsi(STR0058)+"1"+OemToAnsi(STR0059)} // " Horas" # .....# " Semana" # "Mais de " # " Semana"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se data do movimento n„o ‚ menor que data limite de ³
//³ movimentacao no financeiro											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !DtMovFin(,,"2")
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA SE A TELA DE PARAMETROS VAI ABRIR NOVAMENTE³
//³APOS A INCLUSAO DE UM BORDERO                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lSxxxxxxx
	lSxxxxxxx := .T.
	Return
EndIf

Pergunte("FIN060",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A fun‡„o SomaAbat reabre o SE1 com outro nome pela ChkFile para  ³
//³ efeito de performance. Se o alias auxiliar para a SumAbat() n„o  ³
//³ estiver aberto antes da IndRegua, ocorre Erro de & na ChkFile,   ³
//³ pois o Filtro do SE1 uptrapassa 255 Caracteres.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SomaAbat("","","","R")

//Considerar os abatimentos no bordero para serem enviados ao banco.
//Normalmente eles nao devem ir mas tem cliente que necessita.
If l15xxxxx
	l13xxxxx := ExecBlock("F060ABT",.F.,.F.)
EndIf

While .T.

   //Preciso primeiro definir aqui essas variaveis, pois, no caso de Gestao Pessoal com o parametro MV_ACATIVO = .T.
	//se nao tiver aqui teremos erro de variavel inexistente.
	If mv_par05 == 1
		cFilDe  := mv_par06
		cFilAte := mv_par07
	ELSE
		cFilDe  := xFilial("SE1")
		cFilAte := xFilial("SE1")
	Endif

	dbSelectArea( "SE1" )
	n22xxxx		:= RecNo()
	V0xxx 	 	:= 0
	I1x		   	:= 0
	V6xxxx    	:= 0
	ABATIMENTO	:= 0
	n19xxxxxx	:= 0
	n8xxx 	 	:= 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Vai pegar o ultimo N£mero de bordero utilizado 				  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF l14xxxxx
		cIxxxxx := ExecBlock("F060BOR",.f.,.f.)
	Else
		cIxxxxx := Soma1(GetMV("MV_NUMBORR"),6)
		cIxxxxx := Replicate("0",6-Len(Alltrim(cIxxxxx)))+Alltrim(cIxxxxx)
		While !MayIUseCode("SE1"+xFilial("SE1")+cIxxxxx)  //verifica se esta na memoria, sendo usado
			// busca o proximo numero disponivel
			cIxxxxx := Soma1(cIxxxxx)
		EndDo
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a tabela de situa‡”es de T¡tulos										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX5")
	SX5->(dbSeek(xFilial("SX5") + "07"))
	While SX5->X5_FILIAL+SX5->X5_tabela == xFilial("SX5")+"07"
		cUxxxxxx := Capital(X5Descri())
		// Coibir utilizacao das carteiras abaixo:
		// 2 = Situacao descontada
		// 7 = Descontada caucionada
		//
		// As carteiras abaixo devem ser gerenciadas exclusivamente por rotinas de
		// controle de transferencia de caixa dos modulos SIGALOJA / SIGAFRT
		// I = Carteira Caixa Loja
		// J = Carteira Caixa Geral
		If !AllTrim(SX5->X5_CHAVE) $ "2|7|I|J"
			aAdd(a1fxxxxxxx,SubStr(SX5->X5_CHAVE,1,2) + OemToAnsi(SubStr(cUxxxxxx,1,20)))
		Endif
		SX5->(dbSkip())
	EndDo

	IF lIxxxxxxxxx
		a1fxxxxxxx:= ExecBlock("F060SITUAC",.F.,.F.,a1fxxxxxxx)
	ENDIF

	If cPaisLoc == "CHI" .And. Len(a1fxxxxxxx) >= 3
		c17xxxxxx := a1fxxxxxxx[3]
		c13xxxxxx := a1fxxxxxxx[3]
    Else
		c17xxxxxx := a1fxxxxxxx[1]
		c13xxxxxx := a1fxxxxxxx[1]
    Endif
    M->E1_SITUACA := c17xxxxxx
	nJxxx := 0
	n8xxxx := 1

	If !lQxxxxxxx
		If IsPanelFin()  //Chamado pelo Painel Financeiro
			dbSelectArea(cAxxxx)
			oPanelDados := FinWindow:GetVisPanel()
			oPanelDados:FreeChildren()
			aDim := DLGinPANEL(oPanelDados)
			DEFINE MSDIALOG oHxx OF oPanelDados:oWnd FROM 0,0 To 0,0 PIXEL STYLE nOR( WS_VISIBLE, WS_POPUP )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Observacao Importante quanto as coordenadas calculadas abaixo: ³
			//³ -------------------------------------------------------------- ³
			//³ a funcao DlgWidthPanel() retorna o dobro do V0xxx da area do   ³
			//³ painel, sendo assim este deve ser dividido por 2 antes da sub- ³
			//³ tracao e redivisao por 2 para a centralizacao. 				   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			n11xxxxx := ((DlgWidthPanel(oPanelDados)/2) - 274) /2
			nPxxxxx  := 0

        Else
            n11xxxxx := 2
            nPxxxxx  := 2
	        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	        //³ Requisito de Entidades Bancarias - Junho/2012 ³
	        //³ Abre em mais 01 linha a tela de parametros    ³
	        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            //Requisito de Entidades Bancarias - Junho/2012
            //Abre em mais 01 linha a tela de parametros
            n1exxxx += If(lJxxxxxxxxx, 2, 0)

            DEFINE MSDIALOG oHxx TITLE OemToAnsi(STR0003) FROM 5,0 To 23 + n1exxxx,69 OF oMainWnd  //"Border“"

		Endif

		oHxx:lMaximized := .F.
		o1dxxx := TPanel():New(0,0,'',oHxx,, .T., .T.,, ,20,20)
		o1dxxx:Align := CONTROL_ALIGN_ALLCLIENT

		@ 002+nPxxxxx, 002+n11xxxxx Say STR0023 SIZE 39, 7 OF o1dxxx PIXEL // "Border“ N§"
		@ 002+nPxxxxx, 035+n11xxxxx MSGET cIxxxxx  Picture "@!" SIZE 37,8 ;
			Valid !Empty(cIxxxxx) .And. F0xxxxxx(cIxxxxx) OF o1dxxx PIXEL

		@ 013+nPxxxxx, 002+n11xxxxx Say STR0024		SIZE 40,7 OF o1dxxx PIXEL// "Venc Real "
		@ 013+nPxxxxx, 035+n11xxxxx MSGET d1nxxxxx	SIZE 54,8 OF o1dxxx PIXEL HASBUTTON
		@ 013+nPxxxxx, 098+n11xxxxx Say STR0053 	SIZE 40,7 OF o1dxxx PIXEL //"a"
		@ 013+nPxxxxx, 117+n11xxxxx MSGET d1oxxxxx	SIZE 54,8 OF o1dxxx PIXEL ;
											Valid F0xxxxxxx(d1nxxxxx,d1oxxxxx) HASBUTTON

		@ 024+nPxxxxx, 002+n11xxxxx Say STR0025 	SIZE 40,7 OF o1dxxx PIXEL  // "Limite V0xxx"
		@ 024+nPxxxxx, 035+n11xxxxx MSGET nKxxxxx Picture cZxxxxxxxx Valid nKxxxxx >= 0 ;
													SIZE 54,8 OF o1dxxx PIXEL HASBUTTON
		@ 024+nPxxxxx, 092+n11xxxxx Say STR0026		SIZE 40,7 OF o1dxxx PIXEL // "Moeda"
		@ 024+nPxxxxx, 117+n11xxxxx MSGET n8xxxx 	Picture "99"   Valid n8xxxx>=1 .and. n8xxxx<=99 ;
													SIZE 54,8 OF o1dxxx PIXEL
		@ 024+nPxxxxx, 182+n11xxxxx Say STR0015 	SIZE 40, 7 OF o1dxxx PIXEL //"Contrato"
		@ 024+nPxxxxx, 204+n11xxxxx MSGET c14xxxxxx Picture "@S5" F3 "SE9" ;
																	SIZE 62,8 OF o1dxxx PIXEL HASBUTTON

		@ 035+nPxxxxx, 002+n11xxxxx Say STR0027		SIZE 40, 7 OF o1dxxx PIXEL // "Banco "
		If cPaisLoc == "BRA"
			@ 035+nPxxxxx, 035+n11xxxxx MSGET oPxxxx VAR c1lxxxxx  Picture "@!" F3 cLxxxx;
			Valid Iif(l1dxxxxxxx, FinVldBco(@c1lxxxxx,@c1mxxxxx,@c26xxxxxx, .F., .T., o1kxxxxx),;
				CarregaSa6(c1lxxxxx, @c1mxxxxx, @c26xxxxxx, .T.,,.T.,,,, @c20xxxxxx, @c1zxxxxxx));
				.And. BExxxxxxx(c1lxxxxx, c1mxxxxx, c26xxxxxx, @l1jxxxxx, @lBolApi, @c23xxxxxx, @c1cxxxxxxx, @c24xxxxxx, @c1exxxxxxx);
																	SIZE 54,8 OF o1dxxx PIXEL HASBUTTON
		Else
			@ 035+nPxxxxx, 035+n11xxxxx MSGET c1lxxxxx  Picture "@!" F3 "SA6" Valid (CarregaSa6(c1lxxxxx, @c1mxxxxx, @c26xxxxxx, .F.,,.T.,,,, @c20xxxxxx, @c1zxxxxxx) .And. fAxxxxxxxx(@c16xxxxxx,@oCbxClea,aRxxxxx)) ;
																	SIZE 54,8 OF o1dxxx PIXEL HASBUTTON
		Endif
		@ 035+nPxxxxx, 092+n11xxxxx Say STR0017 		SIZE 40, 7 OF o1dxxx PIXEL //"Agência"
		@ 035+nPxxxxx, 117+n11xxxxx MSGET o1kxxxxx VAR c1mxxxxx	Picture "@!";
		Valid Iif(l1dxxxxxxx, FinVldBco(@c1lxxxxx,@c1mxxxxx,@c26xxxxxx, .F., .T., oQxxxx),;
			CarregaSa6(c1lxxxxx, c1mxxxxx, @c26xxxxxx, .T.,,.T.,,,, c20xxxxxx, @c1zxxxxxx));
			.And. BExxxxxxx(c1lxxxxx, c1mxxxxx, c26xxxxxx, @l1jxxxxx, @lBolApi, @c23xxxxxx, @c1cxxxxxxx, @c24xxxxxx, @c1exxxxxxx);
																	SIZE 54,8 OF o1dxxx PIXEL
		@ 035+nPxxxxx, 184+n11xxxxx Say STR0018 		SIZE 40, 7 OF o1dxxx PIXEL // "Conta"
		@ 035+nPxxxxx, 204+n11xxxxx MSGET oQxxxx VAR c26xxxxxx	Picture "@!"; 
		Valid Iif(l1dxxxxxxx, FinVldBco(@c1lxxxxx,@c1mxxxxx,@c26xxxxxx, .T., .T., oPxxxx),;  
			CarregaSa6(c1lxxxxx, c1mxxxxx, c26xxxxxx,.T.,,.T., oPxxxx));
			.And. BExxxxxxx(c1lxxxxx, c1mxxxxx, c26xxxxxx, @l1jxxxxx, @lBolApi, @c23xxxxxx, @c1cxxxxxxx, @c24xxxxxx, @c1exxxxxxx);
																	SIZE 62,8 OF o1dxxx PIXEL

		@ 046+nPxxxxx, 002+n11xxxxx Say STR0014 		SIZE 40, 7 OF o1dxxx PIXEL  // "Situação"
		@ 046+nPxxxxx, 035+n11xxxxx MSCOMBOBOX o5xx VAR M->E1_SITUACA ITEMS a1fxxxxxxx Valid (Substr(M->E1_SITUACA,1,1)$"13456H" .or. lIxxxxxxxxx) ;
														SIZE 80,27 OF o1dxxx PIXEL
		If cPaisLoc <> "BRA"
			@ 046+nPxxxxx,182+n11xxxxx Say STR0060 	SIZE 40, 7 OF o1dxxx PIXEL // "Clearing"
			If cPaisLoc == "CHI"
				@ 046+nPxxxxx,204+n11xxxxx   MSCOMBOBOX oCbxClea VAR c16xxxxxx ITEMS aRxxxxx Valid ;
					(Ascan(aRxxxxx,c16xxxxxx) >= 0) 		SIZE 62,27 OF o1dxxx PIXEL
			Else
				@ 046+nPxxxxx,204+n11xxxxx   MSCOMBOBOX oCbxClea VAR c16xxxxxx ITEMS aRxxxxx Valid ;
					(Ascan(aRxxxxx,c16xxxxxx) > 0) 		SIZE 62,27 OF o1dxxx PIXEL
			Endif
		Endif

	    // Requisito de Entidades Bancarias - Junho/2012
	    // Possibilita filtrar o Bordero por Banco/Agencia/Cod. Postal
	    If lJxxxxxxxxx

			@ 057+nPxxxxx, 002+n11xxxxx Say STR0088  SIZE 40, 7 OF o1dxxx PIXEL // "Bco Cheque"
			@ 056+nPxxxxx, 035+n11xxxxx MSGET cAxxxxx F3 "FJNCON" Picture "@!" Valid VerFJN("cAxxxxx") SIZE 30, 8 OF o1dxxx Hasbutton PIXEL
			@ 057+nPxxxxx, 074+n11xxxxx Say STR0089  SIZE 40, 7 OF o1dxxx PIXEL // "Age Cheque"
			@ 056+nPxxxxx, 108+n11xxxxx MSGET cBxxxxx Picture "@!" Valid VerFJN("cBxxxxx") SIZE 30, 8 OF o1dxxx PIXEL
			@ 057+nPxxxxx, 144+n11xxxxx Say STR0090  SIZE 40, 7 OF o1dxxx PIXEL // "Cta Cheque"
			@ 056+nPxxxxx, 175+n11xxxxx MSGET cCxxxxx Picture "@!" SIZE 23, 8 OF o1dxxx PIXEL READONLY
			@ 057+nPxxxxx, 206+n11xxxxx Say STR0091  SIZE 40, 7 OF o1dxxx PIXEL // "Cod. Postal"
			@ 056+nPxxxxx, 236+n11xxxxx MSGET cDxxxxx Picture "9999" Valid VerFJN("cDxxxxx") SIZE 28, 8 OF o1dxxx PIXEL

	    EndIf

		@ 064+nPxxxxx+n17xxxxx, 002+n11xxxxx Say STR0028 		SIZE 40,7 OF o1dxxx PIXEL  // "Emiss„o"
		@ 064+nPxxxxx+n17xxxxx, 035+n11xxxxx MSGET d1hxxxx 		SIZE 54,8 OF o1dxxx PIXEL HASBUTTON
		@ 064+nPxxxxx+n17xxxxx, 100+n11xxxxx Say STR0053 		SIZE 40,7 OF o1dxxx PIXEL  //"a"
		@ 064+nPxxxxx+n17xxxxx, 117+n11xxxxx MSGET d1pxxxxx   Valid d1pxxxxx >= d1hxxxx SIZE 54,8 OF o1dxxx PIXEL HASBUTTON

		@ 075+nPxxxxx+n17xxxxx, 002+n11xxxxx Say STR0012 		SIZE 40,7 OF o1dxxx PIXEL // "Cliente"
		@ 075+nPxxxxx+n17xxxxx, 035+n11xxxxx MSGET cRxxxx F3 "CLI" SIZE 54,8 OF o1dxxx PIXEL HASBUTTON
		@ 075+nPxxxxx+n17xxxxx, 100+n11xxxxx Say STR0053 		SIZE 40,7 OF o1dxxx PIXEL //"a"
		@ 075+nPxxxxx+n17xxxxx, 117+n11xxxxx MSGet c1ixxxx F3 "CLI" Valid c1ixxxx >= cRxxxx SIZE 54,8 OF o1dxxx PIXEL HASBUTTON

		@ 086+nPxxxxx+n17xxxxx, 002+n11xxxxx Say STR0067 		SIZE 40,7 OF o1dxxx PIXEL  //Prefixo
		@ 086+nPxxxxx+n17xxxxx, 035+n11xxxxx MSGET c1jxxxx 	SIZE 54,8 OF o1dxxx PIXEL
		@ 086+nPxxxxx+n17xxxxx, 100+n11xxxxx Say STR0053 		SIZE 40,7 OF o1dxxx PIXEL //"a"
		@ 086+nPxxxxx+n17xxxxx, 117+n11xxxxx MSGET c1qxxxxx Valid c1qxxxxx >= c1jxxxx SIZE 54,8 OF o1dxxx PIXEL

		@ 097+nPxxxxx+n17xxxxx, 002+n11xxxxx Say STR0068 		SIZE 40,7 OF o1dxxx PIXEL  //"Titulo"
		@ 097+nPxxxxx+n17xxxxx, 035+n11xxxxx MSGET cSxxxx 		SIZE 54,8 OF o1dxxx PIXEL
		@ 097+nPxxxxx+n17xxxxx, 100+n11xxxxx Say STR0053 		SIZE 40,7 OF o1dxxx PIXEL //"a"
		@ 097+nPxxxxx+n17xxxxx, 117+n11xxxxx MSGet c1kxxxx Valid c1kxxxx >= cSxxxx SIZE 54,8 OF o1dxxx PIXEL

		@ nPxxxxx, n11xxxxx TO 112+nPxxxxx+n17xxxxx , 272+n11xxxxx-4 OF o1dxxx PIXEL
        If _l6xxxxx // Habilita checkbox para api de bancos
            @ 114+nPxxxxx+n17xxxxx, n11xxxxx TO 137+nPxxxxx+n17xxxxx , 272+n11xxxxx-4 OF o1dxxx PIXEL
            @ 115+nPxxxxx+n17xxxxx, 004+n11xxxxx CHECKBOX oBolApi VAR lBolApi Valid {|| BFxxxxxxx(lBolApi, @c1cxxxxxxx, @c24xxxxxx)} PROMPT OemToAnsi(STR0161) SIZE 82, 10 OF o1dxxx PIXEL WHEN l1jxxxxx // "Registro online de boletos"

			@ 125+nPxxxxx+n17xxxxx, 004+n11xxxxx SAY	OemToAnsi(STR0162)	SIZE 40, 7 OF o1dxxx PIXEL  // "Sub Conta"
			@ 125+nPxxxxx+n17xxxxx, 035+n11xxxxx MSGET c1cxxxxxxx  Picture "@!" F3 "SEEBOR" Valid {|| SNxxxxxxxx(c1lxxxxx, c1mxxxxx, c26xxxxxx, c1cxxxxxxx)} SIZE 30,8 OF o1dxxx PIXEL HASBUTTON WHEN lBolApi

			@ 125+nPxxxxx+n17xxxxx, 092+n11xxxxx SAY	OemToAnsi(STR0163)	SIZE 40, 7 OF o1dxxx PIXEL  // "Espécie"
			@ 125+nPxxxxx+n17xxxxx, 117+n11xxxxx MSGET c24xxxxxx Picture "@!" F3 "F77BOR" Valid {|| EOxxxxxxxx(c1exxxxxxx, c24xxxxxx)} SIZE 30,8 OF o1dxxx PIXEL HASBUTTON WHEN lBolApi
			o1gxxxx := TSay():New(125+nPxxxxx+n17xxxxx, 150+n11xxxxx, {|| OemToAnsi(Space(TamSX3('F77_DESCRI')[01]))}, o1dxxx,,,,,, .T.)
        EndIf
		If IsPanelFin()  //Chamado pelo Painel Financeiro
			oHxx:Move(aDim[1],aDim[2],aDim[4]-aDim[2], aDim[3]-aDim[1])
			ACTIVATE MSDIALOG oHxx ON INIT FaMyBar(oHxx,;
			{|| IIF( f1xxxxx(c1lxxxxx,c1mxxxxx,c26xxxxxx,M->E1_SITUACA,c14xxxxxx, lBolApi, c1cxxxxxxx, c24xxxxxx).And.;
			FExxxxxxxx(cIxxxxx, c1lxxxxx,c1mxxxxx,c26xxxxxx,M->E1_SITUACA,d1nxxxxx,d1oxxxxx,nKxxxxx,n8xxxx,c14xxxxxx,d1hxxxx,d1pxxxxx,cRxxxx,c1ixxxx),(oHxx:End(),nJxxx:=1),(oHxx:End(),nJxxx:=0))},;
			{||nJxxx:=0,oHxx:End()},,,.F.)

			cAxxxx := FinWindow:cAliasFile
			dbSelectArea(cAxxxx)
			FinVisual(cAxxxx,FinWindow,(cAxxxx)->(Recno()),.T.)
        Else
	        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	        //³ Reposiciona os Buttons se a tela for a ampliada ³
	        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            n1dxxxx += If (lJxxxxxxxxx, 20, 0)

            DEFINE SBUTTON FROM 118 + n1dxxxx,217 TYPE 1 ACTION (nJxxx := 1,oHxx:End()) ENABLE OF oHxx
            DEFINE SBUTTON FROM 118 + n1dxxxx,244 TYPE 2 ACTION (nJxxx := 0,oHxx:End()) ENABLE OF oHxx

			ACTIVATE MSDIALOG oHxx CENTERED VALID (iif(nJxxx==1,;
				(f1xxxxx(c1lxxxxx,c1mxxxxx,c26xxxxxx,M->E1_SITUACA,c14xxxxxx, lBolApi, c1cxxxxxxx, c24xxxxxx) .and. ;
				FExxxxxxxx(cIxxxxx, c1lxxxxx,c1mxxxxx,c26xxxxxx,M->E1_SITUACA,d1nxxxxx,d1oxxxxx,nKxxxxx,n8xxxx,c14xxxxxx,d1hxxxx,d1pxxxxx,cRxxxx,c1ixxxx) .And.;
				IIF(l1hxxxxx, JurVldSA6("3", {c18xxxx, c1lxxxxx, c1mxxxxx, c26xxxxxx}), IIF(l1ixxxxx, JurBnkNat(c1lxxxxx, c1mxxxxx, c26xxxxxx), .T.))),.t.))
		EndIf

		c17xxxxxx := M->E1_SITUACA
		c13xxxxxx :=SubStr(c17xxxxxx,1,1)

	Else
		aRetAuto 		:= GetParAuto("FINA061TESTCASE")
		nLenAuto		:= Len(aRetAuto)
		cIxxxxx 		:= aRetAuto[1]
		d1nxxxxx 		:= aRetAuto[2]
		d1oxxxxx 		:= aRetAuto[3]
		nKxxxxx 		:= aRetAuto[4]
		n8xxxx 			:= aRetAuto[5]
		c14xxxxxx 		:= aRetAuto[6]
		c1lxxxxx 		:= aRetAuto[7]
		c1mxxxxx 		:= aRetAuto[8]
		c26xxxxxx 		:= aRetAuto[9]
		c13xxxxxx 		:= aRetAuto[10]
		d1hxxxx  		:= aRetAuto[11]
		d1pxxxxx 		:= aRetAuto[12]
		cRxxxx			:= aRetAuto[13]
		c1ixxxx  		:= aRetAuto[14]
		c1jxxxx  		:= aRetAuto[15]
		c1qxxxxx 		:= aRetAuto[16]
		cSxxxx 			:= aRetAuto[17]
		c1kxxxx 		:= aRetAuto[18]
		If nLenAuto > 18
			c6xx	 	:= aRetAuto[19]
		EndIf
		If nLenAuto > 19
			//Boleto via API
			lBolApi     := aRetAuto[20]
		Endif
		If nLenAuto > 20
			//subconta
			c1cxxxxxxx  := aRetAuto[21]
		Endif
		If nLenAuto > 21
			//especie
			c24xxxxxx := aRetAuto[22]
		Endif
        //Valida se é borderô API
		BExxxxxxx(c1lxxxxx, c1mxxxxx, c26xxxxxx, @l1jxxxxx, lBolApi, @c23xxxxxx, @c1cxxxxxxx, @c24xxxxxx, @c1exxxxxxx)
		nJxxx := 1
	EndIf

	If nJxxx == 0
		If _lHxxxxxxx			// Log para Saida
			Execblock("F060EXIT",.F.,.F.)
		Endif
		FreeUsedCode()  //libera codigos de correlativos reservados pela MayIUseCode()
		Return
	EndIf

    //Gestao
	//Selecao de filiais
	If l16xxxxxxx .and. mv_par13 == 1 .And. Len( a2xxxxx ) <= 0
		a2xxxxx := AdmGetFil(.F.,.T.,"SE1")
		If Len( a2xxxxx ) <= 0
			Return
		EndIf
	Else
		a2xxxxx := { cFilAnt }
	EndIf

	//Seleciona tipos de titulos
	If mv_par12 == 1
		finatipos()
	EndIf

	cYxxxxxxxx:= PesqPict("SE1","E1_VALOR",16,n8xxxx)
	cZxxxxxxxx:= PesqPict("SE1","E1_VALOR",TamSx3("E1_VALOR")[1],n8xxxx)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra o arquivo por tipo e vencimento							  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF _lAxxxxxx
		c9xxxxx := ExecBlock("FA60FIL",.f.,.f.,{c1lxxxxx,c1mxxxxx,c26xxxxxx,c13xxxxxx,d1nxxxxx,d1oxxxxx,nKxxxxx,n8xxxx,c14xxxxxx,d1hxxxx,d1pxxxxx,cRxxxx,c1ixxxx})
	Else
		c9xxxxx := ".T."
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Implementa‡Æo de performace para atender a versÆo 2.06 e ++.     ³
	//³ Fazer o Browse() e a IndRegua() em uma area de trabalho a partir ³
	//³ do SE1.                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	n1lxxxx := 0
	n28xxxxxx := 0
	nTxxxx  := 0
	If _lSxxxxxxxx
		c18xxxxxx:= ExecBlock("F060CPBOR", .F., .F.)
		lTxxxxx := .T.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem de array para tratamento na MarkBrowse com o arquivo TRB  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(aQxxxxx,{"E1_OK",""," "," "})
	dbSelectArea("SX3")
	dbSetOrder(1)
	dbSeek("SE1")
	While !Eof() .and. X3_ARQUIVO=="SE1"
		If x3Uso(x3_usado) .and. AllTrim(X3_CAMPO) != "E1_OK" .and. X3_CONTEXT != "V"  .And. IIf(lTxxxxx,AllTrim(X3_CAMPO)$AllTrim(c18xxxxxx),.T.) .OR. Alltrim(X3_CAMPO) == "E1_FILIAL"
			AADD(aQxxxxx,{SX3->X3_CAMPO,"",Alltrim(X3Titulo()),SX3->X3_PICTURE})
		EndIf
		dbSkip()
	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria‡Æo da estrutura de TRB com base em SE1.                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")
	dbSetOrder(nExxxxx)
	aAxxx   := SE1->(dbStruct())
	AADD(aAxxx,{"RECSE1","N",10,0})

	IF l16xxxxx
  		aAxxx:= ExecBlock("F060Trb",.F.,.F.,{aAxxx})
  	EndIf

	If(_oQxxxxxxxx <> NIL)

		_oQxxxxxxxx:Delete()
		_oQxxxxxxxx := NIL

	EndIf

	//Criando a tabela temporaria
	_oQxxxxxxxx := FwTemporaryTable():New("TRB")
	//Setando as colunas
	_oQxxxxxxxx:SetFields(aAxxx)
	//Criando o indicie
	_oQxxxxxxxx:AddIndex("1",TTFtIndex(Strtokarr2(SE1->(IndexKey()), "+")))
	//Criando a Tabela Temporaria
	_oQxxxxxxxx:Create()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posicionar em SE1 no primeiro registro que satisfa‡a a condi‡Æo  ³
	//³ de filtro considerando E1_NUMBOR = "      " (Space(6)).          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")
	dbSetOrder(12)            // Chave (Numero do Bordero+DTOS(Data de Emissao))

   //Necessario que esse if fique antes de selecionar os titulos a serem exibidos para a geracao do bordero pq caso a filial seja alterada
   //as variaveis que definem as filiais de pesquisa sao atualizadas antes da selecao.
   If mv_par05 == 1
		If cFilDe != mv_par06
			cFilDe  := mv_par06
		Endif
		If cFilAte != mv_par07
			cFilAte := mv_par07
		Endif
	Endif

	aAxxx := dbStruct()
	c1cxxx := "SELECT "
	For nj:= 1 to Len(aAxxx)
		c1cxxx += aAxxx[nj,1]+", "
	Next
	c1cxxx += "R_E_C_N_O_ RECNO "
	c1cxxx += "  FROM "+	RetSqlName("SE1") + " SE1 "
	c1cxxx += " WHERE "
	//Gestao
	c1cxxx += "E1_FILIAL " + GetRngFil( a2xxxxx, "SE1", .T., @c17xxxxxxx ) + " "
	aAdd(a11xxxx, c17xxxxxxx)

	c1cxxx += "   AND E1_NUMBOR = '      '"
	c1cxxx += "   AND E1_EMISSAO Between '" + DTOS(d1hxxxx) + "' AND '" + DTOS(d1pxxxxx) + "'"
	c1cxxx += "   AND E1_CLIENTE between '" + cRxxxx        + "' AND '" + c1ixxxx        + "'"
	c1cxxx += "   AND E1_VENCREA between '" + DTOS(d1nxxxxx)+ "' AND '" + DTOS(d1oxxxxx) + "'"
	c1cxxx += "   AND E1_MOEDA = "+ str(n8xxxx)
	c1cxxx += "   AND E1_PREFIXO Between '" + c1jxxxx + "' AND '" + c1qxxxxx + "'"
	If lQxxxxxxx
		If Empty(c6xx)
			c1cxxx += "   AND E1_NUM between '"     + cSxxxx  + "' AND '" + c1kxxxx  + "'"
		Else
			c1cxxx += "   AND E1_NUM in ("     + c6xx  + ") "
		EndIf
	Else
		c1cxxx += "   AND E1_NUM between '"     + cSxxxx  + "' AND '" + c1kxxxx  + "'"
	EndIf

	c1cxxx += "   AND E1_SALDO > 0 "
	If FindFunction('FINTP02')
    	c1cxxx += FINTP02() // retornar o filtro de bloqueio do titulo do TIN  AND E1_ORIGEM <> 'FINI055'
	EndIf

	//Retira os títulos em PIX se o borderô for de cobrança descontada e protesto
	If _c5xxxxx <> "0" .AND. (FN022SITCB(c13xxxxxx)[3] .or. FN022SITCB(c13xxxxxx)[4])
		c1cxxx += " AND E12xxxxxxx <> '"+_c5xxxxx+"' "
	EndIf
	//Seleciona Tipos
	If mv_par12 == 1
		c1cxxx += "   AND E1_TIPO IN " + FormatIn(cUxxxx,"/")
	Endif
	If !Empty(c1ixxxxxx)
		c1cxxx += " AND E1_ORIGEM NOT IN " + FINFormTp(c1ixxxxxx)
	Endif
	If ( cPaisLoc == "CHI" )
		c1cxxx += " AND E1_TIPO NOT IN ('RA ','NCC', 'NDC','NF ','FT ','LTC')"
	Endif
	If !Empty(MVPROVIS) .Or. !Empty(MVRECANT) .Or. !Empty(MV_CRNEG) .Or. !Empty(MVENVBCOR)
		c1cxxx += "   AND E1_TIPO NOT IN " + FormatIn(MVPROVIS+"/"+MVRECANT+"/"+MV_CRNEG+"/"+MVENVBCOR,"/")
	Endif

    // Requisitos de Entidades Bancarias
	If lJxxxxxxxxx
		If Empty( cAxxxxx )
			If cPaisLoc == "ARG" .and. !Empty( cDxxxxx )
				c1cxxx += " AND E1_POSTAL = '" + cDxxxxx + "'"
			EndIf
		Else
			c1cxxx += " AND E1_BCOCHQ = '" + cAxxxxx + "'"
			c1cxxx += " AND E1_AGECHQ = '" + cBxxxxx + "' "
		EndIf
	EndIf

	// Se o título foi criado pelo faturamento do PFS (E1_JURFAT estivir preenchido),
	// então só pode entrar no borderô caso for do tipo boleto (E1_BOLETO = '1')
	c1cxxx += Iif(l1ixxxxx .And. FindFunction("JurQWBorde"), JurQWBorde() , "" )

	//Não pode entrar em bordero, títulos associados a uma NFS OFF Balance ou movimentos de concialiação OFF Balance.
	c1cxxx += Iif(FindFunction("RskQWBorde"),RskQWBorde(),"")

	c1cxxx += "   AND E12xxxxxxx IN " + FormatIn(c21xxxxxx,"|")
	c1cxxx += "   AND D_E_L_E_T_ = ' ' "

	// Permite a inclusão de uma condicao adicional para a Query
	// Esta condicao obrigatoriamente devera ser tratada em um AND ()
	// para nao alterar as regras basicas da mesma.
	IF l1sxxxxxx
		c1txxxxxx := ExecBlock("FA060QRY",.F.,.F.,{ c1mxxxxx, c26xxxxxx, c1lxxxxx, c24xxxxxx, c1cxxxxxxx})
		IF ValType(c1txxxxxx) == "C"
			c1cxxx += " AND (" + c1txxxxxx + ")"
		ENDIF
	ENDIF

	c1cxxx += " ORDER BY "+ SqlOrder(SE1->(IndexKey()))

	IF l1hxxxxxx
		c1cxxx := ExecBlock("F060QRCP",.F.,.F.,{c1cxxx})
	Endif

	c1cxxx := ChangeQuery(c1cxxx)

	dbSelectArea("SE1")
	dbCloseArea()
	dbSelectArea("SA1")

	dbUseArea(.T., "TOPCONN", TCGenQry(,,c1cxxx), 'SE1', .F., .T.)

	For ni := 1 to Len(aAxxx)
		If aAxxx[ni,2] != 'C' .AND. aAxxx[ni,2] != "M"
			TCSetField('SE1', aAxxx[ni,1], aAxxx[ni,2],aAxxx[ni,3],aAxxx[ni,4])
		Endif
	Next
	SE1->(dbGoTop())
	While !Eof() .and. IIF(mv_par05 == 2 .OR. (mv_par05 == 1 .and. mv_par06 == mv_par07), ;
			DTOS(SE1->E1_EMISSAO) <= DTOS(d1pxxxxx) .and. SE1->E1_NUMBOR == Space(6),;
			.T.)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica acesso do usuário na filial em processamento ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( SE1->E1_FILIAL ) .And. aScan( a1cxxxxxx, SE1->E1_FILIAL ) == 0
			dbSkip()
			Loop
		EndIf

		// Nao mostra titulos de abatimentos, pois eles serao marcados automaticamente
		If (SE1->E1_TIPO $ MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM) .AND. !l13xxxxx
			dbSkip()
			Loop
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verificar a existˆncia do filtro qdo existir o ExecBlock("FA60FIL") ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! &(c9xxxxx)
			dbSkip()
			Loop
		Endif

		IF FN022SITCB(SE1->E1_SITUACA)[10] //A rotina de transferência não poderá transferir títulos em PDD
			dbSkip()
			Loop
		EndIf

		// Para o Brasil, apresenta somente os titulos cuja moeda e' a mesma do banco
		// selecionado para baixa.
		// Caso a moeda do banco estiver vazia ou caso o motivo de baixa nao movimente banco, considero apenas a moeda forte
		If FXMultSld()
			If MoedaBco(c1lxxxxx,c1mxxxxx,c26xxxxxx) > 1
				If cPaisLoc=="BRA" .AND. ;
					!FXVldBxBco(c1lxxxxx,c1mxxxxx,c26xxxxxx,SE1->E1_NATUREZ, SE1->E1_MOEDA,.F.)

					DbSkip()
					Loop

				Endif
			Endif
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar campos de TRB.                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SE1->E1_SALDO > 0
			If FN022SITCB(SE1->E1_SITUACA)[1] .Or. FN022SITCB(SE1->E1_SITUACA)[11]
				dbSelectArea("TRB")
				RecLock("TRB",.T.)
				For ni := 1 to SE1->(FCount())
					If TRB->(FieldName(nI)) == SE1->(FieldName(nI))
						If SE1->(ValType(FieldName(nI))) # "M"
							TRB->(FieldPut(nI,SE1->(FieldGet(ni))))
						EndIf
					EndIf
				Next
				TRB->RECSE1 	:= SE1->RECNO
				TRB->E1_OK  	:= Space(2)
				TRB->E1_NUMBOR	:= cIxxxxx

				// Template GEM
				If HasTemplate("LOT") .And. !Empty(SE1->E1_NCONTR)
					a4xx := ExecTemplate("CMDtPrc",.F.,.F.,{SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_VENCTO, SE1->E1_VENCTO})
					TRB->E1_VALOR += a4xx[2] + a4xx[3]
					If SE1->E1_VALOR == SE1->E1_SALDO
						TRB->E1_SALDO := TRB->E1_VALOR
					EndIf
				EndIf

				MsUnLock()
			EndIf
		EndIf
		dbSelectArea("SE1")
		dbSkip()
	EndDo

	dbSelectArea("SE1")
	dbCloseArea()
	ChKFile("SE1")
	dbSelectArea("SE1")
	dbSetOrder(12)


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a existencia de registros no TRB.                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TRB")
	dbGotop()
	lFxxxx := .T.
	If BOF() .And. EOF()
		Help(" ",1,"RECNO")
		Exit
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Disparar chamada do Browse de sele‡Æo ou markBrowse para TRB.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nJxxx := F3xxxxxxxx("TRB",nKxxxxx,d1nxxxxx,d1oxxxxx,c13xxxxxx,o1dxxxxxx,oExxxx,aQxxxxx,cIxxxxx,l13xxxxx,nExxxxx,lQxxxxxxx)
	If nJxxx == 2
		Exit
		lFxxxx := .T.
	ElseIf nJxxx == 0
		dbSelectArea("TRB")
		dbCloseArea()
		Ferase(c15xxxxxx+GetDBExtension())
		Ferase(c15xxxxxx+OrdBagExt())
		dbSelectArea("SE1")
		dbSetOrder(nExxxxx)
		lFxxxx := .F.
		Loop
	EndIf
	dbSelectArea("SE1")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso o nenhum titulo tenha sido selecionado, n„o gera bordero³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTxxxx = 0 .and. Abs(n1lxxxx) = 0		// Nenhum titulo Selecionado
		Help(" ",1,"FA060VALOR")
		Exit
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso o V0xxx de Abatimentos seja maior que de titulos, n„o gera bordero³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTxxxx < 0.01 .and. Abs(n1lxxxx) >= 0
		Help(" ",1,"FA060VLNEG")
		Exit
	EndIf

	If l1fxxxxxx
		Execblock("F060PROC",.F.,.F.,{c1lxxxxx,c1mxxxxx,c26xxxxxx,c13xxxxxx,d1nxxxxx,d1oxxxxx,nKxxxxx,n8xxxx,c14xxxxxx,d1hxxxx,d1pxxxxx,cRxxxx,c1ixxxx})
	Endif

	n1axxxxxx	:=	SA6->A6_RETENCA

	If c13xxxxxx $ "1H"
		n10xxxxx := nTxxxx - (n1lxxxx * SA6->A6_TXCOBSI)
	Else
		n10xxxxx := nTxxxx
	EndIf

	If nJxxx == 2
		dbSelectArea("TRB")
		dbCloseArea()
		Ferase(c15xxxxxx+GetDBExtension())
		Ferase(c15xxxxxx+OrdBagExt())
		dbSelectArea("SE1")
		dbSetOrder(nExxxxx)
		lFxxxx := .F.
		Loop
	ElseIf nJxxx == 1
		If n10xxxxx < 0 .Or. n10xxxxx > nTxxxx
    		Exit
    	EndIf

		nCxxx			:= 0
		n1xx		  	:= 0
		nGxxxxx			:= 0
		n4xxx			:= 0
		n5xxx			:= 0
		nZxxxxxxx 		:= 0
		nHxxxxx			:= 0
		n10xxxxxxx		:= 0
		n15xxxxxxx		:= 0
		n8xxxxxxxxxx	:= 0
		nFxxxxxxxxx		:= 0
		nGxxxxxxxxx		:= 0
		nHxxxxxxxxx		:= 0
		a1jxxxxxx		:= {}
		lBxxx			:= .F.
		l1rxxxxxx		:= .F.
		l29xxxxxx		:= .F.
		a12xxxxxx		:= {}
		o22xxxxxx       := Nil

		aJxxxx  := F9xxxxxxx( ) //Seleciona titulos com borderos gerados anteriormente com PCC acumulado.

		For nI := 1 to Len(aJxxxx)
			SE1->(DbGoto(aJxxxx[nI,1]) )
			n15xxxxxxx	+=	SE1->E1_VALOR	- aJxxxx[nI,6]
			aadd(a1jxxxxxx, {SE1->(Recno()),;     		// 1 - Recno do titulo a reter
									SE1->E1_CLIENTE,;  	// 2 - CLiente do titulo a reter
									SE1->E1_LOJA,;      // 3 - Loja do cliente a reter
									aJxxxx[nI,2]	,;	// 4 - P0x pendente
									aJxxxx[nI,3]	,; 	// 5 - C7xxxx pendente
									aJxxxx[nI,4]	,; 	// 6 - C0xx pendente
									SE1->E1_STATUS,;   	// 7
									SE1->E1_VALOR ,;	// 8
									SE1->E1_IRRF,;  	// 9 - Irrf
									SE1->E1_SALDO,;	  	// 10
									0,;					// 11
									'BO',;				// 12  (BO=bordero, RE=retido em outro, BX=baixado)
									SE1->E1_PORTADO,;	// 13 Portaro
									SE1->E1_AGEDEP,;  	// 14 Agedep
									SE1->E1_SITUACA,;	// 15 Situaca
									SE1->E1_CONTRAT,; 	// 16 Contrata
									SE1->E1_NUMBOR,;	// 17 Numbor
									SE1->E1_CONTA,;		// 18 Conta
									"",;				// 19 Prefixo Origem
									"",;				// 20 Numero Origem
									"",;				// 21 Parcela Origem
									"",;				// 22 Tipo Origem
									"",;				// 23 Cf Origem
									"",;				// 24 Loja Origem
									"",;				// 25 ID Retencao P0x
									"",;				// 26 ID Retencao COF
									""})				// 27 ID Retencao CSL
		Next

		dbSelectArea( "SE5" )
		dbGoto(0)
		dbSelectArea("TRB")
		dbGoTop()

		cJxxxxx := f1xxxxxx(c13xxxxxx)
		lSxxxxx := VerPadrao(cJxxxxx)

		//Se caucionada não contabiliza
		If AllTrim(c13xxxxxx) == "3"
			l1axxxxxxx := MV_PAR03 == 1
		EndIf

		l18xxxxxxx := FindFunction("F060VldCtb") .And. F060VldCtb()

		//Se existe contabilização offline
		If l18xxxxxxx
			l1axxxxxxx := .T.  // Idependente do parametro sempre gera a movimentação basedo do MV_PAR14
			If MV_PAR14 == 2 //Se Online igual a NÃO ou LP inexistente
				l19xxxxxxx := .T.
			EndIf
		ElseIf MV_PAR03 == 2 //Se contabiliza igual a NÃO e LP existente
			l19xxxxxxx := .T.
		EndIf

        If _l6xxxxx  // Boleto API, tranforma o lógico para character
            c1fxxxx := If (lBolApi , 'S', 'N')
        EndIf

		BEGIN TRANSACTION
			While !(TRB->(Eof()))
				dbSelectArea("SE1")
				dbGoto(TRB->RECSE1)

				IF TRB->E1_OK == c4xxxx .and. (!SE1->E1_TIPO $ MVABATIM .or. l13xxxxx)

					SA1->(dbSetOrder(1))
					SA1->(MsSeek(xfilial("SA1") + SE1->(E1_CLIENTE+E1_LOJA)))
					nRegSA1 := SA1->(Recno())
					SED->(dbSetOrder(1))
					SED->(MsSeek(xfilial("SED") + SE1->E1_NATUREZ))
					nRegSED := SED->(Recno())
					l1cxxxx := .F.
					c25xxxxxx := ""

					If _lUxxxxxxxx .And. TitTemPIX()
						cNxxxx     := SE1->E1_FILIAL+"|"+SE1->E1_PREFIXO+"|"+SE1->E1_NUM+"|"+SE1->E1_PARCELA+"|"+SE1->E1_TIPO+"|"+SE1->E1_CLIENTE+"|"+SE1->E1_LOJA
						cOxxxx     := FinBuscaFK7(cNxxxx,"SE1")
						c1bxxxxxxx := PixStatus(SE1->E1_FILIAL ,cOxxxx)

						If !(c1bxxxxxxx $ '1|7')
							l1cxxxx := .T. // Impostos já gerados na transmissão PIX não devem ser gerados novamente no bordero
						EndIf
					EndIf

					aSize (a19xxxx, 0)
					a19xxxx := {}

					If __l3xxxxx //Motor de retenções
						n1bxxxx := xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,1,dDatabase,3,nQxxxxxx)
						n1bxxxx := n1bxxxx - (nZxxxxxxx)

						//Verifica as configurações de impostos pelo motor de retenção
						FJxxxxxxxx( SE1->E1_NATUREZ, SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_FILORIG, n1bxxxx, dDataBase, SE1->E1_TIPO )

						aSize( __a2xxxx, 0) // Limpo o array de calculo pois apenas preciso saber os impostos a serem calculados.

						__a2xxxx   := {}
						l18xxxxx   := ( __l0xxxx .And. __lDxxxxxx ) .Or. ( !__l0xxxx .And. l18xxxxx )
						l13xxxxxxx := ( __l1xxxx .And. __lExxxxxx )
					EndIf

					// Verifica se é IRPF pela Baixa para guardar os títulos que devem ter retenção //A1_FILIAL+A1_COD+A1_LOJA
					If !__l1xxxx
						l13xxxxxxx := SA1->A1_IRBAX == "1" .And. !(SA1->A1_ENTID $ "00_02_10") .And. ;
									IIf( cPaisLoc != "TRI", (SA1->A1_PESSOA == "J" .and. SED->ED_CALCIRF = "S"), .F.)
					EndIf

					nC++

					//Verifica qual o Lanc Padrao que sera utilizado
					If l1axxxxxxx .And. !lBxxx .And. !l19xxxxxxx .And. lSxxxxx
						lBxxx := .T.
						//Inicializa Lancamento Contabil
						nLxxxxx := HeadProva(c2xxx, "F0xxxxx" /*cPrograma*/, Substr( cUsuario, 7, 6 ), @cTxxxxxx)
					EndIf

					cYxxxxxx := SE1->E1_SITUACA
					cVxxxxxx := SE1->E1_PORTADO
					cBxxxx   := SE1->E1_AGEDEP
					cWxxxxxx := SE1->E1_CONTA

					If cPaisLoc <> "BRA"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Calculo para o tempo de Clearing, o tempo de Clearing esta³
						//³sendo calculado somente com dias uteis corridos.          ³
						//³Se o Tempo for de mais de uma semana, coloco uma data de  ³
						//³aqui a dez anos assim tem que ser acreditado manualmente. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If SE1->E1_VENCREA <= dDataBase
							d9xxx:=dDataBase
						Else
							d9xxx:=SE1->E1_VENCREA
						EndIf

						n3xx:=Ascan(aRxxxxx,c16xxxxxx)

						n7xxx:=If( n3xx <= 5,n3xx,3650)
						If n7xxx == 3650
							d9xxx	+=	3650
							n7xxx	:=	0
						Endif
					Else
						d9xxx	:=	SE1->E1_VENCREA
						n7xxx	:=	n1axxxxxx
					Endif

					//Se considera retencao bancaria, atualiza vencimento com a retencao
					If n7xxx > 0 .And. c13xxxxxx $ "134H"
						While n7xxx > 0
							d9xxx++
							If Ascan(a1bxxxxxx,Dtos(d9xxx)) == 0 .And. Dow(d9xxx) <> 1 .And. Dow(d9xxx) <> 7
							n7xxx--
							EndIf
						EndDo
						RecLock("SE1")
						If cPaisLoc == "BRA"
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Atualiza data vencto real c/reten‡„o Banc ria³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							// Se considera retencao bancaria
							If mv_par10 == 1
								SE1->E1_VENCREA := d9xxx
								// Atualiza tambem os registros agregados
								FDxxxxxxxxx()
							Endif
						Else
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Atualiza data em que o cheque serah creditado³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							SE1->E1_DTACRED:= d9xxx
						Endif
					Endif
					MsUnlock()

					RecLock("SEA",.T.)
					SEA->EA_FILIAL  := xFilial()
					SEA->EA_NUMBOR  := cIxxxxx
					SEA->EA_DATABOR := dDataBase
					SEA->EA_PORTADO := c1lxxxxx
					SEA->EA_AGEDEP  := c1mxxxxx
					SEA->EA_NUMCON  := c26xxxxxx
					SEA->EA_NUM 	:= SE1->E1_NUM
					SEA->EA_PARCELA := SE1->E1_PARCELA
					SEA->EA_PREFIXO := SE1->E1_PREFIXO
					SEA->EA_TIPO	:= SE1->E1_TIPO
					SEA->EA_CART	:= "R"
					SEA->EA_SITUACA := c13xxxxxx
					SEA->EA_SITUANT := cYxxxxxx
					SEA->EA_FILORIG := SE1->E1_FILORIG
					SEA->EA_PORTANT := cVxxxxxx
					SEA->EA_AGEANT  := cBxxxx
					SEA->EA_CONTANT := cWxxxxxx
					SEA->EA_ORIGEM := "F0xxxxx"
					
					If _l6xxxxx 
                        SEA->EA_BORAPI  := c1fxxxx
                    EndIf

					SEA->EA_SUBCTA  := c1cxxxxxxx
                    SEA->EA_ESPECIE := c24xxxxxx

					If l1gxxxxxx
						ExecBlock("F060SEA2",.f.,.f.)
					Endif

					MsUnlock()
					FKCOMMIT()

					a8xx := {}
					aadd(a8xx, { STR0114,'','','',STR0115 +  Alltrim(SEA->EA_NUMBOR) })

					//chamada da Função que cria o Histórico de Cobrança
					FinaCONC(a8xx)

					RecLock("SE1",.F.)
					SE1->E1_PORTADO := c1lxxxxx
					SE1->E1_AGEDEP  := c1mxxxxx
					SE1->E1_SITUACA := c13xxxxxx
					SE1->E1_CONTRAT := c14xxxxxx
					SE1->E1_NUMBOR  := cIxxxxx
					SE1->E1_DATABOR := dDataBase
					SE1->E1_MOVIMEN := dDataBase
					SE1->E1_CONTA	:= c26xxxxxx

					If l18xxxxxxx
						//[01] = FWI_LA ('S' ou 'N')
						//[02] = FWI_LANPAD (Lançamento Padrão utilizado)
						//[03] = FWI_VALOR (V0xxx da Movimentação)
						//[04] = FWI_DESCON (Desconto da Movimentação)
						//[05] = FWI_IOF (V0xxx do I1x)
						//[06] = FWI_SITUAC (Carteira Atual)
						//[07] = FWI_SITANT (Carteira Anterior)
						//[08] = FWI_BCOANT (Portador Anterior)
						//[09] = FWI_AGEANT (Agência Anterior)
						//[10] = FWI_CONANT (Número da Conta Anterior)
						//[11] = FWI_CONTRA (Contrato)
						//[12] = FWI_IDMOV (Id da Movimentação na FK5)
						//[13] = FWI_NUMBOR (Número do Borderô)
						FinAGrvFWI({IIf(!l19xxxxxxx .And. lSxxxxx, "S", "N"), cJxxxxx, SE1->E1_SALDO, 0, 0,;
							c13xxxxxx, cYxxxxxx, cVxxxxxx, cBxxxx, cWxxxxxx, c14xxxxxx, "", cIxxxxx})
					EndIf

					//DDA - Debito Direto Autorizado
					If SE1->E1_OCORREN $ "53/52"
						Reclock("SE1")
						SE1->E1_OCORREN := "01"
						MsUnlock()
					Endif

					MsUnlock()
					FKCOMMIT()

					dbSelectArea("SA1")
					dbGoTo(nRegSA1)

					//Somente gerar IRRF e PCC na baixa para pessoa juridica.
					lKxxxx    := SA1->A1_PESSOA == "J"
					n19xxxxxx += SE1->E1_SALDO
					nDxxxx    := SE1->E1_SALDO

					//PCC e IRRF
					If lKxxxx .AND. !l1cxxxx
						a10xxxxxx	:= Array(7)
						a11xxxxxx	:= Array(7)
						a1gxxxxx	:= {}

						dVxxxx		:= CriaVar("E1_BAIXA")
						nQxxxxxx 	:= If(SE1->E1_MOEDA > 1, If(SE1->E1_TXMOEDA > 0, SE1->E1_TXMOEDA,RecMoeda(dVxxxx,SE1->E1_MOEDA)),0)
						nZxxxxxxx	:= 0
						nWxxxxx		:= 0
						nYxxxxx		:= 0
						n1dxxxxx	:= 0
						aGxxxx		:= {}
						aYxxxxxxx	:= {}

						If (SE1->E1_VALOR > SE1->E1_SALDO) .And. Empty(SE1->E1_TIPOLIQ)	//Verificar valores de baixas existentes no registro.

							l1cxxxxx :=	lSxxxxxx //Procura pelas baixas deste titulo
							aGxxxx   := Sel070Baixa( "VL /V2 /RA /CP /" + MV_CRNEG, SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO,;
													@n1bxxxxx, @l14xxxxxxx, SE1->E1_CLIENTE, SE1->E1_LOJA, @n1pxxxxxx, , @lHxxxx, @lIxxxx ,@l1qxxxxxx, @l1cxxxxx)

							For nI := 1 to Len(aYxxxxxxx)
								nZxxxxxxx += aYxxxxxxx[nI][8]

								If l18xxxxx .And. lSxxxxxx
									nZxxxxxxx += aYxxxxxxx[nI][18]+aYxxxxxxx[nI][19]+aYxxxxxxx[nI][20]+aYxxxxxxx[nI][30]// somar impostos PCC
								Endif

								nWxxxxx	 += aYxxxxxxx[nI][18]
								nYxxxxx	 += aYxxxxxxx[nI][19]
								n1dxxxxx += aYxxxxxxx[nI][20]
							Next

							nZxxxxxxx += n1bxxxxx

							If SE1->E1_SDDECRE <> SE1->E1_DECRESC //Soma V0xxx de decrescimo em baixas parciais, para evitar diferencas entre V0xxx original e V0xxx recebido
								nZxxxxxxx += ( SE1->E1_DECRESC - SE1->E1_SDDECRE )
							EndIf
						Else
							nZxxxxxxx 	:= SE1->E1_VALOR-SE1->E1_SALDO
						Endif

						If "RA" $ SE1->E1_TIPO
							nZxxxxxxx 	:= SE1->E1_VALOR-SE1->E1_SALDO
						Endif

						If SE1->E1_MOEDA > 1
							nHxxxxx		:= xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,1,dDatabase,3,nQxxxxxx)
							nHxxxxx		:= nHxxxxx - (nZxxxxxxx)
							n10xxxxxxx	:= nHxxxxx
						Else
							If l18xxxxx
								nHxxxxx := SE1->E1_VALOR - (nZxxxxxxx)
								n10xxxxxxx	:= 	nHxxxxx
							Endif
						EndIf

						If	l13xxxxxxx .And. (SE1->E1_IRRF > 0  .OR. (SED->ED_CALCIRF == 'S' .AND. (SED->ED_RECIRRF == '3' .AND. SA1->A1_RECIRRF = '2').OR. SED->ED_RECIRRF == '3' ) )  //Calculando IR caso esteja na baixa e o titulo retenha IR.
							nMxxxx    := SE1->( Recno() )
							nHxxxxx   := SE1->E1_VALOR - (nZxxxxxxx)
							n2ixxxxxx := n2dxxxxxx := SE1->E1_BASEIRF
							If !Empty(SED->ED_CODRET)
								c25xxxxxx := SED->ED_CODRET
							EndIf

							If !__l1xxxx
								n5xxx	:= FCaIrBxCR(nHxxxxx,nMxxxx,,,,dDataBase)
							EndIf
						Endif

						If l18xxxxx .And. (SE1->E1_PIS + SE1->E1_COFINS + SE1->E1_CSLL) > 0 //Calculando PCC caso esteja na baixa e o titulo retenha PCC.
							cFilAnt := SEA->EA_FILORIG
							nHxxxxx	:= n10xxxxxxx
							a1mxxxx := {}

							//Busca impostos retidos nas baixas parciais.
							If nZxxxxxxx > 0 .And. !__l0xxxx .And. !SE1->E1_TIPO $ MVRECANT+"|"+MV_CRNEG+"|"+MVABATIM
								a1mxxxx := FHxxxxxxxx(SE1->E1_FILORIG, SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, @o22xxxxxx)
							EndIf

							If Len(a1jxxxxxx) > 0  .And. !l1rxxxxxx //Titulo retido em outro.
								For nI := 1 to Len(a1jxxxxxx)
									nHxxxxx	+= 	Iif(a1jxxxxxx[nI,12] == 'AC',a1jxxxxxx[nI,8],0)
									If a1jxxxxxx[nI,12]='AC'
										n10xxxxxxx	:= nHxxxxx
									EndIf
									nCxxx   +=	Iif(a1jxxxxxx[nI,12] == 'AC',a1jxxxxxx[nI,8],0)
									If nHxxxxx > n1kxxxxxx
										If a1jxxxxxx[nI,12]<>'BX'
											a1jxxxxxx[nI,19]	:=	SE1->E1_PREFIXO
											a1jxxxxxx[nI,20]	:=	SE1->E1_NUM
											a1jxxxxxx[nI,21]	:=	SE1->E1_PARCELA
											a1jxxxxxx[nI,22]	:=	SE1->E1_TIPO
											a1jxxxxxx[nI,23]	:=	SE1->E1_CLIENTE
											a1jxxxxxx[nI,24]	:=	SE1->E1_LOJA
										Endif
									EndIf
									If a1jxxxxxx[nI,12]='AC'
										a1jxxxxxx[nI,11]	:= 'S'
									Endif
								Next

								If !__l0xxxx .And. nHxxxxx > n1kxxxxxx
									n1xx	:= nGxxxxx	:=	n4xxx	:=	0
								EndIf
							Endif

							nHxxxxx	:= nHxxxxx + n15xxxxxxx
							n17xxxx := nHxxxxx

							//Reestruturacao SE5
							//Base de calculo do PCC para o titulo em questão
							n2exxxxxx := SE1->E1_BASEPIS

							If l18xxxxx .And. !__l0xxxx
								If dDataBase < d8xxxxxx
									f070TotMes(dVxxxx,.T.,,,,nQxxxxxx)
								Else
									If SE1->E1_TIPO # MVRECANT
										aPcc	:= newMinPcc(dDataBase,n2exxxxxx,SE1->E1_NATUREZ,"R",SE1->E1_CLIENTE+SE1->E1_LOJA)
										n1xx	:= aPcc[2]
										nGxxxxx	:= aPcc[3]
										n4xxx	:= aPcc[4]

										If len(aPCC) > 4
											a1gxxxxx := aPCC[5]
										Endif

									Endif
								EndIF
							EndIf

							cFilAnt := SEA->EA_FILORIG
							nNxxxxx	:= SE1->(Recno())
							nVxxxxx	:= SE1->(IndexOrd())
							nMxxxxx	:= SE5->(Recno())
							nUxxxxx	:= SE5->(IndexOrd())
							lZxxxxx	:= .T.

							If l18xxxxx .and. dDataBase < d8xxxxxx
								//Reestruturacao SE5
								//V0xxx calculado do PCC para o titulo em questão (Valores vem da F070TOTMES())
								n1rxxxxx	:= nWxxxx
								n1sxxxxx	:= n2jxxxxxx
								n1txxxxx	:= n1nxxxx
							Endif

							If ValType(a1mxxxx) <> "U" .And. !__l0xxxx .And. ValType(a11xxxxxx[2]) <> "U"
								If Len(a1mxxxx) > 0 .And. (a1mxxxx[1,1]+a1mxxxx[1,2]+a1mxxxx[1,3] <> a11xxxxxx[2]+a11xxxxxx[3]+a11xxxxxx[4] )
									lZxxxxx	:=	.F.
								Endif
							Endif

							If ValType(a11xxxxxx[2]) <> "U"
								If (a11xxxxxx[2]+a11xxxxxx[3]+a11xxxxxx[4]) > 0  .And. lZxxxxx
									//Baixas realizadas anteriromente com titulos com os impostos acumulados e que nao foram incluidos ainda neste bordero.
									c9xxxxxxxxxx	:=	SE1->E1_PREFIXO
									c19xxxxx		:=	SE1->E1_NUM
									c1mxxxxxx		:=	SE1->E1_PARCELA
									c1nxxxxxx		:=	SE1->E1_TIPO
									c1axxxxx		:=	SE1->E1_CLIENTE
									c1oxxxxxx		:=	SE1->E1_LOJA

									SE5->(Dbsetorder(7))   //E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ
									SE1->(Dbsetorder(1))  //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

									For nI := 1 to Len(a11xxxxxx[6]) //Titulos com PCC acumulados quando realizei a baixa.

										//mantido pois o modelo ira atualizar os impostos dos titulos
										// relacionados no momento da baixa e este bloco sera excluido

										SE5->(DbGoto(a11xxxxxx[6,nI]) )
										// Alterar os dados da SE5
										Reclock("SE5",.F.)   //Alterando baixa de pendente de retencao para retido em outro titulo.
										If SE5->E5_PRETPIS = "1"
											SE5->E5_PRETPIS	:= "2"
										Endif
										If SE5->E5_PRETCOF = "1"
											SE5->E5_PRETCOF	:= "2"
										Endif
										If SE5->E5_PRETCSL = "1"
											SE5->E5_PRETCSL	:= "2"
										Endif

										SE5->E5_HISTOR 	:=	STR0160

										MsUnlock()

										If SE1->(dbSeek(xFilial("SE1")+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO))
											aadd(a1jxxxxxx,{SE1->(Recno()),;        	// 1
															SE1->E1_CLIENTE,;		  	// 2
															SE1->E1_LOJA,;       		// 3
															SE5->E5_VRETPIS,;			// 4
															SE5->E5_VRETCOF,;			// 5
															SE5->E5_VRETCSL,;			// 6
															SE1->E1_STATUS,;			// 7
															SE5->E5_VALOR,;				// 8
															SE5->E5_VRETIRF,;			// 9
															SE1->E1_SALDO,;				// 10
															0,;							// 11
															'BX',;						// 12  (BO=bordero, RE=retido em outro, BX=baixado)
															c1lxxxxx,;					// 13 Portaro
															c1mxxxxx,;					// 14 Agedep
															c13xxxxxx,;					// 15 Situaca
															c14xxxxxx,;					// 16 Contrata
															cIxxxxx,;					// 17 Numbor
															c26xxxxxx,;					// 18 Conta
															c9xxxxxxxxxx,;				// 19 Prefixo Origem
															c19xxxxx,;					// 20 Numero Origem
															c1mxxxxxx,;					// 21 Parcela Origem
															c1nxxxxxx,;					// 22 Tipo Origem
															c1axxxxx,;					// 23 Cf Origem
															"",;						// 24 Loja Origem
															"",;						// 25 ID Retencao P0x
															"",;						// 26 ID Retencao COF
															""})						// 27 ID Retencao CSL
										Endif
									Next
								Endif
							Endif

							SE1->(Dbsetorder(nVxxxxx))
							SE1->(Dbgoto(nNxxxxx))
							SE5->(Dbsetorder(nUxxxxx))
							SE5->(Dbgoto(nMxxxxx))
						Endif

						If	((l13xxxxxxx .Or. l18xxxxx) .And. ( ((SE1->E1_PIS + SE1->E1_COFINS + SE1->E1_CSLL) > 0 .And. !__l0xxxx).Or. (SE1->E1_IRRF > 0 .OR. n5xxx > 0) .And. !__l1xxxx))

							If Len(a1mxxxx)> 0
								n1xx	-=	a1mxxxx[1,1]
								nGxxxxx	-=	a1mxxxx[1,2]
								n4xxx	-=	a1mxxxx[1,3]
								// Alterando campos PRETS dos registros de pcc que foram excluidos e estao acumulados.
								FCxxxxxxx(SE1->E1_FILIAL,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA)
							Endif

							nFxxxxxxxxx		:=	n1xx
							nGxxxxxxxxx		:=	nGxxxxx
							nHxxxxxxxxx		:=	n4xxx
							n8xxxxxxxxxx	:= 	n5xxx

							If !__l0xxxx .And. nHxxxxx <= n1kxxxxxx .And. ValType(a11xxxxxx[1]) <> "U"
								If ((a11xxxxxx[1] > 0) .or. (n17xxxx > n1kxxxxxx)) .And. (n1xx+nGxxxxx+n4xxx) > 0 //Titulo com V0xxx minimo de retencao mas PCC foi gerado em titulo anterior entao devo reter os impostos.
									l1gxxxxxxx	:= .T.
								Endif
							Endif

							If !__l0xxxx .or. !__l1xxxx
								A040DupRec("F0xxxxx",,,,,,,,,,,,,,,,Iif(cPaisLoc == "BRA",SE1->E1_CODIRRF,""),,__l0xxxx,__l1xxxx,)
							EndIf

							Reclock("SE1",.F.)

							If (l13xxxxxxx .And. n5xxx > 0 .And. !__l1xxxx .And. SA1->A1_RECIRRF == "1")
								SE1->E1_SALDO -= n5xxx
							EndIf

							If (l18xxxxx .And. (nHxxxxx > n1kxxxxxx .Or. l1gxxxxxxx) .And. !__l0xxxx)
								SE1->E1_SALDO -= (n1xx+nGxxxxx+n4xxx)
							EndIf

							SE1->E1_VALLIQ	:= SE1->E1_VALLIQ + Iif( (l13xxxxxxx .And. n5xxx>0 .And. !__l1xxxx) , n5xxx, 0) + Iif(l18xxxxx .And. (nHxxxxx > n1kxxxxxx .Or. l1gxxxxxxx) .And. !__l0xxxx, (n1xx+nGxxxxx+n4xxx),0 )
							SE1->E1_SITUACA	:=	c13xxxxxx

							MsUnlock()

							//Dados da tabela auxiliar com o código do título a pagar
							c1vxxxxxx := xFilial("SE1") + "|" +  SE1->E1_PREFIXO + "|" + SE1->E1_NUM    + "|" + SE1->E1_PARCELA + "|" + ;
																SE1->E1_TIPO    + "|" + SE1->E1_CLIENTE+ "|" + SE1->E1_LOJA
							c1wxxxxxx := FINGRVFK7( "SE1", c1vxxxxxx )

							SA1->(dbGoTo(nRegSA1))

							//-------------------------------------------------
							// IRRF
							//-------------------------------------------------
							If n1uxxxxx > 0 .And. l13xxxxxxx .And. !__l1xxxx
								a1yxxxxxx := {}
								aadd(a1yxxxxxx,{"IRF", n1uxxxxx,&(SuperGetMV("MV_IRF")),"", n5xxx    , n2ixxxxxx, n2dxxxxxx,"",SA1->A1_COD,SA1->A1_LOJA,SA1->A1_CGC})

								If n5xxx > 0

									c11xxxxxxx 	:= FaNxtSeqBx("SE1")  // Sequencia da baixa do adiantamento + 1
									nVxxxxxxx 	:= Max( MoedaBco(c1lxxxxx,c1mxxxxx,c26xxxxxx), 1)
									dVxxxx		:= CriaVar("E1_BAIXA")
									nQxxxxxx 	:= If(SE1->E1_MOEDA > 1, If(SE1->E1_TXMOEDA > 0, SE1->E1_TXMOEDA,RecMoeda(dVxxxx,SE1->E1_MOEDA)),0)
									n1axxxx		:= 0
									n1axxxx		:= aScan(a19xxxx,{|x| x[8] == "IRF"})
									//Define os campos que não existem nas FKs e que serão gravados apenas na E5, para que a gravação da E5 continue igual
									If !Empty(c1uxxxxxx)
										c1uxxxxxx += "|"
									Endif
									c1uxxxxxx := "{"
									c1uxxxxxx += "{'E5_DTDIGIT', dDataBase}"
									c1uxxxxxx += ",{'E5_PREFIXO', SE1->E1_PREFIXO}"
									c1uxxxxxx += ",{'E5_NUMERO', SE1->E1_NUM}"
									c1uxxxxxx += ",{'E5_PARCELA', SE1->E1_PARCELA}"
									c1uxxxxxx += ",{'E5_CLIFOR', SE1->E1_CLIENTE}"
									c1uxxxxxx += ",{'E5_CLIENTE', SE1->E1_CLIENTE}"
									c1uxxxxxx += ",{'E5_BENEF',SE1->E1_NOMCLI}"
									c1uxxxxxx += ",{'E5_LOJA', SE1->E1_LOJA}"
									c1uxxxxxx += ",{'E5_TIPO', SE1->E1_TIPO}"
									c1uxxxxxx += ",{'E5_DTDISPO', dDatabase}"
									c1uxxxxxx += ",{'E5_VRETIRF', Val('"+cValToChar(n5xxx)+"')}"
									c1uxxxxxx += ",{'E5_PRETIRF', '4'}"
									c1uxxxxxx += "}"

									o1fxxxxx := FWLoadModel("FINM010") //Model de baixas de titulo a Receber
									o1fxxxxx:SetOperation( MODEL_OPERATION_INSERT ) //Inclusao
									o1fxxxxx:Activate()
									o1fxxxxx:SetValue( "MASTER", "E5_GRV", .T. ) //Informa se vai gravar SE5 ou não
									o1fxxxxx:SetValue( "MASTER", "E5_CAMPOS", c1uxxxxxx ) //Informa os campos da SE5 que serão gravados indepentes de FK5
									o1fxxxxx:SetValue( "MASTER", "HISTMOV", "F0xxxxx-Ger.IRF-Bordero") //Informa os campos da SE5 que serão gravados indepentes de FK5
									o1fxxxxx:SetValue( "MASTER", "NOVOPROC", .T. ) //Informa que a inclusão será feita com um novo número de processo

									//Dados do Processo - Define a chave da FK5 no IDORIG
									o13xxxx := o1fxxxxx:GetModel("FKADETAIL")

									If !o13xxxx:IsEmpty()
										o13xxxx:AddLine()
									Endif

									cIdFK1 := FWUUIDV4()

									o13xxxx:SetValue( "FKA_IDORIG", cIdFK1 )
									o13xxxx:SetValue( "FKA_TABORI", "FK1" )

									o12xxxx := o1fxxxxx:GetModel("FK1DETAIL")
									o14xxxx := o1fxxxxx:GetModel("FK3DETAIL")
									o15xxxx := o1fxxxxx:GetModel("FK4DETAIL")

									//Dados da baixa a pagar
									o12xxxx:SetValue( "FK1_IDDOC" , c1wxxxxxx )
									o12xxxx:SetValue( "FK1_IDFK1" , cIdFK1 )
									o12xxxx:SetValue( "FK1_DATA"  , dDatabase )
									o12xxxx:SetValue( "FK1_NATURE", SE1->E1_NATUREZ )
									o12xxxx:SetValue( "FK1_RECPAG", "R" )
									o12xxxx:SetValue( "FK1_TPDOC" , "BA")
									o12xxxx:SetValue( "FK1_MOTBX" , "IRF")
									o12xxxx:SetValue( "FK1_ORIGEM", FunName() )
									o12xxxx:SetValue( "FK1_SEQ"   , c11xxxxxxx )
									o12xxxx:SetValue( "FK1_CCUSTO", SE1->E1_CCUSTO)
									o12xxxx:SetValue( "FK1_DOC"   , cIxxxxx )
									o12xxxx:SetValue( "FK1_VALOR" , n5xxx)
									o12xxxx:SetValue( "FK1_VLMOE2", n5xxx)
									o12xxxx:SetValue( "FK1_MOEDA" , StrZero(nVxxxxxxx,2))
									o12xxxx:SetValue( "FK1_TXMOED", nQxxxxxx)
									o12xxxx:SetValue( "FK1_FILORI", SE1->E1_FILORIG)
									o12xxxx:SetValue( "FK1_HISTOR", "F0xxxxx-Ger.IRF-Bordero")

									If !o14xxxx:IsEmpty()
										//Inclui a quantidade de linhas necessárias
										o14xxxx:AddLine()
										//Vai para linha criada
										o14xxxx:GoLine( o14xxxx:Length() )
									Endif

									c1ixxx:= FINFKSID('FK3', 'FK3_IDFK3')
									cIdFK4:= FINFKSID('FK4', 'FK4_IDFK4')
									a1yxxxxxx[1,4] := cIdFK4

									o14xxxx:SetValue( "FK3_IDFK3" , c1ixxx )
									o14xxxx:SetValue( "FK3_DATA"  , SE1->E1_EMISSAO )
									o14xxxx:SetValue( "FK3_ORIGEM", FunName() )
									o14xxxx:SetValue( "FK3_IMPOS" , "IRF" )
									o14xxxx:SetValue( "FK3_RECPAG", "R" )
									o14xxxx:SetValue( "FK3_MOEDA" , "01" )
									o14xxxx:SetValue( "FK3_VALOR" , n1uxxxxx )
									o14xxxx:SetValue( "FK3_NATURE", a1yxxxxxx[1][3] )
									o14xxxx:SetValue( "FK3_FILORI", SE1->E1_FILORIG )
									o14xxxx:SetValue( "FK3_BASIMP", n2ixxxxxx )
									o14xxxx:SetValue( "FK3_IDORIG", cIdFK1 )
									o14xxxx:SetValue( "FK3_TABORI", "FK1")
									o14xxxx:SetValue( "FK3_IDRET" , cIdFK4)

									If __l3xxxxx
										o14xxxx:SetValue( "FK3_CODFKM", "" )
										o14xxxx:SetValue( "FK3_CLIFOR", SA1->A1_COD )
										o14xxxx:SetValue( "FK3_LOJA"  , SA1->A1_LOJA )
										o14xxxx:SetValue( "FK3_CGC"   , SA1->A1_CGC )
										o14xxxx:SetValue( "FK3_RAICGC", Substr(SA1->A1_CGC, 1, 8) )
									Endif

									If !o15xxxx:IsEmpty()
										//Inclui a quantidade de linhas necessárias
										o15xxxx:AddLine()
										//Vai para linha criada
										o15xxxx:GoLine( o15xxxx:Length() )
									Endif

									o15xxxx:SetValue( "FK4_IDFK4" , cIdFK4)
									o15xxxx:SetValue( "FK4_DATA"  , dDataBase )
									o15xxxx:SetValue( "FK4_ORIGEM", FunName() )
									o15xxxx:SetValue( "FK4_IMPOS" , "IRF" )
									o15xxxx:SetValue( "FK4_RECPAG", "R" )
									o15xxxx:SetValue( "FK4_MOEDA" , "01" )
									o15xxxx:SetValue( "FK4_VALOR" , n5xxx )
									o15xxxx:SetValue( "FK4_NATURE", a1yxxxxxx[1][3] )
									o15xxxx:SetValue( "FK4_FILORI", SE1->E1_FILORIG )
									o15xxxx:SetValue( "FK4_BASIMP", n2dxxxxxx ) // V0xxx a receber

									If __l3xxxxx
										o15xxxx:SetValue( "FK4_CODFKM", "" )
										o15xxxx:SetValue( "FK4_CLIFOR", SA1->A1_COD )
										o15xxxx:SetValue( "FK4_LOJA"  , SA1->A1_LOJA )
										o15xxxx:SetValue( "FK4_CGC"   , SA1->A1_CGC )
										o15xxxx:SetValue( "FK4_RAICGC", Substr(SA1->A1_CGC, 1, 8) )
									Endif

									//Gravo o relacionamento de retenção dos títulos que tiveram impostos retidos na baixa atual
									FinFk3BCR(a1gxxxxx, a1yxxxxxx)

									If o1fxxxxx:VldData()
										o1fxxxxx:CommitData()
										SE5->(dbGoto(o1fxxxxx:GetValue( "MASTER", "E5_RECNO" )))
									Else
										l7xx := .F.
										cLog := cValToChar(o1fxxxxx:GetErrorMessage()[4]) + ' - '
										cLog += cValToChar(o1fxxxxx:GetErrorMessage()[5]) + ' - '
										cLog += cValToChar(o1fxxxxx:GetErrorMessage()[6])
										Help( ,,"F061IRFBOR",,cLog, 1, 0 )
									Endif
									o1fxxxxx:DeActivate()
									o1fxxxxx:Destroy()
									o1fxxxxx := Nil

									If !l7xx
										DisarmTransaction()
										Break
									Endif

								Else
									//NÃO Houve retencao de IRRF neste titulo
									//E o mesmo pertence ao bordero em processamento
									If !Empty(SE1->E1_NUMBOR)
										FDxxxxxxx(1,"FK7",c1wxxxxxx,a1yxxxxxx,cIxxxxx,,c25xxxxxx)
									Endif
								Endif
							EndIf

							//-------------------------------------------------
							// PCC
							//-------------------------------------------------
							If (n17xxxx > n1kxxxxxx  .Or. l1gxxxxxxx) .And. (SE1->E1_PIS + SE1->E1_COFINS + SE1->E1_CSLL) > 0 .And. !__l0xxxx

								a1yxxxxxx := {}
								aadd(a1yxxxxxx,{"P0x", n1rxxxxx ,SuperGetMV("MV_PISNAT") ,"" ,n1xx    ,n2fxxxxxx ,n2axxxxxx,"",SA1->A1_COD ,SA1->A1_LOJA ,SA1->A1_CGC})
								aadd(a1yxxxxxx,{"COF", n1sxxxxx ,SuperGetMV("MV_COFINS")   ,"" ,nGxxxxx ,n2gxxxxxx ,n2bxxxxxx,"",SA1->A1_COD ,SA1->A1_LOJA ,SA1->A1_CGC})
								aadd(a1yxxxxxx,{"CSL", n1txxxxx ,SuperGetMV("MV_CSLL")   ,"" ,n4xxx   ,n2hxxxxxx ,n2cxxxxxx,"",SA1->A1_COD ,SA1->A1_LOJA ,SA1->A1_CGC})

								//HOUVE RETENÇÃO
								If (n1xx + nGxxxxx + n4xxx) > 0.00

									c11xxxxxxx 	:= FaNxtSeqBx("SE1")  // Sequencia da baixa do adiantamento + 1
									nVxxxxxxx 	:= Max( MoedaBco(c1lxxxxx,c1mxxxxx,c26xxxxxx), 1)
									dVxxxx		:= CriaVar("E1_BAIXA")
									nQxxxxxx 	:= If(SE1->E1_MOEDA > 1, If(SE1->E1_TXMOEDA > 0, SE1->E1_TXMOEDA,RecMoeda(dVxxxx,SE1->E1_MOEDA)),0)

									c1uxxxxxx := ""
									//---------------------------------------------------------------
									//Ativa o modelo de Baixas a RECEBER
									//---------------------------------------------------------------
									//Define os campos que não existem nas FKs e que serão gravados apenas na E5, para que a gravação da E5 continue igual
									If !Empty(c1uxxxxxx)
										c1uxxxxxx += "|"
									Endif
									c1uxxxxxx := "{"
									c1uxxxxxx += " {'E5_DTDIGIT' , dDataBase}"
									c1uxxxxxx += ",{'E5_PREFIXO' , SE1->E1_PREFIXO}"
									c1uxxxxxx += ",{'E5_NUMERO'  , SE1->E1_NUM}"
									c1uxxxxxx += ",{'E5_PARCELA' , SE1->E1_PARCELA}"
									c1uxxxxxx += ",{'E5_CLIFOR'  , SE1->E1_CLIENTE}"
									c1uxxxxxx += ",{'E5_CLIENTE' , SE1->E1_CLIENTE}"
									c1uxxxxxx += ",{'E5_BENEF'   , SE1->E1_NOMCLI}"
									c1uxxxxxx += ",{'E5_LOJA'    , SE1->E1_LOJA}"
									c1uxxxxxx += ",{'E5_TIPO'    , SE1->E1_TIPO}"
									c1uxxxxxx += ",{'E5_DTDISPO' , dDatabase}"
									c1uxxxxxx += ",{'E5_VRETPIS' , Val('"+cValToChar(n1xx)+"')}"
									c1uxxxxxx += ",{'E5_VRETCOF' , Val('"+cValToChar(nGxxxxx)+"')}"
									c1uxxxxxx += ",{'E5_VRETCSL' , Val('"+cValToChar(n4xxx)+"')}"
									c1uxxxxxx += ",{'E5_PRETPIS' , '4'}"
									c1uxxxxxx += ",{'E5_PRETCOF' , '4'}"
									c1uxxxxxx += ",{'E5_PRETCSL' , '4'}"
									c1uxxxxxx += "}"

									o1fxxxxx := FWLoadModel("FINM010") //Model de baixas de titulo a Receber
									o1fxxxxx:SetOperation( MODEL_OPERATION_INSERT ) //Inclusao
									o1fxxxxx:Activate()
									o1fxxxxx:SetValue( "MASTER", "E5_GRV", .T. ) //Informa se vai gravar SE5 ou não
									o1fxxxxx:SetValue( "MASTER", "E5_CAMPOS", c1uxxxxxx ) //Informa os campos da SE5 que serão gravados indepentes de FK5
									o1fxxxxx:SetValue( "MASTER", "HISTMOV", "F0xxxxx-Ger.Imp.-Bordero") //Informa os campos da SE5 que serão gravados indepentes de FK5
									o1fxxxxx:SetValue( "MASTER", "NOVOPROC", .T. ) //Informa que a inclusão será feita com um novo número de processo

									cIdFK1 := FWUUIDV4()

									//Dados do Processo - Define a chave da FK5 no IDORIG
									o13xxxx := o1fxxxxx:GetModel("FKADETAIL")

									o13xxxx:SetValue( "FKA_IDORIG", cIdFK1 )
									o13xxxx:SetValue( "FKA_TABORI", "FK1" )

									o12xxxx := o1fxxxxx:GetModel("FK1DETAIL")
									o15xxxx := o1fxxxxx:GetModel("FK4DETAIL")
									o14xxxx := o1fxxxxx:GetModel("FK3DETAIL")

									//Dados da baixa a pagar
									o12xxxx:SetValue( "FK1_IDDOC" , c1wxxxxxx )
									o12xxxx:SetValue( "FK1_IDFK1" , cIdFK1 )
									o12xxxx:SetValue( "FK1_DATA"  , dDatabase )
									o12xxxx:SetValue( "FK1_NATURE", SE1->E1_NATUREZ )
									o12xxxx:SetValue( "FK1_RECPAG", "R" )
									o12xxxx:SetValue( "FK1_TPDOC" , "BA")
									o12xxxx:SetValue( "FK1_MOTBX" , "PCC")
									o12xxxx:SetValue( "FK1_ORIGEM", FunName() )
									o12xxxx:SetValue( "FK1_SEQ"   , c11xxxxxxx )
									o12xxxx:SetValue( "FK1_CCUSTO", SE1->E1_CCUSTO)
									o12xxxx:SetValue( "FK1_DOC"   , cIxxxxx )
									o12xxxx:SetValue( "FK1_VALOR" , n1xx + nGxxxxx + n4xxx)
									o12xxxx:SetValue( "FK1_VLMOE2", n1xx + nGxxxxx + n4xxx)
									o12xxxx:SetValue( "FK1_MOEDA" , StrZero(nVxxxxxxx,2))
									o12xxxx:SetValue( "FK1_TXMOED", nQxxxxxx)
									o12xxxx:SetValue( "FK1_FILORI", SE1->E1_FILORIG)
									o12xxxx:SetValue( "FK1_HISTOR", "F0xxxxx-Ger.Imp.-Bordero") //Informa os campos da SE5 que serão gravados indepentes de FK5

									For nX := 1 to Len(a1yxxxxxx)

										//Houve calculo de impostos PCC
										If a1yxxxxxx[nX,2] > 0
											c1ixxx:= FINFKSID('FK3', 'FK3_IDFK3')

											//Houve retencao de impostos PCC
											If a1yxxxxxx[nX][5] > 0
												cIdFK4:= FINFKSID('FK4', 'FK4_IDFK4')
												a1yxxxxxx[nX,4] := cIdFK4
											Endif

											If !o14xxxx:IsEmpty()
												//Inclui a quantidade de linhas necessárias
												o14xxxx:AddLine()

												//Vai para linha criada
												o14xxxx:GoLine( o14xxxx:Length() )
											Endif

											//---------------------------------------------
											// Grava Imposto Calculado
											//---------------------------------------------
											o14xxxx:SetValue( "FK3_IDFK3" , c1ixxx			)
											o14xxxx:SetValue( "FK3_DATA"  , dDataBase		)
											o14xxxx:SetValue( "FK3_ORIGEM", c16xxxx			)
											o14xxxx:SetValue( "FK3_IMPOS" , a1yxxxxxx[nX][1]	)
											o14xxxx:SetValue( "FK3_RECPAG", "R"				)
											o14xxxx:SetValue( "FK3_MOEDA" , "01"			)
											o14xxxx:SetValue( "FK3_VALOR" , a1yxxxxxx[nX][2]	)
											o14xxxx:SetValue( "FK3_NATURE", a1yxxxxxx[nX][3]	)
											o14xxxx:SetValue( "FK3_FILORI", SE1->E1_FILORIG )
											o14xxxx:SetValue( "FK3_BASIMP", a1yxxxxxx[nX][6]	)
											o14xxxx:SetValue( "FK3_IDORIG", cIdFK1			)
											o14xxxx:SetValue( "FK3_TABORI", "FK1"			)
											o14xxxx:SetValue( "FK3_IDRET" , a1yxxxxxx[nX,4]	)

											If __l3xxxxx
												o14xxxx:SetValue( "FK3_CODFKM", a1yxxxxxx[nX,8] )
												o14xxxx:SetValue( "FK3_CLIFOR", SA1->A1_COD )
												o14xxxx:SetValue( "FK3_LOJA"  , SA1->A1_LOJA )
												o14xxxx:SetValue( "FK3_CGC"   , SA1->A1_CGC )
												o14xxxx:SetValue( "FK3_RAICGC", Substr(SA1->A1_CGC, 1, 8) )
											Endif

											//---------------------------------------------
											// Grava Imposto Retido
											//---------------------------------------------
											If a1yxxxxxx[nX][5] > 0   //Houve retencao
												If !o15xxxx:IsEmpty()
													//Inclui a quantidade de linhas necessárias
													o15xxxx:AddLine()

													//Vai para linha criada
													o15xxxx:GoLine( o15xxxx:Length() )
												Endif

												o15xxxx:SetValue( "FK4_IDFK4" , a1yxxxxxx[nx,4]	)
												o15xxxx:SetValue( "FK4_DATA"  , dDataBase		)
												o15xxxx:SetValue( "FK4_ORIGEM", c16xxxx			)
												o15xxxx:SetValue( "FK4_IMPOS" , a1yxxxxxx[nx,1]	)
												o15xxxx:SetValue( "FK4_RECPAG", "R"				)
												o15xxxx:SetValue( "FK4_MOEDA" , "01"			)
												o15xxxx:SetValue( "FK4_VALOR" , a1yxxxxxx[nX,5]	)
												o15xxxx:SetValue( "FK4_NATURE", a1yxxxxxx[nX,3]	)
												o15xxxx:SetValue( "FK4_FILORI", SE1->E1_FILORIG )
												o15xxxx:SetValue( "FK4_BASIMP", a1yxxxxxx[nX][7]	)

												If __l3xxxxx
													o15xxxx:SetValue( "FK4_CODFKM", a1yxxxxxx[nX,8] )
													o15xxxx:SetValue( "FK4_CLIFOR", SA1->A1_COD )
													o15xxxx:SetValue( "FK4_LOJA"  , SA1->A1_LOJA )
													o15xxxx:SetValue( "FK4_CGC"   , SA1->A1_CGC )
													o15xxxx:SetValue( "FK4_RAICGC", Substr(SA1->A1_CGC, 1, 8) )
												Endif

											Endif
										Endif
									Next

									For nX:= 1 to len(a1gxxxxx)
										FINGFK3BOR(2,a1gxxxxx[nx,1],a1gxxxxx[nx,2],a1yxxxxxx,.F.)
									Next

									If o1fxxxxx:VldData()
										o1fxxxxx:CommitData()
										SE5->(dbGoto(o1fxxxxx:GetValue( "MASTER", "E5_RECNO" )))
									Else
										l7xx := .F.
										cLog := cValToChar(o1fxxxxx:GetErrorMessage()[4]) + ' - '
										cLog += cValToChar(o1fxxxxx:GetErrorMessage()[5]) + ' - '
										cLog += cValToChar(o1fxxxxx:GetErrorMessage()[6])

										Help( ,,"F061PCCBOR",,cLog, 1, 0 )
									Endif

									o1fxxxxx:DeActivate()
									o1fxxxxx:Destroy()
									o1fxxxxx := Nil

									If !l7xx
										DisarmTransaction()
										Break
									Endif

								ElseIf n1rxxxxx + n1sxxxxx + n1txxxxx > 0
									//NÃO Houve retencao de PCC neste titulo
									//E o mesmo pertence ao bordero em processamento
									If !Empty(SE1->E1_NUMBOR)
										FDxxxxxxx(1,"FK7",c1wxxxxxx,a1yxxxxxx,cIxxxxx)
									Endif

								EndIf

								n1xx		:= 0
								nGxxxxx		:= 0
								n4xxx		:= 0
								n5xxx 		:= 0
								nZxxxxxxx 	:= 0
								nHxxxxx		:= 0
								n1lxxxxxx	:= 0
								n10xxxxxxx	:= 0

								If n15xxxxxxx > 0 //Neste caso o V0xxx do bordero acumulado acabou de ser gerado entao nao devo guardar conteudo para gerar novamente.
									n15xxxxxxx	:=	0
								Endif

								//Grava os IDs de retencao
								If Len(a1jxxxxxx) > 0  .And. !l1rxxxxxx //Titulo retido em outro.
									For nI := 1 to Len(a1jxxxxxx)
										If a1jxxxxxx[nI,12] <> 'BX'
											a1jxxxxxx[nI,25] :=	SE1->(RECNO())
											For nX := 1 to Len(a1yxxxxxx)
												IF nX == 1
													a1jxxxxxx[nI,25] :=	a1yxxxxxx[nX,4]	//Id Retencao P0x
												ElseIf nX == 2
													a1jxxxxxx[nI,26] :=	a1yxxxxxx[nX,4]	//Id Retencao C7xxxx
												ElseIf nX == 3
													a1jxxxxxx[nI,27] :=	a1yxxxxxx[nX,4]	//Id Retencao C0xx
												Endif
											Next
										Endif
									Next
								Endif
								If nCxxx >0 //Gerei titulos acumulados que constam neste bordero.
									l1rxxxxxx	:=	.T.
								Endif
								If ValType(a11xxxxxx[2]) <> "U"
									If (a11xxxxxx[2]+a11xxxxxx[3]+a11xxxxxx[4]) > 0   //Gravando valores retidos no vetor a11xxxxxx para nao influenciar caso tenha um outro titulo neste bordero.
										l29xxxxxx	:= .T.
									Endif
							Endif

							//Titulos que possuam imposto acumulado.
							ElseiF !__l3xxxxx .And. !__l0xxxx

								//NÃO Houve retencao de PCC neste titulo
								//E o mesmo pertence ao bordero em processamento
								If !Empty(SE1->E1_NUMBOR)
									FDxxxxxxx(1,"FK7",c1wxxxxxx,a1yxxxxxx,cIxxxxx)
								Endif

								n1xx		:=	SE1->E1_PIS
								nGxxxxx 	:=	SE1->E1_COFINS
								n4xxx		:=	SE1->E1_CSLL

								If SE1->E1_VALOR>SE1->E1_SALDO  .And. Len(aGxxxx) > 0
									n1xx		-=	nWxxxxx
									nGxxxxx 	-=	nYxxxxx
									n4xxx		-=	n1dxxxxx
								Endif

								aadd(a1jxxxxxx, {	SE1->(Recno()),;		// 1
													SE1->E1_CLIENTE,; 		// 2
													SE1->E1_LOJA,;			// 3
													n1xx,;          		// 4
													nGxxxxx,;  	 			// 5
													n4xxx,;       			// 6
													SE1->E1_STATUS,;		// 7
													nHxxxxx+Iif(l13xxxxxxx .And. SE1->E1_VALOR>SE1->E1_SALDO,n5xxx,0),; // 8
													n5xxx,;                 // 9
													SE1->E1_SALDO,; 		// 10
													"",;					// 11
													'AC',;					// 12  (BO=bordero, AC=acumulado no bordero ,BX=acumulado na baixa)
													c1lxxxxx,;				// 13 Portaro
													c1mxxxxx,;				// 14 Agedep
													c13xxxxxx,;  			// 15 Situaca
													c14xxxxxx,;				// 16 Contrata
													cIxxxxx,;				// 17 Numbor
													c26xxxxxx,;				// 18 Conta
													'',;					// 19 Prefixo Origem
													'',;					// 20 Numero Origem
													'',;					// 21 Parcela Origem
													'',;					// 22 Tipo Origem
													'',;					// 23 Cf Origem
													"",;					// 24 Loja Origem
													"",;					// 25 ID Retencao P0x
													"",;					// 26 ID Retencao COF
													""})					// 27 ID Retencao CSL

								n1lxxxxxx	+= 	nHxxxxx+Iif(l13xxxxxxx .And. SE1->E1_VALOR>SE1->E1_SALDO,n5xxx,0)
							Endif
						Endif
					Endif

					If !l1cxxxx .And. __l3xxxxx .And. (__lDxxxxxx .Or. __lFxxxxxx .Or. __lExxxxxx)//Calcula os impostos pelo motor de retenões
						a19xxxx	:= FJxxxxxxxx( SE1->E1_NATUREZ, SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_FILORIG, n1bxxxx, dDataBase, SE1->E1_TIPO )
						If Len(a19xxxx) > 0
							FLxxxxxxxx(a19xxxx,cIxxxxx,c13xxxxxx)
						EndIf
					Endif

					// Atualiza T¡tulos protestados
					IF c13xxxxxx $ "6F"
						dbSelectArea("SA1")
						If (dbSeek(cFilial+SE1->E1_CLIENTE+SE1->E1_LOJA))
							Reclock("SA1",.F.)
							SA1->A1_TITPROT := A1_TITPROT+1
							SA1->A1_DTULTIT := dDataBase
							MsUnlock()
						Endif
					Endif

				Endif

				dbSelectArea("TRB")

				IF _lIxxxxxxx
					ExecTemplate("FA60BDE",.F.,.F.)
				Endif

				IF _lBxxxxxx
					ExecBlock("FA60BDE",.F.,.F.)
				Endif

				cFilAnt := c1exxxxx

				IF TRB->E1_OK == c4xxxx .And. l1axxxxxxx .And. lBxxx .And. !l19xxxxxxx .And. lSxxxxx
					If l18xxxxx
						P0x		:=	SE1->E1_PIS
						C7xxxx	:=	SE1->E1_COFINS
						C0xx	:= 	SE1->E1_CSLL
					EndIf

					nCxxxx += DetProva(nLxxxxx,cJxxxxx,"F0xxxxx",c2xxx)
				EndIF

				TRB->(dbSkip())
			Enddo

			If c1bxxxxxxx <> ""
				PixDelStmt()
			EndIf

			If Len(a1jxxxxxx) > 0 .And. lKxxxx	.And. (__l3xxxxx .And. Len(a19xxxx))
				FAxxxxxxx(a1jxxxxxx,nHxxxxx,cIxxxxx,c13xxxxxx,c1lxxxxx,c1mxxxxx,c26xxxxxx)
			Endif

			dbSelectArea("SE1")
			dbSetOrder(7)
			dbGoto(nNxxxxx)

			If l1exxxxxx
				Execblock("FA060SE5",.F.,.F.)
			Endif

			//Posiciona Registros para contabilizacao
			dbSelectArea("SA1")
			dbSeek(cFilial+SE1->E1_CLIENTE+SE1->E1_LOJA)
			dbSelectArea("SA6")
			dbSeek(cFilial+SE1->E1_PORTADO+SE1->E1_AGEDEP)
			dbSelectArea("SEA")
			dbGoto(nOxxxxx)
			dbSelectArea("SE1")

			//Envia para Lancamento Contabil, se gerado arquivo
			IF l1axxxxxxx .And. nC > 0 .And. lBxxx
				aDiario := {}

				If UsaSeqCor()
					aDiario := {{"SE5", SE5->(recno()), cWxxxxxxxx, "E5_NODIA", "E5_DIACTB"}}
				EndIf

				//Efetiva Lan‡amento Contabil                                      ³
				cA100Incl(cTxxxxxx, nLxxxxx, 3 /*n6xxx*/, c2xxx, mv_par01 == 1, mv_par02 == 1, /*cOnLine*/, /*dData*/, /*dReproc*/, @a12xxxxx, /*aDadosProva*/, aDiario)
				a12xxxxx := {}
			EndIF

			//Verifica se existe o mesmo numero de bordero gravado, quando ocorrer geracao de bordero em usuarios simultaneos
			cZxxxxxx := cIxxxxx

			Do While !F0xxxxxx( cZxxxxxx, .F. )
				cIxxxxx  := cZxxxxxx
				cZxxxxxx := Soma1( cIxxxxx )
			EndDo

			//Grava o N£mero do bordero atualizado Posicionar no sx6 sempre usando GetMv. N„o utilize Seek !!!  ³
			dbSelectArea("SX6")
			PutMv("MV_NUMBORR", cIxxxxx)
		END TRANSACTION

		If o22xxxxxx != Nil
			o22xxxxxx:Destroy()
			o22xxxxxx := Nil
		EndIf
	EndIf
	Exit
EndDo
dbSelectArea("SX6")
GetMV("MV_NUMBORR")
MsUnlock()

IF lFxxxx
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os indices 													  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TRB")
	dbCloseArea()
	Ferase(c15xxxxxx+GetDBExtension())
	Ferase(c15xxxxxx+OrdBagExt())
	dbSelectArea("SE1")
	dbSetOrder(nExxxxx)
EndIF

If _lHxxxxxxx			// Log para Saida
	Execblock("F060EXIT",.F.,.F.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para tela de filtro de titulos abrir novamente ou nao³
//³apos inclusao de bordero                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("F060LOOP") .And. n6xxx = 3
	lSxxxxxxx := ExecBlock("F060LOOP",.F.,.F.)
Endif

FreeUsedCode()  //libera codigos de correlativos reservados pela MayIUseCode()
dbSelectArea("SE1")
dbSetOrder(nExxxxx)
dbGoTo(n22xxxx)

Return( Nil )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ F0xxxxxx ³ Autor ³ Eveli Morasco 		  ³ Data ³ 08/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o N£mero do bordero informado existe			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := F0xxxxxx(ExpC1)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = .T. se nao existir e .F. se existir					  ³±±
±±³			 ³ ExpC1 = N£mero do bordero informado 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F0xxxxxx( cIxxxxx, lDxxx )

LOCAL l1vxxxxx := .T.

Default lDxxx  := .T.

dbSelectArea("SEA")
dbSetOrder(1)
If dbSeek(xFilial("SEA")+cIxxxxx,.t.)
	Do While xFilial("SEA") == EA_FILIAL .and. cIxxxxx == EA_NUMBOR .and. !eof()
		If EA_CART == "R"
			If lDxxx
				Help(" ",1,"F240BORDE")
			EndIf
			l1vxxxxx := .F.
			Exit
		Endif
		DbSkip(1)
	EndDO
Else
	If	!MayIUseCode( "SE1"+xFilial("SE1")+cIxxxxx)
		l1vxxxxx:=.F.
	Endif
Endif
DbSelectArea("SE1")

Return l1vxxxxx

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F1xxxxxxxx³ Autor ³ Eveli Morasco 		  ³ Data ³ 16/06/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a taxa de desconto cobrada pelo banco e calcula   ³±±
±±³			 ³ o V0xxx a ser creditado.											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ F1xxxxxxxx(@ExpN1)													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Endereco do V0xxx liquido calculado pela fun‡„o	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F1xxxxxxxx(n10xxxxx,nUxxxxxxx,n9xx)

If nUxxxxxxx < 0
	n10xxxxx := nTxxxx
Else
	n10xxxxx := (nTxxxx*((100-nUxxxxxxx)/100))
EndIf
If cPaisloc="BRA" .and. SE1->E1_MOEDA==1
	dbselectarea("SED")
	DbSetOrder(1)
	SED->(dbSeek(xFilial("SED")+c2sxxxxxx))
	n9xx		:= n10xxxxx*(SED->ED_PERCIOF/100)
	n10xxxxx	-=  n9xx
Endif

Return .t.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F2xxxxxxxx³ Autor ³ Eveli Morasco 		  ³ Data ³ 20/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Trata o dbeval para marcar e desmarcar item					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ F2xxxxxxxx(ExpN1,ExpD1,ExpD2) 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Limite de V0xxx para marcar T¡tulos					  ³±±
±±³			 ³ ExpD1 = Data de vencimento inicial a considerar 			  ³±±
±±³			 ³ ExpD2 = Data de vencimento final a considerar				  ³±±
±±³			 ³ ExpN1 = Verifica se T¡tulo entrara marcado ou nao			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function F2xxxxxxxx( nKxxxxx,d1nxxxxx,d1oxxxxx,cAxxxx,a2kxxxxxx,l13xxxxx )

Local nExxx 	 := 0
Local n8xxx 	 := 0
Local c2lxxxxxx := ""
Local bFxxx
Local l1wxxxxx  := GetNewPar("MV_ACATIVO",.F.)
Local l7xx      := .T.
Local l2mxxxxxx := ExistBlock("FA060VLD")
Local l1oxxxx   := _lLxxxxxxx .and. FPxxxxxxxx(,SA6->A6_COD, SA6->A6_AGENCIA, SA6->A6_NUMCON)

Local c2nxxxxxx	:= ""
Local aGxxx		:= {}
Local a1yxxxxx	:= {}
//Se utilizar o Gestao Educacional nao filtra por data de vencimento e nem pela emissao,
//pois já foi filtrado pela funçao AcBordero()
If !l1wxxxxx
	bFxxx	:=	{|| ((nTxxxx + E1_SALDO) <= (nKxxxxx) .Or. Empty(nKxxxxx)) .And.;
				E1_VENCREA >= d1nxxxxx .And. E1_VENCREA <= d1oxxxxx	       .And.;
				E1_EMISSAO >= d1hxxxx .And. E1_EMISSAO <= d1pxxxxx}
Else
	bFxxx	:=	{|| ((nTxxxx + E1_SALDO) <= (nKxxxxx) .Or. Empty(nKxxxxx))}
EndIf

If Eval(bFxxx) .And. MV_PAR11 == 1
	dbSelectArea("SA1")
	dbSeek(xFilial("SA1")+(cAxxxx)->E1_CLIENTE+(cAxxxx)->E1_LOJA)
	dbSelectArea(cAxxxx)
	If !(FINTP01(.F., cAxxxx)) // Restringe o uso do programa Financeiro quando a origem do titulo for de origem Totvs Incorporação
		If (lPxxxxxx .And. c1lxxxxx $ (SA1->A1_BCO1+"/"+SA1->A1_BCO2+"/"+SA1->A1_BCO3+"/"+SA1->A1_BCO4+"/"+SA1->A1_BCO5)) .Or. (!lPxxxxxx)
			c2lxxxxxx := "BOR" + (cAxxxx)->(xFilial("SE1")+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)

			If l2mxxxxxx
				l7xx := ExecBlock( "FA060VLD", .F., .F.,{ c4xxxx, cAxxxx })
			EndIf

			dbSelectArea("SE1")
			dbGoto((cAxxxx)->RECSE1) //Posiciona a SE1 para uso no SomaAbat
			dbSelectArea(cAxxxx)

			If LockByName(c2lxxxxxx,.T.,.F.) .And. l7xx
				Reclock(cAxxxx,.F.)

				If Empty(SA1->A1_CGC) .And. _lLxxxxxxx .and. lBolApi
					Replace (cAxxxx)->E1_OK With Space(2)
					_lMxxxxxxx := .T.
				Else
					Replace (cAxxxx)->E1_OK With c4xxxx
				Endif

				//Não permite a geração bordero para boletos + PIX dos titulos PIX 				
				If l1oxxxx .And. __FLxxxxxx .And. F713TemPix() .and. lBolApi
					(cAxxxx)->E1_OK := "  "
					_lNxxxxxxx := .T.
				Endif
				
				MsUnlock()
				If !l13xxxxx .And. !l1wxxxxx
					n8xxx := SomaAbat(E1_PREFIXO,E1_NUM,E1_PARCELA,"R",E1_MOEDA,dDataBase,E1_CLIENTE,E1_LOJA,E1_FILIAL,,E1_TIPO)
				Endif
				If (cAxxxx)->E1_TIPO $ MVABATIM
					nTxxxx  -= E1_SALDO
				Else
					nTxxxx  += (E1_SALDO - n8xxx)
					//Se considerar Acrescimos e Decrescimos
					If mv_par09 == 1
						nTxxxx += E1_SDACRES - E1_SDDECRE
					Endif
					//Calculo de V0xxx Acessorio
					c2nxxxxxx	:= (cAxxxx)->E1_PREFIXO + (cAxxxx)->E1_NUM +(cAxxxx)->E1_PARCELA +(cAxxxx)->E1_TIPO
					aGxxx		:= GetArea()
					a1yxxxxx	:= SE1->(GetArea())
					dbSelectArea("SE1")
					dbSetOrder(1)
					If _l9xxxxxx .and. SE1->(DbSeek(xFilial("SE1")+c2nxxxxxx))
						nTxxxx += FValAcess(E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_LOJA,E1_NATUREZ, Iif(Empty(E1_BAIXA),.F.,.T.),"","R",E1_BAIXA)
					EndIf
					RestArea(a1yxxxxx)
					RestArea(aGxxx)
				Endif
				If ExistBlock("F060DPM")
					nExxx := ExecBlock("F060DPM",.F.,.F.)
				Else
					nExxx := E1_VENCREA - E1_EMISSAO
				Endif
				n5xxxx	  += ( nExxx * E1_SALDO )
				n1lxxxx++
				n28xxxxxx  += nExxx
				If Ascan(a2kxxxxxx, c2lxxxxxx) == 0
					Aadd(a2kxxxxxx,c2lxxxxxx)
				Endif
			Endif
		Endif
	Endif
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ f1xxxxxx ³ Autor ³ Wagner Xavier 		  ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica qual Lancamento Padrao sera sugerido para o		  ³±±
±±³			 ³ usuario, de acordo com a situa‡„o do T¡tulo. 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpC1:=f1xxxxxx(ExpC2)												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function f1xxxxxx(c13xxxxxx)

	Local cJxxxxx 		:= Space(3)

	c13xxxxxx := AllTrim(c13xxxxxx)

	If c13xxxxxx $ "0FG"	//Carteira, Carteira Protesto e Carteira Acordo
		cJxxxxx := "547"
	ElseIf c13xxxxxx $ "1H"	//Simples, Cartorio
		cJxxxxx := "548"
	ElseIf c13xxxxxx = "3"	//Caucionada
		cJxxxxx := "550"
	ElseIf c13xxxxxx = "4"	//Vinculada
		cJxxxxx := "551"
	ElseIf c13xxxxxx = "5"	//Advogado
		cJxxxxx := "552"
	ElseIf c13xxxxxx = "6"	//Judicial
		cJxxxxx := "553"
	EndIf

Return cJxxxxx

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ F0xxxxxxx³ Autor ³ Wagner Xavier 		  ³ Data ³ 08/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se data final ‚ maior que data inicial 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ F0xxxxxxx(ExpD1,ExpD2)												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data Inicial 												  ³±±
±±³			 ³ ExpD2 = Data Final													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F0xxxxxxx(d1nxxxxx,d1oxxxxx)
LOCAL l7xx:=.T.
IF d1oxxxxx<d1nxxxxx
	Help(" ",1,"DATAMENOR")
	l7xx:=.F.
EndIF
Return l7xx

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F1xxxxxxx ³ Autor ³Andrea Verissimo Santia³ Data ³ 02/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cancela Borderos											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ F1xxxxxxx() 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F1xxxxxxx()

Local c1zxxxxx		:=Space(1)
Local lYxxxx		:= .t.
Local l1pxxxx		:= .t.
Local c2oxxxxxx		:= ""
Local c1qxxxx		:= ""
Local cZxxxx		:= ""
Local cJxxxxx		:= "554"
Local nCxxxx		:= 0
Local cTxxxxxx
Local l1rxxxx		:= .F.
Local n10xxx		:= 0
Local lSxxxxx		:= .f.
Local l11xxx		:= .F.
Local c1sxxxx		:= CriaVar("E5_DOCUMEN")
Local n1txxxx		:= CriaVar("EA_NUMBOR")
Local c1uxxxx		:= ""
Local nNxxxxx		:= 0
Local nVxxxxx		:= 0
Local n19xxxxxx		:= 0
Local l20xxxxx		:= .t.
Local cVxxxxxx		:= ""
Local c1vxxxx		:= ""
Local cWxxxxxx		:= ""
Local l2pxxxxxx		:= IsPanelFin()

//--- Tratamento Gestao Corporativa
Local a12xxxxx		:= {}
Local l21xxxxx		:= SuperGetMV( "MV_CTBFLAG" , .T. /*lDxxx*/, .F. /*cJxxxxx*/)
Local nI			:= 0
Local aGxxxx		:= {}
Local n1bxxxxx   	:= 0
Local l14xxxxxxx 	:= .F.
Local n1pxxxxxx  	:= 0
Local lHxxxx     	:= .F.
Local lIxxxx		:= .F.
Local l1cxxxxx   	:= .F.
Local l1qxxxxxx		:= .F.
Local l1wxxxx		:= .F.
Local nWxxxxx		:= 0
Local nYxxxxx		:= 0
Local n1dxxxxx		:= 0
Local l13xxxxxxx	:= .F.
Local l18xxxxx 		:= FPccBxCr() //Controla o P0x C7xxxx e C0xx na baixa  (1-Retem PCC na Baixa ou 2-Retem PCC na Emissão(default) )
Local lKxxxx		:= .F.
Local c1exxxxx		:= cFilAnt
Local nX			:= 0
Local n12xxx		:= 0
Local a22xxxxx	:= {}
Local a23xxxxx 	:= {}
Local d2qxxxxxx	:= CTOD("  /  /  ")	

//=====================================
//Trecho alterado com o uso dos models:
//=====================================
Local a1yxxxx		:= {{"P0x"},{"COF"},{"CSL"},{"IRF"},{"ISS"}}
Local cOxxxx	 	:= ""
Local c1vxxxxxx		:= ""

//Contabilização Offline
Local c1hxxxxxxx	:= ""
Local c2rxxxxxx		:= ""
Local lHxxx 		:= MV_PAR03 == 1
Local l1axxxxxxx    := .T.
Local l19xxxxxxx	:= .F.
Local l18xxxxxxx	:= .F.
Local c24xxxxx      := Nil
Local l1cxxxx		:= .F.
Local cNxxxx 		:= ""
Local c1bxxxxxxx	:= ""
Local l25xxxxx      As Logical
Local a1zxxxx       As Array
Local a20xxxx       As Array
Local j21xxxx       As Object

// Motor de Retenção
Private c2sxxxxxx 	:= Space(10)
Private lMsErroAuto 	:= .F.
Private n9xx			:= 0
Private n10xxxxx := 0 // para não dar erro no cancelamento.
Private nTxxxx := 0

_lJxxxxxxx	:= ExistBlock("FA60CAN1")
_lTxxxxxxxx	:= ExistTemplate("FA60CAN2")
_lKxxxxxxx	:= ExistBlock("FA60CAN2")
__lCxxxxxx  := Iif(__lCxxxxxx == Nil, FindFunction("F241DtCanc"), __lCxxxxxx)    

//Limpa as variáveis do Motor de Retenção.
__lFxxxxxx	:= .F.

l25xxxxx := .F.

If _lUxxxxxxxx == Nil .Or. _c5xxxxx == Nil
	_lUxxxxxxxx := FindFunction("TitTemPIX")
	If _lUxxxxxxxx .And. FindFunction("F022SITPIX")
		_c5xxxxx := F022SITPIX()
	Endif
Endif

If _c5xxxxx == Nil .Or. Empty(_c5xxxxx)
	_c5xxxxx := "0"
Endif

nExxxxx := SE1->(Indexord())

DbSelectArea("SX3")
DbSetOrder(2)

If SX3->(DBSeek("E1_NUMBCO"))
	l1wxxxx := X3USO(X3_USADO)
Endif

//======================================================================================================
// Verifica se data do movimento nao é menor que data limite de movimentacao no financeiro
//======================================================================================================
If !DtMovFin(,,"2")
	Return
Endif

//======================================================================================================
// Verifica as perguntas selecionadas
//======================================================================================================
If l2pxxxxxx
	If !PergInPanel("AFIC60",.T.)
		Return .T.
	Endif
ElseIf ! Pergunte("AFIC60" ,.T.)
	Return .T.
EndIf

mv_par01:=IIF(Valtype(mv_par01)==NIL,Space(6),mv_par01)
c1uxxxx	:= mv_par01+Space(Len(c1sxxxx)-(Len(n1txxxx)))

If Empty(c1uxxxx)
	Help(" ",1,".AFIC6001.")
	Return .T.
Endif

//Não permite excluir o bordero se um dos titulos pertencente ao bordero estiver baixado
dbSelectArea("SEA")
dbSetOrder(2)
If dbSeek(xFilial("SEA")+mv_par01+"R")

	If FN022SITCB(SEA->EA_SITUACA)[3] //SEA->EA_SITUACA $ "27"
		Help(" ",1,"AFIC61DSC" ,,STR0110,1,0)		//"Este borderô não foi gerado por esta rotina. Para cancelar, utilize a opção Atualizações\Contas a Receber\Transferências"
		Return .T.
	Endif

	//Não permite excluir o bordero se um dos titulos pertencente ao bordero estiver baixado
	If cPaisLoc <> "BRA" .And. !FN022SITCB(SEA->EA_SITUACA)[3]
		SE1->(DbSetOrder(5))
		SE1->(dbSeek(xFilial("SE1")+mv_par01))

		While SE1->(!Eof()) .and. SE1->E1_NUMBOR == mv_par01 .and. SE1->E1_FILIAL == xFilial("SE1")
			If SE1->E1_SALDO <> SE1->E1_VALOR
				MsgAlert(STR0075+" "+mv_par01+" "+STR0076+chr(13)+;//"Para el Bordero num. " - "Ya existe titulo dado de baja"
				STR0068+" "+AllTrim(SE1->E1_NUM)+" "+STR0077)   //"Titulo"  // ", anule primero la baja del titulo y despues borre el Bordero."
				Return .T.
			EndIf
			SE1->(dbSkip())
		Enddo
	EndIf

	//Garanto o Posicionamento no bordero de EA_CART = R
	While SEA->(!Eof()) .and. EA_NUMBOR == mv_par01 .and. EA_FILIAL == xFilial()
		If SEA->EA_CART != "R"
			dbSkip()
		Else
			Exit
		Endif
	Enddo

	If __lCxxxxxx .And. !F241DtCanc(dDataBase, SEA->EA_NUMBOR, SEA->EA_CART, SEA->EA_FILIAL, @d2qxxxxxx, @_oOxxxxxxx, .F.)
		Help(" ",1,"FA061DTCAN",,STR0172 + SEA->EA_NUMBOR + STR0173 + DTOC(d2qxxxxxx) + STR0174,1,1) //"Não é permitido cancelar o borderô "### " com data anterior à sua geração (" ### ")."
		Return .F.
	EndIf

	// Verifica se existem títulos transferidos por API e se continua o processo
    If _l6xxxxx .And. FindFunction('F713VldBol')
		If SEA->EA_BORAPI == 'S' .AND. FindFunction('F713VldAlCa') .AND. F713VldAlCa() .AND. FindFunction('F713CanFI2') .AND. F713CanFI2(xFilial('SEA'),MV_PAR01)
			l25xxxxx := .T.
        ElseIf F713VldBol(.T., xFilial('SEA'), MV_PAR01)
            Return .T.
        EndIf
    EndIf

	BEGIN TRANSACTION

		n19xxxxxx := 0
		dbSelectArea("SEA")
		dbSetOrder(2) // EA_FILIAL+EA_NUMBOR+EA_CART+EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA                                                                             

        If Alltrim(SEA->EA_SITUACA) == '3'
            l1axxxxxxx := lHxxx
        EndIf

		l18xxxxxxx 	:= FindFunction("F060VldCtb") .And. F060VldCtb()
		lSxxxxx 	:= VerPadrao(cJxxxxx)

		//Se existe contabilização offline
		If l18xxxxxxx
			l1axxxxxxx := .T. // Idependente do parametro sempre gera a movimentação basedo do MV_PAR05
			If MV_PAR05 == 2 //Se Offline igual a SIM ou LP inexistente
				l19xxxxxxx := .T.
			EndIf
		ElseIf !lHxxx
			l19xxxxxxx := .T.
		EndIf

		While !Eof() .and. SEA->(EA_FILIAL+EA_NUMBOR) == xFilial("SEA")+mv_par01 .and. SEA->EA_CART == "R"

			cSitAnt := EA_SITUANT
			cVxxxxxx:= EA_PORTANT
			c1vxxxx := EA_AGEANT
			cWxxxxxx:= EA_CONTANT
			dbSelectArea("SE1")
			dbSetOrder(1)
			If dbSeek(xFilial("SE1",SEA->EA_FILORIG)+SEA->EA_PREFIXO+SEA->EA_NUM+SEA->EA_PARCELA+SEA->EA_TIPO)
			    cFilAnt := SEA->EA_FILORIG
				n10xxx++
				c1zxxxxx:=SE1->E1_SITUACA
				V0xxx := 0
				I1x	  := 0
				V6xxxx := 0
				P0x		:= 0
				C7xxxx := 0
				C0xx	:= 0

			   	DbSelectArea("SA6")
			   	DbSetOrder(1)
				DbSeek(xFilial("SA6")+SEA->(EA_PORTADO+EA_AGEDEP+EA_NUMCON))

		  		DbSelectArea("SE1")

				SA1->(dbSetOrder(1))
				SA1->(MsSeek(xfilial("SA1") + SE1->(E1_CLIENTE+E1_LOJA)))
				nRegSA1 := SA1->(Recno())

				SED->(dbSetOrder(1))
				SED->(MsSeek(xfilial("SED") + SE1->E1_NATUREZ))
				nRegSED := SED->(Recno())

				SE5->(dbSetOrder(7))
				SE5->(MsSeek(xfilial("SE5")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA))

				// Função que seleciona as baixas a cancelar
				__l0xxxx 	:= .F.
				__l1xxxx	:= .F.
				l1cxxxx		:= .F.

				If _lUxxxxxxxx .And. TitTemPIX()
				    cNxxxx  := SE1->E1_FILIAL + "|" +  SE1->E1_PREFIXO + "|" + SE1->E1_NUM + "|" + SE1->E1_PARCELA + "|" + ;
                    SE1->E1_TIPO   + "|" +  SE1->E1_CLIENTE + "|" + SE1->E1_LOJA
        			cOxxxx  := FinBuscaFK7(cNxxxx,"SE1")

					c1bxxxxxxx := PixStatus(SE1->E1_FILIAL ,cOxxxx)
					If !(c1bxxxxxxx $ '1|7')
						l1cxxxx := .T.  // Se o titulo esta no pix ainda ativo, não deleto os impostos mesmo que eles tenham sido gerados pelo F0xxxxx
					EndIf
				EndIf

				//Verifico os impostos que estão configurados pelo Motor
				//Motor de Retencoes
				If __l3xxxxx .And. !l1cxxxx
					FJxxxxxxxx( SE1->E1_NATUREZ, SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_FILORIG, SE1->E1_VALOR, dDataBase, SE1->E1_TIPO )
					aSize ( __a2xxxx, 0 ) // Limpo o array de calculo pois apenas preciso saber os impostos a serem calculados.
					__a2xxxx := {}
				EndIf
				//Somente gerar IRRF e PCC na baixa para pessoa juridica.
				If !(cPaisLoc == "TRI")
					If SA1->A1_PESSOA == "J"
						lKxxxx	:=	.T.
					Endif
				Endif

				// Verifica se é IRPF pela Baixa para guardar os títulos que devem ter retenção //A1_FILIAL+A1_COD+A1_LOJA
				If !__l1xxxx
					l13xxxxxxx :=	SA1->A1_IRBAX == "1" .And. !(SA1->A1_ENTID $ "00_02_10") .And. ;
								IIf( cPaisLoc != "TRI", (SA1->A1_PESSOA == "J" .and. SED->ED_CALCIRF = "S"), .F.)
				Else
					l13xxxxxxx := __lExxxxxx
				EndIf

		      	VAR_IXB   	:= SE1->E1_PORTADO  // Guardo portador anterior, para possivel utilizacao no LP
				STRLCTPAD 	:= SE1->E1_SITUACA  // Guardo situacao anterior, para possivel utilizacao no LP
				c1hxxxxxxx	:= SE1->E1_AGEDEP
				c2rxxxxxx	:= SE1->E1_CONTA

				IF !l19xxxxxxx .And. lSxxxxx .And. l1pxxxx .and. n10xxx >= 1 .And. l1axxxxxxx
					//===================================================================
					// Inicializa Lancamento Contabil
					//===================================================================
					nLxxxxx := HeadProva( c2xxx,;
										"F0xxxxx" /*cPrograma*/,;
										Substr( cUsuario, 7, 6 ),;
										@cTxxxxxx )
					l1pxxxx:=.F.
				Endif

                //[01] = FWI_LA ('S' ou 'N')
                //[02] = FWI_LANPAD (Lançamento Padrão utilizado)
                //[03] = FWI_VALOR (V0xxx da Movimentação)
                //[04] = FWI_DESCON (Desconto da Movimentação)
                //[05] = FWI_IOF (V0xxx do I1x)
                //[06] = FWI_SITUAC (Carteira Atual)
                //[07] = FWI_SITANT (Carteira Anterior)
                //[08] = FWI_BCOANT (Portador Anterior)
                //[09] = FWI_AGEANT (Agência Anterior)
                //[10] = FWI_CONANT (Número da Conta Anterior)
                //[11] = FWI_CONTRA (Contrato)
                //[12] = FWI_IDMOV (Id da Movimentação na FK5)
                //[13] = FWI_NUMBOR (Número do Borderô)
                If l18xxxxxxx
                    FinAGrvFWI({IIf(!l19xxxxxxx .And. lSxxxxx, "S", "N"), cJxxxxx, SE1->E1_SALDO, 0, n9xx, cSitAnt,;
                        STRLCTPAD, VAR_IXB, c1hxxxxxxx, c2rxxxxxx, SE1->E1_CONTRAT, "", SEA->EA_NUMBOR})
                EndIf

				IF !l19xxxxxxx .And. lSxxxxx .And. n10xxx >= 1 .And. !lKxxxx  .And. l1axxxxxxx
					nCxxxx+=DetProva(nLxxxxx,cJxxxxx,"F0xxxxx",c2xxx)
				EndIF

				IF _lJxxxxxxx
					l20xxxxx := ExecBlock("FA60CAN1",.F.,.F.)
				Endif

				If ValType(l20xxxxx) != "L" .Or. l20xxxxx // Trata o retorno do PE para permitir ou nao o cancelamento.

					If lKxxxx .And. !l1cxxxx

						n19xxxxxx += SE1->E1_SALDO
						nDxxxx    := SE1->E1_SALDO

						dVxxxx		:=	CriaVar("E1_BAIXA")
						nQxxxxxx 	:=	If(SE1->E1_MOEDA > 1, If(SE1->E1_TXMOEDA > 0, SE1->E1_TXMOEDA,RecMoeda(dVxxxx,SE1->E1_MOEDA)),0)
						nZxxxxxxx	:= 		nWxxxxx	:=	nYxxxxx	:=	n1dxxxxx	  := 0
						aGxxxx		:= {}
						aYxxxxxxx	:= {}

						a23xxxxx	:= SE5->(GetArea())

						If (SE1->E1_VALOR > SE1->E1_SALDO) .And. Empty(SE1->E1_TIPOLIQ)	//Verificar valores de baixas existentes no titulo.
							l1cxxxxx	:=	lSxxxxxx
							aGxxxx		:= 	Sel070Baixa( "VL /V2 /BA /RA /CP /LJ /" + MV_CRNEG, SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO,;
													@n1bxxxxx, @l14xxxxxxx, SE1->E1_CLIENTE, SE1->E1_LOJA, @n1pxxxxxx, , @lHxxxx, @lIxxxx ,@l1qxxxxxx, @l1cxxxxx)
							For nI := 1 To Len(aYxxxxxxx)
								nZxxxxxxx += aYxxxxxxx[nI][8]
								If l18xxxxx .And. lSxxxxxx
									nZxxxxxxx += aYxxxxxxx[nI][18]+aYxxxxxxx[nI][19]+aYxxxxxxx[nI][20]+aYxxxxxxx[nI][30]// somar impostos PCC
								Endif
								nWxxxxx	+= aYxxxxxxx[nI][18]
								nYxxxxx	+= aYxxxxxxx[nI][19]
								n1dxxxxx	+= aYxxxxxxx[nI][20]
							Next
							nZxxxxxxx += n1bxxxxx
							If SE1->E1_SDDECRE <> SE1->E1_DECRESC //Soma V0xxx de decrescimo em baixas parciais, para evitar diferencas entre V0xxx original e V0xxx recebido
								nZxxxxxxx += ( SE1->E1_DECRESC - SE1->E1_SDDECRE )
							EndIf
						Else
							nZxxxxxxx 	:= SE1->E1_VALOR-SE1->E1_SALDO
						Endif

						RestArea(a23xxxxx)

						If SE1->E1_TIPO $ MVRECANT
							nZxxxxxxx 	:= SE1->E1_VALOR-SE1->E1_SALDO
						Endif

						n8xxxxxxxxxx		:=	nFxxxxxxxxx	:=	nGxxxxxxxxx	:=	nHxxxxxxxxx	:= 	0

						nNxxxxx	:=	SE1->(Recno())
						nVxxxxx	:= SE1->(IndexOrd())

						IF !l19xxxxxxx .And. lSxxxxx .and. n10xxx >= 1 .And. l1axxxxxxx
							If l18xxxxx
								P0x		:=	SE1->E1_PIS
								C7xxxx	:=	SE1->E1_COFINS
								C0xx	:= 	SE1->E1_CSLL
							EndIf
							nCxxxx+=DetProva(nLxxxxx,cJxxxxx,"F0xxxxx",c2xxx)
							If l18xxxxx
								P0x		:=	0
								C7xxxx	:=	0
								C0xx	:= 	0
							EndIf
						EndIF

						FFxxxxxxxx(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA,l18xxxxx,l13xxxxxxx,SE1->(Recno()),nZxxxxxxx,__l3xxxxx,__lDxxxxxx,__lExxxxxx,__lFxxxxxx)

						//Deleto os registros FK3 de impostos retidos em outros titulos
						//Dados da tabela auxiliar com o código do título a pagar
						c1vxxxxxx := xFilial("SE1") + "|" + SE1->E1_PREFIXO + "|" + SE1->E1_NUM     + "|" + SE1->E1_PARCELA + "|" + ;
					    	          						SE1->E1_TIPO    + "|" + SE1->E1_CLIENTE + "|" + SE1->E1_LOJA
						cOxxxx := FINGRVFK7( "SE1", c1vxxxxxx )
						If __l3xxxxx .And. (__lDxxxxxx .or. __lFxxxxxx .or. __lExxxxxx)
							a22xxxxx := FinImpConf( "2", SE1->E1_FILORIG, SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_NATUREZ )
							For nX:= 1 to Len(a22xxxxx)
							n12xxx := Ascan(a1yxxxx,{|x| x[1]==a22xxxxx[nX][1]})
							If n12xxx == 0
								Aadd(a1yxxxx,{a22xxxxx[nX][1]})
							EndIf
							Next nX
						EndIf

						FDxxxxxxx(3,"FK7",cOxxxx,a1yxxxx)

					Endif

					If _lUxxxxxxxx .And. TitTemPIX()
						c24xxxxx := _c5xxxxx
					Else
						c24xxxxx := "0"
					Endif

					dbSelectArea("SE1")
					Reclock("SE1")
					SE1->E1_NUMBOR   	:= Space(6)
					SE1->E1_PORTADO  	:= cVxxxxxx
					SE1->E1_AGEDEP  	:= c1vxxxx
					SE1->E1_SITUACA 	:= c24xxxxx
					SE1->E1_CONTRAT  	:= Space(15)
					SE1->E1_DATABOR  	:= Ctod(Space(8))
					SE1->E1_MOVIMENT  	:= Ctod(Space(8))
					SE1->E1_CONTA	  	:= cWxxxxxx

					If mv_par10 == 1
						SE1->E1_VENCREA  := Datavalida(E1_VENCTO,.T.)
					EndIf

					If !l1wxxxx
						SE1->E1_NUMBCO  := ""
					Endif

					If !FN022SITCB(c1zxxxxx)[3] // (c1zxxxxx $ "27")
						SE1->E1_VALLIQ	:=	0
						SE1->E1_SALDO	+=	Iif(l18xxxxx,(nFxxxxxxxxx + nHxxxxxxxxx + nGxxxxxxxxx),0) + Iif(l13xxxxxxx,n8xxxxxxxxxx,0) + __nKxxxxxx					
						
						If SE1->E1_SALDO > 0 .And. !Empty(SE1->E1_BAIXA) .And. SE1->E1_SALDO == SE1->E1_VALOR
							SE1->E1_BAIXA := CToD("  /    /  ")
						EndIf					
					Endif
					
					If SE1->E1_SALDO > 0
						SE1->E1_STATUS  := "A"
					Endif
					
					MsUnlock()
					FKCOMMIT()
					n19xxxxxx += SE1->E1_SALDO
					// Atualiza tambem os registros agregados
					FDxxxxxxxxx()
					dbSelectArea("SA1")
					If (dbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))
						If (c1zxxxxx  $ "6F") .And. (SA1->A1_TITPROT >= 0)
							Reclock("SA1")
							SA1->A1_TITPROT := A1_TITPROT-1
							If SA1->A1_TITPROT == 0
								SA1->A1_DTULTIT := cToD("")
							Endif
							MsUnlock()
						Endif
					Endif

				Endif

				//===================================================================
				// Pontos de Entrada
				//===================================================================
				IF _lTxxxxxxxx
					ExecTemplate("FA60CAN2",.F.,.F.)
				Endif
				IF _lKxxxxxxx
					ExecBlock("FA60CAN2",.F.,.F.)
				Endif

			Endif
			dbSelectArea("SEA")
			If lYxxxx
				c2oxxxxxx:= EA_PORTADO
				c1qxxxx	:= EA_AGEDEP
				cZxxxx	:= EA_NUMCON
				dData 	:= EA_DATABOR
				lYxxxx:=.f.
			Endif
			// Trata o retorno do PE FA60CAN1 para permitir ou nao o cancelamento
			If ValType(l20xxxxx) != "L" .Or. l20xxxxx
				If l25xxxxx .AND. SEA->EA_BORAPI == 'S' .AND. SEA->EA_TRANSF == 'S'
					a1zxxxx := {}
					a20xxxx := {}
					
					j21xxxx := JsonObject():New()
					j21xxxx:FromJson(SEA->EA_APIMSG)  

					Aadd(a20xxxx, '  '      )				//	Ocorrencia,'A',SE1->E1_VENCREA,M->E1_VENCREA,'E1_VENCREA','D','1'})
					Aadd(a20xxxx, 'C'       )				// 'Operação 'A' - Alteração / 'C' - Cancelamento
					Aadd(a20xxxx, ''        )           	// Conteudo anterior
					Aadd(a20xxxx, ''        )       		// Conteudo atual
					Aadd(a20xxxx, ''        )               // Campo
					Aadd(a20xxxx, ''       )				// Tipo do campo
					Aadd(a20xxxx, '1'       ) 				// Carteira
					Aadd(a20xxxx, j21xxxx:ToJson()	) 		// FI2_HISTOR -> Guardar o EA_APIMSG para utilizar informações no cancelamento
					
					Aadd(a1zxxxx , a20xxxx)                        
					FGrvFI2API(a1zxxxx)
				EndIf			
				cFilAnt:= c1exxxxx
				RecLock("SEA")
				dbDelete()
				MsUnlock()
				FKCOMMIT()
			Endif
			dbSkip()
		Enddo

		If c1bxxxxxxx <> ""
			PixDelStmt()
		EndIf

		If lKxxxx
			FBxxxxxxx(c1uxxxx, c2oxxxxxx, c1qxxxx,cZxxxx) //Excluir registros criados neste bordero referente a baixas realizadas em titulos.
	   	Endif

   		nNxxxxx := SE1->(RecNo())
		dbSelectArea("SE1")
		dbGoBottom()
		dbSkip()
		dbSelectArea("SE5")
		V0xxx := Iif (FN022SITCB(c1zxxxxx)[3],nNxxxxxx,n19xxxxxx)
		I1x	   := n9xx
		V6xxxx := n19xxxxxx
		SE1->(dbGoto(nNxxxxx))

		IF !l19xxxxxxx .And. lSxxxxx .and. n10xxx >= 1 .And. l1axxxxxxx
			//===================================================================
			// Prepara Lancamento Contabil
			//===================================================================
			If l21xxxxx  // Armazena em a12xxxxx para atualizar no modulo Contabil
				aAdd( a12xxxxx, {"E5_LA", "S", "SE5", SE5->( Recno() ), 0, 0, 0} )
			Endif

			l1rxxxx:= IIF(MV_PAR02==1,.T.,.F.)
			l11xxx := IIF(MV_PAR03==1,.T.,.F. )

			If UsaSeqCor()
				aDiario := {{"SE5",SE5->(recno()),cWxxxxxxxx,"E5_NODIA","E5_DIACTB"}}
			Else
				aDiario := {}
			EndIf
			// Efetiva Lan‡amento Contabil

			cA100Incl( cTxxxxxx,;
			           nLxxxxx,;
			           3 /*n6xxx*/,;
			           c2xxx,;
			           l1rxxxx,;
			           l11xxx,;
			           /*cOnLine*/,;
			           /*dData*/,;
			           /*dReproc*/,;
			           @a12xxxxx,;
			           /*aDadosProva*/,;
			           aDiario )
			a12xxxxx := {}  // Limpa o coteudo apos a efetivacao do lancamento
		EndIf

	END TRANSACTION
	If _oOxxxxxxx <> Nil
        _oOxxxxxxx:Destroy()
        _oOxxxxxxx:= Nil
    EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE5")
Set Filter to
RetIndex("SE5")
dbSetOrder(1)
dbSelectArea("SE1")
dbSetOrder(nExxxxx)
dbSeek(xFilial("SE1"))

Return .t.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ F2xxxxxxx³ Autor ³ Paulo Boschetti		  ³ Data ³ 06/12/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o N£mero do bordero informado existe			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := FA240Num(ExpC1)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  ExpC1 = N£mero do bordero informado							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F2xxxxxxx()
LOCAL l1vxxxxx:=.F.,n22xxxx,cAxxxx

cAxxxx:=Alias()
dbSelectArea("SEA")
n22xxxx := RecNo()
dbSetOrder(1)

dbSeek(xFilial("SEA")+mv_par01,.t.)
Do While xFilial("SEA") == EA_FILIAL .and. mv_par01 == EA_NUMBOR .and. !eof()
	If EA_CART == "R"
		l1vxxxxx:=.t.
		Exit
	Endif
	DbSkip(1)
EndDO

If !l1vxxxxx .or. Empty(mv_par01)
	Help(" ",1,"F060NOBORD")
	l1vxxxxx := .F.
EndIf

dbGoto(n22xxxx)
dbSelectArea(cAxxxx)
Return l1vxxxxx

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F3xxxxxxxx³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 20/12/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ MarkBrowse para Windows 											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F3xxxxxxxx(cAxxxx,nKxxxxx,d1nxxxxx,d1oxxxxx,c13xxxxxx,o1dxxxxxx,oExxxx,aQxxxxx,cIxxxxx,l13xxxxx,nExxxxx,lQxxxxxxx)

Local nAxx		:= 0
Local b13xxx
Local oIxxx		:= NIL
Local nJxxx 	:= 0
Local oBxx
Local a23xxxx	:= {}
Local b14xxx	:= SetKey(16,{||F5xxxxxxx(oMxxx,"TRB",nExxxxx)})
Local a2kxxxxxx := {}
Local l2txxxxxx := ExistBlock("F060MARK")
Local l26xxxxx	:= ExistBlock("F060COL")
Local l27xxxxx := GetRemoteType() == REMOTE_HTML
DEFAULT  nExxxxx := cAxxxx->(Indexord())
DEFAULT lQxxxxxxx := .F.

a23xxxx := {{"PESQUISA",{||F5xxxxxxx(oMxxx,"TRB",nExxxxx)}, STR0074,STR0001}} //"Pesquisar..(CTRL-P)"###"Pesquisar"

DEFINE FONT oBxx NAME "Arial" SIZE 12,14 BOLD

n5xxxx := 0
nTxxxx := 0

_lMxxxxxxx  := .F.
_lNxxxxxxx := .F.

dbSelectArea(cAxxxx)
b13xxx := { || ! Eof() }
nAxx:=RecNo()
dbSeek(xFilial("SE1"))
DBEVAL( { |a| F2xxxxxxxx(nKxxxxx,d1nxxxxx,d1oxxxxx,"TRB",a2kxxxxxx,l13xxxxx) } , b13xxx )
dbGoto(nAxx)
nJxxx :=0

If lBolApi
	If _lMxxxxxxx
		Help(" ",1,"CAD_DESAT_INI",, STR0179 + CRLF + CRLF + STR0180 ,1,,,,,,, { STR0181 }) // "Como este borderô será transmitido automaticamente para o banco selecionado, faz-se necessário que todos os clientes possuam CNPJ/CPF." # Identificamos clientes sem esta informação, logo, os títulos destes clientes não permitirão sua seleção. #"Ajustar campo CNPJ/CPF em base de dados"
	Endif

	If _lNxxxxxxx
		Help(" ",1,"BOLPIX_INI",, STR0185, 1) //"A conta selecionada está configurada para Boleto + PIX, logo, os títulos que estão em situação de cobrança PIX não serão marcados na tela de seleção."
	Endif
Endif

//Ponto de entrada para possibilitar alteracao do V0xxx total do bordero
If ExistBlock ("F060VLTOT")
	nTxxxx:= ExecBlock("F060VLTOT",.F.,.F.,{nTxxxx})
EndIf

If !lQxxxxxxx
	//Faz o calculo automatico de dimensoes de objetos
	oSize := FwDefSize():New(.T.)

	oSize:lLateral := .F.
	oSize:lProp	:= .T. // Proporcional

	oSize:AddObject( "1STROW" ,  100, 08, .T., .T. ) // Totalmente dimensionavel
	oSize:AddObject( "2NDROW" ,  100, 92, .T., .T. ) // Totalmente dimensionavel

	oSize:aMargins := { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3

	oSize:Process() // Dispara os calculos

	a1stRow :=	 {	oSize:GetDimension("1STROW","LININI"),;
					oSize:GetDimension("1STROW","COLINI"),;
					oSize:GetDimension("1STROW","LINEND"),;
					oSize:GetDimension("1STROW","COLEND")}

	a2ndRow := {	oSize:GetDimension("2NDROW","LININI"),;
					oSize:GetDimension("2NDROW","COLINI"),;
					oSize:GetDimension("2NDROW","LINEND"),;
					oSize:GetDimension("2NDROW","COLEND")}

	DEFINE MSDIALOG oIxxx TITLE STR0047 From oSize:aWindSize[1],oSize:aWindSize[2] to oSize:aWindSize[3],oSize:aWindSize[4] OF oMainWnd PIXEL // "Bordero de Cobran‡a"
	oIxxx:lMaximized := .T.

	nTop		:= a1stRow[1] + ((a1stRow[3] - a1stRow[1]) % 2) + 1
	nBottom	:= a1stRow[1] + ((a1stRow[3] - a1stRow[1]) / 2) + 1

	////////
	// Panel
		@ a1stRow[1], a1stRow[2] To a1stRow[3], a1stRow[4] PIXEL OF oIxxx
		@ nTop, a1stRow[2] + 005 Say STR0023 FONT oIxxx:oFont PIXEL Of oIxxx // "Border“ N§"
		If l27xxxxx
			@ nTop, a1stRow[2] + 060 Say cIxxxxx Picture "@!" COLOR CLR_HBLUE  PIXEL Of oIxxx
		Else
			@ nTop, a1stRow[2] + 060 Say cIxxxxx Picture "@!" PIXEL Of oIxxx FONT oBxx
		EndIf

		@ nBottom, a1stRow[2] + 005 Say STR0048  PIXEL Of oIxxx //"V0xxx Total:"
		@ nBottom, a1stRow[2] + 060 Say oExxxx VAR nTxxxx Picture cYxxxxxxxx SIZE 60,8  PIXEL Of oIxxx
		@ nBottom, a1stRow[2] + 150 Say STR0049  PIXEL Of oIxxx //"Quantidade:"
		@ nBottom, a1stRow[2] + 200 Say oLxxx VAR n1lxxxx Picture "@E 99999" SIZE 50,8  PIXEL Of oIxxx
	// Panel
	////////

	//////////////
	// Mark Browse
	   	IF l26xxxxx
	   		aQxxxxx:= ExecBlock("F060COL",.F.,.F.,{aQxxxxx})
	   	EndIf

		oMxxx := MsSelect():New(cAxxxx,"E1_OK","!E1_SALDO",aQxxxxx,@lMxxxxxx,@c4xxxx,{a2ndRow[1],a2ndRow[2],a2ndRow[3],a2ndRow[4]})

		oMxxx:bMark := {| | F4xxxxxxx(c4xxxx,lMxxxxxx,oExxxx,oLxxx,o1dxxxxxx,l2txxxxxx,nKxxxxx,l13xxxxx)}
		oMxxx:oBrowse:lhasMark = .t.
		oMxxx:oBrowse:lCanAllmark := .t.
		oMxxx:bAval	:= {||F8xxxxxxxx(c4xxxx,oExxxx,oLxxx,o1dxxxxxx,nKxxxxx,l13xxxxx,a2kxxxxxx,l2txxxxxx)}
		oMxxx:oBrowse:bAllMark := { || F7xxxxxxxxxx(c4xxxx,oExxxx,oLxxx,o1dxxxxxx,nKxxxxx,l13xxxxx,a2kxxxxxx,,,l2txxxxxx) }
	// Mark Browse
	//////////////

	Aadd( a23xxxx, {"S4WB005N",{ || F6xxxxxxx() }, OemToAnsi(STR0078)+" "+OemToAnsi(STR0013), OemToAnsi(STR0078)} )

	If IsPanelFin()
		ACTIVATE MSDIALOG oIxxx ON INIT (FaMyBar(oIxxx,;
		{|| nJxxx := 1,If(ABS(nTxxxx)>0,oIxxx:End(),Help(" ",1,"FA060VALOR"))},;
		{|| nJxxx := 2,oIxxx:End()},a23xxxx),oMxxx:oBrowse:Refresh())
	Else
		ACTIVATE MSDIALOG oIxxx ON INIT (MayIUseCode("SE1"+xFilial("SE1")+cIxxxxx),EnchoiceBar(oIxxx,;
		{|| nJxxx := 1,If(ABS(nTxxxx)>0,oIxxx:End(),Help(" ",1,"FA060VALOR"))},;
		{|| nJxxx := 2,oIxxx:End()},,a23xxxx),oMxxx:oBrowse:Refresh()) CENTERED

	Endif

	SetKey(16,b14xxx)
Else
	nJxxx := 1
EndIf

If !Empty(a2kxxxxxx)
	aEval(a2kxxxxxx, {|e| UnLockByName(e,.T.,.F.) } ) // Libera Lock
Endif

Return nJxxx

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F4xxxxxxxx³ Autor ³ Paulo Boschetti		  ³ Data ³ 25/08/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula V0xxx liquido T¡tulos a serem descontados na TRANSF³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ F4xxxxxxxx(ExpC,ExpN)												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC	= Formula														  ³±±
±±³			 ³ ExpN	= V0xxx a ser calculado 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F4xxxxxxxx(c28xxxxx,n10xxxxx)
Local xCxx:=" "

If Empty(c28xxxxx)
	Return .t.
Endif

xCxx:=Formula(c28xxxxx)

If Valtype(xCxx)!="N" .or. Valtype(xCxx)="U"
	Help(" ",1,"FA060NOFOR")
	Return .F.
	n10xxxxx := 0
Endif

If Valtype(xCxx)="N" .or. Valtype(xCxx)!="U"
	n10xxxxx:=0
	n10xxxxx:=Formula(c28xxxxx)
Endif

Return .t.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F5xxxxxxxx³ Autor ³ Paulo Boschetti	    ³ Data ³ 25/08/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula V0xxx liquido T¡tulos a serem descontados no BORD  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ F5xxxxxxxx(ExpC,ExpD1,ExpD2,ExpN)						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data Inicial 									  ³±±
±±³			 ³ ExpD2 = Data Final										  ³±±
±±³			 ³ ExpC	= Formula											  ³±±
±±³			 ³ ExpN	= V0xxx a ser calculado 		    				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F5xxxxxxxx(c28xxxxx,d1nxxxxx,d1oxxxxx,n10xxxxx,cIxxxxx)

Local cAxxxx := Alias(),n2xx:=0,xCxx:=" ",lYxxxx:=.t.,l7xx:=.T.
LOCAL n24xxxx := SM0->(RecNo())

//--- Tratamento Gestao Corporativa
Local l10xxxx   := Iif( lGxxxxxxx, FWSizeFilial() > 2, .F. )	// Indica se usa Gestao Corporativa
//
Local c2uxxxxxx := IIF( l10xxxx , FwFilial("SE1") , xFilial("SE1") )

If Empty(c28xxxxx)
	Return .t.
Endif

cIxxxxx := Iif(Empty(cIxxxxx),Space(6),cIxxxxx)

dbSelectArea("TRB")
nOrdem:=IndexOrd()
n2xx:=Recno()

dbSelectArea("SM0")
dbSeek(cEmpAnt+cFilDe,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico se o arquivo est  compartilhado (Empty(xFilial("SE1"))) pois   ³
//³ se for, nÆo posso comparar com M0_CODFIL (que nunca sera vazio) sob pena³
//³ de nÆo validar a formula.                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !EOF() .And. M0_CODIGO == cEmpAnt .and. ;
		IIF( Empty( c2uxxxxxx ), .T., IIf( lGxxxxxxx, FWGETCODFILIAL, SM0->M0_CODFIL ) <= cFilAte)

	cFilAnt := IIf( lGxxxxxxx, FWGETCODFILIAL, SM0->M0_CODFIL )

	dbSelectArea("TRB")
	dbGoTop()
	While !Eof()
		If E1_VENCREA > d1oxxxxx .And. E1_VENCREA < d1nxxxxx
			dbSkip()
			Loop
		EndIf

		dbSelectArea("SE1")
		dbGoto(TRB->RECSE1)
		dbSelectArea("TRB")
		If E1_OK == c4xxxx .and. SE1->E1_SITUACA $ "0FG"
			xCxx:=Formula(c28xxxxx)
			If Valtype(xCxx)!="N" .or. Valtype(xCxx)="U"
				Help(" ",1,"FA060NOFOR")
				l7xx := .F.
				Exit
			Else
				If lYxxxx
					lYxxxx:=.f.
					n10xxxxx:=0
				Endif
				n10xxxxx+=Formula(c28xxxxx)
			Endif
		Endif
		dbSkip()
	Enddo

	If Empty( c2uxxxxxx )
		Exit
	Endif
	dbSelectArea("SM0")
	dbSkip()
Enddo
SM0->(dbGoto(n24xxxx))
cFilAnt := IIf( lGxxxxxxx, FWGETCODFILIAL, SM0->M0_CODFIL )
dbSelectArea("TRB")
dbGoto(n2xx)
dbSetOrder(nOrdem)
dbSelectArea(cAxxxx)
Return l7xx

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F6xxxxxxxx³ Autor ³ Eveli Morasco 		  ³ Data ³ 15/06/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a situa‡„o informada esta' correta             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := F6xxxxxxxx									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Retorna .T.= true ou .F.= false						  ³±±
±±³			 ³ ExpC1 = Situa‡„o														  ³±±
±±³			 ³ ExpA1 = Array de situacoes 										  ³±±
±±³			 ³ ExpC2 = Codigo do portador 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F6xxxxxxxx(c13xxxxxx,c1lxxxxx,c1mxxxxx,c26xxxxxx,lKxxx,c29xxxxx,c25xxxx,cYxxxxxx,c14xxxxxx,c2oxxxxxx)

Local l7xx := .T.
Local a15xxx := {}

c13xxxxxx := SubStr(c13xxxxxx,1,1)

//Conteudo de a15xxx
//c13xxxxxx	= Situacao para a qual esta sendo transferido o titulo
//c1lxxxxx	= Banco para o qual esta sendo transferido o titulo
//c1mxxxxx	= Agencia para a qual esta sendo transferido o titulo
//c26xxxxxx	= Conta para a qual esta sendo transferido o titulo
//lKxxx		= Informa se a carteira para a qual esta sendo transferido o titulo eh 2 (descontada) ou 7 (Descontada caucionada)
//c29xxxxx	= Cliente, Loja e Nome do Cliente do titulo
//c25xxxx	=`Prefixo, Numero e Parcela do titulo
//cYxxxxxx	= Situacao de cobranca anterior
//c14xxxxxx	= Numero do contrato bancário
//c2oxxxxxx	= Portador anterior do titulo

a15xxx := {c13xxxxxx,c1lxxxxx,c1mxxxxx,c26xxxxxx,lKxxx,c29xxxxx,c25xxxx,cYxxxxxx,c14xxxxxx,c2oxxxxxx}


If !(c13xxxxxx $ "0FG") .and. (Empty(c1lxxxxx) .Or. Empty(c1mxxxxx) .Or. ;
		Empty(c26xxxxxx))
	Return .F.
End

If c13xxxxxx $ "0FG" .And. (!Empty(c1lxxxxx) .Or. !Empty(c1mxxxxx) .Or. ;
		!Empty(c26xxxxxx))
	If cPaisLoc == "BRA"
	   Return .F.
	Else
	   If !(AllTrim(c1lxxxxx) $ GetMV("MV_CARTEIR"))
		    Return .F.
	   EndIf
	Endif
EndIf

If cPaisLoc <> "BRA"
	If	( !(c13xxxxxx $ "0FG") .and. Fin060IsCx(c1lxxxxx)) .or.;
   		((c13xxxxxx $ "0FG") .and. !Fin060IsCx(c1lxxxxx))
		Help(" ",1,"FA060PORT")
		Return .F.
	EndIf
EndIf

//Verifica Bloqueio da Conta Corrente
If CCBlocked(c1lxxxxx,c1mxxxxx,c26xxxxxx,.F.)
	Return .F.
EndIf

// Consiste se a moeda do banco eh nacional
If FXMultSld()
	l7xx := FXVldBco( c1lxxxxx, c1mxxxxx, c26xxxxxx, SE1->E1_MOEDA )
EndIf

If ExistBlock("F060OK")
	l7xx := ExecBlock("F060OK",.F.,.F.,a15xxx)
	If !l7xx
		Return .F.
	Endif
Endif


If UsaSeqCor()
	cWxxxxxxxx := CTBAVerDia()
Endif
Return (MsgYesNo(OemToAnsi(STR0051),OemToAnsi(STR0052))) // "Confirma Dados ?"###"Aten‡„o"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F3xxxxxxx ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 20/12/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Indica que houve erro na janela - WINDOWS 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F3xxxxxxx()
Help(" ",1,"FA060ERR")
Return 0

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FA061Inver³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 20/12/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inverte marcacoes - Windows										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function F7xxxxxxxxxx(c4xxxx,oExxxx,oLxxx,o1dxxxxxx,nKxxxxx,l13xxxxx,a2kxxxxxx,c2lxxxxxx, l16xxx,l2txxxxxx)
Local n2xx        := TRB->(Recno())
Local l2axxxxx    := ExistBlock("F060DPM")
Local l2bxxxxx    := ExistBlock("F060CPM")
Local l2cxxxxx
Local n8xxx       := 0
Local n12xxx

Local aGxxx       := {}
Local a1yxxxxx    := {}
Local c2nxxxxxx   :=""

Local l2mxxxxxx   := ExistBlock( "FA060VLD" )
Local l7xx        := .T.

Local l1ixxxxxxx  := .F.
Local c2dxxxxx    := ""
Local c2vxxxxxx   := ""
Local l1oxxxx     := _lLxxxxxxx .and. FPxxxxxxxx(,SA6->A6_COD, SA6->A6_AGENCIA, SA6->A6_NUMCON)

n28xxxxxx := 0
Default l16xxx := .T.

dbSelectArea("TRB")
IF l16xxx
	dbSeek(xFilial("SE1",a2xxxxx[1]),.T.)
Endif
While !l16xxx .Or. (!Eof())
	If l16xxx .Or. c2lxxxxxx == Nil
		c2lxxxxxx := "BOR" + xFilial("SE1")+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	Endif

	If lBolApi
		If _lLxxxxxxx
			c2vxxxxxx   := c4xxxx
			c2dxxxxx    := GetAdvFVal("SA1", "A1_CGC" , xFilial("SA1", cFilAnt) + TRB->E1_CLIENTE + TRB->E1_LOJA,1,"",.T.)
			If Empty(c2dxxxxx) .And. !l16xxx
				c4xxxx  := Space(2)
				Help(" ",1,"CAD_DESAT_MKW",, STR0182 + CRLF + CRLF + STR0183 ,1,,,,,,, { STR0181 }) //Como este borderô será transmitido automaticamente para o banco selecionado, faz-se necessário que o cliente possua CNPJ/CPF. #"Identificamos que o cliente está sem essa informação, logo, o título do cliente não será selecionado." #"Informar o CNPJ/CPF no cadastro de clientes."
			ElseIf Empty(c2dxxxxx) .And. l16xxx
				l1ixxxxxxx  := .T.
				c4xxxx      := Space(2)
			Endif
		Endif

		//Não permite a geração bordero para boletos + PIX dos titulos PIX
		If l1oxxxx .And. __FLxxxxxx .And. F713TemPix() 
			If !l16xxx
				c4xxxx := Space(2)
				Help(" ",1,"BOLPIX_MKW",, STR0184, 1) //"A conta selecionada está configurada para Boleto + PIX, logo, este título não pode ser incluído em borderô."
			Else
				c4xxxx := Space(2)		
			Endif	
		Endif
	Endif

	If l2mxxxxxx
		l7xx := ExecBlock( "FA060VLD", .F., .F., { c4xxxx, "TRB" } )
	EndIf

	If l7xx .And. !FINTP01(.F., "TRB") // FINTP01 -> Não considerar quando a origem do titulo for de origem Totvs Incorporação
		If (l16xxx .And. LockByName(c2lxxxxxx,.T.,.F.)) .Or. !l16xxx
			If !l13xxxxx .And. !GetNewPar("MV_ACATIVO",.F.)
				n8xxx := SomaAbat(E1_PREFIXO,E1_NUM,E1_PARCELA,"R",E1_MOEDA,dDataBase,E1_CLIENTE,E1_LOJA,E1_FILIAL,,E1_TIPO)
			Endif
			RecLock("TRB", .F.)
			(l2cxxxxx := IsMark("E1_OK", c4xxxx, lMxxxxxx))
			If l2cxxxxx .Or. lMxxxxxx
				Replace E1_OK With Space(2)
				n12xxx := Ascan(a2kxxxxxx, c2lxxxxxx )
				If n12xxx > 0
					UnLockByName(a2kxxxxxx[n12xxx],.T.,.F.) // Libera Lock
				Endif
			Else
				If (nTxxxx + (E1_SALDO-n8xxx)) <= (nKxxxxx) .Or. Empty(nKxxxxx)
					Replace E1_OK With c4xxxx
					If Ascan(a2kxxxxxx, c2lxxxxxx) == 0
						Aadd(a2kxxxxxx,c2lxxxxxx)
					Endif
				Endif
			Endif
			MsUnLock()
			If E1_OK == c4xxxx
				If TRB->E1_TIPO $ MVABATIM
					nTxxxx	-= E1_SALDO
					If l2axxxxx
						nExxx := ExecBlock("F060DPM",.F.,.F.)
					Else
						nExxx := E1_VENCREA - E1_EMISSAO
					Endif
					n5xxxx	-= ( nExxx * E1_SALDO )
				Else
					nTxxxx	+= (E1_SALDO-n8xxx)
					//Se considerar Acrescimos e Decrescimos
					If mv_par09 == 1
						nTxxxx += E1_SDACRES - E1_SDDECRE
					Endif
					//Calculo de V0xxx Acessorio
					c2nxxxxxx	:= TRB->E1_PREFIXO + TRB->E1_NUM +TRB->E1_PARCELA +TRB->E1_TIPO
					aGxxx		:= GetArea()
					a1yxxxxx	:= SE1->(GetArea())
					dbSelectArea("SE1")
					dbSetOrder(1)
					If _l9xxxxxx .and. SE1->(DbSeek(xFilial("SE1")+c2nxxxxxx))
						nTxxxx += FValAcess(TRB->E1_PREFIXO,TRB->E1_NUM,TRB->E1_PARCELA,TRB->E1_TIPO,TRB->E1_CLIENTE,TRB->E1_LOJA,TRB->E1_NATUREZ, Iif(Empty(TRB->E1_BAIXA),.F.,.T.),"","R",TRB->E1_BAIXA)
					EndIf
					RestArea(a1yxxxxx)
					RestArea(aGxxx)
					If l2axxxxx
						nExxx := ExecBlock("F060DPM",.F.,.F.)
					Else
						nExxx := E1_VENCREA - E1_EMISSAO
					Endif
					n5xxxx	+= ( nExxx * (E1_SALDO-n8xxx) )
				EndIf
				n1lxxxx++
				n28xxxxxx += nExxx
				If nTxxxx != 0
					nTxxxxxxx := n5xxxx / nTxxxx
				Else
					nTxxxxxxx := 0
				EndIf
				If l2txxxxxx
					ExecBlock("F060MARK",.F.,.F.)
				Endif
			Elseif l2cxxxxx
				If TRB->E1_TIPO $ MVABATIM
					nTxxxx	+= (E1_SALDO-n8xxx)
					If l2axxxxx
						nExxx := ExecBlock("F060DPM",.F.,.F.)
					Else
						nExxx := E1_VENCREA - E1_EMISSAO
					Endif
					n5xxxx	+= ( nExxx * E1_SALDO )
				Else
					nTxxxx	-= (E1_SALDO-n8xxx)
					//Se considerar Acrescimos e Decrescimos
					If mv_par09 == 1
						nTxxxx -= E1_SDACRES - E1_SDDECRE
					Endif
					
					//Calculo de V0xxx Acessorio
					c2nxxxxxx	:= TRB->E1_PREFIXO + TRB->E1_NUM +TRB->E1_PARCELA +TRB->E1_TIPO
					aGxxx		:= GetArea()
					a1yxxxxx	:= SE1->(GetArea())
					dbSelectArea("SE1")
					dbSetOrder(1)
					If _l9xxxxxx .and. SE1->(DbSeek(xFilial("SE1")+c2nxxxxxx))
						nTxxxx -= FValAcess(TRB->E1_PREFIXO,TRB->E1_NUM,TRB->E1_PARCELA,TRB->E1_TIPO,TRB->E1_CLIENTE,TRB->E1_LOJA,TRB->E1_NATUREZ, Iif(Empty(TRB->E1_BAIXA),.F.,.T.),"","R",TRB->E1_BAIXA)
					EndIf
					RestArea(a1yxxxxx)
					RestArea(aGxxx)

					If l2axxxxx
						nExxx := ExecBlock("F060DPM",.F.,.F.)
					Else
						nExxx := E1_VENCREA - E1_EMISSAO
					Endif
					n5xxxx	-= ( nExxx * (E1_SALDO-n8xxx) )
				EndIf
				n1lxxxx--
				n28xxxxxx -= nExxx
				if nTxxxx != 0
					nTxxxxxxx := n5xxxx / nTxxxx
				Else
					nTxxxxxxx := 0
				EndIf
			Endif
			n1lxxxx:= Iif(n1lxxxx<0,0,n1lxxxx)
			n28xxxxxx := Iif(n28xxxxxx<0,0,n28xxxxxx)
		Endif
	EndIf
	If l16xxx
		If l1ixxxxxxx
			c4xxxx := c2vxxxxxx
		Endif
		dbSkip()
	Else
		Exit
	Endif
Enddo

If l1ixxxxxxx .And. l16xxx
	Help(" ",1,"CAD_DESAT_INV",, STR0179 + CRLF + CRLF + STR0180 ,1,,,,,,, { STR0181 }) // "Como este borderô será transmitido automaticamente para o banco selecionado, faz-se necessário que todos os clientes possuam CNPJ/CPF." # Identificamos clientes sem esta informação, logo, os títulos destes clientes não permitirão sua seleção. #"Ajustar campo CNPJ/CPF em base de dados"
Endif

// Calcula prazo medio, conforme necessidade.
If l2bxxxxx
	nTxxxxxxx := ExecBlock("F060CPM",.F.,.F., {n28xxxxxx,n1lxxxx,n5xxxx,nTxxxx,nTxxxxxxx})
Endif
TRB->(dbGoto(n2xx))
oExxxx:Refresh()
oLxxx:Refresh()
IF VALTYPE(o1dxxxxxx) == "O"
   o1dxxxxxx:Refresh()
ENDIF
oMxxx:oBrowse:Refresh(.t.)
Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³F8xxxxxxxx ³ Autor ³ Claudio D. de Souza  ³ Data ³ 07/11/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Bloco de marcacoo       			          				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ F8xxxxxxxx()		  										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F8xxxxxxxx(c4xxxx,oExxxx,oLxxx,o1dxxxxxx,nKxxxxx,l13xxxxx,a2kxxxxxx,l2txxxxxx)
Local l7xx 		:= .T.
Local c2lxxxxxx
Local l2mxxxxxx	:= ExistBlock( "FA060VLD" )

c2lxxxxxx := "BOR" + TRB->(xFilial("SE1")+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
// Verifica se o registro nao esta sendo utilizado em outro terminal
//-- Parametros da Funcao LockByName() :
//   1o - Nome da Trava
//   2o - usa informacoes da Empresa na chave
//   3o - usa informacoes da Filial na chave
If LockByName(c2lxxxxxx,.T.,.F.)

	If FINTP01(.T., "TRB") // Restringe o uso do programa Financeiro quando a origem do titulo for de origem Totvs Incorporação
	   l7xx := .F.
	EndIf
	If l7xx .AND. l2mxxxxxx
		l7xx := ExecBlock( "FA060VLD", .F., .F., { c4xxxx, "TRB" } )
	EndIf
	If l7xx
		F7xxxxxxxxxx(c4xxxx,oExxxx,oLxxx,o1dxxxxxx,nKxxxxx,l13xxxxx,a2kxxxxxx,c2lxxxxxx, .F.,l2txxxxxx)
	EndIf

Else
	IW_MsgBox(STR0080,STR0081,"STOP") //"Este titulo está sendo utilizado em outro terminal, não pode ser utilizado neste Borderô"###"Atenção"
	l7xx := .F.
Endif
oMxxx:oBrowse:Refresh(.t.)
Return l7xx

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F4xxxxxxx ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 20/12/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe Valores na tela									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function F4xxxxxxx(c4xxxx,lMxxxxxx,oExxxx,oLxxx,o1dxxxxxx,l2txxxxxx,nKxxxxx,l13xxxxx)
Local nExxx := 0
Local l2cxxxxx
Local n8xxx := 0

If !l13xxxxx
	n8xxx := SomaAbat(E1_PREFIXO,E1_NUM,E1_PARCELA,"R",E1_MOEDA,dDataBase,E1_CLIENTE,E1_LOJA,,,E1_TIPO)
Endif

If (l2cxxxxx := IsMark("E1_OK",c4xxxx,lMxxxxxx))
	If (nTxxxx + E1_SALDO) <= (nKxxxxx) .Or. Empty(nKxxxxx)
		If E1_TIPO $ MVABATIM
			nTxxxx -= E1_SALDO
			If VALTYPE(o1dxxxxxx) == "O"
				If ExistBlock("F060DPM")
					nExxx := ExecBlock("F060DPM",.F.,.F.)
				Else
					nExxx := E1_VENCREA - E1_EMISSAO
				Endif
				n5xxxx	-= ( nExxx * E1_SALDO )
			EndIf
		Else
			nTxxxx += (E1_SALDO-n8xxx)
			//Se considerar Acrescimos e Decrescimos
			If mv_par09 == 1
				nTxxxx += E1_SDACRES - E1_SDDECRE
			Endif
			//Calculo de V0xxx Acessorio
			If _l9xxxxxx
				nTxxxx += FValAcess(E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_LOJA,E1_NATUREZ, Iif(Empty(E1_BAIXA),.F.,.T.),"","R",E1_BAIXA)
			EndIf

			If VALTYPE(o1dxxxxxx) == "O"
				If ExistBlock("F060DPM")
					nExxx := ExecBlock("F060DPM",.F.,.F.)
				Else
					nExxx := E1_VENCREA - E1_EMISSAO
				Endif
				n5xxxx	+= ( nExxx * (E1_SALDO-n8xxx) )
			EndIf
		EndIf
		n1lxxxx++
		n28xxxxxx += nExxx
		If l2txxxxxx
			ExecBlock("F060MARK",.F.,.F.)
		Endif
	Else
		If IsMark("E1_OK",c4xxxx,lMxxxxxx)
			Reclock("TRB",.F.)
			TRB->E1_OK := "  "
			MsUnlock()
		Endif
	Endif
Elseif !l2cxxxxx
	If E1_TIPO $ MVABATIM
		nTxxxx += E1_SALDO
		If VALTYPE(o1dxxxxxx) == "O"
			If ExistBlock("F060DPM")
				nExxx := ExecBlock("F060DPM",.F.,.F.)
			Else
				nExxx := E1_VENCREA - E1_EMISSAO
			Endif
			n5xxxx	+= ( nExxx * E1_SALDO )
		EndIF
	Else
		nTxxxx -= (E1_SALDO-n8xxx)
		//Se considerar Acrescimos e Decrescimos
		If mv_par09 == 1
			nTxxxx -= E1_SDACRES - E1_SDDECRE
		Endif
		//Calculo de V0xxx Acessorio
		If _l9xxxxxx
			nTxxxx -= FValAcess(E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_LOJA,E1_NATUREZ, Iif(Empty(E1_BAIXA),.F.,.T.),"","R",E1_BAIXA)
		EndIf
		If VALTYPE(o1dxxxxxx) == "O"
			If ExistBlock("F060DPM")
				nExxx := ExecBlock("F060DPM",.F.,.F.)
			Else
				nExxx := E1_VENCREA - E1_EMISSAO
			Endif
			n5xxxx	-= ( nExxx * (E1_SALDO-n8xxx) )
	   EndIf
	EndIf
	n1lxxxx--
	n28xxxxxx -= nExxx
	n1lxxxx:= Iif(n1lxxxx<0,0,n1lxxxx)
	n28xxxxxx := Iif(n28xxxxxx<0,0,n28xxxxxx)
Endif
oExxxx:Refresh()
oLxxx:Refresh()
If VALTYPE(o1dxxxxxx) == "O"
	If nTxxxx != 0
		nTxxxxxxx := n5xxxx / nTxxxx
	Else
		nTxxxxxxx := 0
	EndIf
	// Calcula prazo medio, conforme necessidade.
	If ExistBlock("F060CPM")
		nTxxxxxxx := ExecBlock("F060CPM",.F.,.F., {n28xxxxxx,n1lxxxx,n5xxxx,nTxxxx,nTxxxxxxx})
	Endif
	o1dxxxxxx:Refresh()
EndIf
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³f9xxxxxxxx³ Autor ³ Jose Lucas    		  ³ Data ³ 08/04/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Limpa as marcacoes do arquivo (E1_OK)							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ f9xxxxxxxx()															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function f9xxxxxxxx()

If !Empty(TRB->E1_OK)
	Reclock("TRB",.F.)
	TRB->E1_OK := "  "
	MsUnlock()
EndIF

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fAxxxxxxxx³ Autor ³ Bruno Sobieski        ³ Data ³ 11/11/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preenche o campo do clearing dacordo com o clearing do SA6.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fAxxxxxxxx()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fAxxxxxxxx(c16xxxxxx,o2wxxxxxx,aRxxxxx)
If SA6->A6_DIASCOB < 6.AND.SA6->A6_DIASCOB > 0
	c16xxxxxx   := aRxxxxx[SA6->A6_DIASCOB]
ELSEIF SA6->A6_DIASCOB > 5
	c16xxxxxx   := aRxxxxx[6]
Else
	c16xxxxxx   := aRxxxxx[1]
EndIF
o2wxxxxxx:Refresh()
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³f1xxxxx   ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 31/05/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida‡Æo de Banco e situa‡Æo na montagem do bordero       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ f1xxxxx() 	                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function f1xxxxx(c17xxx,c2exxxxx,cZxxxx,c2yxxxxxx,c14xxxxxx, lBolApi, c1cxxxxxxx, c24xxxxxx)
	Local l7xx := .F.

	Default lBolApi    := .F.
    Default c1cxxxxxxx := ""
    Default c24xxxxxx  := ""

	If CarregaSa6(c17xxx,c2exxxxx,cZxxxx,.T.,,.T.) .and. (Substr(c2yxxxxxx,1,1)$"1234567H" .or. ExistBLock("F060SITUAC"))
		l7xx := .T.
	Else
		Help(" ",1,"BORD_TRANS")
	Endif

	If (l7xx .AND. lBolApi .AND. (Empty(c1cxxxxxxx) .OR. Empty(c24xxxxxx)))
        l7xx := .F.
        Help("", 1, "BOLREG", , STR0164, 1,; // #"Sub Conta e Espécie do Boleto devem ser informadas."
            ,,,,,, {STR0165}) // #"Preencha os campos solicitados."
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PE F060VBCO                                                  ³
	//³ Utilizado para validacoes extras do usuario       		     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If l7xx .AND. ExistBlock("F060VBCO")
		l7xx := ExecBlock("F060VBCO",.F.,.F.,{c17xxx,c2exxxxx,cZxxxx,c2yxxxxxx,c14xxxxxx})
	Endif
	// Se Portugal, pega cod. Diario
	If l7xx .and. UsaSeqCor()
		cWxxxxxxxx := CTBAVerDia()
	Endif

	If l7xx .and. FXMultSld()
		l7xx := FXVldBco( c17xxx, c2exxxxx, cZxxxx, n8xxxx, .T. )
	EndIf

Return l7xx

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F5xxxxxxx ³ Autor ³ Claudio D. De Souza   ³ Data ³08.02.01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ tela de pesquisa - WINDOWS 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function F5xxxxxxx(oMxxx, cAxxxx,nExxxxx)
Local 	n18xxx				  ,;
		n26xxxx				  ,;
		c27xxxx
Local a28xxxx :={}
Local a29xxxx := {}
Local cNxxx 		:= ""

DEFAULT  nExxxxx := cAxxxx->(Indexord())

a29xxxx := aClone(FIndPesq("SE1"))//Retorna a descricao do indice posicionado para compor a pesquisa

If ValType(a29xxxx) == "A" .And. Len(a29xxxx) > 0 //Precaucao caso o retorno da rotina tenha algum problema
	a28xxxx := {aClone(a29xxxx[nExxxxx])}
Else
	SIX->(DbSeek("SE1"+Alltrim(STR(nExxxxx))))
	aAdd(a28xxxx,{SIX->DESCRICAO,1})
EndIf

DbSelectArea(cAxxxx)
n18xxx  := Recno()
n26xxxx := TRB->(RecNo())
c27xxxx := TRB->(IndexKey())
// Obtem os campos de pesquisa de cAxxxx, para pesquisar no TRB, pois
// os indice do TRB eh unico (FILIAL+PREFIXO+NUMERO+PARCELA+TIPO) e em
// AxPesqui, o usuario pode escolher a chave desejada.
c27xxxx := cAxxxx + "->(" + c27xxxx + ")"

WndxPesqui(oMxxx:oBrowse,a28xxxx,cNxxx,.F.)


oMxxx:oBrowse:Refresh(.T.)

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FBxxxxxxxxx³ Autor ³ Mauricio Pequim Jr   ³ Data ³ 06.08.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ F0xxxxx                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FBxxxxxxxxx(n2xx)

Local a2zxxxxxx
Local nI
Local a2fxxxxx := {}
Local l1jxxxxxxx := ExistBlock("F060LEGEN" )
Local a2gxxxxx := {}
Local aDxx     := {}
Local u2hxxxxx := {}

a2gxxxxx := {	{"ENABLE"		, 	STR0063	},;	// "Titulo em Carteira"
		  		{"DISABLE"		, 	STR0064	},;	//"Titulo Transferido"
		   		{"BR_AZUL"		,   STR0065	},;	//"Titulo Baixado"
		  		{"BR_AMARELO"	, 	STR0073	} } //"Titulo Protestado"

IF hasSmartx()
	a2gxxxxx[1][2] := "Em Carteira"
	a2gxxxxx[2][2] := "Transferido"
	a2gxxxxx[3][2] := "Baixado"
	a2gxxxxx[4][2] := "Protestado"
ENDIF

If l1jxxxxxxx
	aDxx := aClone(ExecBlock( "F060LEGEN", .f., .f. ))

	If Len(aDxx) >= Len(a2gxxxxx)
		a2gxxxxx := aClone(aDxx)
	EndIf
EndIf

//____________________________________________________________________________________________________________________
//|Ponto de Entrada implementado para que o usuario possa customizar as cores e legendas de situacao dos titulos      |
//|                                                                                                                   |
//| "F060CORES"                                                                                                       |
//| Devera retornar um Array Bi-Dimensional de 3 Colunas sendo:                                                       |
//| [n2xx][1] Logica do status                                                                                        |
//| [n2xx][2] Picture                                                                                                 |
//| [n2xx][3] Descricao da Legenda                                                                                    |
//|____________________________________________________________________________________________________________________

If ExistBlock("F060CORES")
	aAdd(a2fxxxxx, "ENABLE")
	aAdd(a2fxxxxx, "BR_AZUL")
	aAdd(a2fxxxxx, "BR_LARANJA")
	aAdd(a2fxxxxx, "BR_BRANCO")
	aAdd(a2fxxxxx, "BR_PRETO")
	aAdd(a2fxxxxx, "BR_MARROM")
	aAdd(a2fxxxxx, "BR_PINK")
	aAdd(a2fxxxxx, "BR_CINZA")
	aAdd(a2fxxxxx, "BR_AMARELO")
	aAdd(a2fxxxxx, "LIGHTBLU")
	aAdd(a2fxxxxx, "DISABLE")

	a2zxxxxxx := ExecBlock("F060CORES", .F., .F., a2gxxxxx)
	If ValType(a2zxxxxxx) == "A"
		For nI := 1 To Len(a2zxxxxxx)
			If ValType(a2zxxxxxx[nI][1])# "U" .And. ValType(a2zxxxxxx[nI][2])# "U" .And. ValType(a2zxxxxxx[nI][3])# "U"
				If aScan(a2fxxxxx, a2zxxxxxx[nI][2]) # 0 .And. !Empty(a2zxxxxxx[nI][3])
					aAdd(a2gxxxxx, { a2zxxxxxx[nI][2], a2zxxxxxx[nI][3] })
					// adiciona no array u2hxxxxx
                    AAdd(u2hxxxxx, { a2zxxxxxx[nI][1], a2zxxxxxx[nI][2], a2zxxxxxx[nI][3] })
				EndIf
			EndIf
		Next
	EndIf
Endif

If n2xx = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	Aadd(u2hxxxxx, { 'Empty(E1_PORTADO) .AND. E1_SALDO>0 .AND. E12xxxxxxx == "F"', a2gxxxxx[4][1], a2gxxxxx[4][2] } )//"Titulo Protestado"
	Aadd(u2hxxxxx, { 'E12xxxxxxx == "0" .AND. E1_SALDO>0', a2gxxxxx[1][1], a2gxxxxx[1][2] } )// "Titulo em Carteira"
	Aadd(u2hxxxxx, { 'E12xxxxxxx <> "0" .and. E1_SALDO>0', a2gxxxxx[2][1], a2gxxxxx[2][2] } )//"Titulo Transferido"
	Aadd(u2hxxxxx, { 'E1_SALDO=0', a2gxxxxx[3][1], a2gxxxxx[3][2] } )//"Titulo Baixado"
Else
	BrwLegenda(STR0005,STR0062,a2gxxxxx)  // "Legenda"
Endif

Return u2hxxxxx

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FCxxxxxxxx³ Autor ³Julio Cesar            ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o banco eh caixa do Loja                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx												 			   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION FCxxxxxxxx(cExx)

Local l7xx	:=	.F.

If (cExx $ GetMv("MV_CARTEIR") ) .Or. (GetMV("MV_CXLJFIN",,.F.) .And. !Empty(Tabela("23",cExx,.F.)) .or. cExx $ space(len(cExx)) )
	l7xx	:=	.T.
Endif

Return l7xx

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F6xxxxxxx ³ Autor ³ Cristiano Denardi     ³ Data ³22.02.05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Visualiza Titulo a partir da tela de Bordero				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx	 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function F6xxxxxxx()

Local aGxxx 		:= GetArea()
Local c2axxxx		:= cFilAnt
Private cCadastro 	:= OemToAnsi( STR0013 )

DbSelectArea("SE1")
DbSetOrder(1)
If DbSeek(  TRB->E1_FILIAL + TRB->E1_PREFIXO + TRB->E1_NUM + TRB->E1_PARCELA + TRB->E1_TIPO )
	cFilAnt := TRB->E1_FILIAL

	AxVisual( "SE1", SE1->( Recno() ), 2 )

	cFilAnt := c2axxxx
Endif

RestArea( aGxxx )
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³F061AtuAgr³ Autor ³ Claudio D. de Souza   ³ Data ³22.02.05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza data de vencto. dos registros agregados			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx / FINA590										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FDxxxxxxxxx()
Local cNxxxx
Local d2ixxxxx := SE1->E1_VENCREA
Local a1yxxxxx := SE1->(GetArea())
Local aGxxx    := GetArea()

// Atualiza tambem os registros agregados
If !( SE1->E1_TIPO $ MVRECANT+"/"+MV_CRNEG)
	dbSetOrder(1)
	cNxxxx := xFilial("SE1") + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA)
	MsSeek(cNxxxx)
	While SE1->(!EOF()) .And. SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA) == cNxxxx
		If SE1->E1_TIPO $ MVABATIM +"/"+MVIRABT+"/"+MVINABT   // AB-/IR-/IN-
			RecLock("SE1" ,.F.)
			SE1->E1_VENCREA := d2ixxxxx
			MsUnlock()
		EndIf
		SE1->(dbSkip())
	Enddo
Endif

SE1->(RestArea(a1yxxxxx))
RestArea(aGxxx)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³21/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()

Local lLxxxxxxxxx as logical        
Local aRotina := {}

lLxxxxxxxxx := .T.

aRotina := {{ STR0001 , "AxPesqui"    , 0 , 1,,.F.},;  // "Pesquisar"
                	{ STR0003 , "F0xxxxxxxx"  , 0 , 3},;  // "Border“"
                	{ STR0187 , "F1xxxxxxx"   , 0 , 3, 0,,,,, lLxxxxxxxxx},;  // "Cancelamento de Borderô"
                 	{ STR0062 , "FBxxxxxxxxx" , 0 , 2,,.F.,,,, lLxxxxxxxxx}}   //"Legenda"

//Motor de Retenções
If __l3xxxxx
	aAdd( aRotina, { STR0129,"FINCRET('SE1')"   , 0, 9}) //'Consulta de Retenções'
Endif
Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³F2xxxxxx ³ Autor ³ Pedro Pereira Lima    ³ Data ³ 02/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe mensagem após validar os dados para cobrança via     ³±±
±±³          ³ bordero                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ F2xxxxxx (n10xxxxx,nTxxxx) 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ n10xxxxx											          ³±±
±±³			 ³ nTxxxx 													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ F0xxxxx													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

FUNCTION F2xxxxxx (n10xxxxx,nTxxxx)

      If n10xxxxx < 0 .Or. n10xxxxx > nTxxxx
      	MsgAlert(STR0082) //"V0xxx de desconto não pode ser maior que o V0xxx do crédito!"
      ENDIF

RETURN (n10xxxxx > 0 .And. n10xxxxx <= nTxxxx)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³F3xxxxxx   ³ Autor ³ Marcelo Celi Marques ³ Data ³ 04.04.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada semi-automatica utilizado pelo gestor financeiro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ F0xxxxx                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F3xxxxxx(a19xxx)

	cRotinaExec := "F0xxxxx"
	ReCreateBrow("SE1",FinWindow)
	F0xxxxx(a19xxx[1] /*nPosRotina*/ )
	ReCreateBrow("SE1",FinWindow)
	dbSelectArea("SE1")

	INCLUI := .F.
	ALTERA := .F.

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FExxxxxxxx   ºAutor  ³Leandro Sousa    º Data ³  21/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Funçao para que seja possivel a validaçao de usuario na te±±
±±º          ³ tela de bordero                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FExxxxxxxx(cIxxxxx, c1lxxxxx,c1mxxxxx,c26xxxxxx,c13xxxxxx,d1nxxxxx,d1oxxxxx,nKxxxxx,n8xxxx,c14xxxxxx,d1hxxxx,d1pxxxxx,cRxxxx,c1ixxxx)

Local l7xx:= .T.
Local l30xxxxxx := ExistBlock("F060VLOK")

If l30xxxxxx
	l7xx := ExecBlock("F060VLOK",.F.,.F.,{cIxxxxx, c1lxxxxx,c1mxxxxx,c26xxxxxx,c13xxxxxx,d1nxxxxx,d1oxxxxx,nKxxxxx,n8xxxx,c14xxxxxx,d1hxxxx,d1pxxxxx,cRxxxx,c1ixxxx})
Endif

Return l7xx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ f7xxxxxxx  ³ Autor ³ Carlos Eduardo Chigres      ³ Data ³ 20/06/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realizar SELECT sobre SE1, apos o acionamento de f6xxxxxx, para    ³±±
±±³          ³ levantamento de tipos CHEQUES. Apresenta o resultado sob a forma   ³±±
±±³          ³ de MsSelect, permitindo apenas 1 selecao para a transferencia.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Params   ³                                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Ponteiro (Recno) de SE1 para o processamento da Transferencia      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³          Manutencoes efetuadas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function f7xxxxxxx()

//--- Retorno !!
Local n1axxx  := 0   // Manter essa inicializacao

//--- Ambiente
Local a2bxxxx := GetArea()
Local aFxx    := SX3->( GetArea() )

//--- MsSelect
Local o1bxxx
Local oMxxx

//--- Genericas
Local nX          := 1
Local nGxx        := 1
Local c1cxxx      := " "
Local c2cxxxx     := ""
Local cMxxxxxxxxx := " "
Local cUxxxx      := MVPROVIS+"/"+MVRECANT+"/"+MV_CRNEG+"/"+MVENVBCOR
Local aQxxxxx     := {}
Local a2dxxxx     := {}

Local c31xxxxxx := GetNextAlias()

//--- MsSelect
Private c4xxxx  := GetMark()
Private l2exxxx := .F.
Private n2fxxxx := 0

cUxxxx	:=	StrTran(cUxxxx,',','/')
cUxxxx	:=	StrTran(cUxxxx,';','/')
cUxxxx	:=	StrTran(cUxxxx,'|','/')
cUxxxx	:=	StrTran(cUxxxx,'\','/')

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Certifico de que o TRB esta fechado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select( c31xxxxxx ) > 0
   (c31xxxxxx)->( dbCloseArea() )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do array aQxxxxx, para o MsSelect, e um auxiliar para a criacao de TRB ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(2)

DbSeek( "E1_OK" )
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_VALOR")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_BCOCHQ")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_AGECHQ")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_CTACHQ")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

If cPaisLoc == "ARG"
	dbSeek( "E1_POSTAL" )
	Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
	Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )
Endif

DbSeek("E1_PORTADO")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_NUM")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_PREFIXO")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_PARCELA")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_TIPO")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_MOEDA")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_VLCRUZ")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_CLIENTE")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_LOJA")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

DbSeek("E1_VENCTO")
Aadd( aQxxxxx, { X3_CAMPO , "", Alltrim( X3Titulo() ), SX3->X3_PICTURE } )
Aadd( a2dxxxx, { X3_CAMPO , X3_TIPO, X3_TAMANHO, X3_DECIMAL } )

Aadd( a2dxxxx, { "RECSE1", "N" ,14 ,0  } )

//--- Retorna estado original de SX3
RestArea( aFxx )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selecao dos registros de CHEQUES ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->( DbSetOrder(7) )
//--- E1_FILIAL+DTOS(E1_VENCREA)+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA

c1cxxx := "SELECT "

For nX := 1	To Len( a2dxxxx ) - 1
	c1cxxx += a2dxxxx[nX][1] + ","
Next nX

c1cxxx += " R_E_C_N_O_  RECNO "
c1cxxx += " FROM " + RetSqlName("SE1")
c1cxxx += " WHERE E1_FILIAL = '" + xFilial("SE1") + "'"

c1cxxx += " AND D_E_L_E_T_ = ' ' AND ( "

cMxxxxxxxxx := Substr( MVCHEQUES, 1, 3 )
//--- Apenas Tipos Cheques interessam
For nX := 1 TO Len( MVCHEQUES ) Step 4

	c1cxxx += " E1_TIPO = '" + cMxxxxxxxxx + "'"

	If nX + 2 <> Len( MVCHEQUES )
		c1cxxx += " OR "
		cMxxxxxxxxx := Substr( MVCHEQUES, nX + 4, 3 )
	EndIf

Next nX

c1cxxx += ")"

If !Empty( MVPROVIS ) .Or. !Empty( MVRECANT ) .Or. !Empty( MV_CRNEG ) .Or. !Empty( MVENVBCOR )
	c1cxxx += "  AND E1_TIPO NOT IN " + FormatIn( cUxxxx, '/' )
Endif

c1cxxx += " AND E1_SALDO > 0 "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Requisitos de Entidades Bancarias - variaveis preenchidas em f6xxxxxx ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( cAxxxxx )

   If cPaisLoc == "ARG" .and. !Empty( cDxxxxx )

       c1cxxx += " AND E1_POSTAL = '" + cDxxxxx + "'"

   EndIf

Else

    c1cxxx += " AND E1_BCOCHQ = '" + cAxxxxx + "'"
    c1cxxx += " AND E1_AGECHQ = '" + cBxxxxx + "' "

EndIf

c1cxxx += " ORDER BY " + SQLORDER(SE1->(IndexKey()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Geracao e Abertura de Temporario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
c1cxxx := ChangeQuery( c1cxxx )

MsAguarde( { | | dbUseArea(.T., "TOPCONN", TCGenQry(,,c1cxxx), c31xxxxxx, .T., .T.) },STR0092,STR0093 ) //"Por favor aguarde"###"Seleccionando registros en el Servidor..."

For nX := 1 TO Len( a2dxxxx ) - 1

	If a2dxxxx[nX][2] != 'C'
       TCSetField( c31xxxxxx , a2dxxxx[nX][1], a2dxxxx[nX][2], a2dxxxx[nX][3], a2dxxxx[nX][4] )
	Endif

Next nX

DbSelectArea( c31xxxxxx )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Migra registros do resultado do Select para um TRB ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa( {|| c2cxxxx := a8xxxxxxx( a2dxxxx, c31xxxxxx ) } )

//--- Remove o resultado da QUERY
DbSelectArea( c31xxxxxx )
DbCloseArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Precisa verificar o que resultou do processo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( c2cxxxx )
dbGoTop()

If BOF() .And. EOF()

   HELP(" ",1,"NORECS")

Else

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Montagem da MSSELECT ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   DEFINE MSDIALOG o1bxxx TITLE OemToAnsi( STR0094) From 9,0 TO 28,80   // "Cheques"

       oMxxx := MsSelect():New( c2cxxxx, "E1_OK", "", aQxxxxx, @l2exxxx, @c4xxxx, { 15, 01, 143, 315 } )

       // oMxxx:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT // Somente Interface MDI

	   oMxxx:bMark := { || a5xxxxxx( c4xxxx, lMxxxxxx ) }
       oMxxx:oBrowse:lHasMark     := .T.
       oMxxx:oBrowse:lCanAllmark  := .F.

   ACTIVATE MSDIALOG o1bxxx ON INIT (EnchoiceBar( o1bxxx, {|| nGxx := 1, If( a4xxxxxx(), o1bxxx:End(), nGxx := 0 ) }, {|| nGxx := 0, o1bxxx:End() },, )) CENTERED

   If nGxx == 1

      dbSelectArea( c2cxxxx )

      dbGoTop()

      While !EOF()

         If (c2cxxxx)->E1_OK == c4xxxx
            nGxx := 99
            EXIT
         EndIf

         dbSkip()

      Enddo

      If nGxx == 99
			n1axxx := (c2cxxxx)->RECSE1
      EndIf

   EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Delecao do arquivo Temporario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( c2cxxxx )
dbCloseArea()
FErase( c2cxxxx + GetDBExtension() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura Ambiente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( a2bxxxx )

dbSelectArea( "SE1" )

Return( n1axxx )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ a4xxxxxx  ³ Autor ³Carlos Eduardo Chigres³ Data ³ 28.06.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida toda a operacao de MsSelect, com base no conteudo   ³±±
±±³          ³ da variavel n2fxxxx. Somente 1 titulo deve ser selecionado.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MsSelect de afa061EBan()                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function a4xxxxxx()

Local l7xx := ( n2fxxxx == 1 )

  If !l7xx

     Aviso( OemToAnsi(STR0081), OemToAnsi(STR0095) , {'Ok'} )  // Atencao # "Selecione apenas 01 Cheque para completar a operação."

  EndIf

Return( l7xx )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ a5xxxxxx  ³ Autor ³Carlos Eduardo Chigres³ Data ³ 28.06.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que incrementa ou decrementa a variavel n2fxxxx,    ³±±
±±³          ³ a ser usada na validacao da MsSelect (somente 1 marcado).  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MsSelect de f7xxxxxxx()                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function a5xxxxxx( c4xxxx, lMxxxxxx )

Local l7xx := .T.
Local l2cxxxxx

If (l2cxxxxx := IsMark("E1_OK",c4xxxx,lMxxxxxx))

   n2fxxxx ++

Else

   n2fxxxx --

EndIf

Return( l7xx )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ a8xxxxxxx  ³ Autor ³ Carlos Eduardo Chigres      ³ Data ³ 20/06/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ A partir do resultado da QUERY, montar o TRB para apresentacao     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Params   ³ Lista de Campos do SELECT ; Alias resultante do Select             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Nome do Alias do Arquivo Temporario, a ser usado no MsSelect       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³          Manutencoes efetuadas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function a8xxxxxxx( aQxxxxx, c2jxxxxx )

//--- Genericas
Local nX        := 1
Local n32xxxxxx := 1

//--- Retorno da funcao
Local c2gxxxx  := GetNextAlias()

//--- Retorno para ser removido
_oRxxxxxxxx	:= FwTemporaryTable():New(c2gxxxx)
_oRxxxxxxxx:SetFields(aQxxxxx)
_oRxxxxxxxx:AddIndex("1",{"E1_NUM","E1_PREFIXO","E1_PARCELA","E1_TIPO","E1_CLIENTE","E1_LOJA"})

dbSelectArea( c2gxxxx )

dbSelectArea( c2jxxxxx )

ProcRegua( Reccount() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Migra registros da QRY para TRB ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !(c2jxxxxx)->( Eof() )

   dbSelectArea( c2gxxxx )

   RecLock( c2gxxxx, .T. )

	For nX := 2	To Len( aQxxxxx )

        // Verifica a existencia do Campo do Select no TRB
		n32xxxxxx := (c2jxxxxx)->( FieldPos( aQxxxxx[nX][1] ) )

		If n32xxxxxx > 0
           (c2gxxxx)->( FIELDPUT( FieldPos(aQxxxxx[nX][1]),(c2jxxxxx)->(FIELDGET(n32xxxxxx) ) ) )
        Else
			(c2gxxxx)->RECSE1 := (c2jxxxxx)->RECNO
		EndIf

	Next nX

   MsUnLock()

   dbSelectArea( c2jxxxxx )
   IncProc( OemToAnsi( STR0096 ) )   // "Preparando Arquivo Temporário ..."
   dbSkip()

EndDo

dbSelectArea( c2gxxxx )

Return( c2gxxxx )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ f6xxxxxx	³ Autor ³ Carlos Eduardo Chigres ³ Data ³ 27.06.12 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Seleciona Banco / Agencia / Conta / Cod. Postal             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Logico, validando os parametros informados                  ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametro ³ Nenhum                                                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ f6xxxxxx()                            					   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localizacao Argentina									   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function f6xxxxxx()

//--- Retorno
Local l7xx := .F.

//--- Ambiente
Local a2bxxxx  := GetArea()

//--- Genericas
Local n11xxxxx := 8
Local nPxxxxx  := 5
Local nJxxx    := 0

//--- Tela
Local oHxx
Local o1dxxx

cAxxxxx := Criavar("E1_BCOCHQ")
cBxxxxx := Criavar("E1_AGECHQ")
cCxxxxx := Criavar("E1_CTACHQ")

If cPaisLoc == "ARG"
	cDxxxxx := Criavar("E1_POSTAL")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pergunte construido via Dialog ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oHxx FROM 143,145 TO 158,190 TITLE OemToAnsi(STR0097) //"Entidades Bancarias"

       oHxx:lMaximized := .F.
       o1dxxx := TPanel():New(00,00,'',oHxx,, .T., .T.,, ,00,00)
       o1dxxx:Align := CONTROL_ALIGN_ALLCLIENT

       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Metade Superior - Variaveis Relativas ao Banco de Deposito ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       @ 000+nPxxxxx,003+n11xxxxx TO 075+nPxxxxx,163+n11xxxxx OF o1dxxx  PIXEL

       @ 011+nPxxxxx,010+n11xxxxx SAY STR0098 SIZE 55, 7 OF o1dxxx PIXEL //"Banco Cheque:"

       @ 009+nPxxxxx,060+n11xxxxx MSGET cAxxxxx	F3 "FJNCON" Picture "@!" Valid VerFJN("cAxxxxx") SIZE 17, 10 OF o1dxxx Hasbutton PIXEL

       @ 026+nPxxxxx,010+n11xxxxx SAY STR0099 SIZE 55, 7 OF o1dxxx PIXEL //"Agencia Cheque:"

       @ 024+nPxxxxx,060+n11xxxxx MSGET cBxxxxx	Picture "@!" Valid VerFJN("cBxxxxx") SIZE 32, 10 OF o1dxxx PIXEL

       @ 042+nPxxxxx,010+n11xxxxx SAY STR0100 SIZE 55, 7 OF o1dxxx PIXEL //"Conta Cheque:"

       @ 040+nPxxxxx,060+n11xxxxx MSGET cCxxxxx	Picture PesqPict("SE8","E8_CONTA") SIZE 47, 10 OF o1dxxx PIXEL READONLY

       @ 058+nPxxxxx,010+n11xxxxx SAY STR0101 SIZE 55, 7 OF o1dxxx PIXEL //"Codigo Postal:"

       @ 056+nPxxxxx,060+n11xxxxx MSGET cDxxxxx	Picture "9999" Valid VerFJN("cDxxxxx") SIZE 47, 10 OF o1dxxx PIXEL

      DEFINE SBUTTON FROM 090, 100 TYPE 1 ENABLE ACTION ( nJxxx := 1 , oHxx:End() ) OF o1dxxx
      DEFINE SBUTTON FROM 090, 130 TYPE 2 ENABLE ACTION oHxx:End() OF o1dxxx

ACTIVATE MSDIALOG oHxx CENTERED

If nJxxx == 1

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Critica dos paramentros - validando um Return True ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If !( Empty( cAxxxxx ) .And. Empty( cBxxxxx ) ) .Or. !Empty( cDxxxxx )

      l7xx := .T.

   Else

      Aviso( OemToAnsi(STR0081) , OemToAnsi(STR0103) , {'Ok'} )  // Atencao # "Nenhuma seleção foi efetuada."

   EndIf

Else

    Aviso( OemToAnsi(STR0081) , OemToAnsi(STR0103) , {'Ok'} )  // Atencao # "Nenhuma seleção foi efetuada."

EndIf

RestArea( a2bxxxx )

Return( l7xx )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ F9xxxxxxx³ Autor ³ Andrea V. Santiago    ³ Data ³ 24/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Seleciona titulos com borderos de imposto com PCC acumulado³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Retorna um array com os titulos encontrados (a33xxxxxx)	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F9xxxxxxx( )
Local nNxxxxx		:= SE1->(Recno())
Local a33xxxxxx		:= 	Array( 6 )
Local c1cxxx		:= ''
Local c34xxxxxx		:=	""
Local n2hxxxx		:=	0
Local n1exxx		:=	0
Local n1fxxx		:=	0
Local n2ixxxx		:=	0
Local l1cxxxxx		:=	.F.
Local nQxxxxxx		:=	0
Local aGxxxx		:=	{}
Local n1bxxxxx		:=	0
Local l14xxxxxxx	:=	.F.
Local n1pxxxxxx		:=	0
Local lHxxxx		:=	.F.
Local lIxxxx		:=	.F.
Local l1qxxxxxx		:=	.F.
Local nI			:=	0
Local n2jxxxx		:=	0
Local nZxxxxxxx		:=	0

dbSelectArea("SE1")

c34xxxxxx := GetNextAlias()

c1cxxx := " SELECT E1_VALOR,E1_PIS,E1_COFINS,E1_CSLL,E1_IRRF,E1_SABTPIS,E1_SABTCOF,E1_SABTCSL,E1_SALDO,E1_TIPOLIQ,"
c1cxxx += " E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_LOJA,E1_NATUREZ,E1_MOEDA,E1_TXMOEDA,E1_VENCREA, "
c1cxxx += " R_E_C_N_O_ RECNO FROM "
c1cxxx += RetSqlName( "SE1" ) + " SE1 "
c1cxxx += " WHERE E1_FILIAL Between '" + cFilDe + "' AND '"+ cFilAte + "'"
c1cxxx += " AND E1_NUMBOR <> ' ' "
c1cxxx += " AND E1_EMISSAO Between '" + DTOS(d1hxxxx) + "' AND '" + DTOS(d1pxxxxx) + "'"
c1cxxx += " AND E1_CLIENTE between '" + cRxxxx        + "' AND '" + c1ixxxx        + "'"

If FunName() == "F0xxxxx"
	c1cxxx += " AND E1_VENCREA between '" + DTOS(d1nxxxxx)+ "' AND '" + DTOS(d1oxxxxx) + "'"
Endif

c1cxxx += " AND E1_MOEDA = "+ str(n8xxxx)

If FunName() == "F0xxxxx"
	c1cxxx += " AND E1_PREFIXO Between '" + c1jxxxx + "' AND '" + c1qxxxxx + "'"
	c1cxxx += " AND E1_NUM between '"     + cSxxxx  + "' AND '" + c1kxxxx  + "'"
Endif

c1cxxx += " AND E1_PORTADO <> ' ' "
c1cxxx += " AND (E1_SABTPIS > 0 OR E1_SABTCOF > 0 OR E1_SABTCSL > 0)"

If !Empty(MVPROVIS) .Or. !Empty(MVRECANT) .Or. !Empty(MV_CRNEG) .Or. !Empty(MVENVBCOR)
	c1cxxx += "   AND E1_TIPO NOT IN " + FormatIn(MVPROVIS+"/"+MVRECANT+"/"+MV_CRNEG+"/"+MVENVBCOR,"/")
	Endif

	If FunName() == "F0xxxxx"
	If mv_par12 == 1	//Seleciona Tipos
		c1cxxx += "   AND E1_TIPO IN " + FormatIn(cUxxxx,"/")
		Endif
   Endif

	c1cxxx += "   AND D_E_L_E_T_ = ' ' "

c1cxxx := ChangeQuery( c1cxxx )

dbUseArea( .T., "TOPCONN", TcGenQry(,,c1cxxx), c34xxxxxx, .F., .T. )

(c34xxxxxx)->(DBGOTOP())

a33xxxxxx	:=	{}
a10xxxxxx	:= Array(7)
a11xxxxxx	:= Array(7)
dVxxxx		:=	CriaVar("E1_BAIXA")

While !(c34xxxxxx)->( Eof())

	nZxxxxxxx	:=	n2hxxxx			:=	n1exxx	:=	n1fxxx	:=	n2ixxxx	:=		n2jxxxx	:=	0
	nQxxxxxx 	:=	If((c34xxxxxx)->E1_MOEDA > 1, If((c34xxxxxx)->E1_TXMOEDA > 0, (c34xxxxxx)->E1_TXMOEDA,RecMoeda(dVxxxx,(c34xxxxxx)->E1_MOEDA)),0)

	If ((c34xxxxxx)->E1_VALOR > (c34xxxxxx)->E1_SALDO) .And. Empty((c34xxxxxx)->E1_TIPOLIQ)
		l1cxxxxx		:=	lSxxxxxx
		aGxxxx		 	:= 	Sel070Baixa( "VL /V2 /BA /RA /CP /LJ /" + MV_CRNEG, (c34xxxxxx)->E1_PREFIXO, (c34xxxxxx)->E1_NUM, (c34xxxxxx)->E1_PARCELA, (c34xxxxxx)->E1_TIPO,;
																			@n1bxxxxx, @l14xxxxxxx, (c34xxxxxx)->E1_CLIENTE, (c34xxxxxx)->E1_LOJA, @n1pxxxxxx, , @lHxxxx, @lIxxxx ,@l1qxxxxxx, @l1cxxxxx)

		For nI:=1 To Len(aYxxxxxxx)
			If	Alltrim(aYxxxxxxx[nI][29]) = "IRF"
				n2jxxxx	+= aYxxxxxxx[nI][8]
			Else
				n1exxx	+= aYxxxxxxx[nI][18]
				n1fxxx	+= aYxxxxxxx[nI][19]
				n2ixxxx	+= aYxxxxxxx[nI][20]
				nZxxxxxxx	:= aYxxxxxxx[nI][8]
			Endif
		Next
		If nZxxxxxxx > 0
			n2hxxxx 		:= n1pxxxxxx	- n2jxxxx
		Endif
	Endif
	AADD(a33xxxxxx,{ 	( c34xxxxxx )->RECNO,; 			//1
					 	( c34xxxxxx )->E1_SABTPIS, ;  	//2
					 	( c34xxxxxx )->E1_SABTCOF,; 	//3
					 	( c34xxxxxx )->E1_SABTCSL ,;	//4
					 	( c34xxxxxx )->E1_VALOR,;		//5
					 	n2hxxxx,;						//6
					 	n1exxx,;						//7
					 	n1fxxx,;                        //8
					 	n2ixxxx	})                      //9

	( c34xxxxxx )->( dbSkip())

EndDo

( c34xxxxxx )->( dbCloseArea() )

dbSelectArea( "SE1" )
SE1->(Dbgoto(nNxxxxx))

Return( a33xxxxxx )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FAxxxxxxx³ Autor ³ Andrea V. Santiago    ³ Data ³ 27/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava dados em SE1 e SE5 de borderos com PCC acumulados.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Nao existe retorno.                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FAxxxxxxx(a2kxxxxx,nHxxxxx,cIxxxxx,c13xxxxxx,c1lxxxxx,c1mxxxxx,c26xxxxxx)
Local n2kxxxx		:= 0
Local nI			:= 0
Local c11xxxxxxx	:=	""
Local l18xxxxx 		:= FPccBxCr() //Controla o P0x C7xxxx e C0xx na baixa  (1-Retem PCC na Baixa ou 2-Retem PCC na Emissão(default) )
Local n1kxxxxxx		:= GetNewPar("MV_VL10925",5000)
Local a1yxxxx		:= {}
Local c2lxxxx 		:= ""
Local c2mxxxx		:= ""

DEFAULT a2kxxxxx	:= {}
DEFAULT nHxxxxx		:= 0
DEFAULT cIxxxxx		:= ""
DEFAULT c13xxxxxx	:= ""
DEFAULT c1lxxxxx	:= ""
DEFAULT c1mxxxxx	:= ""
DEFAULT c26xxxxxx	:= ""

If dDataBase >= d8xxxxxx
	n1kxxxxxx	:= 0
EndIf

n2kxxxx	:=	0
If  Len(a2kxxxxx) > 0

	For nI:=1 to Len(a2kxxxxx)
		 If Alltrim(a2kxxxxx[nI,19]) = "" .And.  Alltrim(a2kxxxxx[nI,12])='AC' //Titulos que somam valores minimos e nao possuem bordero.
			n2kxxxx	+=	a2kxxxxx[nI,8]
		Endif
	Next

	For nI := 1 to Len(a2kxxxxx)

		SE1->( DbGoto(a2kxxxxx[nI,1]) )

		Reclock("SE1",.F.)

		SE1->E1_PORTADO 	:= 	a2kxxxxx[nI,13]
   		SE1->E1_AGEDEP  	:= 	a2kxxxxx[nI,14]
		SE1->E1_SITUACA 	:= 	a2kxxxxx[nI,15]
		SE1->E1_CONTRAT 	:= 	a2kxxxxx[nI,16]
	   	SE1->E1_NUMBOR  	:= 	Iif( Empty(SE1->E1_NUMBOR) ,a2kxxxxx[nI,17], SE1->E1_NUMBOR )
		SE1->E1_DATABOR		:= 	dDataBase
		SE1->E1_MOVIMEN 	:= 	dDataBase
	   	SE1->E1_CONTA	 	:= 	a2kxxxxx[nI,18]

		If n2kxxxx > 0 .And. n2kxxxx <=	n1kxxxxxx .And. nHxxxxx > 0 .And.	nHxxxxx <= n1kxxxxxx //Titulo gerando neste momento bordero com PCC acumulado.
			SE1->E1_SABTPIS	:= a2kxxxxx[nI,4]
			SE1->E1_SABTCOF	:= a2kxxxxx[nI,5]
			SE1->E1_SABTCSL	:= a2kxxxxx[nI,6]
			MsUnlock()
		Else
			If  Alltrim(a2kxxxxx[nI,12])='BO' //Titulo bordero existente e com V0xxx minimo de retencao vai gerar SFQ pois impostos ainda nao foram gerados.
				SE1->E1_SABTPIS	:=	0
				SE1->E1_SABTCOF	:=	0
				SE1->E1_SABTCSL	:= 0
			Endif

			If !(a2kxxxxx[nI,12] $ "BX_BO" )   .And. Alltrim(a2kxxxxx[nI,11]) <> 'S'
				SE1->E1_SALDO	:=	SE1->E1_SALDO -  Iif(l18xxxxx, (a2kxxxxx[nI,4] +a2kxxxxx[nI,5] +a2kxxxxx[nI,6] ),0 )
				SE1->E1_VALLIQ	:= 	SE1->E1_VALLIQ + Iif(l18xxxxx, (a2kxxxxx[nI,4] +a2kxxxxx[nI,5] +a2kxxxxx[nI,6] ),0 )
			Endif

			If SE1->E1_SALDO = 0
				SE1->E1_STATUS 	:=  "B"
			Endif

          	MsUnlock()
			FImpCriaSFQ("E1B", 	a2kxxxxx[nI,19] , 	a2kxxxxx[nI,20] , 	a2kxxxxx[nI,21] , 	a2kxxxxx[nI,22] , 	a2kxxxxx[nI,23] , 	a2kxxxxx[nI,24] ,;
						"E1B", SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_CLIENTE, SE1->E1_LOJA,;
								SE1->E1_SABTPIS, SE1->E1_SABTCOF, SE1->E1_SABTCSL,0,SE1->E1_FILIAL)

			If (a2kxxxxx[nI,4] + a2kxxxxx[nI,5]+	a2kxxxxx[nI,6] ) > 0.00
				c11xxxxxxx := FaNxtSeqBx("SE1")  // Sequencia da baixa do adiantamento + 1

				nVxxxxxxx 	:= Max( MoedaBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA), 1)
	            dVxxxx		:=	CriaVar("E1_BAIXA")
				nQxxxxxx 	:=	If(SE1->E1_MOEDA > 1, If(SE1->E1_TXMOEDA > 0, SE1->E1_TXMOEDA,RecMoeda(dVxxxx,SE1->E1_MOEDA)),0)
													DbSelectArea("SE5")


				//NÃO Houve retencao de PCC neste titulo
				//E o mesmo pertence ao bordero em processamento
				//Array para gravacao dos impostos FK3 - Retencao
				a1yxxxx := {}
				aadd(a1yxxxx,{"P0x",0 ,"",a2kxxxxx[nI,25]})
				aadd(a1yxxxx,{"COF",0 ,"",a2kxxxxx[nI,26]})
				aadd(a1yxxxx,{"CSL",0 ,"",a2kxxxxx[nI,27]})

				//Gero o ID do documento - Titulo a Pagar
				c2mxxxx := xFilial("SE1") 	+ "|"
				c2mxxxx += SE1->E1_PREFIXO 	+ "|"
				c2mxxxx += SE1->E1_NUM 		+ "|"
				c2mxxxx += SE1->E1_PARCELA 	+ "|"
				c2mxxxx += SE1->E1_TIPO 	+ "|"
				c2mxxxx += SE1->E1_CLIENTE 	+ "|"
				c2mxxxx += SE1->E1_LOJA

				c2lxxxx := FINGRVFK7("SE1",c2mxxxx)

				FDxxxxxxx(2 , "FK7",c2lxxxx,a1yxxxx)

				//ATENCAO
				// ESTA GRAVACAO DO SE5 FOI MANTIDA NO MODO ANTIGO E
				// SERA RETIDADA QUANDO A SE5 FOR DESCONTINUADA
				// O CONTROLE DE RETENCOES APÓS A RETIRADA SERA FEITA PELA FK3/FK4
				If l18xxxxx // Quando o PCC for na Baixa e o título

					DbSelectArea("SE5")
					SE5->(RecLock("SE5",.T.))
					Replace E5_FILIAL 	With xFilial("SE5")
					Replace E5_DATA		With dDatabase
					Replace E5_VALOR	With 0
					Replace E5_NATUREZ	With SE1->E1_NATUREZ
					Replace E5_RECPAG 	With "R"
					Replace E5_TIPO		With SE1->E1_TIPO
					Replace E5_TIPODOC  With Iif(c13xxxxxx $ "27","BD","BA")

					If 	a2kxxxxx[nI,12] = "BO" //borderos acumulados devem ser identificados no historico para o caso de realizar o cancelamento correto.
						Replace E5_HISTOR		With "F0xxxxx-Bordero Imp. Ac."
					ElseIf 	a2kxxxxx[nI,12] = "BX"
						Replace E5_HISTOR		With "F0xxxxx-Ref. Baixa"
					Else
						Replace E5_HISTOR		With "F0xxxxx- Ger.Imp.-Bordero"
					Endif

					Replace E5_PREFIXO	With SE1->E1_PREFIXO
					Replace E5_NUMERO 	With SE1->E1_NUM
					Replace E5_PARCELA	With SE1->E1_PARCELA
					Replace E5_CLIFOR 	With SE1->E1_CLIENTE
					Replace E5_CLIENTE 	With SE1->E1_CLIENTE
					Replace E5_LOJA		With SE1->E1_LOJA
					Replace E5_BENEF	With SE1->E1_NOMCLI
					Replace E5_DTDIGIT	With dDataBase
					Replace E5_MOTBX	With "PCC"
					Replace E5_DTDISPO	With SE5->E5_DATA
					Replace E5_SEQ 		With c11xxxxxxx
					Replace E5_DOCUMEN	With Iif( Empty(SE1->E1_NUMBOR) ,a2kxxxxx[nI,17], SE1->E1_NUMBOR )
					Replace E5_VLMOED2	With (a2kxxxxx[nI,4] +	a2kxxxxx[nI,5]+	a2kxxxxx[nI,6] )
					Replace E5_VRETPIS	With a2kxxxxx[nI,4]
					Replace E5_VRETCOF	With a2kxxxxx[nI,5]
					Replace E5_VRETCSL	With a2kxxxxx[nI,6]
					Replace E5_PRETPIS	With "2"
					Replace E5_PRETCOF	With "2"
					Replace E5_PRETCSL	With "2"
					Replace E5_FILORIG  With SE1->E1_FILORIG
					Replace E5_MOEDA  	With StrZero(nVxxxxxxx,2)
					Replace E5_TXMOEDA	With nQxxxxxx
					Replace E5_BANCO 	With c1lxxxxx
					Replace E5_AGENCIA 	With c1mxxxxx
					Replace E5_CONTA 	With c26xxxxxx
					Replace E5_MOVFKS	With "S"

					SE5->(MsUnLock())
				Endif
			EndIf
		Endif
	Next
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FFxxxxxxxx³ Autor ³ Andrea V. Santiago    ³ Data ³ 02/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclui registros das tabelas SE1, SFQ e SE5 referentes a   ³±±
±±³          ³   inclusao de borderos        .			    					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Nao existe retorno.              								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FFxxxxxxxx(c2lxxxxx,cIxx,c2mxxxxx,cOxxx,c29xxxxx,cPxxx,l18xxxxx,l13xxxxxxx,n2nxxxxx,nZxxxxxxx,__l3xxxxx,__lDxxxxxx,__lExxxxxx,__lFxxxxxx,n2nxxxx)

Local c2oxxxxx		:= ""
Local c1kxxxxxxx	:= ""
Local c1lxxxxxxx	:= ""
Local c17xxx		:= ""
Local c2exxxxx		:= ""
Local cZxxxx		:= ""
Local c2pxxxxx		:= xFilial("SE1",SE1->E1_FILORIG)
Local nMxxxxx		:= 0
Local n2oxxxx		:= 0
Local nWxxxxx		:= 0
Local nYxxxxx		:= 0
Local n2pxxxx		:= 0
Local nVxxxxxxx		:= 0
Local n35xxxxxx	   	:= 0
Local n1kxxxxxx		:= GetNewPar("MV_VL10925",5000)
Local a23xxxxx		:= SE5->(GetArea())
Local a1yxxxxx		:= SE1->(GetArea())
Local l2qxxxx	 	:= .F.
Local l2rxxxx		:= .F.
Local l36xxxxxx		:= .T.
Local l1mxxxxxxx	:= .T.
Local l2sxxxx 		:= .F.
Local a2txxxx		:= {}

Default n2nxxxx		:= 0

Default __l3xxxxx 	:= .F.
Default __lDxxxxxx 	:= .F.
Default __lExxxxxx 	:= .F.
Default __lFxxxxxx 	:= .F.

n1xx			:= 0
nGxxxxx		:= 0
n4xxx			:= 0
n8xxxxxxxxxx	:= 0
__nKxxxxxx		:=0
If dDataBase >= d8xxxxxx
	n1kxxxxxx	:= 0
EndIf

SFQ->(DbSetOrder(1)) //ORIGEM
If SFQ->(MsSeek(xFilial("SFQ")+"E1B"+c2lxxxxx+cIxx+c2mxxxxx+cOxxx+c29xxxxx+cPxxx))
	l2qxxxx := .T.
Else
	SFQ->(DbSetOrder(2)) //DESTINO
	If SFQ->(MsSeek(xFilial("SFQ")+"E1B"+c2lxxxxx+cIxx+c2mxxxxx+cOxxx+c29xxxxx+cPxxx))
		l2qxxxx		:= .T.
		c2oxxxxx	:=  SFQ->FQ_TIPODES
	Endif
Endif

DbSelectArea("SE5")

SE5->(DbSetOrder(7))
If SE5->(DbSeek(xFilial("SE5")+c2lxxxxx+cIxx+c2mxxxxx+cOxxx+c29xxxxx+cPxxx))

	While !SE5->(Eof()) .And. SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA == ;
							  c2lxxxxx+cIxx+c2mxxxxx+cOxxx+c29xxxxx+cPxxx  .And. xFilial("SE5") == SE5->E5_FILIAL

		c1lxxxxxxx	:= ""
		c1kxxxxxxx	:= ""
		n2oxxxx		:= 0

		a2txxxx	:= SE1->(GetArea())

		If	l2qxxxx
			SE1->(DbSetOrder(1))
			If SE1->(MsSeek(xFilial("SE1")+(SFQ->FQ_PREFDES+SFQ->FQ_NUMDES+SFQ->FQ_PARCDES+SFQ->FQ_TIPODES)))
				c1kxxxxxxx	:=	SE1->E1_NUMBOR
			Endif

			If SE1->(MsSeek(xFilial("SE1")+(SFQ->FQ_PREFORI+SFQ->FQ_NUMORI+SFQ->FQ_PARCORI+SFQ->FQ_TIPOORI)))
				c1lxxxxxxx	:=	SE1->E1_NUMBOR
				n2oxxxx		:= SE1->(Recno())
			Endif
		Endif

		RestArea(a2txxxx)

		If Alltrim(SE5->E5_HISTOR)	= "Bx. Bord. Ac."	.And. l18xxxxx
			If	l2qxxxx .And. Empty(c1lxxxxxxx) //Titulo na SE5 gerado na baixa. Titulo acumulado em outro que nao contenha bordero.
				Reclock("SFQ",.F.)
				dbDelete()
				MsUnlock()
			Endif
			// Trecho não será passado para os model pois este processo
			// Será alterada e as atualizacoes serão realizada quando for retirado o tratamento do SE5
		  	Reclock("SE5",.F.)
			SE5->E5_PRETPIS	:=	"8"
			SE5->E5_PRETCOF	:=	"8"
			SE5->E5_PRETCSL	:=	"8"
			MsUnlock()
			SE5->(Dbskip())
			Loop
		Endif

		If SE5->E5_RECPAG == "R" .And. SE5->E5_MOTBX == "PCC" .And. l18xxxxx .And. SE5->E5_VALOR == 0 .And. ;
			(SE5->E5_PRETPIS = "8" .Or. SE5->E5_PRETCOF = "8" .Or. SE5->E5_PRETCSL = "8") //Excluindo titulo referente ao PCC que seja retido.
			//Deleta registros da SE5 e gera estorno nas FKs
			FIxxxxxxxx()
			SE5->(Dbskip())
			Loop
			l2sxxxx := .T.
		Endif

		If (SE5->E5_RECPAG == "R" .And. SE5->E5_MOTBX == "IRF" .And. !Empty(SE5->E5_DOCUMEN) .And. SE5->E5_PRETIRF = "4" .And. l13xxxxxxx)
		  	n8xxxxxxxxxx	+=	SE5->E5_VRETIRF
			//Deleta registros da SE5 e gera estorno nas FKs
			FIxxxxxxxx()
			l2sxxxx := .T.
		Endif

		If (SE5->E5_RECPAG == "R" .And. SE5->E5_MOTBX == "PCC" .And. !Empty(SE5->E5_DOCUMEN)) .And.;
			(SE5->E5_PRETPIS = "4" .Or. SE5->E5_PRETCOF = "4" .Or. SE5->E5_PRETCSL = "4") .And. l18xxxxx
			nFxxxxxxxxx	+= SE5->E5_VRETPIS
			nHxxxxxxxxx	+=	SE5->E5_VRETCSL
			nGxxxxxxxxx +=	SE5->E5_VRETCOF

			If	l2qxxxx
				SE1->(DbSetOrder(1)) //Verificar se titulo destino tem algum registro com PRET = "A" para que eu possa estornar.
			   	If SE1->(MsSeek(xFilial("SE1")+(SFQ->FQ_PREFDES+SFQ->FQ_NUMDES+SFQ->FQ_PARCDES+SFQ->FQ_TIPODES)))

					n35xxxxxx	:=	SE5->(Recno())
					SE5->(DbSeek(xFilial("SE5")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA))

			 		While !SE5->(Eof()) .And. SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA == ;
									SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA .And. xFilial("SE5") == SE5->E5_FILIAL

						If SE5->E5_RECPAG == "R" .And. SE5->E5_MOTBX == "PCC" .And. l18xxxxx .And. SE5->E5_VALOR == 0 .And. ;
								(SE5->E5_PRETPIS = "A" .Or. SE5->E5_PRETCOF = "A" .Or. SE5->E5_PRETCSL = "A") //Excluindo titulo referente ao PCC que seja retido em outro.

							If (c2lxxxxx+cIxx+c2mxxxxx+cOxxx+c29xxxxx+cPxxx) = SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA
								//Deleta registros da SE5 e gera estorno nas FKs
								FIxxxxxxxx()
								l2sxxxx := .T.
							Else
						  		// Tratamento de Reterncao de Impostos será tratodo na proxima fase
						  		// este tratamento não será mais suportado e será eliminado nas proximas versoes
							  	Reclock("SE5",.F.)
								SE5->E5_PRETPIS	:=	"8"
								SE5->E5_PRETCOF	:=	"8"
								SE5->E5_PRETCSL	:=	"8"
								MsUnlock()
							Endif
						Endif
			      		SE5->(Dbskip())
					Enddo
					SE5->(Dbgoto(n35xxxxxx))
				Endif

				FImpExcSFQ("E1B",c2lxxxxx,cIxx,c2mxxxxx,cOxxx,c29xxxxx,cPxxx)
			Endif
			//Deleta registros da SE5 e gera estorno nas FKs
			FIxxxxxxxx()
			l2sxxxx := .T.
		Endif

		l36xxxxxx	:= .F.
		If (SE5->E5_RECPAG == "R" .And. Empty(SE5->E5_DOCUMEN)) .And. SE5->E5_MOTBX == "NOR" .And.;
			(SE5->E5_PRETPIS = "2" .Or. SE5->E5_PRETCOF = "2" .Or. SE5->E5_PRETCSL = "2") .And. l18xxxxx .And. SE5->E5_VALOR > 0

			If !TemBxCanc( SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA + SE5->E5_TIPO + SE5->E5_CLIFOR + SE5->E5_LOJA + SE5->E5_SEQ )

				SE1->(DbSetOrder(2))
				If SE1->(DbSeek(xFilial("SE1")+c29xxxxx+cPxxx+c2lxxxxx+cIxx))
					If ValType(a12xxxxxx) <> "U"
					 	If Len(a12xxxxxx) > 0
							If (Ascan(a12xxxxxx,{|x| x[13]=  (SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA)} ) ) = 0
				         	  l36xxxxxx	:= .T.
					       	Endif
						Else
						    l36xxxxxx	:= .T.
						Endif
					Endif

					If l36xxxxxx

						AADD(a12xxxxxx,{ 	SE1->(RECNO()),; 			//1
											SE1->E1_PREFIXO, ;  	//2
											SE1->E1_NUM,; 			//3
											SE1->E1_PARCELA ,;	//4
										 	SE1->E1_TIPO,;			//5
											SE1->E1_CLIENTE,;		//6
											SE1->E1_LOJA,;			//7
											SE5->E5_VRETPIS,;		// 8 V0xxx Retido do P0x
											SE5->E5_VRETCOF,;		// 9 V0xxx Retido do C7xxxx
											SE5->E5_VRETCSL,;		// 10 V0xxx Retido do C0xx
											SE5->E5_MOTBX,; 		// 11 Motivo de Baixa
											SE5->E5_VALOR,;      // 12 V0xxx da Baixa
											(SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA)})   // 13 Chave
					Endif
				Endif
			Endif
		Endif

		//Excluindo titulo referente ao PCC que seja retido em outro.
		If ((SE5->E5_RECPAG == "R" .And. SE5->E5_MOTBX == "PCC" .And. !Empty(SE5->E5_DOCUMEN)) .And.;
			(SE5->E5_PRETPIS = "2" .Or. SE5->E5_PRETCOF = "2" .Or. SE5->E5_PRETCSL = "2") .And. l18xxxxx .And. SE5->E5_VALOR == 0 )

         	l1mxxxxxxx	:=	.T.

			If Alltrim(Upper(SE5->E5_HISTOR)) = "F0xxxxx-BORDERO IMP. AC."
				l2rxxxx	:=	.T.
			Endif

			If Alltrim(Upper(SE5->E5_HISTOR)) = "F0xxxxx-BORDERO IMP. AC."
				l2rxxxx	:=	.T.
			Endif

			If Alltrim(Upper(SE5->E5_HISTOR)) <>	"F0xxxxx-REF. BAIXA"
				nMxxxxx		:= SE5->(Recno())
				nWxxxxx		:= SE5->E5_VRETPIS
				nYxxxxx		:= SE5->E5_VRETCOF
				n2pxxxx		:= SE5->E5_VRETCSL
				c17xxx		:= SE5->E5_BANCO
				c2exxxxx	:= SE5->E5_AGENCIA
				cZxxxx		:= SE5->E5_CONTA

				SE1->(DbSetOrder(1))
				SE1->(Dbgoto(n2oxxxx))
				c11xxxxxxx 	:= FaNxtSeqBx("SE1")  // Sequencia da baixa do adiantamento + 1
				nVxxxxxxx 	:= Max( MoedaBco(c17xxx,c2exxxxx,cZxxxx), 1)
				dVxxxx		:= CriaVar("E1_BAIXA")
				nQxxxxxx 	:= If(SE1->E1_MOEDA > 1, If(SE1->E1_TXMOEDA > 0, SE1->E1_TXMOEDA,RecMoeda(dVxxxx,SE1->E1_MOEDA)),0)

				lDeletaSE5	:= .T.

				DbSelectArea("SE5")
				SE5->(RecLock("SE5",.T.))//Criar registro referente ao V0xxx do PCC retido referente ao titulo retentor.
				Replace E5_FILIAL 	With xFilial("SE5")
				Replace E5_DATA		With dDatabase
				Replace E5_VALOR	With 0
				Replace E5_VLMOED2	With nWxxxxx + nYxxxxx + n2pxxxx
				Replace E5_VRETPIS	With nWxxxxx
				Replace E5_VRETCOF	With nYxxxxx
				Replace E5_VRETCSL	With n2pxxxx
				Replace E5_PRETPIS	With "8" //V0xxx titulo retido neste que foi cancelado.
				Replace E5_PRETCOF	With "8"
				Replace E5_PRETCSL	With "8"
				Replace E5_NATUREZ	With SE1->E1_NATUREZ
				Replace E5_RECPAG 	With "R"
				Replace E5_TIPO		With SE1->E1_TIPO
				Replace E5_TIPODOC  With "BA"

				If nZxxxxxxx > 0
					Replace E5_HISTOR		With "F0xxxxx-Bx.Parcial"
				Else
					Replace E5_HISTOR		With "F0xxxxx-Pcc Retido"
				Endif

				Replace E5_PREFIXO	With SE1->E1_PREFIXO
				Replace E5_NUMERO 	With SE1->E1_NUM
				Replace E5_PARCELA	With SE1->E1_PARCELA
				Replace E5_CLIFOR 	With SE1->E1_CLIENTE
				Replace E5_CLIENTE 	With SE1->E1_CLIENTE
				Replace E5_LOJA		With SE1->E1_LOJA
				Replace E5_BENEF	With SE1->E1_NOMCLI
				Replace E5_DTDIGIT	With dDataBase
				Replace E5_MOTBX	With "PCC"
				Replace E5_DTDISPO	With SE5->E5_DATA
				Replace E5_SEQ 		With c11xxxxxxx
				Replace E5_DOCUMEN	With SE1->E1_NUMBOR
				Replace E5_FILORIG  With SE1->E1_FILORIG
				Replace E5_BANCO	With c17xxx
				Replace E5_AGENCIA	With c2exxxxx
				Replace E5_CONTA	With cZxxxx
				Replace E5_MOEDA  	With StrZero(nVxxxxxxx,2)
				Replace E5_TXMOEDA	With nQxxxxxx
				SE5->(MsUnLock())

        		SE5->(Dbgoto(nMxxxxx))

        	Endif

			If !Empty(c1kxxxxxxx) .And. !Empty(c1lxxxxxxx) .And. Alltrim(c1lxxxxxxx) <> Alltrim(c1kxxxxxxx) .And. l2qxxxx
				Reclock("SFQ",.F.)
				dbDelete()
				MsUnlock()
        	Endif

			//Deleta registros da SE5 e gera estorno nas FKs
			FIxxxxxxxx()
			l2sxxxx := .T.

		Endif

		If __l3xxxxx .And. (__lDxxxxxx .or. __lFxxxxxx .or. __lExxxxxx)
			__nKxxxxxx := FinRetBxMR("R", SE5->E5_IDORIG, .T.)
			n2nxxxx := __nKxxxxxx
			If !l2sxxxx //Deleta registros da SE5 e gera estorno nas FKs
				FIxxxxxxxx()
			Endif
		EndIf

		FGxxxxxxxx( c29xxxxx, cPxxx , c2lxxxxx , cIxx , c2mxxxxx , cOxxx , c2pxxxxx , l18xxxxx , l13xxxxxxx, __l3xxxxx, __lDxxxxxx, __lExxxxxx, __lFxxxxxx )
		SE5->(DbSkip())

	EndDo
Else
	FGxxxxxxxx( c29xxxxx, cPxxx , c2lxxxxx , cIxx , c2mxxxxx , cOxxx , c2pxxxxx , l18xxxxx , l13xxxxxxx, __l3xxxxx, __lDxxxxxx, __lExxxxxx, __lFxxxxxx )
EndIf

SE5->(RestArea(a23xxxxx))
SE1->(RestArea(a1yxxxxx))

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FGxxxxxxxx³ Autor ³ Daniel Mendes         ³ Data ³ 11/05/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a exclusão dos títulos gerados ao incluir o         ³±±
±±³ 			 ³ 	documento em borderô.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³  Nao existe retorno.                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FGxxxxxxxx( c29xxxxx, cPxxx , c2lxxxxx , cIxx , c2mxxxxx , cOxxx , c2pxxxxx , l18xxxxx , l13xxxxxxx, __l3xxxxx, __l0xxxx, __l1xxxx, __lFxxxxxx)
Local n37xxxxxx 	:= SE1->( RecNo() )
Local cAxxxx    	:= Alias()
Local l38xxxxxx 	:= FJU->(ColumnPos("FJU_RECPAI")) >0 .and. FindFunction("FinGrvEx")
Local a2qxxxxx		:= {}
Local c1gxxx		:= &(SuperGetMv("MV_IRF",,""))
Local c2uxxxx   	:= SE1->(E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO + E1_CLIENTE + E1_LOJA)
Local a1yxxxxx		:= {}
Local c2lxxxx		:= ""
Local o1nxxxxxxx 	As Object
Local c1wxxxxxx     := ""

Default __l3xxxxx	:= .F.
Default __l0xxxx 	:= .F.
Default __l1xxxx 	:= .F.
Default __lFxxxxxx 	:= .F.

_lPxxxxxxx	:= b7xxxxxx(@o1nxxxxxxx)


If l18xxxxx .Or. l13xxxxxxx .oR. __l3xxxxx

	If __l3xxxxx .And. (__l0xxxx .Or. __l1xxxx .Or. __lFxxxxxx)

		//Motor de Retenção Exclusão de baixas
		a2qxxxxx := GetArea()
		FKA->(dbSetOrder(3))

		If FKA->(msSeek(xFilial('FKA') + "FK1" + SE5->E5_IDORIG))
			FinSetAPrc("FK1")

			oModel := FWLoadModel("FINM060")
			oModel:SetOperation(4)
			oModel:Activate()
			oModel:SetValue( "MASTER", "OPERACAO", 3)
			o13xxxx := oModel:GetModel("FKADETAIL")

			If o13xxxx:SeekLine( { {"FKA_IDORIG", SE5->E5_IDORIG } } )
				If oModel:VldData()
					oModel:CommitData()
				Else
					l7xx := .F.
					cLog := cValToChar(oModel:GetErrorMessage()[4]) + ' - '
					cLog += cValToChar(oModel:GetErrorMessage()[5]) + ' - '
					cLog += cValToChar(oModel:GetErrorMessage()[6])
					Help( ,,"M060VLDI1",,cLog, 1, 0 )
					DisarmTransaction()
				Endif

				oModel:DeActivate()
				oModel:Destroy()
				oModel:= Nil
				FinSetAPrc()
			Endif

			RestArea(a2qxxxxx)
		EndIf
	Endif

	a1yxxxxx := GetArea()

	dbSelectArea("SE1")
	SE1->(DbSetOrder(2))
	SE1->(DbSeek(c2pxxxxx+c29xxxxx+cPxxx+c2lxxxxx+cIxx))	//Apaga os registros referentes aos impostos gerados nesta rotina.
	While SE1->(!EOF()) .And. SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM == (xFilial("SE1")+c29xxxxx+cPxxx+c2lxxxxx+cIxx)
		If SE1->E1_TIPO $ "IRF/P0x/COF/CSL"  .And. SE1->E1_ORIGEM = "F0xxxxx"
			If l38xxxxxx
				FinGrvEx("R")
			Endif

			c1wxxxxxx := xFilial("SE1")+"|"+SE1->E1_PREFIXO+"|"+SE1->E1_NUM+"|"+SE1->E1_PARCELA+"|"+SE1->E1_TIPO+"|"+SE1->E1_CLIENTE+"|"+SE1->E1_LOJA
        
			RecLock("SE1" ,.F.)
			SE1->(DbDelete())
			dbSelectArea( "SE1" )
		EndIf
		If !Empty(c1wxxxxxx)
			FINDELFKs(c1wxxxxxx,"SE1")
		EndIf
		SE1->(DbSkip())
	Enddo

	If SA1->A1_RECIRRF == "2"
		dbSelectArea("SE2")
		SE2->(DbSetOrder(6))
		SE2->(DbSeek(c2pxxxxx+"UNIAO "+"00"+c2lxxxxx+cIxx))	//Apaga os registros referentes aos impostos gerados nesta rotina.
		If SE2->E2_FILIAL+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM == (xFilial("SE2")+"UNIAO "+"00"+c2lxxxxx+cIxx)
			c2lxxxx := SE2->E2_TITPAI
			If _lPxxxxxxx .And. MethIsMemberOf(o1nxxxxxxx, "setAliasOrig")
				o1nxxxxxxx:setAliasOrig("SE1")
				c2lxxxx := o1nxxxxxxx:getRelatedBillKey("SE2",SE2->(Recno()))
				FreeObj(o1nxxxxxxx)
			EndIf
			c2lxxxx := Rtrim(c2lxxxx)
				
			If SE2->E2_TIPO $ MVTAXA  .And. Alltrim(SE2->E2_ORIGEM) == "F0xxxxx" .and. Alltrim(SE2->E2_NATUREZ) == Alltrim(c1gxxx) .and. c2lxxxx == c2uxxxx
				If l38xxxxxx
					FinGrvEx("R")
				Endif
				
				//Função para deletar as FKs
				FINDELFKs(SE2->E2_FILIAL+"|"+SE2->E2_PREFIXO+"|"+SE2->E2_NUM+"|"+SE2->E2_PARCELA+"|"+SE2->E2_TIPO+"|"+SE2->E2_FORNECE+"|"+SE2->E2_LOJA,"SE2")
				
				RecLock("SE2" ,.F.)
				SE2->(DbDelete())
				dbSelectArea( "SE2" )
			EndIf
		EndIf
	EndIf

	RestArea(a1yxxxxx)

	If l18xxxxx
		FImpExcSFQ("E1B",c2lxxxxx,cIxx,c2mxxxxx,cOxxx,c29xxxxx,cPxxx)
	EndIf
EndIf

SE1->( dbGoTo( n37xxxxxx ) )
dbSelectArea( cAxxxx )

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FBxxxxxxx³ Autor ³ Andrea V. Santiago    ³ Data ³ 03/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Seleciona baixas de titulos que tenham borderos de imposto ³±±
±±³ 			 ³ 	e estorna ou exclui registro da SE5.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³  Nao existe retorno.                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FBxxxxxxx(cIxxxxx,c2rxxxxx,c1qxxxx,cZxxxx )

Local a1yxxxxx		:=	SE1->( GetArea() )
Local c1cxxx		:=		""
Local c34xxxxxx		:=	""
Local a2sxxxxx		:=	{}
Local l1cxxxxx   	:=	.F.
Local nQxxxxxx 		:=	0
Local aGxxxx     	:=	{}
Local n1bxxxxx   	:=	0
Local l14xxxxxxx 	:=	.F.
Local n1pxxxxxx  	:=	0
Local lHxxxx     	:=	.F.
Local lIxxxx		:=	.F.
Local l1qxxxxxx  	:=	.F.
Local nI			:=	0
Local a23xxxxx		:=	SE5->( GetArea() )
Local o39xxxxxx		:= NIL
Local o13xxxx		:= NIL

dbSelectArea("SE1")
a2sxxxxx := SE1->( dbStruct() )

SE1->( dbCommit() )

c34xxxxxx := GetNextAlias()

c1cxxx := "SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_LOJA,E1_NATUREZ,E1_MOEDA,E1_TXMOEDA,E1_VENCREA, "
c1cxxx += "E1_VALOR,E1_PIS,E1_COFINS,E1_CSLL,E1_IRRF,E1_SABTPIS,E1_SABTCOF,E1_SABTCSL,E1_SALDO,E1_TIPOLIQ,"
c1cxxx += "	R_E_C_N_O_ RECNO FROM "
c1cxxx += RetSqlName( "SE1" ) + " SE1 "
c1cxxx += " WHERE "
c1cxxx += " E1_FILIAL = '"  + xFilial("SE1") + "' AND "
c1cxxx += " E1_NUMBOR = '" + cIxxxxx +  " ' "
c1cxxx += " AND E1_PORTADO = '" + c2rxxxxx +  " ' "
c1cxxx += " AND E1_AGEDEP = '" + c1qxxxx +  " ' "
c1cxxx += " AND E1_CONTA = '" + cZxxxx +  " ' "
c1cxxx += " AND D_E_L_E_T_ =  ' ' "

c1cxxx := ChangeQuery( c1cxxx )

dbUseArea( .T., "TOPCONN", TcGenQry(,,c1cxxx), c34xxxxxx, .F., .T. )

For nI := 1 To Len(a2sxxxxx)
	If a2sxxxxx [nI][2] <> "C" .And. FieldPos(a2sxxxxx[nI][1])<>0
		TcSetField(c34xxxxxx,a2sxxxxx[nI][1],a2sxxxxx[nI][2],a2sxxxxx[nI][3],a2sxxxxx[nI][4])
	EndIf
Next nI

(c34xxxxxx)->(DbGotop())

a10xxxxxx	:= Array(7)
a11xxxxxx	:= Array(7)
dVxxxx		:= CriaVar("E1_BAIXA")

While !(c34xxxxxx)->( Eof())

	nQxxxxxx 	:=	If((c34xxxxxx)->E1_MOEDA > 1, If((c34xxxxxx)->E1_TXMOEDA > 0, (c34xxxxxx)->E1_TXMOEDA,RecMoeda(dVxxxx,(c34xxxxxx)->E1_MOEDA)),0)

	If ((c34xxxxxx)->E1_VALOR > (c34xxxxxx)->E1_SALDO) .And. Empty((c34xxxxxx)->E1_TIPOLIQ)
		l1cxxxxx	:=	lSxxxxxx
		aGxxxx  	:= 	Sel070Baixa( "VL /V2 /BA /RA /CP /LJ /" + MV_CRNEG, (c34xxxxxx)->E1_PREFIXO, (c34xxxxxx)->E1_NUM, (c34xxxxxx)->E1_PARCELA, (c34xxxxxx)->E1_TIPO,;
																			@n1bxxxxx, @l14xxxxxxx, (c34xxxxxx)->E1_CLIENTE, (c34xxxxxx)->E1_LOJA, @n1pxxxxxx, , @lHxxxx, @lIxxxx ,@l1qxxxxxx, @l1cxxxxx)
		For nI:=1 To Len(aYxxxxxxx)
			If aYxxxxxxx[nI][8] > 0 .And. Alltrim(aYxxxxxxx[nI][29]) = "NOR" .And.  Alltrim(aYxxxxxxx[nI][4]) = Alltrim((c34xxxxxx)->E1_TIPO)
				AADD(a12xxxxxx,{ 	( c34xxxxxx )->RECNO,; 			  	//1
				  					( c34xxxxxx )->E1_PREFIXO, ;  	//2
				 					( c34xxxxxx )->E1_NUM,; 		//3
								 	( c34xxxxxx )->E1_PARCELA ,;	//4
								 	( c34xxxxxx )->E1_TIPO,;		//5
								 	( c34xxxxxx )->E1_CLIENTE,;		//6
									( c34xxxxxx )->E1_LOJA,;		//7
				 					aYxxxxxxx[nI][18],;	            // 8 V0xxx Retido do P0x
									aYxxxxxxx[nI][19],;  			// 9 V0xxx Retido do C7xxxx
									aYxxxxxxx[nI][20],;             // 10 V0xxx Retido do C0xx
							 		aYxxxxxxx[nI][29],;             // 11 Motivo de Baixa
									aYxxxxxxx[nI][8],;              // 12 V0xxx da Baixa
									((c34xxxxxx)->E1_FILIAL+(c34xxxxxx)->E1_PREFIXO+(c34xxxxxx)->E1_NUM+(c34xxxxxx)->E1_PARCELA+(c34xxxxxx)->E1_TIPO+(c34xxxxxx)->E1_CLIENTE+(c34xxxxxx)->E1_LOJA)}) // 13 CHAVE
			Endif
		Next
	Endif
	( c34xxxxxx )->( dbSkip())
EndDo

( c34xxxxxx )->( dbCloseArea() )
dbSelectArea( "SE1" )

If Len(a12xxxxxx) > 0

	DbSelectArea("SE5")
	SE5->(DbSetOrder(7))

	For nI:=1 to Len(a12xxxxxx)

		SE1->(Dbgoto(a12xxxxxx[nI,1] ))
		Reclock("SE1",.F.)
		SE1->E1_NUMBOR   	:= ""
		SE1->E1_PORTADO  	:= ""
		SE1->E1_AGEDEP  	:= ""
		SE1->E1_CONTRAT  	:= ""
		SE1->E1_DATABOR  	:= Ctod(Space(8))
		SE1->E1_MOVIMENT 	:= dDatabase
		SE1->E1_CONTA	  	:= ""
		SE1->E1_SITUACA		:= "0"
		MsUnlock()

		If SE5->(DbSeek(xFilial("SE5")+a12xxxxxx[nI,2]+a12xxxxxx[nI,3]+a12xxxxxx[nI,4]+a12xxxxxx[nI,5]+a12xxxxxx[nI,6]+a12xxxxxx[nI,7]))

			While !SE5->(Eof()) .And. SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA == ;
							a12xxxxxx[nI,2]+a12xxxxxx[nI,3]+a12xxxxxx[nI,4]+a12xxxxxx[nI,5]+a12xxxxxx[nI,6]+a12xxxxxx[nI,7]  .And. xFilial("SE5") == SE5->E5_FILIAL

				If SE5->E5_VALOR > 0 .And. SE5->E5_MOTBX = "NOR" .And. SE5->E5_TIPO =  a12xxxxxx[nI,5] .And.;
				    SE5->E5_PRETPIS = "2" .And. SE5->E5_PRETCOF = "2" .And. SE5->E5_PRETCSL = "2"
				    // Este tratamento sera a absorvido pelas rotinad de baixa quando não houverem mais o SE5
				    // com isso esse tratamento sera descontinuado
				  	Reclock("SE5",.F.)

				 	If SE5->E5_PRETPIS = "2"
						SE5->E5_PRETPIS	:= "1"
					Endif
					If SE5->E5_PRETCOF = "2"
						SE5->E5_PRETCOF	:= "1"
					Endif
					If SE5->E5_PRETCSL = "2"
						SE5->E5_PRETCSL	:= "1"
					Endif
					SE5->E5_HISTOR :=	""
					MsUnlock()
				Endif

				If SE5->E5_VALOR = a12xxxxxx[nI,12] .And. SE5->E5_MOTBX = "NOR" .And.;
					SE5->E5_TIPO =  a12xxxxxx[nI,5]	.And. SE5->E5_MOTBX = a12xxxxxx[nI,11] .And.;
				  	SE5->E5_VRETPIS = a12xxxxxx[nI,8]  .And. SE5->E5_VRETCOF = a12xxxxxx[nI,9]	.And. SE5->E5_VRETCSL = a12xxxxxx[nI,10]

				  	// Este tratamento sera a absorvido pelas rotinad de baixa quando não houverem mais o SE5
					// com isso esse tratamento sera descontinuado
					Reclock("SE5",.F.)
					If SE5->E5_PRETPIS = "2"
						SE5->E5_PRETPIS	:= "1"
					Endif
					If SE5->E5_PRETCOF = "2"
						SE5->E5_PRETCOF	:= "1"
					Endif
					If SE5->E5_PRETCSL = "2"
						SE5->E5_PRETCSL	:= "1"
					Endif

					MsUnlock()
				Endif

				If SE5->E5_VALOR = 0 .And. SE5->E5_MOTBX = "PCC" .And.;
					SE5->E5_VRETPIS = a12xxxxxx[nI,8]  .And. SE5->E5_VRETCOF = a12xxxxxx[nI,9]	.And. SE5->E5_VRETCSL = a12xxxxxx[nI,10] .And.;
			  	  	SE5->E5_PRETPIS = "2" .And. SE5->E5_PRETCOF = "2" .And. SE5->E5_PRETCSL = "2"

					o39xxxxxx := FWLoadModel("FINM010") //Recarrega o Model de movimentos para pegar o campo do relacionamento (SE5->E5_IDORIG)
					o39xxxxxx:SetOperation( MODEL_OPERATION_UPDATE ) //Alteração
					o39xxxxxx:Activate()
					o39xxxxxx:SetValue( "MASTER", "E5_GRV", .T. ) //Habilita gravação SE5
					//E5_OPERACAO 1 = Altera E5_SITUACA da SE5 para 'C' e gera estorno na FK5
					//E5_OPERACAO 2 = Grava E5 com E5_TIPODOC = 'ES' e gera estorno na FK5
					//E5_OPERACAO 3 = Deleta da SE5 e gera estorno na FK5
					o39xxxxxx:SetValue( "MASTER", "E5_OPERACAO", 3 ) //E5_OPERACAO 3 = Deleta da SE5 e gera estorno na FK5

					//Posiciona a FKA com base no IDORIG da SE5 posicionada
					o13xxxx := o39xxxxxx:GetModel( "FKADETAIL" )
					o13xxxx:SeekLine( { {"FKA_IDORIG", SE5->E5_IDORIG } } )

					If o39xxxxxx:VldData()
					   	o39xxxxxx:CommitData()
						SE5->(dbGoto(o39xxxxxx:GetValue( "MASTER", "E5_RECNO" )))
					   	o39xxxxxx:DeActivate()
					Else
						l7xx := .F.
					    cLog := cValToChar(o39xxxxxx:GetErrorMessage()[4]) + ' - '
					    cLog += cValToChar(o39xxxxxx:GetErrorMessage()[5]) + ' - '
					    cLog += cValToChar(o39xxxxxx:GetErrorMessage()[6])
    					Help( ,,"M030VALID",,cLog, 1, 0 )
					Endif

				Endif

				SE5->(Dbskip())
			Enddo
		Endif
	Next
Endif

SE1->( RestArea(a1yxxxxx) )
SE5->( RestArea(a23xxxxx) )

Return( )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FHxxxxxxxx³ Autor ³ Andrea V. Santiago    ³ Data ³ 05/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Seleciona valores de PCC de bordero cancelado.	   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Retorna valores do PCC a serem subtraidos pois os titulos  ³±±
±±³          ³   referentes aos impostos jah foram gerados. 		        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FHxxxxxxxx(c2vxxxx As Char, c2wxxxx As Char, c2yxxxx As Char, c2zxxxx As Char, c30xxxx As Char, o22xxxxxx As Object) As Array
	Local c1cxxx  As Char
	Local c31xxxx As Char
	Local c1hxxx  As Char
	Local c32xxxx As Char
	Local c33xxxx As Char
	Local n1exxx  As numeric
	Local n1fxxx  As numeric
	Local n2ixxxx As numeric
	Local a34xxxx As Array

	//Inicializa variáveis.
	c1cxxx  := ""
	c31xxxx := ""
	c1hxxx  := ""
	c32xxxx := ""
	c33xxxx := "TblTmp"
	n1exxx  := 0
	n1fxxx  := 0
	n2ixxxx := 0
	a34xxxx := {}

	//Valores default dos parâmetros.
	Default c2vxxxx   := cFilAnt
	Default c2wxxxx   := Padr("", TamSx3("E1_PREFIXO")[1], " ")
	Default c2yxxxx   := Padr("", TamSx3("E1_NUM")[1], " ")
	Default c2zxxxx   := Padr("", TamSx3("E1_PARCELA")[1], " ")
	Default c30xxxx   := Padr("", TamSx3("E1_TIPO")[1], " ")
	Default o22xxxxxx := Nil

	If !Empty(c2vxxxx) .And. !Empty(c2yxxxx) .And. !Empty(c30xxxx)
		If o22xxxxxx == Nil
			c32xxxx := RetSqlName("SE5")
			c1cxxx  := "SELECT SE5.E5_VRETPIS, SE5.E5_VRETCOF, SE5.E5_VRETCSL, SE5.E5_SEQ, SE5.E5_HISTOR FROM " + c32xxxx + " SE5 "

			c1hxxx := "WHERE SE5.E5_FILORIG = ? "
			c1hxxx += "AND SE5.E5_PREFIXO = ? AND SE5.E5_NUMERO = ? "
			c1hxxx += "AND SE5.E5_PARCELA = ? AND SE5.E5_TIPO = ? "
			c1hxxx += "AND ((ISNULL(SE5.E5_VRETPIS, 0) > 0) OR (ISNULL(SE5.E5_VRETCOF, 0) > 0) "
			c1hxxx += "OR (ISNULL(SE5.E5_VRETCSL, 0) > 0 )) "
			c1hxxx += "AND SE5.E5_DATA BETWEEN ? AND ? "
			c1hxxx += "AND SE5.E5_MOTBX <> 'PCC' "

			//Filtro dos estornos
			c31xxxx := "SELECT SE5EST.E5_SEQ FROM " + c32xxxx + " SE5EST "
			c31xxxx += StrTran(c1hxxx, "SE5.", "SE5EST.")
			c31xxxx += "AND SE5EST.E5_TIPODOC = 'ES' AND SE5EST.D_E_L_E_T_ = ' ' "

			//Filtro da query de baixas
			c1hxxx += "AND SE5.E5_TIPODOC <> 'ES' AND SE5.D_E_L_E_T_ = ' ' "
			c1cxxx += c1hxxx + "AND SE5.E5_SEQ NOT IN (" + c31xxxx + " )"
			c1cxxx    := ChangeQuery(c1cxxx)
			o22xxxxxx := FWPreparedStatement():New(c1cxxx)
		EndIf

		o22xxxxxx:SetString(1, c2vxxxx)
		o22xxxxxx:SetString(2, c2wxxxx)
		o22xxxxxx:SetString(3, c2yxxxx)
		o22xxxxxx:SetString(4, c2zxxxx)
		o22xxxxxx:SetString(5, c30xxxx)
		o22xxxxxx:SetString(6, DTOS(d1hxxxx))
		o22xxxxxx:SetString(7, DTOS(d1pxxxxx))
		//Parâmetros do estorno
		o22xxxxxx:SetString(8, c2vxxxx)
		o22xxxxxx:SetString(9, c2wxxxx)
		o22xxxxxx:SetString(10, c2yxxxx)
		o22xxxxxx:SetString(11, c2zxxxx)
		o22xxxxxx:SetString(12, c30xxxx)
		o22xxxxxx:SetString(13, DTOS(d1hxxxx))
		o22xxxxxx:SetString(14, DTOS(d1pxxxxx))

		c1cxxx := o22xxxxxx:GetFixQuery()
		c33xxxx := MpSysOpenQuery(c1cxxx)

		While (c33xxxx)->(!Eof())
			If Alltrim(Upper((c33xxxx)->E5_HISTOR)) == STR0160
				(c33xxxx)->(DbSkip())
				Loop
			EndIf

			n1exxx	+= (c33xxxx)->E5_VRETPIS
			n1fxxx	+= (c33xxxx)->E5_VRETCOF
			n2ixxxx	+= (c33xxxx)->E5_VRETCSL
			(c33xxxx)->(DbSkip())
		EndDo

		(c33xxxx)->(DbCloseArea())

		If (n1exxx+n1fxxx+n2ixxxx) > 0
			Aadd(a34xxxx, {n1exxx, n1fxxx, n2ixxxx})
		Endif
	EndIf
Return a34xxxx

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FCxxxxxxx ³ Autor ³ Andrea V. Santiago    ³ Data ³ 05/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Seleciona valores de PCC excluidos para alterar campos PRET³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Seleciona valores de PCC excluidos e acumulados e altera   ³±±
±±³          ³ os campos E5_PRETPIS,E5_PRETCOF,E5_PRETCSL. Sem retorno.   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FCxxxxxxx( c2vxxxx , c2txxxxx , c35xxxx, c36xxxx, c2uxxxxx , c37xxxx , c2vxxxxx)
Local nMxxxxx		:=	SE5->(Recno())
Local c1cxxx		:=	""
Local c34xxxxxx	:=	""

dbSelectArea("SE5")

c34xxxxxx := GetNextAlias()

c1cxxx := "SELECT E5_FILIAL, E5_PREFIXO,E5_NUMERO,E5_PARCELA,E5_TIPO,E5_CLIFOR,E5_LOJA, "
c1cxxx += "E5_VALOR,E5_PRETPIS,E5_PRETCOF,E5_PRETCSL,E5_VRETPIS,E5_VRETCOF,E5_VRETCSL, E5_MOTBX, "
c1cxxx += "	R_E_C_N_O_ RECNOSE5 FROM "
c1cxxx += RetSqlName( "SE5" ) + " SE5 "
c1cxxx += " WHERE E5_FILIAL = '" + xFilial("SE5") + "'"
c1cxxx += " AND E5_DATA Between '" + DTOS(d1hxxxx) + "' AND '" + DTOS(d1pxxxxx) + "'"
c1cxxx += " AND E5_CLIFOR Between '" + cRxxxx        + "' AND '" + c1ixxxx        + "'"
c1cxxx += " AND E5_VALOR = 0 "
c1cxxx += " AND E5_PRETPIS = '8'  AND E5_PRETCOF = '8'  AND E5_PRETCSL =  '8' "
c1cxxx += " AND D_E_L_E_T_ = ' ' "

c1cxxx := ChangeQuery( c1cxxx )

dbUseArea( .T., "TOPCONN", TcGenQry(,,c1cxxx), c34xxxxxx, .F., .T. )

(c34xxxxxx)->(DbGotop())

While !(c34xxxxxx)->( Eof())

	SE5->(Dbgoto((c34xxxxxx)->RECNOSE5))
	// Tratamento de Impostos sera alterado e tratado pelas rotinad e baixa
	// no novo modelo não sera mais necessario
	Reclock("SE5",.F.)
	SE5->E5_HISTOR	:= "F0xxxxx"
	SE5->E5_PRETPIS	:= "A"
	SE5->E5_PRETCOF	:= "A"
	SE5->E5_PRETCSL	:= "A"
	MsUnlock()

	FImpCriaSFQ("E1B", c2txxxxx , c35xxxx , c36xxxx , c2uxxxxx , c37xxxx , c2vxxxxx,;
				"E1B", SE5->E5_PREFIXO, SE5->E5_NUMERO, SE5->E5_PARCELA, SE5->E5_TIPO, SE5->E5_CLIFOR, SE5->E5_LOJA,;
				SE5->E5_VRETPIS, SE5->E5_VRETCOF, SE5->E5_VRETCSL,0,SE5->E5_FILIAL )

	( c34xxxxxx )->( dbSkip())

EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha a area de trabalho da query                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
( c34xxxxxx )->( dbCloseArea() )
dbSelectArea( "SE5" )

SE5->(Dbgoto(nMxxxxx))

Return()

//-----------------------------------------------------------------------------------------
/*/
{Protheus.doc} FDxxxxxxx
Tratamento para os registros da FK3

@Param   nQxxx 		= Operacao a ser realizada (1 = Inclusao; 2 = Alteracao; 3 Exclusao)
@Param   c2wxxxxx 	= Tabela de origem do registro da FK3
@Param   cOxxxx 	= Id do documento (FK7)
@Param   a3axxxxxx	= Array para atualizacao dos impostos
@Param   cIxxxxx 	= Código do borderô em processamento

@author pequim

@since 26/09/2014
@version 1.0
/*/
//-----------------------------------------------------------------------------------------
Function FDxxxxxxx(nQxxx,c2wxxxxx,cOxxxx,a3axxxxxx,cIxxxxx,l3bxxxxxx,c25xxxxxx)

Local c1ixxx 	:= ""
Local nX	 	:= 0
Local n38xxxx	:= 0

DEFAULT nQxxx 		:= 0
DEFAULT c2wxxxxx	:= "FK1"
DEFAULT cOxxxx		:= ""
DEFAULT a3axxxxxx	:= {}
DEFAULT l3bxxxxxx	:= .F.
DEFAULT c25xxxxxx	:= ""

n38xxxx	:= Len(a3axxxxxx)

__l3xxxxx		:= ExistFunc("FTemMotor") .And. FTemMotor()

IF nQxxx == 1	//Inclusao

	//gravação da FK7 X FK3
	//Para titulos em bordoro, verifico se existe FK3 anterior
	dbSelectArea("FK3")
	dbSetOrder(2)


	For nX := 1 to n38xxxx

		If !l3bxxxxxx .And. MsSeek(xFilial("FK3") + c2wxxxxx + cOxxxx + a3axxxxxx[nX][1])
			Exit
		Endif

		//Houve calculo do imposto - Gravo FK3
		If a3axxxxxx[nX][2] > 0

			c1ixxx:= FINFKSID('FK3', 'FK3_IDFK3')

			//Gravação da FK7 X FK3
			RecLock("FK3",.T.)

			FK3_FILIAL	:= xFilial("FK3")
			FK3_IDFK3	:= c1ixxx
			FK3_DATA	:= dDataBase
			FK3_VALOR	:= a3axxxxxx[nX,2]
			FK3_MOEDA	:= "01"
			FK3_NATURE	:= a3axxxxxx[nX,3]
			FK3_RECPAG	:= "R"
			FK3_IDRET	:= a3axxxxxx[nx,4]
			FK3_IMPOS	:= a3axxxxxx[nX,1]
			FK3_FILORI	:= SE1->E1_FILORIG
			FK3_BASIMP	:= a3axxxxxx[nX,6]
			FK3_ORIGEM	:= FunName()
			FK3_IDORIG	:= cOxxxx
			FK3_TABORI	:= c2wxxxxx
			FK3_STATUS 	:= '1'
			If !Empty(c25xxxxxx) 
				FK3_CODRET := c25xxxxxx
			EndIf

			If __l3xxxxx .and. Len(a3axxxxxx[nX]) > 7
				FK3_CODFKM	:= a3axxxxxx[nX,8]
				FK3_CLIFOR	:= a3axxxxxx[nX,9]
				FK3_LOJA	:= a3axxxxxx[nX,10]
				FK3_CGC		:= a3axxxxxx[nX,11]
				FK3_RAICGC	:= Substr(a3axxxxxx[nX,11], 1, 8)
			Endif

			MsUnlock()
	 	Endif
	Next

ElseIf nQxxx == 2		//Alteracao

	// Gravação da FK7 X FK3
	dbSelectArea("FK3")
	dbSetOrder(2)
	For nX := 1 to n38xxxx
		If MsSeek(xFilial("FK3")+c2wxxxxx+cOxxxx+a3axxxxxx[nX,1])
			RecLock("FK3",.F.)
			FK3->FK3_IDRET	:= a3axxxxxx[nx,4]
			MsUnlock()
			FK3->(dbSkip())
		Endif
	Next
ElseIf nQxxx == 3		//Exclusao
	// Gravação da FK7 X FK3
	dbSelectArea("FK3")
	dbSetOrder(2)
	For nX := 1 to n38xxxx
		If MsSeek(xFilial("FK3")+c2wxxxxx+cOxxxx+a3axxxxxx[nX,1])
			RecLock("FK3",.F.)
			dbDelete()
			MsUnlock()
		Endif
	Next
Endif

Return .T.

//-----------------------------------------------------------------------------------------
/*/
{Protheus.doc} FIxxxxxxxx
Deleta registros da SE5 e gera estornos nas FKs

@author pequim

@since 26/09/2014
@version 1.0
/*/
//-----------------------------------------------------------------------------------------
Function FIxxxxxxxx()
	Local c1oxxxxxxx As Char
	Local a1pxxxxxxx As Array
	Local a1yxxxxx   As Array
	Local o39xxxxxx  As Object
	Local o13xxxx    As Object

	//Inicializa variáveis
	c1oxxxxxxx := Iif(AllTrim(SE5->E5_ORIGEM) == "FINA891", STR0171, STR0170)
	a1pxxxxxxx := GetArea()
	a1yxxxxx   := SE1->(GetArea())
	o39xxxxxx  := Nil
	o13xxxx    := Nil

	If !Empty(SE5->E5_IDORIG)
		o39xxxxxx := FWLoadModel("FINM010")
		o39xxxxxx:SetOperation(MODEL_OPERATION_UPDATE)
		o39xxxxxx:Activate()
		o39xxxxxx:SetValue("MASTER", "E5_GRV", .T. )
		o39xxxxxx:SetValue("MASTER", "HISTMOV", c1oxxxxxxx)
		o39xxxxxx:SetValue( "MASTER", "E5_OPERACAO", 3 )
		o13xxxx := o39xxxxxx:GetModel( "FKADETAIL" )

		If o13xxxx:SeekLine({{"FKA_IDORIG", SE5->E5_IDORIG}})
			If o39xxxxxx:VldData()
				o39xxxxxx:CommitData()
				SE5->(dbGoto(o39xxxxxx:GetValue("MASTER", "E5_RECNO")))
			Else
				l7xx := .F.
				cLog := cValToChar(o39xxxxxx:GetErrorMessage()[4]) + ' - '
				cLog += cValToChar(o39xxxxxx:GetErrorMessage()[5]) + ' - '
				cLog += cValToChar(o39xxxxxx:GetErrorMessage()[6])
				Help(Nil, Nil, "M030VALID", Nil, cLog, 1, 0)
			Endif
		Endif

		o39xxxxxx:DeActivate()
		o39xxxxxx:Destroy()
		o39xxxxxx := Nil
		o13xxxx   := Nil

		If __l3xxxxx
			FMRDelImp("FK1", SE5->E5_IDORIG)
		Endif
	Else
		Reclock("SE5",.F.)
		SE5->(DbDelete())
		SE5->(MsUnlock())
	EndIf

	RestArea(a1yxxxxx)
	RestArea(a1pxxxxxxx)
	FwFreeArray(a1yxxxxx)
	FwFreeArray(a1pxxxxxxx)
Return .T.

/*/{Protheus.doc} FJxxxxxxxx()
Função para realizar o cálculo de imposto através do motor de retenções

@param c1jxxx, Natureza para cálculo do imposto pelo motor de retenções
@param c1kxxx, Cliente para cálculo do imposto pelo motor de retenções
@param c39xxxx, Loja para cálculo do imposto pelo motor de retenções
@param c1lxxx, Filial de origem para cálculo do imposto pelo motor de retenções
@param n3axxxx, V0xxx base para cálculo do imposto pelo motor de retenções
@param d3bxxxx, Data para cálculo do imposto pelo motor de retenções
@param c1qxxxxxxx, Tipo do tíutlo para cálculo do imposto pelo motor de retenções

@author Rodrigo Oliveira
@since 26/03/2018
@version 12
/*/
Static Function FJxxxxxxxx( c1jxxx As Char, c1kxxx As Char, c39xxxx As Char, c1lxxx As Char, n3axxxx As Numeric, d3bxxxx As Date, c1qxxxxxxx As Char )
	Local nZ As Numeric
	Local c3cxxxxxx As Char
	Local l1mxxx As Logical
	Local l1nxxx As Logical
	Local l1oxxx As Logical
	Local l2yxxxxx As Logical
	Local l2zxxxxx As Logical
	Local l30xxxxx As Logical
	Local l31xxxxx As Logical
	Local l32xxxxx As Logical
	Local l33xxxxx As Logical

	Default c1jxxx := ""
	Default c1kxxx := ""
	Default c39xxxx := ""
	Default c1lxxx := ""
	Default n3axxxx := 0
	Default d3bxxxx	:= CtoD("//")
	Default c1qxxxxxxx := ""

	c3cxxxxxx := FWxFilial( "SE1", SE1->E1_FILORIG ) + "|" + SE1->E1_PREFIXO + "|" + SE1->E1_NUM + "|" + SE1->E1_PARCELA + "|" + SE1->E1_TIPO + "|" + SE1->E1_CLIENTE + "|" + SE1->E1_LOJA

	n1xx 		:= 0
	nGxxxxx 	:= 0
	n4xxx 		:= 0
	n5xxx 		:= 0
	__n3xxxx 	:= 0
	l1mxxx 	:= .F.
	l1nxxx 	:= .F.
	l1oxxx 	:= .F.
	l2yxxxxx 	:= .F.
	l2zxxxxx 	:= .F.
	l30xxxxx 	:= .F.
	l31xxxxx 	:= .F.
	l32xxxxx 	:= .F.
	l33xxxxx 	:= .F.

	/*-------------------------------------------
	Estrutura da aImpos
	[1] = Codigo do tipo de imposto (FKM_CODIGO)
	[2] = Base do imposto
	[3] = V0xxx calculado do imposto
	[4] = Base de retenção do imposto
	[5] = V0xxx a reter do imposto
	[6] = IDRET FK4
	[7] = Array contendo os Recnos FK3 das pendências de retenção
	[8] = Tipo do Imposto (SX5 - 0C )
	[9] = Fato gerador ( 1=Competência; 2=Caixa )
	[10] = Natureza do imposto
	[11] = Tabela onde foi gerado o imposto
	[12] = Recno do titulo de imposto gerado
	[13] = Ação aplicada no V0xxx da nota na emissão(1 = subtrai, 2 = soma, 3 = sem ação)
	[14] = Carteira de movimento na emissão (1 = Pagar, 2 = Receber)
	[15] = Tipo de movimento na emissão (1 = Abtimento, 2 = Provisão, 3 = Retenção, 4 = Não Gerar)
	[16] = Ação aplicada no V0xxx da nota na baixa(1 = subtrai, 2 = soma, 3 = sem ação)
	[17] = Carteira de movimento na baixa (1 = Pagar, 2 = Receber)
	[18] = Tipo de movimento na baixa (1 = Abtimento, 2 = Provisão, 3 = Retenção, 4 = Não Gerar)
	[19] = Ação sobre títulos de antecipação pagamento/recebimento: 1 = Retém, 2 = Provisiona, 3 = sem ação
	--------------------------------------------*/
	__a2xxxx := FINCalImp( "2", c1jxxx, c1kxxx, c39xxxx, c1lxxx, n3axxxx, d3bxxxx, .T., {}, c1qxxxxxxx,c3cxxxxxx,Nil, {} )

	For nZ := 1 To Len( __a2xxxx )
		Do Case
			Case __a2xxxx[nZ,8] == "P0x"
				n1xx	+= __a2xxxx[nZ,5]
				n1rxxxxx	:= n1xx
				l1mxxx 	:= .T.
				l2yxxxxx 	:= (__a2xxxx[nZ,9] == "2")
				l31xxxxx 	:= .T.
			Case __a2xxxx[nZ,8] == "COF"
				nGxxxxx += __a2xxxx[nZ,5]
				n1sxxxxx	:= nGxxxxx
				l1nxxx 	:= .T.
				l2zxxxxx 	:= (__a2xxxx[nZ,9] == "2")
				l32xxxxx 	:= .T.
			Case __a2xxxx[nZ,8] == "CSL"
				n4xxx	+= __a2xxxx[nZ,5]
				n1txxxxx	:= n4xxx
				l1oxxx 	:= .T.
				l30xxxxx 	:= (__a2xxxx[nZ,9] == "2")
				l33xxxxx	:= .T.
			Case __a2xxxx[nZ,8] == "IRF"
				n5xxx	+= __a2xxxx[nZ,5]
				__l1xxxx	:= .T.
				__lExxxxxx := (__a2xxxx[nZ,9] == "2")
				__lRaRtIrf := .T.
			OtherWise
				__n3xxxx	+= __a2xxxx[nZ,5]
				__lFxxxxxx	:= (__a2xxxx[nZ,9] == "2")
				__lRaRtMT	:= .T.
		EndCase
	Next nZ

	__l0xxxx := l1mxxx .Or. l1nxxx .Or. l1oxxx
	__lDxxxxxx := l2yxxxxx .Or. l2zxxxxx .Or. l30xxxxx

	__n4xxxxx := n1xx + nGxxxxx + n4xxx + n5xxx + __n3xxxx

Return __a2xxxx

/*/{Protheus.doc} LKxxxxxxxx()
Função para limpar as variáveis estáticas utilizadas para o motor de retenções

@author Rodrigo Oliveira
@since 26/03/2018
@version 12
/*/
Static Function LKxxxxxxxx()

	//Limpa as variáveis de configuração
	__l0xxxx := .F.
	__lDxxxxxx := .F.
	__l1xxxx := .F.
	__lExxxxxx := .F.
	__lRaRtIrf := .F.

	//Limpa as variáveis de cálculo
	__nGxxxxxx := 0
	__nHxxxxxx := 0
	__nIxxxxxx := 0
	__nJxxxxxx := 0

	aSize ( __a2xxxx, 0 )
	__a2xxxx := {}

	__l3xxxxx := .F.

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc}FLxxxxxxxx
Função para cálculo e gravação dos impostos retidos via motor

@author Ana Paula Nascimento


@since  23/10/2018
@version 12
/*/
//-------------------------------------------------------------------
Function FLxxxxxxxx(a19xxxx As Array,cIxxxxx As Character,c13xxxxxx As Character,n3cxxxx As Numeric)
	Local nX 			As Numeric
	Local n3dxxxxxx 	As Numeric
	Local nQxxxxxx		As Numeric
	Local a3dxxxx		As Array
	Local c16xxxx		As Character
	Local c27xxxx 		As Character
	Local c1vxxxxxx 	As Character
	Local c1wxxxxxx 	As Character
	Local nVxxxxxxx 	As Character
	Local c11xxxxxxx 	As Character
	Local l7xx			As Logical
	Local l34xxxxx 		As Logical
	Local l35xxxxx 		As Logical

	Default a19xxxx := {}
	Default cIxxxxx := ""
	Default c13xxxxxx := ""
	Default n3cxxxx := 0

	nX			:= 0
	c16xxxx 	:= FunName()
	n3dxxxxxx 	:= 0
	a3dxxxx 	:= {}
	c27xxxx	:= ""
	nVxxxxxxx 	:= "01"
	l7xx		:= .T.
	l34xxxxx	:= FwIsInCallStack("FINA590")
	l35xxxxx	:= Alltrim(FunName()) $ "FINA890"
	c16xxxx 	:= Iif(!l34xxxxx,FunName(),"FINA590")


	If Len(a19xxxx) > 0

		c11xxxxxxx 	:= FaNxtSeqBx("SE1")  // Sequencia da baixa do adiantamento + 1

		dVxxxx		:=	CriaVar("E1_BAIXA")
		nQxxxxxx 	:=	If(SE1->E1_MOEDA > 1, If(SE1->E1_TXMOEDA > 0, SE1->E1_TXMOEDA,RecMoeda(dVxxxx,SE1->E1_MOEDA)),0)
		//Dados da tabela auxiliar com o código do título a pagar
		c1vxxxxxx := xFilial("SE1") + "|" +  SE1->E1_PREFIXO + "|" + SE1->E1_NUM    + "|" + SE1->E1_PARCELA + "|" + SE1->E1_TIPO    + "|" + SE1->E1_CLIENTE+ "|" + SE1->E1_LOJA
		c1wxxxxxx := FINGRVFK7( "SE1", c1vxxxxxx )

		c1uxxxxxx := ""

		//---------------------------------------------------------------
		//Ativa o modelo de Baixas a RECEBER
		//---------------------------------------------------------------
		//Define os campos que não existem nas FKs e que serão gravados apenas na E5, para que a gravação da E5 continue igual
		If !Empty(c1uxxxxxx)
			c1uxxxxxx += "|"
		Endif
		c1uxxxxxx := "{"
		c1uxxxxxx += " {'E5_DTDIGIT' , dDataBase}"
		c1uxxxxxx += ",{'E5_PREFIXO' , SE1->E1_PREFIXO}"
		c1uxxxxxx += ",{'E5_NUMERO'  , SE1->E1_NUM}"
		c1uxxxxxx += ",{'E5_PARCELA' , SE1->E1_PARCELA}"
		c1uxxxxxx += ",{'E5_CLIFOR'  , SE1->E1_CLIENTE}"
		c1uxxxxxx += ",{'E5_CLIENTE' , SE1->E1_CLIENTE}"
		c1uxxxxxx += ",{'E5_BENEF'   , SE1->E1_NOMCLI}"
		c1uxxxxxx += ",{'E5_LOJA'    , SE1->E1_LOJA}"
		c1uxxxxxx += ",{'E5_TIPO'    , SE1->E1_TIPO}"
		c1uxxxxxx += ",{'E5_DTDISPO' , dDatabase}"
		c1uxxxxxx += "}"

		o1fxxxxx := FWLoadModel("FINM010") //Model de baixas de titulo a Receber
		o1fxxxxx:SetOperation( MODEL_OPERATION_INSERT ) //Inclusao
		o1fxxxxx:Activate()
		o1fxxxxx:SetValue( "MASTER", "E5_GRV", .T. ) //Informa se vai gravar SE5 ou não
		o1fxxxxx:SetValue( "MASTER", "E5_CAMPOS", c1uxxxxxx ) //Informa os campos da SE5 que serão gravados indepentes de FK5
		If l35xxxxx
			o1fxxxxx:SetValue( "MASTER", "HISTMOV", "FINA891-Ger.Imp.-PIX")
		Else
			o1fxxxxx:SetValue( "MASTER", "HISTMOV", "F0xxxxx-Ger.Imp.-Bordero")
		EndIf
		o1fxxxxx:SetValue( "MASTER", "NOVOPROC", .T. ) //Informa que a inclusão será feita com um novo número de processo

		cIdFK1 := FWUUIDV4()

		//Dados do Processo - Define a chave da FK5 no IDORIG
		o13xxxx := o1fxxxxx:GetModel("FKADETAIL")

		o13xxxx:SetValue( "FKA_IDORIG", cIdFK1 )
		o13xxxx:SetValue( "FKA_TABORI", "FK1" )

		o12xxxx := o1fxxxxx:GetModel("FK1DETAIL")
		o15xxxx := o1fxxxxx:GetModel("FK4DETAIL")
		o14xxxx := o1fxxxxx:GetModel("FK3DETAIL")

		//Dados da baixa a pagar
		o12xxxx:SetValue( "FK1_IDDOC" , c1wxxxxxx )
		o12xxxx:SetValue( "FK1_IDFK1" , cIdFK1 )
		o12xxxx:SetValue( "FK1_DATA"  , dDatabase )
		o12xxxx:SetValue( "FK1_NATURE", SE1->E1_NATUREZ )
		o12xxxx:SetValue( "FK1_RECPAG", "R" )
		o12xxxx:SetValue( "FK1_TPDOC" , "BA")
		o12xxxx:SetValue( "FK1_MOTBX" , "IMR")
		o12xxxx:SetValue( "FK1_ORIGEM", FunName() )
		o12xxxx:SetValue( "FK1_SEQ"   , c11xxxxxxx )
		o12xxxx:SetValue( "FK1_CCUSTO", SE1->E1_CCUSTO)
		o12xxxx:SetValue( "FK1_DOC"   , cIxxxxx )
		o12xxxx:SetValue( "FK1_VALOR" , Iif(l34xxxxx .or. l35xxxxx, n3cxxxx, __n4xxxxx))
		o12xxxx:SetValue( "FK1_VLMOE2", Iif(l34xxxxx .or. l35xxxxx, n3cxxxx, __n4xxxxx))
		o12xxxx:SetValue( "FK1_MOEDA" , nVxxxxxxx)
		o12xxxx:SetValue( "FK1_TXMOED", nQxxxxxx)
		o12xxxx:SetValue( "FK1_FILORI", SE1->E1_FILORIG)
		If l35xxxxx
			o12xxxx:SetValue( "FK1_HISTOR", "FINA891-Ger.Imp.-PIX")
		Else
			o12xxxx:SetValue( "FK1_HISTOR", "F0xxxxx-Ger.Imp.-Bordero")
		EndIf

		For nX := 1 to Len(a19xxxx)

			aadd(a3dxxxx,{a19xxxx[nX,8],a19xxxx[nX,3] ,a19xxxx[nX,10],"", a19xxxx[nX,5], a19xxxx[nX,2], a19xxxx[nX,4], a19xxxx[nX,1] })

			//Caso tenha retenção, gravo uma baixa por imposto.
			If a19xxxx[nX,5] > 0 .And. a19xxxx[nX,9] == "2"

				If a3dxxxx[nX,2] > 0
					c1ixxx := GetSx8Num('FK3', 'FK3_IDFK3')
					ConfirmSx8()


					If a3dxxxx[nX][5] > 0
						cIdFK4:= GetSx8Num('FK4', 'FK4_IDFK4')
						ConfirmSx8()
						a3dxxxx[nX,4] := cIdFK4
						a19xxxx[nX,6] := cIdFK4
		       	Endif

					If !o14xxxx:IsEmpty()
						//Inclui a quantidade de linhas necessárias
						o14xxxx:AddLine()

						//Vai para linha criada
						o14xxxx:GoLine( o14xxxx:Length() )
					Endif

					//---------------------------------------------
					// Grava Imposto Calculado
					//---------------------------------------------
					o14xxxx:SetValue( "FK3_IDFK3" , c1ixxx				)
					o14xxxx:SetValue( "FK3_DATA"  , dDataBase			)
					o14xxxx:SetValue( "FK3_ORIGEM", c16xxxx			)
					o14xxxx:SetValue( "FK3_IMPOS" , a3dxxxx[nX][1]	)
					o14xxxx:SetValue( "FK3_RECPAG", "R"				)
					o14xxxx:SetValue( "FK3_MOEDA" , "01"				)
					o14xxxx:SetValue( "FK3_VALOR" , a3dxxxx[nX][2]	)
					o14xxxx:LoadValue( "FK3_NATURE", a3dxxxx[nX][3]	)
					o14xxxx:SetValue( "FK3_FILORI", SE1->E1_FILORIG 	)
					o14xxxx:SetValue( "FK3_BASIMP", a3dxxxx[nX][6]	)
					o14xxxx:SetValue( "FK3_IDORIG", cIdFK1				)
					o14xxxx:SetValue( "FK3_TABORI", "FK1"				)
		          	o14xxxx:SetValue( "FK3_IDRET" , a3dxxxx[nX,4]		)
		        	o14xxxx:SetValue( "FK3_CODFKM", a3dxxxx[nX,8] 	)
		        	o14xxxx:SetValue( "FK3_CLIFOR", SA1->A1_COD 		)
		        	o14xxxx:SetValue( "FK3_LOJA"  , SA1->A1_LOJA 		)
		        	o14xxxx:SetValue( "FK3_CGC"   , SA1->A1_CGC 		)
		        	o14xxxx:SetValue( "FK3_RAICGC", Substr(SA1->A1_CGC, 1, 8) )
		       Endif
					//---------------------------------------------
					// Grava Imposto Retido
					//---------------------------------------------
					If a3dxxxx[nX][5] > 0   //Houve retencao
						If !o15xxxx:IsEmpty()
							//Inclui a quantidade de linhas necessárias
							o15xxxx:AddLine()

							//Vai para linha criada
							o15xxxx:GoLine( o15xxxx:Length() )
						Endif

						o15xxxx:SetValue( "FK4_IDFK4" , a3dxxxx[nx,4]		)
						o15xxxx:SetValue( "FK4_DATA"  , dDataBase			)
						o15xxxx:SetValue( "FK4_ORIGEM", c16xxxx			)
						o15xxxx:SetValue( "FK4_IMPOS" , a3dxxxx[nx,1]		)
						o15xxxx:SetValue( "FK4_RECPAG", "R"				)
						o15xxxx:SetValue( "FK4_MOEDA" , "01"				)
						o15xxxx:SetValue( "FK4_VALOR" , a3dxxxx[nX,5]		)
						o15xxxx:LoadValue( "FK4_NATURE", a3dxxxx[nX,3]		)
						o15xxxx:SetValue( "FK4_FILORI", SE1->E1_FILORIG 	)
						o15xxxx:SetValue( "FK4_BASIMP", a3dxxxx[nX][7]	)
						o15xxxx:SetValue( "FK4_CODFKM", a3dxxxx[nX,8] 	)
						o15xxxx:SetValue( "FK4_CLIFOR", SA1->A1_COD 		)
						o15xxxx:SetValue( "FK4_LOJA"  , SA1->A1_LOJA 		)
						o15xxxx:SetValue( "FK4_CGC"   , SA1->A1_CGC 		)
						o15xxxx:SetValue( "FK4_RAICGC", Substr(SA1->A1_CGC, 1, 8) )
						// Atualizacao de retencao da FK3 - Cumulatividade
						If __l3xxxxx .And. Len(a19xxxx[nX,7]) > 0 .And. a19xxxx[nX,7,1] > 0
							FK3->(DbGoTo(a19xxxx[nX,7,1]))
							RecLock("FK3")
							FK3->FK3_IDRET := a19xxxx[nX,6]
							FK3->(MsUnlock())
						EndIf
					Endif
			ElseIf a19xxxx[nX,3] > 0 .And. a19xxxx[nX,9] == "2"		//teve calculo mas não retenção

					a3dxxxx := {}

					//Dados da tabela auxiliar com o código do título a pagar
					c1vxxxxxx := xFilial("SE1") + "|" +  SE1->E1_PREFIXO + "|" + SE1->E1_NUM    + "|" + SE1->E1_PARCELA + "|" + ;
					             SE1->E1_TIPO    + "|" + SE1->E1_CLIENTE+ "|" + SE1->E1_LOJA
					c1wxxxxxx := FINGRVFK7( "SE1", c1vxxxxxx )

					aadd(a3dxxxx, {	a19xxxx[nX,8],  ;	//[1] = Tipo do Imposto (FOO)
									a19xxxx[nX,3],  ;	//[2] = V0xxx calculado do imposto
									a19xxxx[nX,10], ;	//[3] = Natureza do imposto
									a19xxxx[nX,6],  ;	//[4] = IDRET FK4
									a19xxxx[nX,5],  ;	//[5] = V0xxx a reter do imposto
									a19xxxx[nX,2],  ;	//[6] = Base do imposto
									a19xxxx[nX,4],  ;	//[7] = Base de retenção do imposto
									a19xxxx[nX,1],  ;	//[8] = Codigo do tipo de imposto (FKM_CODIGO)
									SA1->A1_COD ,  ;	//[9] = Código do Fornecedor
									SA1->A1_LOJA,  ;	//[10] = Loja do Fornecedor
									SA1->A1_CGC    } )	//[11] = CNPJ do Fornecedor

					FDxxxxxxx(1,"FK7",c1wxxxxxx,a3dxxxx,cIxxxxx,.T.)

					a3dxxxx := {}
			EndIf
		Next

		If o1fxxxxx:VldData()
		    o1fxxxxx:CommitData()
			SE5->(dbGoto(o1fxxxxx:GetValue( "MASTER", "E5_RECNO" )))
			o1fxxxxx:DeActivate()
		Else
			l7xx := .F.
		    cLog := cValToChar(o1fxxxxx:GetErrorMessage()[4]) + ' - '
		    cLog += cValToChar(o1fxxxxx:GetErrorMessage()[5]) + ' - '
		    cLog += cValToChar(o1fxxxxx:GetErrorMessage()[6])

		    Help( ,,"F061PCCBOR",,cLog, 1, 0 )
		Endif
	EndIf

	If __n4xxxxx > 0 .Or. n3cxxxx > 0

  		Reclock("SE1",.F.)
  		If __n4xxxxx > 0 .And. !l34xxxxx .And. n3cxxxx == 0
			SE1->E1_SALDO 	:= SE1->E1_SALDO - __n4xxxxx
			SE1->E1_VALLIQ	:= SE1->E1_VALLIQ + __n4xxxxx
		ElseIf (l34xxxxx .or. l35xxxxx) .And. n3cxxxx > 0 .And. __n4xxxxx == 0
			SE1->E1_SALDO 	:= SE1->E1_SALDO - n3cxxxx
			SE1->E1_VALLIQ	:= SE1->E1_VALLIQ + n3cxxxx
		Endif
		SE1->E1_SITUACA	:=	c13xxxxxx
		MsUnlock()

 	// Gravacao das retencoes - Motor de Retencoes
 		FinSetAPrc("FK1")
 		FinGrvImp("2" , SE1->(Recno()), a19xxxx, If( l35xxxxx,"FINA890", If(!l34xxxxx,"F0xxxxx","FINA590") ), .F., {}, {}, .T., .F., .T., dVxxxx, "FK1",,.T.)
 		FinSetAPrc("")
	EndIf

Return

/*/{Protheus.doc} FMxxxxxxxx()
Função para validar se o fonte esta atualizado para garantir o funcionamento da contabilização off-line das transferências.

@version    12.1.23/12.1.25/12.1.27
@author     Rafael Riego
@since      12/06/2020
/*/
Function FMxxxxxxxx()
Return .T.

/*/{Protheus.doc} BExxxxxxx
    Validação para habilitar o checkbox para registro online de boletos
    @type  Static Function
    @author renato.ito
    @since 14/04/2021
    @version 12.1.33
    @param c1lxxxxx, Character, banco
    @param c1mxxxxx, Character, agencia
    @param c26xxxxxx, Character, conta
    @param l1jxxxxx, Logical, variável pra habilitar o checkbox
    @param lBolApi, Logical, variável pra marcar o checkbox
    @param c23xxxxxx, Character, controle do último banco testado para não acionar ao passar pelo campo
    @param c1cxxxxxxx, Character, Sub Conta
    @param c24xxxxxx, Character, Espécie do Boleto
    @param c1exxxxxxx, Character, Código Banco Febraban
    @return Logical, true
/*/
Static Function BExxxxxxx(c1lxxxxx As Character, c1mxxxxx As Character, c26xxxxxx As Character, l1jxxxxx As Logical, lBolApi As Logical, c23xxxxxx As Character, c1cxxxxxxx As Character, c24xxxxxx As Character, c1exxxxxxx As Character) As Logical

    If _l6xxxxx
        If c23xxxxxx <> (c1lxxxxx + c1mxxxxx + c26xxxxxx)
            c23xxxxxx := c1lxxxxx + c1mxxxxx + c26xxxxxx
			lBolApi := l1jxxxxx := F713VldBco(FwXfilial("SA6"), c1lxxxxx, c1mxxxxx, c26xxxxxx, @c1exxxxxxx, @_lLxxxxxxx)
            // zerando variáveis
            If (!lBolApi .AND. Type("o1gxxxx") == "O")
                c1cxxxxxxx       := Criavar("EA_SUBCTA" , .F.)
                c24xxxxxx        := Criavar("EA_ESPECIE", .F.)
                o1gxxxx:cCaption := Criavar("F77_DESCRI", .F.)
            EndIf
        EndIf
    EndIf
	
Return .T.

/*/{Protheus.doc} SNxxxxxxxx
    Validação da Sub Conta

    @type  Static Function
    @author alison.kaique
    @since 11/05/2021
    @version 12.1.33

    @param c1lxxxxx  , character, Código do Portador
    @param c1mxxxxx  , character, Número da Agência
    @param c26xxxxxx , character, Número da Conta Bancária
    @param c1cxxxxxxx, character, Sub Conta

    @return l7xx, logical, controle de processamento
/*/
Static Function SNxxxxxxxx(c1lxxxxx As Character, c1mxxxxx As Character, c26xxxxxx As Character, c1cxxxxxxx As Character)
    Local l7xx As Logical

    l7xx := NaoVazio(c1cxxxxxxx) .AND. ExistCpo("SEE", c1lxxxxx + c1mxxxxx + c26xxxxxx + c1cxxxxxxx)

	If l7xx .And. FindFunction("VldBanB001")
        l7xx := VldBanB001(c1lxxxxx, c1mxxxxx, c26xxxxxx, c1cxxxxxxx)
    EndIf
	
Return l7xx

/*/{Protheus.doc} EOxxxxxxxx
    Validação da Espécie do Boleto Registrado

    @type  Static Function
    @author alison.kaique
    @since 11/05/2021
    @version 12.1.33

    @param c1exxxxxxx, character, Código Banco Febraban
    @param c24xxxxxx , character, Espécie do Boleto

    @return l7xx, logical, controle de processamento
/*/
Static Function EOxxxxxxxx(c1exxxxxxx As Character, c24xxxxxx As Character) As Logical
    Local l7xx As Logical

    // valida se as variáveis existem
    l7xx := Type("o1gxxxx") == "O"

    // valida se registro existe
    If (l7xx .AND. NaoVazio(c24xxxxxx) .AND. ExistCpo("F77", c1exxxxxxx + c24xxxxxx))
        // atualiza descrição
        o1gxxxx:cCaption := AllTrim(Posicione('F77', 01, FWxFilial('F77') + c1exxxxxxx + c24xxxxxx, 'F77_DESCRI'))
    Else
        l7xx := .F.
    EndIf
Return l7xx

/*/{Protheus.doc} BFxxxxxxx
    Validação do CheckBox de Registro de Boleto

    @type  Static Function
    @author alison.kaique
    @since 11/05/2021
    @version 12.1.33

    @param lBolApi   , logical  , Registra o Boleto?
    @param c1cxxxxxxx, character, SubConta
    @param c24xxxxxx , character, Espécie do Boleto

    @return l7xx, logical, controle de processamento
/*/
Static Function BFxxxxxxx(lBolApi As Logical, c1cxxxxxxx As Character, c24xxxxxx As Character) As Logical
    Local l7xx As Logical

    l7xx := .T.

    // zerando variáveis
    If (!lBolApi .AND. Type("o1gxxxx") == "O")
        c1cxxxxxxx       := Criavar("EA_SUBCTA" , .F.)
        c24xxxxxx        := Criavar("EA_ESPECIE", .F.)
        o1gxxxx:cCaption := Criavar("F77_DESCRI", .F.)
    EndIf
Return l7xx

/*/{Protheus.doc} FPxxxxxxxx
	Retorna se o banco esta configurado para Boleto + PIX
	@type  Function
	@author Vitor Duca
	@since 26/01/2023
	@version 1.0
	@param c2pxxxxx, Character, FILORIG para ser considerada no xFilial do cadastro de bancos
	@param c17xxx, Character, Codigo do banco
	@param c2exxxxx, Character, Agencia do banco 
	@param cZxxxx, Character, Numero da conta do banco
	@return l7xx, Logical, Define se o banco esta configurado para boleto + PIX
/*/
Function FPxxxxxxxx(c2pxxxxx As Character, c17xxx As Character, c2exxxxx As Character, cZxxxx As Character) As Logical
	Local l7xx     As Logical
	Local j3exxxx  As Json
	Local a36xxxxx As Array
	
	//Parâmetros de entrada.
	Default c2pxxxxx := cFilAnt
	Default c17xxx   := ""
	Default c2exxxxx := ""
	Default cZxxxx   := ""
	
	//Inicializa variáveis
	l7xx     := .F.
	a36xxxxx := FwGetArea()
	
	SA6->(DbSetOrder(1))	
	
	If SA6->(DbSeek(FWxFilial("SA6", c2pxxxxx)+(c17xxx+c2exxxxx+cZxxxx))) .And. !Empty(SA6->A6_CFGBOL)		
		j3exxxx := JsonObject():new()
		
		If j3exxxx:FromJson(SA6->A6_CFGBOL) == Nil
			l7xx := (j3exxxx["layout"]:hasProperty("indicadorPix") .And. j3exxxx["layout"]["indicadorPix"] == 1)
		EndIf	
	EndIf
	
	FwRestArea(a36xxxxx)
Return l7xx

/*/{Protheus.doc} b7xxxxxx
	Verifica se a classe BillRelated autoriza o uso da tabela FK7.
	Retorna .T. quando permitido, .F. caso contrário ou em erro.
	@since 27/08/2025
	@version 1.0
/*/
Static Function b7xxxxxx(o2x As Object)
    Local l7xx As Logical
	Local l3exxxxxx As Logical
	
	Default o2x := Nil
	
	l7xx := .F.
    l3exxxxxx := .F.
   

	If (l3exxxxxx := FindClass('totvs.protheus.backoffice.fin.bills.related.BillRelated'))
		o2x := totvs.protheus.backoffice.fin.bills.related.BillRelated():New()
		If o2x <> Nil
			l7xx := o2x:canUseRelatedBill()
		EndIf
	EndIf

Return l7xx

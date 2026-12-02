#Include "protheus.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#Include "F0xxxxxx.CH"
#Include "FWLIBVERSION.CH"
#Include "FWMVCDEF.CH"

//Posicoes do Array  a3xx
#DEFINE _F8LXXXX  1
#DEFINE _L23X     2
#DEFINE _V2DXX    3
#DEFINE _M2EXX    4
#DEFINE _S2FXX    5
#DEFINE _S3NXXX   6
#DEFINE _E8MXXXX  7
#DEFINE _V3OXXX   8
#DEFINE _P8NXXXX  9
#DEFINE _NFX     10
#DEFINE _P8OXXXX 11
#DEFINE _T24X    12
#DEFINE _R2GXX   13
#DEFINE _R3PXXX  14
#DEFINE _R2HXX   15
#DEFINE _N25X    16
#DEFINE _J2IXX   17
#DEFINE _D8PXXXX 18
#DEFINE _N8QXXXX 19
#DEFINE _A3QXXX  20
#DEFINE _P2JXX   21
#DEFINE _M2KXX   22
#DEFINE _R8RXXXX 23
#DEFINE _R8SXXXX 24
#DEFINE _R3RXXX  25
#DEFINE _R2LXX   26
#DEFINE _R3SXXX  27 //Portugal
#DEFINE _R3TXXX  28
#DEFINE _R3UXXX  29 //Angola
#DEFINE _R3VXXX  30 //PERU
#DEFINE _CGX     31 //Controle de CBU - Argentina
#DEFINE _N2MXX   32 //EQUADOR


#DEFINE _C3WXXX  33 //CAJAME
#DEFINE _S3YXXX  34
#DEFINE _CHX     35
#DEFINE _T8TXXXX 36 //Taxa da moeda do título - Peru
#DEFINE _F8UXXXX 37
#DEFINE _F3ZXXX  38
#DEFINE _E40XXX  38 //indica o tamanho para o array a3xx

//Posicoes do ListBox

#DEFINE H26X		1
#DEFINE H59XXXXXX	2
#DEFINE H41XXX    	3
#DEFINE H42XXX    	4
#DEFINE H27X      	5
#DEFINE H8MXXXXX  	6
#DEFINE H8VXXXX 	7

//ARG
#DEFINE H8NXXXXX	8
#DEFINE H8WXXXX 	10
#DEFINE H5AXXXXXX	11
#DEFINE H8OXXXXX 	12
#DEFINE H8PXXXXX	13
#DEFINE H2NXX		14
#DEFINE H8QXXXXX	21
#DEFINE H2OXX		22
//URU
#DEFINE H5BXXXXXX   8 //Mesma posicao que as Ganancias pq so eh utilizado no Uruguai.
#DEFINE H8YXXXX    11 //Mesma posicao que as SUSS pq so eh utilizado no Uruguai.
// INI Portugal
#DEFINE H8RXXXXX    8 //Mesma posicao que as Ganancias pq so eh utilizado EM portugal.
#DEFINE H8SXXXXX    9 //ARG Tambem
#DEFINE H42XXXXXXX 10
//FIM PORTUGAL
//ANGOLA
#DEFINE H8TXXXXX    8 //A confirmar - Posicao do imposto RIE de Angola
//Fim Angola
//PERU
#DEFINE H8UXXXXX    8 //A confirmar - Posicao do imposto IGV DO PERU
//Fim PERU

#DEFINE H5CXXXXXX 	15
#DEFINE H5DXXXXXX 	16
#DEFINE H8VXXXXX 	17
#DEFINE H8WXXXXX 	18
#DEFINE H8YXXXXX  	19
#DEFINE H5EXXXXXX  	20
#DEFINE H8ZXXXXX    21

#DEFINE _P90XXXXX  01
#DEFINE _P5FXXXXXX 02
#DEFINE _P91XXXXX  03
#DEFINE _P5GXXXXXX 04
Static 	nDxxxxxx,nTxxxxxxx,nUxxxxxxx,n6xxxxx,nVxxxxxxx,n7xxxxx,nWxxxxxxx,n8xxxxx,nExxxxxx,n9xxxxx,nFxxxxxx
Static lYxxxxxxx,lZxxxxxxx
Static cAxxxxx,nGxxxxxx
Static n0xx :=0
Static l10xxxxxx := ExistBlock("F085aChS") .and. ExecBlock("F085aChS",.F.,.F.)
Static l11xxxxxx := FindFunction("FWCodFil")
STATIC l0xxx	 := FindFunction("FinModProc")
Static l12xxxxxx
Static __l22xxxxxxx
Static _c1xxx	:= ""
Static nBxxxxx := 0
Static cCxxxxx := ""
// TRADUCAO DE CH'S PARA PORTUGAL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ F0xxxxxx ³ Autor ³ Bruno Sobieski         ³ Data ³ 23.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descriçào ³ Generar Retensión de Impuestos y Calcular Ganâncias para    ³±±
±±³          ³ las facturas de Compras. (AutomaTica)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cobranzas                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR    ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Jose Aurelio    ³21/11/01³11106 ³Ajuste do ponto de entrada a085DEFS pa-³±±
±±³                ³        ³      ³ra que o mesmo trate o parametro "4".  ³±±
±±³                ³        ³      ³Dessa forma, esse ponto podera ser usa-³±±
±±³                ³        ³      ³do em DEFINE'S com Ordens de Pagamento ³±±
±±³Jose Aurelio    ³27/11/01³11714 ³Desabilitacao do teste para, se SE2 for³±±
±±³                ³        ³      ³vazio, nao permite acesso aos cadastros³±±
±±³Paulo Augusto   ³17/07/02³QNC   ³Substituida a Indregua pela FilBrowse  ³±±
±±³                ³        ³      ³para que seja possivel tirar o filtro  ³±±
±±³                ³        ³      ³na pesquisa dos titulos de abatimento, ³±±
±±³                ³        ³      ³para que os mesmos sejam baixados      ³±±
±±³C. Denardi      ³23/09/03³66.814³Filtrar titulos que nao foram liberados³±±
±±³                ³        ³      ³pela rotina FINA580 e quando o parame- ³±±
±±³                ³        ³      ³tro MV_CTLIPAG = .T.                   ³±±
±±³Dixon           ³24/11/04³      ³Inclusao de FT no filtro.              ³±±
±±³                  ³        ³      ³                                      ³±±
±±³Wagner Montenegro *08/06/10³      ³Add campo Natureza e gravação no SE2  ³±±
±±³  Adicionado consistencia na seleção de bancos X forma de pago.          ³±±
±±³  Adicionado consistencia na tributação de ITF X bancos.                 ³±±
±±³  Adicionado consistencia na seleção de titulos X Natureza(Incidencia ITF)³±±
±±³M. Camargo      ³18/04/13³THCETX³Modificación de la función C0xxxxxxx   ³±±
±±³				   ³        ³      ³para que considere todos los           ³±±
±±³                ³        ³      ³registros del proveedor de la SFH      ³±±
±±³M. Camargo      ³07/05/13³TF2479³Se agrega cálculo 4xmil Para colombia  ³±±
±±³				   ³        ³      ³cuando es debido diferido y acredita-  ³±±
±±³                ³        ³      ³ción inmediata.                        ³±±
±±³M. Camargo      ³23/05/13³THKCZR³Modificación de la función C2xxxxxxxx  ³±±
±±³				   ³23/05/13³THKCZR³para que considere el % de exención de IVA³±±
±±³L Samaniego     ³17/01/14³THKIIM³Modificacion en la funcion C2xxxxxxxx  ³±±
±±³                ³        ³      ³para la exencion de IVA                ³±±
±±³Laura Medina    ³21/01/14³TIAGWQ³Se modifico el calculo de la retencion ³±±
±±³                ³        ³      ³cuando sea necesario desglosar la aliq ³±±
±±³                ³        ³      ³por separado (SFF).                    ³±±
±±³EMANUEL V.V.    ³13/02/14³THKIIM³Corrección en la funcion C2xxxxxxxx    ³±±
±±³                ³        ³      ³para la exencion de IVA                ³±±
±±³Laura Medina    ³26/02/14³TIHNR4³Se agrego un PE FI85ATCH para agregar  ³±±
±±³                ³        ³      ³columnas en la venta "Elija el Cheque" ³±±
±±³                ³        ³      ³en Pago Diferenciado.                  ³±±
±±³Alfredo Medrano ³06/09/16³TWFLBM³Se agrega registro PA en SE2 cuando es ³±±
±±³                ³        ³      ³Anticipo en func F1xxxxxxxx.           ³±±
±±³                ³        ³      ³En func F1xxxxxx Valida Anticipo en    ³±±
±±³                ³        ³      ³Pago Automático. En Func F2xxxxxxx si  ³±±
±±³                ³        ³      ³es Anticipo se llena campo Modalidad   ³±±
±±³                ³        ³      ³En func a7xxxxxxxx se valida que la    ³±±
±±³                ³        ³      ³opción Pago Especial no este disponible³±±
±±³                ³        ³      ³para anticipos.                        ³±±
±±³                ³        ³      ³Los campos E2_NUM y E2_PREFIXO se llena³±±
±±³                ³        ³      ³con los campos correspondientes a Fac. ³±±
±±³                ³        ³      ³Anticipo. fKxxxxxxx obtiene el impuesto³±±
±±³                ³        ³      ³de la Fac.Anticipo f1oxxxxxxx obtiene  ³±±
±±³                ³        ³      ³consecutivo para Parcela MEX           ³±±
±±³                ³        ³      ³No permita seleccionar registros tipo  ³±±
±±³                ³        ³      ³título PA con modalidad informada donde³±±
±±³                ³        ³      ³el ED_OPERADT=SI en Func a7xxxxxxx MEX ³±±
±±³Jonathan Glez   ³14/12/16³SERINN001³Elimina funciones FA085vlna, ajusaSx1,  ³±±
±±³                ³        ³     -486³acertasx1, ajustasx3, FGxxxxxxxxx y se  ³±±
±±³                ³        ³         ³eliminan los funciones de PUTHELP.      ³±±
±±³Alf. Medrano    ³31/01/17³ MMI-4859³Merge 12.1.07 vs 12.1.14                ³±±
±±³  Marco A. Glz  ³27/04/17³ MMI-194 ³Se replica llamado(TWG704 - V11.8),     ³±±
±±³                ³        ³         ³Visualizar correctamente campo Modalidad³±±
±±³                ³        ³         ³en Orden de Pago, al existir punto      ³±±
±±³                ³        ³         ³de entrada A085ALNA. (MEX)              ³±±
±±³Ivan Gomez      ³01/11/17³DMICNS   ³Se agrega la validación correcta para   ³±±
±±³                ³        ³-128     ³ que tome el valor SE2->E2_FILORIG en   ³±±
±±³                ³        ³         ³ el campo SE5->E5_FILORIG cuando se     ³±±
±±³                ³        ³         ³realice la grabación de la ord de pag   ³±±
±±³M.Camargo       ³11/04/18³DMINA-761³Func. A0xxxxx: Se modifica valor de tasa³±±
±±³                ³        ³         ³de la moneda, cambio en llenado de array³±±
±±³                ³        ³         ³a3xx _T8TXXXX(PER).                     ³±±
±±³                ³        ³         ³Se modifica la conversion de la tasa    ³±±
±±³                ³        ³         ³para los documentos tipo TX, en las     ³±±
±±³                ³        ³         ³Ordenes de Pago. El cambios se realiza  ³±±
±±³                ³        ³         ³en la funcion AddSE2(). (PER)           ³±±
±±³                ³        ³         ³Se agrega funcionalidad para poder com- ³±±
±±³                ³        ³         ³pensar titulos entre filiales. se crea  ³±±
±±³                ³        ³         ³la variable lQxxxxxxxxx  y se modifica  ³±±
±±³                ³        ³         ³la función F1xxxxxxxx para posicionarse ³±±
±±³                ³        ³         ³en el titulo de la manera correcta.MEX  ³±±
±±³M.Camargo       ³14/07/18³DMINA-   ³Grabar valor en campo SFE->FE_SERIE2    ³±±
±±³                ³        ³3376     ³a partir del parámetro MV_CRSERIE para  ³±±
±±³                ³        ³         ³PERU.                                   ³±±
±±³M.Camargo       ³15/10/18³DMINA-   ³En Fun F8xxxxxxxx, dentro del cálculo de³±±
±±³                ³        ³4552     ³total de orden de pago se redondea el   ³±±
±±³                ³        ³         ³valor de la NF MEX.                     ³±±
±±³Alf. Medrano    ³07/11/18³DMINA-   ³En fun F1xxxxxxxx se asigna fil origen  ³±±
±±³                ³        ³         ³para descuentos, multas y intereses.    ³±±
±±³                ³        ³         ³en Fun GExxxxxxxx se asigna fil origen  ³±±
±±³                ³        ³         ³ para asignar a los pagos  MEX.         ³±±
±±³Oscar G.        ³19/12/18³DMINA-   ³En Fun F2xxxxxx se omite la alteracion  ³±±
±±³                ³        ³5269     ³de los val. a partir de un array temp.  ³±±
±±³Verónica Flores ³12/02/19³DMINA-   ³Se realiza replica de DMINA-4053 v12.1.7³±±
±±³                ³        ³5451     ³En fun F0xxxxxx se activa var lUUI si   ³±±
±±³                ³        ³  	      ³campo EK_UUID existe.En fun A0xxxxxxxx  ³±±
±±³                ³        ³     	  ³se asigna valor a campo EK_UUID cuando  ³±±
±±³                ³        ³         ³es TB y PA.En fun GExxxxxxxx se asigna  ³±±
±±³                ³        ³         ³valor a campo EK_UUID cuando es CT y CP ³±±
±±³                ³        ³         ³En fun F2xxxxxxx agrega campo EK_UUID   ³±±
±±³                ³        ³         ³a encabezado de la Orden Pag. En fun    ³±±
±±³                ³        ³         ³F2xxxxxx en modif. de la Orden Pag se   ³±±
±±³                ³        ³         ³asigna campo F1_UUID al encabezado del  ³±±
±±³                ³        ³         ³detalle y se asigna información. MEX    ³±±
±±³                ³        ³         ³En Fun A0xxxxxxxx se asigna a __cUUID   ³±±
±±³                ³        ³         ³la longitud de campo EK_UUID solo si el ³±±
±±³                ³        ³         ³campo existe. MEX                       ³±±
±±³M. Camargo      ³23/05/13³DMINA-   ³Modificación de la función Fa085Grv     ³±±
±±³                ³        ³6478     ³para que considere guardar campo E2_FIL-³±±
±±³                ³        ³         ³ORIG.                                   ³±±
±±³Oscar G.        ³05/02/20³DMINA-   ³En F2xxxxxx() se valida a18xx por error ³±±
±±³                ³        ³8024     ³log, en a4xxxxxxxx() se modifica calculo³±±
±±³                ³        ³         ³del valor cuando se agrega descuento, en³±±
±±³                ³        ³         ³F8xxxxxxxx() se abre tratamiento para NF³±±
±±³                ³        ³         ³ y localizacion para PER. (PER)         ³±±
±±³Eduardo Perez   ³06/02/20³DMINA-   ³Modificación de la función F2xxxxxxx    ³±±
±±³                ³        ³7987     ³para guardar el pais del proveedor y que³±±
±±³                ³        ³         ³realice la validacion del pais de forma ³±±
±±³                ³        ³         ³correcta                                ³±±
±±³Eduardo Perez   ³08/04/20³DMINA-   ³Modificación de la función F8xxxxxxxx   ³±±
±±³                ³        ³8495     ³para mostrar mensaje al usuario en      ³±±
±±³                ³        ³         ³de que la moneda selecciona para el pago³±±
±±³                ³        ³         ³no cuente con tipo de cambio del dia    ³±±
±±³Oscar G.        ³05/02/20³DMINA-   ³En A0xxxxxxxx() se si titulo tiene blo- ³±±
±±³                ³        ³8705     ³queo por calendario contable. (MEX)     ³±±
±±³José González   ³12/05/20³DMINA-   ³Se agrega validación en la función      ³±±
±±³                ³        ³8992     ³AFxxxxxxxx para cuando el valor a pagar ³±±
±±³                ³        ³         ³sea 0 no se realice actualización(COL)  ³±±
±±³ Marco A. Glez  ³28/05/20³DMINA-   ³Se agrega el grabado del campo EK_MSFIL ³±±
±±³                ³        ³9118     ³en los movimentos realizados en la tabla³±±
±±³                ³        ³         ³SEK (Filial Origen) - MEX               ³±±
±±³Oscar G.        ³27/05/20³DMINA-   ³Se crea Fun. a1rxxxxxxx() para manejo de³±±
±±³                ³        ³9028     ³descuentos globales, en fun. F2xxxxxx se³±±
±±³                ³        ³         ³corrige ventana de Modificar. (COL)     ³±±
±±³Alf. Medrano    ³03/07/20³DMINA-   ³Se modifica la fun F8xxxxxxxx dónde se  ³±±
±±³                ³        ³9446     ³corrige cálculo de conversión de monedas³±±
±±³                ³        ³         ³(PER)                                   ³±±
±±³José González   ³01/07/20³DMINA-   ³Se agrega el guardado  campo EK_NATUREZ ³±±
±±³                ³        ³8935     ³en la función a8xxxxxxxxxx(PER)         ³±±
±±³Eduardo Prez    ³12/08/20³DMINA-   ³Se modifica la fun F2xxxxxxx dónde se   ³±±
±±³                ³        ³9530     ³realiza la conversion del total a pagar ³±±
±±³                ³        ³         ³usando el tipo de cambio del dia(PER)   ³±±
±±³Oscar G.        ³14/09/20³DMINA-   ³Se ajusta conversion de monedas en fun. ³±±
±±³                ³        ³10068    ³F8xxxxxxxx(), se ajusta comportamiento  ³±±
±±³                ³        ³         ³de descuentos en fun. a4xxxxxxxx().(PER)³±±
±±³Cristian Franco ³14/09/20³DMICNS-  ³Se modifica la funcion F2xxxxxxx localiz³±±
±±³                ³        ³9286     ³ación ya que no mostraba correctamente  ³±±
±±³                ³        ³         ³los montos en el encabezado de OP       ³±±
±±³Verónica Flores ³04/02/21³DMINA-   ³Se modifica la funcion F8xxxxxxxx donde ³±±
±±³                ³        ³10929    ³realiza la conversión de la retención   ³±±
±±³                ³        ³         ³IR (PER).                               ³±±
±±³Luis Enríquez   ³13/02/21³DMINA-   ³Se elimina validación de cheques para   ³±±
±±³                ³        ³10663    ³realiza la conversión de la retención   ³±±
±±³Verónica Flores ³26/02/21³DMINA-   ³Se modifica el uso de la tasa en las    ³±±
±±³                ³        ³11055    ³detracciones "TX" sea usado el TC del   ³±±
±±³                ³        ³         ³documento (PER).                        ³±±
±±³ Marco A. Glez  ³17/04/21³DMINA-   ³Se utiliza la posicion del tipo de titu-³±±
±±³                ³        ³    12006³en el array para determinar el tipo de  ³±±
±±³                ³        ³         ³documento (PER).                        ³±±
±±³Diego Rivera    ³28/04/21³DMINA-   ³Replica de DMINA-10663 para Ecuador     ³±±
±±³                ³        ³11808    ³Se elimina validación de cheques para   ³±±
±±³                ³        ³         ³realizar la conversión de la retención  ³±±
±±³Luis Enríquez   ³25/07/21³DMINA-   ³Se utiliza la función SomaAbat() para su³±±
±±³                ³        ³13143    ³mar de manera correcta las retenciones x³±±
±±³                ³        ³         ³título para cálculo de valor neto. (EQU)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F0xxxxxx(a1xxxx,a2xxxx,n2xxx,nHxxxxxx)
//Declaracao de variaveis  usadas na indregua
Local lDxxxxx	:= SuperGetMv("MV_CTLIPAG") // Alteracao conforme BOPS 66.814
Local nIxxxxxx := SuperGetMV("MV_VLMINPG", .F., 0)
Local c13xxxxxx	:=	""
Local cExxxxx	:=	""
Local c3xxx		:= "FIN85A"
Local aJxxxxxx, n1xx
Local c4xxx		:= ""
Local c3xxxx    := ""
Local nA		:= 0
Local a4xxxx    := {}	
Local lFxxxxx   := .F.
Local aKxxxxxx:={}
Local aLxxxxxx:={}
Local aMxxxxxx:={}
Local o14xxxxxx := Nil //Instancia reutilizable de FINM030 (movimientos NO FK2) para el marcado de _LA
Local o15xxxxxx := Nil //Instancia reutilizable de FINM020 (movimientos FK2) para el marcado de _LA
Local a5xxxx := { { 'Empty(E2_BAIXA) .and. E2_SALDO == E2_VALOR' ,"BR_VERDE" },;
				  { 'E2_SALDO + E2_SDACRES > 0 .and. E2_SALDO <> E2_VALOR'	 ,"BR_AZUL"  },;
				  { '!Empty(E2_BAIXA) .and. E2_SALDO == 0'		 ,"BR_VERMELHO" },;
				  { '!Empty(E2_NUMBOR)'							 ,"BR_PRETO" },;
				  { 'E2_TIPO == "'+MVPAGANT+'" .and. ROUND(E2_SALDO,2) > 0',"BR_BRANCO" },;
				  { '!Empty(E2_NUMBOR) .and. E2_SALDO > 0 .and. E2_SALDO <> E2_VALOR',"BR_CINZA" } }

Private c6xxxx,c2xx,c16xxxxxx, c7xxxx,n8xxxx
Private lGxxxxx := Iif(SE2->(FieldPos("E2_VLBXPAR")>0),.T.,.F.)
Private aNxxxxxx:={}
//Declaracao de variaveis Multimoeda
Private cOxxxxxx,nC	:=	MoedFin()

//Declaracao de variaveis onde serao carregadas as perguntas
Private dHxxxxx,dPxxxxxx,c9xxxx,cIxxxxx,cJxxxxx,cKxxxxx,cLxxxxx,nQxxxxxx
Private nRxxxxxx,nSxxxxxx,nMxxxxx,lNxxxxx,lOxxxxx,l17xxxxxx,l18xxxxxx
Private lQxxxxxxxxx

//Declaracao de variaveis Multimoeda
Private a19xxxxxx	:=	{}
Private cTxxxxxx	:=	GetMark()
Private cUxxxxxx

//Declaracao das variaveis integracao contabil
Private cVxxxxxx   := ""
Private nPxxxxx    := 1
Private n23xxxxxxx := 0
Private cWxxxxxx   := ""
Private nAxxxx     := 2
Private l24xxxxxxx := .F.

//VAriavel para compatibilidade com a Enchoice da AxVisual
Private	a5xxx[0][0],a6xxx[0]
Private 	cYxxxxxx	:=	''
//Declaracao de vairaveis de uso geral
Private lBxxxx	:=	(GetNewPar("MV_RETPA","N") == "S")
Private n7xxx		:=	MsDecimais(1)
Private	n1axxxxxx	:=	1
Private l1bxxxxxx	:=	.F.
Private aCxxxx		:=	{}
Private a1cxxxxxx  := {}
Private b25xxxxxxx 	:= {|| FilBrowse("SE2",@a1cxxxxxx,@c16xxxxxx) }
Private a1dxxxxxx   := {}
Private nQxxxxx
Private c26xxxxxxx  := ""
Private l1exxxxxx	:=	(GetNewPar("MV_DIFCAMP","N") == "S")
Private lRxxxxx	:= .F.
Private a1fxxxxxx 	:= Array(3)
Private cSxxxxx := ""
Private	cTxxxxx := ""
Private	cUxxxxx := ""
Private nDxxxx
Private a8xxx   := {}
Private a1gxxxxxx := {} //Array para exibição de impostos com base no Configurador de Imposto FRM X FRN
Private nZxxxxxx :=0
Private n10xxxxx :=0
Private l11xxxxx := FindFunction("FinProcITF")
PRIVATE n12xxxxx := SuperGetMV("MV_FINLMCH",.F.,0.00)

Private lExxxx:= (cPaisLoc $ "ARG|PAR") .And. SF1->(FieldPos("F1_MSFIL")) > 0 .And. SD1->(FieldPos("D1_MSFIL")) > 0 .AND. SE2->(FieldPos("E2_MSFIL")) > 0;
					.And. !Empty(xFilial("SF1")) .And. FWCodFil()!=xFilial("SE2")

Private n1hxxxxxx:= 0
Private nRxxxxxxxxx:= 0
Private aVxxxxx:= {}
Private l1ixxxxxx := .F. //Se debe generar una retención adicional (TIAGWQ)
Private lFxxxx 	  := .F.
Private l1jxxxxxx := FieldPos("CO_TPMINRE") > 0
Private c1kxxxxxx := ""
Private l1lxxxxxx := IsBlind()
Private n13xxxxx :=0
Default a1xxxx := {}
Default a2xxxx := {}
Default n2xxx := 1
Default nHxxxxxx := 0
IF cPaisLoc=="PAR"
	Private n14xxxxx:=0
	Private n15xxxxx:=0
	Private a1mxxxxxx:={}	
ENDIF

/* Verificação do processo que está configurado para ser utilizado no Módulo Financeiro (Argentina) */
if cPaisloc == "ARG"
	Alert(STR0268)
	Return()
endif

If l0xxx
	If !FinModProc()
		Return()
	EndIf
EndIf
If isBlind()  .And. nHxxxxxx <> 0
	n1axxxxxx := nHxxxxxx
EndIf
If SX6->(Dbseek(xfilial("SX6")+"MV_MDCFIN"))
    lRxxxxx	:=Iif(!Empty(GETMV("MV_MDCFIN")),.T.,.F.)
EndIf
If cAxxxxx == Nil
	cAxxxxx	:= GETMV("MV_AGENTE")
Endif
If nGxxxxxx == Nil
	nGxxxxxx	:=	Val(GetMv("MV_MCUSTO"))
Endif
//Verifica se a moeda escolhida para o limite de credito esta em uso.
If Empty(GetMv("MV_MOEDA"+StrZero(nGxxxxxx,1)))
	MsgAlert(OemToAnsi(STR0142))
	Return nil
EndIf


/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A moeda 1 e tambem inclusa como um dummy, nao vai ter uso,            ³
//³mas simplifica todas as chamadas a funcao xMoeda, ja que posso        ³
//³passara a taxa usando a moeda como elemento do Array a19xxxxxx        ³
//³Exemplo xMoeda(E1_VALOR,E1_MOEDA,1,dDataBase,,a19xxxxxx[E1_MOEDA][2]) ³
//³Bruno - Paraguay 25/07/2000                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
//Inicializar Array com as cotacoes e Nomes de Moedas segundo o arquivo SM2
Aadd(a19xxxxxx,{"",1,PesqPict("SM2","M2_MOEDA1")})
For nA	:=	2	To nC
	cOxxxxxx	:=	Str(nA,IIf(nA <= 9,1,2))
	If !Empty(GetMv("MV_MOEDA"+cOxxxxxx))
		Aadd(a19xxxxxx,{GetMv("MV_MOEDA"+cOxxxxxx),RecMoeda(dDataBase,nA),PesqPict("SM2","M2_MOEDA"+cOxxxxxx) })
	Else
		Exit
	Endif
Next

/*
+-Preguntas---------------------------------+
¦  Mv_par01    ¿Del Vencimiento   ?         ¦
¦  Mv_par02    ¿Hasta Vencimiento ?         ¦
¦  Mv_par03    ¿Del Proveedor     ?         ¦
¦  Mv_par04    ¿Hasta Proveedor   ?         ¦
¦  Mv_par05    ¿Exibir ?  Todas/Pre-Ordens  ¦
¦  Mv_par06    ¿Filtra Generadas  ?         ¦
¦  Mv_par07    ¿Muestra Asientos  ?         ¦
¦  Mv_par08    ¿Aglomera Asientos ?         ¦
¦  Mv_par09    ¿Asientos On-Line  ?         ¦
¦  Mv_par10    Agrupar OP's por             ¦
¦  Mv_par11    Para saldo gerar   ?         ¦
¦  Mv_par12    Imprime Comprovante? PER     ¦
¦  Mv_par12    Considerar filial  ?         ¦
¦  Mv_par13    Nome rotina comprovante?     ¦
¦  Mv_par14    Edita nro. comprovante?(PERU)¦
+-------------------------------------------+
*/
If !Pergunte(c3xxx,.T.)
	Return nil
EndIf

oUxx := FWSX1Util():New()
oUxx:AddGroup("FIN85A")
oUxx:SearchGroup()
a4xxxx := oUxx:GetGroup("FIN85A")

If Len(a4xxxx[2]) >= 12 //Si existe pregunta de Considera Filial 
	lFxxxxx := .T.
EndIf

dHxxxxx		:= mv_par01
dPxxxxxx	:= mv_par02
c9xxxx   	:= mv_par03
cIxxxxx  	:= mv_par04
lShowPOrd  	:= (mv_par05==2)  // .t. se mostra apenas pre-ordens
lNxxxxx   	:= (mv_par06==1)
lOxxxxx		:= (mv_par07==1)
l17xxxxxx	:= (mv_par08==1)
l18xxxxxx	:= (mv_par09==1)
nQxxxxxx		:= mv_par10
lQxxxxxxxxx := .F.
IF (cPaisLoc $ "PER|MEX") .Or. (lFxxxxx .And. cPaisLoc $ "BOL|PAR")
	lQxxxxxxxxx := If(mv_par12==1,.T.,.F.)
ENDIF

If cPaisLoc == "ARG" .And. lBxxxx
	cYxxxxxx		:=	IIf((mv_par11$MVPAGANT),MVPAGANT,'')
Else
	cYxxxxxx		:=	IIf(Empty(mv_par11).Or. !(mv_par11$MV_CPNEG+"|"+MVPAGANT),'',mv_par11)
Endif

If Empty(cYxxxxxx)
	Help(" ",1,"A085SALDO")
	Return
Endif
c13xxxxxx	:=	GetSESTipos({|| ES_BXRCOP == "1"},"2|3")
c13xxxxxx	:=	IIf(Empty(c13xxxxxx),MVNOTAFIS+"/"+MVPAGANT+"/"+MVFATURA+"/NDP/NCP/LTR",c13xxxxxx)
c6xxxx 		:= CriaTrab(nil,.f.)

If cPaisLoc $ "MEX|BOL|PAR"
	If lQxxxxxxxxx
		c16xxxxxx   := 'E2_FILIAL=="'+xFilial("SE2")+'"'
		c16xxxxxx 	+= ' .And. E2_FORNECE>="'+c9xxxx+'".And.E2_FORNECE<="'+cIxxxxx+'".AND.E2_TIPO $"'+c13xxxxxx+ '"'
	Else
		c16xxxxxx 	:= ' E2_FORNECE>="'+c9xxxx+'".And.E2_FORNECE<="'+cIxxxxx+'".AND.E2_TIPO $"'+c13xxxxxx+ '"'
	EndIf
Else
	c16xxxxxx   := 'E2_FILIAL=="'+xFilial("SE2")+'"'
	c16xxxxxx 	+= ' .And. E2_FORNECE>="'+c9xxxx+'".And.E2_FORNECE<="'+cIxxxxx+'".AND.E2_TIPO $"'+c13xxxxxx + '"'
EndIf

c16xxxxxx 	+= '.And.Dtos(E2_VENCREA)>="'+dTos(dHxxxxx)+'".And.Dtos(E2_VENCREA)<="'+dTos(dPxxxxxx)+'".And.Dtos(E2_EMISSAO)<="'+dTos(dDataBase) +'".And.Dtos(E2_EMIS1)<="'+dTos(dDataBase) + '"'

// Filtra titulos que nao foram liberados pelo FINA580
// Esta condicao somente eh ativada qdo MV_CTLIPAG = .T.
// Alteracao conforme BOPS 66.814
If ( lDxxxxx )
	If cPaisLoc == "PAR"
		c16xxxxxx += ".And. F21xxxxxxx(E2_DATALIB,E2_SALDO,E2_SDACRES,E2_SDDECRE,E2_MOEDA,E2_EMIS1," + cValToChar(nIxxxxxx) + ") "
	Else
		c16xxxxxx += ".And. !Empty(E2_DATALIB) "
	Endif
	c16xxxxxx += ".And. Empty(E2_DATACAN)"
Endif
If lNxxxxx
	c16xxxxxx += '.And.(E2_SALDO +E2_SDACRES) > 0 '
EndIf

If lShowPOrd  // somente PRE-Ordenes de pagamento
	c16xxxxxx := c16xxxxxx + '.And.E2_PREOK=="S"'
EndIf

If ExistBlock("A085ABRW")
	cExxxxx	:=	ExecBlock("A085ABRW",.F.,.F.)
Endif
If !Empty(cExxxxx)
	c16xxxxxx := c16xxxxxx + '.And.'+cExxxxx
Endif

c2xx := "E2_FILIAL+E2_FORNECE+E2_LOJA+DTOS(E2_VENCREA)"
c7xxxx := OemToAnsi(STR0004) //"Proveedor + Sucursal + Vencimiento"

DbSelectArea("SE2")
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processar filtro na MarkBrowse                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(b25xxxxxxx)
nSaveOrder:=indexord()

cCadastro := OemToAnsi(STR0006)  //"Generacion de la Orden de Pago Automatica"

Private aRotina := MenuDef(@nZxxxxxx,@n10xxxxx)

cUxxxxxx := GetMark()

SX3->(dbSetOrder(1))
If !l1lxxxxxx
	MarkBrow("SE2","E2_OK","F1uxxxxxxx()",,,cUxxxxxx,"A2xxxxxxxxxx(@nZxxxxxx,@n10xxxxx)",,,,"a7xxxxxxx(,@nZxxxxxx,@n10xxxxx)",,,,a5xxxx)
Else
	a1dxxxxxx := aClone(a2xxxx)
	A0xxxxxxxx(nZxxxxxx,n10xxxxx,a1xxxx)

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desbloquear os registros locados pela seleção do Usario no MarkBrowse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SE2")
dbSetOrder(1)

DbUnlockAll()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa Filtro e reabre indices com RetIndex                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("SE2",a1cxxxxxx)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³A085aPgAutºAutor  ³Bruno Sobieski      ºFecha ³  01/16/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Geracao de ordem de pagamento multiple.                    º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A0xxxxxxxx(nZxxxxxx,n10xxxxx,a16xxxxx)        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
Local a3xx  := {}
Local nC	:= 0
Local nI    := 0
Local nX 	:= 0
Local l17xxxxx := (GetNewPar("MV_CERTRET","N") == "S")
Local lTxxxxxxxxx := ExistBlock("F085ARRSE2")
Local aWxxxxx := {}
// variaveis privadas usadas no F2xxxxxxx
Private aGxxxx	 :=	{}
Private a27xxxxxxx := {}
Private o4xx,o5xx,c18xxxxx,o19xxxxx ,oYxxxxx,o9xxx
Private aHxxxx
Private aZxxxxx,o6xx
Private n28xxxxxxx	:=	0	,n29xxxxxxx:=0,o2axxxxxxx,o2bxxxxxxx
Private o1nxxxxxx,oAxxx
Private o1oxxxxxx
Private oIxxxx,nJxxxx
Private o10xxxx
Private o1pxxxxxx,o2cxxxxxxx
Private oBxxx,oCxxx
Private a1qxxxxxx := {}

//Variaves relativas ao multimoeda (usadas no F2xxxxxxx)
Private oKxxxx
Private o7xx,cLxxxx	:=	MV_MOEDA1 ,aMxxxx	:=	{}
Private cNxxxx:=Criavar("A6_COD"),c1axxxxx	:=	Criavar("A6_AGENCIA"),cOxxxx:=Criavar("A6_NUMCON")
Private cDxxx:=Criavar("A2_EST")
Private c0x	:=	Criavar("F4_CODIGO")
Private n11xxxx := Criavar("FF_GRUPO")
Private cPxxxx := Criavar("FF_ITEM")
Private cQxxxx := Iif(SEK->(FieldPos("EK_NUMOPER"))>0,Criavar("EK_NUMOPER"),"")
Private n12xxxx := Iif(SEK->(FieldPos("EK_TOTANT"))>0,Criavar("EK_TOTANT")  ,"")
Private c13xxxx,a14xxxx:={}
Private c15xxxx,a16xxxx:={}
Private d1rxxxxxx  := dDataBase
Private d2dxxxxxxx := dDataBase
Private c8xx	   := Criavar("F4_CODIGO")
Private a1bxxxxx
Private n1cxxxxx   := 0 //Base para retenção de PA Automatico

Private n1sxxxxxx  := 0.00
Private n17xxxx    := 0.00
Private o9xx	,	cAxx	:=""
Private n18xxxx    := 0.00
Private c1txxxxxx  := Criavar("ED_CODIGO")
PRIVATE n1uxxxxxx := 0
Private cExxx := Iif(SEK->(FieldPos("EK_DCONCEP"))>0,space(255),"")
Private a19xxxx :={}
Private n1vxxxxxx := 0, n1wxxxxxx := 0
Default a16xxxxx := {}
// Verifica se pode ser incluido mov. com essa data
If !DtMovFin(ddatabase,,"1")
	Return  .F.
EndIf
n1axxxxxx := 1
//Carregar combo com as moedas
Aadd(aMxxxx,MV_MOEDA1)
For nC	:=	2	To Len(a19xxxxxx)
	Aadd(aMxxxx,a19xxxxxx[nC][1])
Next

//Forco para que seja inclusao
aRotina[3][4]	:=	3

/*Essa variavel é private, dessa forma, sempre quando for fazer um novo pagamento garantimos que ela está sendo zerada.
Problema identificado quando fazia um pagamento, e nãoo fechava a tela, o valor ficava carregado.
*/
n13xxxxx := 0 

//Carrega o Array SE2 com todas as informacoes do pagamento
Processa({|| F1xxxxxx(@a3xx)})

If lTxxxxxxxxx
	aWxxxxx := ExecBlock("F085ARRSE2",.F.,.F.,{a3xx})
	If ValType(aWxxxxx) = "A"
   	a3xx := aClone(aWxxxxx)
	Endif
Endif

If Len(a3xx) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a gravacao dos lancamentos do SIGAPCO          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoIniLan("000313")

	//Monta interface com o Usuario
	If F2xxxxxxx(@a3xx,@nZxxxxxx,@n10xxxxx,@a1qxxxxxx)
		// Gravacao

		Processa({|| F1xxxxxxxx(a3xx,,,,@nZxxxxxx,@n10xxxxx,@a1qxxxxxx) })

		IF cPaisLoc == "PER" .And. Len(a8xxx) > 0
			IF MV_PAR12 == 1
				For nI:=1 to Len(a8xxx)
					If a8xxx[nI][3] == "I"
						bBlock := &("{||"+Alltrim(mv_par13)+"(a8xxx[nI][1],a8xxx[nI][2],.T.)"+"}")
						Eval(bBLock)
					EndIf
				Next nI
			EndIf
		EndIf

		a1gxxxxxx := {}
		a1fxxxxxx := Array(3)

	Else
		//Cancela as retençãos calculadas com base no Conf. de Impostos
		If cPaisLoc $ "COS|DOM"
			F1exxxxxxx()
		EndIf
		a1gxxxxxx := {}
		a1fxxxxxx := Array(3)
	Endif

	If l1lxxxxxx
		c1txxxxxx := a16xxxxx[1][2]
		c13xxxx := a16xxxxx[2][2]
		If a16xxxxx[2][2] $ "TF|EF"
			nJxxxx := 3
		EndIf
		cNxxxx := a16xxxxx[3][2]
		c1axxxxx := a16xxxxx[4][2]
		cOxxxx:= a16xxxxx[5][2]
		Processa({|| F1xxxxxxxx(a3xx,,,,@nZxxxxxx,@n10xxxxx,@a1qxxxxxx) })
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza a gravacao dos lancamentos do SIGAPCO ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoFinLan("000313")

Endif

//Set Filter to
Eval(b25xxxxxxx)

//Forco para que seja visualizacao e naio voltar
aRotina[3][4]	:=	2

// Substituido pelo assistente de conversao do AP5 IDE em 09/09/99 ==> __Return( .F. )
Return( .F. )        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³Fa085GravaºAutor  ³Leonardo Gentile    ºFecha ³  01/15/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Gravacao da orden de PAGO                                   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function F1xxxxxxxx(a3xx,l1x,a1axxxx,l1dxxxxx,nZxxxxxx,n10xxxxx,a1qxxxxxx)
Local nA,nI,nJ,nK,nQ
Local a1exxxxx 		:=	Array(MoedFin())
Local cBxx  		:= ""
Local nFxxx 		:= 0
Local aGxxx			:=	{}
Local n1yxxxxxx 	:=	1
Local lUxxxxxxxxxx 	:=	.F.
Local l1fxxxxx 		:=	.F.
Local c3xxxx    	:= ""
Local l1bxxxx 		:= .F.
Local c1cxxxx		:= ""
Local cRxxxx 		:= ""
Local n1zxxxxxx		:= 1
Local a20xxxxxx		:= { 1 }
Local a1gxxxxx		:= {}
Local a1hxxxxx		:= {}
Local c2exxxxxxx	:= {}
Local a1ixxxxx		:= {}
Local a1jxxxxx		:= {}
Local c1dxxxx		:=	''
Local l1kxxxxx		:= .F.
Local ny			:= 1
Local nx			:= 1
Local a1exxxx		:= {}
Local a2fxxxxxxx	:= {}
Local a2gxxxxxxx	:= {}
Local nC			:= 1
local c1fxxxx		:= Alltrim( n11xxxx ) + Alltrim( cPxxxx )
Local a1lxxxxx		:= {}
Local l1mxxxxx		:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/ )
Local aHxxx			:= {}
Local aSxxxx		:= {}
Local n1nxxxxx    := 0
Local l11xxxxx    := FindFunction("FinProcITF")
Local a1gxxxx     := {}
Local lCxx		  := .F.
Local n21xxxxxx	  := 0
Local c1hxxxx 	  := " "
Local nDxx    	  := 0
Local c1oxxxxx    := " "
Local c1pxxxxx    := " "
Local n1ixxxx     := 0
Local n1jxxxx  	  := 0
Local l2hxxxxxxx 	:= .F.
local nTxxxx		:=GetNewPar("MV_RMCOLIG",0)
Local n1kxxxx		:= 0
Local l22xxxxxx		:=(Iif( FindFunction("IsIntegTop"),IsIntegTop(),.F.))
Local l2ixxxxxxx 	:= ExistBlock("F85ALTVAL")
Local l23xxxxxx		:= .F.
Local aIxxx  := {}
Local nUxxxx:=0
Local nVxxxx:=0
Local n1lxxxx:=0
Local n1qxxxxx:=1
Local l1rxxxxx		:= ExistBlock("FA085CERT")
Local l24xxxxxx		:= .F.
Local c25xxxxxx		:= "financiero-protheus_cantidad-op-mod1-com-retenciones-registradas-por-pais-por-empresa_total"
Local c2jxxxxxxx	:= ""
Local l2kxxxxxxx	:= GetRemoteType() == 5 //Ejecución realizada mediante versión web
Local aBxxxxxxxxxxx := {}
Local c1sxxxxx		:= FunName()
Local c1mxxxx		:= xFilial("SE5")
Local c26xxxxxx		:= ""
Local c27xxxxxx		:= ""
Local n28xxxxxx		:= 0
Local n29xxxxxx		:= 0
Local n2axxxxxx		:= 0
Local n1txxxxx		:= 0
Local c2bxxxxxx		:= ""
Local lJxxx 		:=.T.
Local l1nxxxx		:= IsBlind()
Local n1uxxxxx		:= 0
Local n1vxxxxx		:= 0
Local a1wxxxxx      := {}
Local l1yxxxxx		:= .F.
Local l2cxxxxxx     := FindFunction("FINXFLAG")
Local l2lxxxxxxx    := FindFunction("FINXACTSE5")
Local l2mxxxxxxx 	:= cPaisLoc $ 'URU|BOL|PTG|ANG|PER|VEN|PAR'  // Paises que generan Cert. Retenci�n
Local n2dxxxxxx 	:= 0
Private d1zxxxxx 	:=	dDatabase      //PA - Anticipos
Private c2nxxxxxxx 	:=	Space(TamSX3("EK_FORNECE")[1])
Private cKxxx		:=	Space(TamSX3("EK_LOJA")[1])
Private c20xxxxx 	:=	Space(TamSX3("EK_FORNECE")[1])
Private c1oxxxx	    :=	Space(TamSX3("EK_LOJA")[1])
Private cLxxx       :=	Space(TamSX3("A2_NOME")[1])
Private cExx		:=	Space(TamSX3("A2_CGC")[1])
Private c21xxxxx	:=	Iif(SA1->(FieldPos("A2_CONTATO"))>0,Space(TamSX3("A2_CONTATO")[1]),"")
Private cFxx		:=	Iif(SA1->(FieldPos("A2_TEL"))>0,	Space(TamSX3("A2_TEL")[1]),"")

If cPaisLoc == "MEX" .And. l2ixxxxxxx
	l23xxxxxx := ExecBlock("F85ALTVAL",.F.,.F.)
EndIf

If ExistBlock("F085NOSHW")
	l2hxxxxxxx := ExecBlock("F085NOSHW",.F.,.F.)
	If ValType(l2hxxxxxxx) != "L"
		l2hxxxxxxx := .F.
	EndIf
EndIf

If lYxxxxxxx == Nil
	lYxxxxxxx	:=	ExistBlock("A085ATIT")
Endif
Private c1pxxxx	:= ""
Private c22xxxxx	:= ""
Private a1qxxxx 	:={}
Private a1rxxxx	:= {}
Private cExxx := Iif(SEK->(FieldPos("EK_DCONCEP"))>0,cExxx,"")
DEFAULT a1axxxx	:=	{}
DEFAULT l1dxxxxx  := .F.
DEFAULT a1qxxxxxx :={}

//+---------------------------------------------------------+
//¦ Generar asientos contables                              ¦
//+---------------------------------------------------------+
If l18xxxxxx
	//+--------------------------------------------------------------+
	//¦ Nao Gerar os lancamento Contabeis On-Line                    ¦
	//+--------------------------------------------------------------+
	l24xxxxxxx := VerPadrao("570")
EndIf
If l24xxxxxxx
	//+--------------------------------------------------------------+
	//¦ Posiciona numero do Lote para Lancamentos do Financeiro      ¦
	//+--------------------------------------------------------------+
	dbSelectArea("SX5")
	dbSeek(xFilial()+"09FIN")
	cWxxxxxx:=IIF(Found(),Trim(X5_DESCRI),"FIN")
EndIf
If l24xxxxxxx
	nPxxxxx := HeadProva( cWxxxxxx,;
	                      "PAGO011",;
	                      substr( cUsuario, 7, 6 ),;
	                      @cVxxxxxx )

	If nPxxxxx <= 0
		Help(" ",1,"A100NOPROV")
	EndIf
	a1gxxxx := { nPxxxxx, "570", "FINA085", "PAGO011", cWxxxxxx }
Else
	a1gxxxx := {}
EndIf
l1x	:=	Iif(l1x==Nil,.F.,l1x)

If	l1x
	nFxxx	:=	1
Else
	aEval( a3xx, {|x,y| nFxxx+=Len( a3xx[y][1])}  )
Endif

ProcRegua(2*Len(a3xx)+nFxxx)

a8xxx:={}

For ni := 1 to Len(aGxxxx)

	If aGxxxx[ni][H26X] <> 1  // se !ok
		Loop
	EndIf
	lJxxx :=.T.
	n2dxxxxxx := 0

	WHILE !LockByName("EK_Prs"+cFilAnt,.T.,!Empty(cFilAnt)) 
		If l2mxxxxxxx
			If !l1nxxxx
				//"Actualmente, el proceso de integracion de la Orden de Pago esta en uso. Al finalizar este proceso, se dara inicio a esta peticion. "
				//"Desea esperar hasta que el proceso este disponible? // Si se confirma y el proceso siguen en uso, este mensaje sera mostrado nuevamente en 10 segundos."
				lJxxx := MsgYesNo(STR0290 + CRLF + STR0291 + CRLF + CRLF + STR0292) 
			EndIf
			If lJxxx
				Sleep(10000) // espera 10 segundos
			Else
				Exit
			EndIF
		Else
			n2dxxxxxx++
			If n2dxxxxxx > 30
				lJxxx := .F.
				Exit
			EndIF
			Sleep(2000) // espera 2 segundo
		EndIf
	EndDo

	If !lJxxx
		aCxxxx:={}
		Exit
	EndIf

	Begin Transaction
	//Flag CBU
	lCxx := Iif(cPaisLoc == "ARG",aGxxxx[ni][H2NXX],.F.)

	//Inicializar array dos valores Baixados
	For nA	:=	1	To	Len(a1exxxxx)
		a1exxxxx[nA]	:=	0
	Next
	// pega novo numero de ordem de pago

	c1pxxxx := StrZero(Val(GetSxeNum("SEK","EK_ORDPAGO")),TamSx3("EK_ORDPAGO")[1])
	c22xxxxx := F1zxxxxxxx(c1pxxxx)

	// rDMAKE PARA ALTERAR A NUMERACAO DA oRDEM DE PAGO
	If ExistBlock("A085NORP")
		c22xxxxx :=	ExecBlock("A085NORP",.F.,.F.,c22xxxxx)
	Endif

	aCxxxx:={}  // Redefinir o array dos doctos de retencoes

	SEK->(DbSetOrder(1))
	l1bxxxx := SEK->(DbSeek(xFilial("SEK")+c22xxxxx,.F.))
	If __lSx8
		If !l1bxxxx
			If c1pxxxx == c22xxxxx
		 		ConfirmSx8()
			ElseIf c1pxxxx > c22xxxxx
				RollBackSX8()
			EndIf
		Else
			RollBackSX8()
			Final(OemToAnsi(STR0156),OemToAnsi(STR0157))
		EndIf
	EndIf
	c1pxxxx    	:= Soma1(GetMv("MV_NUMLIQ"),6)
	l1fxxxxx	:=	.F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Determinar se o pago foi feito em uma unica moeda, para gravar ³
	//³todas as retencoes nessa moeda (BOPS 76135)                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	n1zxxxxxx	:=	1

	For nj := 1 to Len( a3xx[ni][1])

		IncProc()

		If (!(a3xx[ni][1][nj][_T24X] $ MVABATIM ).Or. ( cPaisLoc $ "PER|EQU" .And. a3xx[ni][1][nj][_T24X] == "IR-")) .And. a3xx[ni][1][nj][_P2JXX] > 0
		SE2->(DbSetOrder(1))
			If Empty(a3xx[ni][1][nj][_P8OXXXX])
				If  cPaisLoc $ "URU|MEX|PER|COL|EQU|BOL|CHI|PAR"
					a3xx[ni][1][nj][_P8OXXXX]  := Space(TamSX3("E2_PARCELA")[1])
				Else
					a3xx[ni][1][nj][_P8OXXXX]  := " "
				Endif
			EndIf
			If cPaisLoc == "MEX"
				 c2bxxxxxx:= a3xx[ni][1][nj][_F3ZXXX]+a3xx[ni][1][nj][_P8NXXXX]+a3xx[ni][1][nj][_NFX]+a3xx[ni][1][nj][_P8OXXXX]+;
							 a3xx[ni][1][nj][_T24X]+a3xx[ni][1][nj][_F8LXXXX]+a3xx[ni][1][nj][_L23X]

				 c27xxxxxx:= a3xx[ni][1][nj][_F3ZXXX]+"|"+a3xx[ni][1][nj][_P8NXXXX]+"|"+a3xx[ni][1][nj][_NFX]+"|"+a3xx[ni][1][nj][_P8OXXXX]+"|"+;
							 a3xx[ni][1][nj][_T24X]+"|"+a3xx[ni][1][nj][_F8LXXXX]+"|"+a3xx[ni][1][nj][_L23X]
			Else
				c2bxxxxxx := xFilial("SE2")+a3xx[ni][1][nj][_P8NXXXX]+a3xx[ni][1][nj][_NFX]+a3xx[ni][1][nj][_P8OXXXX]+;
							a3xx[ni][1][nj][_T24X]+a3xx[ni][1][nj][_F8LXXXX]+a3xx[ni][1][nj][_L23X]

				c27xxxxxx := xFilial("SE2")+"|"+a3xx[ni][1][nj][_P8NXXXX]+"|"+a3xx[ni][1][nj][_NFX]+"|"+a3xx[ni][1][nj][_P8OXXXX]+"|"+;
							a3xx[ni][1][nj][_T24X]+"|"+a3xx[ni][1][nj][_F8LXXXX]+"|"+a3xx[ni][1][nj][_L23X]
			EndIf

			SE2->(MsSeek(c2bxxxxxx))
			cBxx:=FaNxtSeqBx("SE2")

			//Gera a chave do titulo na FK7.
			//Caso o titulo já tenha cadastro no FK7, devolve a chave existente
			c26xxxxxx := FINGRVFK7("SE2", c27xxxxxx)

			n2axxxxxx := 0
			n1txxxxx  := 0
			a7qxxxxx  := {}

			If 	cPaisLoc $ "DOM|COS"
				If l1x	.And. !Empty(c1txxxxxx)
					//Geração das Retenções de Impostos
					If 	!SE2->E2_TIPO $ "CH |PA "
						fNxxxxxxxxx("9", c1txxxxxx, a3xx[ni][1][nj][3], a3xx[ni][1][nj][_P8NXXXX], a3xx[ni][1][nj][_NFX], a3xx[ni][1][nj][_F8LXXXX])
					EndIf
					fNxxxxxxxxx("2", c1txxxxxx, a3xx[ni][1][nj][3], a3xx[ni][1][nj][_P8NXXXX], a3xx[ni][1][nj][_NFX], a3xx[ni][1][nj][_F8LXXXX])
				Else
					c5jxxxx     := F1cxxxxxxx(SE2->E2_NATUREZ)
					n1jxxxx 	:= F19xxxxxxx()
					If n1jxxxx  > 0 .And. c5jxxxx == "2" .And. Empty(SE2->E2_BAIXA)  .And. SE2->E2_VALLIQ == 0 .And. a3xx[ni][1][nj][3] < SE2->E2_VALOR
						a3xx[ni][1][nj][3] := a3xx[ni][1][nj][3] + n1jxxxx
					EndIf
					If 	!SE2->E2_TIPO $ "CH |PA "
						//Geração das Retenções de Impostos
						fNxxxxxxxxx("2", a3xx[ni][1][nj][19], a3xx[ni][1][nj][3], a3xx[ni][1][nj][_P8NXXXX], a3xx[ni][1][nj][_NFX], a3xx[ni][1][nj][_F8LXXXX])
                    EndIf
				EndIf
			Endif

			n1lxxxx := ASCAN(a19xxxx,{|x|  x[1] == a3xx[ni][1][nj][1]+ a3xx[ni][1][nj][2] +a3xx[ni][1][nj][9] + a3xx[ni][1][nj][10] + a3xx[ni][1][nj][11] + a3xx[ni][1][nj][12] })
			If n1lxxxx > 0
				nVxxxx:=a19xxxx[n1lxxxx][2][1]
				nUxxxx:=a19xxxx[n1lxxxx][3][1]
			Else
				nVxxxx:=a3xx[ni][1][nj][_J2IXX  ]
				nUxxxx:=a3xx[ni][1][nj][_M2KXX  ]
			Endif

			If a3xx[ni][1][nj][_J2IXX  ] > 0  // existem juros
				AAdd(a7qxxxxx, {})
				nArFK6		:= Len((a7qxxxxx))
				n28xxxxxx := a3xx[ni][1][nj][_J2IXX  ]
				n1vxxxxx  := Round(xMoeda( a3xx[ni][1][nj][_J2IXX  ], a3xx[ni][1][nj][_M2EXX  ], 1,,5,a19xxxxxx[a3xx[ni][1][nj][_M2EXX  ]][2]),MsDecimais(1))
				AAdd(a7qxxxxx[nArFK6], {"FK6_VALMOV", n28xxxxxx	})
				AAdd(a7qxxxxx[nArFK6], {"FK6_VALCAL", 0			})
				AAdd(a7qxxxxx[nArFK6], {"FK6_TPDESC", '2'		})
				AAdd(a7qxxxxx[nArFK6], {"FK6_TPDOC" , 'JR'		})
				AAdd(a7qxxxxx[nArFK6], {"FK6_RECPAG", 'P'		})
				AAdd(a7qxxxxx[nArFK6], {"FK6_TABORI", 'FK2'		})
				AAdd(a7qxxxxx[nArFK6], {"FK6_DATA"  , dDataBase	})
				AAdd(a7qxxxxx[nArFK6], {"FK6_MOEDA" , StrZero( a3xx[ni][1][nj][_M2EXX  ],2)})
				AAdd(a7qxxxxx[nArFK6], {"FK6_VLMOE2", n1vxxxxx})
				AAdd(a7qxxxxx[nArFK6], {"FK6_TXMOED", a19xxxxxx[a3xx[ni][1][nj][_M2EXX  ]][2]})
				AAdd(a7qxxxxx[nArFK6], {"FK6_ORIGEM", c1sxxxxx	})
				AAdd(a7qxxxxx[nArFK6], {"FK6_HISTOR", Alltrim(STR0071)}) //"Interes pago sobre titulo"
			EndIf

			If a3xx[ni][1][nj][_M2KXX  ] > 0 //Existe Multa
				AAdd(a7qxxxxx,{})
				nArFK6		:= Len((a7qxxxxx))
				n29xxxxxx	:= a3xx[ni][1][nj][_M2KXX  ]
				n1uxxxxx	:= Round(xMoeda( a3xx[ni][1][nj][_M2KXX  ], a3xx[ni][1][nj][_M2EXX  ], 1,,5,a19xxxxxx[a3xx[ni][1][nj][_M2EXX  ]][2]),MsDecimais(1))
				AAdd(a7qxxxxx[nArFK6], {"FK6_VALMOV", n29xxxxxx	})
				AAdd(a7qxxxxx[nArFK6], {"FK6_VALCAL", 0			})
				AAdd(a7qxxxxx[nArFK6], {"FK6_TPDESC", '2'		})
				AAdd(a7qxxxxx[nArFK6], {"FK6_TPDOC" , 'MT'		})
				AAdd(a7qxxxxx[nArFK6], {"FK6_RECPAG", 'P'		})
				AAdd(a7qxxxxx[nArFK6], {"FK6_TABORI", 'FK2'		})
				AAdd(a7qxxxxx[nArFK6], {"FK6_DATA"  , dDataBase	})
				AAdd(a7qxxxxx[nArFK6], {"FK6_MOEDA" , StrZero( a3xx[ni][1][nj][_M2EXX  ],2)})
				AAdd(a7qxxxxx[nArFK6], {"FK6_VLMOE2", n1uxxxxx})
				AAdd(a7qxxxxx[nArFK6], {"FK6_TXMOED", a19xxxxxx[a3xx[ni][1][nj][_M2EXX  ]][2]} )
				AAdd(a7qxxxxx[nArFK6], {"FK6_ORIGEM", c1sxxxxx	})
				AAdd(a7qxxxxx[nArFK6], {"FK6_HISTOR", Alltrim(STR0144)} ) //"Multa sobre Pago de Titulo"
			Endif
			If a3xx[ni][1][nj][_D8PXXXX] > 0  // existem descontos
				AAdd(a7qxxxxx,{})
				nArFK6 := Len((a7qxxxxx))
				If cPaisLoc $ "MEX|PER|COL"
					If a3xx[ni][1][nj][_M2EXX] == 1
						n2axxxxxx := a3xx[ni][1][nj][_D8PXXXX]
						n1txxxxx  := Abs( Round(xMoeda(a3xx[ni][1][nj][_D8PXXXX],a3xx[ni][1][nj][_M2EXX],1,,5,a19xxxxxx[a3xx[ni][1][nj][_M2EXX]][2]),MsDecimais(1)) )
					Else
						n2axxxxxx := Abs( Round(xMoeda(a3xx[ni][1][nj][_D8PXXXX],a3xx[ni][1][nj][_M2EXX],1,,5,a19xxxxxx[a3xx[ni][1][nj][_M2EXX]][2]),MsDecimais(1)) )
						n1txxxxx  := a3xx[ni][1][nj][_D8PXXXX]
					EndIf
				Else
					n2axxxxxx := a3xx[ni][1][nj][_D8PXXXX]
					n1txxxxx  := Round(xMoeda( a3xx[ni][1][nj][_D8PXXXX], a3xx[ni][1][nj][_M2EXX  ], 1,,5,a19xxxxxx[a3xx[ni][1][nj][_M2EXX  ]][2]),MsDecimais(1))
				EndIf
				AAdd(a7qxxxxx[nArFK6], {"FK6_VALMOV", n1txxxxx	})
				AAdd(a7qxxxxx[nArFK6], {"FK6_VALCAL", 0			})
				AAdd(a7qxxxxx[nArFK6], {"FK6_TPDESC", '2'		})
				AAdd(a7qxxxxx[nArFK6], {"FK6_TPDOC" , 'DC'		})
				AAdd(a7qxxxxx[nArFK6], {"FK6_RECPAG", 'P'		})
				AAdd(a7qxxxxx[nArFK6], {"FK6_TABORI", 'FK2'		})
				AAdd(a7qxxxxx[nArFK6], {"FK6_DATA"  , dDataBase	})
				AAdd(a7qxxxxx[nArFK6], {"FK6_MOEDA" , StrZero( a3xx[ni][1][nj][_M2EXX  ],2)} )
				AAdd(a7qxxxxx[nArFK6], {"FK6_VLMOE2", n2axxxxxx	})
				AAdd(a7qxxxxx[nArFK6], {"FK6_TXMOED", a19xxxxxx[a3xx[ni][1][nj][_M2EXX  ]][2]} )
				AAdd(a7qxxxxx[nArFK6], {"FK6_ORIGEM", c1sxxxxx}	)
				AAdd(a7qxxxxx[nArFK6], {"FK6_HISTOR", Alltrim(STR0072)} ) //"Descuento sobre pago de titulo"
			EndIf

			c4yxxxxx  := IIf(cPaisLoc $ "ARG|PAR|MEX|COL|PER", a3xx[ni][1][nj][_F8UXXXX ], cFilAnt)
			c52xxxxxx := " {"
			c52xxxxxx += " {'E5_FILIAL'		, '" + c1mxxxx + "'}"
			c52xxxxxx += ",{'E5_FILORIG'	, '" + c4yxxxxx + "'}"
			c52xxxxxx += ",{'E5_RECPAG'		, 'P' }"
			c52xxxxxx += ",{'E5_HISTOR'		, '" + STR0073 + "'}" //'BJ.TIT.P/ORD.PAGO'
			c52xxxxxx += ",{'E5_DTDIGIT'	, SToD('" + DToS(dDataBase) + "')}"
			c52xxxxxx += ",{'E5_DATA'		, SToD('" + DToS(dDataBase) + "')}"
			c52xxxxxx += ",{'E5_NATUREZ'	, '" + a3xx[ni][1][nj][_N8QXXXX] + "'}"
			c52xxxxxx += ",{'E5_TIPODOC'	, 'BA' }"
			c52xxxxxx += ",{'E5_PREFIXO'	, '" + a3xx[ni][1][nj][_P8NXXXX] + "'}"
			c52xxxxxx += ",{'E5_NUMERO'		, '" + a3xx[ni][1][nj][_NFX    ] + "'}"
			c52xxxxxx += ",{'E5_PARCELA'	, '" + a3xx[ni][1][nj][_P8OXXXX] + "'}"
			c52xxxxxx += ",{'E5_CLIFOR'		, '" + a3xx[ni][1][nj][_F8LXXXX] + "'}"
			c52xxxxxx += ",{'E5_LOJA'		, '" + a3xx[ni][1][nj][_L23X   ] + "'}"
			c52xxxxxx += ",{'E5_BENEF'		, '" + a3xx[ni][1][nj][_N25X   ] + "'}"
			c52xxxxxx += ",{'E5_MOTBX'		, 'NOR' }"

			If l23xxxxxx
				n2axxxxxx := Abs( a3xx[ni][1][nj][_P2JXX] )
				n1txxxxx  := Abs( Round(xMoeda(a3xx[ni][1][nj][_P2JXX],a3xx[ni][1][nj][_M2EXX],1,,5,a19xxxxxx[a3xx[ni][1][nj][_M2EXX]][2]),MsDecimais(1)) )
			Else
				If a3xx[ni][1][nj][_M2EXX] == 1
					n2axxxxxx := a3xx[ni][1][nj][_P2JXX]
				Else
					IF cPaisLoc $ "PER" .And. AllTrim(a3xx[ni][1][nj][_T24X]) == "TX"
						n2axxxxxx := Abs( Round(xMoeda(a3xx[ni][1][nj][_P2JXX],a3xx[ni][1][nj][_M2EXX],1,,5,a3xx[ni][1][nj][_T8TXXXX]),0))
					Else
						n2axxxxxx := Abs( Round(xMoeda(a3xx[ni][1][nj][_P2JXX],a3xx[ni][1][nj][_M2EXX],1,,5,a19xxxxxx[a3xx[ni][1][nj][_M2EXX]][2]),MsDecimais(1)) )
					EndIf
				Endif
				n1txxxxx  := Abs( a3xx[ni][1][nj][_P2JXX] )
			EndIf

			c52xxxxxx += ",{'E5_VLMOED2'	, " + cValToChar(n2axxxxxx) + "}"
			c52xxxxxx += ",{'E5_VALOR'		, " + cValToChar(n1txxxxx) + "}"
			c52xxxxxx += ",{'E5_DOCUMEN'	, '" + c22xxxxx + "'}"
			c52xxxxxx += ",{'E5_ORDREC'		, '" + c22xxxxx + "'}"
			c52xxxxxx += ",{'E5_TIPO'		, '" + a3xx[ni][1][nj][_T24X   ] + "'}"
			c52xxxxxx += ",{'E5_NUMLIQ'		, '" + c1pxxxx + "'}"
			c52xxxxxx += ",{'E5_MOEDA'		, '" + StrZero( a3xx[ni][1][nj][_M2EXX  ],2) + "'}"
			c52xxxxxx += ",{'E5_SEQ'		, '" + cBxx + "'}"
			c52xxxxxx += ",{'E5_VLDESCO'	, " + cValToChar(a3xx[ni][1][nj][_D8PXXXX]) + "}"

			nX := ASCAN(a19xxxx,{|x|  x[1] == a3xx[ni][1][1][1]+ a3xx[ni][1][1][2] +a3xx[ni][1][1][9] + a3xx[ni][1][1][10] + a3xx[ni][1][1][11] + a3xx[ni][1][1][12] })
			c52xxxxxx += ",{'E5_VLMULTA'	, " + cValToChar(IIF (nX>0,a19xxxx[nX][3][1],a3xx[ni][1][nj][_M2KXX  ])) + "}"
			c52xxxxxx += ",{'E5_VLJUROS'	, " + cValToChar(IIF (nX>0,a19xxxx[nX][2][1],a3xx[ni][1][nj][_J2IXX  ])) + "}"
			n57xxxxx := IIf(cPaisLoc $ "PER" .And. AllTrim(a3xx[ni][1][nj][_T24X]) == "TX", a3xx[ni][1][nj][_T8TXXXX], a19xxxxxx[a3xx[ni][1][nj][_M2EXX]][2])
			If SE5->(FieldPos("E5_TXMOEDA")) > 0
				c52xxxxxx += ",{'E5_TXMOEDA', " + cValToChar(n57xxxxx) + "}"
			EndIf
			c52xxxxxx += ",{'E5_ORIGEM'		, '" + c1sxxxxx + "'}"
			c52xxxxxx += " }"

			cClaveITF := c1mxxxx + a3xx[ni][1][nj][_P8NXXXX] + a3xx[ni][1][nj][_NFX    ] + a3xx[ni][1][nj][_P8OXXXX] + a3xx[ni][1][nj][_T24X   ] + ;
							a3xx[ni][1][nj][_F8LXXXX] + a3xx[ni][1][nj][_L23X   ] + cBxx

			//Dados da baixa a pagar
			a7pxxxxx := {}
			AAdd(a7pxxxxx, {'FK2_FILIAL'	, c1mxxxx		})
			AAdd(a7pxxxxx, {'FK2_DATA'		, dDataBase		})
			AAdd(a7pxxxxx, {'FK2_VALOR'		, n1txxxxx		})
			AAdd(a7pxxxxx, {'FK2_MOEDA'		, StrZero( a3xx[ni][1][nj][_M2EXX ],2) })
			AAdd(a7pxxxxx, {'FK2_NATURE'	, a3xx[ni][1][nj][_N8QXXXX] })
			AAdd(a7pxxxxx, {'FK2_RECPAG'	, 'P'			})
			AAdd(a7pxxxxx, {'FK2_TPDOC'		, 'BA'			})
			AAdd(a7pxxxxx, {'FK2_HISTOR'	, STR0073		}) //"BJ.TIT.P/ORD.PAGO"
			AAdd(a7pxxxxx, {'FK2_VLMOE2'	, n2axxxxxx		})
			AAdd(a7pxxxxx, {'FK2_MOTBX'		, 'NOR'			})
			AAdd(a7pxxxxx, {'FK2_ORDREC'	, c22xxxxx		})
			AAdd(a7pxxxxx, {'FK2_FILORI'	, c4yxxxxx		})
			AAdd(a7pxxxxx, {'FK2_TXMOED'	, n57xxxxx		})
			AAdd(a7pxxxxx, {'FK2_ORIGEM'	, c1sxxxxx		})
			AAdd(a7pxxxxx, {'FK2_SEQ'		, cBxx			})
			AAdd(a7pxxxxx, {"FK2_IDDOC"		, c26xxxxxx		})
			AAdd(a7pxxxxx, {'FK2_DOC'		, c22xxxxx		})
			AAdd(a7pxxxxx, {'FK2_DTDIGI'	, dDataBase		})

			nRecSE5 := FMxxxxxxx("FINM020", c52xxxxxx, a7pxxxxx, , a7qxxxxx)
			SE5->(DbGoTo(nRecSE5))
			If SE5->(!EoF())
				n1nxxxxx += F1txxxxxxx(cClaveITF) //Valida suma base ITF movimientos generados
			EndIf

			SE2->(MsGoTo(a3xx[ni][1][nj][_R2GXX]  ))

			If SE2->E2_TIPO $ MV_CPNEG+"/"+MVPAGANT
				a1exxxxx[1]	-=	SE5->E5_VLMOED2
			Else
				a1exxxxx[1]	+=	SE5->E5_VLMOED2
			Endif

			nRECSEKdiario:= SEK->(Recno())

			RecLock("SEK",.T.)
			SEK->EK_TIPODOC		:= "TB" //Titulo bajado
			SEK->EK_FILIAL		:= xFilial("SEK")
			SEK->EK_VALORIG		:= a3xx[ni][1][nj][_V2DXX  ]
			SEK->EK_EMISSAO   	:= dDataBase
			SEK->EK_PREFIXO   	:= a3xx[ni][1][nj][_P8NXXXX]
			SEK->EK_NUM       	:= a3xx[ni][1][nj][_NFX    ]
			SEK->EK_PARCELA   	:= a3xx[ni][1][nj][_P8OXXXX]
			SEK->EK_TIPO      	:= a3xx[ni][1][nj][_T24X   ]
			SEK->EK_FORNECE   	:= a3xx[ni][1][nj][_F8LXXXX]
			SEK->EK_LOJA      	:= a3xx[ni][1][nj][_L23X   ]
			SEK->EK_MOEDA     	:= Alltrim(Str( a3xx[ni][1][nj][_M2EXX  ]))
			SEK->EK_SALDO     	:= a3xx[ni][1][nj][_P2JXX  ]
			SEK->EK_VALOR     	:= Abs( a3xx[ni][1][nj][_P2JXX  ])
			SEK->EK_VENCTO    	:= a3xx[ni][1][nj][_V3OXXX ]
			SEK->EK_JUROS     	:= a3xx[ni][1][nj][_J2IXX  ]
			SEK->EK_DESCONT   	:= a3xx[ni][1][nj][_D8PXXXX]
			SEK->EK_ORDPAGO   	:= c22xxxxx
			SEK->EK_SEQ       	:= cBxx
			SEK->EK_DTDIGIT   	:= dDataBase
		   	SEK->EK_FORNEPG		:= aGxxxx[ni][H59XXXXXX]
		   	SEK->EK_LOJAPG			:= aGxxxx[ni][H41XXX]
			If SEK->(FieldPos("EK_NATUREZ")) > 0
			   SEK->EK_NATUREZ:= c1txxxxxx
			Endif
		   	If SEK->(FieldPos("EK_PGCBU")) > 0
		   		SEK->EK_PGCBU	:= aGxxxx[ni][H2NXX]
		   	Endif
		   	If cPaisLoc=="PER" .And. SEK->(FieldPos("EK_SERORI")) >0
		   		SEK->EK_SERORI    	:= a3xx[ni][1][nj][_S3YXXX]
		   EndIf
			If cPaisLoc == "MEX" .And.c1kxxxxxx <> "493"
				If SEK->(FieldPos("EK_DCONCEP")) > 0
					SEK->EK_DCONCEP := AllTrim(cExxx)
				Endif
			EndIf
			If cPaisLoc == "MEX" .And. SEK->(FieldPos("EK_MSFIL")) > 0
				SEK->EK_MSFIL := a3xx[ni][1][nj][_F8UXXXX]
			EndIf
			FPxxxxxxxx()
			IF cPaisLoc $ "PER" .And. AllTrim(a3xx[ni][1][nj][_T24X]) == "TX"
				SEK->&("EK_TXMOE"+StrZero(a3xx[ni][1][nj][_M2EXX],2)) := a3xx[ni][1][nj][_T8TXXXX]
			 	SEK->EK_VLMOED1   	:= Round(xMoeda(SEK->EK_VALOR,Val(SEK->EK_MOEDA),1,,5,a3xx[ni][1][nj][_T8TXXXX]),0)
			Else
		    	SEK->EK_VLMOED1   	:= Round(xMoeda(SEK->EK_VALOR,Val(SEK->EK_MOEDA),1,,5,a19xxxxxx[val(SEK->EK_MOEDA)][2]),MsDecimais(1))
			EndIf

			MsUnlock()

			If a3xx[ni][1][nj][_M2EXX] == 1
				n21xxxxxx += a3xx[ni][1][nj][_P2JXX]
			Else
				IF cPaisLoc $ "PER" .And. AllTrim(a3xx[ni][1][nj][_T24X]) == "TX"
					n21xxxxxx += Round(xMoeda(Abs(a3xx[ni][1][nj][_P2JXX]),a3xx[ni][1][nj][_M2EXX],1,,5,a3xx[ni][1][nj][_T8TXXXX]),0)
				Else
			    	n21xxxxxx += Round(xMoeda(Abs(a3xx[ni][1][nj][_P2JXX]),a3xx[ni][1][nj][_M2EXX],1,,5,a19xxxxxx[a3xx[ni][1][nj][_M2EXX]][2]),MsDecimais(1))
				EndIf
			Endif

			If ExistBlock("A085ATIT")
				ExecBLock("A085ATIT",.F.,.F.)
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PcoDetLan("000313","01","F0xxxxxx")
			If cPaisLoc=="MEX" .And. SE2->(FieldPos("E2_VALIMP1"))>0 .And. SEK->(FieldPos("EK_VALIMP1"))>0
				aLxxxxxxxxxx(a3xx[ni][1][nj][_F3ZXXX])
			EndIf
			//Gravar retençoes de IVA e Ingresos Brutos
			a8xxxxxxxxxx(a3xx[ni][1][nj],aGxxxx[ni][2],aGxxxx[ni][3],a3xx[ni][1][nj][_P8OXXXX],.F.,@a1exxxxx,n1zxxxxxx,,lCxx)
		EndIf

	Next nj

	If cPaisLoc == "PAR" .And. procname(6) <>"AIxxxxxxxx"
		F1qxxxxxxx(a3xx[ni],n1zxxxxxx,aGxxxx,c22xxxxx,aGxxxx[ni][2],aGxxxx[ni][3])
		IF l1rxxxxx .And. Len(a8xxx) > 0
			ExecBlock("FA085CERT",.F.,.F.,{a8xxx,aGxxxx[ni][H5CXXXXXX]})
		EndIf
	EndIf

	If cPaisLoc $ "ARG|ANG"
  		If lBxxxx .And. ((SE2->E2_TIPO $ MVPAGANT) .Or. a3xx[ni][1][1][_P2JXX] = 0)
			a8xxxxxxxxxx(a3xx[nI,1,1],aGxxxx[ni][2],aGxxxx[ni][3],/*a3xx[ni][1][1][_P8OXXXX]*/,.F.,@a1exxxxx,n1zxxxxxx,.T.,lCxx)
		EndIf
    EndIf
	If cPaisLoc == "PER"
		 IF procname(6) == 'A0xxxxxxxx'
		 	If lBxxxx .And. ((SE2->E2_TIPO $ MVPAGANT) .Or.a3xx[ni][1][1][_P2JXX] = 0)
				a8xxxxxxxxxx(a3xx[nI,1,1],aGxxxx[ni][2],aGxxxx[ni][3],,.F.,@a1exxxxx,n1zxxxxxx,.T.)
			EndIf
         ELSE
        	 If lBxxxx .And. Len(a3xx[nI,1]) > 0 .And. (SE2->E2_TIPO $ MVPAGANT)
				a8xxxxxxxxxx(a3xx[nI,1,1],aGxxxx[ni][2],aGxxxx[ni][3],,.F.,@a1exxxxx,n1zxxxxxx,.T.)
			EndIf
         ENDIF
		If GetMV("MV_TITRET",.T.,.F.)
			F1fxxxxxxx(a3xx[nI],c22xxxxx)
		Endif
    EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico se houve pago diferenciado para esta ordem de pago³
	//³Caso contrario, atualizo conforme escolhido por default    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If a3xx[ni][3] == Nil   // default, sem pago diferenciado

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ajuste utilizado para evitar que a convesão da moeda 1   ³
		//³para outras moedas na tela (seleção da moeda na 1a. aba  ³
		//³da ordem de pago) necessite de re-conversão.             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SA6->(DbSeek(xFilial()+cNxxxx+c1axxxxx+cOxxxx))
		n1yxxxxxx	:= Iif(SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA)
		n40xxxxxx	:= SA6->A6_MOEDA

		lValOrig := .F.

		If Type("a27xxxxxxx")<>"U"
			If Len(a27xxxxxxx)>0 .And. n40xxxxxx <= 1
				lValOrig := .T.
			Endif
		Endif

		GExxxxxxxx( nJxxxx, cNxxxx, c1axxxxx, cOxxxx,, aGxxxx[ni][H59XXXXXX],;
		aGxxxx[ni][H41XXX],aGxxxx[ni][H42XXX],Iif(lValOrig, 1, n1axxxxxx), Iif(lValOrig,a27xxxxxxx[ni][H5CXXXXXX],aGxxxx[ni][H5CXXXXXX]),;
		dDataBase, Iif(nJxxxx==1,d2dxxxxxxx,Iif(nJxxxx==2,d1rxxxxxx,dDataBase)) , c13xxxx, c15xxxx,,,n1nxxxxx, a1gxxxx ,lCxx,l1x,If(cPaisLoc $ "EQU|DOM|COS",a1qxxxxxx[ni][1]," "),If(cPaisLoc $ "EQU|DOM|COS",a1qxxxxxx[ni][2]," "),n21xxxxxx,aGxxxx[ni][H5EXXXXXX])

		a1exxxxx[MAX(n1yxxxxxx,1)]	-=	aGxxxx[nI][H5CXXXXXX]

	Else  // PAGO DIFERENCIADO

		If (a3xx[ni][3][1]	== 4 .and. !l10xxxxxx) .Or. (a3xx[ni][3][1]	== 3 .and. l10xxxxxx)
			For nk := 1 to Len( a3xx[ni][3][2])
				If a3xx[ni][3][2][nK][nTxxxxxxx] == "1"   // debito mediato
					lUxxxxxxxxxx	:=	l1bxxxxxx
					If   Type("nQxxxxx")=="N" .And. nQxxxxx > 0
						l1bxxxxxx	:=	IIf(a3xx[ni][3][2][nk][nQxxxxx]=="0",.F.,.T.)
					Endif
					GExxxxxxxx( 2, a3xx[ni][3][2][nK][nVxxxxxxx], a3xx[ni][3][2][nK][n7xxxxx], a3xx[ni][3][2][nK][nWxxxxxxx],;
					a3xx[ni][3][2][nK][n6xxxxx], aGxxxx[ni][H59XXXXXX], aGxxxx[ni][H41XXX],aGxxxx[ni][H42XXX], ;
					Val(a3xx[ni][3][2][nK][nUxxxxxxx]), a3xx[ni][3][2][nK][n9xxxxx], a3xx[ni][3][2][nK][n8xxxxx], ;
					a3xx[ni][3][2][nK][nExxxxxx], a3xx[ni][3][2][nK][nDxxxxxx],,,a3xx[ni][3][2][nK][nFxxxxxx], n1nxxxxx, a1gxxxx ,lCxx,l1x,,,n21xxxxxx,aGxxxx[ni][H5EXXXXXX])
					l1bxxxxxx	:=	lUxxxxxxxxxx
				ElseIf a3xx[ni][3][2][nK][nTxxxxxxx] == "2"   // debito inmediato
					GExxxxxxxx( 3, a3xx[ni][3][2][nK][nVxxxxxxx], a3xx[ni][3][2][nK][n7xxxxx], a3xx[ni][3][2][nK][nWxxxxxxx],;
					a3xx[ni][3][2][nK][n6xxxxx], aGxxxx[ni][H59XXXXXX], aGxxxx[ni][H41XXX],aGxxxx[ni][H42XXX], ;
					Val(a3xx[ni][3][2][nK][nUxxxxxxx]), a3xx[ni][3][2][nK][n9xxxxx], a3xx[ni][3][2][nK][n8xxxxx], ;
					a3xx[ni][3][2][nK][nExxxxxx],, a3xx[ni][3][2][nK][nDxxxxxx],,a3xx[ni][3][2][nK][nFxxxxxx], n1nxxxxx, a1gxxxx ,lCxx,l1x,,,n21xxxxxx,aGxxxx[ni][H5EXXXXXX])
				ElseIf a3xx[ni][3][2][nK][nTxxxxxxx] == "3"   // cheque de terceiros
					GExxxxxxxx( 4, a3xx[ni][3][2][nK][nVxxxxxxx], a3xx[ni][3][2][nK][n7xxxxx], a3xx[ni][3][2][nK][nWxxxxxxx],;
					a3xx[ni][3][2][nK][n6xxxxx], aGxxxx[ni][H59XXXXXX], aGxxxx[ni][H41XXX],aGxxxx[ni][H42XXX], ;
					Val(a3xx[ni][3][2][nK][nUxxxxxxx]), a3xx[ni][3][2][nK][n9xxxxx], a3xx[ni][3][2][nK][n8xxxxx], ;
					a3xx[ni][3][2][nK][nExxxxxx],,, a3xx[ni][3][3][nK],,n1nxxxxx, a1gxxxx ,lCxx,l1x,,,n21xxxxxx,aGxxxx[ni][H5EXXXXXX])
				EndIf
				If cPaisLoc=="PTG"
				   a3xx[ni][3][2][nK][n9xxxxx]-= Val(aGxxxx[nI][H42XXXXXXX])
    			EndIf
				// Acumular os valores pagos moeda por moeda.
				a1exxxxx[Val(a3xx[ni][3][2][nK][nUxxxxxxx])] -=	a3xx[ni][3][2][nK][n9xxxxx]
			Next nK
			l1fxxxxx	:=	.T.
		Else
			If a3xx[ni][3][1] == 1 .and. !l10xxxxxx  // cheque pre-impresso

					GExxxxxxxx( a3xx[ni][3][1] , a3xx[ni][3][2], a3xx[ni][3][3], a3xx[ni][3][4],, aGxxxx[ni][H59XXXXXX],;
					aGxxxx[ni][H41XXX],aGxxxx[ni][H42XXX], n1axxxxxx, aGxxxx[ni][H5CXXXXXX],;
				dDataBase, a3xx[ni][3][5],,,,, n1nxxxxx, a1gxxxx ,lCxx,l1x,If(cPaisLoc $ "EQU|DOM|COS",a1qxxxxxx[ni][1]," "),If(cPaisLoc $ "EQU|DOM|COS",a1qxxxxxx[ni][2]," "),n21xxxxxx,aGxxxx[ni][H5EXXXXXX])

			ElseIf (a3xx[ni][3][1]	==	2 .and. !l10xxxxxx)  .Or. (a3xx[ni][3][1]	== 1 .and. l10xxxxxx)// debito mediato
				lUxxxxxxxxxx	:=	l1bxxxxxx
				l1bxxxxxx	:=	a3xx[ni][3][7]
				GExxxxxxxx( 2 , a3xx[ni][3][2], a3xx[ni][3][3], a3xx[ni][3][4],, aGxxxx[ni][H59XXXXXX],;
				aGxxxx[ni][H41XXX],aGxxxx[ni][H42XXX], n1axxxxxx, aGxxxx[ni][H5CXXXXXX],;
				dDataBase, a3xx[ni][3][5], a3xx[ni][3][6],,a3xx[ni][3][7],,n1nxxxxx, a1gxxxx ,lCxx,l1x,If(cPaisLoc $ "EQU|DOM|COS",a1qxxxxxx[ni][1]," "),If(cPaisLoc $ "EQU|DOM|COS",a1qxxxxxx[ni][2]," "),n21xxxxxx,aGxxxx[ni][H5EXXXXXX])

				lBaixaChqp	:=	lUxxxxxxxxxx
			ElseIf (a3xx[ni][3][1] == 3 .and. !l10xxxxxx) .Or. (a3xx[ni][3][1]	== 2 .and. l10xxxxxx) // debito inmediato

				GExxxxxxxx( 3 , a3xx[ni][3][2], a3xx[ni][3][3], a3xx[ni][3][4],, aGxxxx[ni][H59XXXXXX],;
				aGxxxx[ni][H41XXX],aGxxxx[ni][H42XXX], n1axxxxxx, aGxxxx[ni][H5CXXXXXX],;
				dDataBase, dDataBase,, a3xx[ni][3][5],,,n1nxxxxx, a1gxxxx ,lCxx,l1x,,,n21xxxxxx,aGxxxx[ni][H5EXXXXXX])
			Endif
			SA6->(DbSeek(xFilial()+a3xx[ni][3][2]+a3xx[ni][3][3]+a3xx[ni][3][4]))
			n1yxxxxxx	:=	Iif(SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA)
			a1exxxxx[MAX(n1yxxxxxx,1)]	-=	aGxxxx[nI][H5CXXXXXX]
		EndIf
	EndIf

	If cPaisLoc $ 'MEX|PER' .and. !l1x
		l24xxxxxx := cPaisLoc == "PER" .And. AllTrim(cYxxxxxx) == "PA"
		//Valida Modalidad de operación
		If POSICIONE("SED",1,xFilial("SED")+a3xx[ni][1][1][_N8QXXXX],"ED_OPERADT") == '1'
			n2yxxxxx:= fKxxxxxxx(a3xx[ni][1][1][_NFX], a3xx[ni][1][1][_P8NXXXX],a3xx[ni][1][1][_P8OXXXX],a3xx[ni][1][1][_T24X],aGxxxx[ni][H59XXXXXX],aGxxxx[ni][H41XXX])  // retorna el valor del Impuesto
			cParcLpa:= f1oxxxxxxx(a3xx[ni][1][1][_P8NXXXX],a3xx[ni][1][1][_NFX],cYxxxxxx,aGxxxx[ni][H59XXXXXX],aGxxxx[ni][H41XXX] )
			RecLock("SE2",.T.)
				SE2->E2_FILIAL	:= xFilial("SE2")
				SE2->E2_FILORIG   := xFilial()
				SE2->E2_NUMLIQ 	:= c1pxxxx
				SE2->E2_NUM    	:= a3xx[ni][1][1][_NFX]
				SE2->E2_PARCELA	:= cParcLpa
				SE2->E2_TIPO   	:= cYxxxxxx
				SE2->E2_FORNECE	:= aGxxxx[ni][H59XXXXXX]
				SE2->E2_LOJA   	:= aGxxxx[ni][H41XXX   ]
				SE2->E2_NOMFOR 	:= aGxxxx[ni][H42XXX   ]
				SE2->E2_EMISSAO	:= dDataBase
				SE2->E2_EMIS1  	:= dDataBase
				SE2->E2_VENCTO 	:= dDataBase
				SE2->E2_VENCORI	:= dDataBase
				SE2->E2_VENCREA	:= DataValida(dDataBase,.T.)
				If l24xxxxxx //Valida Generacion de PA en PER
					SE2->E2_VALOR 	:= Abs(SF1->F1_VALMERC)
					SE2->E2_SALDO  	:= SF1->F1_VALMERC
					SE2->E2_VLCRUZ 	:= Round(xMoeda(Abs(SF1->F1_VALMERC), a3xx[ni][1][1][_M2EXX], 1, , 5, a3xx[ni][1][1][_T8TXXXX]), MsDecimais(1))
				Else
					SE2->E2_VALOR 	:= Abs(a3xx[ni][1][1][_P2JXX])
					SE2->E2_SALDO  	:= a3xx[ni][1][1][_P2JXX] - n2yxxxxx
					SE2->E2_VLCRUZ 	:= Round(xMoeda(Abs(a3xx[ni][1][1][_P2JXX]),a3xx[ni][1][1][_M2EXX],1,,5,a19xxxxxx[1][2]),MsDecimais(1))
				EndIf
				SE2->E2_MOEDA  	:= a3xx[ni][1][1][_M2EXX]
				SE2->E2_PREFIXO	:= a3xx[ni][1][1][_P8NXXXX]
				If FieldPos("E2_TXMOEDA")>0
					SE2->E2_TXMOEDA := IIf(l24xxxxxx, a3xx[ni][1][1][_T8TXXXX], a19xxxxxx[1][2])//GRAVA A TAXA DA MOEDA DO PA
				EndIf
				If SE2->(FieldPos("E2_CGC")) > 0
					SE2->E2_CGC		:= SA2->A2_CGC
				EndIf

				//Dados para Inclusao de adiantamento via pedido de compras
				a1axxxx := {SE2->(RECNO()),SE2->E2_VALOR}

				a1gxxxxx:= SA2->(GetArea())
				SA2->(DbSetOrder(1))
				SA2->(DbSeek(xFilial("SA2")+aGxxxx[ni][H59XXXXXX]+ aGxxxx[ni][H41XXX   ]) )

				 IF Empty(c1txxxxxx)
				      SE2->E2_NATUREZ	:=  Iif( Empty(SA2->A2_NATUREZ), &(GetMv("MV_2DUPNAT")) , SA2->A2_NATUREZ )
				   else
				      SE2->E2_NATUREZ := c1txxxxxx
				 Endif
				SA2->(RestArea(a1gxxxxx))

				SE2->E2_SITUACA	:= "0"
				SE2->E2_ORDPAGO	:= c22xxxxx
				SE2->E2_ORIGEM 	:= "F0xxxxxx"
				If !l1mxxxxx
					SE2->E2_LA        	:= "S"
				EndIf
				MsUnlock()
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Compensar os valores recebidos em difernetes moedas com os valores ³
	//³escolhidos para baixa em diferentes moedas                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If l1fxxxxx .Or.l1x
		a085aCmpMoeds(@a1exxxxx)

		For nA	:=	1	To	Len(a1exxxxx)
			If a1exxxxx[nA] < 0  // GERA PA - PAGO ANTECIPADO

				DbSelectArea("SEK")
				RecLock("SEK",.T.)
				SEK->EK_FILIAL	:= xFilial("SEK")
				SEK->EK_TIPODOC	:= "PA" //Pago adelantado
				SEK->EK_NUM    	:= c22xxxxx
				SEK->EK_PARCELA	:= ALLTrim(STR(nA))
				SEK->EK_TIPO   	:= cYxxxxxx
				SEK->EK_FORNECE	:= aGxxxx[ni][H59XXXXXX]
				SEK->EK_LOJA   	:= aGxxxx[ni][H41XXX   ]
				SEK->EK_EMISSAO	:= dDataBase
				SEK->EK_VENCTO 	:= dDataBase
				SEK->EK_VALOR  	:= Abs(a1exxxxx[nA])
				SEK->EK_SALDO  	:= Abs(a1exxxxx[nA])
				SEK->EK_VLMOED1	:= Round(xMoeda(Abs(a1exxxxx[nA]),nA,1,,5,a19xxxxxx[nA][2]),MsDecimais(1))
				SEK->EK_MOEDA  	:= Alltrim(Str(nA))
				SEK->EK_ORDPAGO	:= c22xxxxx
				SEK->EK_DTDIGIT	:= dDataBase
            	SEK->EK_FORNEPG 	:= aGxxxx[ni][H59XXXXXX]
            	SEK->EK_LOJAPG 	:= aGxxxx[ni][H41XXX]
				If (SEK->(FieldPos('EK_NUMOPER')) <> 0)
					SEK->EK_NUMOPER := cQxxxx
				EndIf
				If (SEK->(FieldPos('EK_TOTANT')) <> 0)
					SEK->EK_TOTANT := n12xxxx
				EndIf
				If (SEK->(FieldPos('EK_GRPSUS')) <> 0)
					SEK->EK_GRPSUS := c1fxxxx
				EndIf
				If (SEK->(FieldPos('EK_TES')) <> 0)
	                If Type("c0x")<>"U"
    	        		SEK->EK_TES := c0x
        	    	EndIf
            	EndIf
				If (SEK->(FieldPos('EK_PROV')) <> 0)
            		If Type("cDxxx")<>"U"
            			SEK->EK_PROV := cDxxx
	            	EndIf
	            EndIf
	            If SEK->(FieldPos("EK_PGCBU")) > 0
		   			SEK->EK_PGCBU	:= aGxxxx[ni][H2NXX]
		   		Endif
				If (SEK->(FieldPos('EK_NATUREZ')) <> 0)
           			SEK->EK_NATUREZ := c1txxxxxx
	            EndIf
				If cPaisLoc == "MEX" .And. c1kxxxxxx <> "493"
					If SEK->(FieldPos("EK_DCONCEP")) > 0
					   SEK->EK_DCONCEP := AllTrim(cExxx)
					Endif
				EndIf
            	FPxxxxxxxx()
				MsUnlock()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				PcoDetLan("000313","02","F0xxxxxx")
				dbSelectArea("SE2")
				RecLock("SE2",.T.)
				SE2->E2_FILIAL	:= xFilial("SE2")
				SE2->E2_FILORIG   := cFilAnt
				SE2->E2_NUMLIQ 	:= c1pxxxx
				SE2->E2_NUM    	:= c22xxxxx
				SE2->E2_PARCELA	:= AllTrim(STR(nA))
				SE2->E2_TIPO   	:= cYxxxxxx
				If 	cPaisLoc $ "DOM|COS|ARG" .And. !Empty(c1txxxxxx) .And.  l1x
					SE2->E2_NATUREZ := c1txxxxxx
				EndIf
				SE2->E2_FORNECE	:= aGxxxx[ni][H59XXXXXX]
				SE2->E2_LOJA   	:= aGxxxx[ni][H41XXX   ]
				SE2->E2_NOMFOR 	:= aGxxxx[ni][H42XXX   ]
				SE2->E2_EMISSAO	:= dDataBase
				SE2->E2_EMIS1  	:= dDataBase
				SE2->E2_VENCTO 	:= dDataBase
				SE2->E2_VENCORI	:= dDataBase
				SE2->E2_VENCREA	:= DataValida(dDataBase,.T.)
				SE2->E2_VALOR 	:= Abs(a1exxxxx[nA])
				SE2->E2_SALDO  	:= Abs(a1exxxxx[nA])
				SE2->E2_VLCRUZ 	:= Round(xMoeda(Abs(a1exxxxx[nA]),nA,1,,5,a19xxxxxx[nA][2]),MsDecimais(1))
				SE2->E2_MOEDA  	:= nA
				If FieldPos("E2_TXMOEDA")>0
					SE2->E2_TXMOEDA := a19xxxxxx[nA][2]//GRAVA A TAXA DA MOEDA DO PA
				EndIf
				If SE2->(FieldPos("E2_CGC")) > 0
					SE2->E2_CGC		:= SA2->A2_CGC
				EndIf

				//Dados para Inclusao de adiantamento via pedido de compras
				a1axxxx := {SE2->(RECNO()),SE2->E2_VALOR}

				a1gxxxxx:= SA2->(GetArea())
				SA2->(DbSetOrder(1))
				SA2->(DbSeek(xFilial("SA2")+aGxxxx[ni][H59XXXXXX]+ aGxxxx[ni][H41XXX   ]) )
				IF !(cPaisLoc$"PER|DOM|COS|ARG")
				   SE2->E2_NATUREZ	:=  Iif( Empty(SA2->A2_NATUREZ), &(GetMv("MV_2DUPNAT")) , SA2->A2_NATUREZ )
				  ELSE
				   IF Empty(c1txxxxxx)
				      SE2->E2_NATUREZ	:=  Iif( Empty(SA2->A2_NATUREZ), &(GetMv("MV_2DUPNAT")) , SA2->A2_NATUREZ )
				     else
				      SE2->E2_NATUREZ := c1txxxxxx
				   Endif
				Endif
				SA2->(RestArea(a1gxxxxx))

				SE2->E2_SITUACA	:= "0"
				SE2->E2_ORDPAGO	:= c22xxxxx
				SE2->E2_ORIGEM 	:= "F0xxxxxx"
				If !l1mxxxxx
					SE2->E2_LA        	:= "S"
				EndIf
				//Integração Protheus X TOP - Argentina  e Mexico
				If !l22xxxxxx
					If nTxxxx >0 .and. IntePMS() .and.  MsgYesNo(OemToAnsi(STR0247)+" "+"("+cYxxxxxx+")"+" "+AllTrim(SE2->E2_NUM)+" " +OemToAnsi(STR0248)+" "+;
					GetMv("MV_SIMB1")+" "+ AllTrim(Transform(SE2->E2_VLCRUZ,PesqPict("SE2","E2_VLCRUZ")))+ " " + OemToAnsi(STR0249))//"Deseja associar o  Titulo" "de valor" "a um projeto?"
						PJxxxxxxx()
					endif
				Endif
				MsUnlock()

				If l1mxxxxx // Armazena em a1lxxxxx para atualizar no modulo Contabil
					aAdd( a1lxxxxx, { "E2_LA", "S", "SE2", SE2->( RecNo() ), 0, 0, 0} )
				EndIf

				If ExistBlock("A085ATIT")
					ExecBLock("A085ATIT",.F.,.F.)
				Endif

			ElseIf a1exxxxx[nA] > 0   // NEGATIVO - DIF. SERÝ PAGA DE FORMA DEFAULT

				GExxxxxxxx( nJxxxx, cNxxxx, c1axxxxx, cOxxxx,, aGxxxx[ni][H59XXXXXX],;
				aGxxxx[ni][H41XXX],aGxxxx[ni][H42XXX], nA  , a1exxxxx[nA] ,;
				dDataBase,Iif(nJxxxx==1,d2dxxxxxxx,d1rxxxxxx) , c13xxxx, c15xxxx, l1bxxxxxx,, ;
				n1nxxxxx, a1gxxxx ,lCxx,l1x,,,n21xxxxxx,aGxxxx[ni][H5EXXXXXX])
			EndIf

		Next
	Endif

	cCxxxxx := ""

 	If cPaisloc=="PTG" .And. !l1x
   		GFxxxxxxx( aGxxxx[ni][H59XXXXXX],aGxxxx[ni][H41XXX],a3xx[nI][4] )
   	EndIf

// Calculo e gravação de Ganacias e Ingressos Brutos para os PA´s gerados devido a inserção
// de um valor maior do que do que o valor total da ordem de pago
		If cPaisLoc=="ARG" .And. (SE2->E2_TIPO $ MVPAGANT) .And. lBxxxx .And. !l1x
			n24xxx:= 0
			n2bxxxx:=0
			c7xxxx:= SE2->E2_FORNECE+SE2->E2_LOJA

		a1exxxx	:=	{{SA2->A2_AGREGAN,Round(xMoeda(n1cxxxxx,n1axxxxxx,1,,5,a19xxxxxx[n1axxxxxx][2]),MsDecimais(1)),'',c7xxxx,If(lExxxx,SE2->E2_MSFIL,"")}}
		    RQxxxxxxxx(@a2fxxxxxxx)

			For nY	:=	1	To Len(a1exxxx)
				For nX:= 1 To Len(a2fxxxxxxx)
					AAdd(a2gxxxxxxx,{a1exxxx[nY][1],a1exxxx[nY][2]*a2fxxxxxxx[nX][4],a1exxxx[nY][3],a2fxxxxxxx[nX][2]+a2fxxxxxxx[nX][3]})
				Next
			Next

			For nY := 1 TO Len(a2gxxxxxxx)
				n4mxxxx   := ASCAN(a1exxxx,{|x|  x[1]+x[3]+x[4] == a2gxxxxxxx[nY][1]+a2gxxxxxxx[nY][3]+a2gxxxxxxx[nY][4] })
				If n4mxxxx==0
					Aadd(a1exxxx,aClone(a2gxxxxxxx[nY]))
				Endif
			Next
			aSE21:={}
			nWxxxx  :=   1
			aGxx	:=	C1xxxxxxx(cAxxxxx,,a1exxxx,a3xx[1][1][1][1],a3xx[1][1][1][2])
			A0xxxxx(1,aSE21,.T.)
			If Len(a3xx[1][1][1][_R2HXX]) > 0

				a2hxxxxxx := CHxxxxxxxxx(SE2->E2_FORNECE,SE2->E2_LOJA,Iif(Type("c1zxxxx") == "U",cDxxx,c1zxxxx),If(lExxxx,SE2->E2_MSFIL," "))

				For nX := 1 to Len(a2hxxxxxx)
				 	aHxxx:=	C0xxxxxxx(cAxxxxx,nWxxxx,n1cxxxxx,a3xx[1][1][1][15][1][11],a2hxxxxxx[nX][1],.T.,,a2hxxxxxx[nX])
					If Len(aHxxx) > 0
						aHxxx[1][1]:=""

						For nY := 1 to Len(aHxxx)
							aAdd(aSxxxx, Array(12))
							aSxxxx[Len(aSxxxx)] := aHxxx[nY]
						Next nY

						aHxxx   := {}
					EndIf
				Next nX

		  		aSE21[1,1,1,_R2HXX]	:=aClone(aHxxx)
		  		a8xxxxxxxxxx(aSE21[1,1,1],aGxxxx[ni][2],aGxxxx[ni][3],,.F.,@a1exxxxx,n1zxxxxxx,,aGxxxx[ni][H2NXX])
   			EndIf

			aSE21[1][2]	:=	ACLONE(aGxx)
			a8xxxxxxxxxx(aSE21[1,2],aGxxxx[ni][2],aGxxxx[ni][3],,.T.,@a1exxxxx,n1zxxxxxx,,aGxxxx[ni][H2NXX])

			nTotRetIb:= Iif(Len(aHxxx)>0,aHxxx[1][6],0)
			nTotRetGn:= Iif(Len(aGxx)>0,aGxx[1][4],0)
			RecLock("SE2",.F.)
			Replace SE2->E2_VALOR With SE2->E2_VALOR + nTotRetGn + nTotRetIb
			Replace SE2->E2_SALDO With  SE2->E2_VALOR
			Replace SE2->E2_VLCRUZ With  SE2->E2_SALDO
			MsUnlock()

			dbSelectArea("SEK")
			SEK->(DbSetOrder(1))
			SEK->(DbSeek(xFilial("SEK")+SE2->E2_NUM+SE2->E2_TIPO))
			RecLock("SEK",.F.)
			Replace SEK->EK_VALOR With SEK->EK_VALOR + nTotRetGn + nTotRetIb
			Replace SEK->EK_SALDO With  SEK->EK_VALOR
			Replace SEK->EK_VLMOED1 With  SEK->EK_VALOR
			MsUnlock()

		EndIf
	//Ajuste de Valores para a Retenção do PA
	If cPaisLoc $ "DOM|COS"  .And. l1x .And. !Empty(c1txxxxxx)
		//Geração das Retenções de Impostos
	    If SE2->E2_TIPO	<>	"CH"
			fNxxxxxxxxx("9", c1txxxxxx, SE2->E2_VALOR, SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_FORNECE)
		EndIf
	   	fNxxxxxxxxx("2", c1txxxxxx, SE2->E2_VALOR, SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_FORNECE)
		n1jxxxx 	:= F19xxxxxxx()
		//Ajustar Valor do CH (SE2)
		c1hxxxx  := SE2->E2_PREFIXO
		nDxx     := SE2->E2_NUM
		n1ixxxx  := SE2->E2_FORNECE
		c1oxxxxx := " "
		c1pxxxxx := "CH"
		a1hxxxxx := SE2->(GetArea())
		c2exxxxxxx	:= SE2->(dbFilter())
	 	dbSelectArea("SE2")
	 	SE2->(dbClearFilter()) //limpa o filtro para selecao das parcelas ja baixadas.
	 	SE2->(dbGoTop())
		SE2->(DbSetOrder(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
		SE2->(DbSeek(xFilial("SE2")+AvKey(c1hxxxx,"E2_PREFIXO")+AvKey(nDxx,"E2_NUM")+AvKey(c1oxxxxx,"E2_PARCELA")+AvKey(c1pxxxxx,"E2_TIPO")+AvKey(n1ixxxx,"E2_FORNECE")))
		while xFilial() == SE2->E2_FILIAL .And. c1hxxxx==SE2->E2_PREFIXO .And. nDxx==SE2->E2_NUM .AND. SE2->(!EOF())
			If ALLTRIM(SE2->E2_TIPO) $ "CH|PA"
				RecLock("SE2",.F.)
				Replace SE2->E2_VALOR  With  SE2->E2_VALOR - n1jxxxx
				Replace SE2->E2_SALDO  With  SE2->E2_VALOR
				Replace SE2->E2_VLCRUZ With  SE2->E2_VALOR
				MsUnlock()
			Else
				Replace	SE2->E2_ORDPAGO With c22xxxxx
			EndIf
			SE2->(DbSkip())
		Enddo

		SE2->(RestArea(a1hxxxxx))
	 	Set Filter to &c2exxxxxxx //aplica o filtro novamente

		//Ajustar Valor do CH (SEF)
		a1ixxxxx:= SEF->(GetArea())
		SEF->(DbSetOrder(3))  //EF_FILIAL+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_NUM+EF_SEQUENC
		SEF->(DbSeek(xFilial("SEF")+AvKey(c1hxxxx,"EF_PREFIXO")+AvKey(nDxx,"EF_TITULO")))
		Do while xFilial() == SEF->EF_FILIAL .And. c1hxxxx==SEF->EF_PREFIXO .And. nDxx==SEF->EF_NUM .AND. SEF->(!EOF())
			If ALLTRIM(SEF->EF_TIPO) $ "CH|PA"
				RecLock("SEF",.F.)
		   		Replace SEF->EF_VALOR  With  SE2->E2_VALOR
				MsUnlock()
			EndIf
			SEF->(DbSkip())
		Enddo
		SEF->(RestArea(a1ixxxxx))

		//Ajustar Valor do CH (SEK)
		a1jxxxxx:= SEK->(GetArea())
		SEK->(DbSetOrder(1)) //EK_FILIAL+EK_ORDPAGO+EK_TIPODOC+EK_PREFIXO+EK_NUM+EK_PARCELA+EK_TIPO+EK_SEQ
		SEK->(DbSeek(xFilial("SEK")+AvKey(nDxx,"EK_ORDPAGO")))
		Do while xFilial() == SEK->EK_FILIAL .And. AllTrim(nDxx)==SEK->EK_ORDPAGO .AND. SEK->(!EOF())
			If ALLTRIM(SEK->EK_TIPO) $ "CH|PA"
				RecLock("SEK",.F.)
				Replace SEK->EK_VALOR  	With  SE2->E2_VALOR
				Replace SEK->EK_VLMOED1 With  SE2->E2_VALOR
				If ALLTRIM(SEK->EK_TIPO) == "PA"
					Replace SEK->EK_SALDO  	With  SE2->E2_VALOR
				EndIf
				MsUnlock()
			EndIf
			SEK->(DbSkip())
		Enddo
		SEK->(RestArea(a1jxxxxx))

		aGxxxx[nI][H5CXXXXXX] := aGxxxx[nI][H5CXXXXXX] - n1jxxxx

	EndIf

	AFxxxxxxxx( a3xx[ni], aGxxxx[ni][H8WXXXXX]+aGxxxx[ni][H5CXXXXXX]+IIf(cPaisLoc=="ARG" .Or. cPaisLoc$"URU|BOL|PTG|ANG|PER|EQU|DOM|COS",aGxxxx[ni][H8VXXXXX],0);
	,aGxxxx[nI][H59XXXXXX],aGxxxx[nI][H41XXX],@nZxxxxxx,@n10xxxxx)

	//+---------------------------------------------------------+
	//¦ Atualiza parametro do Ultimo número da Liquidaçäo...    ¦
	//+---------------------------------------------------------+
    PUTMV("MV_NUMLIQ", c1pxxxx )

	AAdd(aGxxx,{c22xxxxx,aGxxxx[nI][H59XXXXXX],aGxxxx[nI][H41XXX],aGxxxx[nI][H42XXX],IIF(Alltrim(_c1xxx)=="TX".And.cPaisLoc <> "PER",Round(aGxxxx[nI][H5CXXXXXX],0),aGxxxx[nI][H5CXXXXXX]),lCxx})

	If nPxxxxx > 0 .and. l24xxxxxxx

		//+--------------------------------------------------+
		//¦ Gera Lancamento Contab. para Orden de Pago.      ¦
		//+--------------------------------------------------+
		If l24xxxxxxx
			SEK->(DbSetOrder(1))
			SEK->(DbSeek(xFilial("SEK")+c22xxxxx,.F.))
			SA2->(DbsetOrder(1))
			SA2->(DbSeek(xFilial("SA2")+SEK->EK_FORNECE+SEK->EK_LOJA) )
			a10xx := SEK->(GetArea()) //Pega area para depois restaurar e gravar
										//os registros originais do SEK no SI2 - Chile -
										//08/05/02 - Jose Aurelio
			DbSelectArea("SEK")
			Do while !SEK->(EOF()).And.SEK->EK_ORDPAGO==c22xxxxx

				SA6->(DbsetOrder(1))
				SA6->(DbSeek(xFilial("SA6")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA,.F.))

				Do Case
					Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NCP")) )
						cRxxxx := "SF2"
					Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NDI")) )
						cRxxxx := "SF2"
					Otherwise
						cRxxxx := "SF1"
				EndCase
				c1cxxxx := 	xFilial(cRxxxx)	+;
							SEK->EK_NUM		+;
							SEK->EK_PREFIXO	+;
							SEK->EK_FORNECE	+;
							SEK->EK_LOJA
				If ( cRxxxx == "SF1" )
					c1cxxxx += SE1->E1_TIPO
				Endif
				If l1mxxxxx // Armazena em a1lxxxxx para atualizar no modulo Contabil
					aAdd( a1lxxxxx, { "EK_LA", "S", "SEK", SEK->( RecNo() ), 0, 0, 0} )
					If l2cxxxxxx
						FINXFLAG(c1mxxxx,@a1lxxxxx)
					EndIf
				EndIf

				Posicione(cRxxxx,1,c1cxxxx,"F"+SubStr(cRxxxx,3,1)+"_VALIMP1")

				n23xxxxxxx := n23xxxxxxx + DetProva( 	nPxxxxx,;
									                    "570",;
									                    "FINA085" /*cPrograma*/,;
									                    cWxxxxxx,;
									                    /*@nAxxxx*/,;
									                    /*lExecuta*/,;
									                    /*cCriterio*/,;
									                    /*lRateio*/,;
									                    /*cChaveBusca*/,;
									                    /*aCT5*/,;
									                    /*lPosiciona*/,;
									                    @a1lxxxxx,;
									                    /*aTabRecOri*/,;
									                    /*aDadosProva*/ )
				AADD(aBxxxxxxxxxxx,SEK->(Recno()))
				SEK->(DbSkip())
			EndDo
			RestArea(a10xx)
		Endif

		//+-----------------------------------------------------+
		//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
		//+-----------------------------------------------------+
		RodaProva(  nPxxxxx,;
					n23xxxxxxx )

		//+-----------------------------------------------------+
		//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
		//+-----------------------------------------------------+
		If ( FindFunction( "UsaSeqCor" ) .And. UsaSeqCor() )
			aDiario := {}
			FOR nQ := 1 TO LEN(aBxxxxxxxxxxx)
				AADD(aDiario,{"SEK",aBxxxxxxxxxxx[nQ],c26xxxxxxx,"EK_NODIA","EK_DIACTB"})
			NEXT nQ
		Else
			aDiario := {}
		EndIf


		If l24xxxxxxx .And. !l1mxxxxx
			a1wxxxxx := GetArea()
			SEK->(DbSetOrder(1))
			SEK->(DbSeek(xFilial("SEK")+c22xxxxx))
			DbSelectArea("SE5")
			SE5->(DbSetOrder(8)) //E5_FILIAL+E5_ORDREC+E5_SERREC
			If l2lxxxxxxx
				o14xxxxxx := FWLoadModel("FINM030") 
				o15xxxxxx := FWLoadModel("FINM020")
			EndIf
			Do while xFilial() == SEK->EK_FILIAL .And. c22xxxxx==SEK->EK_ORDPAGO.AND.SEK->(!EOF())
				RecLock("SEK",.F.)
				Replace SEK->EK_LA With "S"
				MsUnLock()
				//Actualiza FKs y SE5
				If l2lxxxxxxx
					SE5->(MsSeek(xFilial("SE5") + SEK->EK_ORDPAGO))
					Do while SE5->(!EOF()) .And. SE5->E5_FILIAL == c1mxxxx .And. SE5->E5_ORDREC == SEK->EK_ORDPAGO
						FINXACTSE5(.T., o14xxxxxx, o15xxxxxx)
						SE5->(DbSkip())
					EndDo
					
				EndIf
				SEK->(DbSkip())
			Enddo
			If l2lxxxxxxx
				o14xxxxxx:Destroy()
				o14xxxxxx := Nil
				o15xxxxxx:Destroy()
				o15xxxxxx := Nil
			EndIf
			RestArea(a1wxxxxx)
		EndIf
		

		SET KEY VK_F4 to
		SET KEY VK_F5 to
		SET KEY VK_F6 to
		SET KEY VK_F7 to

	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desmarca itens apos a finaliazacao da transacao  ³
	//³pois todos os registros foram deslocados         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Eval(b25xxxxxxx)
	DbSelectArea('SE2')
	For nA := 1 To Len(a1dxxxxxx)
		MsGoTo(a1dxxxxxx[nA][08])
		If IsMark("E2_OK",cUxxxxxx)
			RecLock("SE2",.F.)
			Replace E2_OK With "  "
            n10xxxxx-=1     //controle de seleção no browse para Natureza/ITF
            If n10xxxxx==0
               nZxxxxxx:=0
            Endif
			MsUnlock()
		Endif
	Next nI

	If cPaisLoc $ "EQU|PER"
		If aGxxxx[ni][H8VXXXXX] > 0
			If VLxxxxxxx()
				c2jxxxxxxx := "Inclusion_OP_con_Retencion_" + cPaisLoc + IIf(l2kxxxxxxx, "_auto", "")
				FwCustomMetrics():setSumMetric(c2jxxxxxxx, c25xxxxxx, 1, /*dDateSend*/, /*nLapTime*/, "F0xxxxxx")
			EndIf
		EndIf
	EndIf

	End Transaction
	
	UnLockByName("EK_Prs"+cFilAnt,.T.,!Empty(cFilAnt))

	If nPxxxxx > 0 .and. l24xxxxxxx
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Envia para Lancamento Contabil                      ³
 		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		l1yxxxxx := cA100Incl( 	cVxxxxxx,;
							nPxxxxx,;
							3 /*nOpcx*/,;
							cWxxxxxx,;
							lOxxxxx,;
							l17xxxxxx,;
							/*cOnLine*/,;
							/*d23xx*/,;
							/*dReproc*/,;
							@a1lxxxxx,;
							/*aDadosProva*/,;
							aDiario )

		a1lxxxxx := {}  // Limpa o coteudo apos a efetivacao do lancamento

		lSxxxxxxxxxx(l1yxxxxx,c22xxxxx,c1mxxxx,l2lxxxxxxx) // si son borradas todas la cuentas de la poliza contable se desmarcan los campos LA de las tablas SEK, SE5, FK5 y FK2
	
	Endif
Next

If Len(aGxxx) > 0
	If !l2hxxxxxxx //Controle do usuário quanto a exibição da tela de confirmação de oden de pago
		If !l1lxxxxxx
			a8xxxxxxx(aGxxx,GetMBrowse())
		EndIf
	EndIf
EndIf

If ExistBlock("A085AFIM")
	ExecBLock("A085AFIM",.F.,.F.,aGxxx)
Endif

//Gera diferença de cambio automatica
If (SE2->(FieldPos('E2_CONVERT')) <> 0) .and. lJxxx
	If SE2->E2_CONVERT <> 'N' .And. cPaisLoc $ "ARG|BOL|URU" .And. l1exxxxxx .And. lRxxxxx .And. !l1x
		nI:=1
		DbSelectArea("SE2")

		#IFDEF TOP
			c1dxxxx		:=	DbFilter()
			DbClearFilter()
		#ELSE
		 	a1hxxxxx	:=	GetArea()
		#ENDIF


		For nI := 1 To Len(a3xx)
			For Nc:=1  to  Len(a3xx[ni][1])
				cForn 	:= a3xx[nI][1][nC][01]
				cKxxx		:= a3xx[nI][1][nC][02]
				c2hxxxxx	:= a3xx[nI][1][nC][09]
				nDxx      	:= a3xx[nI][1][nC][10]
				c1oxxxxx	:= a3xx[nI][1][nC][11]
				c1vxx  		:=a3xx[nI][1][nC][12]
				cLxxxx:=	a3xx[nI][1][nC][04]
			SE2->(dbSetOrder(6))
			SE2->(dbSeek(xFilial("SE2")+cForn+cKxxx+c2hxxxxx+nDxx+c1oxxxxx+c1vxx))
			If xFilial()==SE2->E2_FILIAL .And. nDxx==SE2->E2_NUM .AND. c2hxxxxx==SE2->E2_PREFIXO .And. c1oxxxxx==SE2->E2_PARCELA .AND. SE2->(!EOF())
				l1kxxxxx:=.T.

				lExecCor:=.T.
				n38xxxx:=1
				While lExecCor
					Pergunte("FIN84A",.F.)
			  		If(Empty(MV_PAR01))
			  			MV_PAR01:=0
			  		EndIf
					MV_PAR07:=2
	  		  		MV_PAR08:=1
	 		 		a10xx:=GetArea()
				  If!Empty(n1axxxxxx:=Val(Subs(GetMv("MV_MDCFIN"),n38xxxx,2)))
						If !Empty(GetMv("MV_MOEDA"+Alltrim(Str(n1axxxxxx))))
							MV_PAR11:=n1axxxxxx
								cLxxxx:=	a3xx[nI][1][nC][04]
							nTxaAtual:= a19xxxxxx[n1axxxxxx][2]
							nMoedaTit:=a19xxxxxx[cLxxxx][2]
							if n1qxxxxx==n1axxxxxx  .or. cPaisLoc!='URU'
								FA084GDif(.F.,,,l1kxxxxx)
							EndIf

						EndIf
				  		n38xxxx:=n38xxxx+3
				  		RestArea(a10xx)
				 	Else
					 	lExecCor:=.F.
				 	EndIf
		      EndDo


			EndIf
			Next nC
		Next nI

		DbSelectArea("SE2")

		#IFDEF TOP
			SET FILTER TO &c1dxxxx.
		#ELSE
		 	RestArea(a1hxxxxx)
		#ENDIF
	EndIf
EndIf

MsUnlockAll()

If ExistBlock("A085AFM2")
	ExecBlock("A085AFM2",.F.,.F.,{aGxxx})
EndIf


If !lJxxx
	Eval(b25xxxxxxx)
EndIf
//************************
// Retira seleção do SE2 *
//************************/
For nA := 1 To Len(a1dxxxxxx)
	MsGoTo(a1dxxxxxx[nA][08])
	If IsMark("E2_OK",cUxxxxxx)
		RecLock("SE2",.F.)
		Replace E2_OK With "  "
		MsUnLock()
	EndIf
Next nI
Pergunte("FIN85A",.F.)
a1dxxxxxx	:=	{}
Return

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° ProcOrdPag Autor ° Bruno Sobieski        ° Data ° 23.02.99 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Funcion Ppal de generacion de orden de pago.               °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/
Function F1xxxxxx(a3xx,l2exxxxxx,l23xxxxx)
Local n24xxxxx := 0
Local nZ,nA,nY,nB
Local a1exxxx  := {}
Local a1hxxxxx, n2fxxxxxx	:= 0
Local cAxxxxx	:= GETMV("MV_AGENTE")
Local nWxxxx   := 1
Local l1sxxxx	:=	.F.
Local aGxx		:= {}
Local aHxxx		:= {}
Local nYxxxx	:= 0
Local a25xxxxx := {}
Local lZxxxx := .T.
Local c26xxxxx
Local c1txxxx
Local a10xxx := {}
Local nI:=0, nX:=0 ,nR:=0
Local a2fxxxxxxx	:=	{}
Local n27xxxxx := 1
Local n2oxxxxxxx 	:= 0
Local n2pxxxxxxx	:= 0
Local n28xxxxx	:= 0
Local nMxxx:=1
Local l1dxxxxx := .F. //Fornecedor monotribustista
Local aHxx := {}
Local aIxx := {}
Local a2x	:= {}
Local aNxxx := {}
Local l29xxxxx := .T. //Controle de baixas parciais de Ganancia - titulos pacelados
Local nOxxx := 0
Local l1uxxxx	:= Iif(GetMV("MV_PROPIB",.F.,1)==2,.T.,.F.)
Local l2axxxxx	:= Iif(GetMV("MV_PROPIVA",.F.,2)==2,.T.,.F.)
Local aPxxx		:= {}
Local c7xxxx	:= ""
Local c2exxxxxxx:= ""
Local n2gxxxxxx	:= 0
Local  n2bxxxxx := 0  //aliquota para calculo de retencao do igv
Local a2cxxxxx  := {} //array para calculo do igv para compensaçao
Local lJxx      := .f.
Local lKxx      := .f.
Local n2dxxxxx  := 0
Local a2hxxxxxx	:= {}
Local aSxxxx	:= {}
Local l2exxxxx 	:= .F.
Local l2qxxxxxxx := .T.
Local l2fxxxxx := .F.
//Republica Dominicana
Local c2gxxxxx  := " "
Local c11xxx		:= ""
Local c2hxxxxx  := " "
Local nDxx		:= 0
Local n2ixxxxx	:= 0
Local n1vxxxx   := 0
Local n1wxxxx   := 0
Local n12xxx		:= 0
Local n3x			:= 0
Local nLxx		:= 0
Local a2rxxxxxxx := GetArea()
Local a1jxxxxx := {}
Local a2jxxxxx := {}
Local a1yxxxx :={}
Local a2kxxxxx := {}
Local n2ixxxxxx:=0
Local c2lxxxxx := "2"
DEFAULT l23xxxxx  := .F.
DEFAULT l2exxxxxx := .F.
Private c2mxxxxx  := ""
Private cKxxx     := ""
Private c1zxxxx   := ""
Private a20xxxx   := {}
Private c1txxxxxx:=Criavar("ED_CODIGO")
If cPaisLoc=="PAR"
   c2lxxxxx  := SuperGetMV("MV_TRETIVA",.F.,"2")
EndIf
lGxxxxx := IIf( Type("lGxxxxx")=="U", Iif(SE2->(FieldPos("E2_VLBXPAR")>0),.T.,.F.), lGxxxxx)

//Se nao existirem os campos necessarios agrupa pagamentos por cliente+filial
DbSelectArea("SEK")
a3xx		:= {}
DbClearFilter()
DbSelectArea("SE2")
DbSetOrder(6)
c1txxxx:=xFilial("SE2")

//Ordena o array de acordo com a ordem 6...
aSort(a1dxxxxxx,,,{|x,y| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7] < y[1]+y[2]+y[3]+y[4]+y[5]+y[6]+[7]})

//Prepara o array a10xxx para possam ser montadas as Ordens de Pago...
aEval(a1dxxxxxx,{|x,y| M0xxxx(y,c1txxxx,nQxxxxxx,@a10xxx)})

//Verifica se existem faturas com e sem CBU em uma mesma seleção.
//Obs.: Os dados serão separados para que sejam geradas Ordens de Pago diferentes

If Type("a1fxxxxxx") <> "U"
	a1fxxxxxx := Array(3)
EndIf

If cPaisLoc=='MEX'
	For nLxx := 1 To Len(a10xxx)
		For n3x:= 1 to Len(a10xxx[nLxx][4])
			DbSelectArea('SE2')
			MsGoTo(a10xxx[nLxx][4][n3x])
			c11xxx:= POSICIONE("SED",1,xFilial("SED")+SE2->E2_NATUREZ ,"ED_OPERADT")
			//Valida Modalidad de operación
			If c11xxx == '1'
				n12xxx++
			EndIf
		Next
	Next
	If n12xxx > 1 .OR. (n12xxx == 1 .AND. Len(a10xxx) > 1 )
		MSGALERT(STR0260, "") //Para compensar una factura de tipo anticipo solo puede seleccionar una a la vez
		Return .F.
	EndIf
EndIf
ProcRegua(Len(a1dxxxxxx))
If lBxxxx == Nil
	lBxxxx := (GetNewPar("MV_RETPA","N") == "S")
EndIf
SA2->( dbSetOrder(1) )
SA2->( dbSeek(xFilial("SA2")+c2mxxxxx+cKxxx) )
l1dxxxxx := Iif(SA2->A2_TIPO == "M" .And. SA2->(FieldPos("A2_CMONGAN"))>0,.T.,.F.)

aVxxxxx:={}
IF cPaisloc=="PAR"
	a1mxxxxxx:=array(Len(a1dxxxxxx))
ENDIF
For nI := 1 To Len(a10xxx)
	c2mxxxxx := a10xxx[nI][02]
	cKxxx    := a10xxx[nI][03]
	SA2->( dbSetOrder(1) )
	If lExxxx .And. !Empty(xFilial("SA2")) .And. (nQxxxxxx <> 3) .And. xFilial("SF1") == xFilial("SA2")
		SE2->(DbGoTo(a10xxx[nI][4][1]))
		SA2->(DbSeek(SE2->E2_MSFIL+c2mxxxxx+cKxxx) )
	Else
		SA2->( dbSeek(xFilial("SA2")+c2mxxxxx+cKxxx) )
	Endif
	If !RQxxxxxxxx(@a2fxxxxxxx)
		a3xx	:=	{}
		Return .F.
	Endif
	l1dxxxxx := Iif(SA2->A2_TIPO == "M" .And. SA2->(FieldPos("A2_CMONGAN"))>0,.T.,.F.)
	n2fxxxxxx := 0
	a1exxxx   := {}
	a1yxxxx:={}
	n24xxxxx++
	n2ixxxxxx:=0
	For nX := 1 To Len(a10xxx[nI][4])
		IncProc()
		DbSelectArea('SE2')
		MsGoTo(a10xxx[nI][4][nX])
		If (l2exxxxxx .Or. IsMark("E2_OK",cUxxxxxx)) .or. l1lxxxxxx
			If ((nQxxxxxx >= 2) .And. (E2_FORNECE+E2_LOJA != c2mxxxxx+cKxxx)) .Or.;
			   ((nQxxxxxx == 2) .And. (E2_FORNECE+E2_LOJA != c2mxxxxx+IIf(Len(cKxxx) == 0,Space(TamSX3("E2_LOJA")[1]),cKxxx)) .And. SE2->E2_TIPO $ "NCP")
				c2mxxxxx := E2_FORNECE
				cKxxx    := E2_LOJA
				SA2->( dbSetOrder(1) )
				If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
					SA2->( DbSeek(SE2->E2_MSFIL+c2mxxxxx+cKxxx) )
				Else
					SA2->( dbSeek(xFilial("SA2")+c2mxxxxx+cKxxx) )
				Endif
			EndIf

			// Correcao do Saldo a maior em Porto Rico
			If cPaisLoc == "POR" .and. E2_SALDO > E2_VALOR
				nYxxxx	:= Saldotit(E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_NATUREZ,;
							"P",E2_FORNECE,E2_MOEDA,,E2_LOJA,)
				G1xxxxx(E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE,E2_LOJA,Str(E2_SALDO),Str(nYxxxx))
				Reclock("SE2")
				E2_SALDO	:= nYxxxx
				MsUnlock()
			EndIf

			nWxxxx  :=      Iif(SE2->E2_TIPO $MV_CPNEG+"/"+MVPAGANT,-1,1)
			If lGxxxxx .and. SE2->E2_VLBXPAR >0 .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
				n2fxxxxxx   += Round(xMoeda(SE2->E2_VLBXPAR,SE2->E2_MOEDA,1,dDataBase,5,a19xxxxxx[SE2->E2_MOEDA][2]) * nWxxxx,MsDecimais(1))
			Else
				n2fxxxxxx   += Round(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,1,dDataBase,5,a19xxxxxx[SE2->E2_MOEDA][2]) * nWxxxx,MsDecimais(1))
			EndIf

			A0xxxxx(n24xxxxx,@a3xx )


			If cPaisLoc == "PTG"
				//+----------------------------------------------------------------+
				//° Generar las Retención de IVA.                                  °
				//+----------------------------------------------------------------+
				If (SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG)
					If lGxxxxx .and. SE2->E2_VLBXPAR >0      .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
	   					aGxx	:=	CMxxxxxxxx(cAxxxxx,nWxxxx,SE2->E2_VLBXPAR,nMxxx)
					Else
						aGxx	:=	CMxxxxxxxx(cAxxxxx,nWxxxx,SE2->E2_SALDO,nMxxx)
					EndIf
				Else
					If lGxxxxx .and. SE2->E2_VLBXPAR >0   .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
				   		aGxx	:=	C2xxxxxxxx(cAxxxxx,nWxxxx,SE2->E2_VLBXPAR,,,,nMxxx)
					Else
						aGxx	:=	C2xxxxxxxx(cAxxxxx,nWxxxx,SE2->E2_SALDO,,,,nMxxx)
					EndIf
				Endif
				If Len(aGxx) > 0
					a3xx[n24xxxxx][1][Len(a3xx[n24xxxxx][1])][_R3PXXX]	:=aClone(aGxx)
				Endif

				//+----------------------------------------------------------------+
				//° Generar las Retención de IRC.                                  °
				//+----------------------------------------------------------------+
				If lGxxxxx .and. SE2->E2_VLBXPAR >0    .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
	   				aGxx	:=	CUxxxxxxxx(Iif(SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG,-1,1),SE2->E2_VLBXPAR)
				Else
					aGxx	:=	CUxxxxxxxx(Iif(SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG,-1,1),SE2->E2_SALDO)
				EndIf
				If Len(aGxx) > 0
					a3xx[n24xxxxx][1][Len(a3xx[n24xxxxx][1])][_R3SXXX]	:=aClone(aGxx)
				Endif

			Endif
			//ANGOLA
			If cPaisLoc == "ANG"
				//+----------------------------------------------------------------+
				//° Retencao do Imposto sobre Empreitadas                          °
				//+----------------------------------------------------------------+
				If (SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG)
					If lGxxxxx .and. SE2->E2_VLBXPAR >0      .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
	   					aGxx	:=	C12xxxxxxx(SE2->E2_VLBXPAR,.T.,nWxxxx)
					Else
						aGxx	:=	C12xxxxxxx(SE2->E2_SALDO,.T.,nWxxxx)
					EndIf
				Else
					If lGxxxxx .and. SE2->E2_VLBXPAR >0   .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
						aGxx	:=	C12xxxxxxx(SE2->E2_VLBXPAR,,nWxxxx)
					Else
						aGxx	:=	C12xxxxxxx(SE2->E2_SALDO,,nWxxxx)
					EndIf
				Endif
				If Len(aGxx) > 0
					a3xx[n24xxxxx][1][Len(a3xx[n24xxxxx][1])][_R3UXXX]	:=aClone(aGxx)
				Endif
			Endif
			If cPaisLoc $ "URU|BOL" .And. !(SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG)
				//+----------------------------------------------------------------+
				//° Generar las Retención de IRIC.                                 °
				//+----------------------------------------------------------------+
				If lGxxxxx .and. SE2->E2_VLBXPAR >0   .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
					aGxx :=	C3xxxxxxxxx(cAxxxxx,nWxxxx,SE2->E2_VLBXPAR)
				Else
					aGxx :=	C3xxxxxxxxx(cAxxxxx,nWxxxx,SE2->E2_SALDO)
				EndIf
				If Len(aGxx) > 0
					a3xx[n24xxxxx][1][Len(a3xx[n24xxxxx][1])][_R8RXXXX]:=aClone(aGxx)
				Endif

				If lGxxxxx .and. SE2->E2_VLBXPAR >0   .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
					aGxx :=CExxxxxxx(cAxxxxx,nWxxxx,SE2->E2_VLBXPAR)
				Else
					aGxx :=	CExxxxxxx(cAxxxxx,nWxxxx,SE2->E2_SALDO)
				EndIf

				If Len(aGxx) > 0
					a3xx[n24xxxxx][1][Len(a3xx[n24xxxxx][1])][_R2LXX]:=aClone(aGxx)
				Endif

			EndIf

			IF cPaisLoc == "PER"
				//retencao de IGV
				aGxx := {}
			   	IF SUBSTRING(cAxxxxx,1,1) $ "S/s" .AND. SA2->A2_AGENRET $ '2|N' .AND. EMPTY(SA2->A2_BCRESOL)
					IF SE2->E2_TIPO $ MV_CPNEG
						IF lGxxxxx .and. SE2->E2_VLBXPAR >0 .And. SE2->E2_VLBXPAR <=SE2->E2_SALDO
	   						aGxx := C4xxxxx(SE2->E2_VLBXPAR)

						Else
							aGxx := C4xxxxx(SE2->E2_SALDO)
						EndIf
					ELSE
						IF lGxxxxx .and. SE2->E2_VLBXPAR >0 .And. SE2->E2_VLBXPAR <=SE2->E2_SALDO
	   						aGxx := C8xxxxxx(SE2->E2_VLBXPAR)
						Else
							aGxx := C8xxxxxx(SE2->E2_SALDO)
						EndIf

					ENDIF

			   	ENDIF
				IF Len(aGxx) > 0
					a3xx[n24xxxxx][1][Len(a3xx[n24xxxxx][1])][_R3VXXX]:=aClone(aGxx)
				Endif
				/* Retencao de IR */
				aGxx := {}
				aGxx := F16xxxxxxx()
				a3xx[n24xxxxx][1][Len(a3xx[n24xxxxx][1])][_R2LXX]:=aClone(aGxx)

			EndIf
			If cPaisLoc == "VEN"
				// Gravar as retenções de IVA e ISRL na tabela SFE, desde que gravados os abatimentos em Compras.
			   	If SUBSTRING(cAxxxxx,1,1) $ "S/s" .AND. SA2->A2_AGENRET $ '1|S'
					// Pegar ou recalcular os valores da retenção de IVA
					aGxx := C13xxxxxxx(SE2->E2_SALDO,n2fxxxxxx)
			   	Endif
				If Len(aGxx) > 0
					a3xx[n24xxxxx][1][Len(a3xx[n24xxxxx][1])][_R3PXXX]:=aClone(aGxx)
				Endif
				aGxx := {}
			    aGxx :=	C5xxxxx(SE2->E2_SALDO,n2fxxxxxx)
			    If Len(aGxx) > 0
					a3xx[n24xxxxx][1][Len(a3xx[n24xxxxx][1])][_R2LXX]:=aClone(aGxx)
				EndIf
			Endif

	    Endif
	    If cPaisLoc == "PAR"
			If (SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG)
				If lGxxxxx .and. SE2->E2_VLBXPAR >0      .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
					aGxx	:=	C1pxxxxxxx(cAxxxxx,nWxxxx,SE2->E2_VLBXPAR,nMxxx)
				Else
					aGxx	:=	C1pxxxxxxx(cAxxxxx,nWxxxx,SE2->E2_SALDO,nMxxx)
				EndIf
			Else
				If lGxxxxx .and. SE2->E2_VLBXPAR >0   .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
					aGxx	:=	CExxxxxxx(cAxxxxx,nWxxxx,SE2->E2_VLBXPAR)
				Else
					aGxx	:=	CExxxxxxx(cAxxxxx,nWxxxx,SE2->E2_SALDO)
				EndIf
			Endif
			If Len(aGxx) > 0
				a3xx[n24xxxxx][1][Len(a3xx[n24xxxxx][1])][_R2LXX]	:=aClone(aGxx)
			Endif

			If (SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG)
				If lGxxxxx .and. SE2->E2_VLBXPAR >0      .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
					aGxx	:=	CMxxxxxxxx(cAxxxxx,nWxxxx,SE2->E2_VLBXPAR,nMxxx)
				Else
					aGxx	:=	CMxxxxxxxx(cAxxxxx,nWxxxx,SE2->E2_SALDO,nMxxx)
				EndIf
			Else
				aGxx := {}
				If lGxxxxx .and. SE2->E2_VLBXPAR >0   .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
					aGxx	:=	C2xxxxxxxx(cAxxxxx,nWxxxx,SE2->E2_VLBXPAR,,,,nMxxx)
				Else
				    a2kxxxxx:= Condicao(SF1->F1_VALMERC,SF1->F1_COND,,dDataBase)
					if  Len(a2kxxxxx)>1 .and. c2lxxxxx == "2"
						n2ixxxxxx:=ASCAN(a1yxxxx,{|x| x[1]==SE2->E2_NUM})			
						If  n2ixxxxxx == 0	
							n13xxxxx := CNxxxxxxx() 	 
							aGxx	:=	C2xxxxxxxx(cAxxxxx,nWxxxx,SF1->F1_VALMERC,,,,nMxxx)											
							AADD(a1yxxxx, {SE2->E2_NUM})							
						EndIf													
					Else	
						//Foi necess�rio acrescentar essa valida��o CNxxxxxxx, pois se tiver pagamento parcial, deve reter todo valor na primeira baixa.
						n13xxxxx := CNxxxxxxx()
					   	aGxx	:=	C2xxxxxxxx(cAxxxxx,nWxxxx,SE2->E2_SALDO,,,,nMxxx)
					EndIf   
				EndIf
			Endif
			If Len(aGxx) > 0
				a3xx[n24xxxxx][1][Len(a3xx[n24xxxxx][1])][_R3PXXX]	:=aClone(aGxx)
			Endif
		EndIf
	Next nX

	If Len(a3xx[n24xxxxx][1]) == 0
			n24xxxxx--
	Endif
	//Acumulado para a Retenção de IVA
	If cPaisLoc == "PAR"
		SOxxxxxxx(@a3xx, SA2->A2_COD, SA2->A2_LOJA)
	EndIf	
Next nI

/* Calcula a retencao sobre IGV */
If cPaisLoc == "PER"
	C14xxxxxxx(@a3xx)
Endif

Return()

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° C2xxxxxxxx ° Autor ° Jose Lucas          ° Data ° 25.06.98 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes sobre IVA.                      °°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° PAGO007                                                    °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/
Static Function C2xxxxxxxx(cAxxxxx,nWxxxx,nYxxxx,l1x,c0x,n13xxx,nMxxx,c2nxxxxx)
Local a21xxxx  := {}
Local a22xxxx  := {}
Local a23xxxx  := {}
Local a2oxxxxx := {}
Local n24xxxx
Local cQxxx
Local oRxxx
Local n14xxx
Local n25xxxx    := 0
Local n2sxxxxxxx := 0
Local c2jxxxxxx  := ""
Local c26xxxx	 := ""
Local l2txxxxxxx:=.T.
Local l2kxxxxxx	:=	.F.
Local l2pxxxxx	:= GetNewPar("MV_GRETIVA","N") == "S"
Local l27xxxx := .F.
Local l2qxxxxx := .T.
Local l28xxxx := .F.
Local l2rxxxxx:=.F.
Local l2lxxxxxx:=.F.
Local l29xxxx	:= .F.
Local l2axxxx	:= .F.
Local l2sxxxxx	:= .F.
Local n2txxxxx	:= 0
Local nSxxx		:= 0
Local nI := 1
Local n2uxxxxx:=0
Local n2vxxxxx:=0
Local n2bxxxx:=0
Local n2cxxxx := 0
Local n2mxxxxxx := 0
Local l2dxxxx :=.T.
Local l1bxxxx:=.F.
Local n2exxxx := 0
Local a2nxxxxxx := {}
Local l2wxxxxx := .T.
Local nX:=1
Local n15xxx := 0
Local n2yxxxxx 	:= 0
Local n2fxxxx 	:= 0
Local n2gxxxx 	:= 0
Local n2hxxxx := 0
Local nC := 0
Local n2ixxxx	:= 0
Local n2uxxxxxxx	:= 0
Local l16xxx := .F.
Local l2oxxxxxx := .F.
Local l2pxxxxxx := .F.
Local n2zxxxxx :=0
Local xY	:= 0
Local c2jxxxx	:= ""
Local c2lxxxxx := "2"
Local a2kxxxx := {}
Local nTxxx		:= 0
Local a30xxxxx := {}
Local n31xxxxx := 0				   						  
DEFAULT nWxxxx	:=	1
DEFAULT l1x	:=	.F.
DEFAULT c0x := ""
DEFAULT n13xxx := 0
If cPaisLoc=="PAR"
   c2lxxxxx  := SuperGetMV("MV_TRETIVA",.F.,"2")
EndIf											

//+---------------------------------------------------------------------+
//° Obter Impostos somente qdo a Empresa Usuario for Agente de Retençäo.°
//+---------------------------------------------------------------------+
a10xx:=GetArea()
dbSelectArea("SF1")
dbSetOrder(1)

If lExxxx
	SF1->(dbSeek(SE2->E2_MSFIL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA))
Else
	dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
EndIf

l27xxxx := Iif(Alltrim(SF1->F1_SERIE) == "M",.T.,.F.)
l2sxxxxx := Subs(cAxxxxx,2,1) == "N"
If(SF1->(FieldPos("F1_TPNFEXP"))>0 .And.  SFF->(FieldPos("FF_VLRLEX"))>0 .And. SFF->(FieldPos("FF_ALIQLEX"))>0  .And.  SF1->F1_TPNFEXP=="1")  //1 - Exportador 2- Normal
	l2lxxxxxx:=.T.
EndIf


If ExistBlock("F0851IMP")
	l2qxxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"IVA"})
EndIf

If cPaisLoc == "PTG"
	SA2->( dbSetOrder(1) )
	SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )
Else
	SA2->( dbSetOrder(1) )
	If !l1x
		SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )
	Else
		SA2->( dbSeek(xFilial("SA2")+c2mxxxxx+cKxxx) )
	EndIf
	// Tratamento do Reproweb - Situação igual a 0 não deve reter Resolución General ( AFIP) 2226/07
EndIf

If SA2->(FieldPos("A2_SITU")>0) .and. Alltrim(SA2->A2_SITU)$("0")
	l2dxxxx:=.F.
EndIf

If cPaisLoc == "PTG"
	SA2->( dbSetOrder(1) )
	SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fornecedor ? Reter IVA                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SA2->A2_RETIVA == "1"

		While Alltrim(SF1->F1_ESPECIE) <> AllTrim(SE2->E2_TIPO).And.!EOF()
			SF1->(DbSkip())
			Loop
		Enddo

		If AllTrim(SF1->F1_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
			xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
			F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA

			n2vxxxxx:=SF1->F1_BASIMP1+SF1->F1_BASIMP3+SF1->F1_BASIMP4+SF1->F1_BASIMP5+SF1->F1_BASIMP6
			n2bxxxx:=SF1->F1_VALIMP1+SF1->F1_VALIMP3+SF1->F1_VALIMP4+SF1->F1_VALIMP5+SF1->F1_VALIMP6

			AAdd(a22xxxx,array(8))
			a22xxxx[Len(a22xxxx)][1] := SF1->F1_DOC         		//FE_NFISCAL
			a22xxxx[Len(a22xxxx)][2] := SF1->F1_SERIE       		//FE_SERIE
			a22xxxx[Len(a22xxxx)][3] := Round(xMoeda(n2vxxxxx,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALBASE
			a22xxxx[Len(a22xxxx)][4] := Round(xMoeda(n2bxxxx,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALIMP
			a22xxxx[Len(a22xxxx)][5] := 100
			a22xxxx[Len(a22xxxx)][6] := a22xxxx[Len(a22xxxx)][4]
			a22xxxx[Len(a22xxxx)][7] := SE2->E2_VALOR
			a22xxxx[Len(a22xxxx)][8] := SE2->E2_EMISSAO
		Endif
	Endif
ElseIf (Subs(cAxxxxx,2,1) == "S"  .Or. l27xxxx .Or. l2sxxxxx) .And. l2qxxxxx  .And.  l2dxxxx
	SA2->( dbSetOrder(1) )
	If !l1x
		If !Empty(xFilial("SA2")) .And. lExxxx .And. xFilial("SF1") == xFilial("SA2")
			SA2->( dbSeek(SE2->E2_MSFIL+SE2->E2_FORNECE+SE2->E2_LOJA) )
		Else
			SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )
		Endif
	Else
		SA2->( dbSeek(xFilial("SA2")+c2mxxxxx+cKxxx) )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fornecedor ? Agente de Reten??o n?o Retem IVA.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (SA2->(FieldPos("A2_IVRVCOB")) >0  .And.  !Empty(SA2->A2_IVRVCOB) .And. SA2->A2_IVRVCOB > dDataBase)
		l2rxxxxx:=Iif(!Empty(SA2->A2_IVPCCOB) .Or. !Empty(SA2->A2_IVPCCOB) ,.F.,.T.)
	EndIf

	l28xxxx := Iif(SA2->(FieldPos("A2_SITU")>0) .and. Alltrim(SA2->A2_SITU)$("2/4"),.T.,.F.)
	If SA2->A2_AGENRET == "N"   .Or. l27xxxx

		If !l1x //Se estou em um PA
			While Alltrim(SF1->F1_ESPECIE)<>AllTrim(SE2->E2_TIPO).And.!EOF()
				SF1->(DbSkip())
				Loop
			Enddo
			If AllTrim(SF1->F1_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
				Iif(lExxxx,SF1->F1_MSFIL,xFilial("SF1"))+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
				SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se esta definida uma retencao para uma serie especial, verifico³
				//³ antes de procurar no SD1.(Serie 'M' foi o primeiro caso).      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SFF->(DbSetOrder(3))

				If SFF->(DbSeek(xFilial("SFF")+"IVR"+SF1->F1_SERIE+"SER")) .And.  !l2lxxxxxx .And. !l2sxxxxx

					SD1->(DbSetOrder(1))
	              	If lExxxx
						SD1->(DbSeek(SF1->F1_MSFIL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
					Else
						SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
					EndIf
					If SD1->(Found())
						Do while Iif(lExxxx,SF1->F1_MSFIL,xFilial("SD1"))==SD1->D1_FILIAL.And.SF1->F1_DOC==SD1->D1_DOC.AND.;
							SF1->F1_SERIE==SD1->D1_SERIE.AND.SF1->F1_FORNECE==SD1->D1_FORNECE;
							.AND.SF1->F1_LOJA==SD1->D1_LOJA.AND.!SD1->(EOF())

							a2rxxxx := TesImpInf(SD1->D1_TES)

							For nI := 1 To Len(a2rxxxx)
								If "IV"$Trim(a2rxxxx[nI][01]) .And.  Trim(a2rxxxx[nI][01])<>"IVP"
									n24xxxx:=ASCAN(a21xxxx,{|x| x[1]==SF1->F1_SERIE})
									If n24xxxx<>0
										a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+(SD1->(FieldGet(FieldPos(a2rxxxx[nI][02]))))
										a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+(SD1->(FieldGet(FieldPos(a2rxxxx[nI][07]))))
									Else
										a2nxxxxxx := Condicao(SF1->F1_VALMERC,SF1->F1_COND,,dDataBase)
										n2exxxx := SD1->(FieldGet(FieldPos(a2rxxxx[nI][02]))) / Len(a2nxxxxxx)

										Aadd(a21xxxx,{SD1->D1_CF,n2exxxx,SD1->(FieldGet(FieldPos(a2rxxxx[nI][07])))})
									Endif

									If SD1->(FieldGet(FieldPos(a2rxxxx[nI][07]))) < SFF->FF_IMPORTE
										a21xxxx[1][2]:= ((SFF->FF_ALIQ/100 ) * (SD1->(FieldGet(FieldPos(a2rxxxx[nI][07])))))
									Endif
								Endif
							Next
							SD1->(DbSkip())
						Enddo
					Endif

					l2kxxxxxx	:=	.T.

				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Obter o Valor do Imposto e Base baseando se no rateio do valor ³
					//³ do titulo pelo total da Nota Fiscal.                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					SD1->(DbSetOrder(1))
					If lExxxx
						SD1->(DbSeek(SF1->F1_MSFIL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
					Else
						SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
					EndIf
					If SD1->(Found())
						Do while Iif(lExxxx,SF1->F1_MSFIL,xFilial("SD1"))==SD1->D1_FILIAL.And.SF1->F1_DOC==SD1->D1_DOC.AND.;
							SF1->F1_SERIE==SD1->D1_SERIE.AND.SF1->F1_FORNECE==SD1->D1_FORNECE;
							.AND.SF1->F1_LOJA==SD1->D1_LOJA.AND.!SD1->(EOF())

							If AllTrim(SD1->D1_ESPECIE)<>AllTrim(SF1->F1_ESPECIE)
								SD1->(DbSkip())
								Loop
							Endif
							SB1->(DbSetOrder(1))
							If !Empty(SD1->D1_CF)
								If !l2sxxxxx
									If cPaisLoc== "PAR"
										n2lxxxx := ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1))  / Round(xMoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) )
									Else
										n2lxxxx := ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) / ROund(xMoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) )
									EndIf
								Else
									n2lxxxx := 1
								EndIf
								n24xxxx:=ASCAN(a21xxxx,{|x| x[1]==SD1->D1_CF})
								If l2pxxxxx  .Or.  l2lxxxxxx // Calcula IVA metodo Novo
									If n24xxxx<>0
										a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+((a21xxxx[n24xxxx][4] * (SD1->D1_TOTAL ) )- ((SD1->D1_IVAFRET+SD1->D1_IVAGAST))) * n2lxxxx
										a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+((SD1->D1_TOTAL ) - ((SD1->D1_BaIVAFR+SD1->D1_BaIVAGA)) ) * n2lxxxx
									Else
										If l28xxxx .or. l2rxxxxx
											a2rxxxx := TesImpInf(SD1->D1_TES)
											For nI := 1 To Len(a2rxxxx)
												If  "IV"$Trim(a2rxxxx[nI][01]) .And.  Trim(a2rxxxx[nI][01])<>"IVP"
													Aadd(a21xxxx,{SD1->D1_CF,SD1->(FieldGet(FieldPos(a2rxxxx[nI][02]))),SD1->(FieldGet(FieldPos(a2rxxxx[nI][07]))), (SD1->(FieldGet(FieldPos(a2rxxxx[nI][10]))) /100)})
												EndIf
											Next
										Else
											SFF->(DbSetOrder(5))
											SFF->(DbGotop())
											If SFF->(DbSeek(xFilial("SFF")+"IVR"))
												nTxxx:=0
												l3hxxx:=.F.
												While SFF->(!EOF() ).and. (xFilial("SFF")+"IVR") ==(SFF->FF_FILIAL+SFF->FF_IMPOSTO) .And.  !l3hxxx
													If (Alltrim(SFF->FF_SERIENF)== Alltrim(SD1->D1_SERIE) .And. SD1->D1_CF==  SFF->FF_CFO_C )
														l3hxxx:=.T.
														nTxxx:=SFF->FF_ALIQ
														If SFF->(FieldPos("FF_TPLIM")) > 0
															c26xxxx := SFF->FF_TPLIM
															nMxxxxx := SFF->FF_LIMITE
														EndIf
														If SFF->(FieldPos("FF_IMPORTE")) > 0
															n2zxxxxx := SFF->FF_IMPORTE
														EndIf
													Else
														SFF->(DbSkip())
													EndIf
												EndDO

												/************************************************
												Verifica o acumulado para o cálculo do imposto
												************************************************/
												//caso seja branco ou não foi selecionado nenhum método de acumulo
												If Type("a1fxxxxxx") <> "A"
													a1fxxxxxx := Array(3)
												EndIf

												If c26xxxx <> "" .And. c26xxxx <> "0" .And. l2sxxxxx
													a4cxxxxxx 	:= F1gxxxxxxx(c26xxxx,SF1->F1_EMISSAO,SF1->F1_FORNECE,SF1->F1_LOJA)

													nSxxx := a4cxxxxxx[1] - a4cxxxxxx[2]

													If a4cxxxxxx[4]
														If nSxxx >= nMxxxxx .Or. a4cxxxxxx[2]  > 0
															l29xxxx := .T.
															l2axxxx := .T.

															For nX := 1 to Len(a4cxxxxxx[3])
																If Empty(a4cxxxxxx[3][nX][2])
																	aAdd(a23xxxx, {a4cxxxxxx[3][nX][3], a4cxxxxxx[3][nX][4], Iif(a4cxxxxxx[3][nX][1],.F.,.T.)})
																EndIf
															Next nX

															If Len(a23xxxx) > 0
																aAdd(a2oxxxxx,nTxxx)

																a1fxxxxxx[1] :=  a2oxxxxx

																If a1fxxxxxx[2] == Nil
																	a1fxxxxxx[2] := {}
																EndIf

																For nX := 1 to Len(a23xxxx)
																	If a23xxxx[nX][2] == "SF1"
																		n2gxxxx := aScan(a1fxxxxxx[2],{|x| x[1]==a23xxxx[nX][1] .And. x[2]=="SF1"})
																	Else
																		n2gxxxx := aScan(a1fxxxxxx[2],{|x| x[1]==a23xxxx[nX][1] .And. x[2]=="SF2"})
																	EndIf
																	If n2gxxxx == 0
																		Aadd(a1fxxxxxx[2],a23xxxx[nX])
																	EndIf
																Next nX

															EndIf

														EndIf
													Else
														l29xxxx := .T.
													EndIf
												Else
													//Se não usa cumulatividade de IVA, calcula no método antigo
													l29xxxx := .T.
												EndIf

												If  l2lxxxxxx .And.	l3hxxx
													n2uxxxxx:=Round(xmoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))
													nTxxx:=Iif(n2uxxxxx>SFF->FF_VLRLEX,SFF->FF_ALIQ,SFF->FF_ALIQLEX)
												EndIf
												a2nxxxxxx := Condicao(SF1->F1_VALMERC,SF1->F1_COND,,dDataBase)
												If l29xxxx
													Aadd(a21xxxx,{SD1->D1_CF,(((nTxxx/100 ) * (SD1->D1_TOTAL - SD1->D1_VALDESC ))  - (SD1->D1_IVAFRET+SD1->D1_IVAGAST))/IIf(Len(a2nxxxxxx) > 0,Len(a2nxxxxxx),1),((SD1->D1_TOTAL - SD1->D1_VALDESC )- (SD1->D1_BaIVAFR +SD1->D1_BaIVAGA)),(nTxxx /100),n2zxxxxx})
												EndIf
											EndIf
										EndIf

									EndIF
								ElseIf !l2sxxxxx
									If n24xxxx<>0
										If Len(a2nxxxxxx)>1
									 		n2exxxx := SD1->D1_VALIMP1/Len(a2nxxxxxx)
									   		If cPaisLoc == "PAR" .and. a21xxxx[n24xxxx][4] > 0

												a2kxxxx := {}
												a30xxxxx:= SFB->(GetArea())
												dbSelectArea("SFB")
		        								SFB->(DbSetOrder(1))
												SFB->(dbGoTop())
												While SFB->(!EOF() ) .and. (xFilial("SFB")==SFB->FB_FILIAL)
													If SFB->FB_CODIGO $ c2jxxxx	 .And. ASCAN(a2kxxxx,{|x| x[1]==SFB->FB_CPOLVRO}) == 0
														aAdd(a2kxxxx,{SFB->FB_CPOLVRO})
													EndIf
													SFB->(DbSkip())
												EndDo
												SFB->(RestArea(a30xxxxx))

												nTotbas := 0
												n2uxxxxxxx:= 0
												For xY := 1 to Len(a2kxxxx)
													nTotBas:= nTotBas + &("SD1->D1_BASIMP"+(Alltrim(a2kxxxx[xY][1])))
													n2uxxxxxxx:= n2uxxxxxxx + &("SD1->D1_VALIMP"+(Alltrim(a2kxxxx[xY][1])))
													n31xxxxx := n31xxxxx + n2uxxxxxxx 											  
												Next

												nTotBas := nTotBas * n2lxxxx
												n2uxxxxxxx := n2uxxxxxxx * n2lxxxx

									   			a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2] + (n2uxxxxxxx - (SD1->D1_IVAFRET+SD1->D1_IVAGAST)) * (a21xxxx[n24xxxx][4]/100)
									   			a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3] + (nTotBas-SD1->D1_BaIVAFR+SD1->D1_BaIVAGA) * (a21xxxx[n24xxxx][4]/100)
											Else
												a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+(n2exxxx-(SD1->D1_IVAFRET+SD1->D1_IVAGAST))
												a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+(SD1->D1_BASIMP1-SD1->D1_BaIVAFR+SD1->D1_BaIVAGA)
											EndIf

										Else
											If cPaisLoc == "PAR" .and. a21xxxx[n24xxxx][4] > 0
											    nTotbas := 0
												n2uxxxxxxx:= 0
												nTxxx := a21xxxx[n24xxxx][4]
												nTotBas:=Round((SD1->D1_BASIMP1-SD1->D1_BaIVAFR+SD1->D1_BaIVAGA)*n2lxxxx,Msdecimais(SF1->F1_MOEDA))
												n2uxxxxxxx:=Round((SD1->D1_VALIMP1-SD1->D1_IVAFRET+SD1->D1_IVAGAST)*n2lxxxx,Msdecimais(SF1->F1_MOEDA))
												n2uxxxxxxx := ((n2uxxxxxxx * IIf(nTxxx>0,nTxxx,SA2->A2_PORIVA)/100 ))

												a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+ n2uxxxxxxx
												a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+ nTotBas
											Else
												a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+(SD1->D1_VALIMP1-SD1->D1_IVAFRET+SD1->D1_IVAGAST)
												a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+(SD1->D1_BASIMP1-SD1->D1_BaIVAFR+SD1->D1_BaIVAGA)
											EndIf
										EndIf
									Else
										/*********************************************************************
										IMPORTANTE: O cálculo de IVA cumulativo não contempla o método antigo
										*********************************************************************/
										If cPaisLoc <> "PAR"
											SFH->(dbSetOrder(1))
											SFH->(dbGoTop())
											If SFH->(DbSeek(xFilial()+SA2->A2_COD+SA2->A2_LOJA+"IVR"))
												IF  (SFH->FH_ISENTO == "S")
													l3hxxx := .T.
													l16xxx := .T.
												Else
													l16xxx := .F.
													l3hxxx := .F.
												EndIf
												n2ixxxx := IIF(SFH->FH_PERCENT>0,SFH->FH_PERCENT/100,0)	 // % de Exencion del Impuesto
												l2oxxxxxx := .T.
											Else
												l2oxxxxxx := .F.
											EndIf
										EndIf

										SFF->(DbSetOrder(5)) // FF_FILIAL+FF_IMPOSTO+FF_CFO_C+FF_ZONFIS
										SFF->(DbGotop())
										If SFF->(DbSeek(xFilial("SFF")+"IVR"))
											nTxxx:=0
											l3hxxx:=.F.
											While SFF->(!EOF() ).and. (xFilial("SFF")+"IVR") ==(SFF->FF_FILIAL+SFF->FF_IMPOSTO) .And.  !l3hxxx
												If (cPaisLoc<>"PAR" .And. Alltrim(SFF->FF_SERIENF)== Alltrim(SD1->D1_SERIE) .And. SD1->D1_CF==  SFF->FF_CFO_C ) ;
													.Or. ( cPaisLoc=="PAR" .And. SD1->D1_CF==  SFF->FF_CFO_C)
													l3hxxx:=.T.
													nTxxx:=SFF->FF_ALIQ
												Else
													SFF->(DbSkip())
												EndIf
											EndDO

											a2nxxxxxx := Condicao (SF1->F1_VALMERC,SF1->F1_COND,,dDataBase)
											//Caso o valor da fatura seja parcelado, atribui o valor da parcela.
											n2exxxx := SF1->F1_VALMERC/Len(a2nxxxxxx)

											If cPaisLoc <> "PAR"
												n2uxxxxxxx := (((nTxxx/100 ) * (n2exxxx ))  - (SD1->D1_IVAFRET+SD1->D1_IVAGAST))
											Else
												c2jxxxx:= SuperGetMv("MV_IMPRETI",.F.,"")
												a30xxxxx:= SFB->(GetArea())
												dbSelectArea("SFB")
		        								SFB->(DbSetOrder(1))
												SFB->(dbGoTop())
												While SFB->(!EOF() ) .and. (xFilial("SFB")==SFB->FB_FILIAL)
													If SFB->FB_CODIGO $ c2jxxxx	 .And. ASCAN(a2kxxxx,{|x| x[1]==SFB->FB_CPOLVRO}) == 0
														aAdd(a2kxxxx,{SFB->FB_CPOLVRO})
													EndIf
													SFB->(DbSkip())
												EndDo
												nTotbas := 0
												n2uxxxxxxx:= 0
												For xY := 1 to len (a2kxxxx)
													nTotBas:= nTotBas + &("SD1->D1_BASIMP"+(Alltrim(a2kxxxx[xY][1])))
													n2uxxxxxxx:= n2uxxxxxxx + &("SD1->D1_VALIMP"+(Alltrim(a2kxxxx[xY][1])))
													If nTxxx>0
													   n31xxxxx := Round( ((n2uxxxxxxx * nTxxx )/100 ),Msdecimais(SF1->F1_MOEDA))
													Else													   
													   n31xxxxx := Round( ((n2uxxxxxxx * SA2->A2_PORIVA )/100 ),Msdecimais(SF1->F1_MOEDA))
													EndIf   
												Next
												If n2lxxxx<> 0
													If cPaisLoc=="PAR"
														nTotBas := nTotBas * n2lxxxx
														n2uxxxxxxx := n2uxxxxxxx * n2lxxxx
													Else
														nTotBas:=Round(nTotBas*n2lxxxx,Msdecimais(1))
														n2uxxxxxxx:=Round(n2uxxxxxxx*n2lxxxx,Msdecimais(1))
													EndIf
												EndiF

												SFB->(RestArea(a30xxxxx))
												n2uxxxxxxx := ((n2uxxxxxxx * IIf(cPaisLoc=="PAR" .and. nTxxx>0,nTxxx,SA2->A2_PORIVA)/100 ))// * (nTotbas ))							   
							   
									  
												 
				   
						   
									 
					
											EndIf

											l2pxxxxxx = .F.
											If SA2->(FieldPos("A2_IVPDCOB")) > 0 .and. (l2oxxxxxx == .F.) .or. (l2oxxxxxx == .T. .and. !AMxxxxxxxxx())
												If (APxxxxxxxxx()) .and. (!Empty(SA2->A2_IVPDCOB) .and. !Empty(SA2->A2_IVPCCOB)) // Si el Reg. esta Vigencia SA2 - Exencion del Impuesto
													n2ixxxx := IIF(SA2->A2_PORIVA>0,SA2->A2_PORIVA/100,0)	 // % de Exencion del Impuesto
												ElseIf (!APxxxxxxxxx()) .and. (!Empty(SA2->A2_IVPDCOB) .and. !Empty(SA2->A2_IVPCCOB)) // Fuera de Vigencia SA2 - Exencion del Impuesto
													l2pxxxxxx = .T.
												ElseIf (Empty(SA2->A2_IVPDCOB) .and. Empty(SA2->A2_IVPCCOB)) // Independientemente de Vigencia SA2 - Exencion del Impuesto
													n2ixxxx := IIF(SA2->A2_PORIVA>0,SA2->A2_PORIVA/100,0)	 // % de Exencion del Impuesto
												ElseIf (Empty(SA2->A2_IVPDCOB) .and. ddatabase <= SA2->A2_IVPCCOB) // Resultado hasta hacia atras
													n2ixxxx := IIF(SA2->A2_PORIVA>0,SA2->A2_PORIVA/100,0)	 // % de Exencion del Impuesto
												ElseIf (Empty(SA2->A2_IVPCCOB) .and. ddatabase >= SA2->A2_IVPDCOB) // Resultado desde en adelante
													n2ixxxx := IIF(SA2->A2_PORIVA>0,SA2->A2_PORIVA/100,0)	 // % de Exencion del Impuesto
												Else
													l2pxxxxxx = .T.
												Endif

												If n2ixxxx <> 1 .and. l2pxxxxxx = .F.
													n2uxxxxxxx := (n2ixxxx * n2uxxxxxxx)
												Endif
											Else
												If cPaisLoc <> "PAR"
													If l16xxx == .T.
														n2uxxxxxxx := 0
													ElseIf (l16xxx == .F. .and. (AMxxxxxxxxx()  .and. n2ixxxx > 0)) // Exencion del Impuesto
														If n2ixxxx = 1
															n2uxxxxxxx := 0
														Else
															n2uxxxxxxx := (n2ixxxx * n2uxxxxxxx)
														Endif
													Endif
												EndIf
											Endif
											If cPaisloc = "PAR"
												Aadd(a21xxxx,{SD1->D1_CF,n2uxxxxxxx,((SD1->D1_BASIMP1-SD1->D1_BaIVAFR +SD1->D1_BaIVAGA)*n2lxxxx),nTxxx})
											Else
												Aadd(a21xxxx,{SD1->D1_CF,n2uxxxxxxx,(SD1->D1_BASIMP1-SD1->D1_BaIVAFR +SD1->D1_BaIVAGA),0})
											EndIf
										Endif
									Endif
								Endif
							ElseIf SB1->(DbSeek(Iif(lExxxx .And. !Empty(xFilial("SB1")),SD1->D1_MSFIL,xFilial("SB1")) + SD1->D1_COD))
								n24xxxx:=ASCAN(a21xxxx,{|x| x[1]==SB1->B1_CONCIVA})
								If n24xxxx<>0
									If cPaisLoc=="PAR"  .And. n2lxxxx<> 0
								   		a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+Round(((SD1->D1_VALIMP1-SD1->D1_IVAFRET+SD1->D1_IVAGAST) *  n2lxxxx * (a21xxxx[n24xxxx][4]/100)  ),Msdecimais(SF1->F1_MOEDA))
							 			a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+Round(((SD1->D1_BASIMP1-SD1->D1_BaIVAFR+SD1->D1_BaIVAGA) *  n2lxxxx * (a21xxxx[n24xxxx][4]/100)  ),Msdecimais(SF1->F1_MOEDA))
								   Else
										a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+(SD1->D1_VALIMP1-SD1->D1_IVAFRET+SD1->D1_IVAGAST)
										a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+(SD1->D1_BASIMP1-SD1->D1_BaIVAFR+SD1->D1_BaIVAGA)
									EndIf
								Else
									If cPaisLoc=="PAR" .and. n2lxxxx <>0
										Aadd(a21xxxx,{SB1->B1_CONCIVA,((SD1->D1_VALIMP1-SD1->D1_IVAFRET+SD1->D1_IVAGAST)*n2lxxxx),((SD1->D1_BASIMP1-SD1->D1_BaIVAFR +SD1->D1_BaIVAGA)*n2lxxxx),0})
									Else
										Aadd(a21xxxx,{SB1->B1_CONCIVA,(SD1->D1_VALIMP1-SD1->D1_IVAFRET+SD1->D1_IVAGAST),(SD1->D1_BASIMP1-SD1->D1_BaIVAFR +SD1->D1_BaIVAGA),0})
									EndIf
								Endif
							ElseIf !l2sxxxxx
								n24xxxx:=ASCAN(a21xxxx,{|x| x[1]==SA2->A2_ACTRET})
								If n24xxxx<>0
									If cPaisLoc=="PAR" .and. n2lxxxx <>0
										a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+((SD1->D1_VALIMP1)  *n2lxxxx)
										a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+((SD1->D1_BASIMP1)  *n2lxxxx)
									Else
										a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+(SD1->D1_VALIMP1)
										a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+(SD1->D1_BASIMP1)
									EndIf
								Else
									Aadd(a21xxxx,{SA2->A2_ACTRET,SD1->D1_VALIMP1,SD1->D1_BASIMP1,0})
								Endif
							Endif
							If SD1->D1_IVAFRET > 0
								MV_FRETLOC  := GetNewPar("MV_FRETLOC","IVA162GAN06")
								cQxxx   := Alltrim(Subs( MV_FRETLOC, 4,At("G",MV_FRETLOC)-4))
								n24xxxx := ASCAN(a21xxxx,{|x| x[1]==cQxxx})
								If n24xxxx<>0
									a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+ SD1->D1_IVAFRET
									a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+ SD1->D1_BaIVAFR
								Else
									Aadd(a21xxxx,{cQxxx,SD1->D1_IVAFRET,SD1->D1_BaIVAFR,0})
								Endif
							EndIf
							If SD1->D1_IVAGAST > 0
								MV_GASTLOC  := GetNewPar("MV_GASTLOC","IVA112GAN06")
								cQxxx   := Alltrim(Subs( MV_GASTLOC, 4,At("G",MV_GASTLOC)-4))
								n24xxxx := ASCAN(a21xxxx,{|x| x[1]==cQxxx})
								If n24xxxx<>0
									a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+ (SD1->D1_IVAGAST)
									a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+ (SD1->D1_BaIVAGA)
								Else
									Aadd(a21xxxx,{cQxxx,SD1->D1_IVAGAST,SD1->D1_BaIVAGA,0})
								Endif
							EndIf
							SD1->(DbSkip())
						EndDo
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gravar Retenciones.                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For n14xxx:=1  to Len(a21xxxx)
					a21xxxx[n14xxx][2]   := Round(xMoeda(a21xxxx[n14xxx][2],SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))
					a21xxxx[n14xxx][3]   := Round(xMoeda(a21xxxx[n14xxx][3],SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))
					If cPaisLoc=="PAR"
				   		nTxxx:=a21xxxx[n14xxx][4]
						If c2lxxxxx == "2"	
							If n13xxxxx <> 0
							   If n31xxxxx <> CRxxxxxxx(SF1->F1_FILIAL, SF1->F1_FORNECE, SF1->F1_LOJA, SF1->F1_DOC, SF1->F1_SERIE, SF1->F1_MOEDA) 
							     a21xxxx[n14xxx][2]:=a21xxxx[n14xxx][2]-n13xxxxx				    
							   Else
							   	 a21xxxx[n14xxx][2]:=0
							   Endif	 
							Endif	  	
						Else
							If n13xxxxx > 0
							  If n31xxxxx == CRxxxxxxx(SF1->F1_FILIAL, SF1->F1_FORNECE, SF1->F1_LOJA, SF1->F1_DOC, SF1->F1_SERIE, SF1->F1_MOEDA) 
							     a21xxxx[n14xxx][2]:=0
							  Endif										 							
							EndIf
						Endif	
					EndIf

					AAdd(a22xxxx,array(10))
					a22xxxx[Len(a22xxxx)][1] := SF1->F1_DOC         		//FE_NFISCAL
					a22xxxx[Len(a22xxxx)][2] := SF1->F1_SERIE       		//FE_SERIE
					If cPaisLoc == "PAR"
						a22xxxx[Len(a22xxxx)][3] := Round((a21xxxx[n14xxx][3]*nMxxx), Msdecimais(1)) * nWxxxx //FE_VALBASE
						a22xxxx[Len(a22xxxx)][4] := Round((a21xxxx[n14xxx][2]*nMxxx), Msdecimais(1)) * nWxxxx //FE_VALIMP
					Else
						a22xxxx[Len(a22xxxx)][3] := (a21xxxx[n14xxx][3]*nMxxx)*nWxxxx	//FE_VALBASE
						a22xxxx[Len(a22xxxx)][4] := (a21xxxx[n14xxx][2]*nMxxx)*nWxxxx	//FE_VALIMP
					EndIf
					a22xxxx[Len(a22xxxx)][5] := Iif(Alltrim(SF1->F1_SERIE)=="M",100,IIf(cPaisLoc=="PAR",nTxxx,SA2->A2_PORIVA))      		//FE_PORCRET
					a22xxxx[Len(a22xxxx)][6] := (a22xxxx[Len(a22xxxx)][4]) * (Iif(Alltrim(SF1->F1_SERIE)=="M",1,Iif(l28xxxx .or. l2rxxxxx ,1, IIf(cPaisLoc=="PAR",nTxxx,SA2->A2_PORIVA)/100) ))
					a22xxxx[Len(a22xxxx)][9] := a21xxxx[n14xxx][1] // Gravar CFOP da operação
					If cPaisloc = "PAR"
						a22xxxx[Len(a22xxxx)][10] := a21xxxx[n14xxx][4] // Gravar A PORCENTAGEM DA ALIQUOTA
					Else
						a22xxxx[Len(a22xxxx)][10] := a21xxxx[n14xxx][4]*100 // Gravar A PORCENTAGEM DA ALIQUOTA
					EndIf
					If LEN(a21xxxx[1])==4 //pROVISORIO, PARA QUE NO DE ERROR EN BASES DESACTUALIZADAS
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Se se deve fazer retencao por serie, nao e necessario posicionar o SFF, ³
						//³pois ele ja esta posicionado                                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !l2kxxxxxx
							SFF->(DbSetOrder(5))
							SFF->(DbSeek(xFilial("SFF")+"IVR"+a21xxxx[n14xxx][1]))
							While SFF->(!EOF() ).and. (xFilial("SFF")+"IVR") ==(SFF->FF_FILIAL+SFF->FF_IMPOSTO) .And.  !l1bxxxx
								If Alltrim(a22xxxx[Len(a22xxxx)][2]) == Alltrim(SFF->FF_SERIENF)
									l1bxxxx:=.T.
								Else
									SFF->(DbSkip())
								EndIf
							EndDO
						EndIf
						If l1bxxxx
							If SA2->(FieldPos("A2_IVRVCOB")) > 0 .And. SA2->(FieldPos("A2_IVPCCOB")) > 0
								n2txxxxx:=SFF->FF_ALIQ/100

								If	l28xxxx .or. l2rxxxxx
									n2txxxxx:= 1
								EndIf
								If l2pxxxxx
									If l28xxxx .or. l2rxxxxx
										a22xxxx[Len(a22xxxx)][6] := (a22xxxx[Len(a22xxxx)][4])
									Else
										//a22xxxx[Len(a22xxxx)][6] := (a22xxxx[Len(a22xxxx)][4]) *(SA2->A2_PORIVA/100)
										//----------------------------------------------------------------------------
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Cálculo del % de Exención del IVA									   ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										///Se verifica si la fecha de generación de la OP sea >= A2_IVPDCOB Y <= A2_IVPCCOB
										IF (SA2->A2_IVPCCOB <= ddatabase .and. SA2->A2_IVPCCOB >= ddatabase)
											// Se descuenta el porcentaje de A2_PORIVA
											a22xxxx[Len(a22xxxx)][6] := a22xxxx[Len(a22xxxx)][6]//a22xxxx[Len(a22xxxx)][4]- a22xxxx[Len(a22xxxx)][6]
										Else
											// Se realiza el cálculo normal
											a22xxxx[Len(a22xxxx)][6] := a22xxxx[Len(a22xxxx)][4]
										End IF

									EndIf
								ElseIf Dtos(SA2->A2_IVRVCOB) < Dtos(dDataBase)
									MsgAlert(OemToAnsi(STR0146)+SA2->A2_COD+OemToAnsi(STR0147)) //	"Ha vencido el perido de observacion del proveedor  "+SA2->A2_COD+". Ingrese una fecha valida para el proveedor en el archivo de proveedores."
									//Zera o array das retencoes de IVA...
									a22xxxx := {}
									//Sai do loop...
									Exit
								Else
									//a22xxxx[Len(a22xxxx)][6] := a22xxxx[Len(a22xxxx)][4]
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Cálculo del % de Exención del IVA									    ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									///Se verifica si la fecha de generación de la OP sea >= A2_IVPDCOB Y <= A2_IVPCCOB
									IF SA2->(FieldPos("A2_IVPDCOB")) > 0 .and. (SA2-> A2_IVPDCOB <= ddatabase .and. SA2->A2_IVPCCOB >= ddatabase)
										// Se descuenta el porcentaje de A2_PORIVA
										a22xxxx[Len(a22xxxx)][6] := a22xxxx[Len(a22xxxx)][6]//a22xxxx[Len(a22xxxx)][4]- a22xxxx[Len(a22xxxx)][6]
									Else
										// Se realiza el cálculo normal
										a22xxxx[Len(a22xxxx)][6] := a22xxxx[Len(a22xxxx)][4]
									End IF
								EndIf
							Else
								n2txxxxx:=SFF->FF_ALIQ/100

								If  l28xxxx .or. l2rxxxxx
									n2txxxxx:= 1
								EndIf
								If l2pxxxxx
									If l28xxxx .or. l2rxxxxx
										a22xxxx[Len(a22xxxx)][6] := (a22xxxx[Len(a22xxxx)][4])
									Else
										a22xxxx[Len(a22xxxx)][6] := (a22xxxx[Len(a22xxxx)][4]) *IIf(cPaisLoc=="PAR",n2txxxxx,(SA2->A2_PORIVA/100)   )
									EndIf

								Else
									If cPaisLoc $ "PAR"
										a22xxxx[Len(a22xxxx)][6] := (a22xxxx[Len(a22xxxx)][4])
									Else
										a22xxxx[Len(a22xxxx)][6] := (a22xxxx[Len(a22xxxx)][4]*(n2txxxxx))*(Iif(Alltrim(SF1->F1_SERIE)=="M",100,SA2->A2_PORIVA)/100)
									EndIf
								EndIf
							EndIf

							n25xxxx += a22xxxx[Len(a22xxxx)][6]
						ELSE
							DEFINE MSDIALOG oRxxx FROM 65,0 To 218,366 Title OemToAnsi(STR0074) Pixel //"Inconsistencia"
							@ 2,3 To 51,180 Pixel of oRxxx
							//"La actividad ", " de IVA no esta registrada en la Tabla SFF"
							//"por lo tanto no se generara retenci¢n de IVA. Si desea Continuar con la "
							//"Orden de Pago acepte, sino cancele. "
							@ 10,004 SAY OemToAnsi(STR0050)+ Alltrim(a21xxxx[n14xxx][1]) +OemToAnsi(STR0051) PIXEL Of oRxxx
							@ 23,004 SAY OemToAnsi(STR0052)	PIXEL Of oRxxx
							@ 36,004 SAY OemToAnsi(STR0053) 	PIXEL	Of oRxxx
							DEFINE SBUTTON FROM 57,064  Type 1 Action (lRetOk	:=	.T.,oRxxx:End())    Pixel ENABLE Of oRxxx
							DEFINE SBUTTON FROM 57,104  Type 2 Action (lRetOk	:=	.F.,oRxxx:End())  Pixel ENABLE Of oRxxx
							Activate Dialog oRxxx CENTERED
							a22xxxx[Len(a22xxxx)][6] := 0
						Endif
					Else
						n25xxxx += a22xxxx[Len(a22xxxx)][6]
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Generar Titulo de Impuesto no Contas a Pagar.                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If  l2pxxxxx
						a22xxxx[Len(a22xxxx)][7] := nYxxxx
					Else
						a22xxxx[Len(a22xxxx)][7] := SE2->E2_VALOR
					EndIf
					a22xxxx[Len(a22xxxx)][8] := SE2->E2_EMISSAO
				Next
				//Levanta quanto ja foi retido para a factura corrente, para em seguida
				//abater do total calculado para retencao.
				SFE->(dbSetOrder(4))
				If SFE->(dbSeek(xFilial("SFE")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_DOC+SF1->F1_SERIE+"I"))
					c2jxxxxxx := xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE
					While !SFE->(Eof()) .And. c2jxxxxxx == SFE->FE_FILIAL+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE
						If SFE->FE_TIPO =="I" .and. SFE->FE_RETENC > 0 .and. EMPTY(SFE->FE_DTESTOR)
							n2sxxxxxxx += SFE->FE_RETENC
						EndIf
						SFE->(dbSkip())
					End

					//Proporcionaliza o que ja foi retido e abate da retencao que
					//foi calculada.
					If cPaisLoc<>"PAR"
						For n14xxx:= 1 To Len(a22xxxx)
							a22xxxx[n14xxx][6] -= (n2sxxxxxxx * (a22xxxx[n14xxx][6] / n25xxxx))
						Next n14xxx
					EndIf
				Else
					If nYxxxx <= n25xxxx .And. !l2axxxx
						//Proporcionaliza o que ja foi retido e abate da retencao que
						//foi calculada.
						If cPaisLoc<>"PAR"
							For n14xxx:= 1 To Len(a22xxxx)
								a22xxxx[n14xxx][6] := (nYxxxx * (a22xxxx[n14xxx][6] / n25xxxx))
							Next n14xxx
						EndIf
					EndIf
				EndIf

				//Verifica se o valor de retencao calculado supera o valor
				//minimo a ser retido, caso seja inferior nao eh realizada
				//a retencao.
				If !l2sxxxxx
					If Alltrim(SF1->F1_SERIE) == "M"
						n2vxxxxx := 0
						n25xxxx := 0
						aEval(a22xxxx,{|x| n25xxxx += (x[4] * x[5]/100), n2vxxxxx +=x[3]})
						If SA2->(FieldPos("A2_IVRVCOB")) > 0
							If  ((n2vxxxxx < SFF->FF_IMPORTE) .Or. (n25xxxx < SFF->FF_VALMIN)) .And. Empty(SA2->A2_IVRVCOB)
								aEval(a22xxxx,{|x| x[6] := 0})
							EndIf
						Else
							If  (n2vxxxxx < SFF->FF_IMPORTE) .Or. (n25xxxx < SFF->FF_VALMIN)
								aEval(a22xxxx,{|x| x[6] := 0})
							EndIf
						Endif
					Else
						n25xxxx := 0
						aEval(a22xxxx,{|x| n25xxxx += x[6]})
						If SA2->(FieldPos("A2_IVRVCOB")) > 0
							For n14xxx:= 1 To Len(a22xxxx)
								If !Len(a21xxxx[n14xxx])<5 .and. ValType(a21xxxx[n14xxx][5])=="N"
									If  (IIF(cpaisloc=="PAR",nTotBasIV,n25xxxx)) < a21xxxx[n14xxx][5] .And. Empty(SA2->A2_IVRVCOB)
										a22xxxx[n14xxx][6] -= a21xxxx[n14xxx][2]
									EndIf
								Else
									If  n25xxxx < SFF->FF_IMPORTE .And. Empty(SA2->A2_IVRVCOB)
										aEval(a22xxxx,{|x| x[6] := x[6]- a21xxxx[n14xxx][2]})
									EndIf
								EndIf
							Next n14xxx
						Else
							If  n25xxxx < SFF->FF_IMPORTE .and. cPaisLoc == "ARG"
								aEval(a22xxxx,{|x| x[6] := 0})
							EndIf
							If  n25xxxx <= SFF->FF_IMPORTE .and. cPaisLoc == "PAR"
								aEval(a22xxxx,{|x| x[6] := 0})
								aEval(a22xxxx,{|x| x[4] := 0})
							EndIf
						Endif
					EndIf
				EndIf
			EndIf
		Elseif lBxxxx

			SFF->(DbSetOrder(5))
			SFF->(DbSeek(xFilial("SFF")+"IVR"+c0x)) //c4txxxxxx pegar do TES (CFO)
			If SFF->(FOUND())
				While !SFF->(Eof()) .And. xFilial("SFF")+"IVR"+c0x == SFF->(FF_FILIAL+FF_IMPOSTO+FF_CFO_C)
					If !Empty(c2nxxxxx) .And. PadR(c2nxxxxx,Len(SFF->FF_SERIENF)) != SFF->FF_SERIENF
						SFF->(dbSkip())
						Loop
					EndIf
					n2txxxxx:=SFF->FF_ALIQ/100
					AAdd(a22xxxx,array(10))
					a22xxxx[Len(a22xxxx)][1] := ""         		//FE_NFISCAL
					a22xxxx[Len(a22xxxx)][2] := ""       		//FE_SERIE
					a22xxxx[Len(a22xxxx)][3] := Round(xMoeda((nYxxxx * nWxxxx),n1axxxxxx,1,,5,a19xxxxxx[Max(n1axxxxxx,1)][2]),MsDecimais(1))	//FE_VALBASE
					a22xxxx[Len(a22xxxx)][4] := 0	//FE_VALIMP
					a22xxxx[Len(a22xxxx)][5] := SA2->A2_PORIVA   		//FE_PORCRET
					a22xxxx[Len(a22xxxx)][6] := (a22xxxx[Len(a22xxxx)][3]) *(Iif(l28xxxx .or. l2rxxxxx ,1, SA2->A2_PORIVA/100))
					a22xxxx[Len(a22xxxx)][9] := c0x // Gravar CFOP da operação
					a22xxxx[Len(a22xxxx)][10] := n2txxxxx
					If SA2->(FieldPos("A2_IVRVCOB")) > 0 .And. SA2->(FieldPos("A2_IVPCCOB")) > 0
						If SA2->A2_PORIVA < 100.00 .And. (Empty(SA2->A2_IVPCCOB) .Or. Dtos(SA2->A2_IVPCCOB) < Dtos(dDataBase))
							MsgAlert(OemToAnsi(STR0155)+SA2->A2_COD+OemToAnsi(STR0147)) //"La fecha de validad para la reducción del porcentaje de la retención del IVA del proveedor ya se ha vencido. ". Ingrese una fecha valida para el proveedor en el archivo de proveedores."
							//Zera o array das retencoes de IVA...
							a22xxxx := {}
							//Sai do loop...
						EndIf

						If	l28xxxx .or. l2rxxxxx
							n2txxxxx:= 1
						EndIf

						If l28xxxx .or. l2rxxxxx
							n2cxxxx:=(a22xxxx[Len(a22xxxx)][3])*n2txxxxx
						Else
							n2cxxxx:= ((a22xxxx[Len(a22xxxx)][3]) *(SA2->A2_PORIVA/100))*n2txxxxx
						EndIf

					Else
						n2txxxxx:=SFF->FF_ALIQ/100

						If  l28xxxx .or. l2rxxxxx
							n2txxxxx:= 1
						EndIf
						If l28xxxx .or. l2rxxxxx
							n2cxxxx:= (a22xxxx[Len(a22xxxx)][3])*n2txxxxx
						Else
							n2cxxxx:= ((a22xxxx[Len(a22xxxx)][3]) *(SA2->A2_PORIVA/100))*n2txxxxx
						EndIf
					EndIf

					a10xx:=GetArea()
					DbSelectArea("SFE")
					SFE->(dbSetOrder(4))
					If SFE->(dbSeek(xFilial("SFE")+c2mxxxxx+cKxxx))
						c2jxxxxxx := xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA
						While !SFE->(Eof()) .And. c2jxxxxxx == SFE->FE_FILIAL+SFE->FE_FORNECE+SFE->FE_LOJA
							If SFE->FE_TIPO =="I" .And. !Empty(cQxxxx) .And. SFE->FE_NUMOPER == cQxxxx
								n2mxxxxxx += SFE->FE_RETENC
							EndIf
							SFE->(dbSkip())
						End
					EndIf

					RestArea(a10xx)

					a22xxxx[Len(a22xxxx)][6]:=Iif(n2mxxxxxx>0,((n2mxxxxxx-n2cxxxx)*-1),n2cxxxx)

					//Verifica se o valor a ser retido é maior que o valor do PA
					If (IIF(cpaisloc=="PAR",nTotBasIV,n25xxxx) )< a22xxxx[Len(a22xxxx)][6]
						a22xxxx[Len(a22xxxx)][6]:= n13xxx
					EndIF

					//Verifica se o valor de retencao calculado supera o valor
					//minimo a ser retido, caso seja inferior nao eh realizada
					//a retencao.
					n25xxxx := 0
					aEval(a22xxxx,{|x| n25xxxx += x[6]})
					If SA2->(FieldPos("A2_IVRVCOB")) > 0
						If  (IIF(cpaisloc=="PAR",nTotBasIV,n25xxxx) )< SFF->FF_IMPORTE .And. Empty(SA2->A2_IVRVCOB)
							aEval(a22xxxx,{|x| x[6] := 0})
						EndIf
					Else
						If  (IIF(cpaisloc=="PAR",nTotBasIV,n25xxxx) )< SFF->FF_IMPORTE
							aEval(a22xxxx,{|x| x[6] := 0})
						EndIf
					Endif
					If !Empty(c2nxxxxx)
						SFF->(dbSkip())
					Else
						Exit
					EndIf
				EndDo
			EndIf
		EndIF

	EndIf
EndIf
RestArea(a10xx)

Return a22xxxx

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° C0xxxxxxx  ° Autor ° Jose Lucas          ° Data ° 25.06.98 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes sobre IB Ingressos Brutos.      °°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° PAGO011                                                    °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/
 Static Function C0xxxxxxx(cAxxxxx,nWxxxx,nYxxxx,c0x,cDxxx,l1x,n27xxxxx,a2hxxxxxx)
Local n2vxxxxxxx,n2lxxxx,n32xxxxx,cUxxx,nJ,n17xxx,c2mxxxx
Local n2nxxxx,n2oxxxx
Local a2pxxxx  := {}
Local n18xxx   := 1
Local a19xxx   := {}
Local a1axxx     := {}
Local a2wxxxxxxx := {}
Local c33xxxxx   := ""
Local c7xxxx     := ""
Local nVxxx      := 0
Local n2qxxxxxx  := 0
Local nMxx       := 0
Local nI, nA	 := 0
Local l2qxxxx	 := .T.
Local n2sxxxxxxx:=0
Local n2yxxxxxxx:=0
Local n2zxxxxxxx:=0
Local n34xxxxx:=0
Local n30xxxxxxx:=0
Local n2rxxxxxx:=0
Local n2sxxxxxx:=0
Local l2txxxxxx:=.F.
Local n2vxxxxx:=0
Local a2rxxxx := {}
Local n2sxxxx := 0
Local a4x := {}
Local n1bxxx	:= 0
Local n2txxxx	:= 0
Local n35xxxxx	:= 0
Local n2uxxxx	:= 0
Local nWxxx		:= 0
Local l36xxxxx 	:= .F.
Local a37xxxxx 	:= {}
Local cYxxx		:= ""
Local l1uxxxx	:= Iif(GetMV("MV_PROPIB",.F.,1)==2,.T.,.F.)
Local aNxx		:= {}
Local lOxx := .F.
Local l2vxxxx:= .F.
//
Local c3xxxx 		:= ""
Local c38xxxxx	:= ""
Local n39xxxxx 	:= 0
Local n3axxxxx	:= 0
Local n3bxxxxx	:= 0
Local n3cxxxxx	:= 0
Local n3dxxxxx  := 0 //Alicuota Ret
Local n3exxxxx  := 0 //Alicuota adicional
Local n2wxxxx 	:= 0
Local cZxxx		:= 0
//
DEFAULT nWxxxx	:=	1
DEFAULT n27xxxxx :=1
DEFAULT a2hxxxxxx := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obter Impostos somente qdo a Empresa Usuario for Agente de Reten‡„o.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
l1ixxxxxx := .F.
a10xx:=GetArea()
If !Empty(GetMV("MV_AGIIBB",,"CF|BA|SF|SE|TU|SA|JU|SL|MI|FO|ME|ER|SJ|LR|CO|CB|CA|NE|LP|TF|CH|RN|CR")) .And. nWxxxx > 0
	SA2->( dbSetOrder(1) )
	If !l1x
		If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SA2")
			SA2->( DbSeek(SE2->E2_MSFIL+SE2->E2_FORNECE+SE2->E2_LOJA) )
		Else
			SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )
		Endif
	Else
		SA2->( dbSeek(xFilial("SA2")+c2mxxxxx+cKxxx) )
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Generar las Retenci¢n de Ingresos Brutos                       ³
	//³ Reter Ingressos Brutos somente se valor total da Orden de Pago ³
	//³ for igual ou maior que $400,00.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If SA2->(FieldPos("A2_DTICALB")) > 0 .And. SA2->(FieldPos("A2_DTFCALB")) > 0 ;
	   .And. !Empty(SA2->A2_DTICALB) .And. !Empty(SA2->A2_DTFCALB)
	    If  ( Dtos(dDataBase)>= Dtos(SA2->A2_DTICALB) ) .And. ( Dtos(Ddatabase) <= Dtos(SA2->A2_DTFCALB) )
	   		l2qxxxx:=.F.
	    EndIf
	EndIf

	If ExistBlock("F0851IMP")
		l2qxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"IB"})
	EndIf

	If l2qxxxx .And. SA2->A2_RETIB == "S"
    	If lBxxxx .and. l1x
    		n18xxx := n1axxxxxx
			n17xxx := Ascan(a2pxxxx,{|X| X[1]==c0x .And. X[2]==cDxxx})

			//Por Entrega
			If a2hxxxxxx[2] == "1" .And. a2hxxxxxx[3] == "1" .And. a2hxxxxxx[1] == cDxxx
				c33xxxxx := cDxxx
			//Por Pago
			ElseIf a2hxxxxxx[2] == "1" .And. a2hxxxxxx[3] == "2"
				SX5->(DbSeek(xFilial()+"74"))
				cSucur := IIf( l11xxxxxx, FWGETCODFILIAL, SM0->M0_CODFIL )

				n2oxxxx := SM0->(RecNo())
				c2mxxxx := SM0->(M0_CODIGO)

				SM0->(DbSeek(c2mxxxx+cSucur))
				If SM0->(FOUND()) .And. a2hxxxxxx[1] == SM0->M0_ESTENT
					c33xxxxx := SM0->M0_ESTENT
				EndIf
			//Por Inscrição
			ElseIf a2hxxxxxx[2] == "1" .And. a2hxxxxxx[3] == "3"
				c33xxxxx := a2hxxxxxx[1]
			Endif

			If Empty(c33xxxxx) .And. l1x .AND. !a2hxxxxxx[2] == "2"
				c33xxxxx := cDxxx
			EndIf

			If a2hxxxxxx[1] != cDxxx .And. l1x
				c33xxxxx := ""
			EndIf

			AAdd(a2pxxxx,{c33xxxxx,c0x,nYxxxx,a2hxxxxxx[4]})
		Else

			dbSelectArea("SF1")
			SF1->(dbSetOrder(1))
			If lExxxx
				SF1->(dbSeek(SE2->E2_MSFIL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA))
			Else
				dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
			EndIf
			If SF1->(Found())
				c7xxxx := SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
				If cPaisLoc<>"ARG"
					n2lxxxx := 1
				else
					n2lxxxx     := SF1->F1_VALMERC / SF1->F1_VALBRUT
				EndIf

				n2vxxxxxxx  := Iif(a2hxxxxxx[4] == "M" .And. !l1uxxxx,1,( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) / Round(xMoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) ) )
				n32xxxxx    := ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) * n2lxxxx )
			   	n18xxx   := Max(n18xxx,SF1->F1_MOEDA)

				SD1->(DbSetOrder(1))
				If lExxxx
					SD1->(DbSeek(SF1->F1_MSFIL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
				Else
					SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
				EndIf
				If SD1->(Found())
					n2wxxxx := 0
					Do While IIf(lExxxx,SD1->D1_MSFIL,xFilial("SD1"))==SD1->D1_FILIAL .And. SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == c7xxxx
						If AllTrim(SD1->D1_ESPECIE) <> Alltrim(SF1->F1_ESPECIE)
							SD1->(DbSkip())
							Loop
						Endif

						c33xxxxx := ""

						//Por Entrega
						If a2hxxxxxx[2] == "1" .And. a2hxxxxxx[3] == "1"
							If SD1->(FieldPos("D1_PROVENT")) >0 .And. !Empty(SD1->D1_PROVENT) .And. a2hxxxxxx[1] == SD1->D1_PROVENT
								c33xxxxx := SD1->D1_PROVENT
							ElseIf  SF1->(FieldPos("F1_PROVENT")) >0 .And.  !Empty(SF1->F1_PROVENT) .And. a2hxxxxxx[1] == SF1->F1_PROVENT .And. Empty(SD1->D1_PROVENT)
								c33xxxxx := SF1->F1_PROVENT
							Endif
						//Por Pago
						ElseIf a2hxxxxxx[2] == "1" .And. a2hxxxxxx[3] == "2"
							SX5->(DbSeek(xFilial()+"74"))
							cSucur := IIf( l11xxxxxx, FWGETCODFILIAL, SM0->M0_CODFIL )
							While !SX5->(EOF())  .And. SX5->X5_TABELA=="74"
								If SD1->D1_LOCAL  $ SX5->(X5DESCRI())
									cSucur := SUBS(SX5->X5_CHAVE,3,2)
									Exit
								Endif
								SX5->(DbSkip())
							EndDo

							c2mxxxx := SM0->(M0_CODIGO)

							SM0->(DbSeek(c2mxxxx+cSucur))
							If SM0->(FOUND()) .And. a2hxxxxxx[1] == SM0->M0_ESTENT
								c33xxxxx := SM0->M0_ESTENT
							EndIf
						//Por Inscrição
						ElseIf a2hxxxxxx[2] == "1" .And. a2hxxxxxx[3] == "3"
							c33xxxxx := a2hxxxxxx[1]
						Endif

						//homologado pelo depto. de localizacoes...
						If c33xxxxx $ GetMv("MV_AGIIBB") .And. !(c33xxxxx$"CF|BA|SJ|TU|SF|SE|SA|JU|SL|MI|FO|ME|ER|SJ|LR|CO|CB|CA|NE|LP|TF|CH|RN|CR")
							If aScan(a2wxxxxxxx,c33xxxxx) == 0
								MsgInfo(STR0159+c33xxxxx+STR0160) //"Para la provincia o ciudad de "#" es necesario que el departamento de ubicaciones de Microsiga desarrolle la rutina de calculo. Por favor entre en contacto, con el administrador del sistema."
								AAdd(a2wxxxxxxx,c33xxxxx)
							EndIf

							SD1->(DbSkip())
							Loop
						EndIf
						If !(c33xxxxx $ GetMv("MV_AGIIBB"))
							SD1->(DbSkip())
							Loop
						EndIf

						n2qxxxxxx := (SD1->D1_TOTAL+SD1->D1_BAIVAGA+SD1->D1_BAIVAFR)
			            nMxxx:=(n2qxxxxxx/SF1->F1_Valmerc)
			            n2qxxxxxx:=n2qxxxxxx-(SF1->F1_DESCONT*nMxxx)
						//Verifica as caracteristicas do TES para verificar se houve
						//a incidencia de Percepcao de IIBB...
						a2rxxxx := TesImpInf(SD1->D1_TES)
						a10xx:=GetArea()
						aReaSFF:=SFF->(GetArea())
						SFF->(dbSetOrder(5)) //FF_FILIAL+FF_IMPOSTO+FF_CFO_C+FF_ZONFIS
						SFF->(dbSeek(xFilial("SFF")+"IBR" +SD1->D1_CF+c33xxxxx))
				  		l2txxxxxx:=.F.
				  		n2vxxxxx:=0
						If SFF->(Found())
						    l2txxxxxx:=.F.
							a3gxxxxx:=GetArea()
							If SFF->(FieldPos("FF_INCIMP")) > 0
								For nI := 1 To Len(a2rxxxx)
									If(Trim(a2rxxxx[nI][01])$ SFF->FF_INCIMP)
										l2txxxxxx:=.T.
									 	n2vxxxxx+=SD1->(FieldGet(FieldPos(a2rxxxx[nI][02])))
									Endif
			      				Next
			        	 	EndIf
							If (SFF->FF_IMPORTE == 0 .or. Empty(SFF->FF_IMPORTE)) .and. (CCO->(FieldPos("CCO_IMMINR")) > 0 .and. CCO->(FieldPos("CCO_TPMINR")) > 0)
								nVxxx  := SFF->FF_ALIQ
								cUxxx  := SFF->FF_ZONFIS
								CCO->(dbSetOrder(1))	//CCO_FILIAL+CCO_CODPRO
								If CCO->(dbSeek(xFilial("CCO") + c33xxxxx))
									If CCO->CCO_IMMINR <> 0
										n2wxxxx := IIF(!Empty(CCO->CCO_TPMINR),Val(CCO->CCO_TPMINR),0)
										n2zxxxxxxx := CCO->CCO_IMMINR
									Endif
								Endif
							Else
								n2wxxxx = 0
							Endif
							RestArea(a3gxxxxx)
						EndIf

						RestArea(a10xx)
						SFF->(RestArea(aReaSFF))

						If !l2txxxxxx
							For nI:=1 to Len(a2rxxxx)
								If "IB"$Trim(a2rxxxx[nI][01]) .And. Trim(a2rxxxx[nI][01])<>"IBR"
									If !Empty(SD1->(FieldGet(FieldPos(a2rxxxx[nI][10]))))
										nMxx := aScan(a1axxx,{|x| x[1]==c33xxxxx .And.	x[2]==SD1->D1_CF .And. x[3]==a2rxxxx[nI][01]})
										If (nMxx) == 0
											AAdd(a1axxx,{c33xxxxx,SD1->D1_CF,a2rxxxx[nI][01],a2rxxxx[nI][09]})
										Else
											If a2rxxxx[nI][09] > a1axxx[nMxx][04]
												a1axxx[nMxx][04] := a2rxxxx[nI][09]
											EndIf
										EndIf
									EndIf
								EndIf

							Next nI
						EndIf

						n17xxx := Ascan(a2pxxxx,{|X| X[1]==c33xxxxx .And. X[2]=SD1->D1_CF})

						If n17xxx == 0
							AAdd(a2pxxxx,{c33xxxxx,SD1->D1_CF,((n2qxxxxxx+n2vxxxxx )* n2vxxxxxxx),a2hxxxxxx[4]})
						Else
							a2pxxxx[n17xxx][3] := a2pxxxx[n17xxx][3]+((n2qxxxxxx+n2vxxxxx )* n2vxxxxxxx)
						Endif
						n2qxxxxxx := 0
						SD1->(DbSkip())
					Enddo
				Else
					n17xxx := Ascan(a2pxxxx,{|X| X[1]==c33xxxxx .And. X[2]==SD1->D1_CF})
					AAdd(a2pxxxx,{c33xxxxx,SD1->D1_CF,n32xxxxx,a2hxxxxxx[4]})
				Endif
			Else
				n17xxx := Ascan(a2pxxxx,{|X| X[1]==c33xxxxx .And. X[2]==SD1->D1_CF})
				AAdd(a2pxxxx,{c33xxxxx,SD1->D1_CF,nYxxxx/1.21,a2hxxxxxx[4]})
			Endif
		EndIf
		For nJ := 1 To Len(a2pxxxx)
			//Converter a base para moeda 1
			a2pxxxx[nJ][3] := Round(xMoeda(a2pxxxx[nJ][3],n18xxx,1,,5,a19xxxxxx[n18xxx][2]),MsDecimais(1))

			cUxxx := IIF(n2wxxxx == 0,"",cUxxx)
			SFF->(dbSetOrder(10))
			SFF->(dbSeek(xFilial()+"IBR"+a2pxxxx[nJ][2]+a2pxxxx[nJ][1]+a2pxxxx[nJ][4]))

			If SFF->FF_IMPORTE > 0 .And. !lFxxxx
				lFxxxx := .T.
			EndIf

			//Verificar si tiene retencion adicional
			If  SFF->(Found()) .And. SFF->(FieldPos("FF_CFORA")) > 0
				n3dxxxxx  := SFF->FF_ALIQ
				l1ixxxxxx :=OBxxxxxx("IBR",SFF->FF_CFO_C,SFF->FF_ZONFIS,SFF->FF_TIPO,SFF->FF_CFORA,@n3exxxxx) //Obtener registro adicional
			Endif

			If a2pxxxx[nJ][4] <> "M" .Or. (a2pxxxx[nJ][4] == "M" .And. a2pxxxx[nJ][1] <> "CF")
				If SFF->(Found())
					cUxxx := SFF->FF_ZONFIS //a2pxxxx[nJ][1]
					nVxxx := SFF->FF_ALIQ
					n2zxxxxxxx:= IIF(n2wxxxx == 0,SFF->FF_IMPORTE,n2zxxxxxxx)
				Else
					SFF->(dbSetOrder(11))
					If a2pxxxx[nJ][1] == "CF" .And. a2pxxxx[nJ][4] == "I"
						If SFF->(dbSeek(xFilial()+"IBR"+a2pxxxx[nJ][1]+a2pxxxx[nJ][4]+Replicate("*",TamSX3("FF_CFO_C")[1]) ))
							cUxxx := a2pxxxx[nJ][1]
							nVxxx := SFF->FF_ALIQ
							n2zxxxxxxx:= IIF(n2wxxxx == 0,SFF->FF_IMPORTE,n2zxxxxxxx)
						EndIf
					Else
						If SFF->(dbSeek(xFilial()+"IBR"+a2pxxxx[nJ][1]+Replicate("*",TamSx3("FF_TIPO")[1])+Replicate("*",TamSX3("FF_CFO_C")[1]) ))
							cUxxx := a2pxxxx[nJ][1]
							nVxxx := SFF->FF_ALIQ
							n2zxxxxxxx:= IIF(n2wxxxx == 0,SFF->FF_IMPORTE,n2zxxxxxxx)
						EndIf
					EndIf
				EndIf
			Elseif a2pxxxx[nJ][1] =="CF" .And. a2pxxxx[nJ][4] == "M"

				If SFF->FF_TIPO == 'M'

					cYxxx := SFF->FF_ITEM
					cUxxx := SFF->FF_ZONFIS
					nVxxx := SFF->FF_ALIQ
					n2zxxxxxxx:=  IIF(n2wxxxx == 0,SFF->FF_IMPORTE,n2zxxxxxxx)

					n2uxxxx  	:= Iif(SFF->(FieldPos("FF_LIMITE"))>0,SFF->FF_LIMITE,0)
					n35xxxxx 	:= Iif(SFF->(FieldPos("FF_MINUNIT"))>0,SFF->FF_MINUNIT,0)

					a37xxxxx := SFF->(GetArea())

					SFF->(dbSetOrder(11))
					SFF->(dbSeek(xFilial()+"IBR"+a2pxxxx[nJ][1]))

					//Array contendo todos os CFOs com a mesma classificação
					While SFF->(!Eof()) .And. SFF->FF_IMPOSTO == "IBR"
						If SFF->FF_TIPO == 'M' .And. SFF->FF_ITEM == cYxxx .And. SFF->FF_ZONFIS == cUxxx
							If aScan(a4x,{|x| x[1] == SFF->FF_CFO_C}) == 0
								aAdd(a4x,{SFF->FF_CFO_C,SFF->FF_CFO_V})
							Endif
						Endif
						SFF->(dbSkip())
					Enddo

			 		SFF->(RestArea(a37xxxxx))
					SFH->(DbSetOrder(1))
					SFH->(DbSeek(xFilial()+SA2->A2_COD+SA2->A2_LOJA+"IBR"+cUxxx))
					If SFH->(FOUND()) .And. (SFH->FH_ISENTO == "N" .And. AMxxxxxxxxx())
				 		l36xxxxx:= .T.
					Else
						//Verifica se deve calcular IB
						l36xxxxx := FQxxxxxxxxxx(cYxxx,a4x,SF1->F1_FORNECE,n2uxxxx,SF1->F1_DOC,SF1->F1_SERIE,n35xxxxx,"IB",,1,Iif(lExxxx,SF1->F1_MSFIL,""))
					EndIf

				Endif
  			Endif
  			If a2pxxxx[nJ][1] $ "CR|ME|"
				SFE->(dbSetOrder(4))
				n2sxxxxxxx:=0
				n2yxxxxxxx:=0
				If SFE->(dbSeek(xFilial("SFE")+SF1->F1_FORNECE+SF1->F1_LOJA))
					c2jxxxxxx := SFE->FE_FILIAL+SFE->FE_FORNECE+SFE->FE_LOJA
					While !SFE->(Eof()) .And. c2jxxxxxx == xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA
						If Month(SFE->FE_EMISSAO) != Month(dDataBase) .Or.YEAR(SFE->FE_EMISSAO)!=Year(dDataBase) .Or.;
							!(SFE->FE_TIPO $"B")
							SFE->(dbSkip())
							Loop
						EndIf
						n2sxxxxxxx += SFE->FE_RETENC
						n2yxxxxxxx += SFE->FE_VALBASE
						SFE->(dbSkip())
					End
				EndIf
			 n30xxxxxxx:= (n2yxxxxxxx + (a2pxxxx[nJ][3]*n27xxxxx))*nWxxxx
			EndIf

			n1bxxx := 0
			n2txxxx := 0

			If IIF(n2wxxxx = 0,!Empty(cUxxx),.T.) .And. (a2pxxxx[nJ][4] <> "M" .Or. (a2pxxxx[nJ][4] == "M" .And. l36xxxxx) .Or. (a2pxxxx[nJ][4] == "M" .And. a2pxxxx[nJ][1] <> "CF"))
				//****************************************************
				// SE obtienen los registros de la SFH para el proveedor
				c38xxxxx := criatrab(nil,.F.)
				c3xxxx := "SELECT * "
				c3xxxx += "FROM " + RetSqlName("SFH")+ " SFH "
				c3xxxx += "WHERE FH_FORNECE='" + SA2->A2_COD + "' AND "
				c3xxxx += "FH_LOJA='"  + SA2->A2_LOJA + "' AND "
				c3xxxx += "FH_IMPOSTO='IBR' AND "
				c3xxxx += "FH_ZONFIS='" + cUxxx +"' AND "
				If !Empty(xFilial("SFH"))  .and. !Empty(xFilial("SA2"))
					c3xxxx += "FH_FILIAL='" +XFILIAL("SA2") + "' AND "
				ElseIf !Empty(xFilial("SFH")) .and. !Empty(xFilial("SE2"))
					c3xxxx += "FH_FILIAL='" +XFILIAL("SE2") + "' AND "
				Endif
				c3xxxx += "FH_FIMVIGE>='"+Dtos(dDataBase)+"' AND "
				c3xxxx += "FH_INIVIGE<='"+Dtos(dDataBase)+"' AND "
				c3xxxx += "D_E_L_E_T_<>'*'"
				c3xxxx += "ORDER BY FH_INIVIGE,FH_FIMVIGE"

				c3xxxx := ChangeQuery(c3xxxx)

				dbUseArea(.T.,"TOPCONN",TcGenQry(,,c3xxxx),c38xxxxx,.T.,.T.)
				TCSetField(c38xxxxx,"FH_INIVIGE","D")
 				TCSetField(c38xxxxx,"FH_FIMVIGE","D")

				Count to n39xxxxx

				If n39xxxxx > 0	// Se verifica que existan registros para el proveedor en SFH
					(c38xxxxx)->(dbGoTop())
					WHILE (c38xxxxx)->(!eof())   .And. ;
						(c38xxxxx)->FH_FORNECE==SA2->A2_COD .AND. (c38xxxxx)->FH_LOJA == SA2->A2_LOJA .And. (c38xxxxx)->FH_ZONFIS == cUxxx .And. !lOxx

						If !Empty((c38xxxxx)->FH_INIVIGE) .And. !Empty((c38xxxxx)->FH_FIMVIGE)
							IF(dDatabase >=(c38xxxxx)->FH_INIVIGE ) .AND. dDatabase <= (c38xxxxx)->FH_FIMVIGE
								n3bxxxxx := (c38xxxxx)->FH_COEFMUL
								n3axxxxx := (c38xxxxx)->FH_ALIQ
								l2vxxxx  := IIF((c38xxxxx)->FH_ISENTO=="S",.T.,.F.)
								n3cxxxxx :=(100 - (c38xxxxx)->FH_PERCENT) /100	 // % de Exencion del Impuesto
								lOxx := .T.
							EndIF
						Else
							if Empty((c38xxxxx)->FH_INIVIGE) .and. Empty((c38xxxxx)->FH_FIMVIGE)
								n3bxxxxx := (c38xxxxx)->FH_COEFMUL
								n3axxxxx := (c38xxxxx)->FH_ALIQ
								l2vxxxx  := IIF((c38xxxxx)->FH_ISENTO=="S",.T.,.F.)
								n3cxxxxx :=(100 - (c38xxxxx)->FH_PERCENT) /100	 // % de Exencion del Impuesto
							Else
								If (dDatabase >= (c38xxxxx)->FH_INIVIGE .and. !Empty((c38xxxxx)->FH_INIVIGE)) .or. (dDatabase <= (c38xxxxx)->FH_FIMVIGE .and.  !Empty((c38xxxxx)->FH_FIMVIGE))
										n3axxxxx := (c38xxxxx)->FH_ALIQ
										l2vxxxx  := IIF((c38xxxxx)->FH_ISENTO=="S",.T.,.F.)
										n3cxxxxx :=(100 - (c38xxxxx)->FH_PERCENT) /100	 // % de Exencion del Impuesto
										n3bxxxxx := (c38xxxxx)->FH_COEFMUL
										lOxx := .T.
								EndIf
							EndIf
						Endif

						(c38xxxxx)->(dbskip())
					EndDo

					IF n3axxxxx <> 0
						lOxx := .T.
					EndIF

					If lOxx .and. !l2vxxxx .AND. n3axxxxx <> 0	// Si se encontró un registro y no es excento, se toma el valor de alíquota.
						nVxxx := n3axxxxx
					EndIf
					//Aplica % de Reducao para Convenio Multilateral...
						n1bxxx := a2pxxxx[nJ][3]
						n2txxxx := n3bxxxxx
						a2pxxxx[nJ][3] := a2pxxxx[nJ][3] *n3cxxxxx
						If n3bxxxxx <> 0
							a2pxxxx[nJ][3] := a2pxxxx[nJ][3] * (n3bxxxxx/100)
						EndIf
	  					n1bxxx -= a2pxxxx[nJ][3]


				End IF
				(c38xxxxx)->(dbCloseArea())

				//Verificar si es necesario desglosar la aliquiota
                If  l1ixxxxxx
                	nVxxx := n3exxxxx + n3dxxxxx
                Endif

				//****************************************************
				If !l2vxxxx
					If (SFF->FF_PRALQIB <> 0) .And. (Len(a1axxx) > 0)

						If aScan(a1axxx,{|x| X[1]==a2pxxxx[nJ][1] .And. X[2]==a2pxxxx[nJ][2] .And. x[4]<nVxxx}) > 0
							nVxxx := nVxxx * (SFF->FF_PRALQIB/100)
						EndIf
					EndIf

					n2sxxxxxx:=Round((((a2pxxxx[nJ][3]*n27xxxxx)*nWxxxx)*(nVxxx/100)),TamSX3("FE_VALIMP")[2])  //FE_VALIMP
				 	n34xxxxx := Round((n30xxxxxxx  * (nVxxx/100)) - n2sxxxxxxx,TamSX3("FE_VALIMP")[2])  //FE_VALIMP

					Aadd(a19xxx,Array(23))
					a19xxx[Len(a19xxx)][1] := SE2->E2_NUM                   //FE_NFISCAL
					a19xxx[Len(a19xxx)][2] := SE2->E2_PREFIXO               //FE_SERIE
					a19xxx[Len(a19xxx)][3] := (a2pxxxx[nJ][3]*n27xxxxx)*nWxxxx        //FE_VALBASE
					a19xxx[Len(a19xxx)][4] := nVxxx

					If a2pxxxx[nJ][1] $ "CR|ME|"
						a19xxx[Len(a19xxx)][5] := n34xxxxx
					Else
						a19xxx[Len(a19xxx)][5] := Round((a19xxx[Len(a19xxx)][3]*(nVxxx/100)),TamSX3("FE_VALIMP")[2])
					Endif

					a19xxx[Len(a19xxx)][6] := a19xxx[Len(a19xxx)][5]        //FE_RETENC
					a19xxx[Len(a19xxx)][7] := nYxxxx //SE2->E2_VALOR
					a19xxx[Len(a19xxx)][8] := SE2->E2_EMISSAO
					a19xxx[Len(a19xxx)][9] := cUxxx
					a19xxx[Len(a19xxx)][10]:= SE2->E2_MOEDA
					a19xxx[Len(a19xxx)][11]:= SFF->FF_CFO_C   //CFO - Compra
					a19xxx[Len(a19xxx)][12]:= SFF->FF_CFO_V   //CFO - Venda
					a19xxx[Len(a19xxx)][13]:= SE2->E2_TIPO
					a19xxx[Len(a19xxx)][14]:= SFF->FF_CONCEPT
					a19xxx[Len(a19xxx)][15]:= n1bxxx
					a19xxx[Len(a19xxx)][16]:= n2txxxx
					a19xxx[Len(a19xxx)][17]:= l1ixxxxxx
					a19xxx[Len(a19xxx)][18]:= Iif(l1ixxxxxx,SFF->FF_CFORA,"")
					a19xxx[Len(a19xxx)][19]:= n3dxxxxx
					a19xxx[Len(a19xxx)][20]:= n3exxxxx
					a19xxx[Len(a19xxx)][21]:= n2zxxxxxxx
					a19xxx[Len(a19xxx)][22]:= n2wxxxx // De donde se obtuvo el minimo
					a19xxx[Len(a19xxx)][23]:= Iif(a2pxxxx[nJ][1] $ "CR|ME|",n30xxxxxxx,0) // Caso Mendoza
				Endif
			Endif
		Next nJ
	EndIf
EndIf
RestArea(a10xx)
Return a19xxx

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° C1xxxxxxx  ° Autor ° Jose Lucas          ° Data ° 25.06.98 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes sobre Ganancias.                °°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° PAGO011                                                    °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/
Static Function C1xxxxxxx(cAxxxxx,nWxxxx,a1exxxx,c2mxxxxx,cKxxx)
Local n14xxx
Local c2uxxxxxx
Local n31xxxxxxx
Local nVxxx
Local n1bxxx
Local n34xxxxx
Local n2rxxxxxx
Local n30xxxxxxx
Local n32xxxxxxx
Local nMxx			:= 0
Local n33xxxxxxx	:= 0
Local a34xxxxxxx	:= {}
Local a1cxxx   := {}
Local a10xx		:=	GetArea()
Local c3fxxxxx  := ""
Local a3gxxxxx  :={}
Local a1gxxxxx	:= {}
Local l2vxxxxxx	:= .T.
Local n2wxxxxxx :=0
Local a3hxxxxx  := {}
Local a2yxxxx		:= {0,.F.,.F.}

DEFAULT nWxxxx		:= 1

For n14xxx:=1  to Len(a1exxxx)
	If a1exxxx[n14xxx][2] < 0
		aAdd(a3hxxxxx,-1)
	Else
		aAdd(a3hxxxxx,1)
	Endif
	If a1exxxx[n14xxx,1] == '02' .And. !Empty(a1exxxx[n14xxx,3])
		c2uxxxxxx := a1exxxx[n14xxx,3]
	Else
		c2uxxxxxx := a1exxxx[n14xxx,1]
	Endif
	nMxx := Ascan(a34xxxxxxx,{|conceito| conceito[1] == c2uxxxxxx})
	If nMxx == 0
		Aadd(a34xxxxxxx,{c2uxxxxxx,0})
		nMxx := Len(a34xxxxxxx)
	Endif
	a34xxxxxxx[nMxx,2] += a1exxxx[n14xxx][2]
Next n14xxx

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obter Impostos somente qdo a Empresa Usuario for Agente de Retençäo ³
//³ o el concepto sea =="07" donde siempre se debe retener,             ³
//³ y el total dos titulos for maior que 0.00                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For n14xxx:=1  to Len(a1exxxx)
	SA2->( dbSetOrder(1) )
	If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
		SA2->( dbSeek(a1exxxx[n14xxx][5]+a1exxxx[n14xxx][4]) )
	Else
		SA2->( dbSeek(xFilial("SA2")+a1exxxx[n14xxx][4]) )
	Endif
	If SA2->A2_AGREGAN   == "00"
		Loop
	Endif
	If SA2->(FieldPos("A2_DTIREDG")) > 0 .And. SA2->(FieldPos("A2_DTFREDG")) > 0 ;
	   .And. !Empty(SA2->A2_DTIREDG) .And. !Empty(SA2->A2_DTFREDG)
	    If  ( Dtos(dDataBase)< Dtos(SA2->A2_DTIREDG) ) .Or. ( Dtos(Ddatabase) > Dtos(SA2->A2_DTFREDG) )
	    	l2vxxxxxx:= .F.
	    EndIf
	EndIf

	If SA2->(FieldPos("A2_DTICALG")) > 0 .And. SA2->(FieldPos("A2_DTFCALG")) > 0 ;
	   .And. !Empty(SA2->A2_DTICALG) .And. !Empty(SA2->A2_DTFCALG)
	    If  ( Dtos(dDataBase)>= Dtos(SA2->A2_DTICALG) ) .And. ( Dtos(Ddatabase) <= Dtos(SA2->A2_DTFCALG) )
	   		Return(a1cxxx)
	    EndIf
	EndIf

	c2mxxxxx	:=	SA2->A2_COD
	cKxxx		:=	SA2->A2_LOJA

	nBasRetMes := 0.00
	n31xxxxxxx := 0.00
	c2uxxxxxx  := 	a1exxxx[n14xxx][1]
	cConcepto2 :=	a1exxxx[n14xxx][3]

	If !Empty(c2uxxxxxx).And.((subs(cAxxxxx,1,1) == "S").Or.c2uxxxxxx=="07");
		.And. a1exxxx[n14xxx][2] <> 0.00 ;
		.And. c2uxxxxxx <> '00'

		If ( c2uxxxxxx#"07".AND.(subs(cAxxxxx,1,1) # "S") )
			Return(a1cxxx)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Varrer arquivo de Retencoes para obter acumulados do mes como condomino ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SFE")
		dbSetOrder(5)
		dbSeek(xFilial("SFE")+c2mxxxxx+cKxxx)
		If Found()
			ProcRegua(RecCount())
			While !Eof() .And. FE_FILIAL  == xFilial("SFE");
				.And. FE_FORCOND == c2mxxxxx;
				.And. FE_LOJCOND == cKxxx

				IncProc()

				If Month(FE_EMISSAO) != Month(dDataBase) .Or.YEAR(FE_EMISSAO)!=Year(dDataBase) .Or.;
					FE_TIPO != "G" .Or. FE_CONCEPT != c2uxxxxxx
					dbSkip()
					Loop
				EndIf

				nBasRetMes := nBasRetMes + FE_VALBASE
				n31xxxxxxx := n31xxxxxxx + FE_RETENC
				dbSkip()
			Enddo
		EndIf
		dbSelectArea("SFE")
		dbSetOrder(3)
		dbSeek(xFilial("SFE")+c2mxxxxx+cKxxx)
		If Found()
			ProcRegua(RecCount())
			While !Eof() .And. FE_FILIAL  == xFilial("SFE");
				.And. FE_FORNECE == c2mxxxxx;
				.And. FE_LOJA    == cKxxx

				IncProc()

				If Month(FE_EMISSAO) != Month(dDataBase) .Or.YEAR(FE_EMISSAO)!=Year(dDataBase) .Or.;
					FE_TIPO != "G" .Or. FE_CONCEPT != c2uxxxxxx
					dbSkip()
					Loop
				EndIf

				nBasRetMes := nBasRetMes + FE_VALBASE
				n31xxxxxxx := n31xxxxxxx + FE_RETENC
				dbSkip()
			Enddo
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Obter Base Atual para c lculo da Ganƒncia.                 ³
		//³ Base Atual := ( Base Acumulada do mes + Total das NFs -    ³
		//³                 Minimo disponivel mensal )                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nVxxx      := 0.00
		n1bxxx     := 0.00
		n34xxxxx   := 0.00
		n2rxxxxxx  := 0.00

		n30xxxxxxx := ( nBasRetMes + a1exxxx[n14xxx][2]) * a3hxxxxx[n14xxx]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Buscar el Valor de Retencion Minima.                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If c2uxxxxxx == '02' .And. !Empty(cConcepto2)
			c3fxxxxx := cConcepto2+Space(TamSx3("FF_NUM")[1] - TamSx3("FF_ITEM")[1])
		Else
			c3fxxxxx := c2uxxxxxx+Space(TamSx3("FF_NUM")[1] - TamSx3("FF_ITEM")[1])
		Endif
		a3gxxxxx:=GetArea()
		a1gxxxxx:= SA2->(GetArea())
		dbSelectArea("SA2")
		dbSetOrder(1)

		If dbSeek(xFilial("SA2")+c2mxxxxx+cKxxx) .AND. SA2->A2_INSCGAN == "N"
			n32xxxxxxx :=0
		Else
			dbSelectArea("SFF")
			dbSetOrder(1)
			If dbSeek(xFilial("SFF")+c3fxxxxx+"12")
				n32xxxxxxx	:=	FF_IMPORTE
			Else
				// Caso ja tenha sido realizada manutencao no arquivo SFF, atraves da rotina MATA994.
				c3fxxxxx := Space(TamSx3("FF_NUM")[1])
				If dbSeek(xFilial("SFF")+c3fxxxxx+"12")
					n32xxxxxxx	:=	FF_IMPORTE
				Else
					// Mantem a compatibilidade com o legado, caso nao tenha sido realizada manutencao
					// no arquivo SFF, atraves da rotina MATA994.
					c3fxxxxx := StrZero(1,TamSx3("FF_NUM")[1])
					If dbSeek(xFilial("SFF")+c3fxxxxx+"12")
						n32xxxxxxx	:=	FF_IMPORTE
					Else
						n32xxxxxxx	:=	0
					EndIf
				EndIf
			EndIf
        EndIf
		RestArea(a3gxxxxx)
		SA2->(RestArea(a1gxxxxx))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verificar que ACTIVIDAD desempe¤a el proveedor para la retencion ³
		//³ de IG.                                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SFF")
		dbSetOrder(2)
		If c2uxxxxxx == '02' .And. !Empty(cConcepto2)
			If "FF_IMPOSTO" $ IndexKey()
				dbSeek(xFilial("SFF")+cConcepto2+'GAN')
			Else
				dbSeek(xFilial("SFF")+cConcepto2)
			Endif
		Else
			If "FF_IMPOSTO" $ IndexKey()
				dbSeek(xFilial("SFF")+c2uxxxxxx+'GAN')
			Else
				dbSeek(xFilial("SFF")+c2uxxxxxx)
			Endif
		Endif
		If SFF->FF_ESCALA $ "D| "
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posicionar no Item "06" da Tabela de Ganancias para Obter     ³
			//³ os percentuais. (Item "06" Conceito):                         ³
			//³ Venta de Bienes de Cambio, Bienes Muebles; Locaciones de Obra ³
			//³ Y/O Servicios; Transferencia Definitiva de Llaves, Marcas,    ³
			//³ Patentes de Invencion, Regalias, Concesion y Similares.       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SFF")
			dbSetOrder(2)
			If c2uxxxxxx == '02' .And. !Empty(cConcepto2)
				If "FF_IMPOSTO" $ IndexKey()
					dbSeek(xFilial("SFF")+cConcepto2+'GAN')
				Else
					dbSeek(xFilial("SFF")+cConcepto2)
				Endif
				nMxx := Ascan(a34xxxxxxx,{|conceito| conceito[1] == cConcepto2})
			Else
				If "FF_IMPOSTO" $ IndexKey()
					dbSeek(xFilial("SFF")+c2uxxxxxx+'GAN')
				Else
					dbSeek(xFilial("SFF")+c2uxxxxxx)
				Endif
				nMxx := Ascan(a34xxxxxxx,{|conceito| conceito[1] == c2uxxxxxx})
			Endif
			If nMxx > 0 .And. SA2->A2_CONDO $ "1|2"
				n33xxxxxxx := a34xxxxxxx[nMxx,2]
			Else
				n33xxxxxxx := n30xxxxxxx
			Endif
			If ( n33xxxxxxx > FF_IMPORTE ) .or.  SA2->A2_INSCGAN == "N"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calcular Ganƒncia baseando na Tabela de Ganƒncias.         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calculo da Ganƒncia:                                                  ³
				//³ Imposto := ( Retencao+Base de Calculo) * (Alquota Inscrito/100)       ³
				//³ Imposto := Imposto Atual - Impostos ja retidos no mˆs.                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SA2->A2_INSCGAN == "S"
					nVxxx    := FF_ALQINSC

					n1bxxx   := FF_IMPORTE

					n34xxxxx := ((FF_RETENC) + ((n30xxxxxxx*((100-FF_REDBASE)/100)) - n1bxxx ) * (nVxxx/100)) * Iif(l2vxxxxxx,(SA2->A2_PORGAN/100),1)
					n2rxxxxxx:= n34xxxxx-n31xxxxxxx
				Else
					nVxxx    := FF_ALQNOIN
					n1bxxx   := 0
					n34xxxxx := ((FF_RETENC) + ((n30xxxxxxx*((100-FF_REDBASE)/100)) - n1bxxx ) * (nVxxx/100))* Iif(l2vxxxxxx,(SA2->A2_PORGAN/100),1)
					n2rxxxxxx:= n34xxxxx -  n31xxxxxxx
				EndIf
			EndIf

		Else
            n2wxxxxxx:= SFF->FF_IMPORTE
			If SFF->FF_ITEM $ "DA"
			//Derechos de Autor
				a2yxxxx := F1mxxxxxxx(IIf(FieldPos("FF_TPLIM") > 0,SFF->FF_TPLIM,"0"),SA2->A2_COD,SA2->A2_LOJA,SFF->FF_LIMITE,a1exxxx[1][2])
				If a2yxxxx[2]
					n30xxxxxxx := a2yxxxx[1]
					If SA2->A2_INSCGAN == "N"
						n34xxxxx := ((SFF->FF_RETENC) + (n30xxxxxxx  * (SFF->FF_ALQNOIN/100))) * Iif(l2vxxxxxx,(SA2->A2_PORGAN/100),1)
						n2rxxxxxx:= n34xxxxx-n31xxxxxxx
						nVxxx    := SFF->FF_ALQNOIN
						n1bxxx   := 0
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Adotar a Escala Aplicable.                                 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("SFF")
						dbSetOrder(2)
						If "FF_IMPOSTO" $ IndexKey()
							dbSeek(xFilial("SFF")+"13"+"GAN")
						Else
							dbSeek(xFilial("SFF")+"13")
						Endif
						While !Eof()
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Calculo da Ganƒncia:                                                  ³
							//³ Imposto := Retencao+(Base de Calculo-Faixa Tabela) * (Percentual/100) ³
							//³ Imposto := Imposto Atual - Impostos ja retidos no mˆs.                ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If (n30xxxxxxx - n2wxxxxxx) < FF_FXATE
								n34xxxxx := (FF_RETENC + (n30xxxxxxx- n2wxxxxxx -FF_FXDE)* (FF_PERC/100))* Iif(l2vxxxxxx,(SA2->A2_PORGAN/100),1)
								n2rxxxxxx := n34xxxxx - n31xxxxxxx
								nVxxx :=FF_PERC
								n1bxxx:=n2wxxxxxx//+FF_FXDE
								Exit
							EndIf
				    		dbSkip()
						EndDo
					EndIf
				EndIf
			Else
				If SA2->A2_INSCGAN == "N"
					n34xxxxx := ((FF_RETENC) + (n30xxxxxxx  * (FF_ALQNOIN/100))) * Iif(l2vxxxxxx,(SA2->A2_PORGAN/100),1)
					n2rxxxxxx:= n34xxxxx-n31xxxxxxx
					nVxxx    := FF_ALQNOIN
					n1bxxx   := 0
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Adotar a Escala Aplicable.                                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If "FF_IMPOSTO" $ IndexKey()
						dbSeek(xFilial("SFF")+"13"+"GAN")
					Else
						dbSeek(xFilial("SFF")+"13")
					Endif
					While !Eof()
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Calculo da Ganƒncia:                                                  ³
						//³ Imposto := Retencao+(Base de Calculo-Faixa Tabela) * (Percentual/100) ³
						//³ Imposto := Imposto Atual - Impostos ja retidos no mˆs.                ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If (n30xxxxxxx - n2wxxxxxx) < FF_FXATE
							n34xxxxx := (FF_RETENC + (n30xxxxxxx- n2wxxxxxx -FF_FXDE)* (FF_PERC/100))* Iif(l2vxxxxxx,(SA2->A2_PORGAN/100),1)
							n2rxxxxxx := n34xxxxx - n31xxxxxxx
							nVxxx :=FF_PERC
							n1bxxx:=n2wxxxxxx//+FF_FXDE
							Exit
						EndIf
			    		dbSkip()
					End
				EndIf
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Generar las Retenci¢n de Ganƒncias                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aadd(a1cxxx,Array(12))
		a1cxxx[Len(a1cxxx)][1] := ""
		a1cxxx[Len(a1cxxx)][2] := IIf(a2yxxxx[3],n30xxxxxxx,a1exxxx[n14xxx][2]) // FE_VALBASE
		a1cxxx[Len(a1cxxx)][3] := nVxxx                                         // FE_ALIQ
		a1cxxx[Len(a1cxxx)][4] := Round(Iif(n2rxxxxxx+n31xxxxxxx >= n32xxxxxxx , n2rxxxxxx , 0 ) * nWxxxx,TamSX3("FE_VALIMP")[2]) * a3hxxxxx[n14xxx]  // FE_VALIMP
		a1cxxx[Len(a1cxxx)][5] := Round(Iif(n2rxxxxxx+n31xxxxxxx >= n32xxxxxxx , n2rxxxxxx , 0 ) * nWxxxx,TamSX3("FE_RETENC")[2]) * a3hxxxxx[n14xxx]  // FE_RETENC
		a1cxxx[Len(a1cxxx)][6] := n1bxxx * a3hxxxxx[n14xxx]                     // FE_DEDUC
		a1cxxx[Len(a1cxxx)][7] := c2uxxxxxx                                     // FE_CONCEPT
		a1cxxx[Len(a1cxxx)][8] := SA2->A2_PORGAN                                // FE_PORCRET
		a1cxxx[Len(a1cxxx)][9] := cConcepto2                                    // FE_CONCEPT
   		If SA2->(FieldPos("A2_CODCOND")*FieldPos("A2_CONDO")*FieldPos("A2_PERCCON")) > 0 .And.SA2->A2_CONDO == "2"
			a1cxxx[Len(a1cxxx)][10] := SA2->A2_COD                              // FE_PORCRET
			a1cxxx[Len(a1cxxx)][11] := SA2->A2_LOJA                                // FE_PORCRET
		Else
			a1cxxx[Len(a1cxxx)][10] := ''                              // FE_PORCRET
			a1cxxx[Len(a1cxxx)][11] := ''                              // FE_PORCRET
		Endif
		a1cxxx[Len(a1cxxx)][12] := Iif(a3hxxxxx[n14xxx] < 0, .T., .F.) //NC - conceitos diferentes
	EndIf
Next
RestArea(a10xx)
Return a1cxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F2xxxxxxx ºAutor  ³Bruno Sobieski      º Data ³  18.10.00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Monta a tela como os detalhes das ordens de pago calculadas º±±
±±º          ³ para o usuario confirmar ou modificar os dados gerados.    º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F2xxxxxxx(a3xx,nZxxxxxx,n10xxxxx,a1qxxxxxx)
//Variaveis da tela principal
Local o5x			:= LoadBitMap(GetResources(), "LBOK")
Local o6x			:= LoadBitMap(GetResources(), "LBNO")
Local o1dxxx		:= LoadBitMap(GetResources(), "DISABLE")
Local o1exxx		:= LoadBitMap(GetResources(), "PRECO")

//Variaveis para valores temporarios
Local nA,nC,nP,nX,nY

//Buttons
Local a3ixxxxx		:=	If(!(cPaisLoc $ "EQU|DOM|COS"),{ 	{"NOTE"   ,{||   F2xxxxxx(a3xx[o5xx:nAt][1],a3xx[o5xx:nAt][2],o5xx:nAt,@a3xx,o4xx,@aGxxxx,@n28xxxxxxx,@o2bxxxxxxx,@o5xx,@n29xxxxxxx,@o2axxxxxxx,@a3xx[o5xx:nAt][4])},OemToAnsi(STR0067),OemToAnsi(STR0008)},{'PRECO'    ,{|| a7xxxxxxxx(a3xx[o5xx:nAt][1],a3xx[o5xx:nAt][2],o5xx:nAt,@a3xx,o4xx),F8xxxxxxxx(@o2bxxxxxxx,@n28xxxxxxx,@aGxxxx,a3xx)   },OemToAnsi(STR0077)} },;
														{ 	{"NOTE"   ,{||   F2xxxxxx(a3xx[o5xx:nAt][1],a3xx[o5xx:nAt][2],o5xx:nAt,@a3xx,o4xx,@aGxxxx,@n28xxxxxxx,@o2bxxxxxxx,@o5xx,@n29xxxxxxx,@o2axxxxxxx,@a3xx[o5xx:nAt][4])},OemToAnsi(STR0067),OemToAnsi(STR0008)} })

//Variaveis para posicionamento na tela.
Local n1fxxx
Local	y 	:= 765
Local	x	:=	430
Local	x1	:=	050
Local	y1	:=	004
Local	x2	:=	358
Local	y2	:=	120
Local	n11xx
Local	n12xx
Local	n13xx
Local   n1xx
Local 	l2yxxxxxx	:= .F.
Local n2zxxxx	:=	0
Local nVxxxxxxxxxx := 0.00
Local l2zxxxxxx := ExistBlock("F085MDEM")
Local a3jxxxxx
Local n30xxxx 	:= 0
Local n31xxxx		:= 0
Local l30xxxxxx := .F.
Local c11xxx := ""
Local l7x := .T.

Private l8x := .F. //ativar ou nao a tecla F4 para a seleca do fornecedor quando as OP's estiverem agrupadas
Private n14xx
IF cPaisLoc=="PAR"
	n14xxxxx:=0
	n15xxxxx:=0
ENDIF
l12xxxxxx := ExistBlock("F085aBPg")

If cPaisLoc $ "EQU|DOM|COS"
	nJxxxx := 0
Endif
If nQxxxxxx>1  //Adicionar botao para a relacao de fornecedores
   Aadd(a3ixxxxx,{'POSCLI' ,{|| A9xxxxxxx(@a3xx) },OemToAnsi(trim(STR0054))+" (F4)",OemToAnsi(STR0054)}) //"Proveedor"
Endif

If l12xxxxxx
	a3jxxxxx := ExecBlock("F085aBPg", .f.,.f., a3xx)
	If ValType( a3jxxxxx ) == "A"
		AEval( a3jxxxxx, { |x| AAdd( a3ixxxxx, x ) } )
	EndIf
EndIf

l12xxxxxx := ExistBlock("F085aBPg")
If l12xxxxxx
	a3jxxxxx := ExecBlock("F085aBPg", .f.,.f., a3xx)
	If ValType( a3jxxxxx ) == "A"
		AEval( a3jxxxxx, { |x| AAdd( a3ixxxxx, x ) } )
	EndIf
EndIf
c10x  := GetSESTipos({|| ES_RCOPGER == "1"},"2")

While	!Empty(c10x)
	AAdd(a14xxxx,Substr(c10x,1,tamSx3("E2_TIPO")[1]))
	c10x	:=	Substr(c10x,tamSx3("E2_TIPO")[1]+2)
Enddo
If Len(a14xxxx) ==	0
	a14xxxx	:=	{MVCHEQUE}
Endif
c13xxxx	:=	a14xxxx[1]


c10x  := GetSESTipos({|| ES_RCOPGER == "2"},"2")
While	!Empty(c10x)
   AAdd(a16xxxx,Substr(c10x,1,tamSx3("E2_TIPO")[1]))
	c10x	:=	Substr(c10x,tamSx3("E2_TIPO")[1]+2)
Enddo
If Len(a16xxxx) ==	0
	If Ascan(a14xxxx,"TF") = 0
	   AAdd(a16xxxx,"TF")
	EndIf
	If Ascan(a14xxxx,"EF") = 0
	   AAdd(a16xxxx,"EF")
	EndIf
	If Len(a16xxxx) ==	0
	   AAdd(a16xxxx,"")
	EndIf
Endif
c15xxxx	:=	a16xxxx[1]


//CARREGAR ARRAY PARA USAR NA LISTBOX.
For nA	:=	1	To Len(a3xx)
	_c1xxx :=  a3xx[nA][1][1][_T24X]
	If AllTrim(a3xx[nA][1][1][_T24X]) == "NF"
		SE2->(dbSetOrder(1))
		SE2->(dbSeek(xFilial("SE2")+a3xx[nA][1][1][_P8NXXXX]+a3xx[nA][1][1][_NFX]+a3xx[nA][1][1][_P8OXXXX]+a3xx[nA][1][1][_T24X]+a3xx[nA][1][1][_F8LXXXX]+a3xx[nA][1][1][_L23X]))
	EndIf
	//INICIALIZAR ARRAY COM OS DADOS PIRNCIPAIS
	AAdd(aGxxxx,{1,a3xx[nA][1][1][_F8LXXXX],a3xx[nA][1][1][_L23X],a3xx[nA][1][1][_N25X],0,0,0,0,0,0,0,0,0,0,0,0,0,0,.F.,0,0,0})

	SA2->(Dbseek(xfilial("SA2")+a3xx[nA][1][1][_F8LXXXX]))
	c1kxxxxxx := Alltrim(SA2->A2_PAIS)
	//VERIFICAR O USO DA TECLA F4
	If nQxxxxxx>1
		n1xx:=Len(aGxxxx)
		If nQxxxxxx==2
			If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
				SE2->(DbGoTo(a3xx[nA][1][1][_R2GXX]))
				SA2->(Dbseek(SE2->E2_MSFIL+a3xx[nA][1][1][_F8LXXXX]))
			Else
				SA2->(Dbseek(xfilial("SA2")+a3xx[nA][1][1][_F8LXXXX]))
			Endif
			If SA2->A2_LOJA == a3xx[nA][1][1][_L23X]
				SA2->(dbskip())
				If SA2->A2_FILIAL+SA2->A2_COD == xFilial("SA2")+a3xx[nA][1][1][_F8LXXXX]
					l2yxxxxxx := .T.
				EndIf
			Else
				l2yxxxxxx := .T.
			EndIf
			If l2yxxxxxx
				aGxxxx[n1xx][H41XXX]:=""
				aGxxxx[n1xx][H42XXX]:=""
				If !l8x
					l8x:=.T.
				Endif
			EndIf
	   Else
	       If SA2->(Reccount())>0
  	          aGxxxx[n1xx][H59XXXXXX]:=""
  	          aGxxxx[n1xx][H41XXX]:=""
  	          aGxxxx[n1xx][H42XXX]:=""
 	          If !l8x
 	             l8x:=.T.
 	          Endif
 	       Endif
	   Endif
       //LIMPA O IMPOSTO DE GANANCIAS QUANDO NAO
       //TIVER UM FORNECEDOR ESCOLHIDO PARA AS OP's.
       If cPaisLoc = "ARG" .And. Empty(aGxxxx[n1xx][H59XXXXXX])
		  a3xx[nA][2] := {}
       Endif
    Endif
    if cPaisLoc=="EQU"
    	nVxxxxxxxxxx :=0
    ENDIF
	//CARREGAR COM OS VALORES DE NOTAS PARA SER PAGAS, NNC , PAS, E NO CASO DE ARGENTINA
	//AS RETENCOES DE IMPOSTOS DE IB E IVA.
	For nC	:=	1	To Len(a3xx[nA][1])
		If cPaisLoc=="PER" .and. Alltrim(_c1xxx)=="TX"
			a3xx[nA][1][nC][_S3NXXX] := Round(a3xx[nA][1][nC][_S3NXXX],0)
		Endif
		If a3xx[nA][1][nC][_T24X] $ MVPAGANT + "/" + MV_CPNEG
			n31xxxx -= a3xx[nA][1][nC][_P2JXX]
		Else
			n31xxxx += a3xx[nA][1][nC][_P2JXX]
		EndIf
		If a3xx[nA][1][nC][_T24X] $ MVPAGANT + "/" + MV_CPNEG
			If cPaisLoc $ "PER" .AND. a3xx[nA][1][nC][_T24X] $ "NCP" .AND. a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2] <> 0
				aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],1,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),IIF(Alltrim(_c1xxx)=="TX",0,MsDecimais(n1axxxxxx)))
				aGxxxx[nA][H8MXXXXX     ] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),IIF(Alltrim(_c1xxx)=="TX",0,MsDecimais(n1axxxxxx)))
			Else
				aGxxxx[nA][H8MXXXXX]	+=	a3xx[nA][1][nC][_S3NXXX]
				aGxxxx[nA][H5EXXXXXX]	+=	Round(xMoeda(a3xx[nA][1][nC][_S3NXXX],n1axxxxxx,1,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			EndIf
			IF cPaisLoc =="PAR"
				n15xxxxx+= 	xMoeda(a1mxxxxxx[nC],n1axxxxxx,1,,5,,a19xxxxxx[n1axxxxxx][2])
			ENDIF
		Else
			If cPaisLoc $ "COL|PER|MEX" .AND. a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2] <> 0
				If cPaisLoc == "PER" .And. AllTrim(_c1xxx) == "TX"
					aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX], a3xx[nA][1][nC][_M2EXX],1 , , 5, a3xx[nA][1][nC][_T8TXXXX], a19xxxxxx[n1axxxxxx][2]),0)
					aGxxxx[nA][H27X     ] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX], a3xx[nA][1][nC][_M2EXX], n1axxxxxx, , 5, a3xx[nA][1][nC][_T8TXXXX], a19xxxxxx[n1axxxxxx][2]), 0)
				Else
					aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],1,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),IIF(Alltrim(_c1xxx)=="TX",0,MsDecimais(n1axxxxxx)))
					aGxxxx[nA][H27X     ] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),IIF(Alltrim(_c1xxx)=="TX",0,MsDecimais(n1axxxxxx)))
				EndIf
			Else
				aGxxxx[nA][H27X]		+=	a3xx[nA][1][nC][_S3NXXX]
			    aGxxxx[nA][H5EXXXXXX]	+= Round(xMoeda(a3xx[nA][1][nC][_S3NXXX],n1axxxxxx,1,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				IF cPaisLoc=="PAR"
					n14xxxxx+= xMoeda(a1mxxxxxx[nC],n1axxxxxx,1,,5,,a19xxxxxx[n1axxxxxx][2])
				ENDIF
			EndIf
			aGxxxx[nA][H8MXXXXX]	+=	a3xx[nA][1][nC][_D8PXXXX]
		Endif

		If cPaisLoc $ "URU|BOL"
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R8RXXXX])
				aGxxxx[nA][H5BXXXXXX]	+=	Round(xMoeda(a3xx[nA][1][nC][_R8RXXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next

			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R2LXX])
				aGxxxx[nA][H8YXXXX]	+=	Round(xMoeda(a3xx[nA][1][nC][_R2LXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		EndIf
		If cPaisLoc == "PTG"
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R3SXXX])
				aGxxxx[nA][H8RXXXXX]		+=	Round(xMoeda(a3xx[nA][1][nC][_R3SXXX ][nP][5],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R3PXXX])
				aGxxxx[nA][H8SXXXXX]	+=	Round(xMoeda(a3xx[nA][1][nC][_R3PXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		Endif
		//ANGOLA
		If cPaisLoc == "ANG"
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R3UXXX])
				aGxxxx[nA][H8TXXXXX]		+=	Round(xMoeda(a3xx[nA][1][nC][_R3UXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		Endif
		//PERU
		If cPaisLoc == "PER"
		   	For nP	:=	1	To	Len(a3xx[nA][1][nC][_R3VXXX])
		   	 	aGxxxx[nA][H8UXXXXX] +=	Round(xMoeda(a3xx[nA][1][nC][_R3VXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2] ) ,MsDecimais(n1axxxxxx))
		   	 Next
		   	For nP	:=	1	To	Len(a3xx[nA][1][nC][_R2LXX])
				aGxxxx[nA][H8YXXXX]	+=	Round(xMoeda(a3xx[nA][1][nC][_R2LXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		Endif
		//Republica Dominicana
		If 	cPaisLoc $ "DOM|COS" .And. a3xx[nA][1][nC][12]	<> MVPAGANT
			aGxxxx[nA][H5CXXXXXX]	-= SomaAbat(a3xx[nA][1][nC][9],a3xx[nA][1][nC][10],a3xx[nA][1][nC][11],"P",a3xx[nA][1][nC][4],a3xx[nA][1][nC][7],a3xx[nA][1][nC][1])
		EndIf
		If cPaisLoc == "EQU"
			If 	AllTrim(a3xx[nA][1][nC][12]) $ "NDP|NF"
				nVxxxxxxxxxx += SomaAbat(a3xx[nA][1][nC][9],a3xx[nA][1][nC][10],a3xx[nA][1][nC][11],"P",a3xx[nA][1][nC][4],a3xx[nA][1][nC][7],a3xx[nA][1][nC][1])
				aGxxxx[nA][H5CXXXXXX] -= nVxxxxxxxxxx
			EndIf
        EndIf
        If cPaisLoc == "PAR"
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R3PXXX])
				aGxxxx[nA][H8SXXXXX]	+=	Round(xMoeda(a3xx[nA][1][nC][_R3PXXX][nP][4],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				n15xxxxx+= 	xMoeda(a3xx[nA][1][nC][_R3PXXX][nP][4],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2])
			Next

		   	For nP	:=	1	To	Len(a3xx[nA][1][nC][_R2LXX])
				aGxxxx[nA][H8YXXXX]		+=	Round(xMoeda(a3xx[nA][1][nC][_R2LXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				n15xxxxx+=xMoeda(a3xx[nA][1][nC][_R2LXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2])
			Next
		Endif
	Next nC
	If cPaisLoc	==	"ARG"
		For nC:=	1	To Len(a3xx[nA][2])
			aGxxxx[nA][H8NXXXXX]		+=	Round(xMoeda(a3xx[nA][2][nC][5],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next nC


		//************************************************************************
		//Calculo cumulativo de IVA - retenção de documentos que não são desta OP
		//************************************************************************
		F1hxxxxxxx(a3xx[nA][1][1][_F8LXXXX],a3xx[nA][1][1][_L23X])

		If Len(a1fxxxxxx[3]) > 0
			For nP := 1 to Len(a1fxxxxxx[3])
				aGxxxx[nA][H8SXXXXX]	+=	Round(xMoeda(a1fxxxxxx[3][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		EndIf

		n30xxxx += aGxxxx[nA][H8SXXXXX]

		//Porporcionaliza as baixas menores que o acumulado de IVA
		F1ixxxxxxx(n31xxxx,n30xxxx,@a3xx[nA])

		//Atualiza o IVA novamente
		aGxxxx[nA][H8SXXXXX] := 0

		For nC := 1 to Len(a3xx[nA][1])
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R3PXXX])
				aGxxxx[nA][H8SXXXXX]	+=	Round(xMoeda(a3xx[nA][1][nC][_R3PXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next nP
		Next nC

		If Len(a1fxxxxxx[3]) > 0
			For nP := 1 to Len(a1fxxxxxx[3])
				aGxxxx[nA][H8SXXXXX]	+=	Round(xMoeda(a1fxxxxxx[3][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		EndIf

		n30xxxx := 0
		n31xxxx := 0

		aGxxxx[nA][H5CXXXXXX]	:=	aGxxxx[nA][H27X]-aGxxxx[nA][H8MXXXXX]-;
		aGxxxx[nA][H8WXXXX]-aGxxxx[nA][H8NXXXXX]-;
		aGxxxx[nA][H8SXXXXX]-aGxxxx[nA][H5AXXXXXX]-;
		aGxxxx[nA][H8OXXXXX]-aGxxxx[nA][H8PXXXXX]-aGxxxx[nA][H8QXXXXX]-aGxxxx[nA][H2OXX]
	ElseIf cPaisLoc $ "URU|BOL"
		aGxxxx[nA][H5CXXXXXX]	:=	aGxxxx[nA][H27X]-aGxxxx[nA][H8MXXXXX]-aGxxxx[nA][H5BXXXXXX]-aGxxxx[nA][H8YXXXX]
	ElseIf cPaisLoc	==	"PTG"
		aGxxxx[nA][H8SXXXXX]  :=	Max(aGxxxx[nA][H8SXXXXX],0)
		aGxxxx[nA][H8RXXXXX] 	:=	Max(aGxxxx[nA][H8RXXXXX],0)
		aGxxxx[nA][H42XXXXXXX] 	:=	Max(aGxxxx[nA][H42XXXXXXX],0)
		For nC:=	1	To Len(a3xx[nA][4])
			aGxxxx[nA][H42XXXXXXX]		+=	Round(xMoeda(a3xx[nA][4][nC][2],Val(a3xx[nA][4][nC][3]),n1axxxxxx,,5,a19xxxxxx[Val(a3xx[nA][4][nC][3])][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next nC
		aGxxxx[nA][H5CXXXXXX]	:=	aGxxxx[nA][H27X]-aGxxxx[nA][H8MXXXXX]-aGxxxx[nA][H8RXXXXX]-aGxxxx[nA][H8SXXXXX] + aGxxxx[nA][H42XXXXXXX]
	ElseIf cPaisLoc	==	"ANG"
		aGxxxx[nA][H8TXXXXX] 	:=	Max(aGxxxx[nA][H8TXXXXX],0)
		aGxxxx[nA][H5CXXXXXX]	:=	aGxxxx[nA][H27X]-aGxxxx[nA][H8MXXXXX]-aGxxxx[nA][H8TXXXXX]
	ElseIf cPaisLoc	==	"PER"
		aGxxxx[nA][H8UXXXXX] 	:=	Max(aGxxxx[nA][H8UXXXXX],0)
		aGxxxx[nA][H5CXXXXXX]	:=	aGxxxx[nA][H27X]-aGxxxx[nA][H8MXXXXX]-aGxxxx[nA][H8UXXXXX]
		/* retencao de IR */
		aGxxxx[nA][H8YXXXX] 	:=	Max(aGxxxx[nA][H8YXXXX],0)
		aGxxxx[nA][H5CXXXXXX]	-=	aGxxxx[nA][H8YXXXX]
	ElseIf cPaisLoc	==	"PAR"
		aGxxxx[nA][H8SXXXXX]  := aGxxxx[nA][H8SXXXXX]
		aGxxxx[nA][H8YXXXX] 	 := aGxxxx[nA][H8YXXXX]
		aGxxxx[nA][H5CXXXXXX] := aGxxxx[nA][H27X]-aGxxxx[nA][H8MXXXXX]-aGxxxx[nA][H8YXXXX]-aGxxxx[nA][H8SXXXXX] 
		If aGxxxx[nA][H5CXXXXXX] < 0
			If aGxxxx[nA][_S2FXX] == 0 .Or. (aGxxxx[nA][_S2FXX] == aGxxxx[nA][_S3NXXX])
				aGxxxx[nA][H5CXXXXXX] := 0
			Else 
				aGxxxx[nA][_S3NXXX] := aGxxxx[nA][_S2FXX]	
			Endif
		Endif
 	ElseIf cPaisLoc	$ "DOM|COS"
 		aGxxxx[nA][H5CXXXXXX]	+=	aGxxxx[nA][H27X] - aGxxxx[nA][H8MXXXXX]
 	ElseIf cPaisLoc	==	"EQU"
 		aGxxxx[nA][H5CXXXXXX]	+=	aGxxxx[nA][H27X] - aGxxxx[nA][H8MXXXXX]
	Else
		aGxxxx[nA][H5CXXXXXX]	:=	aGxxxx[nA][H27X] - aGxxxx[nA][H8MXXXXX]
	Endif
	If cPaisLoc	==	"ARG"
		aGxxxx[nA][H8VXXXXX]	:=	aGxxxx[nA][H8WXXXX]+aGxxxx[nA][H8SXXXXX]+aGxxxx[nA][H8NXXXXX]+aGxxxx[nA][H5AXXXXXX]+aGxxxx[nA][H8OXXXXX]
		aGxxxx[nA][H8WXXXX]		:=	TransForm(aGxxxx[nA][H8WXXXX]  ,Tm(aGxxxx[nA][H8WXXXX ] ,16,n7xxx))
		aGxxxx[nA][H8NXXXXX]	:=	TransForm(aGxxxx[nA][H8NXXXXX] ,Tm(aGxxxx[nA][H8NXXXXX] ,16,n7xxx))
		aGxxxx[nA][H8SXXXXX]	:=	TransForm(aGxxxx[nA][H8SXXXXX] ,Tm(aGxxxx[nA][H8SXXXXX] ,16,n7xxx))
		aGxxxx[nA][H5AXXXXXX]	:=	TransForm(aGxxxx[nA][H5AXXXXXX],Tm(aGxxxx[nA][H5AXXXXXX],16,n7xxx))
		aGxxxx[nA][H8OXXXXX]	:=	TransForm(aGxxxx[nA][H8OXXXXX] ,Tm(aGxxxx[nA][H8OXXXXX] ,16,n7xxx))
		aGxxxx[nA][H8PXXXXX]	:=	TransForm(aGxxxx[nA][H8PXXXXX] ,Tm(aGxxxx[nA][H8PXXXXX] ,16,n7xxx))
		aGxxxx[nA][H8QXXXXX]	:=	TransForm(aGxxxx[nA][H8QXXXXX] ,Tm(aGxxxx[nA][H8QXXXXX] ,16,n7xxx))
		aGxxxx[nA][H2OXX]		:=	TransForm(aGxxxx[nA][H2OXX]    ,Tm(aGxxxx[nA][H2OXX] ,16,n7xxx))
	ElseIf cPaisLoc $ "URU|BOL"
		aGxxxx[nA][H8VXXXXX]	:=	aGxxxx[nA][H5BXXXXXX]+ aGxxxx[nA][H8YXXXX]
		aGxxxx[nA][H5BXXXXXX]	:=	TransForm(aGxxxx[nA][H5BXXXXXX],Tm(aGxxxx[nA][H5BXXXXXX],16,n7xxx))
		aGxxxx[nA][H8YXXXX]	:=	TransForm(aGxxxx[nA][H8YXXXX],Tm(aGxxxx[nA][H8YXXXX],16,n7xxx))
	ElseIf cPaisLoc == "PTG"
		aGxxxx[nA][H8VXXXXX]	:=	aGxxxx[nA][H8RXXXXX]+ aGxxxx[nA][H8SXXXXX]
		aGxxxx[nA][H8RXXXXX]	:=	TransForm(aGxxxx[nA][H8RXXXXX],Tm(aGxxxx[nA][H8RXXXXX],16,n7xxx))
		aGxxxx[nA][H8SXXXXX]	:=	TransForm(aGxxxx[nA][H8SXXXXX],Tm(aGxxxx[nA][H8SXXXXX],16,n7xxx))
		aGxxxx[nA][H42XXXXXXX]:=	TransForm(aGxxxx[nA][H42XXXXXXX] ,Tm(aGxxxx[nA][H42XXXXXXX] ,16,n7xxx))
	//ANGOLA
	ElseIf cPaisLoc == "ANG"
		aGxxxx[nA][H8VXXXXX]	:=	aGxxxx[nA][H8TXXXXX]
		aGxxxx[nA][H8TXXXXX]	:=	TransForm(aGxxxx[nA][H8TXXXXX],Tm(aGxxxx[nA][H8TXXXXX],16,n7xxx))
	ElseIf cPaisLoc $ "DOM|COS"

		//Array a1gxxxxxx - Preenchido na função fa050CalcRet() - Cálculo de retenção com Conf. de Impostos
		If Len(a1gxxxxxx) > 0
			For nX := 1 to Len(a1gxxxxxx)
				If a1gxxxxxx[nX][6] == aGxxxx[nA][H59XXXXXX ] .And. a1gxxxxxx[nX][7] == aGxxxx[nA][H41XXX ]
					For nY := 1 to Len(a1gxxxxxx[nX][8])
						If a1gxxxxxx[nX][8][nY][3] == "1"
							aGxxxx[nA][H8VXXXXX ] += a1gxxxxxx[nX][8][nY][2]
						ElseIf a1gxxxxxx[nX][8][nY][3] == "2"
							aGxxxx[nA][H8MXXXXX ] += a1gxxxxxx[nX][8][nY][2]
							aGxxxx[nA][H5CXXXXXX] -= a1gxxxxxx[nX][8][nY][2]
						EndIf
					Next nY
				EndIf
			Next nX
		Else
			aGxxxx[nA][H8VXXXXX ] := 0
		EndIf

	ElseIf cPaisLoc == "PER"
		aGxxxx[nA][H8VXXXXX]	:=	aGxxxx[nA][H8UXXXXX]
		aGxxxx[nA][H8UXXXXX]	:=	TransForm(aGxxxx[nA][H8UXXXXX],Tm(aGxxxx[nA][H8UXXXXX],16,n7xxx))
		/* retencao de IR */
		aGxxxx[nA][H8VXXXXX]	+=	aGxxxx[nA][H8YXXXX]
		aGxxxx[nA][H8YXXXX]	:=	TransForm(aGxxxx[nA][H8YXXXX],Tm(aGxxxx[nA][H8YXXXX],16,n7xxx))
	ElseIf cPaisLoc == "PAR"
		aGxxxx[nA][H8VXXXXX]	:=	aGxxxx[nA][H8SXXXXX] + aGxxxx[nA][H8YXXXX]
		aGxxxx[nA][H8SXXXXX]	:=	TransForm(aGxxxx[nA][H8SXXXXX],Tm(aGxxxx[nA][H8SXXXXX],16,n7xxx))
		aGxxxx[nA][H8YXXXX]	:=	TransForm(aGxxxx[nA][H8YXXXX],Tm(aGxxxx[nA][H8YXXXX],16,n7xxx)	)
	ElseIf cPaisLoc == "EQU"
		aGxxxx[nA][H8VXXXXX ] := nVxxxxxxxxxx
 		aGxxxx[nA][H5CXXXXXX] := aGxxxx[nA][H27X] - aGxxxx[nA][H8MXXXXX] - aGxxxx[nA][H8VXXXXX] - aGxxxx[nA][H8WXXXXX] + aGxxxx[nA][H8ZXXXXX]
		aGxxxx[nA][H27X     ] := aGxxxx[nA][H27X     ]
		aGxxxx[nA][H8MXXXXX ] := aGxxxx[nA][H8MXXXXX ]
		aGxxxx[nA][H8VXXXXX ] := aGxxxx[nA][H8VXXXXX ]
		aGxxxx[nA][H8WXXXXX ] := aGxxxx[nA][H8WXXXXX ]
		aGxxxx[nA][H8ZXXXXX ] := aGxxxx[nA][H8ZXXXXX ]
		aGxxxx[nA][H8VXXXX  ] := aGxxxx[nA][H5CXXXXXX]
	EndIf

	If	cPaisLoc $ "DOM|COS"
		If 	aGxxxx[nA][H5CXXXXXX]	<	0
			aGxxxx[nA][1]			:=	0
			aGxxxx[nA][H5CXXXXXX]   :=  0
		Else
			n28xxxxxxx 				+=	aGxxxx[nA][H5CXXXXXX]
			n29xxxxxxx++
		Endif
	Else
		If cPaisLoc $ "BOL"
			If 	aGxxxx[nA][H5EXXXXXX]	<	0
				aGxxxx[nA][1]			:=	0
			Else
				n28xxxxxxx 				+=	aGxxxx[nA][H5EXXXXXX]
				n29xxxxxxx++
			Endif
		ElseIf cPaisLoc $ "CHI|PAR|URU"
			If 	aGxxxx[nA][H5CXXXXXX]	<	0
				aGxxxx[nA][1]			:=	0
			Endif

			n28xxxxxxx 				+=	aGxxxx[nA][H5CXXXXXX]
			n29xxxxxxx++
		Else
			If 	aGxxxx[nA][H5CXXXXXX]	<	0
				aGxxxx[nA][1]			:=	0
			Else
				n28xxxxxxx 				+=	aGxxxx[nA][H5CXXXXXX]
				n29xxxxxxx++
			Endif
		Endif
	EndIf

	If cPaisLoc $ "DOM|COS"
		aGxxxx[nA][H27X    ] 	+=  aGxxxx[nA][H8VXXXXX] //Somo as retenções já descontadas
	EndIf

	If cPaisLoc <> "EQU"
		aGxxxx[nA][H8WXXXXX]	:=	aGxxxx[nA][H8WXXXXX]
		aGxxxx[nA][H27X    ]	:=	TransForm(aGxxxx[nA][H27X     ],Tm(aGxxxx[nA][H27X]    ,16,n7xxx))
		aGxxxx[nA][H8MXXXXX]	:=	TransForm(aGxxxx[nA][H8MXXXXX ],Tm(aGxxxx[nA][H8MXXXXX],16,n7xxx))
		aGxxxx[nA][H8VXXXX ]	:=	TransForm(aGxxxx[nA][H5CXXXXXX],Tm(aGxxxx[nA][H5CXXXXXX] ,18,n7xxx))
	EndIf
Next nA

If cPaisLoc ==	"ARG"
	aHxxxx	:=	{5	,30                ,25				   ,90				  ,60				  ,60				 ,60				,60					,60				   ,60			       ,60                ,60				,60                     ,30					,60				  ,60}
	aZxxxxx	:=	{" ",OemToAnsi(STR0054),OemToAnsi(STR0055),OemToAnsi(STR0056),OemToAnsi(STR0057),OemToAnsi(STR0058),OemToAnsi(STR0062),OemToAnsi(STR0059),OemToAnsi(STR0060),OemToAnsi(STR0061),OemToAnsi(STR0150),OemToAnsi(STR0158),OemToAnsi("Ret. ISI"),;
					 OemToAnsi(STR0202),OemToAnsi(STR0254),OemToAnsi("Ret. CPR")}
ElseIf cPaisLoc $ "URU|BOL"
	aHxxxx	:=	{5	,30				   ,25                 ,90				  ,60			      ,60			     ,60				,60				,60}
	aZxxxxx	:=	{" ",OemToAnsi(STR0054),OemToAnsi(STR0055),OemToAnsi(STR0056),OemToAnsi(STR0057),OemToAnsi(STR0058),OemToAnsi(STR0062),OemToAnsi(STR0148),OemToAnsi(STR0175)}
ElseIf cPaisLoc ==	"PTG"
	aHxxxx	:=	{5	,30                ,25				   ,90				  ,60				  ,60				 ,60				,60 ,60				}
	aZxxxxx	:=	{" ",OemToAnsi(STR0054),OemToAnsi(STR0055),OemToAnsi(STR0056),OemToAnsi(STR0057),OemToAnsi(STR0058),OemToAnsi(STR0060),OemToAnsi(STR0176),"Despesas"}
ElseIf cPaisLoc ==	"ANG"
	aHxxxx	:=	{5	 ,30					  ,25						,90					 ,60		    ,60				,60 ,60			}
	aZxxxxx	:=	{" ",OemToAnsi(STR0054),OemToAnsi(STR0055),OemToAnsi(STR0056),OemToAnsi(STR0057),OemToAnsi(STR0058),OemToAnsi(STR0192),OemToAnsi(STR0062)}
ElseIf cPaisLoc ==	"PER"
	aHxxxx	:=	{5	 ,30					  ,25						,90					 ,60		    ,60				,60 ,60,60			}
	aZxxxxx	:=	{" ",OemToAnsi(STR0054),OemToAnsi(STR0055),OemToAnsi(STR0056),OemToAnsi(STR0057),OemToAnsi(STR0058),OemToAnsi(STR0196),OemToAnsi(STR0203),OemToAnsi(STR0062)}
ElseIf cPaisLoc == "EQU"
	aHxxxx	:=	{5	 ,30			   ,25				  ,90				 ,60		        ,60	                          ,60			           ,60                     ,60                             ,60                }
	aZxxxxx	:=	{" ",OemToAnsi(STR0054),OemToAnsi(STR0055),OemToAnsi(STR0056),OemToAnsi(STR0057),OemToAnsi(STR0241),OemToAnsi(STR0242),OemToAnsi(STR0243),OemToAnsi(STR0244),OemToAnsi(STR0062)}
ElseIf cPaisLoc $ "DOM|COS"
	aHxxxx	:=	{5	 	,30					,25					,90					 	,60		    		,60	   				,60					,60					}
	aZxxxxx	:=	{" "	,OemToAnsi(STR0054)	,OemToAnsi(STR0055)	,OemToAnsi(STR0056)		,OemToAnsi(STR0057)	,OemToAnsi(STR0058)	,OemToAnsi(STR0098)	,OemToAnsi(STR0062)	}
ElseIf cPaisLoc == "PAR"
	aHxxxx	:=	{5	 ,30					  ,25						,90					 ,60		    ,60				,60                ,60			}
	aZxxxxx	:=	{" ",OemToAnsi(STR0054),OemToAnsi(STR0055),OemToAnsi(STR0056),OemToAnsi(STR0057),OemToAnsi(STR0058),OemToAnsi(STR0060),OemToAnsi(STR0203),OemToAnsi(STR0062)}
Else
	aHxxxx	:=	{5	 ,30					  ,25						,90					 ,60		    ,60	   ,60			}
	aZxxxxx	:=	{" ",OemToAnsi(STR0054),OemToAnsi(STR0055),OemToAnsi(STR0056),OemToAnsi(STR0057),OemToAnsi(STR0058),OemToAnsi(STR0062)}
Endif
If !l1lxxxxxx
	o6xx	:=	GetMbrowse()
	n1fxxx  := oMainWnd:nClientWidth
EndIf
nPxx	:= 0

If Type("n1fxxx")=="N".And.n1fxxx < 800
	y 	:= 615
	x	:=	290
	x1	:=	030
	y1	:=	004
	x2	:=	290
	y2	:=	090
Endif

n11xx	:=	(x2-y1 + 09)
n12xx :=	(x2-y1 + 09) * 0.20
n13xx := (x2-y1 + 09) * 0.80

If ExistBlock("A085DEFS")
	ExecBlock("A085DEFS",.F.,.F.,"1")
Endif

If l8x
   SetKey(VK_F4,{||A9xxxxxxx(@a3xx)})
Endif
aSize := MSADVSIZE()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder para o Titulos e forma de pagamento                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !l1lxxxxxx
	DEFINE MSDIALOG o4xx FROM aSize[7],0 TO aSize[6],aSize[5] PIXEL TITLE OemToAnsi(STR0063) //"Representação gráfica do Fluxo de Caixa"

	@00,01 FOLDER o3kxxxx OF o4xx PROMPT OemToAnsi(STR0078),OemToAnsi(STR0079)  PIXEL SIZE x2-y1+15,185 //"Ordenes"###"Forma de pago"

	o3kxxxx:aDialogs[1]:oFont := o4xx:oFont
	o3kxxxx:aDialogs[2]:oFont := o4xx:oFont

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Folder das ordens de pago³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel := TPanel():New(0,0,'',o3kxxxx:aDialogs[1],, .T., .T.,, ,50,50,.T.,.T. )
	oPanel:Align := CONTROL_ALIGN_TOP
	IIF(Alltrim(_c1xxx)=="TX".And.cPaisLoc<> "PER",n28xxxxxxx:=Round(n28xxxxxxx,0),.T.)

	@ 04,04 To (x1-4),n11xx Pixel Of 	o3kxxxx:aDialogs[1]

	@ 13,006 SAY OemToAnsi(STR0064)  Size 70,08 	Pixel Of 	oPanel  //"Órdenes de Pago     : "
	@ 14,100 SAY o2axxxxxxx Var n29xxxxxxx 		PIXEL OF 	oPanel COLOR CLR_BLUE//"Órdenes de Pago     : "

	@ 21,006 SAY OemToAnsi(STR0065)  Size 70,08 Pixel Of 	oPanel   //"Total a Desembolsar : "
	@ 21,075 SAY o2bxxxxxxx Var n28xxxxxxx  Size 80,08 Pixel Of 	oPanel PICTURE PesqPict("SE2","E2_PAGAR",17,n7xxx) COLOR CLR_BLUE //"Ordenes de Pago     : "

	@ 34,	006 SAY OemtoAnsi(STR0068) SIZE 22, 07 OF oPanel PIXEL         //"Exibir valores em : "
	@ 31,	036 COMBOBOX o7xx VAR cLxxxx ITEMS aMxxxx   ON CHANGE (n1axxxxxx:=o7xx:nAt,n7xxx:=MsDecimais(n1axxxxxx),F8xxxxxxxx(@o2bxxxxxxx,@n28xxxxxxx,@aGxxxx,a3xx)) SIZE 50,50 OF oPanel PIXEL

	If n1axxxxxx == 1
		a27xxxxxxx:=aClone(aGxxxx)
	EndIf

	o5xx := TWBrowse():New( x1,y1,x2,y2,,aZxxxxx,aHxxxx,	o3kxxxx:aDialogs[1],,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	o5xx:SetArray(aGxxxx)
	o5xx:bLDblClick	:= { || aKxxxxxxxx() }

	//Se o ponto de entrada F085MDEM estiver no RPO forço a atualização dos valores
	//desta forma ao carregar a tela de orden de pago as taxas já estarão preenchidas
	//caso o título original esteja em moeda diferente de 1
	If l2zxxxxxx
		F8xxxxxxxx(@o2bxxxxxxx,@n28xxxxxxx,@aGxxxx,a3xx)
	EndIf

	If cPaisLoc $ "URU|BOL"
		o5xx:bLine 		:= { || {If(aGxxxx[o5xx:nAt,1]>0,o5x,If(aGxxxx[o5xx:nAt,1]<0,o6x,o1dxxx)),aGxxxx[o5xx:nAT][2],aGxxxx[o5xx:nAT][3],aGxxxx[o5xx:nAT][4],aGxxxx[o5xx:nAT][5],aGxxxx[o5xx:nAT][6],aGxxxx[o5xx:nAT][7],aGxxxx[o5xx:nAT][8],aGxxxx[o5xx:nAT][11]}}
	ElseIf cPaisLoc == "PTG"
	//	aZxxxxx	:=	{" ",OemToAnsi(STR0054),OemToAnsi(STR0055),OemToAnsi(STR0056),OemToAnsi(STR0057),OemToAnsi(STR0058),OemToAnsi(STR0060),OemToAnsi(STR0176)}
		o5xx:bLine 		:= { || {If(aGxxxx[o5xx:nAt,1]>0,o5x,If(aGxxxx[o5xx:nAt,1]<0,o6x,o1dxxx)),aGxxxx[o5xx:nAT][2],aGxxxx[o5xx:nAT][3],aGxxxx[o5xx:nAT][4],aGxxxx[o5xx:nAT][5],aGxxxx[o5xx:nAT][6],aGxxxx[o5xx:nAT][H8SXXXXX],aGxxxx[o5xx:nAT][H8RXXXXX],aGxxxx[o5xx:nAT][H42XXXXXXX]}}
	//ANGOLA
	ElseIf cPaisLoc == "ANG"
		o5xx:bLine 		:= { || {If(aGxxxx[o5xx:nAt,1]>0,o5x,If(aGxxxx[o5xx:nAt,1]<0,o6x,o1dxxx)),aGxxxx[o5xx:nAT][2],aGxxxx[o5xx:nAT][3],aGxxxx[o5xx:nAT][4],aGxxxx[o5xx:nAT][5],aGxxxx[o5xx:nAT][6],aGxxxx[o5xx:nAT][H8TXXXXX],aGxxxx[o5xx:nAT][H8VXXXX]}}
	ElseIf cPaisLoc == "PER"
		o5xx:bLine 		:= { || {If(aGxxxx[o5xx:nAt,1]>0,o5x,If(aGxxxx[o5xx:nAt,1]<0,o6x,o1dxxx)),aGxxxx[o5xx:nAT][2],aGxxxx[o5xx:nAT][3],aGxxxx[o5xx:nAT][4],aGxxxx[o5xx:nAT][5],aGxxxx[o5xx:nAT][6],aGxxxx[o5xx:nAT][H8UXXXXX],aGxxxx[o5xx:nAT][H8YXXXX],aGxxxx[o5xx:nAT][H8VXXXX]}}
	ElseIf cPaisLoc == "PAR"
		IF Val( STRTRAN(ALLTRIM(aGxxxx[o5xx:nAT][6]), ",", "") )> n15xxxxx

			IF((n14xxxxx-n15xxxxx)==0)
				aGxxxx[o5xx:nAT][6]:=aGxxxx[o5xx:nAT][5]

			ENDIF

		ENDIF
		o5xx:bLine 		:= { || {If(aGxxxx[o5xx:nAt,1]>0,o5x,If(aGxxxx[o5xx:nAt,1]<0,o6x,o1dxxx)),aGxxxx[o5xx:nAT][2],aGxxxx[o5xx:nAT][3],aGxxxx[o5xx:nAT][4],aGxxxx[o5xx:nAT][5],aGxxxx[o5xx:nAT][6],aGxxxx[o5xx:nAT][H8SXXXXX],aGxxxx[o5xx:nAT][H8YXXXX],aGxxxx[o5xx:nAT][H8VXXXX]}}
	ElseIf cPaisLoc == "EQU"
		o5xx:bLine 		:= { || {If(aGxxxx[o5xx:nAt,1]>0,o5x,If(aGxxxx[o5xx:nAt,1]<0,o6x,o1dxxx)),;
		aGxxxx[o5xx:nAT][H59XXXXXX],;
		aGxxxx[o5xx:nAT][H41XXX],;
		aGxxxx[o5xx:nAT][H42XXX],;
		TransForm(aGxxxx[o5xx:nAT][H27X    ],Tm(aGxxxx[o5xx:nAT][H27X    ],16,n7xxx)),;
		TransForm(aGxxxx[o5xx:nAT][H8MXXXXX],Tm(aGxxxx[o5xx:nAT][H8MXXXXX],16,n7xxx)),;
		TransForm(aGxxxx[o5xx:nAT][H8VXXXXX],Tm(aGxxxx[o5xx:nAT][H8VXXXXX],16,n7xxx)),;
		TransForm(aGxxxx[o5xx:nAT][H8WXXXXX],Tm(aGxxxx[o5xx:nAT][H8WXXXXX],16,n7xxx)),;
		TransForm(aGxxxx[o5xx:nAT][H8ZXXXXX],Tm(aGxxxx[o5xx:nAT][H8ZXXXXX],16,n7xxx)),;
		TransForm(aGxxxx[o5xx:nAT][H8VXXXX ],Tm(aGxxxx[o5xx:nAT][H8VXXXX ],16,n7xxx))}}
	ElseIf cPaisLoc $ "DOM|COS"
		o5xx:bLine 		:= { || {If(aGxxxx[o5xx:nAt,1]>0,o5x,If(aGxxxx[o5xx:nAt,1]<0,o6x,o1dxxx)),;
								aGxxxx[o5xx:nAT][H59XXXXXX],;
								aGxxxx[o5xx:nAT][H41XXX],;
								aGxxxx[o5xx:nAT][H42XXX],;
								aGxxxx[o5xx:nAT][H27X],;
								aGxxxx[o5xx:nAT][H8MXXXXX],;
								TransForm(aGxxxx[o5xx:nAT][H8VXXXXX],Tm(aGxxxx[o5xx:nAT][H8VXXXXX],16,n7xxx)),;
								aGxxxx[o5xx:nAT][H8VXXXX]}}
	Else
		o5xx:bLine 		:= { || {If(aGxxxx[o5xx:nAt,1]>0,o5x,If(aGxxxx[o5xx:nAt,1]<0,o6x,o1dxxx)),aGxxxx[o5xx:nAT][2],aGxxxx[o5xx:nAT][3],aGxxxx[o5xx:nAT][4],aGxxxx[o5xx:nAT][5],aGxxxx[o5xx:nAT][6],aGxxxx[o5xx:nAT][7]}}
	Endif

	If cPaisLoc $ 'MEX|PER'
		c11xxx:= POSICIONE("SED",1,xFilial("SED")+SE2->E2_NATUREZ ,"ED_OPERADT")
		//Valida Modalidad de operación
		If c11xxx == '1'
			c1txxxxxx:= SE2->E2_NATUREZ
			l7x := .F.
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Folder da forma de pago  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//Valores a entregar
	@ 003,004 To 030,n11xx Pixel Of  o3kxxxx:aDialogs[2]
	//"En esta instancia debe escojer el medio para el pago de las ordenes de pago"
	//", si desea escojer un medio diferenciado para alguno de los proveedores, posicionese en el mismo y  clicke en el boton"
	//"Pagos diferenciados"
	@ 007,008 SAY OemToAnsi(STR0080+STR0081+' "'+ STR0082+'"')    SIZE x2-y1,15 OF o3kxxxx:aDialogs[2] COLOR CLR_BLUE PIXEL


	@ 041,006 SAY  OemToAnsi(STR0207) Size 50,07  PIXEL of o3kxxxx:aDialogs[2]  //
	@ 041,048 MSGET c1txxxxxx	F3	"SED"	SIZE 50,07 Valid  a15xxxxxxx(1,c1txxxxxx,@cAxx,nZxxxxxx)  PIXEL of o3kxxxx:aDialogs[2]  WHEN l7x HASBUTTON

	If l10xxxxxx
		@ 053,004 To 180,n11xx Pixel Of  o3kxxxx:aDialogs[2] LABEL OemToAnsi(STR0083) //"Pagar con"
		@ 065,006  RADIO oIxxxx VAR nJxxxx 3D ;
		SIZE 120,10 ;
		ITEMS OemToAnsi(STR0085),OemToAnsi(STR0086); //"Debito diferido"###"Debito Inmediato"
		ON CHANGE { || nJxxxx+=1, A4xxxxxxx(nJxxxx -1,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@o19xxxxx) };
		OF o3kxxxx:aDialogs[2] Pixel
	Else
		@ 053,004 To 180,n11xx Pixel Of  o3kxxxx:aDialogs[2] LABEL OemToAnsi(STR0083) //"Pagar con"
		@ 065,006  RADIO oIxxxx VAR nJxxxx 3D ;
		SIZE 120,10 ;
		ITEMS OemToansi(STR0084), OemToAnsi(STR0085),OemToAnsi(STR0086); //"Cheque Pre-Impreso"###"Debito diferido"###"Debito Inmediato"
		ON CHANGE { || A4xxxxxxx(nJxxxx,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@o19xxxxx) };
		OF o3kxxxx:aDialogs[2] Pixel
	Endif

	@ 100,010 To 128,n11xx-5 Pixel Of  o3kxxxx:aDialogs[2] LABEL OemToAnsi(STR0087) //"Datos del titulo de pago"

	//Box para selecionar a data do debito do cheque pre-impresso
	@ 110,015 SAY o1nxxxxxx Var OemToAnsi(STR0088) SIZE 50,10 OF	o3kxxxx:aDialogs[2] PIXEL //"Fecha para el debito "
	@ 110,080 GET o2cxxxxxxx VAR d2dxxxxxxx Valid fIxxxxxxxxx(d1rxxxxxx)	SIZE 34,09 OF	o3kxxxx:aDialogs[2] PIXEL
	@ 110,015 SAY oAxxx VAR OemToAnsi(STR0089) SIZE 10,10 OF 	o3kxxxx:aDialogs[2] PIXEL //"Tipo "

	//Box para selecionar a data do debito do titulo de debito diferido
	@ 110,030 COMBOBOX oBxxx VAR c13xxxx ITEMS a14xxxx SIZE 50,50 OF 	o3kxxxx:aDialogs[2] PIXEL
	@ 110,090 SAY o1oxxxxxx VAR OemToAnsi(STR0088) SIZE 50,10 OF	o3kxxxx:aDialogs[2] PIXEL //"Fecha para el debito "
	@ 110,150 GET o1pxxxxxx VAR d1rxxxxxx Valid fIxxxxxxxxx(d1rxxxxxx)	SIZE 34,09 OF	o3kxxxx:aDialogs[2] PIXEL
	@ 115,200 CHECKBOX o10xxxx Var l1bxxxxxx	PROMPT OemToAnsi(STR0090) SIZE 80,16 PIXEL When (d1rxxxxxx==dDataBase) Of o3kxxxx:aDialogs[2] //"¨ Debitar los titulos ahora ? "

	//Box para escolher o titulo de debito Inmediato
	If cPaisLoc $ "DOM"
		lFa085aTot:=FIxxxxxxx(aGxxxx)
		If !lFa085aTot
			nTamEK:=(tamSx3("EK_TIPO")[1] -2)
			a16xxxx:={}
		AAdd(a16xxxx,"TF"+Space(nTamEK))
		Endif
		@ 110,030 COMBOBOX oCxxx VAR c15xxxx ITEMS a16xxxx  SIZE 50,50 OF 	o3kxxxx:aDialogs[2] PIXEL When (nJxxxx==3 .and. lFa085aTot)
	Else
		@ 110,030 COMBOBOX oCxxx VAR c15xxxx ITEMS a16xxxx  SIZE 50,50 OF 	o3kxxxx:aDialogs[2] PIXEL When (nJxxxx==3)
	Endif


	//Box com os dados do banco
	@ 140,010 To 170,n11xx-5 Pixel Of  o3kxxxx:aDialogs[2] LABEL OemToAnsi(STR0091) //"Banco"

	@ 147,016 SAY OemToAnsi(STR0091) 		 SIZE 19, 7 OF o3kxxxx:aDialogs[2] PIXEL //"Banco"
	@ 147,070 SAY OemToAnsi(STR0092) 		 SIZE 25, 7 OF o3kxxxx:aDialogs[2] PIXEL //"Agencia"
	@ 147,125 SAY OemToAnsi(STR0093) 		 SIZE 20, 7 OF o3kxxxx:aDialogs[2] PIXEL //"Cuenta"

	@ 155,016 MSGET cNxxxx		F3 "SA6" Picture "@S4"    Valid CarregaSa6(@cNxxxx,@c1axxxxx,@cOxxxx,.F.) 	.And. (ExistCpo("SA6",cNxxxx+c1axxxxx+cOxxxx ) .and. IF(lAxxxxxx(0,c15xxxx,cNxxxx,nJxxxx),.T.,.T.) .Or.Empty(cNxxxx  )) .And. If(CCBLOCKED(cNxxxx,c1axxxxx,cOxxxx),.F.,.T.) SIZE 12, 10 OF o3kxxxx:aDialogs[2] PIXEL HASBUTTON
	@ 155,070 MSGET c1axxxxx	Picture "@S5"             Valid CarregaSa6(@cNxxxx,@c1axxxxx,@cOxxxx,.F.)	.And. (ExistCpo("SA6",cNxxxx+c1axxxxx+cOxxxx ).Or.Empty(c1axxxxx)) .And. If(CCBLOCKED(cNxxxx,c1axxxxx,cOxxxx),.F.,.T.) SIZE 20, 10 OF o3kxxxx:aDialogs[2] PIXEL
	@ 155,125 MSGET cOxxxx		Picture "@S10"            Valid CarregaSa6(@cNxxxx,@c1axxxxx,@cOxxxx,.F.)	.And. (ExistCpo("SA6",cNxxxx+c1axxxxx+cOxxxx ).Or.Empty(cOxxxx)) .And. If(CCBLOCKED(cNxxxx,c1axxxxx,cOxxxx),.F.,.T.) SIZE 45, 10 OF o3kxxxx:aDialogs[2] PIXEL

	If cPaisLoc == "MEX" .And. c1kxxxxxx <> "493" .and. SEK->(FieldPos("EK_DCONCEP")) > 0
		@ 185,005 To 225,n11xx Pixel Of  o3kxxxx:aDialogs[2] LABEL OemToAnsi(STR0258) //"Banco"
		@ 200,010 MSGET cExxx		Picture "@"    Valid Len(cExxx) <= 255 .and. !Vazio() SIZE n11xx - 15, 20 OF o3kxxxx:aDialogs[2] PIXEL
	EndIf
	A4xxxxxxx(nJxxxx,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,,,,,,,,,,,,,,,,,,,,,,,,@n14xx)

	o4xx:lMaximized := .T.
	o3kxxxx:Align := CONTROL_ALIGN_ALLCLIENT
	o5xx:Align := CONTROL_ALIGN_ALLCLIENT
	ACTIVATE MSDIALOG o4xx  CENTERED ON INIT (EnchoiceBar(o4xx,{|| If(a3xxxxxxx(@nPxx,a3xx,c1txxxxxx,@a1qxxxxxx,n28xxxxxxx),o4xx:End(),)},{ || (nPxx := 0,F1bxxxxxxx(SE2->E2_FILIAL+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM),o4xx:End())},,a3ixxxxx))
EndIf
If l8x
   SetKey(VK_F4,)
Endif

If ExistBLock('F85TELAOP')
	ExecBlock('F85TELAOP',.F.,.F.,{nPxx})
Endif

Return (nPxx == 1)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a3xxxxxxx ºAutor  ³Bruno Sobieski      º Data ³  08.01.01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Validacao da tela principal.                                º±±
±±º          ³Verifica a forma de pagamento dos titulos. Deve ser informadaº±±
±±º			 ³uma forma de pagamento diferenciada para cada um dos titulos,º±±
±±º			 ³e ou um pagamento generico para um ou mais titulos que nao	º±±
±±º			 ³estiverem na condicao de pago diferenciado.                 	º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                    º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function a3xxxxxxx(nPxx,a3xx,c1txxxxxx,a1qxxxxxx,n28xxxxxxx)
Local l1gxxx := .T., lOxx := .T.
Local l31xxxxxx := .F.
Local a3kxxxxx	:= {}
Local a3lxxxxx	:= {}
Local a3mxxxxx	:= {}
Local n32xxxxxx	:= 0
Local nA 		:= 0
Local nB 		:= 0
Local nC 		:= 0
Local aKxxxxxx:={}
Local aLxxxxxx:={}
Local aMxxxxxx:={}
Local nX:=1
Local c3nxxxxx   := SuperGetMv("MV_CALCITF",.F.,"2")
Local c32xxxx
Local l33xxxx	:= .F.
Local c34xxxx
Local n15xx
Local n33xxxxxx
Local a10xx   	:= {}
Local aQxx    	:= {}
Local l35xxxx 	:= .F.
Local c36xxxx 	:= ""
Local c37xxxx 	:= ""
Local n38xxxx 	:= 0
Local c1hxxx  	:= ""
Local c3oxxxxx	:= "RET"
Local l39xxxx	:= .F.
Local l3pxxxxx 	:= .F.
Local cNumCert	:= ""
Local l35xxxx	:= .F.
Local c34xxxxxx := ""
Local d35xxxxxx := Ctod("//")
Local l3qxxxxx  := FindFunction("ModelF999") .And. FindFunction("VlTudoF999") .And. ModelF999()
Local c3axxxx 	:= ""

If Len(a1qxxxxxx)==0
	For nX:=1 to n29xxxxxxx
		Aadd(a1qxxxxxx,{0,""})
	Next
Else
	SEF->(MsUnlock())
	a1qxxxxxx:={}
	For nX:=1 to n29xxxxxxx
		Aadd(a1qxxxxxx,{0,""})
	Next
Endif

If l3qxxxxx .And. !l1lxxxxxx
	lOxx := VlTudoF999(.F.,a3xx)
EndIf

For nx:=1 to Len(a3xx)
	If  a3xx[nx][3]==NIL .Or. a3xx[nx][3][1]==4 .And. a3xx[nx][3][5] > 0
		If nX<= Len(aGxxxx) .And. aGxxxx[nX][1] == 1
         	l1gxxx:=.F.
        EndIf
    EndIf
Next

SA6->(DbSetOrder(1))
For nA := 1 To Len(a3xx)
	If (aGxxxx[nA][H5CXXXXXX] < 0)
		l31xxxxxx := .T.
		Exit
	EndIf
Next nA


//Caso nao tenha sido informado o banco e o exista retencao de IVA
//deve ser liberada a gravacao...
If lOxx
	If !l1gxxx
	   //Caso o saldo da OP seja igual a zero(situacao: o total das PAs equivale ao total
	   //das NFs a pagar) nao deve validar se foi digitado o banco, ou seja, se o saldo
	   //para qq. fornecedor for maior a zero, deve validar o banco
	   l1gxxx := .T.
	   For nA := 1 to Len(aGxxxx)
	      If (aGxxxx[nA][H5CXXXXXX] > 0)
	         l1gxxx  := .F.
	         Exit
	      EndIf
	   Next nA
	EndIf
	If  !l1gxxx .And. Empty(cNxxxx+c1axxxxx+cOxxxx)
		Help("",1,"BCOBRANCO")
		lOxx := .F.
	ElseIf !l1gxxx .And. !SA6->(DbSeek(xFilial()+cNxxxx+c1axxxxx+cOxxxx))
		Help("",1,"BCONAOCAD")
		lOxx := .F.
	ElseIf n29xxxxxxx < 1 // nao se selecionou nenhum fornecedor (titulos)
		Help("",1,"SEMORDPAG")
		lOxx := .F.
	ElseIf l31xxxxxx
		Help("",1,"NEGATIVO")
		lOxx := .F.
	Else
		nPxx := 1
		If nQxxxxxx>1  //Verificar se todas as OP's possuem fornecedor
		   nG:=1
		   nN:=Len(aGxxxx)
		   While nG<=nN .and. nPxx==1
		         If aGxxxx[nG][H26X]==1
	                If Empty(aGxxxx[nG][H41XXX])
		               nPxx:=0
		            Endif
		         Endif
		         nG++
		   Enddo
		   If nPxx==0
		      MsgAlert(OemToAnsi(STR0141))  //"Existem pagamentos sem fornecedor. Selecione o fornecedor com F4."
		      lOxx := .F.
		   Endif
		Endif
	Endif
Endif

If lOxx .and. a3xx[1][3] == Nil .and. (!l1gxxx .OR. !Empty(cNxxxx))
   lOxx:=lAxxxxxx(0,c15xxxx,cNxxxx,nJxxxx)
Endif
If lOxx .And. ( FindFunction( "UsaSeqCor" ) .And. UsaSeqCor() )
	c26xxxxxxx := CTBAVerDia()
EndIf

If lOxx .And. ExistBLock('A085TUDOK')
	lOxx	:=	ExecBlock('A085TUDOK',.F.,.F.,aClone(a3xx))
Endif
If lOxx .and. cPaisLoc$"PER|DOM|COS" .and. Empty(c1txxxxxx) .and. AllTrim(c3nxxxxx) == "1"
   MsgAlert(STR0218)//"O campo Natureza é obrigatório!"
   lOxx	:=	.F.
Endif
//Validación para verificar que se informe el campo de Naturaleza/ Modalidad en países Hub Sur
If lOxx .And. Empty(c1txxxxxx) .And. cPaisloc $ "PAR|URU|CHI|BOL"
	For nA := 1 to Len(aGxxxx)
		If a3xx[nA][3] <> Nil .and. lOxx
			MsgAlert(STR0218)//"O campo Natureza é obrigatório!"
			lOxx := .F.
			nA := Len(aGxxxx)
		EndIf
	Next
EndIf

// Valida a numeração de certificados de retenção de IVA. O numero do certificado deverá pertencer a um intervalo
// cadastrado na tabela SFP(controle de formularios) e deverá ter data de vencimento válida
If lOxx .And. cPaisloc == "PAR"
	a10xx   := GetArea()
	aQxx    := SFP->(GetArea())
	/*l35xxxx := .F.
	c36xxxx := ""
	c37xxxx := ""
	n38xxxx := 0
	c1hxxx  := ""
	c3oxxxxx:= "RET"*/

	For nA := 1 to Len(aGxxxx)
    	If DesTrans(aGxxxx[nA][H8SXXXXX]) > 0 .OR. DesTrans(aGxxxx[nA][H8YXXXX]) > 0
      		l39xxxx:= .T.
		EndIf
	Next nA

	If l39xxxx
		DbSelectArea("SX5")
		IF !MsSeek(xFilial("SX5")+"99"+"IVA",.F.)
			cNumCert := PadL( "1", TamSX3( "FE_NROCERT" )[1], "0" )
		Else
			cNumCert := StrZero( Val( X5DESCRI() ) + 1, TamSX3( "FE_NROCERT" )[1] )
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿

		//³ Busca posicao da descricao da especie da nota no combo da tabela SFP (1=NF;2=NCI;3=NDI;4=NCC;5=NDC)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		c3axxxx := Alltrim(GETSX3CACHE("FP_ESPECIE", "X3_CBOX"))
		n38xxxx	:= At(AllTrim(c3oxxxxx),c3axxxx)
		c1hxxx	:= Substr(c3axxxx,n38xxxx-2,1)

		DbSelectArea("SFP")
		DbSetOrder(6)
		If DbSeek(xFilial("SFP") + cFilAnt + c1hxxx)

			c36xxxx := FP_NUMINI
			c37xxxx := FP_NUMFIM
			l3pxxxxx:= If ((SFP->(FieldPos("FP_TIPOFOR")))>0,.T.,.F.)

			While FP_FILIAL+FP_FILUSO+FP_ESPECIE == xFilial("SFP")+cFilAnt+c1hxxx
				If Val(cNumCert) >= Val(FP_NUMINI) .And. Val(cNumCert) <= Val(FP_NUMFIM) .And. dDataBase <= FP_DTAVAL
					l35xxxx := .T.
					c34xxxxxx := SFP->FP_CAI
					d35xxxxxx:= SFP->FP_DTAVAL
					Exit
				EndIf
				SFP->(dbSkip())
			End

			If !l35xxxx
				lOxx := .F.
				MsgAlert(STR0220 + AllTrim(cNumCert) + ") " + STR0221,STR0223)
			EndIf

		Else
			lOxx := .F.
			MsgAlert(STR0222 ,STR0223)
		EndIf
		RestArea(aQxx)
		RestArea(a10xx)
	EndIF
EndIf

If lOxx .And. (nJxxxx<=1 .And. cPaisLoc $ "DOM|EQU")
	c34xxxx	:=	Alias()
	If Select("TMPSEF")>0
		TMPSEF->(DbCloseArea())
	Endif

	c32xxxx	:="SELECT EF_CART,EF_TALAO,EF_PREFIXO,EF_NUM,EF_STATUS,EF_LIBER,R_E_C_N_O_ "
	c32xxxx	+="FROM "+RETSQLNAME("SEF")+" WHERE EF_FILIAL='"+xFILIAL("SEF")+"' AND EF_CART='P' AND "
	c32xxxx	+="EF_BANCO='"+cNxxxx+"' AND EF_AGENCIA='"+c1axxxxx+"' AND EF_CONTA='"+cOxxxx+"' AND EF_STATUS='00' AND EF_LIBER='S' "
	c32xxxx	+="AND D_E_L_E_T_ = '' ORDER BY EF_CART,EF_TALAO,EF_PREFIXO,EF_NUM "
	c32xxxx	:= ChangeQuery(c32xxxx)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,c32xxxx), "TMPSEF", .T., .T.)

	DbSelectArea("TMPSEF")
	TMPSEF->(DbGoTop())
	n15xx := 0
	While !TMPSEF->(EOF())
	   n33xxxxxx	:=	TMPSEF->R_E_C_N_O_
	   SEF->(DbGoTo(n33xxxxxx))
	   If !EMPTY(SEF->EF_TALAO) .and. !EMPTY(SEF->EF_NUM) .and. SEF->EF_STATUS=="00" .and. SEF->EF_LIBER=="S" .and. SEF->(DbRlock(n33xxxxxx))
   		If n15xx<=Len(a1qxxxxxx)
   			a1qxxxxxx[(n15xx+1)][1]:=n33xxxxxx
   			a1qxxxxxx[(n15xx+1)][2]:=SEF->EF_NUM
				n15xx++
				If n15xx=Len(a1qxxxxxx)
					l33xxxx := .T.
					Exit
	   		Endif
   		Endif
   	Endif
   	TMPSEF->(DbSkip())
   Enddo
   If !l33xxxx
   	If Len(a1qxxxxxx)>1
   		MsgAlert(STR0225) //"Não ha quantidade suficiente de cheques disponiveis para os pagamentos!"
   		SEF->(MsUnlock())
   	Else
	   	MsgAlert(STR0226)  //"Não foi encontrado cheque disponivel para este pagamento!"
	   Endif
   	TMPSEF->(DbCloseArea())
   	lOxx:=.F.
   Endif
   DbSelectArea(c34xxxx)
Endif

If lOxx .And. existBlock("F85ASDBCO")
	lOxx:= ExecBlock("F85ASDBCO",.F.,.F.,{cNxxxx,c1axxxxx,cOxxxx,n28xxxxxxx})
EndIf

If lOxx .And. cPaisLoc == "MEX" .And. c1kxxxxxx <> "493"
	If SEK->(FieldPos("EK_DCONCEP")) > 0 .And. Empty(cExxx)
	   Help("",1,"EK_DCONCEP")
	   lOxx := .F.
	Endif
EndIf
Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³A4xxxxxxx ºAutor  ³Bruno Sobieski      º Data ³  18.10.00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Atualiza os enable/disable dos objetos da tela              º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A4xxxxxxx(nJxxxx, oBxxx, oCxxx,  o1pxxxxxx,  o2cxxxxxxx, o10xxxx, o1nxxxxxx, o1oxxxxxx, oAxxx, oRxx, o1ixxx,  o16xx, o1jxxx, o3rxxxxx, o1kxxx,n13xxx,o1lxxx,nSxx,oTxx,n3sxxxxx,o3txxxxx,o9xxx,o19xxxxx,o3uxxxxx,o1mxxx,n1nxxx,o3bxxxx,n2cxxxx,o3vxxxxx,n3wxxxxx,o3yxxxxx,n2bxxxxx,n14xx,l3cxxxx)
Local l17xx
Default n14xx 	 := 0
Default l3cxxxx := .F.

If lBxxxx == Nil
	lBxxxx := (GetNewPar("MV_RETPA","N") == "S")
EndIf

If nJxxxx == 0 .and. cPaisLoc $ "EQU|DOM|COS"
	oBxxx:Hide()
	oCxxx:Hide()
	o1oxxxxxx:Hide()
	o1pxxxxxx:Hide()
	o10xxxx:Hide()
	oAxxx:Hide()
	o1nxxxxxx:Hide()
	o2cxxxxxxx:Hide()
	If oRxx <> Nil
		oRxx:Hide()
		If o1ixxx	<>	Nil
			o1ixxx:Hide()
			o16xx:Hide()
		Endif
		If o19xxxxx <>	Nil
			o19xxxxx :Hide()
		EndIf
		If oYxxxxx <>	Nil
			oYxxxxx  :Hide()
		Endif
		oRxx:Hide()
		o1jxxx:Enable()
		o3rxxxxx:Enable()
		o1kxxx:Enable()
	Endif
	If o9xxx  <>	Nil
		o9xxx:Hide()
	EndIf
	If o3uxxxxx <> Nil
		o3uxxxxx:Hide()
	Endif
	If o1lxxx	<>	Nil
		o1lxxx:Enable()
		o1lxxx:Refresh()
		If lBxxxx
			If o3txxxxx <> Nil
				o3txxxxx:Refresh()
			Endif
			If oTxx <> Nil
				oTxx:Refresh()
			Endif
			If o1mxxx <> Nil
				o1mxxx:Refresh()
			Endif
			If o3bxxxx <> Nil
				o3bxxxx:Refresh()
			Endif
		Endif
	Endif
Elseif nJxxxx == 1 .And. !l10xxxxxx
	oAxxx:Hide()
	oBxxx:Hide()
	oCxxx:Hide()
	o1oxxxxxx:Hide()
	o1pxxxxxx:Hide()
	o10xxxx:Hide()
	o1nxxxxxx:Show()
	o2cxxxxxxx:Show()
	o2cxxxxxxx:Enable()
	If oRxx <> Nil
		oRxx:Hide()
		If o1ixxx	<>	Nil
			o1ixxx:Hide()
			o16xx:Hide()
		Endif
		If o19xxxxx <>	Nil
			o19xxxxx :Hide()
		EndIf
		If oYxxxxx <>	Nil
			oYxxxxx  :Hide()
		Endif
		oRxx:Hide()
		o1jxxx:Enable()
		o3rxxxxx:Enable()
		o1kxxx:Enable()
	Endif

	If o9xxx  <>	Nil
		o9xxx:Hide()
	EndIf
	If o3uxxxxx <> Nil
		o3uxxxxx:Hide()
	Endif
	If o1lxxx	<>	Nil
		o1lxxx:Enable()
		o1lxxx:Refresh()
		If lBxxxx .Or. (cPaisLoc == "ARG" .And. !lBxxxx .And. l5hxxxx)
			If cPaisLoc == "PER"
				o3yxxxxx:Refresh()
			EndIf
			If o3txxxxx <> Nil
				o3txxxxx:Refresh()
			Endif
			If oTxx <> Nil
				oTxx:Refresh()
			Endif
			If o1mxxx <> Nil
				o1mxxx:Refresh()
			Endif
			If o3bxxxx <> Nil
				o3bxxxx:Refresh()
			Endif
		Endif
	Endif
	If n14xx>0
  	   l17xx:=lAxxxxxx(0,c15xxxx,SA6->A6_COD,nJxxxx)
	Endif
ElseIf (nJxxxx == 2 .And. !l3cxxxx .And. !l10xxxxxx) .Or. (l10xxxxxx .And. nJxxxx == 1)
	oAxxx:Show()
	oBxxx:Show()
	oBxxx:Enable()
	o1oxxxxxx:Show()
	o1pxxxxxx:Show()
	o1pxxxxxx:Enable()
	If !(cPaisLoc $ "DOM")
		o10xxxx:Show()
		o10xxxx:Enable()
	Else
		o10xxxx:Hide()
	Endif
	oCxxx:Hide()
	o1nxxxxxx:Hide()
	o2cxxxxxxx:Hide()
	If o9xxx  <>	Nil
		o9xxx:Hide()
	EndIf
	If o3uxxxxx <> Nil
		o3uxxxxx:Hide()
	Endif

	If oRxx <> Nil
		oRxx:Hide()
		If o1ixxx	<>	Nil
			o1ixxx:Hide()
			o16xx:Hide()
		Endif
		If o19xxxxx <>	Nil
			o19xxxxx :Hide()
		EndIf
		If oYxxxxx <>	Nil
			oYxxxxx  :Hide()
		EndIf

		o1jxxx:Enable()
		o3rxxxxx:Enable()
		o1kxxx:Enable()
	Endif
	If o1lxxx	<>	Nil
		o1lxxx:Enable()
		o1lxxx:Refresh()
		If lBxxxx  .Or. (cPaisLoc == "ARG" .And. !lBxxxx .And. l5hxxxx)
			If cPaisLoc <> "PER" .AND. !(cPaisLoc $ "DOM|COS") .And. o3txxxxx != Nil
				o3txxxxx:Refresh()
			ENDIF
			If oTxx <> Nil
				oTxx:Refresh()
			EndIF
		Endif
	Endif
	If n14xx>0
  	   l17xx:=lAxxxxxx(0,c15xxxx,SA6->A6_COD,nJxxxx)
	Endif
ElseIf (nJxxxx == 3 .And. !l3cxxxx .And. !l10xxxxxx) .Or. (l10xxxxxx .And. nJxxxx == 2)
	oAxxx:Show()
	oCxxx:Show()
	oCxxx:Enable()
	oBxxx:Hide()
	o1nxxxxxx:Hide()
	o1pxxxxxx:Hide()
	o10xxxx:Hide()
	o1oxxxxxx:Hide()
	o2cxxxxxxx:Hide()
	If o3uxxxxx <> Nil
		o3uxxxxx:Hide()
	Endif
	If oRxx <> Nil
		oRxx:Hide()
		If o19xxxxx <>	Nil
			o19xxxxx:Hide()
		EndIf
		If oYxxxxx <>	Nil
			oYxxxxx  :Hide()
		EndIf
		If o1ixxx	<>	Nil
			o1ixxx:Hide()
			o16xx:Hide()
		Endif
		o1jxxx:Enable()
		o3rxxxxx:Enable()
		o1kxxx:Enable()
	Endif
	If o9xxx  <>	Nil
		o9xxx:Hide()
	EndIf
	If o1lxxx	<>	Nil
		o1lxxx:Enable()
		o1lxxx:Refresh()
		If lBxxxx  .Or. (cPaisLoc == "ARG" .And. !lBxxxx .And. l5hxxxx)
			If cPaisLoc <> "PER" .AND. !(cPaisLoc $ "DOM|COS") .And. o3txxxxx != Nil
				o3txxxxx:Refresh()
			ENDIF
			If oTxx <> Nil
				oTxx:Refresh()
			EndIf
		Endif
	Endif
	If n14xx>0
  	   l17xx:=lAxxxxxx(0,c15xxxx,SA6->A6_COD,nJxxxx)
	Endif
ElseIf nJxxxx == 4 .Or. (l10xxxxxx .And. nJxxxx == 3)
	oAxxx:Hide()
	oCxxx:Hide()
	oBxxx:Hide()
	o1nxxxxxx:Hide()
	o1pxxxxxx:Hide()
	o10xxxx:Hide()
	o1oxxxxxx:Hide()
	o2cxxxxxxx:Hide()
	If o19xxxxx <>	Nil  .and. !lBxxxx
		o19xxxxx  :Hide()
	EndIf
	If o19xxxxx <>	Nil .and. lBxxxx
		o19xxxxx :Show()
	EndIf
	If o3uxxxxx <> Nil .and. lBxxxx
		o3uxxxxx:Show()
	Endif
	o1jxxx:Disable()
	o3rxxxxx:Disable()
	o1kxxx:Disable()
	If o1ixxx	<>	Nil
		o1ixxx:Show()
		o16xx:Show()
	Endif
	If oRxx  <>	Nil .And. lBxxxx
		oRxx:Show()
	EndIf
	If o9xxx  <>	Nil .And. lBxxxx
		o9xxx:Show()
	EndIf
	If o1lxxx	<>	Nil
		If cPaisLoc $ "ARG|ANG|PER|DOM|COS"
			If lBxxxx .Or. (cPaisLoc == "ARG" .And. !lBxxxx .And. l5hxxxx)
				o1lxxx:Enable()
				o1lxxx:Refresh()
				If o3txxxxx != Nil
					o3txxxxx:Refresh()
				EndIf
				If oTxx <> Nil
					oTxx:Refresh()
				EndIf
			Else
				n13xxx	:=	0
				o1lxxx:Disable()
				o1lxxx:Disable()
				o1lxxx:Refresh()
			Endif
		Else
			If o3txxxxx <> Nil
				o3txxxxx:Refresh()
			EndIf
			If oTxx <> Nil
				oTxx:Refresh()
			EndIf
			If o1lxxx <> Nil
				o1lxxx:Enable()
				o1lxxx:Refresh()
			EndIf

		Endif
	Endif
Endif
n14xx++
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F2xxxxxx  ºAutor  ³Bruno Sobieski      º Data ³  18.10.00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Altera os dados da Ordem de pago.                           º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F2xxxxxx(a18xx,aIxx,nMxx,a3xx,oUxx,aGxxxx,n28xxxxxxx,o2bxxxxxxx,o5xx,n29xxxxxxx,o2axxxxxxx,a19xx)
Local nX,nA,nP,nC,nY,nZ
Local n2cxxxx	:= 0	,n3dxxxx	:=	0,n3exxxx	:= 0,n1oxxx	:=	0,n1nxxx	:=	0,n3zxxxxx := 0,n1pxxx := 0, n3fxxxx	:=	0
Local n3wxxxxx  := 0    ,n3gxxxx    := 0 ,n3hxxxx   := 0, n3ixxxx := 0, n3jxxxx := 0
Local c2mxxxxx	:= ""
Local cKxxx		:= ""
Local o4xx,o36xxxxxx
Local l37xxxxxx	:=	.F.
Local o3kxxxx,o3lxxxx,o3mxxxx,o1mxxx,o3bxxxx,o40xxxxx,o1qxxx,oIxxxx,o3vxxxxx,o3nxxxx,o3oxxxx,o3pxxxx,o3qxxxx,nJxxxx:=If(!(cPaisLoc $ "EQU|DOM|COS"),1,0)
Local a1axx
Local nVxxxx := 0,n1bxx := 0, nUxxxx := 0
Local a3rxxxx	:=	aClone(a3xx[nMxx])
Local o41xxxxx
Local nVxx
Local l1cxx := .F.
Local b38xxxxxx	:=	{|| A9xxxxxxxxxx(@n2cxxxx,@n3dxxxx,@n1nxxx,@n3zxxxxx,@n3wxxxxx,@n3gxxxx,o3bxxxx,o3lxxxx,o1mxxx,o40xxxxx,o3vxxxxx,o3nxxxx,@n1pxxx,o1qxxx,@n3fxxxx,o3oxxxx,o3mxxxx,@n3hxxxx,o3qxxxx,@n3ixxxx)}
Local a35xxxxxxx	:=	{} 	//Variavel para guardar os descontos por item se o campo
 							//E2_DESCONT nao estiver em uso. O valor é necessario
 							//PAra calculo de retencoes. BRuno
Local n3sxxxx := 0, n9xxxxx := 0
Local a2fxxxxxxx :=	{}
Local a3txxxx := {} // Retorno do PONTO DE ENTRADA (A085AOPHEAD)
Local n3uxxxx := 0  //ANGOLA
Local nVxxxxxxxxxx := 0.00
Local n39xxxxxx := 0.00
Local c11xxx:=''
Local c3vxxxx := ""
Local c3wxxxx := ""
Local c3yxxxx := ""
Local c3zxxxx := ""
Local n40xxxx := 0
Local n41xxxx := 0
Local n42xxxx := 0
Local n43xxxx := 0
Local a42xxxxx	:= {}
Local aZxxxxx := {}
Local a44xxxx := {}
Local c43xxxxx:= ""
Local n9x	  := 0


//Estas variáveis são STATIC para melhorar a performance, pois podem
//ser carregadas so uma vez por sessao
Static aWxx
Static n3axxxxxx	:=	0,	n36xxxxxxx	:=	0, n3bxxxxxx	:=	0, n3cxxxxxx := 0,n44xxxxx :=0
Static n45xxxxx := 0
Private	o46xxxxx,n47xxxxx:=0,n48xxxxx	:=	0,n49xxxxx	:=	0,n45xxxx:=0
Private	o46xxxx ,n47xxxx :=0,o4axxxxx ,o4bxxxxx
Private l48xxxx		:= .T.
Private	a1dxx		:= {}
Private a1rxxx		:= {}
Private b49xxxx		:= {||}
Private n4cxxxxx	:= 0
Private cCadastro := Upper(STR0008) //Modificar

If cPaisLoc $ 'MEX|PER'
	c11xxx:= POSICIONE("SED",1,xFilial("SED")+SE2->E2_NATUREZ ,"ED_OPERADT")
	//Valida Modalidad de operación
	If c11xxx == '1'
		MSGALERT(STR0262, "") //"No se pueden modificar las Órdenes de Pago de tipo Anticipo."
		Return
	EndIf
EndIf

//VER TRATAMENTO ANGOLA
If cPaisLoc $ "URU|BOL|PTG"
	b49xxxx	:=	{ || 	a3rxxxx	:=	a6xxxxxxxx(nMxx,a3xx,n3axxxxxx,n44xxxxx,@n2cxxxx,@o3bxxxx,@n1nxxx,@o1mxxx,;
				   		@n3dxxxx,@o3lxxxx,@n3exxxx,@o3mxxxx,a35xxxxxxx,@n3zxxxxx,@o40xxxxx,;
					   	@n3wxxxxx,@o3vxxxxx,@n3gxxxx,@o3nxxxx,@n47xxxxx,@o46xxxxx,,,,@n1pxxx,@o1qxxx,@n3fxxxx,@o3oxxxx,n4cxxxxx)}
ElseIf cPaisLoc $ "ANG"
	b49xxxx	:=	{ || 	a3rxxxx	:=	a6xxxxxxxx(nMxx,a3xx,n3axxxxxx,n44xxxxx,@n2cxxxx,@o3bxxxx,@n1nxxx,@o1mxxx,;
				   		@n3dxxxx,@o3lxxxx,@n3exxxx,@o3mxxxx,a35xxxxxxx,@n3zxxxxx,@o40xxxxx,;
					   	@n3wxxxxx,@o3vxxxxx,@n3gxxxx,@o3nxxxx,@n47xxxxx,@o46xxxxx,,,,/*@n1pxxx*/,/*@o1qxxx*/,/*@n3fxxxx*/,/*@o3oxxxx*/,/*n4cxxxxx*/,n3uxxxx,o3pxxxx)}
ElseIf cPaisLoc $ "PAR"
	b49xxxx	:=	{ || 	a3rxxxx	:=	a6xxxxxxxx(nMxx,a3xx,n3axxxxxx,n44xxxxx,@n2cxxxx,@o3bxxxx,@n1nxxx,@o1mxxx,;
				   		@n3dxxxx,@o3lxxxx,@n3exxxx,@o3mxxxx,a35xxxxxxx,@n3zxxxxx,@o40xxxxx,;
					   	@n3wxxxxx,@o3vxxxxx,@n3gxxxx,@o3nxxxx,@n47xxxxx,@o46xxxxx,,,,;
					   	@n1pxxx,@o1qxxx,/*@n3fxxxx*/,/*@o3oxxxx*/,/*n4cxxxxx*/,n3uxxxx,o3pxxxx,@n3hxxxx,o3qxxxx,@n3ixxxx)}

ElseIf cPaisLoc $ "PER|EQU|DOM|COS"
	b49xxxx	:=	{ || 	a3rxxxx	:=	a6xxxxxxxx(nMxx,a3xx,n3axxxxxx,n44xxxxx,@n2cxxxx,@o3bxxxx,@n1nxxx,@o1mxxx,;
				   		@n3dxxxx,@o3lxxxx,@n3exxxx,@o3mxxxx,a35xxxxxxx,@n3zxxxxx,@o40xxxxx,;
					   	@n3wxxxxx,@o3vxxxxx,@n3gxxxx,@o3nxxxx,@n47xxxxx,@o46xxxxx,,,,;
					   	/*@n1pxxx*/,/*@o1qxxx*/,/*@n3fxxxx*/,/*@o3oxxxx*/,/*n4cxxxxx*/,n3uxxxx,o3pxxxx,@n3hxxxx,o3qxxxx,@n3ixxxx)}

Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializar o a4axxxx e o a1dxx do folder 1.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nA:= 1 To Len(a18xx)
	nX := ASCAN(a19xxxx,{|x|  x[1] == a18xx[nA][1]+ a18xx[nA][2] +a18xx[nA][9] + a18xx[nA][10] + a18xx[nA][11] + a18xx[nA][12] })
	If nX = 0
		Aadd(a19xxxx,{a18xx[nA][1]+ a18xx[nA][2] +a18xx[nA][9] + a18xx[nA][10] + a18xx[nA][11] + a18xx[nA][12],{0,a18xx[nA][17]},{0,a18xx[nA][22]}})
		nX := LEN(a19xxxx)
	Endif
	a18xx[nA][17] :=   a19xxxx[nX][2][1]
	a18xx[nA][22] :=   a19xxxx[nX][3][1]
Next nA

//Se o a4axxxx nao foi definido ainda, defino ele aqui SO UMA VEZ POR SESSAO. Bruno
If a1bxxxxx	==	Nil
	a1bxxxxx :=	{}
	aWxx		:=	{}
	//Se o usuario tem acesso ao campo e esta em uso incluir o campo em primeiro lugar
	//para permitir mudar o valor por pagar. Bruno

	c43xxxxx:= "E2_PAGAR"
	a44xxxx := L20xxxxxxx(c43xxxxx) 
	//a44xxxx[x] -->  x = 1 Picture | x = 2 Tama�o | x = 3 Decimal | x = 4 Valid | x = 5 Usado | x = 6 Tipo | x = 7 Context | x = 8 F3 | x = 9 Arquivo | x = 10 Nivel | x = 11 cbox   
	If len(a44xxxx) > 0 .And. X3Uso(a44xxxx[5])  .And. cNivel >= a44xxxx[10] 
		
		AADD(a1bxxxxx,{ Alltrim(FWX3Titulo(c43xxxxx)), c43xxxxx, a44xxxx[1],;
		 a44xxxx[2],  a44xxxx[3], "FBxxxxxxxx()",;
		 a44xxxx[5],  a44xxxx[6],  a44xxxx[9],  a44xxxx[7] } )

		Aadd(aWxx,c43xxxxx)

		AADD(a1bxxxxx,{ OemToAnsi(STR0174) , "NVLMDINF", a44xxxx[1],;
		a44xxxx[2], a44xxxx[3], "F5xxxxxx()",;
		a44xxxx[5], a44xxxx[6], a44xxxx[9], a44xxxx[7] } )

		Aadd(aWxx,"NVLMDINF")
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para customizar³
	//³as colunas na opcao Modificar OP³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("F085HEAD")
		a3txxxx	:=	ExecBLock("F085HEAD",.F.,.F.)
	Endif
	//Carregar os demais campos no a4axxxx
	aZxxxxx := FWSX3Util():GetAllFields("SE2")
	For n9x := 1 to Len(aZxxxxx)
		
		c43xxxxx:= Alltrim(aZxxxxx[n9x])
		a44xxxx := L20xxxxxxx(c43xxxxx)
		//a44xxxx[x] -->  x = 1 Picture | x = 2 Tama�o | x = 3 Decimal | x = 4 Valid | x = 5 Usado | x = 6 Tipo | x = 7 Context | x = 8 F3 | x = 9 Arquivo | x = 10 Nivel | x = 11 cbox  
	
		If (X3Uso(a44xxxx[5]).And. cNivel >=  a44xxxx[10] .And. c43xxxxx <> "E2_PAGAR" .And. (cPaisLoc == 'ARG' .Or. c43xxxxx != "E2_CODAPRO"));
		 	.Or. c43xxxxx == "E2_MULTA" .Or. c43xxxxx == "E2_JUROS" .Or. c43xxxxx == "E2_DESCONT" .or. c43xxxxx == "E2_VLBXPAR" .Or. !Empty(AScan( a3txxxx, { |x| x == c43xxxxx } ))
			
			aAdd(a1bxxxxx,{ Alltrim(FWX3Titulo(c43xxxxx)), c43xxxxx, a44xxxx[1] ,a44xxxx[2], a44xxxx[3], a44xxxx[4],a44xxxx[5], a44xxxx[6], a44xxxx[9], a44xxxx[7] })
			
			If c43xxxxx =="E2_JUROS"
				n3axxxxxx	:=	Len(a1bxxxxx)
				Aadd(aWxx,c43xxxxx)
			ElseIf c43xxxxx == "E2_MULTA"
				n3cxxxxxx := Len(a1bxxxxx)
				Aadd(aWxx,c43xxxxx)
			ElseIf c43xxxxx=="E2_DESCONT"
				n44xxxxx	:=	Len(a1bxxxxx)
				If cPaisLoc  != "URU"
					aAdd(aWxx,c43xxxxx)
				EndIf
			ElseIf c43xxxxx=="E2_SALDO"
				n3bxxxxxx	:= Len(a1bxxxxx)
			Endif
		EndIf
		
	Next
	If cPaisLoc == 'MEX'
		c43xxxxx:= "F1_UUID"
		a44xxxx := L20xxxxxxx(c43xxxxx)
		//a44xxxx[x] -->  x = 1 Picture | x = 2 Tama�o | x = 3 Decimal | x = 4 Valid | x = 5 Usado | x = 6 Tipo | x = 7 Context | x = 8 F3 | x = 9 Arquivo | x = 10 Nivel | x = 11 cbox 
		If len(a44xxxx)>0 .And. X3Uso(a44xxxx[5])  .And. cNivel >= a44xxxx[10]
			aAdd(a1bxxxxx,{ Alltrim(FWX3Titulo(c43xxxxx)), c43xxxxx, a44xxxx[1],a44xxxx[2], a44xxxx[3], a44xxxx[4],a44xxxx[5], a44xxxx[6], a44xxxx[9], a44xxxx[7] })
		EndIf
	EndIf
EndIf

n45xxxxx := Ascan(a1bxxxxx,{ |x| Alltrim(x[2])=="E2_PAGAR"  })
n3axxxxxx:= Ascan(a1bxxxxx,{ |x| Alltrim(x[2])=="E2_JUROS"  })
n3cxxxxxx:= Ascan(a1bxxxxx,{ |x| Alltrim(x[2])=="E2_MULTA"  })
n44xxxxx := Ascan(a1bxxxxx,{ |x| Alltrim(x[2])=="E2_DESCONT"})
n3bxxxxxx:= Ascan(a1bxxxxx,{ |x| Alltrim(x[2])=="E2_SALDO"  })

SF1->(DbSelectArea("SF1"))
SF1->(DbSetOrder(1))//F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
DbSelectArea("SE2")
For nA:= 1 To Len(a18xx)
	MsGoto(a18xx[nA][_R2GXX])
	AAdd(a1dxx,ARRAY(Len(a1bxxxxx)+1))
	AAdd(a35xxxxxxx,0)
	nLenACol	:=	Len(a1dxx)
	n3sxxxx	:=	IIf(n3sxxxx==0,Ascan(a1bxxxxx,{|x| Alltrim(x[2])=="E2_SALDO"}),n3sxxxx)
	n9xxxxx :=	IIf(n9xxxxx==0,Ascan(a1bxxxxx,{|x| Alltrim(x[2])=="E2_VALOR"}),n3sxxxx)
	a1dxx[nLenACol][Len(a1dxx[nLenACol])]	:=	.F.

	If a18xx[nA][_S2FXX] <> a18xx[nA][_P2JXX]
		aAdd(a1rxxx,( a18xx[nA][_S2FXX] + a18xx[nA][_D8PXXXX]) - (a18xx[nA][_J2IXX]+a18xx[nA][_M2KXX]))
	Else
		aAdd(a1rxxx,( a18xx[nA][_P2JXX]+a18xx[nA][_D8PXXXX]) - (a18xx[nA][_J2IXX]+a18xx[nA][_M2KXX]))
	EndIf

	If 	cPaisLoc == "EQU"
		n3jxxxx := 0
      	cfA85NUm := a18xx[nA][_NFX]
		For nP	:=	1 To Len(a18xx)
			If a18xx[nP][_T24X] == "NF " .and. a18xx[nP][_NFX] == cfA85Num
            	n3jxxxx += SomaAbat(a18xx[nP][_P8NXXXX],a18xx[nP][_NFX],a18xx[nP][_P8OXXXX],"P",a18xx[nP][_M2EXX],,a18xx[nP][_F8LXXXX])
            	n39xxxxxx += n3jxxxx
			EndIf
        Next nP
		AAdd(a42xxxxx, n3jxxxx)
		a18xx[nA][_P2JXX] := a18xx[nA][_S2FXX] - n3jxxxx - a18xx[nA][_D8PXXXX] + (a18xx[nA][_J2IXX]+a18xx[nA][_M2KXX])
	EndIf

	If cPaisLoc  $ "URU|COL|PER|MEX"
		a1dxx[nLenACol][1] := a18xx[nA][_P2JXX]-a18xx[nA][_D8PXXXX ]
	Else
		a1dxx[nLenACol][1] := a18xx[nA][_P2JXX]
	EndIF

	For nX	:=	2	To Len(a1bxxxxx)
		If a1bxxxxx[nX][10] <> "V"
 			If nX == n3sxxxx
 				If cPaisLoc  == "URU"
			   		a1dxx[nLenACol][nX]	:=	a18xx[nA][_J2IXX]
 				Else
			   		a1dxx[nLenACol][nX]	:=	a18xx[nA][_S2FXX] - a18xx[nA][_P2JXX]
			   	EndIf
			ElseIf a1bxxxxx[nX][2]== "NVLMDINF"
					If cPaisLoc == "PAR"
						a1dxx[nLenACol][nX]:= Round(xMoeda(a18xx[nA][_S3NXXX],1,n1axxxxxx,,5,a19xxxxxx[a18xx[nA][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
					Else
						a1dxx[nLenACol][nX]:= Round(xMoeda(a18xx[nA][_P2JXX ],a18xx[nA][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a18xx[nA][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
					EndIf
			Else
				If cPaisLoc == 'MEX' .AND. Alltrim(a1bxxxxx[nX][2]) == "F1_UUID"
					n40xxxx := Ascan(a1bxxxxx,{|x| Alltrim(x[2])=="E2_NUM"})
					n41xxxx := Ascan(a1bxxxxx,{|x| Alltrim(x[2])=="E2_PREFIXO"})
					n42xxxx := Ascan(a1bxxxxx,{|x| Alltrim(x[2])=="E2_FORNECE"})
					n43xxxx := Ascan(a1bxxxxx,{|x| Alltrim(x[2])=="E2_LOJA"})

					c3vxxxx := IIF(n40xxxx > 0, a1dxx[nLenACol][n40xxxx],"" )
					c3wxxxx := IIF(n41xxxx > 0, a1dxx[nLenACol][n41xxxx],"")
					c3yxxxx := IIF(n42xxxx > 0, a1dxx[nLenACol][n42xxxx],"")
					c3zxxxx := IIF(n43xxxx > 0, a1dxx[nLenACol][n43xxxx],"")
					If SF1->(MsSeek(xFilial("SF1")+c3vxxxx+c3wxxxx+c3yxxxx))
						a1dxx[nLenACol][nX]:= SF1->F1_UUID
					EndIf
				Else
					a1dxx[nLenACol][nX]:=	&(a1bxxxxx[nX][2])
				EndIf
			EndIf
	    Else
	        a1dxx[nLenACol][nX]:= CriaVar(a1bxxxxx[nX][2],.T.)
	    Endif
	Next nX

	a35xxxxxxx[nLenACol]:=	a18xx[nA][_D8PXXXX]
	If n44xxxxx  > 0
		a1dxx[nLenACol][n44xxxxx]	:=	a18xx[nA][_D8PXXXX]
	Endif
	If n3axxxxxx > 0
		a1dxx[nLenACol][n3axxxxxx]	:=	a18xx[nA][_J2IXX]
		nVxxxx += a18xx[nA][_J2IXX]
	Endif
	If n3cxxxxxx > 0
		a1dxx[nLenACol][n3cxxxxxx]	:=	a18xx[nA][_M2KXX]
		nUxxxx += a18xx[nA][_M2KXX]
	EndIf
	//Calcular os Totais
	If a18xx[nA][_T24X] $ MVPAGANT + "/" + MV_CPNEG
		n45xxxx	+=	Round(xMoeda(a18xx[nA][_P2JXX],a18xx[nA][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a18xx[nA][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
	Else
		If cPaisLoc == "EQU"
	    	n47xxxxx += Round(xMoeda(a18xx[nA][_S2FXX],a18xx[nA][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a18xx[nA][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			n48xxxxx += Round(xMoeda(a18xx[nA][_D8PXXXX],a18xx[nA][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a18xx[nA][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		    If n48xxxxx > 0
				n47xxxx  += Round(xMoeda(a18xx[nA][_P2JXX]+a18xx[nA][_D8PXXXX]-n3jxxxx,a18xx[nA][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a18xx[nA][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
            Else
 				n47xxxx  += Round(xMoeda(a18xx[nA][_S2FXX]+a18xx[nA][_D8PXXXX]-n3jxxxx,a18xx[nA][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a18xx[nA][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
            EndIf
		Else
			If cPaisLoc $ "COL|PER|MEX"
	 	   		n47xxxxx += Round(xMoeda(a18xx[nA][_V2DXX],a18xx[nA][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a18xx[nA][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Else
	    		n47xxxxx += Round(xMoeda(a18xx[nA][_P2JXX ],a18xx[nA][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a18xx[nA][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			EndIf
			n47xxxx  += Round(xMoeda(a18xx[nA][_P2JXX ],a18xx[nA][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a18xx[nA][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			n48xxxxx += Round(xMoeda(a18xx[nA][_D8PXXXX],a18xx[nA][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a18xx[nA][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		EndIf
	EndIf
	//Carregar retencoes para informar no cabecalho...
	If cPaisLoc	==	"ARG"
		For nP	:=	1	To	Len(a18xx[nA][_R2HXX])
			n1nxxx	+=	Round(xMoeda(a18xx[nA][_R2HXX ][nP][5],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next
		For nP	:=	1	To	Len(a18xx[nA][_R3PXXX])
			n2cxxxx	+=	Round(xMoeda(a18xx[nA][_R3PXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next
		For nP	:=	1	To	Len(a18xx[nA][_R8SXXXX])
			n3wxxxxx+=	Round(xMoeda(a18xx[nA][_R8SXXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next
		For nP	:=	1	To	Len(a18xx[nA][_R3RXXX])
			n3gxxxx +=	Round(xMoeda(a18xx[nA][_R3RXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next
		For nP	:=	1	To	Len(a18xx[nA][_R3TXXX])
			n3exxxx +=	Round(xMoeda(a18xx[nA][_R3TXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next
	ElseIf cPaisLoc $ "URU|BOL"
		For nP	:=	1	To	Len(a18xx[nA][_R8RXXXX])
			n3zxxxxx	+=	Round(xMoeda(a18xx[nA][_R8RXXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next
		For nP	:=	1	To	Len(a18xx[nA][_R2LXX])
			n1pxxx		+=	Round(xMoeda(a18xx[nA][_R2LXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next

	//Carregar retencoes para informar no cabecalho...
	ElseIf cPaisLoc	==	"PTG"
		For nP	:=	1	To	Len(a18xx[nA][_R3SXXX])
			n3fxxxx	+=	Round(xMoeda(a18xx[nA][_R3SXXX ][nP][5],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next
		For nP	:=	1	To	Len(a18xx[nA][_R3PXXX])
			n2cxxxx	+=	Round(xMoeda(a18xx[nA][_R3PXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next
	//ANGOLA
	//Carregar retencoes para informar no cabecalho...
	ElseIf cPaisLoc	==	"ANG"
		For nP	:=	1	To	Len(a18xx[nA][_R3UXXX])
			n3uxxxx	+=	Round(xMoeda(a18xx[nA][_R3UXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next
	ElseIf cPaisLoc	==	"PER"
		For nP	:=	1	To	Len(a18xx[nA][_R3VXXX])
			n3hxxxx	+=	Round(xMoeda(a18xx[nA][_R3VXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next
		/* retencao de IR */
		For nP	:=	1	To	Len(a18xx[nA][_R2LXX])
			n3ixxxx	+=	Round(xMoeda(a18xx[nA][_R2LXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next
	ElseIf cPaisLoc == "PAR"
		For nP	:=	1	To	Len(a18xx[nA][_R3PXXX])
			n2cxxxx	+=	Round(xMoeda(a18xx[nA][_R3PXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next

		For nP	:=	1	To	Len(a18xx[nA][_R2LXX])
			n1pxxx		+=	Round(xMoeda(a18xx[nA][_R2LXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next

	Endif
Next nA

If cPaisLoc == "PTG"
	For nP	:=	1	To	Len(a19xx)
		n4cxxxxx	+=	Round(xMoeda(a19xx[nP][2],Val(a19xx[nP][3]),n1axxxxxx,,5,a19xxxxxx[Val(a19xx[nP][3])][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
	Next
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma no n47xxxxx o valor dos PAs se houverem  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If a3rxxxx[3] <> Nil
	If a3rxxxx[3][1] ==4 .And. a3rxxxx[3][6] > 0
		a3rxxxx[3][6]	:=	0
		a3rxxxx[3][7]	:=	1
	Endif
Endif

If cPaisLoc == "EQU"
	n47xxxx	:= (n47xxxxx - n39xxxxxx - n45xxxx)- n48xxxxx + n4cxxxxx
	n47xxxxx += nUxxxx + nVxxxx
ElseIf cPaisLoc $ "COL|PER|MEX"
	n47xxxx	+= - n45xxxx - (n48xxxxx + n3dxxxx + n1nxxx + n2cxxxx + n3zxxxxx + n3wxxxxx + n3gxxxx + n1pxxx + n3fxxxx + n3hxxxx + n3ixxxx) + n4cxxxxx
Else
	n47xxxx	:= (n47xxxxx - n45xxxx)-(n48xxxxx+n3dxxxx+n1nxxx+n2cxxxx+n3zxxxxx+n3wxxxxx+n3gxxxx+n1pxxx+n3fxxxx+n3hxxxx+n3ixxxx) + n4cxxxxx
EndIf
n49xxxxx	:=	aGxxxx[nMxx][H5DXXXXXX]
nUxxxx := 0
nVxxxx := 0

SA2->(DbSetOrder(1))
SA2->(MsSeek(xFilial("SA2")+aGxxxx[nMxx][H59XXXXXX]+aGxxxx[nMxx][H41XXX]))
If !RQxxxxxxxx(@a2fxxxxxxx)
	a3xx	:=	{}
	Return .F.
Endif
//Inicilaizo o a4axxxx
Private a4axxxx	:=	aClone(a1bxxxxx)

//Inicializo as variáveis de memória para evitar erro na validação do X3_RELAC do campo E2_CODAPRO
RegToMemory("SE2",.F.)

DEFINE MSDIALOG o4xx FROM 30,52  TO IIf(cPaisLoc=="ARG".Or. cPaisLoc $ "URU|BOL|PTG",450,380),633 TITLE OemToAnsi(STR0063+aGxxxx[nMxx][H42XXX] ) Of oUxx PIXEL  // "Orden de pago del proveedor "

//Titulos por pagar
@ 47,004 To 73,290 Pixel Of  o4xx LABEL OemToAnsi(STR0094) //"Totales"

@ 55,006 SAY OemToAnsi(STR0095)  	Size 90,08 Pixel Of o4xx //"Valor dos titulos : "
@ 55,075 SAY o46xxxxx Var n47xxxxx  Size 80,08 Pixel Of o4xx Picture Tm(n47xxxxx,19,n7xxx)  COLOR CLR_BLUE

@ 63,006 SAY OemToAnsi(STR0096)  	Size 90,08 Pixel Of o4xx //"Valor dos titulos : "
@ 63,075 SAY o46xxxx  Var n47xxxx   Size 80,08 Pixel Of o4xx Picture Tm(n47xxxx,19,n7xxx)  COLOR CLR_BLUE

If cPaisLoc $ "URU|BOL"
	@ 177,004 To 195,290 Pixel Of o4xx LABEL OemToAnsi(STR0098) //"Retenciones"
	@ 185,006 SAY OemToAnsi(STR0149)  		Size 40,08 Pixel Of  o4xx
	@ 185,050 SAY o40xxxxx VAR n3zxxxxx Size 60,08 PIXEL OF o4xx Picture Tm(n3zxxxxx,19,n7xxx)  COLOR CLR_BLUE

	@ 185,110 SAY OemToAnsi("IR : ") Size 40,08 Pixel Of  o4xx
	@ 185,154 SAY o1qxxx Var n1pxxx  Size 60,08 Pixel Of  o4xx Picture Tm(n1pxxx,19,n7xxx)  COLOR CLR_BLUE
ElseIf cPaisLoc  == "PTG"
	@ 157,004 To 175,290 Pixel Of o4xx LABEL OemToAnsi(STR0181) //"Retencoes e despesas"
	@ 165,006 SAY OemToAnsi("IVA :")  		Size 30,08 Pixel Of  o4xx
	@ 165,040 SAY o3bxxxx VAR n2cxxxx Size 60,08 PIXEL OF o4xx Picture Tm(n2cxxxx,19,n7xxx)  COLOR CLR_BLUE

	@ 165,110 SAY OemToAnsi("IRC : ") Size 30,08 Pixel Of  o4xx
	@ 165,144 SAY o3oxxxx Var n3fxxxx  Size 60,08 Pixel Of  o4xx Picture Tm(n3fxxxx,19,n7xxx)  COLOR CLR_BLUE

	@ 165,214 SAY OemToAnsi(STR0180+" :")  Size 30,08 Pixel Of  o4xx //"Despesas"
	@ 165,248 SAY n4cxxxxx  Size 60,08 Pixel Of  o4xx Picture Tm(n4cxxxxx,19,n7xxx)  COLOR CLR_BLUE
ElseIf cPaisLoc  == "ANG"
	@ 157,004 To 175,290 Pixel Of o4xx LABEL OemToAnsi(STR0181) //"Retencoes e despesas"
	@ 165,006 SAY OemToAnsi("RIE : ")  		Size 30,08 Pixel Of  o4xx
	@ 165,040 SAY o3pxxxx VAR n3uxxxx Size 60,08 PIXEL OF o4xx Picture Tm(n3uxxxx,19,n7xxx)  COLOR CLR_BLUE
ElseIf cPaisLoc  == "PAR"
	@ 152,004 To 170,290 Pixel Of o4xx LABEL OemToAnsi(STR0181) //"Retencoes e despesas"
	@ 160,006 SAY OemToAnsi("IVA :")  		Size 30,08 Pixel Of  o4xx
	@ 160,040 SAY o3bxxxx VAR n2cxxxx Size 60,08 PIXEL OF o4xx Picture Tm(n2cxxxx,19,n7xxx)  COLOR CLR_BLUE
	@ 160,110 SAY OemToAnsi("IR : ") Size 40,08 Pixel Of  o4xx
	@ 160,154 SAY o1qxxx Var n1pxxx  Size 60,08 Pixel Of  o4xx Picture Tm(n1pxxx,19,n7xxx)  COLOR CLR_BLUE
Endif

If cPaisLoc=="PAR"
	o41xxxxx	:= MsGetDados():New(75,04,150,290,3,"AllwaysTrue()","A3xxxxxxxx(1,,,,,,,.T.)",,.F.,aWxx,,,Len(a1dxx),"a4xxxxxxxx(b49xxxx)",,,,o4xx)
Else
	o41xxxxx	:= MsGetDados():New(75,04,175,290,3,"AllwaysTrue()","A3xxxxxxxx(1)",,.F.,aWxx,,,Len(a1dxx),"a4xxxxxxxx(b49xxxx)",,,,o4xx)
EndIf

///Estes gets foram definidos aqui para nao aparecer "Focused" quando abrir a tela,
//pois gera problemas quando % desc == 0 e Desconto > 0... Bruno
@ 30,130 SAY OemtoAnsi(STR0127)  Size 40,08 Pixel Of o4xx  //"% Desc."
If cPaisLoc  == "URU"
	@ 48,130 MSGET o4axxxxx Var n49xxxxx  Size 30,08 Pixel Of o4xx Picture "@E 99.99" Valid aHxxxxxxxx(1,o4axxxxx,n49xxxxx,o4bxxxxx,@n48xxxxx,n47xxxxx,n47xxxx,o46xxxx,@a35xxxxxxx,b38xxxxxx,@o41xxxxx,b49xxxx,(n4cxxxxx-n2cxxxx-n3fxxxx))
	@ 40,170 SAY OemtoAnsi(STR0128)  Size 50,08 Pixel Of o4xx  //"Valor Descuento"
	@ 48,170 MSGET o4bxxxxx Var n48xxxxx   Size 55,08 Pixel Of o4xx Picture Tm(n48xxxxx,19,n7xxx) Valid aHxxxxxxxx(2,o4axxxxx,@n49xxxxx,o4bxxxxx,n48xxxxx,n47xxxxx,n47xxxx,o46xxxx,@a35xxxxxxx,b38xxxxxx,@o41xxxxx,b49xxxx,(n4cxxxxx-n2cxxxx-n3fxxxx))
ElseIf cPaisLoc $ "COL|PER|MEX|EQU"
	n1wxxxxxx := n49xxxxx
	n1vxxxxxx := n48xxxxx
	@ 38,130 MSGET o4axxxxx Var n49xxxxx  Size 30,08 Pixel Of o4xx Picture "@E 99.99" Valid IIf(n1wxxxxxx <> n49xxxxx .Or. n1vxxxxxx <> n48xxxxx, a1rxxxxxxx(1,o4axxxxx,n49xxxxx,o4bxxxxx,@n48xxxxx,n47xxxxx,@n47xxxx,o46xxxx,@a35xxxxxxx,b38xxxxxx,@o41xxxxx,b49xxxx,(n4cxxxxx-n2cxxxx-n3fxxxx)),)
	@ 30,170 SAY OemtoAnsi(STR0128)  Size 50,08 Pixel Of o4xx  //"Valor Descuento"
	@ 38,170 MSGET o4bxxxxx Var n48xxxxx   Size 55,08 Pixel Of o4xx Picture Tm(n48xxxxx,19,n7xxx) Valid IIf(n1wxxxxxx <> n49xxxxx .Or. n1vxxxxxx <> n48xxxxx, a1rxxxxxxx(2,o4axxxxx,@n49xxxxx,o4bxxxxx,n48xxxxx,n47xxxxx,@n47xxxx,o46xxxx,@a35xxxxxxx,b38xxxxxx,@o41xxxxx,b49xxxx,(n4cxxxxx-n2cxxxx-n3fxxxx)),)
ElseIf cPaisLoc == "PAR"
	@ 38,125 MSGET o4axxxxx Var n49xxxxx  Size 30,08 Pixel Of o4xx Picture "@E 99.99" Valid aHxxxxxxxx(1,o4axxxxx,n49xxxxx,o4bxxxxx,@n48xxxxx,n47xxxxx,@n47xxxx,o46xxxx,@a35xxxxxxx,b38xxxxxx,@o41xxxxx,b49xxxx,(n4cxxxxx-n2cxxxx-n3fxxxx)) HASBUTTON
	@ 30,165 SAY OemtoAnsi(STR0128)  Size 50,08 Pixel Of o4xx  //"Valor Descuento"
	@ 38,165 MSGET o4bxxxxx Var n48xxxxx   Size 55,08 Pixel Of o4xx Picture Tm(n48xxxxx,19,n7xxx) Valid aHxxxxxxxx(2,o4axxxxx,@n49xxxxx,o4bxxxxx,n48xxxxx,n47xxxxx,@n47xxxx,o46xxxx,@a35xxxxxxx,b38xxxxxx,@o41xxxxx,b49xxxx,(n4cxxxxx-n2cxxxx-n3fxxxx)) HASBUTTON
Else
	@ 28,130 MSGET o4axxxxx Var n49xxxxx  Size 30,08 Pixel Of o4xx Picture "@E 99.99" Valid aHxxxxxxxx(1,o4axxxxx,n49xxxxx,o4bxxxxx,@n48xxxxx,n47xxxxx,@n47xxxx,o46xxxx,@a35xxxxxxx,b38xxxxxx,@o41xxxxx,b49xxxx,(n4cxxxxx-n2cxxxx-n3fxxxx))
	@ 20,170 SAY OemtoAnsi(STR0128)  Size 50,08 Pixel Of o4xx  //"Valor Descuento"
	@ 28,170 MSGET o4bxxxxx Var n48xxxxx   Size 55,08 Pixel Of o4xx Picture Tm(n48xxxxx,19,n7xxx) Valid aHxxxxxxxx(2,o4axxxxx,@n49xxxxx,o4bxxxxx,n48xxxxx,n47xxxxx,@n47xxxx,o46xxxx,@a35xxxxxxx,b38xxxxxx,@o41xxxxx,b49xxxx,(n4cxxxxx-n2cxxxx-n3fxxxx))
EndIf
If !(cPaisLoc $ "ARG|URU|BOL|PTG")
	@ 32,227 To 49,290 Label OemtoAnsi(STR0143) Of o4xx Pixel
	DEFINE FONT o36xxxxxx  NAME "Arial" SIZE 08,11 BOLD
	@ 40,230 SAY cLxxxx Size 40,08 Pixel Of o4xx FONT o36xxxxxx COLOR CLR_HBLUE
EndIf

ACTIVATE MSDIALOG o4xx ON INIT (EnchoiceBar(o4xx,{||(l37xxxxxx	:=	o41xxxxx:TudoOk(),If(l37xxxxxx,o4xx:End(),l37xxxxxx	:=	.F.))},{||(l37xxxxxx	:=	.F.,o4xx:End() )}) )
//Atualizar o array a3xx com os valores escolhidos aqui e logo o aGxxxx...

If 	cPaisLoc == "EQU"
	For nA:= 1 To Len(a18xx)
		a18xx[nA][_P2JXX] += a42xxxxx[nA]
	Next nA
EndIf

n1uxxxxxx := 1

If l37xxxxxx

	If cPaisLoc $ "|ARG|URU|BOL|PTG|ANG|PER|PAR|"
		a3xx[nMxx] := aClone(a3rxxxx)
	Endif

	If cPaisLoc == "PAR"
		SOxxxxxxx(@a3xx, SA2->A2_COD, SA2->A2_LOJA)
	EndIf

	If Empty(a18xx) .Or. (cPaisLoc $ "PER" .And. Type("a18xx") <> "A")
		a18xx:=a3xx[o5xx:nAt][1]
	Endif

	n1bxx := 0
	For nA:=1	To	Len(a3xx[nMxx][1])
		If cPaisLoc == "EQU" .And. Alltrim(a3xx[nMxx][1][nA][_T24X]) == "NF"
			n3jxxxx := SomaAbat(a3xx[nMxx][1][nA][_P8NXXXX],a3xx[nMxx][1][nA][_NFX],a3xx[nMxx][1][nA][_P8OXXXX],"P",a3xx[nMxx][1][nA][_M2EXX],a3xx[nMxx][1][nA][_E8MXXXX],a3xx[nMxx][1][nA][_F8LXXXX],a3xx[nMxx][1][nA][_L23X],,,a3xx[nMxx][1][nA][_T24X])
		EndIf
		If (a3xx[nMxx][1][nA][_T24X   ] $ MVPAGANT + "/"+ MV_CPNEG)
			n1bxx	:= 0
			a3xx[nMxx][1][nA][_P2JXX  ]	:=	a1dxx[nA][n45xxxxx]
		Else
			If n44xxxxx	> 0
				n1bxx	:=	a1dxx[nA][n44xxxxx ]
			Else
				n1bxx	:=	(a1dxx[nA][1] * n49xxxxx /100)
			EndIf

			nX := ASCAN(a19xxxx,{|x|  x[1] == a18xx[nA][1]+ a18xx[nA][2] +a18xx[nA][9] + a18xx[nA][10] + a18xx[nA][11] + a18xx[nA][12] })

			a3xx[nMxx][1][nA][_P2JXX  ]	:=	a1dxx[nA][n45xxxxx]  + n3jxxxx + n1bxx
			a3xx[nMxx][1][nA][_J2IXX  ]	:=	IIf(n3axxxxxx > 0, a1dxx[nA][n3axxxxxx],0)
			a3xx[nMxx][1][nA][_M2KXX  ]	:=	IIf(n3cxxxxxx > 0, a1dxx[nA][n3cxxxxxx],0)
			If nX>0
				If cPaisLoc  == "URU"
					a19xxxx[nX][2][1]:= a1dxx[nA][n3axxxxxx]
				Else
					a19xxxx[nX][2][1]:= a3xx[nMxx][1][nA][_J2IXX  ]
				EndIf
				a3xx[nMxx][1][nA][_J2IXX  ] +=	a19xxxx[nX][2][2]
				a19xxxx[nX][3][1]:= a3xx[nMxx][1][nA][_M2KXX  ]
    			a3xx[nMxx][1][nA][_M2KXX  ] +=	a19xxxx[nX][3][2]
    		Endif
			a3xx[nMxx][1][nA][_D8PXXXX]	:=	n1bxx
			nUxxxx += a3xx[nMxx][1][nA][_M2KXX  ]
			nVxxxx += a3xx[nMxx][1][nA][_J2IXX  ]
		EndIf
	Next

	If cPaisLoc == "EQU"
		n28xxxxxxx	-=	Max(aGxxxx[nMxx][H5CXXXXXX], 0)
	Else
		n28xxxxxxx	-=	aGxxxx[nMxx][H5CXXXXXX]
	EndIf

	aGxxxx[nMxx][H8MXXXXX ]	:=	0
	aGxxxx[nMxx][H27X]		:=	0
	aGxxxx[nMxx][H8VXXXX]	:=	0
	aGxxxx[nMxx][H5CXXXXXX]	:=	0
	aGxxxx[nMxx][H5EXXXXXX]	:=	0
	aGxxxx[nMxx][H8WXXXXX]	:=	0

	If cPaisLoc $ "URU|BOL"
		aGxxxx[nMxx][H5BXXXXXX]	:=	0
		aGxxxx[nMxx][H8YXXXX]	:=	0

	ElseIf cPaisLoc == "PTG"
		aGxxxx[nMxx][H8SXXXXX]	 :=	0
		aGxxxx[nMxx][H8RXXXXX]	 :=	0
		aGxxxx[nMxx][H42XXXXXXX] :=	0
	ElseIf cPaisLoc == "ANG"
		aGxxxx[nMxx][H8TXXXXX]	:=	0
	ElseIf cPaisLoc == "PER"
		aGxxxx[nMxx][H8UXXXXX]	:=	0
		aGxxxx[nMxx][H8YXXXX]	:=	0
	ElseIf cPaisLoc $ "DOM|COS"
		aGxxxx[nMxx][H8VXXXXX]	:=	0
	ElseIf cPaisLoc == "PAR"
		aGxxxx[nMxx][H8SXXXXX]	 :=	0
		aGxxxx[nMxx][H8YXXXX]	:=	0
	Endif

	//CARREGAR COM OS VALORES DE NOTAS PARA SER PAGAS, NNC , PAS, E NO CASO DE ARGENTINA
	//AS RETENCOES DE IMPOSTOS DE IB E IVA.
	For nC	:=	1	To Len(a3xx[nMxx][1])
		If a3xx[nMxx][1][nC][_T24X] $ MVPAGANT + "/" + MV_CPNEG
			aGxxxx[nMxx][H8MXXXXX ]	+= Round(xMoeda(a3xx[nMxx][1][nC][_P2JXX],a3xx[nMxx][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nMxx][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			aGxxxx[nMxx][H5EXXXXXX] += Round(xMoeda(a3xx[nMxx][1][nC][_P2JXX],a3xx[nMxx][1][nC][_M2EXX],1,,5,a19xxxxxx[a3xx[nMxx][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Else
			If cPaisLoc == "EQU"
   				nVxxxxxxxxxx := SomaAbat(a3xx[nMxx][1][nC][9],a3xx[nMxx][1][nC][10],a3xx[nMxx][1][nC][11],"P",a3xx[nMxx][1][nC][4],a3xx[nMxx][1][nC][7],a3xx[nMxx][1][nC][1])
				aGxxxx[nMxx][H5EXXXXXX] += Round(xMoeda(a3xx[nMxx][1][nC][_P2JXX],a3xx[nMxx][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nMxx][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				aGxxxx[nMxx][H27X     ] += Round(xMoeda(a3xx[nMxx][1][nC][_P2JXX],a3xx[nMxx][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nMxx][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Else
				aGxxxx[nMxx][H5EXXXXXX] += Round(xMoeda(a3xx[nMxx][1][nC][_P2JXX],a3xx[nMxx][1][nC][_M2EXX],1,,5,a19xxxxxx[a3xx[nMxx][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				aGxxxx[nMxx][H27X     ] += Round(xMoeda(a3xx[nMxx][1][nC][_P2JXX],a3xx[nMxx][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nMxx][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				aGxxxx[nMxx][H8MXXXXX ] += a3xx[nMxx][1][nC][_D8PXXXX] //n48xxxxx
				nBxxxxx := aGxxxx[nMxx][_D8PXXXX ] // guarda o valor do n48xxxxx
			EndIf
		EndIf

		If cPaisLoc $ "URU|BOL"
			For nP	:=	1	To	Len(a3xx[nMxx][1][nC][_R8RXXXX])
				aGxxxx[nMxx][H5BXXXXXX]	+=	Round(xMoeda(a3xx[nMxx][1][nC][_R8RXXXX][nP][4],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next

			For nP	:=	1	To	Len(a3xx[nMxx][1][nC][_R2LXX])
				aGxxxx[nMxx][H8YXXXX]	+=	Round(xMoeda(a3xx[nMxx][1][nC][_R2LXX][nP][4],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		ElseIf cPaisLoc == "PTG"
			For nP	:=	1	To	Len(a3xx[nMxx][1][nC][_R3SXXX])
				aGxxxx[nMxx][H8RXXXXX]	+=	Round(xMoeda(a3xx[nMxx][1][nC][_R3SXXX ][nP][5],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
			For nP	:=	1	To	Len(a3xx[nMxx][1][nC][_R3PXXX])
				aGxxxx[nMxx][H8SXXXXX]	+=	Round(xMoeda(a3xx[nMxx][1][nC][_R3PXXX][nP][4],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		ElseIf cPaisLoc == "ANG"
			For nP	:=	1	To	Len(a3xx[nMxx][1][nC][_R3UXXX])
				aGxxxx[nMxx][H8TXXXXX]	+=	Round(xMoeda(a3xx[nMxx][1][nC][_R3UXXX ][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		ElseIf cPaisLoc == "PER"
			/* retencao de IR */
				If !Empty(a3xx[nMxx][1][nC][_R2LXX])
					a3xx[nMxx][1][nC][_R2LXX][1][3] := a3xx[nMxx][1][nC][_P2JXX]
					a3xx[nMxx][1][nC][_R2LXX][1][7] := a3xx[nMxx][1][nC][_P2JXX]
					a3xx[nMxx][1][nC][_R2LXX][1][4] := (a3xx[nMxx][1][nC][_R2LXX][1][3] * a3xx[nMxx][1][nC][_R2LXX][1][9])/100
					a3xx[nMxx][1][nC][_R2LXX][1][6] := (a3xx[nMxx][1][nC][_R2LXX][1][3] * a3xx[nMxx][1][nC][_R2LXX][1][9])/100
				Endif
		ElseIf cPaisLoc == "PAR"
			For nP	:=	1	To	Len(a3xx[nMxx][1][nC][_R3PXXX])
				aGxxxx[nMxx][H8SXXXXX]	+=	Round(xMoeda(a3xx[nMxx][1][nC][_R3PXXX][nP][4],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
			For nP	:=	1	To	Len(a3xx[nMxx][1][nC][_R2LXX])
				aGxxxx[nMxx][H8YXXXX]	+=	Round(xMoeda(a3xx[nMxx][1][nC][_R2LXX][nP][4],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		Endif
	Next nC

	If cPaisLoc	==	"ARG"
		For nC:=	1	To Len(a3xx[nMxx][2])
			aGxxxx[nMxx][H8NXXXXX]	+=	Round(xMoeda(a3xx[nMxx][2][nC][5],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next nC

		//IVA Cumulativo
		If Len(a1fxxxxxx[3]) > 0 .And. a1fxxxxxx[3] <> Nil
			For nP := 1 to Len(a1fxxxxxx[3])
				aGxxxx[nMxx][H8SXXXXX]	+=	Round(xMoeda(a1fxxxxxx[3][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next nP
		EndIf

		aGxxxx[nMxx][H5CXXXXXX]	:=	aGxxxx[nMxx][H27X]-aGxxxx[nMxx][H8MXXXXX]-;
		aGxxxx[nMxx][H8WXXXX]-aGxxxx[nMxx][H8NXXXXX]-;
		aGxxxx[nMxx][H8SXXXXX]-aGxxxx[nMxx][H5AXXXXXX]-;
		aGxxxx[nMxx][H8OXXXXX]-aGxxxx[nMxx][H8PXXXXX]
	ElseIf cPaisLoc $ "URU|BOL"
		aGxxxx[nMxx][H5CXXXXXX]	:=	aGxxxx[nMxx][H27X]-aGxxxx[nMxx][H8MXXXXX]-aGxxxx[nMxx][H5BXXXXXX] -aGxxxx[nMxx][H8YXXXX]
	ElseIf cPaisLoc == "PTG"
		For nC:=	1	To Len(a3xx[nMxx][4])
			aGxxxx[nMxx][H42XXXXXXX]		+=	Round(xMoeda(a3xx[nMxx][4][nC][2],Val(a3xx[nMxx][4][nC][3]),n1axxxxxx,,5,a19xxxxxx[Val(a3xx[nMxx][4][nC][3])][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next nC
		aGxxxx[nMxx][H5CXXXXXX]	:=	aGxxxx[nMxx][H27X]-aGxxxx[nMxx][H8MXXXXX]-aGxxxx[nMxx][H8RXXXXX] -aGxxxx[nMxx][H8SXXXXX]+ aGxxxx[nMxx][H42XXXXXXX]
	ElseIf cPaisLoc == "ANG"
		aGxxxx[nMxx][H5CXXXXXX]	:=	aGxxxx[nMxx][H27X]-aGxxxx[nMxx][H8MXXXXX]-aGxxxx[nMxx][H8TXXXXX]
	ElseIf cPaisLoc == "PER"
		C14xxxxxxx(@a3xx,nMxx,nMxx)
		aGxxxx[nMxx][H5CXXXXXX]	:=	aGxxxx[nMxx][H27X]-aGxxxx[nMxx][H8MXXXXX]-aGxxxx[nMxx][H8UXXXXX]-aGxxxx[nMxx][H8YXXXX]
	ElseIf cPaisLoc == "PAR"
		aGxxxx[nMxx][H5CXXXXXX]	:=	aGxxxx[nMxx][H27X]-aGxxxx[nMxx][H8MXXXXX]-aGxxxx[nMxx][H8SXXXXX]-aGxxxx[nMxx][H8YXXXX]
	Else
		aGxxxx[nMxx][H5CXXXXXX]	:=	aGxxxx[nMxx][H27X]//-aGxxxx[nMxx][H8MXXXXX]
	Endif
    If cPaisLoc	==	"EQU"
        If	aGxxxx[nMxx][H5CXXXXXX] !=	aGxxxx[nMxx][H5EXXXXXX]
	 		aGxxxx[nMxx][H5CXXXXXX] := aGxxxx[nMxx][H27X]
	 	EndIf
		aGxxxx[nMxx][H8WXXXXX ] := If(n48xxxxx > 0,n48xxxxx,0.00)
		aGxxxx[nMxx][H8ZXXXXX ] := If(nUxxxx+nVxxxx > 0,nUxxxx + nVxxxx,0.00)
		aGxxxx[nMxx][H8VXXXXX ] := aGxxxx[nMxx][H8VXXXXX]
		aGxxxx[nMxx][H5DXXXXXX]	:=	n49xxxxx
 		aGxxxx[nMxx][H27X     ] := aGxxxx[nMxx][H27X     ]
		aGxxxx[nMxx][H8MXXXXX ] := aGxxxx[nMxx][H8MXXXXX ]
		aGxxxx[nMxx][H8VXXXXX ] := aGxxxx[nMxx][H8VXXXXX ]
		aGxxxx[nMxx][H8WXXXXX ] := aGxxxx[nMxx][H8WXXXXX ]
		aGxxxx[nMxx][H8ZXXXXX ] := aGxxxx[nMxx][H8ZXXXXX ]
		aGxxxx[nMxx][H8SXXXXX ] := fOxxxxxxxxx("IV-",aGxxxx[nMxx][H8VXXXXX],a3xx,aGxxxx)
		aGxxxx[nMxx][H8YXXXX  ] := fOxxxxxxxxx("IR-",aGxxxx[nMxx][H8VXXXXX],a3xx,aGxxxx)
 		aGxxxx[nMxx][H5CXXXXXX] := aGxxxx[nMxx][H27X] - aGxxxx[nMxx][H8MXXXXX] - aGxxxx[nMxx][H8VXXXXX] - aGxxxx[nMxx][H8WXXXXX] // aGxxxx[nMxx][H8ZXXXXX]
		aGxxxx[nMxx][H8VXXXX  ] := aGxxxx[nMxx][H5CXXXXXX]
  	EndIf
	If cPaisLoc	==	"ARG"
		aGxxxx[nMxx][H8VXXXXX]	:=	aGxxxx[nMxx][H8WXXXX]+aGxxxx[nMxx][H8SXXXXX]+aGxxxx[nMxx][H8NXXXXX]
		aGxxxx[nMxx][H8WXXXX]	:=	TransForm(aGxxxx[nMxx][H8WXXXX]  ,Tm(aGxxxx[nMxx][H8WXXXX ] ,16,n7xxx))
		aGxxxx[nMxx][H8NXXXXX]	:=	TransForm(aGxxxx[nMxx][H8NXXXXX] ,Tm(aGxxxx[nMxx][H8NXXXXX] ,16,n7xxx))
		aGxxxx[nMxx][H8SXXXXX]	:=	TransForm(aGxxxx[nMxx][H8SXXXXX] ,Tm(aGxxxx[nMxx][H8SXXXXX] ,16,n7xxx))
		aGxxxx[nMxx][H5AXXXXXX]	:=	TransForm(aGxxxx[nMxx][H5AXXXXXX],Tm(aGxxxx[nMxx][H5AXXXXXX],16,n7xxx))
		aGxxxx[nMxx][H8OXXXXX]	:=	TransForm(aGxxxx[nMxx][H8OXXXXX] ,Tm(aGxxxx[nMxx][H8OXXXXX] ,16,n7xxx))
		aGxxxx[nMxx][H8PXXXXX]	:=	TransForm(aGxxxx[nMxx][H8PXXXXX] ,Tm(aGxxxx[nMxx][H8PXXXXX] ,16,n7xxx))
	ElseIf cPaisLoc $ "URU|BOL"
		aGxxxx[nMxx][H8VXXXXX]	:=	aGxxxx[nMxx][H5BXXXXXX] + aGxxxx[nMxx][H8YXXXX]
		aGxxxx[nMxx][H5BXXXXXX]	:=	TransForm(aGxxxx[nMxx][H5BXXXXXX],Tm(aGxxxx[nMxx][H5BXXXXXX],16,n7xxx))
		aGxxxx[nMxx][H8YXXXX]	:=	TransForm(aGxxxx[nMxx][H8YXXXX],Tm(aGxxxx[nMxx][H8YXXXX],16,n7xxx))
	ElseIf cPaisLoc	==	"PTG"
		aGxxxx[nMxx][H8VXXXXX]	:=	aGxxxx[nMxx][H8RXXXXX]+aGxxxx[nMxx][H8SXXXXX]
		aGxxxx[nMxx][H8RXXXXX]	:=	TransForm(aGxxxx[nMxx][H8RXXXXX]  ,Tm(aGxxxx[nMxx][H8RXXXXX ] ,16,n7xxx))
		aGxxxx[nMxx][H8SXXXXX]	:=	TransForm(aGxxxx[nMxx][H8SXXXXX] ,Tm(aGxxxx[nMxx][H8SXXXXX] ,16,n7xxx))
		aGxxxx[nMxx][H42XXXXXXX]:=	TransForm(aGxxxx[nMxx][H42XXXXXXX] ,Tm(aGxxxx[nMxx][H42XXXXXXX] ,16,n7xxx))
	ElseIf cPaisLoc	==	"ANG"
		aGxxxx[nMxx][H8VXXXXX]	:=	aGxxxx[nMxx][H8TXXXXX]
		aGxxxx[nMxx][H8TXXXXX]	:=	TransForm(aGxxxx[nMxx][H8TXXXXX]  ,Tm(aGxxxx[nMxx][H8TXXXXX ] ,16,n7xxx))
	ElseIf cPaisLoc	==	"PER"
		aGxxxx[nMxx][H8VXXXXX]	:=	aGxxxx[nMxx][H8UXXXXX]
		aGxxxx[nMxx][H8UXXXXX]	:=	TransForm(aGxxxx[nMxx][H8UXXXXX]  ,Tm(aGxxxx[nMxx][H8UXXXXX ] ,16,n7xxx))
		/* retencao de IR */
		aGxxxx[nMxx][H8VXXXXX]	+=	aGxxxx[nMxx][H8YXXXX]
		aGxxxx[nMxx][H8YXXXX]	:=	TransForm(aGxxxx[nMxx][H8YXXXX] ,Tm(aGxxxx[nMxx][H8YXXXX] ,16,n7xxx))
	ElseIf cPaisLoc	==	"PAR"
		aGxxxx[nMxx][H8VXXXXX]	:=	aGxxxx[nMxx][H8SXXXXX] + aGxxxx[nMxx][H8YXXXX]
		aGxxxx[nMxx][H8SXXXXX]	:=	TransForm(aGxxxx[nMxx][H8SXXXXX]  ,Tm(aGxxxx[nMxx][H8SXXXXX ] ,16,n7xxx))
		aGxxxx[nMxx][H8YXXXX]	:=	TransForm(aGxxxx[nMxx][H8YXXXX],Tm(aGxxxx[nMxx][H8YXXXX],16,n7xxx))
	ElseIf cPaisLoc $ "COS|DOM"
		//Array a1gxxxxxx - Preenchido na função fa050CalcRet() - Cálculo de retenção com Conf. de Impostos
		If Len(a1gxxxxxx) > 0
			For nX := 1 to Len(a1gxxxxxx)
				If a1gxxxxxx[nX][6] == aGxxxx[nMxx][H59XXXXXX ] .And. a1gxxxxxx[nX][7] == aGxxxx[nMxx][H41XXX ]
					For nY := 1 to Len(a1gxxxxxx[nX][8])
						If a1gxxxxxx[nX][8][nY][3] == "1"
							aGxxxx[nMxx][H8VXXXXX ] += a1gxxxxxx[nX][8][nY][2]
							aGxxxx[nMxx][H27X     ] += aGxxxx[nMxx][H8VXXXXX ]
						ElseIf a1gxxxxxx[nX][8][nY][3] == "2"
							aGxxxx[nMxx][H8MXXXXX ] += a1gxxxxxx[nX][8][nY][2]
							aGxxxx[nMxx][H5CXXXXXX] -= a1gxxxxxx[nX][8][nY][2]
						EndIf
					Next nY
				EndIf
			Next nX
		Else
			aGxxxx[nMxx][H8VXXXXX ] := 0
		EndIf
	Endif

	If aGxxxx[nMxx][1] == 0
		n29xxxxxxx++
	Endif
	//A factura so eh desconsiderada caso a retencao de IVA e o total a ser
	//pago sejam menores que zero. Isso so eh valido para Argentina.
	If (aGxxxx[nMxx][H5CXXXXXX]	< 0) .And. Iif(cPaisLoc=="ARG",DesTrans(aGxxxx[nMxx][H8SXXXXX],n7xxx) <= 0,.F.)
		aGxxxx[nMxx][1]	:=	0
		n29xxxxxxx--
	Else
		aGxxxx[nMxx][1]	:=	1
		n28xxxxxxx	+=	aGxxxx[nMxx][H5CXXXXXX]
	Endif
	If cPaisLoc <> "EQU"
		aGxxxx[nMxx][H8WXXXXX]	:=	aGxxxx[nMxx][H8MXXXXX]
		aGxxxx[nMxx][H27X    ]	:=	TransForm(aGxxxx[nMxx][H27X     ],Tm(aGxxxx[nMxx][H27X]    ,16,n7xxx))
		aGxxxx[nMxx][H8MXXXXX]	:=	TransForm(aGxxxx[nMxx][H8MXXXXX ],Tm(aGxxxx[nMxx][H8MXXXXX],16,n7xxx))
		aGxxxx[nMxx][H8VXXXX ]	:=	TransForm(aGxxxx[nMxx][H5CXXXXXX],Tm(aGxxxx[nMxx][H5CXXXXXX] ,18,n7xxx))
		aGxxxx[nMxx][H5DXXXXXX]	:=	n49xxxxx

		F8xxxxxxxx(@o2bxxxxxxx,@n28xxxxxxx,@aGxxxx,a3xx)
		If aGxxxx[nMxx][H5EXXXXXX]==0
			aGxxxx[nMxx][H26X] := -1
		EndIf
	EndIf
	o5xx:Refresh()
	o2bxxxxxxx:Refresh()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se foi definido um pagamento diferenciado e modifico os valores das³
	//³notas, chamo a função do pagamento especial para atualizar os      ³
	//³valores e validar.                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If a3xx[nMxx][3] <> Nil .And. a3xx[nMxx][3][1]	==	4
		a7xxxxxxxx(a3xx[nMxx][1],a3xx[nMxx][2],nMxx,@a3xx,oUxx,.T.)
	Endif
	a27xxxxxxx:={}
Else
	a3xx[nMxx] :=  aClone(a3rxxxx)
	n49xxxxx:= 	0
	n48xxxxx:=	0
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a085ATudokºAutor  ³Bruno Sobieski      º Data ³  04/11/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Valida a digitacao dos titulos no pagamento parcial         º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A3xxxxxxxx(nPxx,nJxxxx,l1x,n3sxxxxx,oUxx,c1txxxxxx,a1qxxxxxx)
Local lOxx		:=	.T.
Local n0xx
Local n1sxxx	:=	0
Local l4dxxxxx	:=	.T.
Local n3dxxxxxx	:=	1
Local n3exxxxxx	:=	0
Local n4bxxxx		:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_MOEDA"})
Local n3fxxxxxx 	:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_VALOR"})
Local nX		:= 0
Local n3gxxxxxx:= 0
Local o1exx
Local n4exxxxx
Local c3nxxxxx   := SuperGetMv("MV_CALCITF",.F.,"2")
Local l33xxxx := .F.
Local c32xxxx
Local c34xxxx
Local n33xxxxxx
Local l37xxxxxxx := Existblock("F085ANOPA")
Local l3qxxxxx := FindFunction("ModelF999") .And. FindFunction("VlTudoF999") .And. IsInCallStack("AIxxxxxxxx") .And. ModelF999()

Private oYxx,o4fxxxxx

Default a1qxxxxxx	:=	{}

If l10xxxxxx
	nJxxxx ++
Endif
If cPaisLoc $ "EQU|DOM|COS" .and. nPxx==2
	If Len(a1qxxxxxx)==0
		Aadd(a1qxxxxxx,{0,""})
	Else
		SEF->(MsUnlock())
		a1qxxxxxx:={}
		Aadd(a1qxxxxxx,{0,""})
	Endif
Endif
If lBxxxx == Nil
	lBxxxx := (GetNewPar("MV_RETPA","N") == "S")
EndIf

l1x	:=	If(l1x==Nil,.F.,l1x)
n3sxxxxx:=	If(n3sxxxxx==Nil,0,n3sxxxxx)
n13xxx := IIf( Type("n13xxx")=="U", 1, n13xxx)

If l3qxxxxx .And. !l1lxxxxxx
	lOxx := VlTudoF999(.F.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao da digitacao dos saldos a pagar dos titulos escolhidos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOxx .And. n13xxx <= 0
	Help(" ",1,"VALNEG")
	lOxx := .F.
EndIf

If lOxx .And. Type("c2mxxxxx")<>"U" .and. Type("cKxxx")<>"U"
	If  Empty(c2mxxxxx) .or. Empty(cKxxx)
		Help(" ",1,"Obrigat")
		lOxx := .F.
	Else
		SA2->(DbsetOrder(1))
		If !(SA2->(DbSeek(xFilial("SA2")+c2mxxxxx+cKxxx) ))
			Help(" ",1,"NOFORNEC")
			lOxx := .F.
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao do preechimento dos dados para o calculo de rentencao no PA ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nPxx	==	2 .And. lOxx .And. l1x .And. lBxxxx .And. ((Substr(cAxxxxx,2,1) == "S") .Or. (Substr(cAxxxxx,3,1) == "S") .Or. (Substr(cAxxxxx,6,1) == "S"))) .And. cPaisLoc == "ARG"

	//Valor base para todos os impostos
	If n12xxxx == 0
		lOxx := .F.
	Endif

	//IVA e IB
	If ((Substr(cAxxxxx,2,1) == "S") .Or. (Substr(cAxxxxx,3,1) == "S")) .And. (AllTrim(c0x) == "" .Or. AllTrim(cDxxx) == "")
		lOxx := .F.
	Endif

	//SUSS
	If (Substr(cAxxxxx,6,1) == "S") .And. (AllTrim(n11xxxx) == "" .Or. AllTrim(cPxxxx) == "")
		lOxx := .F.
	Endif

	If !lOxx
		MsgAlert(STR0250)
    Endif

Endif

If nPxx	==	1 .and. lOxx
	If	n47xxxx	<	0 .And. lOxx
		MsgAlert(STR0103) //"Escoja un valor mayor (o igual) que cero."
		lOxx	:=	.F.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao dos titulos entregues para o pago na seleccao de ³
	//³pagamento diferenciado.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nPxx == 2 .and. lOxx
	If nJxxxx == 4
		n1sxxx	:=	0
		For nX	:=	1	To	Len(a1dxx)
			If !a1dxx[nX][Len(a1dxx[nX])]
				n1sxxx++
			Endif
		Next
		If n1sxxx == 0
			Help("",1,"NoCols")
			lOxx	:=	.F.
		ElseIf !l1x	.And. a4ixxxx[Len(a4ixxxx)] > 0 .and. !lBxxxx
			lOxx	:=	MsgYesNo(OemToAnsi(STR0104 + GetMv("MV_SIMB"+Alltrim(Str(n1axxxxxx)))+ TransForm(a4ixxxx[Len(a4ixxxx)],Tm(a4ixxxx[Len(a4ixxxx)],18,n7xxx)) +; //"Faltan "
			STR0105+CHR(13)+CHR(10)+; //" o su equivalente en otra moneda, para pagar los titulos escogidos."
			STR0106+CHR(13)+CHR(10)+; //"Si confirma, la diferencia sera paga de la forma escogida para el resto de las OP."
			STR0107),OemToAnsi(STR0040)) //"¨ Desea confirmar ? "###"Confirmar"
		ElseIf  !l1x .And. a4ixxxx[Len(a4ixxxx)] < 0	.and. !lBxxxx
			If l37xxxxxxx
				lOxx := ExecBlock("F085ANOPA",.F.,.F.,{a4ixxxx[Len(a4ixxxx)]})
			Else
			lOxx	:=	MsgYesNo(OemToAnsi(STR0109+ GetMv("MV_SIMB"+Alltrim(Str(n1axxxxxx))) + TransForm(a4ixxxx[Len(a4ixxxx)]*-1,Tm(a4ixxxx[Len(a4ixxxx)],18,n7xxx)) +; //"Sobran "
			STR0110+CHR(13)+CHR(10)+; //" o sus equivalentes en otras monedas, para pagar los titulos escogidos."
			STR0111+CHR(13)+CHR(10)+; //"Si confirma, seran generados PA por la diferencia "
			STR0107),OemToAnsi(STR0108)) //"¨ Desea confirmar ? "###"Confirmar"
			Endif
		ElseIf  !l1x .And. lBxxxx .And. a4ixxxx[Len(a4ixxxx)] <> 0
			For nX:=1 to Len(a1dxx)
				n3gxxxxxx:= n3gxxxxxx+ a1dxx[nX][n9xxxxx]
		    Next
		    	If a4ixxxx[Len(a4ixxxx)] < 0
					lOxx	:=	MsgYesNo(OemToAnsi(STR0109+ GetMv("MV_SIMB"+Alltrim(Str(n1axxxxxx))) + TransForm(a4ixxxx[Len(a4ixxxx)]*-1,Tm(a4ixxxx[Len(a4ixxxx)],18,n7xxx)) +; //"Sobran "
					STR0110+CHR(13)+CHR(10)+; //" o sus equivalentes en otras monedas, para pagar los titulos escogidos."
					STR0111+CHR(13)+CHR(10)+; //"Si confirma, seran generados PA por la diferencia "
					STR0107),OemToAnsi(STR0108)) //"¨ Desea confirmar ? "###"Confirmar"
                ElseIf a4ixxxx[Len(a4ixxxx)] > 0
					lOxx	:=	MsgYesNo(OemToAnsi(STR0104 + GetMv("MV_SIMB"+Alltrim(Str(n1axxxxxx)))+ TransForm(a4ixxxx[Len(a4ixxxx)],Tm(a4ixxxx[Len(a4ixxxx)],18,n7xxx)) +; //"Faltan "
					STR0105+CHR(13)+CHR(10)+; //" o su equivalente en otra moneda, para pagar los titulos escogidos."
					STR0106+CHR(13)+CHR(10)+; //"Si confirma, la diferencia sera paga de la forma escogida para el resto de las OP."
					STR0107),OemToAnsi(STR0040)) //"¨ Desea confirmar ? "###"Confirmar"
		       	   //	Aviso(STR0163, STR0162,{"OK"}  ) //" Valores dos titulos informados esta diferente do valor total da Op"###"Valor"
		        	//lOxx:=.F.
		        EndIf
		ElseIf lBxxxx	.And. l1x
			For nX	:=	1	To	Len(a1dxx)
				If !a1dxx[nX][Len(a1dxx[nX])]
					n3exxxxxx	+=	xMoeda(a1dxx[nX][n3fxxxxxx],val(a1dxx[nX][n4bxxxx]),1,dDataBase,,a19xxxxxx[val(a1dxx[nX][n4bxxxx])][2])
				EndIf
			Next
				If n3exxxxxx <> n3sxxxxx
					AVISO(STR0163, STR0162+"."+CRLF+"Informar valores para el pago por el total de "+GetMv("MV_SIMB1")+TransForm(n3sxxxxx,PesqPict("SE2","E2_VALOR"))+".",{"OK"},2  ) //" Valores dos titulos informados esta diferente do valor total da Op"###"Valor"
					lOxx	:=	.F.
				Endif
		Endif

		//Validacao para quando sejam feitas retencoes nos PA

		If lOxx
			If Len(a3bxxxxxxx) < Len(a1dxx)
				AAdd(a3bxxxxxxx,0)
			Endif
			For nX	:=	1	To	Len(a3bxxxxxxx)
				//Se for um registro de cheque de terceiro e esta apagado, limpo ele
				If  a1dxx[nX][Len(a1dxx[nX])]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Marco o a1dxx com array zerado pra dar aDel e aSize na saida.  ³
					//³Se fazer um adel agora, perco a referencia direta entre o aCols³
					//³e o a3bxxxxxxx                                                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					a1dxx[nX]	:=	{}
					If a3bxxxxxxx[nX] > 0
						SE1->(MsGoTo(a3bxxxxxxx[nX]))
						Replace	SE1->E1_OK	With "  "
						SE1->(MsRUnlock(a3bxxxxxxx[nX]))
					Endif
				Endif
			Next
			n0xx	:=	0
			For nX:=1	To Len(a1dxx)
				If a1dxx[nX] <> Nil .And. Len(a1dxx[nX]) == 0
					aDel(a1dxx,nX)
					aDel(a3bxxxxxxx,nX)
					n0xx++
				Endif
			Next
			aSize(a1dxx			,Len(a1dxx)		-n0xx)
			aSize(a3bxxxxxxx	,Len(a3bxxxxxxx)-n0xx)
		Endif
	Else
		For nX	:=	1	To Len(a3bxxxxxxx)
			If a3bxxxxxxx[nX] > 0
				SE1->(MsGoTo(a3bxxxxxxx[nX]))
				Replace	SE1->E1_OK	With "  "
				SE1->(MsRUnlock(a3bxxxxxxx[nX]))
			Endif
		Next
		SA6->(DbSetOrder(1))
		If	(EMPTY(cNxxxx).Or.Empty(c1axxxxx).Or.Empty(cOxxxx)) .Or. ;
			!SA6->(DbSeek(xFilial()+cNxxxx+c1axxxxx+cOxxxx))
			Help("",1,"BCOBRANCO")
			lOxx	:=	.F.
		Else
			If nJxxxx	<> 3 .And. SA6->A6_COD $ GetMV("MV_CARTEIR")
				Help("",1,"a085ChqCar")
				lOxx	:=	.F.
			Endif
		Endif
	Endif
Endif

If Type("a4ixxxx")<>"U" .And. !l1x .And. a4ixxxx[Len(a4ixxxx)] < 0	.and. lBxxxx .And. lOxx
	DEFINE MSDIALOG o1exx FROM 30,40  TO 200,400 TITLE OemToAnsi(STR0189) Of oMainWnd PIXEL  // "Orden de pago del proveedor "

	//Titulos por pagar
 		@ 05,004 To 80,175 Pixel Of  o1exx

 			@ 10,015 SAY OemToAnsi(STR0190)SIZE 250, 7 OF o1exx PIXEL
	@ 20,015 SAY OemToAnsi(STR0191) SIZE 250, 7 OF o1exx PIXEL

	@ 40,006 SAY OemToAnsi(STR0184) SIZE 30, 7 OF o1exx PIXEL COLOR CLR_HBLUE //Codigo Fiscal
	@ 40,025 MSGET c8xx	F3 "SF4" Picture "@S3"  Valid F10xxxxxxx(@n1cxxxxx,Iif(Type(c4jxxxx)<> "U",c4jxxxx,""),Iif(Type(c4jxxxxx)<> "U",c4jxxxxx,"")) SIZE 15, 7 PIXEL OF o1exx // WHEN nJxxxx<>4

	@ 40,75 SAY OemToAnsi(STR0159) SIZE 45, 7 OF o1exx PIXEL COLOR CLR_HBLUE //Provincia
	@ 40,119 MSGET cDxxx F3 "12" Picture "@!" Valid F10xxxxxxx(@n1cxxxxx,Iif(Type(c4jxxxx)<> "U",c4jxxxx,""),Iif(Type(c4jxxxxx)<> "U",c4jxxxxx,""))  SIZE 15, 7 PIXEL OF o1exx // WHEN nJxxxx<>4

  	DEFINE SBUTTON FROM 57,070  Type 1 Action If((!Empty(c8xx)  .And. !Empty(cDxxx)),(n1uxx := 1,o1exx:End()),HELP(" ",1,"OBRIGAT",,SPACE(45),3,0)) ENABLE PIXEL OF o1exx
	Activate Dialog o1exx CENTERED
EndIf

If cPaisLoc $ "EQU|DOM" .and. nPxx==2
	If	nJxxxx<=1
		lOxx	:=	.F.
		MsgAlert(STR0224) //"Selecione a forma de pagamento!"
	Endif
Endif

If lOxx
   lOxx:=lAxxxxxx(1,c15xxxx,SA6->A6_COD,nJxxxx)
Endif
Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a085FldOk1ºAutor  ³Bruno Sobieski      º Data ³  10/19/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Valida a digitacao do campo  e o total para a nova moeda dgiº±±
±±º          ³ tada.                                                      º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a4xxxxxxxx(b49xxxx)
Local c1txxx	:=	ReadVar()
Local nMxx 		:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])==Alltrim(Substr(c1txxx,4))})
Local n3hxxxxxx	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_TIPO"   })
Local n3ixxxxxx	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_MOEDA"  })
Local n3jxxxxxx	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_PAGAR"  })
Local n3kxxxxxx	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_SALDO"  })
Local n3lxxxxxx	:= 	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_MULTA"  })
Local n3mxxxxxx	:= 	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_JUROS"  })
Local n3nxxxxxx	:= 	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_DESCONT"})
Local n3oxxxxxx	:= 	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_VALOR"  })
Local n3pxxxxxx	:= 	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="NVLMDINF"  })
Local lOxx		:=	.T.
Local nWxxxx
Local nX := 0

//Zerar descontos de cabecalho quando se modifica alguma campo de valor da linha
If (Alltrim(a4axxxx[nMxx][2]) == "E2_PAGAR" .Or. 	AllTrim(a4axxxx[nMxx][2]) == "E2_JUROS" .Or. AllTrim(a4axxxx[nMxx][2]) == "E2_MULTA" )
	For nX:=1	To	Len(a1dxx)
		a1dxx[nX][n3jxxxxxx]	+= a1dxx[nX][n44xxxxx]
		a1dxx[nX][n44xxxxx]	:= 0
	Next
	n48xxxxx	:=	0
	n49xxxxx	:=	0
Endif
If	a1dxx[n][n3hxxxxxx]	$	MV_CPNEG+"/"+MVPAGANT
	//Se o titulo diminui do valor total, so posso editar o campo E2_PAGAR
	If (a4axxxx[nMxx][2] == "E2_DESCONT".Or. 	Trim(a4axxxx[nMxx][2]) == "E2_JUROS" .Or. Trim(a4axxxx[nMxx][2]) == "E2_MULTA" )
		lOxx	:=	.F.
	Else
		n47xxxx := 0
		If !(cPaisLoc $ "EQU|COL|PER") 
			a1dxx[n][n3kxxxxxx]+= a1dxx[n][n3jxxxxxx]
		EndIf
		If cPaisLoc $ "MEX" .AND. a4axxxx[n3jxxxxxx][2]<>Right(c1txxx,LEN(ALLTRIM(a4axxxx[n3jxxxxxx][2])))
			a1dxx[n][n3jxxxxxx]:= Round(xMoeda(&(c1txxx),n1axxxxxx,a1dxx[N][n3ixxxxxx],,5),MsDecimais(n1axxxxxx))
		ElseIf cPaisLoc $ "BOL" .AND. a4axxxx[n3jxxxxxx][2]<>Right(c1txxx,LEN(ALLTRIM(a4axxxx[n3jxxxxxx][2])))
			a1dxx[n][n3jxxxxxx]:= Round(xMoeda(&(c1txxx),n1axxxxxx,a1dxx[N][n3ixxxxxx],,5,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Else
			If !cPaisLoc $ "PAR|CHI|URU|BOL|EQU|COL|PER"
				a1dxx[n][n3jxxxxxx]:= &(c1txxx)
			EndIF
		Endif
		If cPaisLoc $ "EQU|COL|PER"
			a1dxx[n][n3kxxxxxx]-= a1rxxx[n] - a1dxx[n][n3jxxxxxx]
			a1dxx[n][n3jxxxxxx]:= Iif(Alltrim(c1txxx)== "M->E2_PAGAR",M->E2_PAGAR,a1dxx[n][n3jxxxxxx])
			a1dxx[n][n3kxxxxxx]+= a1rxxx[n] - a1dxx[n][n3jxxxxxx]
		Else
			a1dxx[n][n3kxxxxxx]+= a1dxx[n][n3jxxxxxx]
			a1dxx[n][n3kxxxxxx]-= a1dxx[n][n3jxxxxxx]
		EndIf
		Aeval(a1dxx,{|x,y|,Iif(a1dxx[y][n3hxxxxxx] $	MV_CPNEG+"/"+MVPAGANT,n47xxxx -= Round(xMoeda(a1dxx[y][n3jxxxxxx],a1dxx[y][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[y][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)),n47xxxx += Round(xMoeda(a1dxx[y][n3jxxxxxx],a1dxx[y][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[y][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)))})
	Endif
Else
	nWxxxx	:=	IIf(a4axxxx[nMxx][2] == "E2_DESCONT",-1,1)

	If nWxxxx < 0
		If (a1rxxx[n] - &(c1txxx)) < 0
			Help("",1,"DESC>SALDO")
			lOxx	:=	.F.
		Else
			n48xxxxx 	+=	Round(xMoeda(&(c1txxx)-a1dxx[n][nMxx],a1dxx[n][n3ixxxxxx],n1axxxxxx,,5,a19xxxxxx[a1dxx[n][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			//Zerar o percentagem de desconto pois o desconto comeca a ser individual (Nota por Nota)...
			n49xxxxx	:=	0
			If cPaisLoc $ "PER"
				a1dxx[n][n3jxxxxxx] := a1dxx[n][n3jxxxxxx] - (M->E2_DESCONT - a1dxx[n][n3nxxxxxx])
				n1vxxxxxx			+= Round(xMoeda((M->E2_DESCONT - a1dxx[n][n3nxxxxxx]),a1dxx[n][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[n][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Else
				a1dxx[n][n3jxxxxxx] := (a1rxxx[n] + a1dxx[n][n3mxxxxxx] + a1dxx[n][n3lxxxxxx]) - (M->E2_DESCONT + a1dxx[n][n3kxxxxxx])
			EndIf
			If a1dxx[n][n3jxxxxxx] < 0
				a1dxx[n][n3kxxxxxx] := a1dxx[n][n3kxxxxxx] + a1dxx[n][n3jxxxxxx]
	 			a1dxx[n][n3jxxxxxx] := 0
			EndIf
			n47xxxx := 0
			Aeval(a1dxx,{|x,y|,Iif(a1dxx[y][n3hxxxxxx] $	MV_CPNEG+"/"+MVPAGANT,n47xxxx -= Round(xMoeda(a1dxx[y][n3jxxxxxx],a1dxx[y][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[y][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)),n47xxxx += Round(xMoeda(a1dxx[y][n3jxxxxxx],a1dxx[y][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[y][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)))})
			n47xxxx	+=	n4cxxxxx
		Endif
	Else
		//Atualizar a1dxx , antes de acabar a validacao, para que seja recalculado o desconto
		//de acordo com a Porcentagem do cabeçalho
		If Alltrim(c1txxx) $"M->E2_PAGAR|M->NVLMDINF"
			If Alltrim(c1txxx)== "M->E2_PAGAR"
			nDiff	:=	Round(xMoeda(M->E2_PAGAR 	,a1dxx[n][n3ixxxxxx]	,n1axxxxxx	,,5,a19xxxxxx[a1dxx[n][n3ixxxxxx]][2],	a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))-;
						Round(xMoeda(a1dxx[n][1]	,a1dxx[n][n3ixxxxxx]	,n1axxxxxx	,,5,a19xxxxxx[a1dxx[n][n3ixxxxxx]][2],	a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Else
				nDiff	:=	M->NVLMDINF-a1dxx[n][n3pxxxxxx]
			EndIf
			n47xxxxx	+= IIf(!cPaisLoc $ 'PER|MEX', nDiff, 0)
			a1dxx[n][n3kxxxxxx]-= (a1rxxx[n]+ a1dxx[n][n3mxxxxxx]+ a1dxx[n][n3lxxxxxx]) - (a1dxx[n][n3jxxxxxx] + a1dxx[n][n3nxxxxxx])
			a1dxx[n][n3jxxxxxx]:= Iif(Alltrim(c1txxx)== "M->E2_PAGAR",M->E2_PAGAR,a1dxx[n][n3jxxxxxx])
			a1dxx[n][n3kxxxxxx]+= (a1rxxx[n]+ a1dxx[n][n3mxxxxxx]+ a1dxx[n][n3lxxxxxx]) - (a1dxx[n][n3jxxxxxx] + a1dxx[n][n3nxxxxxx])
		ElseIf c1txxx == "M->E2_JUROS"
			a1dxx[n][n3jxxxxxx] := (a1rxxx[n] + M->E2_JUROS + a1dxx[n][n3lxxxxxx]) - (a1dxx[n][n3nxxxxxx] + a1dxx[n][n3kxxxxxx])
			nDiff	:=	Round(xMoeda(&(c1txxx)		,a1dxx[n][n3ixxxxxx]	,n1axxxxxx	,,5,a19xxxxxx[a1dxx[n][n3ixxxxxx]][2],	a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))-;
						Round(xMoeda(a1dxx[n][nMxx]	,a1dxx[n][n3ixxxxxx]	,n1axxxxxx	,,5,a19xxxxxx[a1dxx[n][n3ixxxxxx]][2],	a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			n47xxxxx	+=	nDiff
		ElseIf c1txxx == "M->E2_MULTA"
			a1dxx[n][n3jxxxxxx] := (a1rxxx[n] + a1dxx[n][n3mxxxxxx] + M->E2_MULTA) - (a1dxx[n][n3nxxxxxx] + a1dxx[n][n3kxxxxxx])
			nDiff	:=	Round(xMoeda(&(c1txxx)		,a1dxx[n][n3ixxxxxx]	,n1axxxxxx	,,5,a19xxxxxx[a1dxx[n][n3ixxxxxx]][2],	a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))-;
						Round(xMoeda(a1dxx[n][nMxx]	,a1dxx[n][n3ixxxxxx]	,n1axxxxxx	,,5,a19xxxxxx[a1dxx[n][n3ixxxxxx]][2],	a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			n47xxxxx	+=	nDiff
		EndIf
		If a1dxx[n][n3jxxxxxx] < 0
			a1dxx[n][n3kxxxxxx] := a1dxx[n][n3kxxxxxx] + a1dxx[n][n3jxxxxxx]
 			a1dxx[n][n3jxxxxxx] := 0
		EndIf
		n47xxxx := 0
		Aeval(a1dxx,{|x,y|,Iif(a1dxx[y][n3hxxxxxx] $	MV_CPNEG+"/"+MVPAGANT,n47xxxx -= Round(xMoeda(a1dxx[y][n3jxxxxxx],a1dxx[y][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[y][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)),n47xxxx += Round(xMoeda(a1dxx[y][n3jxxxxxx],a1dxx[y][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[y][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)))})
		n47xxxx	+=	n4cxxxxx
	EndIf
Endif
//ANGOLA
If (cPaisLoc ==	"ARG" .Or. cPaisLoc $ "URU|BOL|PTG|ANG|PER|PAR") .And. lOxx //.And.	a1dxx[n][nMxx]	<>	&(c1txxx)
	Eval(b49xxxx)
Endif

o4bxxxxx:Refresh()
o4axxxxx:Refresh()
o46xxxx:Refresh()
o46xxxxx:Refresh()

Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a085FldOk2ºAutor  ³Bruno Sobieski      º Data ³  10/19/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Valida a digitacao dos itens do a1dxx do pagamento diferenciº±±
±±º          ³ ado de Ordens de Pago                                      º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a5xxxxxxxx(l1x)
Local c1txxx	:=	ReadVar()
Local nMxx 		:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="EK_TIPODOC"})
Local n1uxxx 	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="EK_TIPO"})
Local n9xxxxx 	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="EK_VALOR"})
Local n4cxxxx 	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="EK_BANCO"})
Local lOxx		:=	.T.
Local n18xxx	:=	1

l1x	:=	If(l1x==Nil,.F.,l1x)
If l1x
	If lOxx .and. cPaisLoc $ "DOM"
		If lOxx .and. c1txxx == "M->EK_TIPO"
			If RTRIM(M->EK_TIPO) == "EF" .and. a1dxx[n][n9xxxxx] >= n12xxxxx
            Help(" ",1,"HELP",STR0229,STR0230,1,0)//"FA085A - LIMITE ITF","Pagamento disponivel apenas com Cheque ou Transferência Bancária."
            lOxx:=.F.
    		Endif
	      If lOxx .and. RTRIM(M->EK_TIPO) == "EF" .and. !Empty(a1dxx[n][n4cxxxx])
	      	If !(a1dxx[n][n4cxxxx] $ (Left(GetMv("MV_CXFIN"),TamSX3("A6_COD")[1])+"/"+GetMv("MV_CARTEIR")) .or. !IsCaixaLoja(a1dxx[n][n4cxxxx]))
					MsgAlert(STR0215+a1dxx[n][n4cxxxx]+STR0231)  //" não recebe lançamento do tipo EF."
					lOxx:=.F.
				Endif
			Endif
    	Endif
		If lOxx .and. c1txxx == "M->EK_VALOR"
			If M->EK_VALOR >= n12xxxxx .and. Rtrim(a1dxx[n][n1uxxx]) == "EF"
            Help(" ",1,"HELP",STR0229,STR0230,1,0) //"FA085A - LIMITE ITF","Pagamento disponivel apenas com Cheque ou Transferência Bancária."
            lOxx:=.F.
    		Endif
    	Endif
		If lOxx .and. c1txxx == "M->EK_BANCO"
	      If !Empty(M->EK_BANCO) .and.  !(M->EK_BANCO $ (Left(GetMv("MV_CXFIN"),TamSX3("A6_COD")[1])+"/"+GetMv("MV_CARTEIR")) .or. IsCaixaLoja(M->EK_BANCO))
	     		If Rtrim(a1dxx[n][n1uxxx]) == "EF"
					MsgAlert(STR0215+M->EK_BANCO+STR0231) //" não recebe lançamento do tipo EF."
					lOxx:=.F.
				Endif
			Endif
		Endif
   Endif
	If lOxx	.And. !Empty(a1dxx[n][nMxx])
		If c1txxx	==	"M->EK_VALOR" .And. !Empty( a1dxx[n][nUxxxxxxx])
			a1dxx[n][n9xxxxx]	:=	&(c1txxx)
			aSxxxxxxxx(Iif(l1x,Nil,o1ixxx)	,l1x)
		ElseIf c1txxx == "M->EK_BANCO"	.And. SA6->A6_COD==&(c1txxx)
			n18xxx	:=	Iif(SA6->(FieldPos("A6_MOEDAP")) > 0 .And. SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA)
			a1dxx[n][nUxxxxxxx]	:=	Alltrim(Str(MAX(n18xxx,1)))
			aSxxxxxxxx(Iif(l1x,Nil,o1ixxx)	,l1x)
		Endif
	Endif
Else
	If c1txxx <> "M->EK_TIPODOC"  .And. a1dxx[n][nMxx]	==	"3"
		Help("",1,"ChqTerc")
		lOxx	:=	.F.
	Endif
	If lOxx .and. cPaisLoc $ "DOM"
		If lOxx .and. c1txxx == "M->EK_TIPO"
			If RTRIM(M->EK_TIPO) == "EF" .and. a1dxx[n][n9xxxxx] >= n12xxxxx
            Help(" ",1,"HELP",STR0229,STR0230,1,0) //"FA085A - LIMITE ITF","Pagamento disponivel apenas com Cheque ou Transferência Bancária."
            lOxx:=.F.
    		Endif
	      If lOxx .and. RTRIM(M->EK_TIPO) == "EF" .and. !Empty(a1dxx[n][n4cxxxx])
	      	If !(a1dxx[n][n4cxxxx] $ (Left(GetMv("MV_CXFIN"),TamSX3("A6_COD")[1])+"/"+GetMv("MV_CARTEIR")) .or. !IsCaixaLoja(a1dxx[n][n4cxxxx]))
					MsgAlert(STR0215+a1dxx[n][n4cxxxx]+STR0231) //" não recebe lançamento do tipo EF."
					lOxx:=.F.
				Endif
			Endif
    	Endif
		If lOxx .and. c1txxx == "M->EK_VALOR"
			If M->EK_VALOR >= n12xxxxx .and. Rtrim(a1dxx[n][n1uxxx]) == "EF"
            Help(" ",1,"HELP",STR0229,STR0230,1,0)//"FA085A - LIMITE ITF","Pagamento disponivel apenas com Cheque ou Transferência Bancária."
            lOxx:=.F.
    		Endif
    	Endif
		If lOxx .and. c1txxx == "M->EK_BANCO"
	      If !Empty(M->EK_BANCO) .and.  !(M->EK_BANCO $ (Left(GetMv("MV_CXFIN"),TamSX3("A6_COD")[1])+"/"+GetMv("MV_CARTEIR")) .or. IsCaixaLoja(M->EK_BANCO))
	     		If Rtrim(a1dxx[n][n1uxxx]) == "EF"
					MsgAlert(STR0215+M->EK_BANCO+STR0231) //" não recebe lançamento do tipo EF."
					lOxx:=.F.
				Endif
			Endif
		Endif
	Endif
	If lOxx	.And. !Empty(a1dxx[n][nMxx])
		If c1txxx	==	"M->EK_VALOR" .And. !Empty( a1dxx[n][nUxxxxxxx])
			a1xxxxxxxxx(a1dxx[n][n9xxxxx],	Val(a1dxx[n][nUxxxxxxx]), 1,o1ixxx,l1x)
			a1dxx[n][n9xxxxx]	:=	&(c1txxx)
			a1xxxxxxxxx(a1dxx[n][n9xxxxx],	Val(a1dxx[n][nUxxxxxxx]), -1,o1ixxx,l1x)
		ElseIf c1txxx == "M->EK_BANCO"	.And. SA6->A6_COD==&(c1txxx)
			a1xxxxxxxxx(a1dxx[n][n9xxxxx], Val(	a1dxx[n][nUxxxxxxx]), 1,o1ixxx,l1x)
			CarregaSA6(M->EK_BANCO,a1dxx[N][n7xxxxx],a1dxx[N][nWxxxxxxx],.T.)
 			n18xxx	:=	Iif(SA6->(FieldPos("A6_MOEDAP")) > 0 .And. SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA)
			a1dxx[n][nUxxxxxxx]	:=	Alltrim(Str(MAX(n18xxx,1)))
			a1xxxxxxxxx(a1dxx[n][n9xxxxx],	Val(a1dxx[n][nUxxxxxxx]), -1,o1ixxx,l1x)
		ElseIf c1txxx == "M->EK_AGENCIA"	.And. sA6->A6_AGENCIA==&(c1txxx)
			a1xxxxxxxxx(a1dxx[n][n9xxxxx], Val(	a1dxx[n][nUxxxxxxx]), 1,o1ixxx,l1x)
			CarregaSA6(a1dxx[N][nVxxxxxxx],M->EK_AGENCIA,a1dxx[N][nWxxxxxxx],.T.)
 			n18xxx	:=	Iif(SA6->(FieldPos("A6_MOEDAP")) > 0 .And. SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA)
			a1dxx[n][nUxxxxxxx]	:=	Alltrim(Str(MAX(n18xxx,1)))
			a1xxxxxxxxx(a1dxx[n][n9xxxxx],	Val(a1dxx[n][nUxxxxxxx]), -1,o1ixxx,l1x)
		ElseIf c1txxx == "M->EK_CONTA"	.And. SA6->A6_NUMCON==&(c1txxx)
			a1xxxxxxxxx(a1dxx[n][n9xxxxx], Val(	a1dxx[n][nUxxxxxxx]), 1,o1ixxx,l1x)
			CarregaSA6(a1dxx[N][nVxxxxxxx],a1dxx[N][n7xxxxx],M->EK_CONTA,.T.)
 			n18xxx	:=	Iif(SA6->(FieldPos("A6_MOEDAP")) > 0 .And. SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA)
			a1dxx[n][nUxxxxxxx]	:=	Alltrim(Str(MAX(n18xxx,1)))
			a1xxxxxxxxx(a1dxx[n][n9xxxxx],	Val(a1dxx[n][nUxxxxxxx]), -1,o1ixxx,l1x)
		Endif
	Endif
EndIf

Return	lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a085aRecalºAutor  ³Bruno Sobieski      º Data ³  10/19/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Recalcula as retencoes                                      º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function a6xxxxxxxx(nMxx,a3xx,n3axxxxxx,n44xxxxx,n2cxxxx,o3bxxxx,n1nxxx,;
o1mxxx,n3dxxxx,o3lxxxx,n3exxxx,o3mxxxx,a35xxxxxxx,n3zxxxxx,o40xxxxx,;
n3wxxxxx,o3vxxxxx,n3gxxxx,o3nxxxx,n47xxxxx,o46xxxxx,a2fxxxxxxx,l1vxxx,l1wxxx,n1pxxx,o1qxxx,n3fxxxx,o3oxxxx,n4cxxxxx,n3uxxxx,o3pxxxx,n3hxxxx,o3qxxxx,n3ixxxx)

Local aGxx		:=	{} ,nA:=0,nP:=0,nZ:=0
Local a1exxxx	:=	{}
Local a3rxxxx	:=	aClone(a3xx[nMxx])
Local nVxxxx
Local c2mxxxxx	:=	a3rxxxx[1][1][_F8LXXXX]
Local cKxxx		:=	a3rxxxx[1][1][_L23X]
Local lZxxxx 	:= .T.
Local a25xxxxx	:= {}
Local cUxxx    	:= ""
Local nX:=0, nY:=0 ,nI:=0
Local n27xxxxx := 1
Local nMxxx := 1
Local l1dxxxxx 	:= .F.
Local n31xxxx  	:= 0
Local n30xxxx  	:= 0
Local n2bxxxx 	:= 0
Local n4dxxxx	:= 0
Local n1yxxx	:= 1/(10^MsDecimais(n1axxxxxx)) //valor redutor - diferença de centavos
Local a4gxxxxx	:= {}
Local aNxxx		:= {}
Local n3qxxxxxx := 0
Local aSxxxx	:= {}
Local nOxxx:=0
Local n28xxxxx := 0
Local nYxxxx
Local nZxx :=0
Local n4hxxxxx	:= 0
Local n38xxxxxxx := 0
Local c2lxxxxx := "2"

DEFAULT l1vxxx	:=	.T.
DEFAULT n3axxxxxx	:=	0
DEFAULT n44xxxxx	:=	0
DEFAULT a2fxxxxxxx	:=	{}
DEFAULT n4cxxxxx := 0
DEFAULT l1wxxx	:= .F.
DEFAULT n47xxxxx := 0
DEFAULT n3dxxxx :=0
DEFAULT n1nxxx :=0
DEFAULT n2cxxxx :=0
DEFAULT n3uxxxx :=0
If cPaisLoc=="PAR"
   c2lxxxxx  := SuperGetMV("MV_TRETIVA",.F.,"2")
EndIf

//Verifica se o fornecedor é monotributista
dbSelectArea("SA2")
dbGoTop()
dbSetOrder(1)
If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
	SE2->(DbGoTo(a3rxxxx[1][1][_R2GXX]))
	SA2->(dbSeek(SE2->E2_MSFIL+c2mxxxxx+cKxxx))
Else
	SA2->(dbSeek(xFilial("SA2")+c2mxxxxx+cKxxx))
Endif
If SA2->(Found())
     l1dxxxxx := Iif(SA2->A2_TIPO == "M" .And. SA2->(FieldPos("A2_CMONGAN"))>0,.T.,.F.)
Endif

ProcRegua(Len(a3rxxxx))
DbSelectArea("SE2")
nTotVL:=0
n2kxxx:=0
n1oxxx:=0
aVxxxxx:={}

If lBxxxx == Nil
	lBxxxx := (GetNewPar("MV_RETPA","N") == "S")
EndIf
If Type("n48xxxxx")=="U"
	n48xxxxx:=0
EndIf

For nA:=1	To	Len(a3rxxxx[1])
	SE2->(MsGoto(a3rxxxx[1][nA][_R2GXX]))
	aAdd(a4gxxxxx, {})

	If l1vxxx .And. Type("a1dxx")<>"U"
		nVxxxx	:=	IIf(n3axxxxxx > 0, a1dxx[nA][n3axxxxxx],0)
		a3rxxxx[1][nA][_P2JXX  ]	:=	a1dxx[nA][1]
		a3rxxxx[1][nA][_J2IXX  ]	:= nVxxxx
		a3rxxxx[1][nA][_D8PXXXX] 	:= a35xxxxxxx[nA]
		If cPaisLoc == "PAR"
			a3rxxxx[1][nA][_S3NXXX ]	:=	a1dxx[nA][2]
		EndIf
	Endif

	If cPaisLoc $ "URU|BOL" .And. !(SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG)
		aGxx	:=	C3xxxxxxxxx(cAxxxxx,,a3rxxxx[1][nA][_P2JXX])
		If Len(aGxx) > 0
			a3rxxxx[1][nA][_R8RXXXX] :=aClone(aGxx)
		Endif

		aGxx:={}
		aGxx	:=	CExxxxxxx(cAxxxxx,,a3rxxxx[1][nA][_P2JXX])
		If Len(aGxx) > 0
			a3rxxxx[1][nA][_R2LXX] :=aClone(aGxx)
		Endif

	EndIf
	If cPaisLoc == "PTG"
		//+----------------------------------------------------------------+
		//° Generar las Retención de IVA.                                  °
		//+----------------------------------------------------------------+
		If (SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG)
			aGxx	:=	CMxxxxxxxx(cAxxxxx,-1,a3rxxxx[1][nA][_P2JXX ],nMxxx)
		Else
			aGxx	:=	C2xxxxxxxx(cAxxxxx,,a3rxxxx[1][nA][_P2JXX  ],,,,nMxxx)
		Endif
		If Len(aGxx) > 0
			a3rxxxx[1][nA][_R3PXXX]	:=aClone(aGxx)
		Endif

		//+----------------------------------------------------------------+
		//° Generar las Retención de IRC.                                  °
		//+----------------------------------------------------------------+
		aGxx	:=	CUxxxxxxxx(Iif(SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG,-1,1),a3rxxxx[1][nA][_P2JXX  ])
		If Len(aGxx) > 0
			a3rxxxx[1][nA][_R3SXXX]	:=aClone(aGxx)
		Endif

	Endif
	If cPaisLoc == "ANG"
		//+----------------------------------------------------------------+
		//° Retencoes de Imposto sobre Empreitadas	                      °
		//+----------------------------------------------------------------+
		If (SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG)
			aGxx	:=	C12xxxxxxx(a3rxxxx[1][nA][_P2JXX ],.T.,-1)
		Else
			aGxx	:=	C12xxxxxxx(a3rxxxx[1][nA][_P2JXX ])
		Endif
		If Len(aGxx) > 0
			a3rxxxx[1][nA][_R3UXXX]	:=aClone(aGxx)
		Endif

	Endif
   	If cPaisLoc == "PER"
		aGxx := {}
		aGxx := F16xxxxxxx(a3rxxxx[1][nA][_P2JXX])
		a3rxxxx[1][nA][_R2LXX] := aClone(aGxx)
	Endif

	If cPaisLoc == "PAR"
		If c2lxxxxx == "1"	
			If (SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG)
				aGxx	:=	CMxxxxxxxx(cAxxxxx,-1,a3rxxxx[1][nA][_P2JXX ],nMxxx)
			Else
				aGxx	:=	C2xxxxxxxx(cAxxxxx,,a3rxxxx[1][nA][_P2JXX  ],,,,nMxxx)						
			Endif				
			If Len(aGxx) > 0
				a3rxxxx[1][nA][_R3PXXX]	:=aClone(aGxx)
			Endif
		EndIf				
   		//+----------------------------------------------------------------+
		//° Generar las Retención de IR.                                  °
		//+----------------------------------------------------------------+
		aGxx:={}
		If (SE2->E2_TIPO $ MVPAGANT + "/"+ MV_CPNEG)
			aGxx	:=	C1pxxxxxxx(cAxxxxx,-1,a3rxxxx[1][nA][_P2JXX ],nMxxx)
		Else
    		aGxx	:=	CExxxxxxx(cAxxxxx,,a3rxxxx[1][nA][_P2JXX])
		EndIf

		If Len(aGxx) > 0
			a3rxxxx[1][nA][_R2LXX] :=aClone(aGxx)
		Endif
	 EndIf

	n31xxxx += 	a3rxxxx[1][nA][_P2JXX]

Next

// Verifica a aplicacao de retencao de ingresos brutos, sobre o total dos pagamentos efetuados.
lZxxxx := .T.

If l1vxxx
	n30xxxx	 := n2cxxxx
	n2cxxxx	 := 0
	n1nxxx	 := 0
	n3dxxxx	 := 0
	n3exxxx	 := 0
	n3zxxxxx := 0
	n1pxxx	 := 0
	n3fxxxx	 := 0
	n3wxxxxx := 0
	n3gxxxx  := 0
	n45xxxx  := 0
	n4hxxxxx	:= 0

	For nA	:=	1	To	Len(a3rxxxx[1])
		If a3rxxxx[1][nA][_T24X] $ MVPAGANT + "/" + MV_CPNEG
			If SE2->E2_TXMOEDA <> SM2->M2_MOEDA2 .and. Round(a3rxxxx[1][nA][21]*SE2->E2_TXMOEDA,MsDecimais(n1axxxxxx))==a3rxxxx[1][nA][6]
				If cPaisLoc == "BOL"
					n45xxxx += Round(xMoeda(a1dxx[nA][2],a3rxxxx[1][nA][_M2EXX],n1axxxxxx,,5,SE2->E2_TXMOEDA,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				Else
					n45xxxx += Round(xMoeda(a3rxxxx[1][nA][_P2JXX],a3rxxxx[1][nA][_M2EXX],n1axxxxxx,,5,SE2->E2_TXMOEDA,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				Endif
			Else
				If cPaisLoc $ "PAR|CHI|URU|BOL"
					If READVAR()=="M->E2_PAGAR" .And. cPaisLoc <> "BOL"
						n45xxxx += M->E2_PAGAR
					ElseIf READVAR()=="M->E2_PAGAR" .And. cPaisLoc == "BOL"
					 	n45xxxx += a1dxx[nA][2]
					ElseIf cPaisLoc == "BOL" .And. READVAR()== "M->NVLMDINF" .And. a3rxxxx[1][nA][_S3NXXX] <> M->NVLMDINF
						If nMxx == nA
							n45xxxx +=	a1dxx[nMxx][2]
						Else
							n45xxxx +=	a1dxx[nA][2]
						Endif
					ElseIf READVAR()== "M->NVLMDINF"
						If cPaisLoc == "BOL"
							n45xxxx += a1dxx[nA][2]
						Else
							n45xxxx += M->NVLMDINF
						Endif
					EndIf
				Else
					n45xxxx += Round(xMoeda(a3rxxxx[1][nA][_P2JXX],a3rxxxx[1][nA][_M2EXX],n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				EndiF
			EndIf
		Endif

		If cPaisLoc == "BOL" .And. !( a3rxxxx[1][nA][_T24X] $ MVPAGANT + "/" + MV_CPNEG )
			n38xxxxxxx += a1dxx[nA][2]
		Endif

		If cPaisLoc $ "URU|BOL"
			For nP	:=	1	To	Len(a3rxxxx[1][nA][_R8RXXXX])
				n3zxxxxx	+=	Round(xMoeda(a3rxxxx[1][nA][_R8RXXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next nP

			For nP	:=	1	To	Len(a3rxxxx[1][nA][_R2LXX])
				n1pxxx	+=	Round(xMoeda(a3rxxxx[1][nA][_R2LXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next nP

		EndIf
		If cPaisLoc == "PTG"
			For nP	:=	1	To	Len(a3rxxxx[1][nA][_R3SXXX])
				n3fxxxx	+=	Round(xMoeda(a3rxxxx[1][nA][_R3SXXX ][nP][5],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
			For nP	:=	1	To	Len(a3rxxxx[1][nA][_R3PXXX])
				n2cxxxx	+=	Round(xMoeda(a3rxxxx[1][nA][_R3PXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next nP
		Endif
		//ANGOLA
		If cPaisLoc == "ANG"
			For nP	:=	1	To	Len(a3rxxxx[1][nA][_R3UXXX])
				n3uxxxx	+=	Round(xMoeda(a3rxxxx[1][nA][_R3UXXX ][nP][5],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		Endif
		If cPaisLoc == "PAR"
			For nP	:=	1	To	Len(a3rxxxx[1][nA][_R3PXXX])
				n2cxxxx	+=	Round(xMoeda(a3rxxxx[1][nA][_R3PXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				n4hxxxxx += Round(xMoeda(a3rxxxx[1][nA][_R3PXXX][nP][7],a3rxxxx[1][nA][_M2EXX],1,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))  - n2cxxxx //Round(xMoeda(a3rxxxx[1][nA][_R3PXXX][nP][3],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next nP

			For nP	:=	1	To	Len(a3rxxxx[1][nA][_R2LXX])
				n1pxxx	+=	Round(xMoeda(a3rxxxx[1][nA][_R2LXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next nP

			If !( a3rxxxx[1][nA][_T24X] $ MVPAGANT + "/" + MV_CPNEG )
				n38xxxxxxx += a1dxx[nA][2]
			Endif
		EndIf
	Next nA

	If cPaisLoc == "BOL" .And. n38xxxxxxx <> n47xxxxx
		n47xxxxx := n38xxxxxxx
	Endif

	n31xxxx := 0
	If cPaisLoc $ "URU"
		n47xxxx		:=	n47xxxxx - n48xxxxx - n3zxxxxx - n1pxxx
	ElseIf cPaisLoc $ "BOL"
		n47xxxx		:=	n47xxxxx - n48xxxxx - n3zxxxxx - n1pxxx - n45xxxx
	ElseIf cPaisLoc == "PTG"
		n47xxxx		:=	n47xxxxx - n48xxxxx - n3fxxxx - n2cxxxx + n4cxxxxx
	//ANGOLA
	ElseIf cPaisLoc == "ANG"
		n47xxxx		:=	n47xxxxx - n48xxxxx - n3uxxxx
	ElseIf cPaisLoc == "PAR"
		n47xxxxx	:= n38xxxxxxx
		n47xxxx		:=	n47xxxxx - n2cxxxx - n1pxxx
	EndIf

	If o3bxxxx != Nil
		o3bxxxx:Refresh()
	EndIf
	If o1mxxx != Nil
		o1mxxx:Refresh()
	EndIf
	If o3lxxxx != Nil
		o3lxxxx:Refresh()
	EndIf
	If o3vxxxxx != Nil
		o3vxxxxx:Refresh()
	EndIf
	If o3nxxxx != Nil
		o3nxxxx:Refresh()
	EndIf
	If o3mxxxx != Nil
		o3mxxxx:Refresh()
	EndIf
	If o40xxxxx != Nil
		o40xxxxx:Refresh()
	EndIf
	If o1qxxx != Nil
		o1qxxx:Refresh()
	EndIf
	If o3oxxxx != Nil
		o3oxxxx:Refresh()
	EndIf
	If o46xxxxx	!= Nil
		o46xxxxx:Refresh()
	Endif
	If o46xxxx != Nil
		o46xxxx:Refresh()
	Endif
	//ANGOLA
	If o3pxxxx != Nil
		o3pxxxx:Refresh()
	EndIf
Else
	If cPaisLoc == "ARG" .Or. cPaisLoc $ "URU|BOL|PTG|ANG"	//ANGOLA
		a3xx[nMxx]	:=	aClone(a3rxxxx)
	Endif

	n28xxxxxxx	-=	aGxxxx[nMxx][H5CXXXXXX]

	F8xxxxxxxx(@o2bxxxxxxx,@n28xxxxxxx,@aGxxxx,a3xx)

	If a3xx[nMxx][3] <> Nil .And. a3xx[nMxx][3][1]	==	4 .and. !l1wxxx
		a7xxxxxxxx(a3xx[nMxx][1],a3xx[nMxx][2],nMxx,@a3xx,o4xx,.T.)
	Endif

Endif
l48xxxx	:=	.T.

Return a3rxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a085aPagosºAutor  ³Bruno Sobieski      º Data ³  10/19/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Permitir a escolha de outra forma de pagamento diferente a  º±±
±±º          ³ definida para todas as ordens de pagamento, para a orden deº±±
±±º          ³ pago selecionada.                                          º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a7xxxxxxxx(a18xx,aIxx,nMxx,a3xx,oUxx,l1vxxx)
Local a1axx	:=	{}
Local oIxxxx
Local o4exxxx,o4xx
Local l37xxxxxx	:=	.F.
Local c10x	:=	""
Local o1jxxx,o3rxxxxx,o1kxxx
Local o11x
Local o1nxxxxxx,oAxxx
Local o1oxxxxxx
Local o10xxxx,l1bxxxxxx	:=	.F.
Local o1pxxxxxx,o2cxxxxxxx
Local c13xxxx
Local c15xxxx
Local d1rxxxxxx	:=	dDataBase
Local d2dxxxxxxx:=	dDataBase
Local oBxxx,oCxxx
Local nX,nP,nA,nI
Local a4fxxxx	:=	aClone(a3xx[nMxx])
Local cLxxxx	:=	MV_MOEDA1
Local n39xxxxxxx:=  0
Local o19xxxxx,oRxx,o9xxx,o3uxxxxx
Local n3gxxxxxx :=0
Local n3dxxxx	:= 0
Local n3fxxxxxx :=	 0
Local n4gxxxx	:=0
Local nD :=1
Local n2zxxxx	:=	0
Local l4hxxxx := .F.
Local c11xxx := ""
Local l3axxxxxxx := ExistBlock("F85NOINFO")
Local a44xxxx := {}
DEFAULT l1vxxx	:=	.F.
Static a4ixxxxx

If l3axxxxxxx
	l4hxxxx := ExecBlock("F85NOINFO",.F.,.F.)
EndIf

If lBxxxx == Nil
	lBxxxx := (GetNewPar("MV_RETPA","N") == "S")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Sao definidas como privates pois devem ser enxergadas desde as ³
//³funcooes de validacao e refresh. Bruno.                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cNxxxx:=Criavar("A6_COD"),c1axxxxx	:=	Criavar("A6_AGENCIA"),cOxxxx:=Criavar("A6_NUMCON")
Private a14xxxx:={},a16xxxx:={}
Private nJxxxx	:=If(!(cPaisLoc $ "EQU|DOM|COS"),1,0)
Private o1ixxx,o16xx ,o1lxxx
Private a4ixxxx	:=	{}
Private a3bxxxxxxx:=	{}
Private c4jxxxx	:= a18xx[1][_F8LXXXX]
Private c4jxxxxx:= a18xx[1][_L23X]
Private a1fxx	:={0,0,0,0}
Private cCadastro := Upper(STR0077) //PAGO ESPECIAL

If cPaisLoc $ "EQU|DOM|COS"
	nJxxxx	:=	0
Endif

If cPaisLoc $ 'MEX|PER'
	c11xxx:= POSICIONE("SED",1,xFilial("SED")+SE2->E2_NATUREZ ,"ED_OPERADT")
	//Valida Modalidad de operación
	If c11xxx == '1'
		MSGALERT(STR0261, "") //Opción No disponible para Anticipos
		Return
	EndIf
EndIf
a1fxx[_P5GXXXXXX]:=1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carregar os tipos definidos no SES para a ordem de pago pelo campo        ³
//³ES_RCOPGER, que indica que tipo de movimento vai gerar o tipo (BANCARIO ou³
//³TITULO A PAGAR)                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
c10x  := GetSESTipos({|| ES_RCOPGER == "1"},"2")
While	!Empty(c10x)
	AAdd(a14xxxx,Substr(c10x,1,tamSx3("E2_TIPO")[1]))
	c10x	:=	Substr(c10x,tamSx3("E2_TIPO")[1]+2)
Enddo
If Len(a14xxxx) ==	0
	a14xxxx	:=	{MVCHEQUE}
Endif
c13xxxx	:=	a14xxxx[1]

c10x  := GetSESTipos({|| ES_RCOPGER == "2"},"2")
While	!Empty(c10x)
   AAdd(a16xxxx,Substr(c10x,1,tamSx3("E2_TIPO")[1]))
	c10x	:=	Substr(c10x,tamSx3("E2_TIPO")[1]+2)
Enddo
If Len(a16xxxx) ==	0
	If Ascan(a14xxxx,"TF") = 0
	   AAdd(a16xxxx,"TF")
	EndIf
	If Ascan(a14xxxx,"EF") = 0
	   AAdd(a16xxxx,"EF")
	EndIf
	If Len(a16xxxx) ==	0
	   AAdd(a16xxxx,"")
	EndIf
Endif
c15xxxx	:=	a16xxxx[1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializar o a4axxxx e o a1dxx.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Se o a4axxxx nao foi definido ainda, defino ele aqui SO UMA VEZ POR SESSAO. Bruno
If a4ixxxxx	==	Nil
	a4ixxxxx 	:=	{}
	cTipos		:=	""
	If ExistBlock("A085CPOS")
		a4ixxxxx	:=	ExecBlock("A085CPOS",.F.,.F.)
	Else

		//a44xxxx[x] -->  x = 1 Picture | x = 2 Tama�o | x = 3 Decimal | x = 4 Valid | x = 5 Usado | x = 6 Tipo | x = 7 Context | x = 8 F3 | x = 9 Arquivo | x = 10 Nivel | x = 11 cbox   	
		
		a44xxxx := L20xxxxxxx("EK_TIPODOC")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_TIPODOC")) ,"EK_TIPODOC"	,"9"		,a44xxxx[2]	,a44xxxx[3]	,'PERTENCE("123").And.a5xxxxxxx()'	,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_TIPO")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_TIPO"))	 ,"EK_TIPO"		,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'a5xxxxxxx(a14xxxx,a16xxxx)'		,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_NUM")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_NUM"))	 ,"EK_NUM"		,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	, ".T."								,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_VALOR") 
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_VALOR"))	 ,"EK_VALOR"	,PesqPict("SEK","EK_VALOR")	,a44xxxx[2]	,a44xxxx[3],".T."				,a44xxxx[5],"N","SEK"})
		a44xxxx := L20xxxxxxx("EK_MOEDA")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_MOEDA"))	 ,"EK_MOEDA"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'.F.'								,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_EMISSAO")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_EMISSAO")) ,"EK_EMISSAO"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,".T."								,a44xxxx[5],"D","SEK"})
		a44xxxx := L20xxxxxxx("EK_VENCTO")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_VENCTO"))	 ,"EK_VENCTO"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,"M->EK_VENCTO >= a1dxx[N][6].And.a5xxxxxxx()" ,a44xxxx[5],"D","SEK"})
		a44xxxx := L20xxxxxxx("EK_BANCO") 
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_BANCO"))	 ,"EK_BANCO"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'a5xxxxxxx()'						,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_AGENCIA")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_AGENCIA")) ,"EK_AGENCIA"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'a5xxxxxxx()'						,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_CONTA") 
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_CONTA"))	 ,"EK_CONTA"  	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'a5xxxxxxx()'						,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_PARCELA")  
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_PARCELA")) ,"EK_PARCELA"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'a5xxxxxxx()'						,a44xxxx[5],"C","SEK"})
		If Len(FWSX3Util():GetFieldStruct("EK_DEBITO")) > 0
			a44xxxx := L20xxxxxxx("EK_DEBITO") 
			Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_DEBITO"))  ,"EK_DEBITO" 	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'a5xxxxxxx()'						,a44xxxx[5],"C","SEK"})
		EndIF
	EndIf
Endif

a4axxxx	:=	aClone(a4ixxxxx)
n3fxxxxxx 	:=	 Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_VALOR"})
n4bxxxx		:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_MOEDA"})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o tipo for 4 (Informado) e ja passou por esta rotina, carrego o ³
//³a1dxx que tinha sido escolhido.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If a3xx[nMxx][3]==Nil .Or. (a3xx[nMxx][3][1] <> 4 .and. !l10xxxxxx) .Or. (a3xx[nMxx][3][1] <> 3 .and. l10xxxxxx)
	a1dxx	:=	Array(1,Len(a4axxxx)+1)
	For nA := 1 To Len(a4axxxx)
		If Len(FWSX3Util():GetFieldStruct(a4axxxx[nA][2])) > 0
			nA := nA
			a1dxx[1][nA] := Criavar(AllTrim(a4axxxx[nA][2]))
		EndIf
	Next nA
	a1dxx[1][Len(a1dxx[1])]	:=	.F.
Endif
If a3xx[nMxx][3] <> Nil
	nJxxxx	:=	a3xx[nMxx][3][1]
	If (nJxxxx	<>	4 .and. !l10xxxxxx) .Or. (l10xxxxxx .And. nJxxxx <> 3)
		cNxxxx	:=	a3xx[nMxx][3][2]
		c1axxxxx:=	a3xx[nMxx][3][3]
		cOxxxx	:=	a3xx[nMxx][3][4]
	Endif
	Do Case
		Case nJxxxx	==	1 .and. !l10xxxxxx
			d2dxxxxxxx	:=	a3xx[nMxx][3][5]
		Case (nJxxxx	==	2 .and. !l10xxxxxx) .Or. (l10xxxxxx .And. nJxxxx == 1)
			d1rxxxxxx	:=	a3xx[nMxx][3][5]
			c13xxxx		:=	a3xx[nMxx][3][6]
			l1bxxxxxx	:=	a3xx[nMxx][3][7]
		Case (nJxxxx	==	3 .and. !l10xxxxxx) .Or. (l10xxxxxx .And. nJxxxx == 2)
			c15xxxx		:= a3xx[nMxx][3][5]
		Case (nJxxxx	==	4 .and. !l10xxxxxx) .Or. (l10xxxxxx .And. nJxxxx == 3)
			a1dxx		:=	aClone(a3xx[nMxx][3][2])
			a3bxxxxxxx	:=	aClone(a3xx[nMxx][3][3])
			a1fxx[_P90XXXXX]	:=	a3xx[nMxx][3][6]
			a1fxx[_P91XXXXX]	:=	a3xx[nMxx][3][6]
			a1fxx[_P5FXXXXXX]	:=	a3xx[nMxx][3][7]
			a1fxx[_P5GXXXXXX]	:=	a3xx[nMxx][3][7]
	EndCase
Endif
DEFINE FONT o11x  NAME "Arial" SIZE 09,11 BOLD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obter o total da OP moeda por moeda, para evitar problemas de arredondamento³
//³na validacao dos valores ingresados para o pago e total da OP.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
a4ixxxx	:=	Array(MoedFin()+1)
aFill(a4ixxxx,0)
For nX	:=	1	To	Len(a18xx)
	If cPaisLoc=="CHI"
		a4ixxxx[a18xx[nX][_M2EXX]]	+=	Round(xMoeda((a18xx[nX][_P2JXX] * (IIf(a18xx[nX][_T24X]$ MVPAGANT+"/"+MV_CPNEG,-1,1))),a18xx[nX][_M2EXX],n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
	Else
		a4ixxxx[a18xx[nX][_M2EXX]]	+=	a18xx[nX][_P2JXX] * (IIf(a18xx[nX][_T24X]$ MVPAGANT+"/"+MV_CPNEG,-1,1))
	Endif

    If a1fxx[_P90XXXXX] > 0
				n39xxxxxxx += Round(xMoeda(a18xx[nX][_P2JXX],a18xx[nX][_M2EXX],a1fxx[_P5FXXXXXX],,5,a19xxxxxx[a18xx[nX][_M2EXX]][2],a19xxxxxx[a1fxx[_P5FXXXXXX]][2]),MsDecimais(a1fxx[_P5FXXXXXX])   )

	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tirar retencoes de ingresos Brutos e IVA (ARGENTINA)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc $ "URU|BOL"
		For nP	:=	1	To	Len(a18xx[nX][_R8RXXXX])
			a4ixxxx[1]	-=	Round(a18xx[nX][_R8RXXXX ][nP][6],MsDecimais(n1axxxxxx))
		Next nP

		For nP	:=	1	To	Len(a18xx[nX][_R2LXX])
			a4ixxxx[1]	-=	Round(a18xx[nX][_R2LXX ][nP][6],MsDecimais(n1axxxxxx))
		Next nP
	ElseIf cPaisLoc == "PTG"
		For nP	:=	1	To	Len(a18xx[nX][_R3SXXX])
			a4ixxxx[1]	-=	Round(a18xx[nX][_R3SXXX ][nP][5],MsDecimais(n1axxxxxx))
		Next
		For nP	:=	1	To	Len(a18xx[nX][_R3PXXX])
			a4ixxxx[1]	-=	Round(a18xx[nX][_R3PXXX ][nP][6],MsDecimais(n1axxxxxx))
		Next nP
	//ANGOLA
	ElseIf cPaisLoc == "ANG"
		For nP	:=	1	To	Len(a18xx[nX][_R3UXXX])
			a4ixxxx[1]	-=	Round(a18xx[nX][_R3UXXX ][nP][5],MsDecimais(n1axxxxxx))
		Next
	ElseIf cPaisLoc == "PAR"
		For nP	:=	1	To	Len(a18xx[nX][_R3PXXX])
			a4ixxxx[1]	-=	Round(a18xx[nX][_R3PXXX ][nP][6],MsDecimais(n1axxxxxx))
		Next nP
	Endif
Next

If a1fxx[_P90XXXXX] > 0
	n39xxxxxxx := 	n39xxxxxxx  + Round(xMoeda(a1fxx[_P90XXXXX],a1fxx[_P5FXXXXXX],n1axxxxxx,,5,a19xxxxxx[a1fxx[_P5FXXXXXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
EndIf

If n3fxxxxxx > 0
	For nI:=1 to Len(a1dxx)
		n3gxxxxxx:= n3gxxxxxx+ Round(xMoeda(a1dxx[nI][n3fxxxxxx],Val(a1dxx[nI][n4bxxxx]),n1axxxxxx,,5,a19xxxxxx[Val(a1dxx[nI][n4bxxxx])][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
	Next
EndIf

If a1fxx[_P90XXXXX] <> 0
	If n39xxxxxxx >0
		a4ixxxx[a1fxx[_P5FXXXXXX]]  := 0
		If n3gxxxxxx >0
			n4gxxxx := n3gxxxxxx - (n39xxxxxxx - n3dxxxx)   // a4ixxxx[a1fxx[_P5FXXXXXX]] - ( n39xxxxxxx - a1fxx[_P90XXXXX])
		Else
			n4gxxxx := a4ixxxx[a1fxx[_P5FXXXXXX]] - ( n39xxxxxxx - a1fxx[_P90XXXXX])
		EndIf
	Else
		a4ixxxx[a1fxx[_P5FXXXXXX]]  += a1fxx[_P90XXXXX]
	EndIf
Else
	a4ixxxx[n1axxxxxx] -= n3gxxxxxx
EndIf

If cPaisLoc == "PTG"
	For nD	:=	1	To Len(a3xx[1][4])
   		a4ixxxx[Len(a4ixxxx)] += Round(xMoeda(a3xx[1,4,nD,2],Val(a3xx[1,4,nD,3]),n1axxxxxx,dDataBase,5,a19xxxxxx[Val(a3xx[1,4,nD,3])][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
	Next
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tirar retencao de ganacias (Argentina)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo o saldo total na moeda corrente e guardo na ultima ³
//³posicao do array de saldos                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nP	:=	1	To Len(a19xxxxxx)
	If cPaisLoc=="CHI"
		a4ixxxx[Len(a4ixxxx)] += Round(a4ixxxx[nP],MsDecimais(n1axxxxxx))
	Else
		a4ixxxx[Len(a4ixxxx)] += Round(xMoeda(a4ixxxx[nP],nP,n1axxxxxx,,5,a19xxxxxx[nP][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
	EndIf
Next

For nP	:=	1	To Len(a1dxx)
	a1xxxxxxxxx(n4gxxxx,n1axxxxxx, -1,o1ixxx)
Next

If ExistBlock("A085DEFS")
	ExecBlock("A085DEFS",.F.,.F.,"2")
Endif

DEFINE MSDIALOG o4xx FROM 30,40  TO 420,633 TITLE OemToAnsi(STR0063) Of oUxx PIXEL  // "Ordenes de pago"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Informar o tipo de documento com que vamos pagar e o banco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 17,004 To 100,290 Pixel Of  o4xx LABEL OemToAnsi(STR0083) //"Pagar con"
If cPaisLoc $ "EQU|DOM|COS"
	@ 25,006  RADIO oIxxxx VAR n2zxxxx 3D ;
	SIZE 120,10 ;
	ITEMS OemToansi(STR0084), OemToAnsi(STR0085),OemToAnsi(STR0086),OemToAnsi(STR0115) ; //"Cheque Pre-Impreso"###"Debito diferido"###"Debito Inmediato"###"Informar"
	ON CHANGE { || o4exxxx:OBROWSE:LACTIVE	:=	(nJxxxx==4),o4exxxx:OBROWSE:LNOPAINT	:=	(nJxxxx<>4),o4exxxx:OBROWSE:Refresh() ,;
	A4xxxxxxx(If(n2zxxxx==1,Eval({||nJxxxx:=2,nJxxxx}),If(n2zxxxx==2,Eval({||nJxxxx:=3,nJxxxx}),nJxxxx)),@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@oRxx,@o1ixxx,@o16xx,@o1jxxx,@o3rxxxxx,@o1kxxx,,,,,,,@o9xxx,@o19xxxxx,@o3uxxxxx) };
	OF o4xx Pixel
Else
	If l10xxxxxx
		If l4hxxxx
			@ 30,006  RADIO oIxxxx VAR nJxxxx 3D ;
			SIZE 120,10 ;
			ITEMS OemToAnsi(STR0085),OemToAnsi(STR0086); //"Cheque Pre-Impreso"###"Debito diferido"###"Debito Inmediato"###"Informar"
			ON CHANGE { || o4exxxx:OBROWSE:LACTIVE	:=	(nJxxxx==4),o4exxxx:OBROWSE:LNOPAINT	:=	(nJxxxx<>4),o4exxxx:OBROWSE:Refresh() ,;
			A4xxxxxxx(nJxxxx,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@oRxx,@o1ixxx,@o16xx,@o1jxxx,@o3rxxxxx,@o1kxxx,,,,,,,@o9xxx,@o19xxxxx,@o3uxxxxx) };
			OF o4xx Pixel
		Else
			@ 30,006  RADIO oIxxxx VAR nJxxxx 3D ;
			SIZE 120,10 ;
			ITEMS OemToAnsi(STR0085),OemToAnsi(STR0086),OemToAnsi(STR0115) ; //"Cheque Pre-Impreso"###"Debito diferido"###"Debito Inmediato"###"Informar"
			ON CHANGE { || o4exxxx:OBROWSE:LACTIVE	:=	((nJxxxx==4 .Or. (nJxxxx == 3 .And. l10xxxxxx))),o4exxxx:OBROWSE:LNOPAINT	:=	(nJxxxx<>4 .AND. !(nJxxxx == 3 .And. l10xxxxxx)),o4exxxx:OBROWSE:Refresh() ,;
			A4xxxxxxx(nJxxxx,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@oRxx,@o1ixxx,@o16xx,@o1jxxx,@o3rxxxxx,@o1kxxx,,,,,,,@o9xxx,@o19xxxxx,@o3uxxxxx) };
			OF o4xx Pixel
		EndIf
	Else
		If l4hxxxx
			@ 30,006  RADIO oIxxxx VAR nJxxxx 3D ;
			SIZE 120,10 ;
			ITEMS OemToansi(STR0084), OemToAnsi(STR0085),OemToAnsi(STR0086); //"Cheque Pre-Impreso"###"Debito diferido"###"Debito Inmediato"###"Informar"
			ON CHANGE { || o4exxxx:OBROWSE:LACTIVE	:=	(nJxxxx==4),o4exxxx:OBROWSE:LNOPAINT	:=	(nJxxxx<>4),o4exxxx:OBROWSE:Refresh() ,;
			A4xxxxxxx(nJxxxx,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@oRxx,@o1ixxx,@o16xx,@o1jxxx,@o3rxxxxx,@o1kxxx,,,,,,,@o9xxx,@o19xxxxx,@o3uxxxxx) };
			OF o4xx Pixel
		Else
			@ 30,006  RADIO oIxxxx VAR nJxxxx 3D ;
			SIZE 120,10 ;
			ITEMS OemToansi(STR0084), OemToAnsi(STR0085),OemToAnsi(STR0086),OemToAnsi(STR0115) ; //"Cheque Pre-Impreso"###"Debito diferido"###"Debito Inmediato"###"Informar"
			ON CHANGE { || o4exxxx:OBROWSE:LACTIVE	:=	(nJxxxx==4),o4exxxx:OBROWSE:LNOPAINT	:=	(nJxxxx<>4),o4exxxx:OBROWSE:Refresh() ,;
			A4xxxxxxx(nJxxxx,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@oRxx,@o1ixxx,@o16xx,@o1jxxx,@o3rxxxxx,@o1kxxx,,,,,,,@o9xxx,@o19xxxxx,@o3uxxxxx) };
			OF o4xx Pixel
		EndIf
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Digitar o banco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 25,160 To 68,285 Pixel Of  o4xx LABEL OemToAnsi(STR0091) //"Banco"

@ 030,164 SAY OemToAnsi(STR0091) 		 SIZE 19, 7 OF o4xx PIXEL //"Banco"
@ 030,193 SAY OemToAnsi(STR0092) 		 SIZE 25, 7 OF o4xx PIXEL //"Agencia"
@ 030,225 SAY OemToAnsi(STR0093) 		 SIZE 20, 7 OF o4xx PIXEL //"Cuenta"

@ 038,165 MSGET o1jxxx   VAR cNxxxx		F3 "SA6" Picture "@S3"    Valid CarregaSa6(@cNxxxx,@c1axxxxx,@cOxxxx,.F.) 	.And. (ExistCpo("SA6",cNxxxx+c1axxxxx+cOxxxx ) .AND. IF(lAxxxxxx(0,c15xxxx,cNxxxx,nJxxxx),.T.,.T.) .Or.Empty(cNxxxx  )) .And. If(CCBLOCKED(cNxxxx,c1axxxxx,cOxxxx),.F.,.T.) SIZE 10, 10 OF o4xx PIXEL WHEN nJxxxx<>4 .And. !(nJxxxx =3 .And. l10xxxxxx) HASBUTTON
@ 038,193 MSGET o3rxxxxx VAR c1axxxxx	Picture "@S5"             Valid CarregaSa6(@cNxxxx,@c1axxxxx,@cOxxxx,.F.)	.And. (ExistCpo("SA6",cNxxxx+c1axxxxx+cOxxxx ).Or.Empty(c1axxxxx)) .And. If(CCBLOCKED(cNxxxx,c1axxxxx,cOxxxx),.F.,.T.) SIZE 20, 10 OF o4xx PIXEL	WHEN nJxxxx<>4 .And. !(nJxxxx =3 .And. l10xxxxxx)
@ 038,225 MSGET o1kxxx   VAR cOxxxx		Picture "@S10"            Valid CarregaSa6(@cNxxxx,@c1axxxxx,@cOxxxx,.F.)	.And. (ExistCpo("SA6",cNxxxx+c1axxxxx+cOxxxx ).Or.Empty(cOxxxx)) .And. If(CCBLOCKED(cNxxxx,c1axxxxx,cOxxxx),.F.,.T.) SIZE 45, 10 OF o4xx PIXEL	WHEN nJxxxx<>4 .And. !(nJxxxx =3 .And. l10xxxxxx)

@ 070,010 To 95,285 Pixel Of  o4xx LABEL OemToAnsi(STR0087) //"Datos del titulo de pago"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Escolher o vencimento do cheque pre-impresso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 080,015 SAY o1nxxxxxx Var OemToAnsi(STR0088) SIZE 50,10 OF	o4xx PIXEL //"Fecha para el debito "
@ 080,080 GET o2cxxxxxxx VAR d2dxxxxxxx Valid (d2dxxxxxxx >= dDataBase)	SIZE 34,09 OF	o4xx PIXEL

@ 080,015 SAY oAxxx VAR OemToAnsi(STR0089) SIZE 10,10 OF o4xx PIXEL //"Tipo "

@ 080,030 COMBOBOX oBxxx VAR c13xxxx ITEMS a14xxxx VALID IF(lAxxxxxx(0,c15xxxx,cNxxxx,nJxxxx),.T.,.T.) SIZE 50,50 OF o4xx PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Escolher o titulo de debito diferido³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 080,090 SAY o1oxxxxxx VAR OemToAnsi(STR0088) SIZE 50,10 OF	o4xx PIXEL //"Fecha para el debito "
@ 080,150 GET o1pxxxxxx VAR d1rxxxxxx Valid (d1rxxxxxx >= dDataBase)	SIZE 34,09 OF	o4xx PIXEL
@ 075,200 CHECKBOX o10xxxx Var l1bxxxxxx	PROMPT OemToAnsi(STR0090) SIZE 80,16 PIXEL When (d1rxxxxxx==dDataBase) Of o4xx //"¨ Debitar los titulos ahora ? "

//Box para escolher o titulo de debito Inmediato
@ 080,030 COMBOBOX oCxxx VAR c15xxxx ITEMS a16xxxx VALID IF(lAxxxxxx(0,c15xxxx,cNxxxx,nJxxxx),.T.,.T.) SIZE 50,50  OF o4xx PIXEL When (nJxxxx==3 .Or. (nJxxxx == 2 .And. l10xxxxxx ))
//Mensagen para digitar os titulos informados

If !lBxxxx
	@ 078,015 SAY oRxx Var OemToAnsi(STR0116) SIZE 265,16 COLOR CLR_BLUE FONT o11x Of o4xx PIXEL //"Escoja en la lista abajo los titulo que seran entregados para el pago."
Else
	@ 080,015 SAY oRxx Var OemToAnsi(STR0164) SIZE 210,16 COLOR CLR_BLUE FONT o11x Of o4xx PIXEL //"Escoja en la lista abajo los titulo que seran entregados para el pago." //"Inf.Valor a Pagar"
	@ 078,090 GET o19xxxxx Var n39xxxxxxx Valid (aAxxxxxxxxx(@o1ixxx,@o19xxxxx,n39xxxxxxx,a3xx,nMxx,@o19xxxxx,l1vxxx)) Picture TM( n39xxxxxxx,16,n7xxx)	 SIZE 60,09 OF	o4xx PIXEL
	@ 080,150 SAY o9xxx Var OemtoAnsi(STR0165) SIZE 30, 07 COLOR CLR_BLUE FONT o11x OF 	o4xx PIXEL         //"Exibir valores em : " //"Moeda :"
	@ 078,210 COMBOBOX o3uxxxxx VAR cLxxxx ITEMS aMxxxx   ON CHANGE (a1fxx[_P5GXXXXXX]:=o3uxxxxx:nAt,n7xxx:=MsDecimais(a1fxx[_P5GXXXXXX]),(aAxxxxxxxxx(@o1ixxx,,n39xxxxxxx,a3xx,nMxx,@o19xxxxx,l1vxxx))) SIZE 50,50 OF 	o4xx PIXEL
EndIf

o4exxxx	:= MsGetDados():New(105,04,160,290,3,"a6xxxxxxx(@o1ixxx)","A3xxxxxxxx(2,nJxxxx,,,,c1txxxxxx) .AND. lAxxxxxx(0,c15xxxx,cNxxxx,nJxxxx)","EK_EMISSAO/EK_VENCTO",.T.,,,,500,"a5xxxxxxxx()",,,"aDxxxxxxx",o4xx)

@ 165,010 SAY o16xx  Var OemToAnsi(STR0117+GetMV("MV_SIMB"+AllTrim(Str(n1axxxxxx))) +" : ") SIZE 50,10 Of o4xx PIXEL //"Saldo OP en "

//Tratamento para solucionar problemas de arredondamento
If abs(aGxxxx[nMxx][15]-a4ixxxx[Len(a4ixxxx)]) <= 1/(10**MsDecimais(1))
	a4ixxxx[Len(a4ixxxx)]:=aGxxxx[nMxx][15]
EndIf
If aGxxxx[1][15]<>a4ixxxx[Len(a4ixxxx)] .And. mv_par10==3
	@ 165,060 SAY o1ixxx Var aGxxxx[1][20]   Picture TM(aGxxxx[Len(aGxxxx)],18,n7xxx)  SIZE 80,10 Of o4xx PIXEL
Else
	@ 165,060 SAY o1ixxx Var a4ixxxx[Len(a4ixxxx)]    Picture TM(a4ixxxx[Len(a4ixxxx)],18,n7xxx)  SIZE 80,10 Of o4xx PIXEL
EndIf
A4xxxxxxx(nJxxxx,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@oRxx,@o1ixxx,@o16xx,@o1jxxx,@o3rxxxxx,@o1kxxx,;
	,,,,,,@o9xxx,@o19xxxxx,@o3uxxxxx)
ACTIVATE MSDIALOG o4xx ON INIT (o4exxxx:OBROWSE:LACTIVE	:=	(nJxxxx==4 .Or. (nJxxxx == 3 .And. l10xxxxxx)),o4exxxx:OBROWSE:LNOPAINT	:=	(nJxxxx<>4),o4exxxx:OBROWSE:Refresh(),EnchoiceBar(o4xx,{||(l37xxxxxx	:=	o4exxxx:TudoOk(),If(l37xxxxxx,o4xx:End(),l37xxxxxx	:=	.F.))},{||IIf(l1vxxx,Nil,(l37xxxxxx	:=	.F.,o4xx:End()) )})) VALID (l37xxxxxx.Or.!l1vxxx)

If l37xxxxxx
	If ExistBlock("A085ACHQ")
		ExecBlock("A085ACHQ",.F.,.F.,{a4axxxx,a1dxx})
	EndIf
	Do Case
		Case nJxxxx	==	1 .and. !l10xxxxxx
			a3xx[nMxx][3]	:=	{nJxxxx,cNxxxx,c1axxxxx,cOxxxx,d2dxxxxxxx}
		Case (nJxxxx	==	2  .and. !l10xxxxxx) .Or. (l10xxxxxx .And. nJxxxx == 1)
			a3xx[nMxx][3]	:=	{nJxxxx,cNxxxx,c1axxxxx,cOxxxx,d1rxxxxxx,c13xxxx,(d1rxxxxxx<=dDataBase.And.l1bxxxxxx)}
		Case (nJxxxx	==	3 .and. !l10xxxxxx) .Or. (l10xxxxxx .And. nJxxxx == 2)
			a3xx[nMxx][3]	:=	{nJxxxx,cNxxxx,c1axxxxx,cOxxxx,c15xxxx}
		Case nJxxxx	==	4 .Or. (l10xxxxxx .And. nJxxxx == 3)
			If a3xx[nMxx][3]	<>	Nil .And.  (a3xx[nMxx][3][1] == 4 .Or. (l10xxxxxx .And. a3xx[nMxx][3][1] == 3))
				aGxxxx[nMxx][H5CXXXXXX]	-=	a3xx[nMxx][3][4]
			Endif
			a3xx[nMxx][3]	:=	{nJxxxx,aClone(a1dxx),aClone(a3bxxxxxxx),0,0,a1fxx[_P91XXXXX],a1fxx[_P5GXXXXXX]}
			If a4ixxxx[Len(a4ixxxx)] < 0
				aGxxxx[nMxx][H5CXXXXXX]	+=	Abs(a4ixxxx[Len(a4ixxxx)])
				a3xx[nMxx][3][4]	:=	Abs(a4ixxxx[Len(a4ixxxx)])
			Else
				If lBxxxx
					aGxxxx[nMxx][H5CXXXXXX]	+= Round(xMoeda(a1fxx[_P91XXXXX],a1fxx[_P5GXXXXXX],n1axxxxxx,,5,a19xxxxxx[a1fxx[_P5GXXXXXX]][2],a19xxxxxx[n1axxxxxx][2] ),MsDecimais(n1axxxxxx))
					a3xx[nMxx][3][4]			:= Round(xMoeda(a1fxx[_P91XXXXX],a1fxx[_P5GXXXXXX],1,,5,a19xxxxxx[a1fxx[_P5GXXXXXX]][2] ),MsDecimais(1))
				EndIf
			Endif
			aGxxxx[nMxx][H8VXXXX  ]	:=	TransForm(aGxxxx[nMxx][H5CXXXXXX],Tm(aGxxxx[nMxx][H5CXXXXXX] ,18,n7xxx))
	EndCase
ElseIf nJxxxx == 4
	DbSelectArea("SE1")
	For	nA:=1 To Len(a3bxxxxxxx)
		If a3bxxxxxxx[nA] > 0
			Replace	SE1->E1_OK	With "  "
			MsRUnlock(a3bxxxxxxx[nA])
		Endif
	Next
Endif
If !l37xxxxxx
	a3xx[nMxx] :=	aClone(a4fxxxx)
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a5xxxxxxx ºAutor  ³Bruno Sobieski      º Data ³  10/17/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Validacoes da digitacao dos titulos usados para pagar       º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a5xxxxxxx(a14xxxx,a16xxxx,l1x)
Local lOxx		:=	.T.
Local c12x		:=	ReadVar()
Local l4kxxxx	:=	.T.
Local a13x		:=	{}
Local nX		:= 0

If nDxxxxxx	==	Nil
	nDxxxxxx :=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_TIPO"})
	nTxxxxxxx:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_TIPODOC"})
	n6xxxxx  :=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_NUM"})
	nUxxxxxxx:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_MOEDA"})
	nVxxxxxxx:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_BANCO"})
	n7xxxxx  :=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_AGENCIA"})
	nWxxxxxxx:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_CONTA"})
	n9xxxxx	:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_VALOR"})
	n8xxxxx :=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_EMISSAO"})
	nExxxxxx:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_VENCTO"})
	nQxxxxx  := Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_DEBITO"})
	nFxxxxxx :=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_PARCELA"})
Endif

If c12x	==	"M->EK_TIPO"
	If Alltrim(a1dxx[n][nTxxxxxxx]) == "1"	.And. Ascan(a14xxxx,Alltrim(M->EK_TIPO)) == 0
		Help( " ",1, "No SES")
		lOxx	:=	.F.
	ElseIf Alltrim(a1dxx[n][nTxxxxxxx]) == "2"	.And. Ascan(a16xxxx,Alltrim(M->EK_TIPO)) == 0
		Help( " ",1, "No SES")
		lOxx	:=	.F.
	ElseIf 	Empty(a1dxx[n][nTxxxxxxx])
		Help( " ",1, "TipoDeb")
		lOxx	:=	.F.
	Endif
ElseIf c12x	==	"M->EK_TIPODOC"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for um cheque de terceiro vou abrir interface para escolher³
	//³o cheque do SE1, senao for e o conteudo anterior da linha for ³
	//³um Cheque de terceiro, vou limpar o a1dxx                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->EK_TIPODOC == "3"
		a13x	:=	FCxxxxxxxx()
		If Len(a13x) > 0
			a1xxxxxxxxx(a1dxx[n][n9xxxxx],	Val(a1dxx[n][nUxxxxxxx]), IIf(a13x[6]$+MVRECANT+"/"+MV_CRNEG,-1, 1),o1ixxx,l1x)
			a1dxx[n][nDxxxxxx]	:=	a13x[6]
			a1dxx[n][n6xxxxx]	:=	a13x[1]
			a1dxx[n][n9xxxxx]	:=	a13x[2]
			a1dxx[n][nUxxxxxxx]	:=	StrZero(a13x[3],1)
			a1dxx[n][n8xxxxx]	:=	a13x[4]
			a1dxx[n][nExxxxxx]	:=	a13x[5]
			a1dxx[n][nFxxxxxx]	:=	a13x[7]
			If Len(a3bxxxxxxx) < Len(a1dxx)
				AAdd(a3bxxxxxxx,a13x[8])
			Else
				a3bxxxxxxx[n]	:=	a13x[8]
			Endif
			a1xxxxxxxxx(a1dxx[n][n9xxxxx],	Val(a1dxx[n][nUxxxxxxx]), IIf(a13x[6]$+MVRECANT+"/"+MV_CRNEG,1, -1),o1ixxx,l1x)
		Else
			lOxx	:=	.F.
		Endif
	Else
		If a1dxx[n][nTxxxxxxx] == "3"
			a1xxxxxxxxx(a1dxx[n][n9xxxxx],	Val(a1dxx[n][nUxxxxxxx]), 1,o1ixxx,l1x)
			For nX	:=	1	To	Len(a4axxxx)
				a1dxx[n][nX]	:=	Criavar(a4axxxx[nX][2])
			Next
			SE1->(MsGoTo(a3bxxxxxxx[n]))
			Replace	SE1->E1_OK	With "  "
			SE1->(MsRUnlock(a3bxxxxxxx[n]))
			a3bxxxxxxx[n]	:=	0
		Else
			a1dxx[n][nDxxxxxx]	:=	Criavar(a4axxxx[nDxxxxxx][2])
		Endif
	Endif
ElseIf c12x == "M->EK_BANCO"
	If Alltrim(a1dxx[n][nTxxxxxxx])	==	"3"
		Help(" ", 1, "ChqTerc")
		lOxx	:=	.F.
	Else
   		CarregaSA6(M->EK_BANCO,a1dxx[N][n7xxxxx],a1dxx[N][nWxxxxxxx],.T.)
	Endif
ElseIf c12x == "M->EK_AGENCIA"
	If Alltrim(a1dxx[n][nTxxxxxxx])	==	"3"
		Help(" ", 1, "ChqTerc")
		lOxx	:=	.F.
	Else
		CarregaSA6(a1dxx[N][nVxxxxxxx],M->EK_AGENCIA,a1dxx[N][nWxxxxxxx],.T.)
Endif
ElseIf c12x == "M->EK_CONTA"
	If Alltrim(a1dxx[n][nTxxxxxxx])	==	"3"
		Help(" ", 1, "ChqTerc")
		lOxx	:=	.F.
	Else
		CarregaSA6(a1dxx[N][nVxxxxxxx],a1dxx[N][n7xxxxx],M->EK_CONTA,.T.)
	 Endif
ElseIf c12x == "M->EK_VENCTO" .And. Type("nQxxxxx")=="N" .And.  nQxxxxx > 0
	//se alterar a data de vencimento pra uma data menor do que a data base
	//o status de debito na hora eh marcado como 1-"Nao"
	If (Empty(M->EK_VENCTO) .Or. !(M->EK_VENCTO<=dDataBase))
		a1dxx[n][nQxxxxx]	:= "2"
	Endif
ElseIf c12x == "M->EK_DEBITO"
	//verifica se o tipo de documento e debito mediato, se a data de
	//vencimento e menor do que a data base e se a data de vencimento esta preenchida
	If (nJxxxx<>4) .Or. (a1dxx[n][1]<>"1") .Or. (a1dxx[n][7] > dDataBase .Or. Empty(a1dxx[n][7]))
		lOxx	:=	.F.
	Endif
Endif

If Len(a3bxxxxxxx) < Len(a1dxx)
	AAdd(a3bxxxxxxx,0)
Endif

If lOxx .And. a1dxx[n][n9xxxxx] <> 0 .And. IsInCallStack("AIxxxxxxxx")
	o1lxxx:Refresh()
	If o3txxxxx <> Nil
		o3txxxxx:Refresh()
	EndIf
EndIf

Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a6xxxxxxx ºAutor  ³Bruno Sobieski      º Data ³  10/17/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Linha OK   da digitacao dos titulos usados para pagar       º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a6xxxxxxx(o1ixxx,l1x)
Local lOxx		:=	.T.
Local c1dxxxx	:=	''
Local a1hxxxxx
Local nX	:=	0
Local c1gxx:=Space(TamSx3("FF_NUM")[1])
Local n4kxxxxx := 0
Local nAx
Local l4lxxxxx := .F.
Local l4mxxxxx := ExistBlock("F085PER")
Local l3qxxxxx := FindFunction("ModelF999") .And. FindFunction("VlLinF999") .And. ModelF999()

l1x	:=	If(l1x==Nil,.F.,l1x)

If l3qxxxxx .And. !l1lxxxxxx
	lOxx := VlLinF999(.F.)
EndIf

If  l4mxxxxx
	l4lxxxxx :=ExecBlock("F085PER",.F.,.F.)
EndIf

If nDxxxxxx	==	Nil
	nDxxxxxx :=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_TIPO"})
	nTxxxxxxx:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_TIPODOC"})
	nUxxxxxxx:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_MOEDA"})
	n6xxxxx  :=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_NUM"})
	nVxxxxxxx:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_BANCO"})
	n7xxxxx  :=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_AGENCIA"})
	nWxxxxxxx:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_CONTA"})
	n8xxxxx  :=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_EMISSAO"})
	nExxxxxx :=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_VENCTO"})
	n9xxxxx  :=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_VALOR"})
	nFxxxxxx :=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_PARCELA"})
Endif
If cPaisLoc $ "DOM|COS" .and. Len(a1dxx) > 1
   nAx:=Len(a1dxx[1])
   For nX := 1 to Len(a1dxx)
   	If !a1dxx[nX][nAx]
	   	n4kxxxxx+=a1dxx[nX][n9xxxxx]
	   Endif
   Next
   If Ascan(a1dxx,{|x| Rtrim(x[nDxxxxxx]) == "EF" .and. !x[nAx] }) > 0 .and. n4kxxxxx >= n12xxxxx
		lOxx	:=	.F.
   	Help(" ",1,"HELP",STR0229,STR0230,1,0)//"FA085A - LIMITE ITF","Pagamento disponivel apenas com Cheque ou Transferência Bancária."
   Endif
Endif
If nJxxxx == 4 .and. lOxx
	If !a1dxx[n][Len(a1dxx[n])]
		If Empty(a1dxx[n][nDxxxxxx]).Or.Empty(a1dxx[n][nTxxxxxxx]).Or.Empty(a1dxx[n][nUxxxxxxx]).Or.;
			Empty(a1dxx[n][n6xxxxx]).Or.Empty(a1dxx[n][n8xxxxx]).Or.Empty(a1dxx[n][nExxxxxx]).Or.Empty(a1dxx[n][n9xxxxx])
			Help(" ",1,"Obrigat")
			lOxx	:=	.F.
		ElseIf (Empty(a1dxx[n][nVxxxxxxx]).Or.Empty(a1dxx[n][n7xxxxx]).Or.Empty(a1dxx[n][nWxxxxxxx]) ) ;
			.And.Alltrim(a1dxx[n][nTxxxxxxx]) <> "3"
			Help(" ",1,"Obrigat")
			lOxx	:=	.F.
		ElseIf a1dxx[n][nTxxxxxxx] == "2" .And. a1dxx[n][nExxxxxx] <> dDataBase
			If !l4lxxxxx
		   		Help(" ",1,"BLOQDTVENC")
				lOxx:= .F.
			EndIf
		Else
			For nX := 1 To Len(a1dxx)
				If nX <> n .And. !a1dxx[nx][len(a1dxx[nX])].And. a1dxx[nX][nDxxxxxx]+a1dxx[nX][nTxxxxxxx]+a1dxx[nX][n6xxxxx]+a1dxx[nX][nFxxxxxx]==;
					a1dxx[n][nDxxxxxx]+a1dxx[n][nTxxxxxxx]+a1dxx[n][n6xxxxx]+a1dxx[n][nFxxxxxx]
					Help(" ",1,"FA050NUM")
					lOxx	:=	.F.
					Exit
				Endif
			Next
		Endif
		If lOxx	.And. Alltrim(a1dxx[n][nTxxxxxxx]) == "1"
			DbSelectArea("SE2")
			#IFDEF TOP
				c1dxxxx		:=	DbFilter()
				DbClearFilter()
			#ELSE
			 	a1hxxxxx	:=	GetArea()
			#ENDIF
			DbSetOrder(1)
			c1gxx:= a1dxx[n][nFxxxxxx]
			If DbSeek(xFilial()+Space(TamSX3('E2_PREFIXO')[1])+a1dxx[n][n6xxxxx]+ c1gxx +a1dxx[n][nDxxxxxx])
				While !EOF().and. xFilial()+Space(TamSX3('E2_PREFIXO')[1])+a1dxx[n][n6xxxxx]+c1gxx+a1dxx[n][nDxxxxxx] == ;
					xFilial()+E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO

					If SE2->E2_BCOCHQ ==  a1dxx[n][nVxxxxxxx] .And.	SE2->E2_AGECHQ ==  a1dxx[n][n7xxxxx] .and.	SE2->E2_CTACHQ ==  a1dxx[n][nWxxxxxxx]
						Help(" ",1,"CHEQJAEXIST")
						lOxx	:=	.F.
					EndIf

					dbSkip()
				 	If lOxx
				 		c1gxx :=Soma1(c1gxx)
				 		DbSeek(xFilial()+Space(TamSX3('E2_PREFIXO')[1])+a1dxx[n][n6xxxxx]+ c1gxx +a1dxx[n][nDxxxxxx])
				 	EndIf
				EndDo

			Endif
			If lOxx
				a1dxx[n][nFxxxxxx]:= c1gxx
			EndIf
			#IFDEF TOP
				SET FILTER TO &c1dxxxx.
			#ELSE
			 	RestArea(a1hxxxxx)
			#ENDIF
		Endif
		If lOxx .and. Alltrim(a1dxx[n][1])<>"3"
		   lOxx:=lAxxxxxx(2,a1dxx[n][2],a1dxx[n][8],Val(a1dxx[n][1]))
		Endif
	Endif
	If Len(a3bxxxxxxx) < Len(a1dxx)
		AAdd(a3bxxxxxxx,0)
	Endif
Endif

// Ponto de entrada para a validação do a1dxx
If lOxx .And. ExistBlock("F085AVAL")
	lOxx:=ExecBlock("F085AVAL",.F.,.F.)
EndIf

Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a085aSaldosºAutor  ³Bruno Sobieski      º Data ³  10/17/00  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Linha OK   da digitacao dos titulos usados para pagar       º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a1xxxxxxxxx(n13xxx,n18xxx,n1zxxx,o1ixxx,l1x)
Local n4bxxxx		:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_MOEDA"})
Local n3fxxxxxx 	:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_VALOR"})
Local nX

l1x	:=	Iif(l1x==Nil,.F.,l1x)
If lBxxxx == Nil
	lBxxxx := (GetNewPar("MV_RETPA","N") == "S")
EndIf

    // Bruno
a4ixxxx[n18xxx] += n13xxx * n1zxxx
a4ixxxx[Len(a4ixxxx)]	+=	Round(xMoeda(n13xxx,n18xxx,n1axxxxxx,,5,a19xxxxxx[n18xxx][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)) * n1zxxx

// Arredonda o total em moeda corrente. (Apresentava msg de saldo insuficiente por problema de arredondamento.) // Guilherme
a4ixxxx[Len(a4ixxxx)] := Round(a4ixxxx[Len(a4ixxxx)],MsDecimais(n1axxxxxx))

If l1x .And. !lBxxxx
	n13xxx	:=	a4ixxxx[Len(a4ixxxx)] * n1zxxx
	o1lxxx:Refresh()
Endif

If Type("o1ixxx")<> "U" .And. o1ixxx <> Nil
	o1ixxx:Refresh()
Endif
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³Fa085AtuVlºAutor  ³Bruno Sobieski      º Data ³  10/19/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Atualiza o Array do listbox e o total para a nova moeda digiº±±
±±º          ³ tada.                                                      º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F8xxxxxxxx(o2bxxxxxxx,n28xxxxxxx,aGxxxx,a3xx)
Local nA,nC,nP,nX,nY
Local l2zxxxxxx		:= ExistBlock("F085MDEM")
Local a4nxxxxx		:= {}
Local a3cxxxxxxx	:= {}
IF cPaisLoc=="PAR"
	n14xxxxx:=0
	n15xxxxx:=0
ENDIF

n28xxxxxxx	:=	0
n7xxx	 :=	MsDecimais(n1axxxxxx)
n48xxxxx := nBxxxxx

//Validacion de la tasa de cambio de la moneda seleccionada
If n1axxxxxx <> 1
	a3cxxxxxxx := GetArea()
	DbSelectArea("SM2")
		If IIf (SM2->(DbSeek(dDataBase,.T.)), SM2 ->&('M2_MOEDA'+ltrim(str(n1axxxxxx)))== 0  , .T.)
			MsgAlert(OemToAnsi(STR0269)+cLxxxx+OemToAnsi(STR0270)) //"Registre correctamente el tipo de cambio de la moneda"," de lo contrario su pago tendra inconsistencias."
		EndIf
	RestArea(a3cxxxxxxx)
EndIf

//CARREGAR ARRAY PARA USAR NA LISTBOX.
For nA	:=	1	To Len(a3xx)
	//INICIALIZAR ARRAY COM OS DADOS PIRNCIPAIS
	aGxxxx[nA][H8MXXXXX]	:=	0
	aGxxxx[nA][H27X    ]	:=	0
	aGxxxx[nA][H5CXXXXXX]	:=	0
	aGxxxx[nA][H5EXXXXXX]	:=	0
	aGxxxx[nA][H8WXXXXX]	:=	0
	If cPaisLoc	==	"ARG"
		aGxxxx[nA][H8WXXXX]  :=	0
		aGxxxx[nA][H8SXXXXX] :=	0
		aGxxxx[nA][H8NXXXXX] :=	0
		aGxxxx[nA][H5AXXXXXX]:=	0
		aGxxxx[nA][H8OXXXXX] :=	0
		aGxxxx[nA][H8PXXXXX] :=	0
		aGxxxx[nA][H2OXX] 	:=	0
	ElseIf cPaisLoc $ "URU|BOL"
		aGxxxx[nA][H5BXXXXXX]:=	0
		aGxxxx[nA][H8YXXXX]:=	0
	ElseIf cPaisLoc	==	"PTG"
		aGxxxx[nA][H8RXXXXX]  :=0
		aGxxxx[nA][H8SXXXXX] :=	0
		aGxxxx[nA][H42XXXXXXX]:=	0

	//ANGOLA
	ElseIf cPaisLoc	==	"ANG"
		aGxxxx[nA][H8TXXXXX]  :=0
	ElseIf cPaisLoc	==	"PER"
		aGxxxx[nA][H8UXXXXX]  :=0
		aGxxxx[nA][H8YXXXX]  :=0
	ElseIf cPaisLoc $ "COS|DOM"
		aGxxxx[nA][H8VXXXXX ] := 0
	ElseIf cPaisLoc	==	"PAR"
		aGxxxx[nA][H8SXXXXX]  :=0
		aGxxxx[nA][H8YXXXX]  :=0
	Endif

	//CARREGAR COM OS VALORES DE NOTAS PARA SER PAGAS, NNC , PAS, E NO CASO DE ARGENTINA
	//AS RETENCOES DE IMPOSTOS DE IB E IVA.
	For nC	:=	1	To Len(a3xx[nA][1])
		If l2zxxxxxx
			a4nxxxxx := aClone(ExecBlock("F085MDEM",.F.,.F.,{aClone(a3xx[nA][1][nC]),aClone(a19xxxxxx)}))
			If ValType(a4nxxxxx) == "A" .And. Len(a4nxxxxx) > 0
				a19xxxxxx := aClone(a4nxxxxx)
			EndIf
		EndIf
		If a3xx[nA][1][nC][_T24X] $ MVPAGANT + "/" + MV_CPNEG
			if cPaisLoc $ "PAR|CHI|URU|BOL" .and. (!IsInCallStack("F2xxxxxxx") .and. PROCNAME(1) == "F2xxxxxx" )
				aGxxxx[nA][H8MXXXXX]	+= n45xxxx
				aGxxxx[nA][H5EXXXXXX]	+= n45xxxx
			ELSE
				if cPaisLoc $ "PAR|CHI|URU|BOL"
				   If n1axxxxxx== 1  .and. cPaisLoc == "PAR"
					  aGxxxx[nA][H8MXXXXX]	+= a3xx[nA][1][nC][_S3NXXX]
					  aGxxxx[nA][H5EXXXXXX]	+= a3xx[nA][1][nC][_S3NXXX]
					  IF cPaisLoc=="PAR"
					  	n15xxxxx+=a1mxxxxxx[nC]
					  ENDIF
				    Else
						IF cPaisLoc=="PAR"
							n15xxxxx+=Round(xMoeda(a1mxxxxxx[nC],1,n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
					  	ENDIF
                      aGxxxx[nA][H8MXXXXX]		+= Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		 			  aGxxxx[nA][H5EXXXXXX]	+= Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],1,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				    EndIF
				Else
					aGxxxx[nA][H8MXXXXX]		+= Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		 			aGxxxx[nA][H5EXXXXXX]	+= Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],1,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				EndIf
			EndIf
		Else
			If cPaisLoc == "EQU"
				nVxxxxxxxxxx := SomaAbat(a3xx[nA][1][nC][9],a3xx[nA][1][nC][10],a3xx[nA][1][nC][11],"P",a3xx[nA][1][nC][4],a3xx[nA][1][nC][7],a3xx[nA][1][nC][1])
				If a3xx[nA][1][nC][3] <> (a3xx[nA][1][nC][_P2JXX] + a3xx[nA][1][nC][_D8PXXXX] + nVxxxxxxxxxx)
					aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
					aGxxxx[nA][H27X     ] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX]+IIf(Type("n48xxxxx") != "U",n48xxxxx,0),a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				Else
				   	aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(a3xx[nA][1][nC][3],a3xx[nA][1][nC][_M2EXX],1,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
					aGxxxx[nA][H27X     ] += Round(xMoeda(a3xx[nA][1][nC][3],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				EndIf
			Else
				 If cPaisLoc == "PER"
			    	If a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2] <> Round(RecMoeda(dDataBase,a3xx[nA,1,nC,_M2EXX]),MsDecimais(a3xx[nA,1,nC,_M2EXX])) .And. AllTrim(SE2->E2_TIPO) <> "TX"
						aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],1,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
						aGxxxx[nA][H27X     ] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			    	Else
			    		If a3xx[nA][1][nC][_M2EXX] == 1
				    		If (AllTrim(a3xx[nA][1][nC][_T24X]) $ "TX|NF|FT|NDP")
				    			aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],1        ,,5,SE2->E2_TXMOEDA,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
								aGxxxx[nA][H27X     ] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,SE2->E2_TXMOEDA,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				    		Else
								aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],1        ,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
								aGxxxx[nA][H27X     ] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
							EndIf
						Else
							If (AllTrim(a3xx[nA][1][nC][_T24X]) $ "TX|NF|NDP")
								If AllTrim(a3xx[nA][1][nC][_T24X]) == "TX"
									aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX], a3xx[nA][1][nC][_M2EXX], 1, , 5, a3xx[nA][1][nC][_T8TXXXX], a19xxxxxx[n1axxxxxx][2]),IIF(n1axxxxxx==1,0,MsDecimais(n1axxxxxx)))
									aGxxxx[nA][H27X     ] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX], a3xx[nA][1][nC][_M2EXX], n1axxxxxx, , 5, a3xx[nA][1][nC][_T8TXXXX], a19xxxxxx[n1axxxxxx][2]),IIF(n1axxxxxx==1,0,MsDecimais(n1axxxxxx)))
								Else
									aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],1        	,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
									aGxxxx[nA][H27X     ] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx ,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
								EndIf
			    			Else
								aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],1        	,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
								aGxxxx[nA][H27X     ] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx ,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
							EndIf
						EndIf
			    	EndIf
			  	ElseIf cPaisLoc == "COL"
					aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],1,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
					aGxxxx[nA][H27X     ] += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				ElseIf cPaisLoc == "PAR"
			  	 	aGxxxx[nA][H5EXXXXXX]   += Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],1,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
					aGxxxx[nA][H27X     ] 	+= Round(xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
					n14xxxxx+= 	 xMoeda(a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2])
				Else
					aGxxxx[nA][H5EXXXXXX] += Round(xMoeda(IIf(n48xxxxx==0,a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_V2DXX]),a3xx[nA][1][nC][_M2EXX],1,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
					aGxxxx[nA][H27X     ] += Round(xMoeda(IIF(n48xxxxx==0,a3xx[nA][1][nC][_P2JXX],a3xx[nA][1][nC][_V2DXX]),a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				EndIF
				If Type("n48xxxxx") != "U"
					If cPaisLoc  $ "URU|PER|MEX|PAR"
						aGxxxx[nA][H8MXXXXX ] += Round(xMoeda(a3xx[nA][1][nC][_D8PXXXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
					ElseIf cPaisLoc == "COL"
						aGxxxx[nA][H8MXXXXX ] += xMoeda(a3xx[nA][1][nC][_D8PXXXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2])
					Else
						aGxxxx[nA][H8MXXXXX ] += a3xx[nA][1][nC][_D8PXXXX]//n48xxxxx
					EndIf
					nBxxxxx := aGxxxx[nA][_D8PXXXX ] // guarda o valor do n48xxxxx
				EndIf
			EndIf
			aGxxxx[nA][H8WXXXXX]  += Round(xMoeda(a3xx[nA][1][nC][_D8PXXXX],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Endif

		If cPaisLoc $ "URU|BOL"
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R8RXXXX])
				aGxxxx[nA][H5BXXXXXX]	+=	Round(xMoeda(a3xx[nA][1][nC][_R8RXXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next

			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R2LXX])
				aGxxxx[nA][H8YXXXX]	+=	Round(xMoeda(a3xx[nA][1][nC][_R2LXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		ElseIf cPaisLoc == "PTG"
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R3SXXX])
				aGxxxx[nA][H8RXXXXX]		+=	Round(xMoeda(a3xx[nA][1][nC][_R3SXXX ][nP][5],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R3PXXX])
				aGxxxx[nA][H8SXXXXX]		+=	Round(xMoeda(a3xx[nA][1][nC][_R3PXXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		//ANGOLA
		ElseIf cPaisLoc == "ANG"
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R3UXXX])
				aGxxxx[nA][H8TXXXXX]		+=	Round(xMoeda(a3xx[nA][1][nC][_R3UXXX ][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
		ElseIf cPaisLoc == "PER"
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R3VXXX])
				aGxxxx[nA][H8UXXXXX] +=	Round(xMoeda(a3xx[nA][1][nC][_R3VXXX ][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next
			/* retencao de IR */
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R2LXX])
				If a3xx[nA][1][nC][_P2JXX] <> a3xx[nA][1][nC][26][nP][3]
					aGxxxx[nA][H8YXXXX]	+=	Round(xMoeda(a3xx[nA][1][nC][_R2LXX][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				Else
					aGxxxx[nA][H8YXXXX]	+=	Round(xMoeda(a3xx[nA][1][nC][_R2LXX][nP][6],a3xx[nA][1][nC][_M2EXX],n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				EndIf
			Next
		ElseIf cPaisLoc == "PAR"
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R3PXXX])
				If aGxxxx[nA][5] >= Round(xMoeda(SFF->FF_IMPORTE,1,n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)) //SFF->FF_IMPORTE
					aGxxxx[nA][H8SXXXXX]		+=	Round(xMoeda(a3xx[nA][1][nC][_R3PXXX][nP][4],1,n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
					n15xxxxx+=	xMoeda(a3xx[nA][1][nC][_R3PXXX][nP][4],1,n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2])
				Else
					aGxxxx[nA][H8SXXXXX]:= 0
				EndIf
			Next
				/* retencao de IR */
			For nP	:=	1	To	Len(a3xx[nA][1][nC][_R2LXX])
				aGxxxx[nA][H8YXXXX]	+=	Round(xMoeda(a3xx[nA][1][nC][_R2LXX][nP][6],1,n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				n15xxxxx+=xMoeda(a3xx[nA][1][nC][_R2LXX][nP][6],1,n1axxxxxx,,5,a19xxxxxx[a3xx[nA][1][nC][_M2EXX]][2],a19xxxxxx[n1axxxxxx][2])
			Next
		Endif
	Next nC
	If cPaisLoc	==	"ARG"
		For nC:=	1	To Len(a3xx[nA][2])
			aGxxxx[nA][H8NXXXXX]		+=	Round(xMoeda(a3xx[nA][2][nC][5],1,n1axxxxxx,,5,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next nC

			//************************************************************************
		//Calculo cumulativo de IVA - retenção de documentos que não são desta OP
		//************************************************************************
		F1hxxxxxxx(a3xx[nA][1][1][_F8LXXXX],a3xx[nA][1][1][_L23X])

		If Len(a1fxxxxxx[3]) > 0 .And. a1fxxxxxx[3] <> Nil
			For nP := 1 to Len(a1fxxxxxx[3])
				aGxxxx[nA][H8SXXXXX] +=	Round(xMoeda(a1fxxxxxx[3][nP][6],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next nP
		EndIf

		aGxxxx[nA][H5CXXXXXX]	:=	aGxxxx[nA][H27X]-aGxxxx[nA][H8MXXXXX]-;
		aGxxxx[nA][H8WXXXX]-aGxxxx[nA][H8NXXXXX]-;
		aGxxxx[nA][H8SXXXXX]-aGxxxx[nA][H5AXXXXXX]-;
		aGxxxx[nA][H8OXXXXX]-aGxxxx[nA][H8PXXXXX]-aGxxxx[nA][H2OXX]
	ElseIf cPaisLoc $ "URU|BOL"
		aGxxxx[nA][H5CXXXXXX]	:=	aGxxxx[nA][H27X]-aGxxxx[nA][H8MXXXXX]-aGxxxx[nA][H5BXXXXXX]- aGxxxx[nA][H8YXXXX]
	ElseIf cPaisLoc == "PTG"
		For nC:=	1	To Len(a3xx[nA][4])
			aGxxxx[nA][H42XXXXXXX]		+=	Round(xMoeda(a3xx[nA][4][nC][2],Val(a3xx[nA][4][nC][3]),n1axxxxxx,,5,,a19xxxxxx[Val(a3xx[nA][4][nC][3])][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
		Next nC
		aGxxxx[nA][H5CXXXXXX]	:=	aGxxxx[nA][H27X] - aGxxxx[nA][H8MXXXXX] - aGxxxx[nA][H8RXXXXX] - aGxxxx[nA][H8RXXXXX] - aGxxxx[nA][H8SXXXXX] + aGxxxx[nA][H42XXXXXXX]

	//ANGOLA
	ElseIf cPaisLoc == "ANG"
		aGxxxx[nA][H5CXXXXXX]	:=	aGxxxx[nA][H27X]-aGxxxx[nA][H8MXXXXX]-aGxxxx[nA][H8TXXXXX]
	ElseIf cPaisLoc == "PER"
		aGxxxx[nA][H5CXXXXXX]	:=	aGxxxx[nA][H27X]-aGxxxx[nA][H8MXXXXX]-aGxxxx[nA][H8UXXXXX]-aGxxxx[nA][H8YXXXX]
	Elseif  cPaisLoc == "MEX"
		//aGxxxx[nA][H5CXXXXXX]	:=	Round(xMoeda(aGxxxx[nA][H27X],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))-aGxxxx[nA][H8MXXXXX]
		aGxxxx[nA][H5CXXXXXX]	:=	Round(aGxxxx[nA][H27X],MsDecimais(n1axxxxxx))-aGxxxx[nA][H8MXXXXX]
	Else
		aGxxxx[nA][H5CXXXXXX]	:=	aGxxxx[nA][H27X]-aGxxxx[nA][H8MXXXXX]
	Endif
	If cPaisLoc	==	"ARG"
		aGxxxx[nA][H8VXXXXX]	:=	aGxxxx[nA][H8WXXXX]+aGxxxx[nA][H8SXXXXX]+aGxxxx[nA][H8NXXXXX]
		aGxxxx[nA][H8WXXXX]		:=	TransForm(aGxxxx[nA][H8WXXXX]  ,Tm(aGxxxx[nA][H8WXXXX ] ,16,n7xxx))
		aGxxxx[nA][H8NXXXXX]	:=	TransForm(aGxxxx[nA][H8NXXXXX] ,Tm(aGxxxx[nA][H8NXXXXX] ,16,n7xxx))
		aGxxxx[nA][H8SXXXXX]	:=	TransForm(aGxxxx[nA][H8SXXXXX] ,Tm(aGxxxx[nA][H8SXXXXX] ,16,n7xxx))
		aGxxxx[nA][H5AXXXXXX]:=	TransForm(aGxxxx[nA][H5AXXXXXX],Tm(aGxxxx[nA][H5AXXXXXX],16,n7xxx))
		aGxxxx[nA][H8OXXXXX]	:=	TransForm(aGxxxx[nA][H8OXXXXX] ,Tm(aGxxxx[nA][H8OXXXXX] ,16,n7xxx))
		aGxxxx[nA][H8PXXXXX]	:=	TransForm(aGxxxx[nA][H8PXXXXX] ,Tm(aGxxxx[nA][H8PXXXXX] ,16,n7xxx))
		aGxxxx[nA][H2OXX]		:=	TransForm(aGxxxx[nA][H2OXX] ,Tm(aGxxxx[nA][H2OXX] ,16,n7xxx))
	ElseIf cPaisLoc $ "URU|BOL"
		aGxxxx[nA][H5BXXXXXX]	:=	TransForm(aGxxxx[nA][H5BXXXXXX],Tm(aGxxxx[nA][H5BXXXXXX],16,n7xxx))
		aGxxxx[nA][H8YXXXX]	:=	TransForm(aGxxxx[nA][H8YXXXX],Tm(aGxxxx[nA][H8YXXXX],16,n7xxx))
	ElseIf cPaisLoc	==	"PTG"
		aGxxxx[nA][H8VXXXXX]	:=	aGxxxx[nA][H8SXXXXX]+aGxxxx[nA][H8RXXXXX]
		aGxxxx[nA][H8RXXXXX]	:=	TransForm(aGxxxx[nA][H8RXXXXX]  ,Tm(aGxxxx[nA][H8RXXXXX ] ,16,n7xxx))
		aGxxxx[nA][H8SXXXXX]	:=	TransForm(aGxxxx[nA][H8SXXXXX] ,Tm(aGxxxx[nA][H8SXXXXX] ,16,n7xxx))
		aGxxxx[nA][H42XXXXXXX]:=	TransForm(aGxxxx[nA][H42XXXXXXX] ,Tm(aGxxxx[nA][H42XXXXXXX] ,16,n7xxx))

	//ANGOLA
	ElseIf cPaisLoc	==	"ANG"
		aGxxxx[nA][H8VXXXXX]	:=	aGxxxx[nA][H8TXXXXX]
		aGxxxx[nA][H8TXXXXX]	:=	TransForm(aGxxxx[nA][H8TXXXXX]  ,Tm(aGxxxx[nA][H8TXXXXX ] ,16,n7xxx))
	ElseIf cPaisLoc	==	"PER" //PERU
		aGxxxx[nA][H8VXXXXX]	:=	aGxxxx[nA][H8UXXXXX]
		aGxxxx[nA][H8UXXXXX]	:=	TransForm(aGxxxx[nA][H8UXXXXX]  ,Tm(aGxxxx[nA][H8UXXXXX ] ,16,n7xxx))
		/* retencao de IR */
		aGxxxx[nA][H8VXXXXX]	+=	aGxxxx[nA][H8YXXXX]
		aGxxxx[nA][H8YXXXX]	:=	TransForm(aGxxxx[nA][H8YXXXX],Tm(aGxxxx[nA][H8YXXXX] ,16,n7xxx))
	ElseIf cPaisLoc	==	"EQU"
        If	aGxxxx[nA][H5CXXXXXX] != aGxxxx[nA][H5EXXXXXX]
	 		aGxxxx[nA][H5CXXXXXX] := aGxxxx[nA][H27X]
	 	EndIf
 		aGxxxx[nA][H27X     ] := aGxxxx[nA][H27X     ]
		aGxxxx[nA][H8MXXXXX ] := aGxxxx[nA][H8MXXXXX ]
		aGxxxx[nA][H8VXXXXX ] := aGxxxx[nA][H8VXXXXX ]
		aGxxxx[nA][H8WXXXXX ] := aGxxxx[nA][H8WXXXXX ]
		aGxxxx[nA][H8ZXXXXX ] := aGxxxx[nA][H8ZXXXXX ]
		aGxxxx[nA][H8SXXXXX ] := fOxxxxxxxxx("IV-",aGxxxx[nA][H8VXXXXX],a3xx,aGxxxx)
		aGxxxx[nA][H8YXXXX  ] := fOxxxxxxxxx("IR-",aGxxxx[nA][H8VXXXXX],a3xx,aGxxxx)
 		aGxxxx[nA][H5CXXXXXX] := aGxxxx[nA][H27X] - aGxxxx[nA][H8MXXXXX] - aGxxxx[nA][H8VXXXXX] - aGxxxx[nA][H8WXXXXX] + aGxxxx[nA][H8ZXXXXX]
		aGxxxx[nA][H8VXXXX  ] := aGxxxx[nA][H5CXXXXXX]
	ElseIf  cPaisLoc	==	"PAR" //PARAGUAI
		aGxxxx[nA][H5CXXXXXX] := aGxxxx[nA][H27X]-aGxxxx[nA][H8MXXXXX]-aGxxxx[nA][H8YXXXX]-aGxxxx[nA][H8SXXXXX]
		If aGxxxx[nA][H5CXXXXXX] < 0
			If aGxxxx[nA][_S2FXX] == 0 .Or. (aGxxxx[nA][_S2FXX] == aGxxxx[nA][_S3NXXX])
				aGxxxx[nA][H5CXXXXXX] := 0
			Endif
		Endif
		aGxxxx[nA][H8VXXXXX]	:=	aGxxxx[nA][H8SXXXXX]-aGxxxx[nA][H8YXXXX] 
		aGxxxx[nA][H8SXXXXX]	:=	TransForm(aGxxxx[nA][H8SXXXXX]  ,Tm(aGxxxx[nA][H8SXXXXX ] ,16,n7xxx)) 
		aGxxxx[nA][H8YXXXX]	:=	TransForm(aGxxxx[nA][H8YXXXX],Tm(aGxxxx[nA][H8YXXXX] ,16,n7xxx))
  	ElseIf cPaisLoc $ "COS|DOM"
		//Array a1gxxxxxx - Preenchido na função fa050CalcRet() - Cálculo de retenção com Conf. de Impostos
		If Len(a1gxxxxxx) > 0
			For nX := 1 to Len(a1gxxxxxx)
				If a1gxxxxxx[nX][6] == aGxxxx[nA][H59XXXXXX ] .And. a1gxxxxxx[nX][7] == aGxxxx[nA][H41XXX ]
					For nY := 1 to Len(a1gxxxxxx[nX][8])
						If a1gxxxxxx[nX][8][nY][3] == "1"
							aGxxxx[nA][H8VXXXXX ] += a1gxxxxxx[nX][8][nY][2]
							aGxxxx[nA][H27X     ] += aGxxxx[nA][H8VXXXXX ]
						ElseIf a1gxxxxxx[nX][8][nY][3] == "2"
							aGxxxx[nA][H8MXXXXX ] += a1gxxxxxx[nX][8][nY][2]
							aGxxxx[nA][H5CXXXXXX] -= a1gxxxxxx[nX][8][nY][2]
						EndIf
					Next nY
				EndIf
			Next nX
		Else
			aGxxxx[nA][H8VXXXXX ] := 0
		EndIf
    EndIf

	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o pagamento tem opcao de diferenciado, somar o total excedido ³
	//³(PA) no H5CXXXXXX                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	If a3xx[nA][3] <> Nil .And.  a3xx[nA][3][1] == 4
		aGxxxx[nA][H5CXXXXXX] 	+=	Round(xMoeda(a3xx[nA][3][6],a3xx[nA][3][7],n1axxxxxx,,5,a19xxxxxx[a3xx[nA][3][7]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
	Endif
	If aGxxxx[nA][H5CXXXXXX] < 0 .AND. cPaisLoc == "CHI"
		n28xxxxxxx	+=	aGxxxx[nA][H5CXXXXXX]
		aGxxxx[nA][1] := 0
	EndIf
	//A factura so eh desconsiderada caso a retencao de IVA e o total a ser
	//pago sejam menores que zero. Isso eh valido somente para Argentina.
	If (aGxxxx[nA][H5CXXXXXX] < 0) .And. Iif(cPaisLoc=="ARG",DesTrans(aGxxxx[nA][H8SXXXXX],n7xxx) <= 0,.T.)
		aGxxxx[nA][1] := 0
	Else
		n28xxxxxxx	+=	aGxxxx[nA][H5CXXXXXX]
		IIF(Alltrim(_c1xxx)=="TX".And.cPaisLoc <> "PER",n28xxxxxxx:=Round(n28xxxxxxx,0),.T.)
	Endif
	If aGxxxx[nA][H5CXXXXXX] < 0 .AND. cPaisLoc == "URU"
		n28xxxxxxx	+=	aGxxxx[nA][H5CXXXXXX]
		aGxxxx[nA][1] := 0
	EndIf
	If aGxxxx[nA][H5CXXXXXX] == 0 .AND. cPaisLoc == "URU"
		aGxxxx[nA][1] := 1
	EndIf
	IIF(cPaisLoc=="PER".and.Alltrim(_c1xxx)=="TX",aGxxxx[nA][H8VXXXX ] := Round(Val(aGxxxx[nA][H8VXXXX ]), MsDecimais(n1axxxxxx)),.T.)
	If cPaisLoc <> "EQU"
		aGxxxx[nA][H8WXXXXX] := aGxxxx[nA][H8MXXXXX]
		aGxxxx[nA][H27X    ] :=	TransForm(aGxxxx[nA][H27X     ],Tm(aGxxxx[nA][H27X]     ,16,n7xxx))
		aGxxxx[nA][H8MXXXXX] :=	TransForm(aGxxxx[nA][H8MXXXXX ],Tm(aGxxxx[nA][H8MXXXXX] ,16,n7xxx))
		aGxxxx[nA][H8VXXXX ] :=	TransForm(aGxxxx[nA][H5CXXXXXX],Tm(aGxxxx[nA][H5CXXXXXX],18,n7xxx))
	EndIf
Next nA
o5xx:Refresh()
o2bxxxxxxx:refresh(.T.)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³FA085SetMoºAutor  ³Alexandre Silva     º Data ³  11.01.02   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Configura as taxas das moedas.                              º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F9xxxxxxxx()
Local   l37xxxxxx   :=	 .F.
Local   a4oxxxxx	  :=	{}
Local   a4pxxxxx	  := {23,25,30,30}
Local   a4qxxxxx    := {"cLxxxx","nTaxa"}
Local	  aHxxx	     := a19xxxxxx[1]

Private n3rxxxxxx   := Moedfin()
Private a4rxxxxx    :=	aClone(a19xxxxxx)
Private o4lxxxx

aDel(a4rxxxxx,1)
aSize(a4rxxxxx,Len(a4rxxxxx)-1)

If !CtbValiDt(,dDatabase,,,,{"FIN002"},)
	Return
EndIf

Posicione("SX3",2,"EL_MOEDA","X3_TITULO")
Aadd(a4oxxxxx,X3Titulo())
Aadd(a4oxxxxx,STR0118)

If n3rxxxxxx > 1
	Define MSDIALOG o4xx From 50,250 TO 212,480 TITLE STR0118 PIXEL //"Tasas"

		o4lxxxx:=TwBrowse():New(04,05,01,01,,a4oxxxxx,a4pxxxxx,o4xx,,,,,,,,,,,,.F.,,.T.,,.F.,,,)

		o4lxxxx:SetArray(a4rxxxxx)
		o4lxxxx:bLine 	:= { ||{a4rxxxxx[o4lxxxx:nAT][1],;
		Transform(a4rxxxxx[o4lxxxx:nAT][2],a4rxxxxx[o4lxxxx:nAT][3])}}

		o4lxxxx:bLDblClick   := {||E3xxxxx(),o4lxxxx:ColPos := 1,o4lxxxx:SetFocus()}
		o4lxxxx:lHScroll     := .F.
		o4lxxxx:lVScroll     := .T.
		o4lxxxx:nHeight      := 112
		o4lxxxx:nWidth	      := 215
		o4lxxxx:AcolSizes[1]	:= 50

	DEFINE  SButton FROM 064,50 TYPE 1 Action (l37xxxxxx := .T. , o4xx:End() ) ENABLE OF o4xx  PIXEL
	DEFINE  SButton FROM 064,80 TYPE 2 Action (,o4xx:End() ) ENABLE OF o4xx  PIXEL
	Activate MSDialog o4xx
Else
	Help("",1,"NoMoneda")
EndIf

If l37xxxxxx
	AAdd(a4rxxxxx,{})
	aIns(a4rxxxxx,1)
	a4rxxxxx[1]	:=	aClone(aHxxx)
	a19xxxxxx	:=	aClone(a4rxxxxx)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³Fa085AcRetºAutor  ³Microsiga           º Data ³  10/17/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Acumula os valores base de calculo de retencao por Conceito.º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ Fina085,F0xxxxxx                                           º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FAxxxxxxxx(a3dxxxxxxx,nWxxxx,nYxxxx,a2fxxxxxxx,l1dxxxxx)
Local n2lxxxx
Local n2vxxxxxxx
Local n32xxxxx
Local n2fxxxxxx
Local n4mxxxx,cQxxx
Local nX,nY,n18xxx   := 1
Local a1exxxx	:=	{}
Local a2gxxxxxxx	:=	{}
Local l4nxxxx := .T.
Local nI:=1
Local n2qxxxxxx:=0
Local a2rxxxx := {}

DEFAULT nWxxxx	:=	1
DEFAULT l1dxxxxx := .F.

//As retencoes sao calculadas com a taxa do día e nao com a taxa variavel.... //Bruno.
	If ExistBlock("F0851IMP")
		l4nxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"GN"})
	EndIf

If l4nxxxx

//+----------------------------------------------------------------+
//° Obter o Valor do Imposto e Base baseando se no rateio do valor °
//° do titulo pelo total da Nota Fiscal.                           °
//+----------------------------------------------------------------+
If !(SE2->E2_TIPO $ MV_CPNEG)
	dbSelectArea("SF1")
	dbSetOrder(1)
		If lExxxx
			dbSeek(SE2->E2_MSFIL+(SE2->E2_NUM)+(SE2->E2_PREFIXO)+(SE2->E2_FORNECE)+SE2->E2_LOJA)
		Else
			dbSeek(xFilial("SF1")+(SE2->E2_NUM)+(SE2->E2_PREFIXO)+(SE2->E2_FORNECE)+SE2->E2_LOJA)
		EndIf

	While Alltrim(SF1->F1_ESPECIE)<>Alltrim(SE2->E2_TIPO).And.!Eof()
		SF1->(DbSkip())
		Loop
	Enddo

	If Alltrim(SF1->F1_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
			Iif(lExxxx, SF1->F1_MSFIL,xFilial("SF1"))+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
		F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA

		n18xxx      := Max(SF1->F1_MOEDA,1)

		If cPaisLoc<>"ARG"
			n2lxxxx := 1
		else
			n2lxxxx := ( SF1->F1_VALMERC - SF1->F1_DESCONT ) / SF1->F1_VALBRUT
		Endif

		n2vxxxxxxx	:= ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) / Round(xMoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) )
		n32xxxxx 	:= ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) * n2lxxxx )
		If SF1->F1_FRETE > 0
			MV_FRETLOC := GetNewPar("MV_FRETLOC","IVA162GAN06")
			cQxxx   := Alltrim(Subs( MV_FRETLOC, At("N",MV_FRETLOC)+1))
			n4mxxxx := ASCAN(a1exxxx,{|x| x[1]==cQxxx.And. x[3]==''})
			If n4mxxxx<>0
				a1exxxx[n4mxxxx][2]:=a1exxxx[n4mxxxx][2]+(Round(xMoeda(SF1->F1_FRETE,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx)
			Else
				Aadd(a1exxxx,{cQxxx,Round(xMoeda(SF1->F1_FRETE,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx,''})
			Endif
		EndIf

		If SF1->F1_DESPESA >  0
			MV_GASTLOC  := GetNewPar("MV_GASTLOC","IVA112GAN06")
			cQxxx   := Alltrim(Subs( MV_GASTLOC, At("N",MV_GASTLOC)+1))
			n4mxxxx := ASCAN(a1exxxx,{|x| x[1]==cQxxx.And. x[3]==''})
			If n4mxxxx<>0
				a1exxxx[n4mxxxx][2]:=a1exxxx[n4mxxxx][2]+Round(xMoeda(SF1->F1_DESPESA,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx
			Else
				Aadd(a1exxxx,{cQxxx,Round(xMoeda(SF1->F1_DESPESA,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx,''})
			Endif
		EndIf

		SD1->(DbSetOrder(1))
			If lExxxx
				SD1->(DbSeek(SF1->F1_MSFIL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
			Else
				SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
			EndIf

		If SD1->(Found())
				Do while Iif(lExxxx, SD1->D1_MSFIL,xFilial("SD1"))==SD1->D1_FILIAL.And.SF1->F1_DOC==SD1->D1_DOC.AND.;
				SF1->F1_SERIE==SD1->D1_SERIE.AND.SF1->F1_FORNECE==SD1->D1_FORNECE;
				.AND.SF1->F1_LOJA==SD1->D1_LOJA.And.!SD1->(EOF())

				IF AllTrim(SD1->D1_ESPECIE)<>AllTrim(SE2->E2_TIPO)
					SD1->(DbSkip())
					Loop
				Endif

					a2rxxxx := TesImpInf(SD1->D1_TES)
					SFF->(DbSetOrder(2))
					If SFF->(Dbseek(xfilial("SFF")+Pad(SF1->F1_SERIE,len(SFF->FF_ITEM)) )) .and. Round(xMoeda(( SF1->F1_VALMERC - SF1->F1_DESCONT ),SF1->F1_MOEDA,1,,,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) > SFF->FF_FXDE
			 			n2qxxxxxx:= 0
			 			If SFF->(FieldPos("FF_INCIMP")) > 0
							For nI := 1 To Len(a2rxxxx)
					  			If(Trim(a2rxxxx[nI][01])$ SFF->FF_INCIMP)
									If a2rxxxx[nI][03] <> "3"
										n2qxxxxxx+=SD1->(FieldGet(FieldPos(a2rxxxx[nI][02])))
									EndIf
								EndIf
							Next nI
				 		EndIf
			 			n4mxxxx:=ASCAN(a1exxxx,{|x| x[1]==Pad(SF1->F1_SERIE,len(SFF->FF_ITEM)) })
						If n4mxxxx<>0
							a1exxxx[n4mxxxx][2]:=a1exxxx[n4mxxxx][2]+(Round(xMoeda((SD1->D1_TOTAL-SD1->D1_VALDESC+n2qxxxxxx),SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx)
						Else
							Aadd(a1exxxx,{Pad(SF1->F1_SERIE,len(SFF->FF_ITEM)),Round(xMoeda((SD1->D1_TOTAL-SD1->D1_VALDESC+n2qxxxxxx),SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx,''})
						Endif
					Else
						SB1->(DbSetOrder(1))
							SB1->(DbSeek(Iif(lExxxx .And. !Empty(xFilial("SB1")),SD1->D1_MSFIL,xFilial("SB1")) + SD1->D1_COD))

						If SB1->(Found()) .And. ((!l1dxxxxx .And. !Empty(SB1->B1_CONCGAN)) .Or. (SB1->(FieldPos("B1_CMONGAN"))>0 .And. !Empty(SB1->B1_CMONGAN) .And. l1dxxxxx))
							cConc2	:=	''
							If SB1->(FieldPos('B1_CONGANI'))>0 .AND.SB1->B1_CONCGAN=='02'
			               		cConc2	:=	SB1->B1_CONGANI
							Endif

								a3gxxxxx:=GetArea()
								a37xxxxx:=SFF->(GetArea())
								dbSelectArea("SFF")
								dbSetOrder(2)
								If dbSeek(xFilial("SFF")+Iif(l1dxxxxx .And. SB1->(FieldPos("B1_CMONGAN"))>0,SB1->B1_CMONGAN,SB1->B1_CONCGAN)+'GAN')
									n2qxxxxxx:= 0
									nVlrTotIt:=0
									If SFF->(FieldPos("FF_INCIMP")) > 0
										For nI := 1 To Len(a2rxxxx)
					  						If(Trim(a2rxxxx[nI][01])$ SFF->FF_INCIMP)
												If a2rxxxx[nI][03] <> "3"
											   		n2qxxxxxx+=SD1->(FieldGet(FieldPos(a2rxxxx[nI][02])))
												EndIf
											EndIf
										Next nI
									EndIf
								Endif

								RestArea(a3gxxxxx)
								SFF->(RestArea(a37xxxxx))

							n4mxxxx:=ASCAN(a1exxxx,{|x| x[1]==Iif(l1dxxxxx .And. SB1->(FieldPos("B1_CMONGAN"))>0,SB1->B1_CMONGAN,SB1->B1_CONCGAN) .And. x[3]==cConc2})

							If n4mxxxx<>0
								a1exxxx[n4mxxxx][2]:=a1exxxx[n4mxxxx][2]+(Round(xMoeda((SD1->D1_TOTAL-SD1->D1_VALDESC+n2qxxxxxx),SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx)
							Else
								Aadd(a1exxxx,{Iif(l1dxxxxx .And. SB1->(FieldPos("B1_CMONGAN"))>0,SB1->B1_CMONGAN,SB1->B1_CONCGAN),Round(xMoeda((SD1->D1_TOTAL-SD1->D1_VALDESC+n2qxxxxxx),SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx,cConc2})
							Endif

						Else
							For nY := 1 To Len(a2fxxxxxxx)
								a3gxxxxx:=GetArea()
								a37xxxxx:=SFF->(GetArea())
								dbSelectArea("SFF")
								dbSetOrder(2)
								If dbSeek(xFilial("SFF")+a2fxxxxxxx[nY][5]+'GAN')
									n2qxxxxxx:= 0
									nVlrTotIt:=0
									If SFF->(FieldPos("FF_INCIMP")) > 0
										For nI := 1 To Len(a2rxxxx)
					  						If(Trim(a2rxxxx[nI][01])$ SFF->FF_INCIMP)
												If a2rxxxx[nI][03] <> "3"
											   		n2qxxxxxx+=SD1->(FieldGet(FieldPos(a2rxxxx[nI][02])))
												EndIf
											EndIf
										Next nI
									EndIf
								Endif

								RestArea(a3gxxxxx)
								SFF->(RestArea(a37xxxxx))
									n4mxxxx:=ASCAN(a2gxxxxxxx,{|x| x[1]==a2fxxxxxxx[nY][5] .And. x[3]==''.And. x[4] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3] .And. If(lExxxx .And. !Empty(xFilial("SA2")),x[5] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][6],.T.)})
								If n4mxxxx>0
									a2gxxxxxxx[n4mxxxx][2]+=(Round(xMoeda((SD1->D1_TOTAL-SD1->D1_VALDESC+n2qxxxxxx),SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx)* a2fxxxxxxx[nY][4]
								Else
										If lExxxx .And. !Empty(xFilial("SA2"))
											Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],(Round(xMoeda((SD1->D1_TOTAL-SD1->D1_VALDESC+n2qxxxxxx),SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx)* a2fxxxxxxx[nY][4],'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3],a2fxxxxxxx[nY][6]})
										Else
											Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],(Round(xMoeda((SD1->D1_TOTAL-SD1->D1_VALDESC+n2qxxxxxx),SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx)* a2fxxxxxxx[nY][4],'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3]})
										Endif
								Endif
						Next
					Endif
				EndIf
				SD1->(DbSkip())
			Enddo
		Else
			For nY := 1 To Len(a2fxxxxxxx)
					n4mxxxx:=ASCAN(a2gxxxxxxx,{|x| x[1]==a2fxxxxxxx[nY][5] .And. x[3]==''.And. x[4] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3] .And. If(lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2"),x[5] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][6],.T.)})
				If n4mxxxx<>0
					a2gxxxxxxx[n4mxxxx][2]+= n32xxxxx * a2fxxxxxxx[nY][4]
				Else
						If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
							Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],n32xxxxx*a2fxxxxxxx[nY][4],'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3],a2fxxxxxxx[nY][6]})
						Else
							Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],n32xxxxx*a2fxxxxxxx[nY][4],'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3]})
						Endif
				Endif
			Next
		Endif
	Else
		n32xxxxx	 := Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1))
		For nY := 1 To Len(a2fxxxxxxx)
				n4mxxxx:=ASCAN(a2gxxxxxxx,{|x| x[1]==a2fxxxxxxx[nY][5] .And. x[3]==''.And. x[4] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3] .And. If(lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2"),x[5] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][6],.T.)})
			If n4mxxxx<>0
				a2gxxxxxxx[n4mxxxx][2]+= n32xxxxx * a2fxxxxxxx[nY][4]
			Else
					If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
						Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],n32xxxxx*a2fxxxxxxx[nY][4],'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3],a2fxxxxxxx[nY][6]})
					Else
						Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],n32xxxxx*a2fxxxxxxx[nY][4],'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3]})
					Endif
			Endif
		Next
	EndIf
Endif

//Faz o rateio dos condominos
For nY	:=	1	To Len(a1exxxx)
	For nX:= 1 To Len(a2fxxxxxxx)
			If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
				AAdd(a2gxxxxxxx,{a1exxxx[nY][1],a1exxxx[nY][2]*a2fxxxxxxx[nX][4],a1exxxx[nY][3],a2fxxxxxxx[nX][2]+a2fxxxxxxx[nX][3],a2fxxxxxxx[nY][6]})
			Else
				AAdd(a2gxxxxxxx,{a1exxxx[nY][1],a1exxxx[nY][2]*a2fxxxxxxx[nX][4],a1exxxx[nY][3],a2fxxxxxxx[nX][2]+a2fxxxxxxx[nX][3]})
			Endif
	Next
Next

//Distribue os acumulados ja rateados no array de acumulados total
For nY := 1 TO Len(a2gxxxxxxx)
		If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
			n4mxxxx   := ASCAN(a3dxxxxxxx,{|x|  x[1]+x[3]+x[4]+x[5] == a2gxxxxxxx[nY][1]+a2gxxxxxxx[nY][3]+a2gxxxxxxx[nY][4]+a2gxxxxxxx[nY][5]})
		Else
			n4mxxxx   := ASCAN(a3dxxxxxxx,{|x|  x[1]+x[3]+x[4] == a2gxxxxxxx[nY][1]+a2gxxxxxxx[nY][3]+a2gxxxxxxx[nY][4]})
		EndIf
	If n4mxxxx<>0
		a3dxxxxxxx[n4mxxxx][2]	+= a2gxxxxxxx[nY][2]
	Else
		Aadd(a3dxxxxxxx,aClone(a2gxxxxxxx[nY]))
	Endif
Next

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³Fa085aVldPºAutor  ³Bruno Sobieski      º Data ³  10/17/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Valida a digitacao do valor por pagar                       º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FBxxxxxxxx()
Local n3fxxxxxx	:=	Ascan(a4axxxx,{|x| Alltrim(X[2])=="E2_VALOR"})
Local n3bxxxxxx	:=	Ascan(a4axxxx,{|x| Alltrim(X[2])=="E2_SALDO"})
Local n3cxxxxxx	:=	Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_JUROS"})
Local n3axxxxxx	:=	Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_MULTA"})
Local n3sxxxxxx :=	Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_DESCONT"})
Local n3txxxxxx :=	Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_PAGAR"})
Local n20xxx	:=Ascan(a1bxxxxx,{|x| Alltrim(x[2])=="NVLMDINF"})
Local nUxxxxxxx	:= Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_MOEDA"})
Local n3uxxxxxx	:= Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_PARCELA"})
Local nDxxxxxx	:= Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_TIPO"})
Local n4sxxxxx 	:= Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_PREFIXO"})
Local n6xxxxx 	:= Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_NUM"})
Local n3vxxxxxx := Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_EMISSAO"})
Local n3wxxxxxx := Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_FORNECE"})
Local n4txxxxx 	:= Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_LOJA"})
Local nUxxxxxxxxx := &(ReadVar())
Local nWxxxxxxxxx	:= 0
Local n3exxxxxxx	:= 	Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_VLBXPAR"})
Local lOxx	:=	.T.
Local c4uxxxxx := SuperGetMV("MV_1DUP",.F.,"")
Local n3jxxxx := 0
Local n4oxxxx := 0

lGxxxxx := IIf( Type("lGxxxxx")=="U", Iif(SE2->(FieldPos("E2_VLBXPAR")>0),.T.,.F.), lGxxxxx)
If n3bxxxxxx > 0 .or. n3exxxxxxx >0
	nWxxxxxxxxx := Iif(a1dxx[n][n3bxxxxxx]>0,a1dxx[n][n3bxxxxxx],0) + a1dxx[n][n3txxxxxx]
	If lGxxxxx
		nWxxxxxxxxx :=Iif(a1dxx[n][n3exxxxxxx] > 0,a1dxx[n][n3exxxxxxx],nWxxxxxxxxx)
	EndIf
	If cPaisLoc == "EQU"
		n3jxxxx := SomaAbat(a1dxx[n][n4sxxxxx],a1dxx[n][n6xxxxx],a1dxx[n][n3uxxxxxx],"P",a1dxx[n][nUxxxxxxx],a1dxx[n][n3vxxxxxx],a1dxx[n][n3wxxxxxx],a1dxx[n][n4txxxxx],,,a1dxx[n][nDxxxxxx])
		n4oxxxx := (nWxxxxxxxxx + a1dxx[n][n3axxxxxx]+ a1dxx[n][n3cxxxxxx]) - a1dxx[n][n3sxxxxxx]
		n4oxxxx := n4oxxxx - n3jxxxx
	Else
		n4oxxxx := (nWxxxxxxxxx + a1dxx[n][n3axxxxxx]+ a1dxx[n][n3cxxxxxx]) - a1dxx[n][n3sxxxxxx]
	EndIf
	If	nUxxxxxxxxx  > n4oxxxx
		MsgStop(OemToAnsi(STR0119)) //"El valor tipeado es MAYOR que el saldo"
		lOxx:=.F.
	ElseIf nUxxxxxxxxx < 0
		MsgStop(OemToAnsi(STR0120)) //"El valor debe ser MAYOR o IGUAL a 0"
		lOxx:=.F.
	elseif cPaisLoc=="EQU" .AND. Len(a1dxx)>1 .AND. nUxxxxxxxxx<nWxxxxxxxxx .AND. Alltrim(a1dxx[n][n3uxxxxxx]) == c4uxxxxx .And. Alltrim(a1dxx[n][nDxxxxxx]) == "NF" .AND. a1dxx[n][n3bxxxxxx] != 0
		MsgStop(OemToAnsi(STR0273)) //"La parcialidad contiene retenciones y debe ser saldada en su totalidad"
		lOxx:=.F.
	EndIf
Else
	MsgStop(OemToAnsi(STR0129)) //"Habilite el campo E2_SALDO via configurador"
	lOxx:=.F.
Endif

If lOxx
	a1dxx[n][n20xxx]:= Iif(a1dxx[n][n20xxx]>=0,Round(xMoeda(nUxxxxxxxxx,a1dxx[n][nUxxxxxxx],n1axxxxxx,,5,a19xxxxxx[a1dxx[n][nUxxxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)),0)
	If cPaisLoc == "PAR" .And. n3txxxxxx > 0
		a1dxx[n][n3txxxxxx] := nUxxxxxxxxx
	EndIf
EndIf

Return( lOxx )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³Fa085aTercºAutor  ³Microsiga           º Data ³  11/21/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Permite escolher os cheques de terceiros                    º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function FCxxxxxxxx()        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
Local l3yxxxxxx   := .F.
Local l4pxxxx	:=	.F.
Local c4vxxxxx	:=	Criavar("A2_COD")	,	cKxxx	:=	Criavar("A2_LOJA")
Local c4qxxxx 	:=	Criavar("EL_RECIBO",.F.)
Local l1hxx		:=	.T. , o1ixx
Local o4xx
Local a18xx		:=	{}
Local n14x		:=	0
Local o1jxx,l1kxx	:=	.F.
Local n21xxx	:=	0
Local a15x		:=	{}
LOCAL c3fxxxxxxx	:=	GetNextAlias()
Local a22xxx	:= {} //Arreglo para el PE FI85ATCH
Local b4rxxxx   := {|| }
Local b23xxx    := {|| }
Private a4wxxxxx	:=	{}
Private o5x			:= LoadBitMap(GetResources(), "BR_VERDE")
Private o6x			:= LoadBitMap(GetResources(), "BR_VERMELHO")
Private o5xx        := .T.

If Type("n13xxx")=="U"
	n13xxx	:=	0
EndIf
//+---------------------------------------------------------------------+
//¦ Criacao da Interface para pedir dados do cheque                     ¦
//+---------------------------------------------------------------------+
If ExistBlock("A85CHPDT")
   	a4wxxxxx	:=	ExecBlock("A85CHPDT",.F.,.F.)
Else
	Define MSDIALOG o4xx FROM 65,000 To 200,340  Title OemToAnsi(iiF(!(cPaisLoc $ "PTG|CHI"),STR0121,STR0177)) PIXEL //"Pago con Cheques de Terceros."
	@ 01,003 To 68,130 Label OemToAnsi(iiF(!(cPaisLoc $ "PTG|CHI"),STR0122,STR0178))	Of o4xx PIXEL //"Datos del cheque"
	@ 12,008 SAY OemToAnsi(STR0123) SIZE 30,10 Of o4xx PIXEL //"Cliente"
	@ 12,040 MSGET c4vxxxxx F3 "SA1" VALID ExistCpo("SA1",c4vxxxxx)   HASBUTTON			SIZE 50,10 Of o4xx PIXEL
	@ 12,090 MSGET cKxxx   				VALID ExistCpo("SA1",c4vxxxxx+cKxxx) 	SIZE 08,10 Of o4xx PIXEL

	@ 25,008 SAY OemToAnsi(STR0124) SIZE 30,10 Of o4xx PIXEL //"Recibo"
	@ 25,040 MSGET c4qxxxx  VALID (Empty(c4qxxxx) .Or. EXISTCPO("SEL",c4qxxxx)) SIZE 30,10 Of o4xx PIXEL
	If !(cPaisLoc $ "PTG|CHI")
		@ 40,008 CHECKBOX o1ixx	VAR l1hxx	Prompt OemToAnsi(STR0125)  SIZE 80,10 Of o4xx PIXEL //"Solo liberados por clientes"
		@ 53,008 CHECKBOX o1jxx	VAR l1kxx	Prompt OemToAnsi(STR0126)  SIZE 115,10 Of o4xx PIXEL //"Mostrar cheques depositados no acreditados"
	Endif
	DEFINE SBUTTON FROM 35,135 Type 1 Action (l4pxxxx:=.T.,o4xx:End()) Of o4xx PIXEL ENABLE
	DEFINE SBUTTON FROM 52,135 Type 2 Action o4xx:End() Of o4xx PIXEL ENABLE
	Activate Dialog o4xx CENTERED

	//Carregar o array com os cheques segundo as opcoes escolhidas.
	If l4pxxxx
		If Empty(c4qxxxx)
			If cPaisLoc $ "PTG|CHI"
				DbSelectArea("SE1")
				DbSetOrder(2)
				#IFNDEF TOP
					DbSeek(xFilial()+c4vxxxxx+cKxxx)
					While !EOF() .And. 	xFilial()+c4vxxxxx+cKxxx == E1_FILIAL+E1_CLIENTE+E1_LOJA
						If E1_SALDO > 0  .And. (E1_SITUACA $ " 0"  ) .And. E1_OK <> cTxxxxxx
							AAdd(a4wxxxxx,{E1_SITUACA,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_VALOR,E1_MOEDA,E1_EMISSAO,E1_VENCTO,E1_TIPO,SE1->(Recno())})
						Endif
						DbSelectArea("SE1")
						DbSkip()
					Enddo
				#ELSE
					//-- Query que apura a quantidade de processos trabalhistas e os valores das causas
					nTamSX31	:=	  TAMSX3('E1_SALDO')[1]
					nTamSX32	:=	  TAMSX3('E1_SALDO')[2]
					cNotIn		:= '%'+FormatIn(MVPROVIS+"/"+MVRECANT+"/"+MV_CRNEG+"/"+MVENVBCOR,"/")+"%"
					BeginSql alias c3fxxxxxxx
						COLUMN E1_EMISSAO AS DATE
						COLUMN E1_VENCTO AS DATE
						COLUMN E1_SALDO AS NUMERIC(nTamSX31,nTamSX32)
						SELECT E1_SITUACA,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_SALDO,E1_MOEDA,E1_EMISSAO,E1_VENCTO,R_E_C_N_O_ as RECSE1,E1_TIPO
						FROM %table:SE1% SE1
						WHERE E1_FILIAL=%xFilial:SE1%
							AND E1_CLIENTE= %exp:cCliente%
							AND E1_LOJA   = %exp:cLoja%
							AND E1_OK   <> %exp:cMarcaE1%
							AND E1_TIPO NOT IN %exp:cNotIn%
							AND E1_SITUACA IN ('0',' ')
							AND SE1.%notDel%
						ORDER BY %Order:SE1%
					EndSql
					DbSelectArea(c3fxxxxxxx)
					While !EOF()
						AAdd(a4wxxxxx,{E1_SITUACA,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_SALDO,E1_MOEDA,E1_EMISSAO,E1_VENCTO,E1_TIPO,RECSE1})
						DbSkip()
					Enddo
					dBcLOSEAREA()
					DbSelectArea("SE1")
				#ENDIF

			Else
				DbSelectArea("SE1")
				DbSetOrder(2)
				DbSeek(xFilial()+c4vxxxxx+cKxxx)
				While !EOF() .And. 	xFilial()+c4vxxxxx+cKxxx == E1_FILIAL+E1_CLIENTE+E1_LOJA
					If E1_SALDO > 0 .And. E1_TIPO	$IIF(Type('MVCHEQUES')=='C',MVCHEQUES,MVCHEQUE) .And. (E1_SITUACA $ " 0"  .Or. l1kxx) .And. E1_OK <> cTxxxxxx
						If l1hxx
							DbSelectArea("SEL")
							DbSetorder(2)
							DbSeek(xFilial()+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA))
							If Found() .And. EL_TERCEIR	<>	"2"
								DbSelectArea("SE1")
								AAdd(a4wxxxxx,{E1_SITUACA,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_SALDO,E1_MOEDA,E1_EMISSAO,E1_VENCTO,E1_TIPO,SE1->(Recno())})
							Endif
						Else
							AAdd(a4wxxxxx,{E1_SITUACA,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_SALDO,E1_MOEDA,E1_EMISSAO,E1_VENCTO,E1_TIPO,SE1->(Recno())})
						Endif
					Endif
					DbSelectArea("SE1")
					DbSkip()
				Enddo
			Endif
		Else
			DbSelectArea("SEL")
			DbSetOrder(1)
			DbSeek(xFilial()+c4qxxxx)
			While !EOF().And. xFilial()+c4qxxxx	==	SEL->(EL_FILIAL+EL_RECIBO)
				If EL_TIPO $ IIF(Type('MVCHEQUES')=='C',MVCHEQUES,MVCHEQUE).And. (!l1hxx .Or. EL_TERCEIR<>"2" )  .And. c4vxxxxx+cKxxx==EL_CLIENTE+EL_LOJA .And. !EL_CANCEL
					DbSelectArea("SE1")
					DbSetOrder(2)
					DbSeek(xFilial()+SEL->(EL_CLIENTE+EL_LOJA+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO))
					If Found() .And. E1_SALDO > 0 .And. (E1_SITUACA $ " 0"  .Or. l1kxx).And. E1_OK <> cTxxxxxx
						AAdd(a4wxxxxx,{E1_SITUACA,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_SALDO,E1_MOEDA,E1_EMISSAO,E1_VENCTO,E1_TIPO,SE1->(Recno())})
					Endif
				Endif
				DbSelectArea("SEL")
				DbSkip()
			Enddo
		Endif
	Endif
EndIf

If Len(a4wxxxxx) > 0
	If l1kxx
		aSort(a4wxxxxx,,,{|X,Y| x[1] < y[1]})
	Endif
	l4pxxxx	:=	.F.
	Aadd(a18xx," ")
	Aadd(a18xx,Alltrim(FWX3Titulo("E1_TIPO")))
	Aadd(a18xx,Alltrim(FWX3Titulo("E1_PREFIXO")))
	Aadd(a18xx,Alltrim(FWX3Titulo("E1_NUM")))
	Aadd(a18xx,Alltrim(FWX3Titulo("E1_PARCELA")))
	Aadd(a18xx,Alltrim(FWX3Titulo("E1_VALOR")))
	Aadd(a18xx,Alltrim(FWX3Titulo("E1_MOEDA")))
	Aadd(a18xx,Alltrim(FWX3Titulo("E1_EMISSAO")))
	Aadd(a18xx,Alltrim(FWX3Titulo("E1_VENCREA")))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para modificar a ordem de apresentacao  ³
	//³dos cheques                       				        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 IF ExistBlock("FI85ACH")
		a4wxxxxx:= ExecBlock("FI85ACH",.F.,.F.,a4wxxxxx)
	 Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para agregar columnas al grid de la pan-³
	//³talla "Elija cheque" - Pago con cheques a terceros.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	b23xxx  := { || {IIf(a4wxxxxx[o5xx:nAt][1]$" 0",o5x,o6x),a4wxxxxx[o5xx:nAt][9],a4wxxxxx[o5xx:nAt][2],a4wxxxxx[o5xx:nAt][3],a4wxxxxx[o5xx:nAt][4],TransForm(a4wxxxxx[o5xx:nAt][5],TM(a4wxxxxx[o5xx:nAt][5],18,MsDecimais(a4wxxxxx[o5xx:nAt][6])) ),a4wxxxxx[o5xx:nAt][6],DTOC(a4wxxxxx[o5xx:nAt][7]),DTOC(a4wxxxxx[o5xx:nAt][8])}}
 	If  ExistBlock('FI85ATCH')
		a22xxx	 := ExecBlock('FI85ATCH',.F.,.F.,{a18xx,a4wxxxxx,b4rxxxx})
		a18xx    := aClone(a22xxx[1])
		a4wxxxxx := aClone(a22xxx[2])
		b4rxxxx  := a22xxx[3]
		b23xxx   := b4rxxxx
	Endif

	//+---------------------------------------------------------------------+
	//¦ Criacao da Interface para escolher o Cheque                         ¦
	//+---------------------------------------------------------------------+
	Define MSDIALOG o4xx FROM 0,0 To 275,655 Title OemToAnsi(If(cPaisLoc=="PTG",STR0179,STR0112)) PIXEL //"Elija el cheque"
	@ 001,001 To 133,295 OF o4xx PIXEL
	DEFINE SBUTTON FROM 120,300 Type 1 Action ( If(FDxxxxxxxx(o5xx,a4wxxxxx),(n21xxx:=o5xx:nAt,o4xx:End()),Nil) ) ENABLE Of o4xx PIXEL
	o5xx := TWBrowse():New( 07,07,283,120,,a18xx,{5,18,50,15,63,18,35,35},o4xx,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	o5xx:SetArray(a4wxxxxx)
	o5xx:bLine:= b23xxx
	o5xx:bLDblClick	:=	{ ||  If(FDxxxxxxxx(o5xx,a4wxxxxx),(n21xxx:=o5xx:nAt,o4xx:End()),Nil) }

	Activate MSDIALOG o4xx CENTERED
	If n21xxx	>	0
		DbSelectArea("SE1")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se ja estava escolhido um cheque de terceiros nesta linha do acols³
		//³o a3bxxxxxxx vai conter o registro que estava lockeado,           ³
		//³Entao, se o escolhido agora for diferente daquele, deslockeio.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(a3bxxxxxxx) >= Len(a1dxx) .And. a3bxxxxxxx[n] > 0 .And. a3bxxxxxxx[n] <> a4wxxxxx[n21xxx][Len(a4wxxxxx[n21xxx])]
			MsGoTo(a3bxxxxxxx[n])
			Replace	E1_OK	With "  "
			MsRUnlock(a3bxxxxxxx[n])
			n13xxx:= n13xxx-SE1->E1_VALOR
		Else
			If n13xxx < SE1->E1_VALOR
				n13xxx:= SE1->E1_VALOR
			End if
		Endif
		MsGoTo(a4wxxxxx[n21xxx][Len(a4wxxxxx[n21xxx])] )
		a15x	:=	{SE1->E1_NUM,SE1->E1_SALDO,SE1->E1_MOEDA,SE1->E1_EMISSAO,SE1->E1_VENCREA,SE1->E1_TIPO,SE1->E1_PARCELA,SE1->(RECNO())}
	Endif
Endif

Return	a15x

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³Fa085aconfºAutor  ³Microsiga           º Data ³  11/21/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Confirma a marcacao de um cheque de terceiros               º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FDxxxxxxxx(o5xx,a4wxxxxx)
Local lOxx	:= .F.
Local nMxx	:= 0
Local nX  	:= 0
DbSelectArea("SE1")
MsGoto(a4wxxxxx[o5xx:nAt][Len(a4wxxxxx[o5xx:nAt])])
If SE1->E1_SITUACA $ " 0"
	nMxx	:=	Ascan(a3bxxxxxxx,SE1->(RECNO()))
	If nMxx	==	0 .Or. nMxx == n
		For nX	:=	0	To	2	STEP 0.25
			If MsRlock()
				Replace	E1_OK	With cTxxxxxx
				lOxx	:=	.T.
				nX		:=	2
			Endif
		Next
		If !lOxx
			MsgAlert(OemToAnsi(STR0113)) //"El cheque est  en uso y no puede ser marcado"
		Endif
	Else
		MsgAlert(OemToAnsi(STR0114+STRZERO(nMxx,2))) //"El cheque fue marcado en el item "
	Endif
Endif

Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³GravaPagosºAutor  ³Leonardo Gentile    º Data ³  04/01/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Fazer todo o tratamento de gravacao dos registros referente º±±
±±º          ³aos pagos (por default ou diferenciado)                     º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GExxxxxxxx( nJxxxx, cNxxxx, c1axxxxx, cOxxxx, c4sxxxx, c2mxxxxx, cKxxx, cLxxx,;
n18xxx, n24xxx, d4txxxx, d4uxxxx, c13xxxx, c15xxxx, n4vxxxx,c1oxxxxx,n1nxxxxx,a1gxxxx,lCxx,l1x,n4wxxxx,c4yxxxx,n21xxxxxx,n3zxxxxxx)
Local c4zxxxx
Local n40xxxxxx	:= 1
Local n1lxx
Local a10xx		:= {}
Local n3gxxxxxx	:= 0
Local l11xxxxx	:= FindFunction("FinProcITF")
Local c2hxxxxx	:= ""
Local c3gxxxxxxx:= ""
Local l1mxxxxx	:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/ )
Local c1txxxx	:= cFilAnt
Local c41xxxxxx	:= cFilAnt
Local c1sxxxxx	:= FunName()
Local c1mxxxx	:= xFilial("SE5")
Local c4yxxxxx	:= ""
Local n25xxx	:= 0
Local n2axxxxxx	:= 0
Local a4zxxxxx	:= {}
Local l50xxxx   := .F.
Local l26xxx    := .T.
Local n3hxxxxxxx := FWSX3Util():GetFieldStruct("EF_NUM")[3]

Private cExxx := Iif(SEK->(FieldPos("EK_DCONCEP"))>0,cExxx,"")

DEFAULT l1x=.F.
Default lCxx := .F.
DEFAULT n21xxxxxx := 0
DEFAULT c13xxxx := ""

cNxxxx   := If( cNxxxx	=nil, "", cNxxxx)
c1axxxxx := If( c1axxxxx=nil, "", c1axxxxx)
cOxxxx   := If( cOxxxx	=nil, "", cOxxxx)
c4sxxxx  := If( c4sxxxx	=nil, "", c4sxxxx)
c1oxxxxx := If( c1oxxxxx=nil, "", c1oxxxxx)
c4yxxxx  := If( c4yxxxx =nil, "", c4yxxxx)
If SE2->(RECNO()) >0
	c1txxxx := SE2->E2_FILIAL
	If l1x
		c41xxxxxx := cFilAnt
	Else
		c41xxxxxx := SE2->E2_FILORIG
	EndIf
	l50xxxx := IIf(cPaisLoc == 'PER', IIF(ALLTRIM(SE2->E2_TIPO) == 'TX', .T., .F.), .F.)
Endif

If !Empty(cNxxxx)
	SA6->(DbSetOrder(1))
	SA6->(DbSeek(xFilial()+cNxxxx+c1axxxxx+cOxxxx))
	n40xxxxxx	:=	Iif(SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA)
	n40xxxxxx	:=	Max(n40xxxxxx,1)
Endif

SA2->(DbSetOrder(1))
SA2->(DbSeek(xFilial()+c2mxxxxx+cKxxx))

If l10xxxxxx .and. nJxxxx==1
	nJxxxx++
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pegar a numero que vou usar para numerar os documentos gerados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nJxxxx == 2 .Or. nJxxxx == 3 .OR. (nJxxxx ==1 .AND. cPaisLoc $ "EQU|DOM|COS")) .And. (Empty(c4sxxxx) .Or.Substr(c4sxxxx,1,1)=='*')
	If ExistBlock("A085ANUM")
		c4sxxxx	:=	ExecBlock("A085ANUM",.F.,.F.,{nJxxxx,c2mxxxxx,cKxxx,d4uxxxx})
		If ExistBlock("A085PRECH")
			c3gxxxxxxx :=	SE2->(DbFilter())  // Salva o filtro para que possa ser consultado todo o SE2 no RDMAKE
	 		SE2->(dbClearFilter())
			c2hxxxxx :=	ExecBlock("A085PRECH",.F.,.F.,{c4sxxxx,c2mxxxxx,cKxxx,cNxxxx,c1axxxxx,cOxxxx})
			DbSelectArea("SE2")
			SET FILTER TO &c3gxxxxxxx  // Restaura o filtro original
		EndIF
	Else
		a10xx	:=GetArea()
		DbSelectArea("SA6")
		c15xxxx := IIf(valtype(c15xxxx) == "U", "",c15xxxx)
		c1txxx	:=	"A6_NUM"+Iif(nJxxxx==2,c13xxxx,c15xxxx)
		If SA6->(FieldPos(c1txxx)) > 0
			n1lxx	:=	Len(Alltrim(&c1txxx.))
			n1lxx	:=	If(n1lxx == 0,TamSX3("E2_NUM")[1],n1lxx)
			c4sxxxx	:=	SA6->&(c1txxx)
			DbSelectArea("SEF")
			SEF->(DbSetOrder(1)) //EF_FILIAL+EF_BANCO+EF_AGENCIA+EF_CONTA+EF_NUM
			While l26xxx
				If !(SEF->(MSSeek(xFilial("SEF")+cNxxxx+c1axxxxx+cOxxxx+Substr(c4sxxxx,1,n3hxxxxxxx))))
					l26xxx := .F.
				Else
					c4sxxxx := StrZero(Val(c4sxxxx)+1,n1lxx)
				Endif
			Enddo
			Reclock("SA6",.F.)
			SA6->&(c1txxx)	:= StrZero(Val(c4sxxxx)+1,n1lxx)
			MsUnLock()
		Else
			c4sxxxx	:=	c22xxxxx
		Endif
		RestArea(a10xx)
	Endif

	// VALIDACAO PARA VERIFICAR SE ESTE NUMERO DE CHEQUE JA ESTA CADASTRADO NO SE2, E CASO ESTEJA
	// AUMENTAR O NUMERO DA PARCELA PARA NAO GERAR DUPLICIDADE
	c13xxxx := IIf(valtype(c13xxxx) == "U", "",c13xxxx)
	If !(cPaisLoc $ "EQU|DOM|COS")
	    c1cx:= c4sxxxx + Space(TamSX3("E2_NUM")[1]-Len(c4sxxxx))
		a1hxxxxx:= SE2->(GetArea())
		c3gxxxxxxx :=	SE2->(DbFilter())  // Salva o filtro para que possa ser consultado todo o SE2 no RDMAKE
		SE2->(dbClearFilter())
		dbSelectArea("SE2")
		dbSetOrder(1)
		If SE2->(dbSeek(xFilial("SE2")+space(TamSX3("E2_PREFIXO")[1])+ c1cx + If(!Empty(c1oxxxxx),c1oxxxxx,space(TamSX3("E2_PARCELA")[1])) + c13xxxx + c2mxxxxx + cKxxx)) .And. SE2->E2_PORTADO <> SA6->A6_COD
			If Empty(c1oxxxxx)
				c1oxxxxx := GetMV("MV_1DUP")
			Else
				Soma1( c1oxxxxx,, .T. )
			Endif
		Endif
		DbSelectArea("SE2")
		SET FILTER TO &c3gxxxxxxx  // Restaura o filtro original
		RestArea(a1hxxxxx)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravar os debitos inmediatos (Transferencias, Cash, Cartao de debito, etc).³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If 	nJxxxx == 3 .And. n24xxx > 0
	c4yxxxxx  := IIF(cPaisLoc $ "ARG|PAR|MEX", c41xxxxxx, c1txxxx)
	n1txxxxx  := Round(xMoeda(n24xxx, n18xxx, n40xxxxxx, , 5, a19xxxxxx[n18xxx][2], a19xxxxxx[n40xxxxxx][2]), MsDecimais(n40xxxxxx))
	n2axxxxxx := Round(xMoeda(n24xxx, n18xxx, 1, , 5, a19xxxxxx[n18xxx][2]), 5)
	c52xxxxxx := " {"
	c52xxxxxx += " {'E5_FILIAL'		, '" + c1mxxxx + "'}"
	c52xxxxxx += ",{'E5_FILORIG'	, '" + c4yxxxxx + "'}"
	c52xxxxxx += ",{'E5_VALOR'		, "  + cValToChar(n1txxxxx) + "}"
	c52xxxxxx += ",{'E5_RECPAG'		, 'P' }"
	c52xxxxxx += ",{'E5_HISTOR'		, '" + STR0099 + c22xxxxx  + "'}" //"Ord. pago "
	c52xxxxxx += ",{'E5_DTDIGIT'	, SToD('" + DToS(dDataBase) + "')}"
	c52xxxxxx += ",{'E5_DATA'		, SToD('" + DToS(dDataBase) + "')}"
	c52xxxxxx += ",{'E5_NATUREZ'	, '" + c1txxxxxx + "'}"
	c52xxxxxx += ",{'E5_TIPODOC'	, 'VL' }"
	c52xxxxxx += ",{'E5_PREFIXO'	, '' }"
	c52xxxxxx += ",{'E5_NUMERO'		, '" + c4sxxxx + "'}"
	c52xxxxxx += ",{'E5_CLIFOR'		, '" + c2mxxxxx + "'}"
	c52xxxxxx += ",{'E5_LOJA'		, '" + cKxxx + "'}"
	c52xxxxxx += ",{'E5_BENEF'		, '" + cLxxx + "'}"
	c52xxxxxx += ",{'E5_MOTBX'		, 'NOR' }"
	c52xxxxxx += ",{'E5_PARCELA'	, '" + c1oxxxxx + "'}"
	c52xxxxxx += ",{'E5_VLMOED2'	, "  + cValToChar(n2axxxxxx) + "}"
	c52xxxxxx += ",{'E5_ORDREC'		, '" + c22xxxxx + "'}"
	c52xxxxxx += ",{'E5_TIPO'		, '" + c15xxxx + "'}"
	c52xxxxxx += ",{'E5_NUMLIQ'		, '" + c1pxxxx + "'}"
	c52xxxxxx += ",{'E5_BANCO'		, '" + cNxxxx + "'}"
	c52xxxxxx += ",{'E5_AGENCIA'	, '" + c1axxxxx + "'}"
	c52xxxxxx += ",{'E5_CONTA'		, '" + cOxxxx + "'}"
	c52xxxxxx += ",{'E5_NUMCHEQ'	, '" + IIf(cPaisLoc $ "EQU|DOM|COS", c4yxxxx, c4sxxxx) + "'}"
	c52xxxxxx += ",{'E5_MOEDA'		, '" + StrZero(n40xxxxxx,2) + "'}"
	c52xxxxxx += ",{'E5_VENCTO'		, SToD('" + DToS(dDataBase) + "')}"
	c52xxxxxx += ",{'E5_DTDISPO'	, SToD('" + DToS(d4uxxxx)   + "')}"
	c52xxxxxx += ",{'E5_LA'			, 'S' }"
	c52xxxxxx += ",{'E5_TXMOEDA'	, "  + cValToChar(a19xxxxxx[n40xxxxxx][2]) + "}"
	c52xxxxxx += ",{'E5_ORIGEM'		, '" + c1sxxxxx + "'}"
	c52xxxxxx += " }"

	a4zxxxxx := {}
	AAdd(a4zxxxxx, { 'FK5_FILIAL'	, c1mxxxx			})
	AAdd(a4zxxxxx, { 'FK5_DATA'		, dDataBase			})
	AAdd(a4zxxxxx, { 'FK5_VALOR'	, n1txxxxx			})
	AAdd(a4zxxxxx, { 'FK5_MOEDA'	, StrZero(n40xxxxxx,2) })
	AAdd(a4zxxxxx, { 'FK5_NATURE'	, c1txxxxxx			})
	AAdd(a4zxxxxx, { 'FK5_RECPAG'	, 'P'				})
	AAdd(a4zxxxxx, { 'FK5_TPDOC'	, 'VL'				})
	AAdd(a4zxxxxx, { 'FK5_FILORI'	, c4yxxxxx			})
	AAdd(a4zxxxxx, { 'FK5_ORIGEM'	, c1sxxxxx			})
	AAdd(a4zxxxxx, { 'FK5_BANCO'	, cNxxxx			})
	AAdd(a4zxxxxx, { 'FK5_AGENCI'	, c1axxxxx			})
	AAdd(a4zxxxxx, { 'FK5_CONTA'	, cOxxxx			})
	AAdd(a4zxxxxx, { 'FK5_NUMCH'	, IIf(cPaisLoc $ "EQU|DOM|COS", c4yxxxx, c4sxxxx) } )
	AAdd(a4zxxxxx, { 'FK5_HISTOR'	, STR0099+c22xxxxx	})
	AAdd(a4zxxxxx, { 'FK5_VLMOE2'	, n2axxxxxx			})
	AAdd(a4zxxxxx, { 'FK5_DTDISP'	, d4uxxxx			})
	AAdd(a4zxxxxx, { 'FK5_TXMOED'	, a19xxxxxx[n40xxxxxx][2] })
	AAdd(a4zxxxxx, { 'FK5_ORDREC'	, c22xxxxx			})

	nRecSE5 := FMxxxxxxx("FINM030", c52xxxxxx, , a4zxxxxx, )
	SE5->(DbGoTo( nRecSE5 ))

	AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALOR,"-")
	IF l1x
	   if l11xxxxx .And. FinProcITF( SE5->( RecNo() ),1 ) .and. lAxxxxxx(3,,SE5->E5_BANCO)
	      n1nxxxxx:=if(n1nxxxxx=0,SE5->E5_VALOR,n1nxxxxx)
	     else
	      n1nxxxxx:=0
	   endif
	  Else
	   if l11xxxxx .And. FinProcITF( SE5->( RecNo() ),1 ) .and. lAxxxxxx(3,,SE5->E5_BANCO)
	      n1nxxxxx=SE5->E5_VALOR
	   endif
	endif
	//verifico se o sistema esta parametrizado corretamente para efetuar lancamento do imposto ITF
	If l11xxxxx .AND. n1nxxxxx > 0 .AND. FinProcITF( SE5->( RecNo() ),1 ).AND. lAxxxxxx(3,,SE5->E5_BANCO)
		//faco o lancamento do imposto ITF na movimentacao bancaria e retorno os dados para contabilizacao
		FinProcITF( SE5->( RecNo() ), 3, n1nxxxxx , .F., a1gxxxx,  )
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravar os debitos mediatos (Cheques, Letras, Etc), e os cheques "avulsos".³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nJxxxx <> 4
   	If	( nJxxxx == 1 .Or. (nJxxxx	==	2	.And.	Trim(c13xxxx) == Trim(MVCHEQUE)) ) .And. n24xxx > 0
		If cPaisLoc $ "DOM"
			SEF->(DbGoTo(n4wxxxx))
			If SEF->(Recno()) == n4wxxxx
				RecLock("SEF",.F.)
				SEF->EF_VALOR   := Round(xMoeda(n24xxx,n18xxx,n40xxxxxx,,5,a19xxxxxx[n18xxx][2],a19xxxxxx[n40xxxxxx][2]),MsDecimais(n40xxxxxx))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava o numero do cheque somente se for pagamento diferenciado          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SEF->EF_BENEF	:= cLxxx
				SEF->EF_VENCTO	:= d4uxxxx
				SEF->EF_DATA	:= d4txxxx
				SEF->EF_HIST 	:= STR0099+c22xxxxx //"Ord. pago "
				SEF->EF_LIBER 	:= If(nJxxxx==1,GetMV("MV_LIBCHEQ"),"S")
				SEF->EF_FORNECE	:= c2mxxxxx
				SEF->EF_LOJA	:= cKxxx
				SEF->EF_LA     	:= "S"
				SEF->EF_SEQUENC	:= PadL("1",TamSX3("EF_SEQUENC")[1],"0")
				SEF->EF_PARCELA	:= c1oxxxxx
				SEF->EF_STATUS		:=	"02"
				If nJxxxx==1 .AND. !(cPaisLoc $ "EQU|DOM|COS")   // cheque pre-impresso
					SEF->EF_TITULO  := c22xxxxx
					SEF->EF_TIPO    :="ORP"
				ElseIf Trim(c13xxxx)==Trim(MVCHEQUE).And. Subs(c4sxxxx,1,1)=="*"
					SEF->EF_TITULO  := c22xxxxx
					SEF->EF_TIPO    :=Trim(MVCHEQUE)
				ElseIf Trim(c13xxxx)==Trim(MVCHEQUE)
					SEF->EF_TITULO  := c22xxxxx
					SEF->EF_TIPO    :=Trim(MVCHEQUE)
				Endif
				SEF->(MsUnlock())
				c4zxxxx := GetSx8Num("FRF","FRF_SEQ")
			    RecLock("FRF",.T.)
			    FRF->FRF_FILIAL		:= xFilial("FRF")
			    FRF->FRF_BANCO		:= SEF->EF_BANCO
			    FRF->FRF_AGENCIA	:= SEF->EF_AGENCIA
			    FRF->FRF_CONTA		:= SEF->EF_CONTA
			    FRF->FRF_NUM		:= SEF->EF_NUM
			    FRF->FRF_PREFIX		:= SEF->EF_PREFIXO
			    FRF->FRF_CART		:= "P"
			    FRF->FRF_DATPAG		:= dDataBase
			    FRF->FRF_MOTIVO		:= "99"
			    FRF->FRF_DESCRI		:= STR0227 //"CHEQUE VINCULADO A PAGAMENTO"
			    FRF->FRF_SEQ		:= c4zxxxx
			    FRF->(MsUnLock())
			    ConfirmSX8()
			Endif
		Else
			RecLock("SEF",.T.)
			SEF->EF_FILIAL 	:= xFilial("SEF")
			SEF->EF_VALOR   := Round(xMoeda(n24xxx,n18xxx,n40xxxxxx,,5,a19xxxxxx[n18xxx][2],a19xxxxxx[n40xxxxxx][2]),MsDecimais(n40xxxxxx))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava o numero do cheque somente se for pagamento diferenciado          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nJxxxx == 2 .And. Trim(c13xxxx) == Trim(MVCHEQUE)
				SEF->EF_NUM	:= c4sxxxx
			EndIf
			SEF->EF_BANCO	:= cNxxxx
			SEF->EF_AGENCIA	:= c1axxxxx
			SEF->EF_CONTA	:= cOxxxx
			SEF->EF_BENEF	:= cLxxx
			SEF->EF_VENCTO	:= d4uxxxx
			SEF->EF_DATA	:= d4txxxx
			SEF->EF_HIST 	:= STR0099+c22xxxxx //"Ord. pago "
			SEF->EF_CART 	:= "P"
			SEF->EF_LIBER 	:= If(nJxxxx==1,GetMV("MV_LIBCHEQ"),"S")
			SEF->EF_ORIGEM 	:= "F0xxxxxx"
			SEF->EF_FORNECE	:= c2mxxxxx
			SEF->EF_LOJA	:= cKxxx
			SEF->EF_LA     	:= "S"
			SEF->EF_SEQUENC	:= "01"
			If SEF->(FieldPos("EF_STATUS")) > 0 .And. l1bxxxxxx
				SEF->EF_STATUS		:=	"02"
			Endif
			SEF->EF_PARCELA	:= c1oxxxxx
			If nJxxxx==1  .AND. !(cPaisLoc $ "EQU|DOM|COS") // cheque pre-impresso
				SEF->EF_TITULO  := c22xxxxx
				SEF->EF_TIPO    :="ORP"
			ElseIf Trim(c13xxxx)==Trim(MVCHEQUE).And. Subs(c4sxxxx,1,1)=="*"
				SEF->EF_TITULO  := c22xxxxx
				SEF->EF_TIPO    :=Trim(MVCHEQUE)
			ElseIf Trim(c13xxxx)==Trim(MVCHEQUE)
				SEF->EF_TITULO  := c22xxxxx
				SEF->EF_TIPO    :=Trim(MVCHEQUE)
			Endif
			MsUnlock()
		Endif
	Endif

	If (nJxxxx ==2 .OR. (nJxxxx ==1 .AND. cPaisLoc $ "EQU|DOM|COS")) .And. n24xxx > 0 // debito mediato (CH)
		dbSelectArea("SE2")
		// GERAR SE2
		RecLock("SE2",.T.)
		SE2->E2_FILIAL	:= xFilial("SE2")
		SE2->E2_NUMLIQ	:= c1pxxxx
		If cPaisLoc $ "EQU|DOM|COS" .and. SEF->(Recno()) == n4wxxxx
			SE2->E2_NUMBCO		:=	c4yxxxx
			SE2->E2_PREFIXO	:=	SEF->EF_PREFIXO
		Endif
		SE2->E2_NUM   	:= c4sxxxx
		SE2->E2_TIPO 	:= c13xxxx
		SE2->E2_NATUREZ := c1txxxxxx
		SE2->E2_FORNECE	:= c2mxxxxx
		SE2->E2_LOJA  	:= cKxxx
		SE2->E2_NOMFOR 	:= cLxxx
		SE2->E2_EMISSAO	:= d4txxxx
		SE2->E2_EMIS1 	:= d4txxxx
		SE2->E2_VENCTO	:= d4uxxxx
		SE2->E2_VENCREA	:= DataValida(d4uxxxx,.T.)
		n3gxxxxxx:=  Round(xMoeda(n24xxx,n18xxx,n40xxxxxx,,5,a19xxxxxx[n18xxx][2],a19xxxxxx[n40xxxxxx][2]),MsDecimais(n40xxxxxx))
		SE2->E2_VALOR   := n3gxxxxxx
		SE2->E2_VENCORI	:= DataValida(d4uxxxx,.T.)
		SE2->E2_PARCELA :=c1oxxxxx
		If l1bxxxxxx
			SE2->E2_VALLIQ   := n3gxxxxxx
			SE2->E2_SALDO    := 0
			SE2->E2_BAIXA    := dDataBase
			SE2->E2_MOVIMEN  := dDataBase
			SE2->E2_BCOPAG   := cNxxxx
		Else
			SE2->E2_SALDO    := n3gxxxxxx
		Endif
		SE2->E2_VLCRUZ 	:= Round(xMoeda(n24xxx,n40xxxxxx,1,,5,a19xxxxxx[n18xxx][2]),MsDecimais(1))
		SE2->E2_MOEDA   := n40xxxxxx
		SE2->E2_SITUACA  := "0"
		SE2->E2_PORTADO  := cNxxxx
		SE2->E2_BCOCHQ   := cNxxxx
		SE2->E2_AGECHQ   := c1axxxxx
		SE2->E2_CTACHQ   := cOxxxx
		SE2->E2_ORDPAGO  := c22xxxxx
		SE2->E2_ORIGEM 	 := "F0xxxxxx"
		SE2->E2_LA       :=  "S"
		If cPaisLoc $ "PAR|BOL|URU|CHI"
			SE2->E2_FILORIG   := cFilAnt
		Else
			SE2->E2_FILORIG   := c41xxxxxx
		EndIf
		If SE2->(FieldPos("E2_CGC")) > 0
			SE2->E2_CGC		 := SA2->A2_CGC
		EndIf
		If FieldPos("E2_TXMOEDA")>0
			SE2->E2_TXMOEDA := a19xxxxxx[Max(n40xxxxxx,1)][2]//GRAVA A TAXA DA MOEDA DO PA
		EndIf
		If SE2->(FieldPos("E2_DATALIB")) > 0
			SE2->E2_DATALIB:= d4txxxx
		EndIf
		If !Empty(c2hxxxxx)
			SE2->E2_PREFIXO   	:= c2hxxxxx
		EndIf
		MsUnlock()
		FKCommit()
		If l1bxxxxxx .and. !(cPaisLoc $ "DOM")
			n1txxxxx  := Round(xMoeda(n24xxx,n18xxx,n40xxxxxx,,5,a19xxxxxx[n18xxx][2],a19xxxxxx[n40xxxxxx][2]),MsDecimais(n40xxxxxx))
			n2axxxxxx := IIf(l1x, Round(xMoeda(n24xxx,n18xxx,1,,5,a19xxxxxx[n18xxx][2]),5), n3zxxxxxx)
			cE5La     := IIf(l1mxxxxx .and. ( GetMv("MV_CTBAIXA") <> "B" ), 'S', ' ')
			c52xxxxxx := " {"
			c52xxxxxx += " {'E5_FILIAL'	, '" + c1mxxxx + "'}"
			c52xxxxxx += ",{'E5_VALOR'	, "  + cValToChar(n1txxxxx) + "}"
			c52xxxxxx += ",{'E5_RECPAG'	, 'P' }"
			c52xxxxxx += ",{'E5_HISTOR'	, '" + STR0140 + "'}" // "DEBITO CC"
			c52xxxxxx += ",{'E5_DTDIGIT', SToD('" + DToS(dDataBase) + "')}"
			c52xxxxxx += ",{'E5_DATA'	, SToD('" + DToS(dDataBase) + "')}"
			c52xxxxxx += ",{'E5_TIPODOC', 'VL' }"
			c52xxxxxx += ",{'E5_NUMERO'	, '" + c4sxxxx + "'}"
			c52xxxxxx += ",{'E5_PARCELA', '" + c1oxxxxx + "'}"
			c52xxxxxx += ",{'E5_CLIFOR'	, '" + c2mxxxxx + "'}"
			c52xxxxxx += ",{'E5_LOJA'	, '" + cKxxx + "'}"
			c52xxxxxx += ",{'E5_BENEF'	, '" + cLxxx + "'}"
			c52xxxxxx += ",{'E5_MOTBX'	, 'DEB' }"
			c52xxxxxx += ",{'E5_VLMOED2', "  + cValToChar(n2axxxxxx) + "}"
			c52xxxxxx += ",{'E5_SEQ'	, '" + PadL('1',TamSX3('E5_SEQ')[1],'0') + "'}"
			c52xxxxxx += ",{'E5_TIPO'	, '" + c13xxxx + "'}"
			c52xxxxxx += ",{'E5_BANCO'	, '" + cNxxxx + "'}"
			c52xxxxxx += ",{'E5_AGENCIA', '" + c1axxxxx + "'}"
			c52xxxxxx += ",{'E5_CONTA'	, '" + cOxxxx + "'}"
			c52xxxxxx += ",{'E5_MOEDA'	, '" + StrZero(n40xxxxxx,2) + "'}"
			c52xxxxxx += ",{'E5_DTDISPO', SToD('" + DToS(d4uxxxx) + "')}"
			c52xxxxxx += ",{'E5_NATUREZ', '" + c1txxxxxx + "'}"
			c52xxxxxx += ",{'E5_TXMOEDA', " + cValToChar(a19xxxxxx[n40xxxxxx][2]) + "}"
			c52xxxxxx += ",{'E5_PREFIXO', '" + IIf(!Empty(c2hxxxxx), c2hxxxxx, '') + "'}"
			c52xxxxxx += ",{'E5_ORDREC'		, '" + c22xxxxx + "' }"
			c52xxxxxx += ",{'E5_ORIGEM'	, '" + c1sxxxxx + "'}"
			c52xxxxxx += " }"

			a4zxxxxx := {}
			AAdd(a4zxxxxx, { 'FK5_FILIAL'	, c1mxxxx		})
			AAdd(a4zxxxxx, { 'FK5_DATA'		, dDataBase		})
			AAdd(a4zxxxxx, { 'FK5_VALOR'	, n1txxxxx		})
			AAdd(a4zxxxxx, { 'FK5_MOEDA'	, StrZero(n40xxxxxx,2) })
			AAdd(a4zxxxxx, { 'FK5_NATURE'	, c1txxxxxx		})
			AAdd(a4zxxxxx, { 'FK5_RECPAG'	, 'P'			})
			AAdd(a4zxxxxx, { 'FK5_TPDOC'	, 'VL'			})
			AAdd(a4zxxxxx, { 'FK5_ORIGEM'	, c1sxxxxx		})
			AAdd(a4zxxxxx, { 'FK5_BANCO'	, cNxxxx		})
			AAdd(a4zxxxxx, { 'FK5_AGENCI'	, c1axxxxx		})
			AAdd(a4zxxxxx, { 'FK5_CONTA'	, cOxxxx		})
			AAdd(a4zxxxxx, { 'FK5_HISTOR'	, STR0140		}) // "DEBITO CC"
			AAdd(a4zxxxxx, { 'FK5_VLMOE2'	, n2axxxxxx		})
			AAdd(a4zxxxxx, { 'FK5_DTDISP'	, d4uxxxx		})
			AAdd(a4zxxxxx, { 'FK5_ORDREC'	, c22xxxxx		})
			AAdd(a4zxxxxx, { 'FK5_TXMOED'	, a19xxxxxx[n40xxxxxx][2] })

			nRecSE5 := FMxxxxxxx("FINM030", c52xxxxxx, , a4zxxxxx, )
			SE5->(DbGoTo( nRecSE5 ))

			AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALOR,"-")

			//verifico se o sistema esta parametrizado corretamente para efetuar lancamento do imposto ITF
			IF  cPaisLoc == "COL" .and. l11xxxxx .AND. FinProcITF( SE5->( RecNo() ),1 )
					n1nxxxxx := SE5->E5_VALOR
			End IF
			If l11xxxxx .And. n1nxxxxx > 0 .AND. FinProcITF( SE5->( RecNo() ),1 ) .AND. lAxxxxxx(3,,SE5->E5_BANCO)
				//faco o lancamento do imposto ITF na movimentacao bancaria e retorno os dados para contabilizacao
				FinProcITF( SE5->( RecNo() ), 3, n1nxxxxx , .F., a1gxxxx  )
			EndIf
		Else
			Reclock("SA2",.F.)
			SA2->A2_SALDUP	:= SA2->A2_SALDUP  + Round(xMoeda(n3gxxxxxx,n40xxxxxx,1,,5,a19xxxxxx[n40xxxxxx][2]),MsDecimais(1))
			SA2->A2_SALDUPM	:= SA2->A2_SALDUPM + Round(xMoeda(n3gxxxxxx,n40xxxxxx,nGxxxxxx,,5,a19xxxxxx[n40xxxxxx][2],a19xxxxxx[nGxxxxxx][2]),MsDecimais(nGxxxxxx))
			MsUnlock()
		EndIf
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Baixar cheques de terceiros aplicados no pagamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If n4vxxxx # nil
		SE1->( MsGoto( n4vxxxx))
		If !SE1->(Eof())
			c52xxxxxx := " {"
			c52xxxxxx += " {'E5_FILIAL'		, '" + c1mxxxx + "'}"
			c52xxxxxx += ",{'E5_RECPAG'		, 'R' }"
			c52xxxxxx += ",{'E5_HISTOR'		, '" + STR0100 + c22xxxxx + "'}"//"Entregado OP"
			c52xxxxxx += ",{'E5_DTDIGIT'	, SToD('" + DToS(dDataBase) + "')}"
			c52xxxxxx += ",{'E5_DATA'		, SToD('" + DToS(d4txxxx) + "')}"
			c52xxxxxx += ",{'E5_NATUREZ'	, '" + SE1->E1_NATUREZ + "'}"
			c52xxxxxx += ",{'E5_TIPODOC'	, 'BA' }"
			c52xxxxxx += ",{'E5_PREFIXO'	, '" + SE1->E1_PREFIXO + "'}"
			c52xxxxxx += ",{'E5_NUMERO'		, '" + SE1->E1_NUM + "'}"
			c52xxxxxx += ",{'E5_PARCELA'	, '" + SE1->E1_PARCELA + "'}"
			c52xxxxxx += ",{'E5_CLIFOR'		, '" + SE1->E1_CLIENTE + "'}"
			c52xxxxxx += ",{'E5_LOJA'		, '" + SE1->E1_LOJA + "'}"
			c52xxxxxx += ",{'E5_BENEF'		, '" + c2mxxxxx+cKxxx + "'}"
			c52xxxxxx += ",{'E5_MOTBX'		, 'LIQ' }"
			c52xxxxxx += ",{'E5_VLMOED2'	, "  + cValToChar(SE1->E1_VALOR) + "}"
			c52xxxxxx += ",{'E5_SEQ'		, '" + PadL("1",TamSX3("E5_SEQ")[1],"0") + "'}"
			c52xxxxxx += ",{'E5_DOCUMEN'	, '" + c22xxxxx + "'}"
			c52xxxxxx += ",{'E5_ORDREC'		, '" + c22xxxxx + "'}"
			c52xxxxxx += ",{'E5_TIPO'		, '" + SE1->E1_TIPO + "'}"
			c52xxxxxx += ",{'E5_NUMLIQ'		, '" + c1pxxxx + "'}"
			c52xxxxxx += ",{'E5_MOEDA'		, '" + StrZero(SE1->E1_MOEDA,2) + "'}"
			c52xxxxxx += ",{'E5_VALOR'		, "  + cValToChar(SE1->E1_VLCRUZ) + "}"
			c52xxxxxx += ",{'E5_ORIGEM'		, '" + c1sxxxxx + "'}"
			c52xxxxxx += " }"

			a7pxxxxx := {}
			AAdd(a7pxxxxx, {'FK2_FILIAL'	, c1mxxxx			})
			AAdd(a7pxxxxx, {'FK2_DATA'		, d4txxxx			})
			AAdd(a7pxxxxx, {'FK2_VALOR'		, SE1->E1_VLCRUZ	})
			AAdd(a7pxxxxx, {'FK2_MOEDA'		, StrZero(SE1->E1_MOEDA,2)})
			AAdd(a7pxxxxx, {'FK2_NATURE'	, SE1->E1_NATUREZ	})
			AAdd(a7pxxxxx, {'FK2_RECPAG'	, 'R'				})
			AAdd(a7pxxxxx, {'FK2_TPDOC'		, 'BA'				})
			AAdd(a7pxxxxx, {'FK2_HISTOR'	, STR0100+c22xxxxx	}) //"Entregado OP"
			AAdd(a7pxxxxx, {'FK2_VLMOE2'	, SE1->E1_VALOR		})
			AAdd(a7pxxxxx, {'FK2_MOTBX'		, 'LIQ'				})
			AAdd(a7pxxxxx, {'FK2_ORDREC'	, c22xxxxx			})
			AAdd(a7pxxxxx, {"FK2_ORIGEM"	, c1sxxxxx			})
			AAdd(a7pxxxxx, {'FK2_SEQ'		, PadL("1",TamSX3("E5_SEQ")[1],"0")})
			AAdd(a7pxxxxx, {'FK2_DOC'		, c22xxxxx			})
			AAdd(a7pxxxxx, {'FK2_DTDIGI'	, dDataBase			})

			nRecSE5 := FMxxxxxxx("FINM020", c52xxxxxx, a7pxxxxx, , )
			SE5->(DbGoTo( nRecSE5 ))

			RecLock("SEK",.T.)
			SEK->EK_FILIAL   := xFilial("SEK")
			SEK->EK_TIPODOC  := "CT" //CHEQUE Tercero
			SEK->EK_PREFIXO  := SE1->E1_PREFIXO
			SEK->EK_NUM      := SE1->E1_NUM
			SEK->EK_PARCELA  := SE1->E1_PARCELA
			SEK->EK_TIPO     := SE1->E1_TIPO
			SEK->EK_VALOR    := SE1->E1_VALOR
			SEK->EK_SALDO    := SE1->E1_SALDO
			SEK->EK_MOEDA    := AllTrim( Str(SE1->E1_MOEDA))
			SEK->EK_BANCO    := SE1->E1_BCOCHQ
			SEK->EK_AGENCIA  := SE1->E1_AGECHQ
			SEK->EK_CONTA    := SE1->E1_CTACHQ
			SEK->EK_ENTRCLI  := SE1->E1_CLIENTE
			SEK->EK_LOJCLI   := SE1->E1_LOJA
			SEK->EK_EMISSAO  := d4txxxx
			SEK->EK_VENCTO   := d4uxxxx
			SEK->EK_VLMOED1  := Round(xMoeda( SE1->E1_VALOR,SE1->E1_MOEDA,1, dDataBase,5,a19xxxxxx[SE1->E1_MOEDA][2]),MsDecimais(1))
			SEK->EK_ORDPAGO  := c22xxxxx
			SEK->EK_DTDIGIT  := dDataBase
			SEK->EK_FORNECE  := c2mxxxxx
			SEK->EK_LOJA     := cKxxx
			SEK->EK_FORNEPG := c2mxxxxx
			SEK->EK_LOJAPG := cKxxx
			If SEK->(FieldPos("EK_PGCBU")) > 0
				SEK->EK_PGCBU := lCxx
			Endif
			If SEK->(FieldPos("EK_NATUREZ")) > 0
			   SEK->EK_NATUREZ := c1txxxxxx
			Endif
			If cPaisLoc == "MEX" .And. c1kxxxxxx <> "493"
				If SEK->(FieldPos("EK_DCONCEP")) > 0
				   SEK->EK_DCONCEP := AllTrim(cExxx)
				Endif
			EndIf
			FPxxxxxxxx()
			MsUnlock()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PcoDetLan("000313","03","F0xxxxxx")
		EndIf
	EndIf
EndIf

If nJxxxx <> 4
	//Nao pode ser gravado documento com valor ZERO...
	If n24xxx > 0
		RecLock("SEK",.T.)
		SEK->EK_FILIAL	:= xFilial("SEK")
		SEK->EK_TIPODOC	:= "CP"     //CHEQUE PROPRIO
		SEK->EK_NUM		:= If( nJxxxx > 1	 , c4sxxxx, c22xxxxx)
		If nJxxxx == 1 .AND. cPaisLoc $ "EQU|DOM|COS"
			SEK->EK_TIPO   	:= c13xxxx
		Else
			SEK->EK_TIPO   	:= If( nJxxxx	== 3 , c15xxxx,If( nJxxxx=2,c13xxxx,"CA")  )
		EndIf
		SEK->EK_FORNECE	:= c2mxxxxx
		SEK->EK_LOJA   	:= cKxxx
		SEK->EK_EMISSAO	:= d4txxxx
		SEK->EK_VENCTO 	:= d4uxxxx
		SEK->EK_VALOR  	:= Round(xMoeda(n24xxx,n18xxx,n40xxxxxx,,5,a19xxxxxx[n18xxx][2],a19xxxxxx[n40xxxxxx][2]),MsDecimais(n40xxxxxx))
		SEK->EK_VLMOED1	:= Round(xMoeda(n24xxx,n18xxx,1,,5,a19xxxxxx[n18xxx][2]),IIF(l50xxxx, 0, MsDecimais(1)))
		SEK->EK_MOEDA 	:= AllTrim( Str( n40xxxxxx))
		SEK->EK_BANCO 	:= cNxxxx
		SEK->EK_AGENCIA	:= c1axxxxx
		SEK->EK_CONTA 	:= cOxxxx
		SEK->EK_ORDPAGO	:= c22xxxxx
		SEK->EK_DTDIGIT	:= dDataBase
		SEK->EK_FORNEPG := c2mxxxxx
		SEK->EK_LOJAPG := cKxxx
		SEK->EK_PARCELA :=c1oxxxxx
		If SEK->(FieldPos("EK_PGCBU")) > 0
			SEK->EK_PGCBU := lCxx
		Endif
		If SEK->(FieldPos("EK_NATUREZ")) > 0
		   SEK->EK_NATUREZ := c1txxxxxx
		Endif
		If ExistBlock("A085PRECH")
			SEK->EK_PREFIXO :=c2hxxxxx
		EndIf
		If cPaisLoc == "MEX" .And. c1kxxxxxx <> "493"
			If SEK->(FieldPos("EK_DCONCEP")) > 0
			   SEK->EK_DCONCEP := AllTrim(cExxx)
			Endif
		EndIf
		FPxxxxxxxx()
		MsUnlock()
		If nJxxxx == 3 .AND. cPaisLoc $ "DOM|COS"
			F1dxxxxxxx(SFE->(FE_FILIAL+FE_FORNECE+FE_LOJA+FE_NFISCAL+FE_SERIE+FE_TIPO+FE_CONCEPT),c22xxxxx)
		EndIf
		IF (ExistBlock("F085GRA"))
	       ExecBlock("F085GRA",.f.,.f.)
	   Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoDetLan("000313","04","F0xxxxxx")
	EndIf
EndIf

If ExistBlock("A085APAG")
	ExecBLock("A085APAG",.F.,.F.)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³AtuaSaldosºAutor  ³Leonardo Gentile    º Data ³  06/01/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Atualizacao dos saldos dos regs. do SE2, SE1, SA1, SA2      º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function	AFxxxxxxxx(a1mxx, n42xxxxxx,c2mxxxxx,cKxxx,nZxxxxxx,n10xxxxx)
Local nGxxxxxx	:=	Val(GetMv("MV_MCUSTO"))
Local n1xx
Local aJxxxxxx
Local c51xxxx	:= ""
Local c27xxx   := ""
Local nX		:= 0
Local n31xxxx	:= 0

dbSelectArea("SE2")

aJxxxxxx := DbRLockList()
For nX	:=	1	TO Len( a1mxx[1] )

	If !Empty(a1mxx[1][nx][_R2GXX] ) .AND. a1mxx[1][nx][_P2JXX] <> 0
		MsGoto( a1mxx[1][nx][_R2GXX])
		n1xx := Ascan(aJxxxxxx,Recno())

		RecLock("SE2",.F.)
			n1lxxxx := ASCAN(a19xxxx,{|x|  x[1] == a1mxx[1][nX][1]+ a1mxx[1][nX][2] +a1mxx[1][nX][9] + a1mxx[1][nX][10] + a1mxx[1][nX][11] + a1mxx[1][nX][12] })
			If n1lxxxx>0
				nVxxxx:=a19xxxx[n1lxxxx][2][1]
				nUxxxx:=a19xxxx[n1lxxxx][3][1]
			Else
				nVxxxx:=a1mxx[1][nX][_J2IXX]
				nUxxxx:=a1mxx[1][nX][_M2KXX]
			Endif
			n31xxxx := Abs( a1mxx[1][nX][_P2JXX]+a1mxx[1][nX][_A3QXXX]+ a1mxx[1][nX][_D8PXXXX] - a1mxx[1][nX][_J2IXX] - a1mxx[1][nX][_M2KXX])
			If cPaisLoc	==	"EQU"
				E2_SALDO := E2_SALDO - Abs( a1mxx[1][nX][_P2JXX] - nVxxxx - nUxxxx)
			Else
				E2_SALDO := E2_SALDO - Abs( a1mxx[1][nX][_P2JXX]+a1mxx[1][nX][_A3QXXX] - nVxxxx - nUxxxx)
			Endif
			If E2_SALDO  < 0
				E2_SDACRES := E2_SDACRES - ABS(E2_SALDO)
				E2_SALDO  := 0
			Endif
		E2_OK := "  "
	    n10xxxxx-=1
	    If n10xxxxx==0
	       nZxxxxxx:=0
	    Endif
			If FieldPos("E2_VLBXPAR")>0 .and. E2_VLBXPAR >0  .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
			E2_VLBXPAR := E2_VLBXPAR - Abs( a1mxx[1][nX][_P2JXX]+a1mxx[1][nX][_A3QXXX]+ a1mxx[1][nX][_D8PXXXX] - a1mxx[1][nX][_J2IXX] - a1mxx[1][nX][_M2KXX])
			If E2_VLBXPAR == 0
				E2_PREOK := " "
			EndIf
		EndIf

		E2_MOVIMEN 	:= dDataBase
		E2_ORDPAGO 	:= c22xxxxx
		E2_DESCONT 	:= Abs( a1mxx[1][nX][_D8PXXXX])
		E2_MULTA	:= Abs( a1mxx[1][nX][_M2KXX])
		E2_JUROS	:= Abs( a1mxx[1][nX][_J2IXX])
		E2_VALLIQ   := Abs( a1mxx[1][nX][_P2JXX])
		E2_BAIXA	:= d2dxxxxxxx

		//Verifica se existe solicitacao de NCP e caso exista atualiza o campo CU_DTBAIXA...
		If cPaisLoc <> "BRA"
			A055AtuDtBx("1",SE2->E2_FORNECE,SE2->E2_LOJA,SE2->E2_NUM,SE2->E2_PREFIXO,SE2->E2_BAIXA)
		EndIf

		//+--------------------------------------------------------------+
		//¦ Baixar titulos de abatimento se for baixa total              ¦
		//+--------------------------------------------------------------+
			IF cPaisLoc $ "ARG|EQU|DOM|COS"
			F17xxxxxxx(c22xxxxx)
		EndIF
		IF SE2->E2_SALDO > 0 .And. SE2->E2_SALDO == a1mxx[1][nX][_A3QXXX].And.!(SE2->E2_TIPO$ MV_CPNEG)

			Reclock("SE2",.F.)
			E2_SALDO :=	0
			MsUnlock()
	        aJxxxxxx := DbRLockList()
		    c51xxxx  := xfilial("SE2")+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA
			c27xxx   := SE2->E2_FORNECE+SE2->E2_LOJA
		    dbSelectArea("SE2")
			DbSetOrder(1)
			DbClearFilter()
			dbSeek(c51xxxx)
			While !SE2->(EOF()) .And. c51xxxx  == SE2->E2_FILIAL+SE2->E2_PREFIXO+	SE2->E2_NUM+SE2->E2_PARCELA
				If SE2->E2_FORNECE+SE2->E2_LOJA == c27xxx .And. SE2->E2_TIPO $ MVABATIM
					n1xx := Ascan(aJxxxxxx,Recno())
					If n1xx==0
					   RecLock("SE2",.F.)
					Endif
					E2_SALDO    := 0
					E2_BAIXA    := dDataBase
					E2_MOVIMEN  := dDataBase
					SE2->(MsUnLock())
				EndIf
				dbSkip()
			Enddo
		Endif

		MsGoto( a1mxx[1][nx][_R2GXX])
		If E2_SALDO == 0
			E2_BAIXA := dDataBase
		EndIf
		MsUnlock(SE2->(Recno()))

			If (lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2"))
				DbSelectArea("SA2")
				If DbRLock(SA2->(Recno()))
					SA2->(DbSetOrder(1))
					If SA2->(DbSeek(SE2->E2_MSFIL + SE2->E2_FORNECE + SE2->E2_LOJA))
						Reclock("SA2",.F.)
						SA2->A2_SALDUP	:= SA2->A2_SALDUP  - Round(xMoeda(n31xxxx,n1axxxxxx,1,,5,a19xxxxxx[n1axxxxxx][2]),MsDecimais(1))
						SA2->A2_SALDUPM	:= SA2->A2_SALDUPM - Round(xMoeda(n31xxxx,n1axxxxxx,nGxxxxxx,,5,a19xxxxxx[n1axxxxxx][2],a19xxxxxx[nGxxxxxx][2]),MsDecimais(nGxxxxxx))
						SA2->(MsUnlock())
					Endif
				Endif
				DbSelectArea("SE2")
			Endif
	Endif
Next

If a1mxx[3] <> Nil .And. a1mxx[3][1] == 4
	For nX	:=	1	To  Len(a1mxx[3][3])
		If a1mxx[3][3][nX] > 0
			DbSelectArea("SE1")
			MsGoTo(a1mxx[3][3][nX])
			//+--------------------------------------------------------------+
			//¦ Gravar os campos E1_FORNECE e E1_LOJAFOR para criar um tipo  ¦
			//¦ de controle (rastro) para detectar de quem e o cheque...     ¦
			//+-Lucas, Argentina 11/2001 ------------------------------------+
			RecLock("SE1",.F.)
				E1_SALDO := 0
				E1_BAIXA := dDatabase
				E1_MOVIMEN := dDatabase
				E1_STATUS := "B"
				If SE1->(FieldPos("E1_FORNECE")) > 0
					E1_FORNECE	:= c2mxxxxx
				EndIf
				If SE1->(FieldPos("E1_LOJAFOR")) > 0
					E1_LOJAFOR := cKxxx
				EndIf
			MsUnlock(Recno())

			SA1->(DbSetOrder(1))
			SA1->(DbSeek(xFilial()+SE1->E1_CLIENTE+SE1->E1_LOJA))
			IF SA1->(FOUND())
				AtuSalDup("-",SE1->E1_VALOR,SE1->E1_MOEDA,SE1->E1_TIPO,a19xxxxxx[SE1->E1_MOEDA][2],SE1->E1_EMISSAO)
			EndIf
		EndIf
	Next nX
EndIf

If !(lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2"))
	DbSelectArea("SA2")
	If DbRLock(SA2->(Recno()))
		DbSetOrder(1)
		DbSeek(xFilial("SA2")+c2mxxxxx+cKxxx)
		If Found()
			Reclock("SA2",.F.)
			SA2->A2_SALDUP	:= SA2->A2_SALDUP  - Round(xMoeda(n42xxxxxx,n1axxxxxx,1,,5,a19xxxxxx[n1axxxxxx][2]),MsDecimais(1))
			SA2->A2_SALDUPM	:= SA2->A2_SALDUPM - Round(xMoeda(n42xxxxxx,n1axxxxxx,nGxxxxxx,,5,a19xxxxxx[n1axxxxxx][2],a19xxxxxx[nGxxxxxx][2]),MsDecimais(nGxxxxxx))
			MsUnlock()
		Endif
	Endif
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³A2xxxxxxxxxx ºAutor  ³Bruno Sobieski   ºFecha ³  01/09/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Funcao de marca Tudo definida aqui para usar a a7xxxxxxx    º±±
±±º          ³ e tratar os locks do SE2.                                  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A2xxxxxxxxxx(nZxxxxxx,n10xxxxx)
Local n28xxx	:=	REcno()
Local a10xx		:= GetArea()
Local c1txxxx	:= xFilial("SE2")

Default nZxxxxxx := 0

dbseek(c1txxxx)
If cPaisLoc$"PER|DOM|COS"
   DBGOTOP()
   if nZxxxxxx==0
      If l11xxxxx .And. FinProcITF( SE5->(RECNO()),1,,,,,SE2->E2_NATUREZ)
         MsgAlert(STR0210)//"Será selecionado apenas Titulos sem incidência de ITF.")
       Else
         MsgAlert(STR0209)//"Será selecionado apenas Titulos sem incidência de ITF.")
      Endif
     Else
      If nZxxxxxx==1
         nZxxxxxx:=22
         MsgAlert(STR0209)//"Será selecionado apenas Titulos sem incidência de ITF.")
       Else
         nZxxxxxx:=11
         MsgAlert(STR0210)//"Será selecionado apenas Titulos com incidência de ITF.")
      Endif
   Endif
Endif

While !EOF()
	//Pois o click na bMarkAll, chama tanto a markall como a makr
	If !cPaisLoc == "MEX" .Or. (cPaisLoc == "MEX" .And. lQxxxxxxxxx )
		If (SE2->E2_SALDO + SE2->E2_SDACRES >0 .And. SE2->E2_FILIAL = c1txxxx )
			a7xxxxxxx(.T.,@nZxxxxxx,@n10xxxxx)
		EndIf 
	elseif cPaisLoc == "MEX" .And. !lQxxxxxxxxx
		If (SE2->E2_SALDO + SE2->E2_SDACRES >0  )
			a7xxxxxxx(.T.,@nZxxxxxx,@n10xxxxx)
		EndIf 
	Endif 
	
	DbSkip()
Enddo


RestArea(a10xx)
Eval(b25xxxxxxx)
MsGoTo(n28xxx)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a7xxxxxxx ºAutor  ³Bruno Sobieski      ºFecha ³  01/09/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Funcao de marca da MarkBrowse, definida aqui para tratar os º±±
±±º          ³ locks do SE2 a efeitos ad concorrencia de processos.       º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a7xxxxxxx(l16x,nZxxxxxx,n10xxxxx)
Local lOxx	:=	.F.
Local nX	:=	0
Local lValid
Local a43xxxxxx
Local a44xxxxxx
Local a45xxxxxx
Local l52xxxx:=.T.
Local l53xxxx:=.T.
Local l54xxxx:=.T.
Local c50xxxxx:=""
Local c29xxx :=""
Local nDxx
Local l55xxxx:=.T.
Local c56xxxx := ' '
LOCAL a57xxxx := Getarea()
Local c58xxxx := ' '
LOCAL lBx := .F.
Local l1nxx :=.T.
Local l46xxxxxx  :=	.F.
Local c4uxxxxx  := SuperGetMV("MV_1DUP",.F.,"")
Default nZxxxxxx := 0
l16x	:=	Iif(l16x==Nil,.F.,l16x)

If cPaisLoc $ 'MEX|PER'
	//Valida Modalidad de operación
	If SE2->E2_TIPO  == PADR('PA',TamSx3("E2_TIPO")[1]) .AND. POSICIONE("SED",1,xFilial("SED")+SE2->E2_NATUREZ ,"ED_OPERADT") == '1'
		IF (!l16x, MSGALERT(STR0263, ""),) //"No es posible seleccionar registros de recepción anticipado que posean modalidad con operación de anticipo habilitada."
		Return
	endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O titulo que teve seu ajuste de saldo por dif. de cambio nao pode ser baixado em³
//³data anterior ao ajuste, porque senao o ajuste feito seria sobre o saldo errado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc $ "ARG|BOL|URU" .And. SE2->(FieldPos('E2_DTDIFCA'))>0
	If SE2->E2_DTDIFCA>= dDataBase
		If !l16x
			Help('',1,'BXDIFCAMB')
			Return
		Endif
	Endif
Endif

If cPaisLoc == "EQU" .AND. !Empty(SE2->E2_PARCELA)
	If AllTrim(SE2->E2_PARCELA) <> c4uxxxxx
		l46xxxxxx := P1sxxxxxxx(E2_NUM,E2_PREFIXO,E2_FORNECE,E2_LOJA,AllTrim(E2_PARCELA))
		If l46xxxxxx .AND. !l16x
			If !(IsMark("E2_OK",cUxxxxxx))
				MsgAlert(STR0271)//"Hay parcialidades anteriores que no han sido saldadas. Por favor seleccione en la secuencia correcta")
				Return
			Else
				MsgAlert(STR0272)//"Hay parcialidades posteriores marcadas. Por favor desmarque en la secuencia correcta")
				Return
			EndIf
		EndIf
	ElseIf AllTrim(SE2->E2_PARCELA) == c4uxxxxx .AND. (IsMark("E2_OK",cUxxxxxx))
		l46xxxxxx := P1sxxxxxxx(E2_NUM,E2_PREFIXO,E2_FORNECE,E2_LOJA,AllTrim(E2_PARCELA))
		If l46xxxxxx .AND. !l16x
			MsgAlert(STR0272)//"Hay parcialidades posteriores marcadas. Por favor Desmarque en la secuencia correcta")
			Return
		EndIf
	EndIf
EndIf

DbSelectArea("SE2")

//Nao usamos o lInvete pois tem problemas...
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso esteja ligado o controle de solicitacao de notas de credito e exista alguma ³
//³ pendencia para este titulo                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SCU->(DbSetOrder(2))
If cPaisloc <> "BRA" .And. SuperGetMv('MV_SOLNCP') .And. SE2->E2_TIPO == MVNOTAFIS;
		.And. SCU->(MsSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_NUM+SE2->E2_PREFIXO)).And. Empty(SCU->CU_NCRED)
	If !l16x
		HELP(" ",1,"SOLNCPAB")
	Endif
Else
	If IsMark("E2_OK",cUxxxxxx)
		RecLock("SE2",.F.)
		Replace E2_OK With "  "
        n10xxxxx-=1
        If n10xxxxx==0
           If nZxxxxxx=22
              nZxxxxxx:=2
             Elseif nZxxxxxx=11
              nZxxxxxx:=1
             Else
              nZxxxxxx:=0
           Endif
        Endif
		MsRUnLock(SE2->(RECNO()))
		nX := aScan(a1dxxxxxx,{|x| x[8] == RecNo()})
		aDel(a1dxxxxxx, nX)
		aSize(a1dxxxxxx, Len(a1dxxxxxx)-1)
	Else
		lValid := F3xxxxxx(l16x)
		If nZxxxxxx=11
		   nZxxxxxx:=1
		Endif
		If nZxxxxxx=22
		   nZxxxxxx:=2
		Endif
		If lValid
			For nX	:=	0	To 1 STEP 0.2
				If MsRLock()
				   IF CPAISLOC$"PER|DOM|COS"
				      if nZxxxxxx==0
				         l1nxx:=	.T.
				         If l11xxxxx .And. FinProcITF( SE5->(RECNO()),1,,,,,SE2->E2_NATUREZ )
				            nZxxxxxx:=1
				           Else
				            nZxxxxxx:=2
				         Endif
				        Else
				         If nZxxxxxx==1
  				            If l11xxxxx .And. FinProcITF( SE5->(RECNO()),1,,,,,SE2->E2_NATUREZ )
  				               l1nxx:=	.T.
  				              Else
  				               l1nxx:=	.F.
  				            Endif
  				          Else
  				            If l11xxxxx .And. FinProcITF( SE5->(RECNO()),1,,,,,SE2->E2_NATUREZ )
  				               l1nxx:=	.F.
  				              Else
  				               l1nxx:=	.T.
  				            Endif
				         Endif
				      Endif
				   Endif
				   If l1nxx
						RecLock("SE2",.F.)
				  		Replace E2_OK With cUxxxxxx
						nX	:=	1
						lOxx:=	.T.
						AAdd(a1dxxxxxx,{SE2->E2_FILIAL,SE2->E2_FORNECE,SE2->E2_LOJA,;
						SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,;
						SE2->E2_TIPO,RecNo()})
				      n10xxxxx+=1
				      If n10xxxxx==0
				         nZxxxxxx:=0
				      Endif
					 Else
					   IF CPAISLOC$"PER|DOM|COS"
					      If nZxxxxxx==1 .AND. !l16x
				            MsgAlert(STR0211)//"Selecione apenas Titulos com incidência de ITF.")
				         Endif
					      If nZxxxxxx==2 .AND. !l16x
				            MsgAlert(STR0212)//"Selecione apenas Titulos sem incidência de ITF.")
				         Endif
				   	 ENDIF
				       EXIT
				    Endif
				  Else
					Inkey(0.2)
				Endif
			Next
			If !lOxx .And. !l16x .AND. l1nxx
				MsgAlert(OemToAnsi(STR0130)) //"El titulo est  en uso y no puede ser marcado en este momento"
			Endif
		EndIf
	Endif
Endif

IF cPaisLoc == "PER"
	a57xxxx := Getarea()
	IF SE2->E2_TIPO $ MV_CPNEG
		DBSELECTAREA("SF2")
		SF2 -> (DBSETORDER(2)) //F2_FILIAL+F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE
		IF SF2->(DBSEEK(XFILIAL("SF2") + SE2->E2_FORNECE + SE2->E2_LOJA + SE2->E2_NUM + SE2->E2_PREFIXO))

   		   IF SF2 -> F2_VALIMP5 > 0 //VERIFICA SE HA DETRACAO PARA ESTA NOTA
       		 	DBSELECTAREA("SFB")
				SFB -> (DBSETORDER(1)) //FB_FILIAL+FB_CODIGO
				SFB -> (DBSEEK(XFILIAL("SFB")+"DIG"))
				c56xxxx := SFB->FB_NATUREZ
				c1txxx := SE2->&("E2_PARIMP"+Alltrim(SFB->FB_CPOLVRO))

				If Empty(Alltrim(c1txxx))
					c1txxx := SuperGetMV("MV_1DUP",.F.,"")
					If Empty(AllTrim(c1txxx))
						c1txxx := Space(TamSX3("E2_PARCELA")[1])
					EndIf
				EndIf
				c1txxx := PadR(c1txxx,Len(SE2->E2_PARCELA))
				a1gxxxxx := SA2 -> (GetArea())
				SA2 -> (dbSetOrder(1))
				SA2 -> (MsSeek(xFilial("SA2") + SE2->E2_FORNECE + SE2->E2_LOJA + SE2->E2_NUM + SE2->E2_PREFIXO))
				If Alltrim(SE2->E2_TIPO) == "NF" .AND. SA2->A2_RETENED <> "2"
					c58xxxx:= XFILIAL("SE2") + SE2->E2_PREFIXO + SE2->E2_NUM + c1txxx + PadR("TX", Len(SE2->E2_TIPO)) + SE2->E2_FORNECE + SE2->E2_LOJA
				EndIf
				SA2 -> (RestArea(a1gxxxxx))

				DBSELECTAREA("SE2")
				Set Filter to
				SE2 -> (DBGOTOP())
				SE2 -> (DBSETORDER(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
				IF SE2 -> (DBSEEK(c58xxxx))
           		 	IF SE2->E2_NATUREZ == c56xxxx .AND. SE2->E2_SALDO > 0
			    	 	MsgInfo(STR0197,STR0198)
			       		lBx := .T.
			    	Endif
            	ENDIF
	   	   ENDIF
    	ENDIF

    	Eval(b25xxxxxxx)
    	RestArea(a57xxxx)
    	IF lBx
    		RecLock("SE2",.F.)
    		Replace E2_OK With "  "
            n10xxxxx-=1

            nX := aScan(a1dxxxxxx,{|x| x[8] == RecNo()})
            aDel(a1dxxxxxx, nX)
            aSize(a1dxxxxxx, Len(a1dxxxxxx)-1)

            If n10xxxxx==0
               nZxxxxxx:=0
            Endif
		ENDIF
	ELSE
   		DBSELECTAREA("SF1")
		SF1 -> (DBSETORDER(1)) //F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
		IF SF1 -> (DBSEEK(XFILIAL("SF1") + SE2->E2_NUM + SE2->E2_PREFIXO + SE2->E2_FORNECE + SE2->E2_LOJA))

   		   IF SF1 -> F1_VALIMP5 > 0 //VERIFICA SE HA DETRACAO PARA ESTA NOTA
       		 	DBSELECTAREA("SFB")
				SFB -> (DBSETORDER(1)) //FB_FILIAL+FB_CODIGO
				SFB -> (DBSEEK(XFILIAL("SFB")+"DIG"))
				c56xxxx := SFB->FB_NATUREZ
				c1txxx := SE2->&("E2_PARIMP"+Alltrim(SFB->FB_CPOLVRO))

				If Empty(Alltrim(c1txxx))
					c1txxx := SuperGetMV("MV_1DUP",.F.,"")
					If Empty(AllTrim(c1txxx))
						c1txxx := Space(TamSX3("E2_PARCELA")[1])
					EndIf
				EndIf
				c1txxx := PadR(c1txxx, Len(SE2->E2_PARCELA))
				a1gxxxxx := SA2 -> (GetArea())
				SA2 -> (dbSetOrder(1)) //A2_FILIAL+A2_COD+A2_LOJA
				SA2 -> (MsSeek(xFilial("SA2") + SE2->E2_FORNECE + SE2->E2_LOJA + SE2->E2_NUM + SE2->E2_PREFIXO))
				If Alltrim(SE2->E2_TIPO) == "NF" .AND. SA2->A2_RETENED <> "2"
					c58xxxx:= XFILIAL("SE2") + SE2->E2_PREFIXO + SE2->E2_NUM + c1txxx + PadR("TX", Len(SE2->E2_TIPO)) + SE2->E2_FORNECE + SE2->E2_LOJA
				EndIf
				SA2 -> (RestArea(a1gxxxxx))

				DBSELECTAREA("SE2")
				Set Filter to
				SE2 -> (DBGOTOP())
				SE2 -> (DBSETORDER(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
				IF SE2 -> (DBSEEK(c58xxxx))
           		 	IF SE2->E2_NATUREZ == c56xxxx .AND. SE2->E2_SALDO > 0
			    	 	MsgInfo(STR0197,STR0198)
			       		lBx := .T.
			    	Endif
            	ENDIF
	   	   ENDIF
		ENDIF

    	Eval(b25xxxxxxx)
    	RestArea(a57xxxx)
    	IF lBx
    		RecLock("SE2",.F.)
    		Replace E2_OK With "  "
            n10xxxxx-=1

            nX := aScan(a1dxxxxxx,{|x| x[8] == RecNo()})
            aDel(a1dxxxxxx, nX)
            aSize(a1dxxxxxx, Len(a1dxxxxxx)-1)

            If n10xxxxx==0
               nZxxxxxx:=0
            Endif
		ENDIF
    ENDIF
ENDIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a085aCmpMoºAutor  ³Bruno Sobieski      ºFecha ³  01/10/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Funcao recursiva para aplicar os valores recebidos em moeda º±±
±±º          ³diferente a dos titulos, nestes mesmos titulos.             º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function aGxxxxxxxx(a1exxxxx)
Local nA,nP,n1oxx	:=	0

For nA	:= 1	To Len(a1exxxxx)
	If a1exxxxx[nA]	>	0
		For nP	:=	1	To Len(a1exxxxx)
			If a1exxxxx[nA]	>	0
				If a1exxxxx[nP]	<	0
					n1oxx	:=	Round(xMoeda(a1exxxxx[nP],nP,nA,,MsDecimais(nA)+1,a19xxxxxx[nP][2],a19xxxxxx[nA][2] ),MsDecimais(nA) )
					//NP e o valor n1oxx e sempre negativo
					If Abs(n1oxx) > a1exxxxx[nA]
						a1exxxxx[nP]	+=	Round(xMoeda(a1exxxxx[nA],nA,nP,,MsDecimais(nP)+1,a19xxxxxx[nA][2],a19xxxxxx[nP][2] ),MsDecimais(nP) )
						a1exxxxx[nA]	:=	0
					ElseIf Abs(n1oxx) <  a1exxxxx[nA]
						a1exxxxx[nA]	+=	n1oxx
						a1exxxxx[nP]	:=	0
					Else
						a1exxxxx[nA]	:=	0
						a1exxxxx[nP]	:=	0
					Endif
				Endif
			Else
				Exit
			Endif
		Next
	Endif
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a085aVldDeºAutor  ³Microsiga           ºFecha ³  01/12/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Valida a digitacao do % de desconto e do valor de desconto. º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function aHxxxxxxxx(nPxx,o4axxxxx,n49xxxxx,o4bxxxxx,n48xxxxx,n47xxxxx,n47xxxx,o46xxxx,a35xxxxxxx,b38xxxxxx,o41xxxxx,b49xxxx,n51xxxxx)
Local n3hxxxxxx	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_TIPO"})
Local n3ixxxxxx	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_MOEDA"})
Local n3jxxxxxx	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_PAGAR"})
Local n3mxxxxxx	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_JUROS"})
Local n3lxxxxxx	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_MULTA"})
Local n3kxxxxxx	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_SALDO"})
Local n47xxxxxx	:=	Ascan(a4axxxx,{ |x| Alltrim(x[2])=="NVLMDINF"})
Local n59xxxx	:=	0
Local n52xxxxx	:=	0
Local n5axxxx	:=	0
Local lOxx		:=.T.
Local nX		:= 0
Local nP        := 	0
Local n5bxxxx	:=	0
Local n3jxxxx   := 	0
Local aKxxxxxx,aLxxxxxx,aMxxxxxx
DEFAULT n51xxxxx	:=	0

If nPxx	==	2	// Valor
	l1cxx = .F.
	If n48xxxxx >= n47xxxxx
		lOxx	:=	.F.
		Help("",1,"No 100 %")
	ElseIF  n48xxxxx < 0 .AND. cPaisLoc  == "URU"
		lOxx	:=	.F.
		Help("",1,"INVDISC")
	Else
		If cPaisLoc == "ARG" .Or. cPaisLoc $ "URU|BOL"
			Eval(b38xxxxxx)
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ratear o Total do desconto nas Notas Fiscais³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		n49xxxxx:=	(n48xxxxx * 100 ) / n47xxxxx
		For nX:=1	To	Len(a1dxx)
			n5bxxxx	:=	(a1dxx[nX][n47xxxxxx]+a1dxx[nX][n3mxxxxxx]+a1dxx[nX][n3lxxxxxx])
			If cPaisLoc == "EQU"
				a1dxx[nX][1]  += a1dxx[nX][17]
			EndIf
			If !a1dxx[nX][Len(a1dxx[nX])]  .And. !(a1dxx[nX][n3hxxxxxx] $ MVPAGANT+"/"+MV_CPNEG)
				If cPaisLoc  == "URU"
					a35xxxxxxx[nX]	:=	Round(((a1dxx[nX][15]+a1dxx[nX][n3mxxxxxx]+a1dxx[nX][n3lxxxxxx])*n49xxxxx /100),n7xxx)
				Else
					a35xxxxxxx[nX]	:=	Round(((a1dxx[nX][2]+a1dxx[nX][n3mxxxxxx]+a1dxx[nX][n3lxxxxxx])*n49xxxxx /100),n7xxx)
				EndIf
			Endif
			If cPaisLoc == "EQU"
				n5bxxxx       := a1dxx[nX][1]  + a35xxxxxxx[nX]
				n3jxxxx       := a1dxx[nX][17]
			EndIf
			If cPaisLoc  == "URU"
				n5bxxxx				:=	(a1dxx[nX][1]+a1dxx[nX][n44xxxxx]+a1dxx[nX][n3mxxxxxx]+a1dxx[nX][n3lxxxxxx])
			EndIF
			a1dxx[nX][n44xxxxx]  := a35xxxxxxx[nX]
			a1dxx[nX][n3jxxxxxx] := n5bxxxx - a35xxxxxxx[nX]

			If cPaisLoc  == "URU"
				a1dxx[nX][n3kxxxxxx] := - (a1dxx[nX][n3jxxxxxx])
			Else
				a1dxx[nX][n3kxxxxxx] := (a1rxxx[nX] + a1dxx[nX][n3mxxxxxx] + a1dxx[nX][n3lxxxxxx]) - (a35xxxxxxx[nX]+ a1dxx[nX][n3jxxxxxx])
			EndIf
			If a1dxx[nX][n3jxxxxxx] < 0
				a1dxx[nX][n3kxxxxxx]+= a1dxx[nX][n3jxxxxxx]
	 			a1dxx[nX][n3jxxxxxx]:= 0
			Endif
			If cPaisLoc == "EQU"
				n5bxxxx       := a1dxx[nX][15]
				a1dxx[nX][1]  := n5bxxxx - a1dxx[nX][19] - n3jxxxx
				a1dxx[nX][2]  := n5bxxxx - a1dxx[nX][19] - n3jxxxx
			EndIf
		Next
		n47xxxx := 0
		Aeval(a1dxx,{|x,y|,Iif(a1dxx[y][n3hxxxxxx] $	MV_CPNEG+"/"+MVPAGANT,n47xxxx -= Round(xMoeda(a1dxx[y][n3jxxxxxx],a1dxx[y][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[y][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)),n47xxxx += Round(xMoeda(a1dxx[y][n3jxxxxxx],a1dxx[y][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[y][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)))})
		n47xxxx	+=	n51xxxxx

		o4axxxxx:Refresh()
		o46xxxx:Refresh()
		o4bxxxxx:Refresh()
		o41xxxxx:Refresh()
	Endif
Else
	l1cxx = .T.
	If n49xxxxx < 0 .AND. cPaisLoc  == "URU"
		lOxx	:=	.F.
			Help("",1,"INVDISC")
	Else
		n48xxxxx	:=	0
		If cPaisLoc == "ARG" .Or. cPaisLoc $ "URU|BOL"
			Eval(b38xxxxxx)
		Endif
		For nX:=1	To	Len(a1dxx)
			If !a1dxx[nX][Len(a1dxx[nX])]  .And. !(a1dxx[nX][n3hxxxxxx] $ MVPAGANT+"/"+MV_CPNEG) .And.  n49xxxxx <> 0
				If cPaisLoc == "EQU"
					a1dxx[nX][1]  := a1dxx[nX][15]-a1dxx[nX][n44xxxxx]-a1dxx[nX][n3mxxxxxx]-a1dxx[nX][n3lxxxxxx]
					a1dxx[nX][2]  := a1dxx[nX][1]
					n3jxxxx       := a1dxx[nX][17]
				EndIf
	 			If n44xxxxx > 0
	 				If cPaisLoc  == "URU"
	 					IF ( a1dxx[nX][1] == (- a1dxx[nX][n3mxxxxxx] ))
	 					n5bxxxx	:=	(a1dxx[nX][1]+a1dxx[nX][n44xxxxx]+a1dxx[nX][n3lxxxxxx])
	 					Else
	 					n5bxxxx	:=	(a1dxx[nX][1]+a1dxx[nX][n44xxxxx]+a1dxx[nX][n3mxxxxxx]+a1dxx[nX][n3lxxxxxx])
	 					EndIf
	 				else
						n5bxxxx	:=	(a1dxx[nX][1]+a1dxx[nX][n44xxxxx]+a1dxx[nX][n3mxxxxxx]+a1dxx[nX][n3lxxxxxx])
					EndIf
					a1dxx[nX][n44xxxxx]	:=	Round(n5bxxxx* n49xxxxx / 100,n7xxx)
					n48xxxxx 			+=	Round(xMoeda(a1dxx[nX][n44xxxxx],a1dxx[nX][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[nX][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2],n7xxx),MsDecimais(n1axxxxxx))
					a35xxxxxxx[nX]		:=	Round(a1dxx[nX][n44xxxxx],n7xxx)
				Else
					n48xxxxx 			+=	Round(xMoeda(n47xxxxx,a1dxx[nX][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[nX][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2],MsDecimais(n1axxxxxx)) * n49xxxxx / 100,n7xxx)
					a35xxxxxxx[nX]		:=	Round(a1dxx[nX][n3jxxxxxx]* n49xxxxx / 100,n7xxx)
				Endif
				a1dxx[nX][n44xxxxx]	:= Round(xMoeda(a1dxx[nX][n44xxxxx],a1dxx[nX][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[n1axxxxxx][2],a19xxxxxx[a1dxx[nX][n3ixxxxxx]][2]),MsDecimais(n1axxxxxx))
			Endif
			If n49xxxxx == 0
				a1dxx[nX][n44xxxxx]  := 0
				If cPaisLoc  == "URU"
					a1dxx[nX][n3kxxxxxx] :=	-(a1dxx[nX][H5CXXXXXX])  //  Balance
					a1dxx[nX][n3jxxxxxx] := (a1dxx[nX][H5CXXXXXX])
				Else
					a1dxx[nX][n3jxxxxxx] += a35xxxxxxx[nX]
				EndIf
			ElseIf cPaisLoc == "EQU"
				a1dxx[nX][n3jxxxxxx] 	:= a1dxx[nX][15] - n3jxxxx - a35xxxxxxx[nX]
				a1dxx[nX][2]  			:= a1dxx[nX][1]
			Else
				a1dxx[nX][n3jxxxxxx] := 	n5bxxxx - a35xxxxxxx[nX]
				If cPaisLoc  == "URU"
					a1dxx[nX][n3kxxxxxx] :=		-(a1dxx[nX][n3jxxxxxx])  //  Balance
				Else
					a1dxx[nX][n3kxxxxxx] -=		a1dxx[nX][n3jxxxxxx]
				EndIf
				If cPaisLoc == "COL"
					a1dxx[nX][2] := Round(xMoeda(a1dxx[nX][n3jxxxxxx],a1dxx[nX][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[nX][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
				EndIf
			EndIf

			If a1dxx[nX][n3jxxxxxx] < 0
				a1dxx[nX][n3kxxxxxx]+= a1dxx[nX][n3jxxxxxx]
		 		a1dxx[nX][n3jxxxxxx]:= 0
			EndIf
		Next
		n47xxxx := 0
		Aeval(a1dxx,{|x,y|,Iif(a1dxx[y][n3hxxxxxx] $	MV_CPNEG+"/"+MVPAGANT,n47xxxx -= Round(xMoeda(a1dxx[y][n3jxxxxxx],a1dxx[y][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[y][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)),n47xxxx += Round(xMoeda(a1dxx[y][n3jxxxxxx],a1dxx[y][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[y][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx)))})
		n47xxxx	+=	n51xxxxx
		If cPaisLoc  == "URU"
		o4axxxxx:Refresh()
		EndIf
		o46xxxx:Refresh()
		o4bxxxxx:Refresh()
		o41xxxxx:Refresh()
	EndIf
Endif

l48xxxx	:=	.F.
Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³A085APgAdiºAutor  ³Bruno Sobieski      ºFecha ³  01/16/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Pagamento adiantado.                                        º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AIxxxxxxxx(l5cxxxx,c4jxxxx,c5dxxxx,a1axxxx)
Local a1axx	:=	{}
Local oIxxxx
Local o4exxxx,o4xx
local O5exxxx
Local l37xxxxxx	:=	.F.
Local c10x	:=	""
Local o1jxxx,o3rxxxxx,o1kxxx
Local o1pxx
Local oCx
Local o11x
Local oUxx
Local o1nxxxxxx,oAxxx
Local o1oxxxxxx
Local o10xxxx
Local o1pxxxxxx,o2cxxxxxxx
Local oBxxx,oCxxx
Local o3yxxxxx
Local nX,nP
Local o17x	,	c18x	:=""
Local o9xx	,	cAxx	:=""
Local oTxx,nSxx	:=	0,a1exxxx
Local o1mxxx, n1nxxx:=0
Local o3bxxxx, n2cxxxx:=0
Local o3vxxxxx, n3wxxxxx:=0
Local n53xxxxx:=n69xxxxx:=n3uxxxx:=0
LOCAL n3hxxxx :=0
Local n1pxxx  := 0
Local a3xx		:=	{ { {}, {} , Nil} }
Local n1yxxxxxx	:=	1
Local nA		:= 0
Local c3xxx		:= "FIN85A"
Local a3ixxxxxxx:= If(Type("aRotina")=="A",aClone(aRotina),{})
Local a3jxxxxxxx:= If(Type("a4axxxx")=="A",aClone(a4axxxx),{})
Local a54xxxxx  := If(Type("a1dxx")=="A",aClone(a1dxx),{})
Local n19x      := If(Type("n")=="N",n,1)
Local n2dxxxxx  := 0 // valor base para caculo da retençao do igv
Local n2bxxxxx  := 0 // aliquota para calculo do valor do igv a ser retido
Local a3ixxxxx	 := If(cPaisLoc=="ARG",	{ 	{"NOTE"   ,{||   FGxxxxxxx(,@a3xx,@c18x,@o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@n1nxxx,o1mxxx,@n2cxxxx,o3bxxxx,@n3wxxxxx,o3vxxxxx)},OemToAnsi(STR0189)}},{}); //,OemToAnsi(STR0008)}} //'Alterar OP' } //"Modificar"
	   //	{'PRECO'    ,{|| a7xxxxxxxx(a3xx[o5xx:nAt][1],a3xx[o5xx:nAt][2],o5xx:nAt,@a3xx,o4xx),F8xxxxxxxx(@o2bxxxxxxx,@n28xxxxxxx,@aGxxxx,a3xx)   },OemToAnsi(STR0077)} } //"Pago diferenciado"
Local n5fxxxx      := 0
Local nI           := 0
Local lCxx		   := .F.
Local n5gxxxx	   := GetMV("MV_MINCBU",.F.,0)
Local l1dxxxxx	   := .F.
Local l17xxxxx     := (GetNewPar("MV_CERTRET","N") == "S")
Local n2zxxxx	   := 0
Local l4hxxxx := .F.
Local l3axxxxxxx := ExistBlock("F85NOINFO")
Local l55xxxxx   := .F.
Local a44xxxx	:= {}

Private l5hxxxx	   := .F.
Private d1rxxxxxx  := dDataBase
Private d2dxxxxxxx := dDataBase
Private n13xxx	   := 0, o1lxxx, o19xxxxx, o9xxx, oYxxxxx, o1ixxx
Private aGxxxx	   := {}
Private cNxxxx	   := Criavar("A6_COD"),c1axxxxx	:=	Criavar("A6_AGENCIA"),cOxxxx:=Criavar("A6_NUMCON")
Private cDxxx	   := Criavar("A2_EST")
Private c0x	       := Criavar("F4_CODIGO")
Private n11xxxx    := Criavar("FF_GRUPO")
Private cPxxxx     := Criavar("FF_ITEM")
Private cQxxxx     := Iif(SEK->(FieldPos("EK_NUMOPER"))>0,Criavar("EK_NUMOPER"),"")
Private n12xxxx    := Iif(SEK->(FieldPos("EK_TOTANT"))>0,Criavar("EK_TOTANT")  ,"")
Private a14xxxx	   := {}	,	a16xxxx:={}
Private nJxxxx	   := If(!(cPaisLoc $ "EQU|DOM|COS"),1,0),n3sxxxxx:=0, o3txxxxx
Private a3bxxxxxxx := {}
Private a4ixxxx	   := Array(MoedFin()+1)
Private c2mxxxxx   := SE2->E2_FORNECE
Private cKxxx      := SE2->E2_LOJA
Private c1txxxxxx:=Iif(SEK->(FieldPos("EK_NATUREZ"))>0,Criavar("EK_NATUREZ"),Criavar("ED_CODIGO"))
Private a1qxxxxxx  := {}
Private c13xxxx :=""
Private c15xxxx :=""
Private c2nxxxxx	:= Space(3)

If !CtbValiDt(,dDatabase,,,,{"FIN002"},)
	Return
EndIf

// usado para o calculo da retencao do IGV
IF cPaisLoc	==	"PER"
	If cAxxxxx == Nil
		cAxxxxx	:= GETMV("MV_AGENTE")
	Endif
ENDIF

DEFAULT a1axxxx	:= {}
DEFAULT c4jxxxx	:= ""
DEFAULT c5dxxxx	:= ""
DEFAULT l5cxxxx	:= .F.

If l3axxxxxxx
	l4hxxxx := ExecBlock("F85NOINFO",.F.,.F.)
EndIf

//ANGOLA - Inclusao de adiantamento para relacionar com pedido
//Variáveis Private declaradas no inicio do F0xxxxxx e necessárias para a
//chamada direta desta função.
//NAO TRASFORME EM LOCAL !!!!
If l5cxxxx
	a19xxxxxx	:= F11xxxxxxx()
	aRotina		:= MenuDef(@nZxxxxxx,@n10xxxxx)
	a1dxxxxxx	:= {}
	lBxxxx		:=	(GetNewPar("MV_RETPA","N") == "S")
	b25xxxxxxx	:= {||.T.}
	c2mxxxxx		:= c4jxxxx
	cKxxx			:= c5dxxxx
	l1bxxxxxx	:=	.F.
	c9xxxx   	:= c4jxxxx
	cIxxxxx  	:= c4jxxxx
	n7xxx			:=	MsDecimais(1)
	cYxxxxxx		:= SuperGetMV("MV_TPADTCD",.T.,Substr(MVPAGANT,1,3))

	//Posiciono SA2 para obter nome do fornecedor
	SA2->(dbSetOrder(1))
	SA2->(MsSeek(xFilial("SA2")+c2mxxxxx+cKxxx))
	c18x			:= SA2->A2_NREDUZ //SA2->A2_NOME

	//Carrega pergunte para obter variaveis de contabilizacao
	Pergunte(c3xxx,.F.)
	lOxxxxx		:= (mv_par07==1)
	l17xxxxxx	:= (mv_par08==1)
	l18xxxxxx	:= (mv_par09==1)
	cVxxxxxx		:= ""
	nPxxxxx		:= 1
	n23xxxxxxx	:= 0
	cWxxxxxx		:= ""
	l24xxxxxxx	:= .F.

	If l18xxxxxx
		l24xxxxxxx := VerPadrao("570")
	EndIf

	If nGxxxxxx == Nil
		nGxxxxxx	:=	Val(GetMv("MV_MCUSTO"))
	Endif

Endif

If lBxxxx == Nil
	lBxxxx := (GetNewPar("MV_RETPA","N") == "S")
EndIf

aFill(a4ixxxx,0)

// Verifica se pode ser incluido mov. com essa data
If !DtMovFin(ddatabase,,"2")
	Return  .F.
EndIf
n1axxxxxx	:=	1
//Forco para que seja inclusao
aRotina[4][4]	:=	3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carregar os tipos definidos no SES para a ordem de pago pelo campo        ³
//³ES_RCOPGER, que indica que tipo de movimento vai gerar o tipo (BANCARIO ou³
//³TITULO A PAGAR)                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
c10x  := GetSESTipos({|| ES_RCOPGER == "1"},"2")
While	!Empty(c10x)
	AAdd(a14xxxx,Substr(c10x,1,tamSx3("E2_TIPO")[1]))
	c10x	:=	Substr(c10x,tamSx3("E2_TIPO")[1]+2)
Enddo
If Len(a14xxxx) ==	0
	a14xxxx	:=	{MVCHEQUE}
Endif
If cPaisLoc<>"PER"
   c13xxxx	:=	a14xxxx[1]
Endif


c10x  := GetSESTipos({|| ES_RCOPGER == "2"},"2")
While	!Empty(c10x)
   AAdd(a16xxxx,Substr(c10x,1,tamSx3("E2_TIPO")[1]))
	c10x	:=	Substr(c10x,tamSx3("E2_TIPO")[1]+2)
Enddo
If Len(a16xxxx) ==	0
	nTamEK:=(tamSx3("EK_TIPO")[1] -2)
	If Ascan(a14xxxx,"TF"+Space(nTamEK)) = 0
	   AAdd(a16xxxx,"TF"+Space(nTamEK))
	EndIf
	If Ascan(a14xxxx,"EF"+Space(nTamEK)) = 0
	   AAdd(a16xxxx,"EF"+Space(nTamEK))
	EndIf
	If Len(a16xxxx) ==	0
	   AAdd(a16xxxx,"")
	EndIf
Endif
If cPaisLoc<>"PER"
   c15xxxx	:=	a16xxxx[1]
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializar o a4axxxx e o a1dxx.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Se o a4axxxx nao foi definido ainda, defino ele aqui SO UMA VEZ POR SESSAO. Bruno
If a4ixxxxx	==	Nil
	a4ixxxxx 	:=	{}
	cTipos		:=	""
	If ExistBlock("A085CPOS")
		a4ixxxxx	:=	ExecBlock("A085CPOS",.F.,.F.)
	Else

		//a44xxxx[x] -->  x = 1 Picture | x = 2 Tama�o | x = 3 Decimal | x = 4 Valid | x = 5 Usado | x = 6 Tipo | x = 7 Context | x = 8 F3 | x = 9 Arquivo | x = 10 Nivel | x = 11 cbox   	
		
		a44xxxx := L20xxxxxxx("EK_TIPODOC")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_TIPODOC")) ,"EK_TIPODOC"	,"9"		,a44xxxx[2]	,a44xxxx[3]	,'PERTENCE("123").And.a5xxxxxxx(Nil,Nil,.T.)' ,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_TIPO")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_TIPO"))	 ,"EK_TIPO"		,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'a5xxxxxxx(a14xxxx,a16xxxx,.T.)'	,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_NUM")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_NUM"))	 ,"EK_NUM"		,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	, ".T."								,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_VALOR") 
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_VALOR"))	 ,"EK_VALOR"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3] , ".T."								,a44xxxx[5],"N","SEK"})
		a44xxxx := L20xxxxxxx("EK_MOEDA")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_MOEDA"))	 ,"EK_MOEDA"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	, '.F.'								,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_EMISSAO")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_EMISSAO")) ,"EK_EMISSAO"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	, ".T."								,a44xxxx[5],"D","SEK"})
		a44xxxx := L20xxxxxxx("EK_VENCTO")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_VENCTO"))	 ,"EK_VENCTO"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'M->EK_VENCTO  >= a1dxx[N][6].And.a5xxxxxxx()' ,a44xxxx[5],"D","SEK"})
		a44xxxx := L20xxxxxxx("EK_BANCO") 
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_BANCO"))	 ,"EK_BANCO"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'a5xxxxxxx(Nil,Nil,.T.)'			,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_AGENCIA")
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_AGENCIA")) ,"EK_AGENCIA"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'a5xxxxxxx(Nil,Nil,.T.)'			,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_CONTA") 
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_CONTA"))	 ,"EK_CONTA"  	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'a5xxxxxxx(Nil,Nil,.T.)'			,a44xxxx[5],"C","SEK"})
		a44xxxx := L20xxxxxxx("EK_PARCELA")  
		Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_PARCELA")) ,"EK_PARCELA"	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'a5xxxxxxx()'						,a44xxxx[5],"C","SEK"})
		If Len(FWSX3Util():GetFieldStruct("EK_DEBITO")) > 0
			a44xxxx := L20xxxxxxx("EK_DEBITO") 
			Aadd(a4ixxxxx,{Alltrim(FWX3Titulo("EK_DEBITO"))  ,"EK_DEBITO" 	,a44xxxx[1]	,a44xxxx[2] ,a44xxxx[3]	,'a5xxxxxxx()'					,a44xxxx[5],"C","SEK"})
		EndIf
	EndIf
Endif
a4axxxx := aClone(a4ixxxxx)
a1dxx	:=	Array(1,Len(a4axxxx)+1)
For nA	:=	1	To	Len(a4axxxx)
	If Len(FWSX3Util():GetFieldStruct(a4axxxx[nA][2])) > 0
		a1dxx[1][nA] := CriaVar(a4axxxx[nA][2])
	EndIf
Next nA
a1dxx[1][Len(a1dxx[1])]	:=	.F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a gravacao dos lancamentos do SIGAPCO          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PcoIniLan("000313")
DEFINE FONT o11x  NAME "Arial" SIZE 09,11 BOLD

DEFINE MSDIALOG o4xx FROM 30,40  TO 440,633 TITLE OemToAnsi(STR0137) Of oMainWnd PIXEL  // "Pagos Anticipados"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Informar el proveedor para el que será hecho el pago y el valor a pagar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 33,004 To 65,290 Pixel Of  o4xx
If cPaisLoc $ "COS|ARG"
	@ 33,004 To 81,290 Pixel Of  o4xx
EndIf
@ 39,010 SAY  OemtoAnsi(STR0025) Size 50,07  PIXEL of o4xx  // Fornecedor
@ 37,060 MSGET c2mxxxxx	F3	"FOR"	SIZE 40,07 Valid  aJxxxxxxxx(1,c2mxxxxx,@c18x,o17x,,,,,,,cKxxx) .And. FVxxxxxxxx(1,c2mxxxxx,@c18x,o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@a3xx,cKxxx,c0x,cDxxx,o1mxxx,@n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,@n2cxxxx,o3vxxxxx,@n3wxxxxx,n53xxxxx,n69xxxxx,n2dxxxxx,n2bxxxxx,o3yxxxxx,n2dxxxxx) PIXEL of o4xx HASBUTTON When !l5cxxxx
@ 37,102 MSGET cKxxx Size 10,07 Valid (ExistCpo("SA2",c2mxxxxx+cKxxx) .And. F4xxxxxx(c2mxxxxx,cKxxx) .And. aJxxxxxxxx(1,c2mxxxxx,@c18x,o17x,,,,,,,cKxxx) .And. FVxxxxxxxx(1,c2mxxxxx,@c18x,o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@a3xx,cKxxx,c0x,cDxxx,o1mxxx,@n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,@n2cxxxx,o3vxxxxx,@n3wxxxxx,n53xxxxx,n69xxxxx,n2bxxxxx,o3yxxxxx,n2dxxxxx)) PIXEL of o4xx When !l5cxxxx
@ 37,130 SAY o17x Var c18x  Size 150,16 PIXEL of o4xx COLOR CLR_BLUE FONT o11x
@ 53,010 SAY  OemtoAnsi(STR0069) Size 50,07  PIXEL of o4xx  // Valor del Pago
@ 53,060 MSGET o1lxxx VAR n13xxx  	SIZE 69,07 Valid (n13xxx > 0 .And. aJxxxxxxxx(1,c2mxxxxx,@c18x,o17x,,,,,,,cKxxx) .and.FVxxxxxxxx(1,c2mxxxxx,@c18x,o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@a3xx,cKxxx,c0x,cDxxx,o1mxxx,@n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,@n2cxxxx,o3vxxxxx,@n3wxxxxx,n53xxxxx,n69xxxxx,n2bxxxxx,o3yxxxxx,n2dxxxxx) );
PICTURE PesqPict("SE2","E2_VALOR") PIXEL of o4xx  HASBUTTON

l55xxxxx:= Iif(cPaisLoc $ "PER|DOM|COS|ARG" ,.T.,.F.)
If ExistBlock("A085ALNA")
	l55xxxxx:=	ExecBlock("A085ALNA",.F.,.F.)
Endif

If l55xxxxx
	@ 53,169 SAY  OemToAnsi(STR0207) Size 50,07  PIXEL of o4xx  // Natureza
	@ 51,200 MSGET c1txxxxxx	F3	"SED"	SIZE 50,07 Valid  a15xxxxxxx(1,c1txxxxxx,@cAxx,o9xx,,,,,,,)  PIXEL of o4xx HASBUTTON When !l5cxxxx
EndIF

IF cPaisLoc	==	"PER" .And. lBxxxx
	DBSELECTAREA("SFF")
	DBSETORDER(9)
	DBSEEK(XFILIAL("SFF")+"IGR")
	n2bxxxxx:= SFF->FF_ALIQ
	@ 49,169 SAY OemToAnsi(STR0195) SIZE 35, 7 OF o4xx PIXEL   //"Aliq. IGV"
	@ 47,210 MSGET o3yxxxxx VAR n2bxxxxx WHEN .F. Picture "@E 999.99" Valid (Positivo(n2bxxxxx) .And. FVxxxxxxxx(1,c2mxxxxx,@c18x,o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@a3xx,cKxxx,c0x,cDxxx,o1mxxx,@n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,@n2cxxxx,o3vxxxxx,@n3wxxxxx,n53xxxxx,n69xxxxx,n2bxxxxx,o3yxxxxx,n2dxxxxx)) SIZE 15, 7 PIXEL OF o4xx
	@ 203,190 SAY OemToAnsi(STR0096) SIZE 30,08 PIXEL of o4xx   // Valor Neto
 	@ 203,215 SAY o3txxxxx VAR n3sxxxxx PICTURE PesqPict("SE2","E2_VALOR") SIZE 54,08 PIXEL of o4xx
EndIf

If (cPaisLoc	$	"ARG|ANG"	.And. lBxxxx) .Or. l5hxxxx
 	@ 187,190 SAY OemToAnsi(STR0096) SIZE 30,08 PIXEL of o4xx   // Valor Neto
 	@ 187,215 SAY o3txxxxx VAR n3sxxxxx PICTURE PesqPict("SE2","E2_VALOR") SIZE 54,08 PIXEL of o4xx
EndIf
If cPaisLoc	==	"ANG"	.And. lBxxxx
 	@ 33,140 SAY OemToAnsi(STR0193 ) SIZE 45, 7 OF o4xx PIXEL //"Base RIE"
 	@ 31,162 MSGET n53xxxxx    PICTURE PesqPict("SE2","E2_VALOR") Valid (Positivo(n53xxxxx) .And. FVxxxxxxxx(1,c2mxxxxx,@c18x,o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@a3xx,cKxxx,c0x,cDxxx,o1mxxx,@n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,@n2cxxxx,o3vxxxxx,@n3wxxxxx,n53xxxxx,n69xxxxx,n2dxxxxx,n2bxxxxx)) SIZE 60, 7 PIXEL OF o4xx // WHEN nJxxxx<>4
	@ 33,225 SAY OemToAnsi(STR0194 ) SIZE 45, 7 OF o4xx PIXEL   //"Aliq. RIE"
	@ 31,245 MSGET n69xxxxx Picture "@E 99.99" Valid (Positivo(n69xxxxx) .And. FVxxxxxxxx(1,c2mxxxxx,@c18x,o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@a3xx,cKxxx,c0x,cDxxx,o1mxxx,@n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,@n2cxxxx,o3vxxxxx,@n3wxxxxx,n53xxxxx,n69xxxxx,n2dxxxxx,n2bxxxxx)) SIZE 15, 7 PIXEL OF o4xx // WHEN nJxxxx<>4
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Informar o tipo de documento com que vamos pagar e o banco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 65,004 To 146,290 Pixel Of  o4xx LABEL OemToAnsi(STR0083) //"Pagar con"
If cPaisLoc $ "EQU|DOM"
	@ 71,006  RADIO oIxxxx VAR n2zxxxx 3D ;
	SIZE 120,10 ;
	ITEMS OemToAnsi(STR0085),OemToAnsi(STR0086); //"Debito diferido"###"Debito Inmediato"
	ON CHANGE { || o4exxxx:OBROWSE:LACTIVE	:=	(nJxxxx==4),o4exxxx:OBROWSE:NOPC:=3,o4exxxx:OBROWSE:LNOPAINT	:=	(nJxxxx<>4),o4exxxx:OBROWSE:Refresh() ,;
	A4xxxxxxx( If(n2zxxxx==1,Eval({||nJxxxx:=2,nJxxxx}),If(n2zxxxx==2,Eval({||nJxxxx:=3,nJxxxx}),nJxxxx)),@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@oRxx,,,@o1jxxx,@o3rxxxxx,@o1kxxx,@n13xxx,o1lxxx,nSxx,oTxx,n3sxxxxx,o3txxxxx,,,,o1mxxx,n1nxxx,o3bxxxx,n2cxxxx,o3vxxxxx,n3wxxxxx,o3yxxxxx,n2bxxxxx ) };
	OF o4xx Pixel
Else
	If l10xxxxxx
		If l4hxxxx
			@ 71,006  RADIO oIxxxx VAR nJxxxx 3D ;
			SIZE 120,10 ;
			ITEMS OemToAnsi(STR0085),OemToAnsi(STR0086); //"Cheque Pre-Impreso"###"Debito diferido"###"Debito Inmediato"###"Informar"
			ON CHANGE { || o4exxxx:OBROWSE:LACTIVE	:=	((nJxxxx==4 .Or. (nJxxxx == 3 .And. l10xxxxxx))),o4exxxx:OBROWSE:NOPC:=3,o4exxxx:OBROWSE:LNOPAINT	:=	((nJxxxx != 4 .Or. (nJxxxx != 3 .And. l10xxxxxx))),o4exxxx:OBROWSE:Refresh() ,;
			A4xxxxxxx(nJxxxx,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@oRxx,,,@o1jxxx,@o3rxxxxx,@o1kxxx,@n13xxx,o1lxxx,nSxx,oTxx,n3sxxxxx,o3txxxxx,,,,o1mxxx,n1nxxx,o3bxxxx,n2cxxxx,o3vxxxxx,n3wxxxxx,o3yxxxxx,n2bxxxxx,,.T.) };
			OF o4xx Pixel
		Else
			@ 71,006  RADIO oIxxxx VAR nJxxxx 3D ;
			SIZE 120,10 ;
			ITEMS OemToAnsi(STR0085),OemToAnsi(STR0086),OemToAnsi(STR0115) ; //"Cheque Pre-Impreso"###"Debito diferido"###"Debito Inmediato"###"Informar"
			ON CHANGE { || o4exxxx:OBROWSE:LACTIVE	:=	((nJxxxx==4 .Or. (nJxxxx == 3 .And. l10xxxxxx))),o4exxxx:OBROWSE:NOPC:=3,o4exxxx:OBROWSE:LNOPAINT	:=	((nJxxxx != 4 .Or. (nJxxxx != 3 .And. l10xxxxxx))),o4exxxx:OBROWSE:Refresh() ,;
			A4xxxxxxx(nJxxxx,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@oRxx,,,@o1jxxx,@o3rxxxxx,@o1kxxx,@n13xxx,o1lxxx,nSxx,oTxx,n3sxxxxx,o3txxxxx,,,,o1mxxx,n1nxxx,o3bxxxx,n2cxxxx,o3vxxxxx,n3wxxxxx,o3yxxxxx,n2bxxxxx,,.T.) };
			OF o4xx Pixel
		EndIf
	Else
		If l4hxxxx
			@ 71,006  RADIO oIxxxx VAR nJxxxx 3D ;
			SIZE 120,10 ;
			ITEMS OemToansi(STR0084), OemToAnsi(STR0085),OemToAnsi(STR0086); //"Cheque Pre-Impreso"###"Debito diferido"###"Debito Inmediato"###"Informar"
			ON CHANGE { || o4exxxx:OBROWSE:LACTIVE	:=	((nJxxxx==4 .Or. (nJxxxx == 3 .And. l10xxxxxx))),o4exxxx:OBROWSE:NOPC:=3,o4exxxx:OBROWSE:LNOPAINT	:=	((nJxxxx != 4 .Or. (nJxxxx != 3 .And. l10xxxxxx))),o4exxxx:OBROWSE:Refresh() ,;
			A4xxxxxxx(nJxxxx,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@oRxx,,,@o1jxxx,@o3rxxxxx,@o1kxxx,@n13xxx,o1lxxx,nSxx,oTxx,n3sxxxxx,o3txxxxx,,,,o1mxxx,n1nxxx,o3bxxxx,n2cxxxx,o3vxxxxx,n3wxxxxx,o3yxxxxx,n2bxxxxx ) };
			OF o4xx Pixel
		Else
			@ 71,006  RADIO oIxxxx VAR nJxxxx 3D ;
			SIZE 120,10 ;
			ITEMS OemToansi(STR0084), OemToAnsi(STR0085),OemToAnsi(STR0086),OemToAnsi(STR0115) ; //"Cheque Pre-Impreso"###"Debito diferido"###"Debito Inmediato"###"Informar"
			ON CHANGE { || o4exxxx:OBROWSE:LACTIVE	:=	((nJxxxx==4 .Or. (nJxxxx == 3 .And. l10xxxxxx))),o4exxxx:OBROWSE:NOPC:=3,o4exxxx:OBROWSE:LNOPAINT	:=	((nJxxxx != 4 .Or. (nJxxxx != 3 .And. l10xxxxxx))),o4exxxx:OBROWSE:Refresh() ,;
			A4xxxxxxx(nJxxxx,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@oRxx,,,@o1jxxx,@o3rxxxxx,@o1kxxx,@n13xxx,o1lxxx,nSxx,oTxx,n3sxxxxx,o3txxxxx,,,,o1mxxx,n1nxxx,o3bxxxx,n2cxxxx,o3vxxxxx,n3wxxxxx,o3yxxxxx,n2bxxxxx ) };
			OF o4xx Pixel
		EndIf
	EndIf
Endif
If lBxxxx
	If !(cPaisLoc $ "ARG|ANG|PER")
		oIxxxx:Disable(4)
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Digitar o banco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ 71,160 To 114,285 Pixel Of  o4xx LABEL OemToAnsi(STR0091) //"Banco"

@ 080,163 SAY OemToAnsi(STR0091) 		 SIZE 19, 7 OF o4xx PIXEL  //"Banco"
@ 080,205 SAY OemToAnsi(STR0092) 		 SIZE 25, 7 OF o4xx PIXEL  //"Agencia"
@ 080,240 SAY OemToAnsi(STR0093) 		 SIZE 20, 7 OF o4xx PIXEL //"Cuenta"

@ 088,163 MSGET o1jxxx   VAR cNxxxx		F3 "SA6" Picture "@S3"    Valid CarregaSa6(@cNxxxx,@c1axxxxx,@cOxxxx,.F.) 	.And. (ExistCpo("SA6",cNxxxx+c1axxxxx+cOxxxx ) .And. IF(lAxxxxxx(0,c15xxxx,cNxxxx,nJxxxx,n13xxx),.T.,.T.) .Or.Empty(cNxxxx  )).And. If(CCBLOCKED(cNxxxx,c1axxxxx,cOxxxx),.F.,.T.) .And.  FVxxxxxxxx(1,c2mxxxxx,@c18x,o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@a3xx,cKxxx,c0x,cDxxx,o1mxxx,@n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,@n2cxxxx,o3vxxxxx,@n3wxxxxx,n53xxxxx,n69xxxxx,n2dxxxxx,n2bxxxxx)	SIZE 10, 10 OF o4xx PIXEL WHEN IIf(l10xxxxxx,nJxxxx <> 3,nJxxxx <> 4) HASBUTTON
@ 088,205 MSGET o3rxxxxx VAR c1axxxxx	Picture "@S5"             Valid CarregaSa6(@cNxxxx,@c1axxxxx,@cOxxxx,.F.)	.And. (ExistCpo("SA6",cNxxxx+c1axxxxx+cOxxxx ).Or.Empty(c1axxxxx)) .And. If(CCBLOCKED(cNxxxx,c1axxxxx,cOxxxx),.F.,.T.)	SIZE 20, 10 OF o4xx PIXEL	WHEN IIf(l10xxxxxx,nJxxxx <> 3,nJxxxx <> 4)
@ 088,240 MSGET o1kxxx   VAR cOxxxx		Picture "@S10"            Valid CarregaSa6(@cNxxxx,@c1axxxxx,@cOxxxx,.F.)	.And. (ExistCpo("SA6",cNxxxx+c1axxxxx+cOxxxx ).Or.Empty(cOxxxx)) .And. If(CCBLOCKED(cNxxxx,c1axxxxx,cOxxxx),.F.,.T.)	SIZE 45, 10 OF o4xx PIXEL	WHEN IIf(l10xxxxxx,nJxxxx <> 3,nJxxxx <> 4)

@ 116,010 To 141,285 Pixel Of  o4xx LABEL OemToAnsi(STR0087) //"Datos del titulo de pago"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Escolher o vencimento do cheque pre-impresso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 126,015 SAY o1nxxxxxx Var OemToAnsi(STR0088) SIZE 50,10 OF	o4xx PIXEL //"Fecha para el debito "
@ 124,080 MSGET o2cxxxxxxx VAR d2dxxxxxxx Valid (d2dxxxxxxx >= dDataBase)	SIZE 44,09 OF	o4xx PIXEL HASBUTTON

@ 126,015 SAY oAxxx VAR OemToAnsi(STR0089) SIZE 20,10 OF o4xx PIXEL //"Tipo "

@ 124,030 COMBOBOX oBxxx VAR c13xxxx ITEMS a14xxxx Valid IF(lAxxxxxx(0,c15xxxx,cNxxxx,nJxxxx),.T.,.T.)  SIZE 50,50 OF o4xx PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Escolher o titulo de debito diferido³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 126,090 SAY o1oxxxxxx VAR OemToAnsi(STR0088) SIZE 50,10 OF	o4xx PIXEL //"Fecha para el debito "
@ 126,150 MSGET o1pxxxxxx VAR d1rxxxxxx Valid (d1rxxxxxx >= dDataBase)	SIZE 44,09 OF	o4xx PIXEL  HASBUTTON
@ 124,200 CHECKBOX o10xxxx Var l1bxxxxxx	PROMPT OemToAnsi(STR0090) SIZE 80,16 PIXEL When (d1rxxxxxx==dDataBase) Of o4xx //"¨ Debitar los titulos ahora ? "

//Box para escolher o titulo de debito Inmediato
@ 124,030 COMBOBOX oCxxx VAR c15xxxx ITEMS a16xxxx Valid IF(lAxxxxxx(0,c15xxxx,cNxxxx,nJxxxx,n13xxx),.T.,.T.)  SIZE 50,50  OF o4xx PIXEL When (nJxxxx==3 .Or. (nJxxxx == 2 .And. l10xxxxxx))
//Mensagen para digitar os titulos informados

@ 124,015 SAY oRxx Var OemToAnsi(STR0116) SIZE 265,16 COLOR CLR_BLUE FONT o11x Of o4xx PIXEL //"Escoja en la lista abajo los titulo que seran entregados para el pago."

o4exxxx	:= MsGetDados():New(151,04,188,290,3,"a6xxxxxxx(,.T.)","A3xxxxxxxx(2,nJxxxx,.T.,n3sxxxxx,,c1txxxxxx,@a1qxxxxxx)","EK_EMISSAO/EK_VENCTO",.T.,,,,500,"a5xxxxxxxx(.T.)",,,"aSxxxxxxxx(,.T.)",o4xx)
o4exxxx:cTudoOk  := "A3xxxxxxxx(2,nJxxxx,.T.,n3sxxxxx,,c1txxxxxx,@a1qxxxxxx) .AND. lAxxxxxx(0,c15xxxx,cNxxxx,nJxxxx,n13xxx)"
o4exxxx:cLinhaOk := "a6xxxxxxx(,.T.,n13xxx)"

A4xxxxxxx(nJxxxx,@oBxxx,@oCxxx,@o1pxxxxxx,@o2cxxxxxxx,@o10xxxx,@o1nxxxxxx,@o1oxxxxxx,@oAxxx,@oRxx,,,@o1jxxx,@o3rxxxxx,@o1kxxx,,,,,,,,,,,,,,,,,,,.T.)

ACTIVATE MSDIALOG o4xx ON INIT (o4exxxx:OBROWSE:LACTIVE	:= ((nJxxxx==4 .Or. (nJxxxx == 3 .And. l10xxxxxx))),o4exxxx:OBROWSE:LNOPAINT := ((nJxxxx != 4 .Or. (nJxxxx != 3 .And. l10xxxxxx))),o4exxxx:OBROWSE:Refresh(),EnchoiceBar(o4xx,{||(l37xxxxxx	:=	o4exxxx:TudoOk(),If(l37xxxxxx,o4xx:End(),l37xxxxxx	:=	.F.))},{||(l37xxxxxx	:=	.F.,o4xx:End() )},,a3ixxxxx)) CENTERED
//																																			  EnchoiceBar(o4xx,{|| If(a3xxxxxxx(@nPxx,a3xx),o4xx:End(),)},{ || (nPxx := 0,o4xx:End())},,a3ixxxxx))

If l37xxxxxx
	aGxxxx	:=	{{1,c2mxxxxx,cKxxx,c18x,0,0,0,0,0,0,0,0,0,0,0,0,0,0,.F.,0}}
	SA6->(DbSetOrder(1))
	SA6->(DbSeek(xFilial()+cNxxxx+c1axxxxx+cOxxxx))
	n1yxxxxxx	:=	Iif(SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,Max(SA6->A6_MOEDA,1))
	If cPaisLoc == "ANG"
		n3uxxxx	:= If(lBxxxx,n13xxx-n3sxxxxx,0)
	Endif
	If cPaisLoc == "PER" .AND. n3sxxxxx>0
		n3hxxxx	:= 0
		If lBxxxx
			If !Empty(a3xx[1,1,1,_R3VXXX])
				n3hxxxx := a3xx[1,1,1,_R3VXXX,1,6]
			Endif
		Endif
		/* retencao de IR */
		n1pxxx := 0
		If lBxxxx
			If !Empty(a3xx[1,1,1,_R2LXX])
				n1pxxx := a3xx[1,1,1,_R2LXX,1,6]
			Endif
		Endif
	Endif

	Do Case
		Case nJxxxx	==	1 .and. !l10xxxxxx
			a3xx[1][3]	:=	{nJxxxx,cNxxxx,c1axxxxx,cOxxxx,d2dxxxxxxx}
			n1axxxxxx	:=	n1yxxxxxx
			aGxxxx[1][H5CXXXXXX]	:=	n13xxx
		Case (nJxxxx	==	2  .and. !l10xxxxxx) .Or. (l10xxxxxx .And. nJxxxx == 1)
			a3xx[1][3]	:=	{nJxxxx,cNxxxx,c1axxxxx,cOxxxx,d1rxxxxxx,c13xxxx,(d1rxxxxxx<=dDataBase.And.l1bxxxxxx)}
			n1axxxxxx	:=	n1yxxxxxx
			aGxxxx[1][H5CXXXXXX]	:=	n13xxx
		Case (nJxxxx	==	3 .and. !l10xxxxxx) .Or. (l10xxxxxx .And. nJxxxx == 2)
			a3xx[1][3]	:=	{nJxxxx,cNxxxx,c1axxxxx,cOxxxx,c15xxxx}
			n1axxxxxx	:=	n1yxxxxxx
			aGxxxx[1][H5CXXXXXX]	:=	n13xxx
		Case nJxxxx	==	4 .Or. (l10xxxxxx .And. nJxxxx == 3)
			a3xx[1][3]	:=	{nJxxxx,aClone(a1dxx),aClone(a3bxxxxxxx)}
			aGxxxx[1][H5CXXXXXX]	:=	a4ixxxx[Len(a4ixxxx)]  + 	nSxx + n1nxxx + n2cxxxx + n3wxxxxx +n3hxxxx + n1pxxx
	EndCase
	aGxxxx[1][H2NXX]	:= Iif(cPaisLoc == "ARG",lCxx,.F.)
	aGxxxx[1][H8VXXXX ] :=	TransForm(aGxxxx[1][H5CXXXXXX],Tm(aGxxxx[1][H5CXXXXXX] ,18,n7xxx))
	aGxxxx[1][H8VXXXXX]	:=	nSxx +n1nxxx + n2cxxxx + n3wxxxxx+n3uxxxx+n3hxxxx
	aGxxxx[1][H8NXXXXX]	:=	TransForm(nSxx,Tm(nSxx,16,n7xxx))
	aGxxxx[1][H8SXXXXX]	:=	TransForm(n2cxxxx,Tm(n2cxxxx,16,n7xxx))
	aGxxxx[1][H8WXXXX ]	:=	TransForm(n1nxxx,Tm(n1nxxx,16,n7xxx))
	aGxxxx[1][H5AXXXXXX]:=	TransForm(n3wxxxxx,Tm(n3wxxxxx,16,n7xxx))
	aGxxxx[1][H8TXXXXX]	:=	TransForm(n3uxxxx,Tm(n3uxxxx,16,n7xxx))
	aGxxxx[1][H8UXXXXX]	:=	TransForm(n3hxxxx,Tm(n3hxxxx,16,n7xxx))
	aGxxxx[1][H8YXXXX]	:=	TransForm(n1pxxx,Tm(n1pxxx,16,n7xxx))
  	aGxxxx[1][H8VXXXX ]	:=	"0"
   	aGxxxx[1][H5CXXXXXX]+=	(nSxx + n1nxxx + n2cxxxx + n3wxxxxx+n3uxxxx+n3hxxxx+n1pxxx) * -1
	a8xxx:={}
	Processa({|| F1xxxxxxxx(a3xx,.T.,,l1dxxxxx,@nZxxxxxx,@n10xxxxx,@a1qxxxxxx) })

	IF cPaisLoc	==	"PER"

		IF MV_PAR12 == 1 .and. len(a8xxx) > 0
			For nI:=1 to Len(a8xxx)
	  			bBlock := &("{||"+Alltrim(mv_par13)+"(a8xxx[nI][1],a8xxx[nI][2],.T.)"+"}")
	  			Eval(bBLock)
            NEXT nI
		EndIf
	EndIf

ElseIf nJxxxx == 4
	DbSelectArea("SE1")
	For	nA:=1 To Len(a3bxxxxxxx)
		If a3bxxxxxxx[nA] > 0
			MsRUnlock(a3bxxxxxxx[nA])
		Endif
	Next
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a gravacao dos lancamentos do SIGAPCO ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PcoFinLan("000313")
aRotina:= aClone(a3ixxxxxxx)
a4axxxx:= aClone(a3jxxxxxxx)
a1dxx  := aClone(a54xxxxx)
n	   := n19x

Return( .F. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a085aVldPAºAutor  ³Bruno Sobieski      ºFecha ³  01/17/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Valida o fornecedor na digitacao do Paganmento adiantado   º±±
±±º          ³ e atualiza os objetos referidos .                          º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function aJxxxxxxxx(nPxx,c2mxxxxx,c18x,o17x,oTxx,nSxx,n13xxx,n3sxxxxx,o3txxxxx,a3xx,cKxxx,c0x,cDxxx,o1mxxx,n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,n2cxxxx,o3vxxxxx,n3wxxxxx)
Local lOxx		:= .F.
Local c48xxxxxx	:=""

Default n12xxxx:=0

If lBxxxx == Nil
	lBxxxx := (GetNewPar("MV_RETPA","N") == "S")
EndIf

If !Empty(cKxxx)
	c48xxxxxx	:= c2mxxxxx+cKxxx
Else
	c48xxxxxx	:=c2mxxxxx
EndIf

SA2->(DbSetOrder(1))
If nPxx	==	1	//validacao do fornecedor
	If SA2->(DbSeek(xFilial("SA2")+c48xxxxxx)) .AND. c2mxxxxx >= c9xxxx .And.c2mxxxxx <= cIxxxxx
		c18x:= SA2->A2_NREDUZ //SA2->A2_NOME
		o17x:SetText(c18x)
		o17x:Refresh()
		lOxx:= .T.
	Else
		Help(" ",1,"NOFORNEC")
		lOxx	:=	.F.
	Endif
Endif

Return lOxx

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ ShowPO   º Autor ³ Armando P. Waitemanº Data ³  16/01/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDescri‡„o ³ Funcao para a geracao de tela com a lista de todas as      º±±
±±º          ³ ordens de pagto geradas.                                   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function a8xxxxxxx(a1qxx,o6xx)
Local o4xx,o5xx
Local n3kxxxxxxx	:=	0
Local o11x
Local nX 			:= 0
Local a56xxxxx		:= {}
Local o5ixxxx
Local a4axxxx		:= {}
Local aSize			:= {}

DEFINE FONT o11x  NAME "Arial" SIZE 09,11 BOLD

For nX	:=	1	To	Len(a1qxx)
    n3kxxxxxxx	+=	a1qxx[nX][5]
Next

//DEFINE MsDialog  o4xx FROM  91,61 To 400,635  Title OemToAnsi(STR0132) PIXEL Of o6xx  //"Ordenes de pago generadas"
DEFINE MsDialog  o4xx FROM  91,61 To 400,635  Title OemToAnsi(STR0132) PIXEL Of o6xx: GetOwner()  //"Ordenes de pago generadas"
@ 03,05 To 130,280 PIXEL of o4xx
//"Nro OP","Proveedor","Sucursal","Nombre","Valor Pago"
If cPaisLoc == "ARG" .And. SEK->(FieldPos("EK_PGCBU")) > 0
	a4axxxx := {STR0134,STR0054,STR0055,STR0056,STR0135,STR0202,STR0254,"CPR"}
	aSize   := {35,35,18,90,60,30}
Else
	a4axxxx := {STR0134,STR0054,STR0055,STR0056,STR0135}
	aSize   := {45,35,18,90,60}
Endif

o5xx := TWBrowse():New( 07,07,270,120,,a4axxxx,aSize,o4xx,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
// Define o conteúdo do listbox
o5xx:SetArray(a1qxx)
// Define as colunas que serão impressas e a ordem (Fixo para cinco colunas)
o5xx:bLine:={ || {a1qxx[o5xx:nAt,1],a1qxx[o5xx:nAt,2],a1qxx[o5xx:nAt,3],a1qxx[o5xx:nAt,4],TransForm(a1qxx[o5xx:nAt,5],TM(a1qxx[o5xx:nAt,5],19,MsDecimais(n1axxxxxx))),Iif(a1qxx[o5xx:nAt,6],STR0047,STR0048)} }
@140,10 SAY OemToAnsi(STR0133) Size 60,10 PIXEL of o4xx FONT o11x  //"Total Pago : "
@140,75 SAY n3kxxxxxxx Picture	TM(n3kxxxxxxx,19,MsDecimais(n1axxxxxx)) Size 80,10 Of o4xx PIXEL FONT o11x

// PE para permitir ao usuario incluir objetos na tela.
If ExistBlock( "A085BTN" )
	a56xxxxx := ExecBlock( "A085BTN" )
	o5ixxxx := TButton():New( 135, a56xxxxx[1], a56xxxxx[2], o4xx, { || NIL }, 32, 10,,, .F., .T., .F.,, .F.,,, .F. )
	o5ixxxx:bAction := { || &( a56xxxxx[3] ) }
EndIf

Define SBUTTON FROM  135,250 Type 1 Of o4xx ENABLE Action o4xx:End()

Activate Dialog o4xx CENTERED

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³A0xxxxx   ºAutor  ³Bruno Sobieski      º Data ³  10/17/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Inclui um novo Item no array de notas para serem pagas      º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A0xxxxx(n24xxxxx,a3xx,l1rxx)
Local x,y
Local c5jxxxx  := " "
Local n1jxxxx  := 0
Local n57xxxxx := 0

lGxxxxx := IIf( Type("lGxxxxx")=="U", Iif(SE2->(FieldPos("E2_VLBXPAR")>0),.T.,.F.), lGxxxxx)
DEFAULT l1rxx	:=	.F.
//A estrutura do array eh a seguinte

// Cada elemento do a3xx e uma ordem de pagamento, e dentro desta
// matriz temos, por um lado (posi'cao 1) as retencoes de GANACIAS (argentina)
// e o outro elemento eh um array com os dados de cada nota

//    a3xx[1][1]    := Array com as notas da ordem de pagamento
//    a3xx[1][1][1]  := Array com os dados da nota 1
//    a3xx[1][1][2]  := Array com os dados da nota 1
//              [3]
//              [4]
//      ...
//    a3xx[1][2][1]   := Array com retencoes de ganancias para o primer conceito
//    a3xx[1][2][2]   := Array com retencoes de ganancias para o segundo conceito
//              [3]
//      ...
//    a3xx[1][3][1]   := Tipo (Cheque pre-impresso == 1,Debito mediato == 2,,Debito Inmediato == 3,Informado == 4
//    a3xx[1][3][2]   := Outras informacoes do pagamento
//              [3]  := Outras informacoes do pagamento
//              [4]  := Outras informacoes do pagamento
//	  ...
//    a3xx[1][4]     := Array com despesas

x  := n24xxxxx

If x > Len(a3xx)
	AAdd(a3xx,{ { Array(_E40XXX) }, {} , Nil, {} } )
	y  := 1
Else
	AAdd(a3xx[x][1],Array(_E40XXX))
	y  := Len(a3xx[x][1])
Endif
If !l1rxx
	a3xx[x][1][y][_F8LXXXX] := SE2->E2_FORNECE
	a3xx[x][1][y][_L23X   ] := SE2->E2_LOJA
	a3xx[x][1][y][_N25X   ] := SE2->E2_NOMFOR
	a3xx[x][1][y][_M2EXX  ] := SE2->E2_MOEDA
	a3xx[x][1][y][_E8MXXXX] := SE2->E2_EMISSAO
	a3xx[x][1][y][_V3OXXX ] := SE2->E2_VENCTO
	a3xx[x][1][y][_P8NXXXX] := SE2->E2_PREFIXO
	a3xx[x][1][y][_NFX    ] := SE2->E2_NUM
	a3xx[x][1][y][_P8OXXXX] := SE2->E2_PARCELA
	a3xx[x][1][y][_T24X   ] := SE2->E2_TIPO
	a3xx[x][1][y][_N8QXXXX] := SE2->E2_NATUREZ
	a3xx[x][1][y][_R2GXX  ] := SE2->(RECNO())
	a3xx[x][1][y][_R3PXXX ] := {}
	a3xx[x][1][y][_R2HXX  ] := {}
	a3xx[x][1][y][_V2DXX  ] := SE2->E2_VALOR + SE2->E2_ACRESC - SE2->E2_DECRESC
	a3xx[x][1][y][_F8UXXXX ] := SE2->E2_FILORIG
	If cPaisLoc == "MEX"
   		a3xx[x][1][y][_F3ZXXX] := SE2->E2_FILIAL
	EndIf
	//Considero para moeda da orden de pago:
	// 1 - Moeda da taxa modificada/digitada quando for diferente da cotação do dia (significa que foi modificada)
	// 2 - Taxa da inclusão do título (E2_TXMOEDA)
	// 3 - Taxa do dia (SM2)
	If a19xxxxxx[SE2->E2_MOEDA][2] <> Round(RecMoeda(dDataBase,SE2->E2_MOEDA),TamSX3("M2_MOEDA"+ALLTRIM(STR(SE2->E2_MOEDA)))[2])
		n57xxxxx := a19xxxxxx[SE2->E2_MOEDA][2]
	ElseIf SE2->E2_TXMOEDA <> 0
		n57xxxxx := SE2->E2_TXMOEDA
	Else
		n57xxxxx := Round(RecMoeda(dDataBase, SE2->E2_MOEDA),TamSX3("M2_MOEDA"+ALLTRIM(STR(SE2->E2_MOEDA)))[2])
	EndIf

	If cPaisLoc $ "DOM|COS"
		c5jxxxx     := F1cxxxxxxx(SE2->E2_NATUREZ)
		n1jxxxx 	:= F19xxxxxxx()
		If n1jxxxx  > 0 .And. c5jxxxx == "2" .And. Empty(SE2->E2_BAIXA)  .And. SE2->E2_VALLIQ == 0  .And. !SE2->E2_TIPO	$ 	"CH |PA "
			RecLock("SE2",.F.)
			Replace SE2->E2_VALOR With SE2->E2_VALOR 	+ n1jxxxx
			Replace SE2->E2_SALDO With  SE2->E2_SALDO 	+ n1jxxxx
			Replace SE2->E2_VLCRUZ With  SE2->E2_VLCRUZ	+ n1jxxxx
			MsUnlock()
			F1bxxxxxxx(xFilial("SE2")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM)
		EndIf
		/* Geração das Retenções de Impostos - Republica Dominicana */
		/* Function fa050CalcRet(cCarteira, cFatoGerador)           */
		/* 1-Contas a Pagar ou 3-Ambos e Fato Gerador 2-Baixa       */
		If 	!SE2->E2_TIPO	$ 	"CH |PA "
			fa050CalcRet("'1|3'", "2", SE2->E2_NATUREZA, SE2->E2_VALOR, SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_FORNECE)
		EndIf
	EndIf
	//Retenções do Equador ocorrem na Origem
	If	cPaisLoc $ "DOM|COS|EQU|PER" //.Or. (cPaisLoc == "DOM" .And. SE2->E2_TIPO == MVPAGANT)
		a3xx[x][1][y][_A3QXXX ] := 0
	Else
		a3xx[x][1][y][_A3QXXX ] := SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,,SE2->E2_FORNECE)
	EndIf
	If cPaisLoc=="PER" .And.  SE2->(FieldPos("E2_SERORI")) >0
		a3xx[x][1][y][_S3YXXX ] := SE2->E2_SERORI
	EndIf
	If lGxxxxx .and. SE2->E2_VLBXPAR >0   .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
		a3xx[x][1][y][_P2JXX  ] := SE2->E2_VLBXPAR - a3xx[x][1][y][_A3QXXX ] + SE2->E2_SDACRES
	Else
		a3xx[x][1][y][_P2JXX  ] := SE2->E2_SALDO - a3xx[x][1][y][_A3QXXX ] + SE2->E2_SDACRES
	EndIf
	If lGxxxxx .and. SE2->E2_VLBXPAR >0     .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
		If cPaisLoc == "PER"
			a3xx[x][1][y][_S3NXXX ] := Round(xMoeda(SE2->E2_VLBXPAR - a3xx[x][1][y][_A3QXXX ],SE2->E2_MOEDA,1,,5,n57xxxxx),MsDecimais(1))
		Else
			a3xx[x][1][y][_S3NXXX ] := Round(xMoeda(SE2->E2_VLBXPAR - a3xx[x][1][y][_A3QXXX ],SE2->E2_MOEDA,1,,5,a19xxxxxx[SE2->E2_MOEDA][2]),MsDecimais(1))
			IF cPaisLoc=="PAR"
				a1mxxxxxx[y]:=	 xMoeda(SE2->E2_VLBXPAR - a3xx[x][1][y][_A3QXXX ],SE2->E2_MOEDA,1,,5,a19xxxxxx[SE2->E2_MOEDA][2])
			ENDIF
		EndIf
	Else
		If cPaisLoc == "PER"
			a3xx[x][1][y][_S3NXXX ] := Round(xMoeda(SE2->E2_SALDO - a3xx[x][1][y][_A3QXXX ],SE2->E2_MOEDA,1,,5,n57xxxxx),MsDecimais(1))
		Else
	   		a3xx[x][1][y][_S3NXXX ] := Round(xMoeda(SE2->E2_SALDO + SE2->E2_SDACRES - a3xx[x][1][y][_A3QXXX ],SE2->E2_MOEDA,1,,5,a19xxxxxx[SE2->E2_MOEDA][2]),MsDecimais(1))
			IF cPaisLoc=="PAR"
				a1mxxxxxx[y]:=	 xMoeda(SE2->E2_SALDO + SE2->E2_SDACRES - a3xx[x][1][y][_A3QXXX ],SE2->E2_MOEDA,1,,5,a19xxxxxx[SE2->E2_MOEDA][2])
			ENDIF
		EndIf
	EndIf

	If lGxxxxx .and. SE2->E2_VLBXPAR >0  .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
		a3xx[x][1][y][_S2FXX  ] :=  SE2->E2_VLBXPAR
	Else
		a3xx[x][1][y][_S2FXX  ] := SE2->E2_SALDO
	EndIf
	If Empty(SE2->E2_BAIXA)
        If cPaisLoc == "COL"
			a3xx[x][1][y][_D8PXXXX] := SE2->E2_DECRESC
        Else
			a3xx[x][1][y][_D8PXXXX] := SE2->E2_DESCONT
        EndIf
		a3xx[x][1][y][_M2KXX  ] := SE2->E2_MULTA
		a3xx[x][1][y][_J2IXX  ] := SE2->E2_JUROS
	Else
		a3xx[x][1][y][_D8PXXXX] := 0
		a3xx[x][1][y][_M2KXX  ] := 0
		a3xx[x][1][y][_J2IXX  ] := 0
	EndIf
	a3xx[x][1][y][_R8RXXXX ] := {}
	a3xx[x][1][y][_R8SXXXX ] := {}
	a3xx[x][1][y][_R3RXXX  ] := {}
	a3xx[x][1][y][_R2LXX ] := {}
	a3xx[x][1][y][_R3SXXX  ] := {}
	a3xx[x][1][y][_R3TXXX  ] := {}
	a3xx[x][1][y][_R3UXXX ] := {}	//ANGOLA
	a3xx[x][1][y][_R3VXXX ] := {}	//PERU
	a3xx[x][1][y][_R2LXX ] := {}	//PERU
	If cPaisLoc == "PER"
   		a3xx[x][1][y][_T8TXXXX] := n57xxxxx
	EndIf
Else
	a3xx[x][1][y][_F8LXXXX] := ""//SE2->E2_FORNECE
	a3xx[x][1][y][_L23X   ] := ""//SE2->E2_LOJA
	a3xx[x][1][y][_N25X   ] := ""//SE2->E2_NOMFOR
	a3xx[x][1][y][_M2EXX  ] := ""//SE2->E2_MOEDA
	a3xx[x][1][y][_E8MXXXX] := ""//SE2->E2_EMISSAO
	a3xx[x][1][y][_V3OXXX ] := ""//SE2->E2_VENCTO
	a3xx[x][1][y][_P8NXXXX] := ""//SE2->E2_PREFIXO
	a3xx[x][1][y][_NFX    ] := ""//SE2->E2_NUM
	a3xx[x][1][y][_P8OXXXX] := ""//SE2->E2_PARCELA
	a3xx[x][1][y][_T24X   ] := ""//SE2->E2_TIPO
	a3xx[x][1][y][_N8QXXXX] := ""//SE2->E2_NATUREZ
	a3xx[x][1][y][_R2GXX  ] := ""//SE2->(RECNO())
	a3xx[x][1][y][_R3PXXX ] := {}
	a3xx[x][1][y][_R2HXX  ] := {}
	a3xx[x][1][y][_V2DXX  ] := 0 //SE2->E2_VALOR
	a3xx[x][1][y][_P2JXX  ] := 0
	a3xx[x][1][y][_A3QXXX ] := 0
	a3xx[x][1][y][_S2FXX  ] := 0 //SE2->E2_SALDO
	a3xx[x][1][y][_S3NXXX ] := 0
	a3xx[x][1][y][_D8PXXXX] := 0
	a3xx[x][1][y][_M2KXX  ] := 0
	a3xx[x][1][y][_J2IXX  ] := 0
	a3xx[x][1][y][_R8RXXXX ] := {}
	a3xx[x][1][y][_R8SXXXX ] := {}
	a3xx[x][1][y][_R3RXXX  ] := {}
	a3xx[x][1][y][_R2LXX ] := {}
	a3xx[x][1][y][_R3TXXX  ] := {}
	a3xx[x][1][y][_R3UXXX ] := {}	//ANGOLA
	a3xx[x][1][y][_R3VXXX ] := {}	//peru
	a3xx[x][1][y][_R2LXX ] := {}	//peru
	If cPaisLoc == "MEX"
   		a3xx[x][1][y][_F3ZXXX] := ""
	EndIf
Endif
If ExistBlock("F085AALE2")
	a3xx[x][1][y]:=ExecBlock("F085AALE2",.F.,.F.,{a3xx[x][1][y]})
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³A085FORN  ºAutor  ³Marcello Gabriel    º Data ³  22/03/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Cria uma janela com a lista de fornecedores                 º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A9xxxxxxx(a3xx)
Local ni,o1ax,n58xxxxx,o1sxx ,o7xx, c5kxxxx
Local n5lxxxx,n1bx,n5mxxxx
Local c59xxxxx:= Space(30)
Local a3rxxxx
Local lOxx			:=	.T.
Local a2fxxxxxxx  :=	{}
Local a1gxxxxx
Private c5nxxxx,c51xxxx
Private c1txx:= Space(9)
Private o5axxxxx,n1uxx,cRxxxx:=Alias()
Private o5bxxxxx
Private n5oxxxx := 1

DbSelectArea("SX3")
n5mxxxx:=IndexOrd()
DbSetOrder(2)
DbSelectArea("SA2")
n1bx:=Select("SA2")
n5lxxxx:=Indexord()
DbSetorder(1)

If nQxxxxxx==2
   c5nxxxx:="A2_COD='"+aGxxxx[o5xx:nAT][H59XXXXXX]+"'"
	If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
		c5nxxxx += " .And. A2_FILIAL = '" + SE2->E2_MSFIL + "'"
	Endif

    MSFilter(c5nxxxx)

   SA2->(DbGoTop())
Else
	SA2->(dbseek(xFilial("SA2")))
Endif

n1uxx:=0
c51xxxx:=STR0054
If nQxxxxxx==2
   c51xxxx+=" "+aGxxxx[o5xx:nAT][H59XXXXXX]

	DEFINE MSDIALOG o5axxxxx FROM  0,0 TO 250,500 PIXEL TITLE c51xxxx OF oMainWnd
	   o6xx:=TCBrowse():New(5,5,241,100,,,,o5axxxxx,,,,,{|nRow,nCol,nFlags|n1uxx:=1,o5axxxxx:End()},,,,,,,.F.,,.T.,,.F.,)
	   If nQxxxxxx>2
	      SX3->(DbSeek("A2_COD"))
	      o1ax:=TCColumn():New(Trim(x3titulo()),FieldWBlock("A2_COD",n1bx),,,,,,.F.,.F.,,,,.F.,)
	      o6xx:ADDCOLUMN(o1ax)
	   Endif
	   SX3->(DbSeek("A2_LOJA"))
	   o1ax:=TCColumn():New(Trim(x3titulo()),FieldWBlock("A2_LOJA",n1bx),,,,,,.F.,.F.,,,,.F.,)
	   o6xx:ADDCOLUMN(o1ax)
	   SX3->(DbSeek("A2_NREDUZ"))

	   o1ax:=TCColumn():New(Trim(x3titulo()),FieldWBlock("A2_NREDUZ",n1bx),,,,,,.F.,.F.,,,,.F.,)
	   o6xx:ADDCOLUMN(o1ax)
	   DEFINE SBUTTON FROM 110,185 TYPE 1 ACTION (n1uxx:=1,o5axxxxx:End()) PIXEL ENABLE OF o5axxxxx
	   DEFINE SBUTTON FROM 110,217 TYPE 2 ACTION (n1uxx:=0,o5axxxxx:End()) PIXEL ENABLE OF o5axxxxx
	ACTIVATE MSDIALOG o5axxxxx CENTERED
	If n1uxx==1
	   a1gxxxxx	:=	SA2->(GetArea())
		If RQxxxxxxxx(@a2fxxxxxxx)
			RestArea(a1gxxxxx)
		   	aGxxxx[o5xx:nAT][H59XXXXXX]	:=	SA2->A2_COD
		   	aGxxxx[o5xx:nAT][H41XXX]		:=	SA2->A2_LOJA
			aGxxxx[o5xx:nAT][H42XXX]		:=	SA2->A2_NREDUZ
			a3rxxxx	:=	a6xxxxxxxx(o5xx:nAT,a3xx,,,,,,,,,,,,,,,,,,,,a2fxxxxxxx,.F.)
			a3xx[o5xx:nAT]	:=	aClone(a3rxxxx)
		Endif
		RestArea(a1gxxxxx)
		 o5xx:refresh()
	Endif
Else
	If ConPad1(,,,"SA2")
		a1gxxxxx	:=	SA2->(GetArea())
		If RQxxxxxxxx(@a2fxxxxxxx)
			RestArea(a1gxxxxx)
		   	aGxxxx[o5xx:nAT][H59XXXXXX]	:=	SA2->A2_COD
		   	aGxxxx[o5xx:nAT][H41XXX]		:=	SA2->A2_LOJA
			aGxxxx[o5xx:nAT][H42XXX]		:=	SA2->A2_NREDUZ
			a3rxxxx	:=	a6xxxxxxxx(o5xx:nAT,a3xx,,,,,,,,,,,,,,,,,,,,a2fxxxxxxx,.F.)
			a3xx[o5xx:nAT]	:=	aClone(a3rxxxx)
		Endif
		RestArea(a1gxxxxx)
		o5xx:refresh()
	EndIf
EndIf
If cPaisLoc == "PAR"
	SOxxxxxxx(@a3xx, SA2->A2_COD, SA2->A2_LOJA)
EndIf
DbSelectArea("SA2")
If nQxxxxxx==2
   DbClearFilter()
Endif
DbSetOrder(n5lxxxx)
SX3->(DbSetOrder(n5mxxxx))
dbSelectArea(cRxxxx)
Return lOxx

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºFun‡„o    ³ G1xxxxx  º Autor ³ Jose Novaes Romeu  º Data ³  05/06/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDescri‡„o ³ Gravacao de arquivo de LOG quando o saldo for maior que o  º±±
±±º          ³ valor do titulo a pagar. Somente para localizacao "POR".   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function G1xxxxx(c2hxxxxx,c1cx,c1oxxxxx,c1vxx,c2mxxxxx,cKxxx,c49xxxxxx,c2axxx)
Local c5pxxxx	:= "ERRORPAG.LOG"
Local c1dx		:= "CHR(13)+CHR(10)"
Local n1wxx		:= 1
Local n5qxxxx	:= 80
Local c1ex, nVxx
Local aNxx		:= IIf( FindFunction( "FWArrFilAtu" ), FWArrFilAtu( cEmpAnt, cFilAnt ), { SM0->M0_CODIGO } )

c1dx := &c1dx
nVxx := fOpen(c5pxxxx,n1wxx)

If nVxx == -1
	nVxx := fCreate(c5pxxxx)
Endif

If nVxx <> -1
	fSeek(nVxx,0,2)
	c1ex	:= Padr( aNxx[1]+cFilial+"/"+c2hxxxxx+"/"+c1cx+"/"+c1oxxxxx+"/"+c1vxx+;
			"/"+c2mxxxxx+"/"+cKxxx+"/"+c49xxxxxx+"/"+c2axxx,n5qxxxx)+c1dx
	fWrite(nVxx,c1ex)
	fClose(nVxx)
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºFun‡„o    ³ GravaRet º Autor ³ Bruno Sobieski     º Data ³  27/06/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDescri‡„o ³ Gravacao das retencoes de impostos  (argentina)            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function a8xxxxxxxxxx(a1yxx,c2mxxxxx,cKxxx,c1oxxxxx,l1fx,a1exxxxx,n1zxxxxxx,l2bxxx,lCxx)
 Local nX	     := 0
Local c2gxxxxx   := ""
Local c4axxxxxx	 := ""
Local a10xx   := {}
Local n1wxxxx	:=	0
Local c5cxxxxx	:=	''
Local a5rxxxx  := {}  // Guilherme
Local n5sxxxx  := 0   // Guilherme
Local nS := 0
Local n5txxxx:= GETMV("MV_ITENSC",.F.,0)
Local nC := 0
Local n2zxxxxx := 0
Local n5dxxxxx := 0
Local n25xxxx  := 0
Local n5exxxxx := 0
Local c5uxxxx	:=	""
Local a5fxxxxx 	:= SF1->(GetArea())
Local a5gxxxxx	:= SF2->(GetArea())
Local nMxxxxx   :=0
Local n13xxx := 0

Default l2bxxx:=.F.
Default lCxx := .F.
If lZxxxxxxx == Nil
	lZxxxxxxx	:=	ExistBlock("A085ARET")
Endif

If cPaisLoc $ "URU|BOL"
	If !l1fx
		nMxxxxx:= Iif(ValType(a1yxx[_R8RXXXX])=="A",Len(a1yxx[_R8RXXXX]),0)
		For nX 	:= 1	To nMxxxxx
			If a1yxx[_R8RXXXX][nX][6] != 0
				c2gxxxxx	:=	G2xxxxx("IRIC  ",c2mxxxxx+cKxxx+"IRIC")
				RecLock("SFE",.T.)
				FE_FILIAL	:=	xFilial("SFE")
				FE_NROCERT	:=	c2gxxxxx
				FE_EMISSAO  :=	dDataBase
				FE_FORNECE  :=	c2mxxxxx
				FE_LOJA     :=	cKxxx
				FE_TIPO     :=	"I"
				FE_ORDPAGO  :=	c22xxxxx
				FE_PARCELA	:=	c1oxxxxx
				FE_NFISCAL 	:=	a1yxx[_R8RXXXX][nX][1]
				FE_SERIE	:=	a1yxx[_R8RXXXX][nX][2]
				FE_VALBASE	:=	a1yxx[_R8RXXXX][nX][3]
				FE_VALIMP	:=	a1yxx[_R8RXXXX][nX][4]
				FE_PORCRET	:=	a1yxx[_R8RXXXX][nX][5]
				FE_RETENC	:=	a1yxx[_R8RXXXX][nX][6]
				MsUnLock()

				RecLock("SEK",.T.)
				SEK->EK_FILIAL  := xFilial("SEK")
				SEK->EK_TIPODOC := "RG" //Retencion Generada
				SEK->EK_NUM     := c2gxxxxx
				SEK->EK_TIPO    := "IR-"
				SEK->EK_EMISSAO	:= dDataBase
				SEK->EK_VLMOED1 := a1yxx[_R8RXXXX][nX][6]
				SEK->EK_VALOR   := a1yxx[_R8RXXXX][nX][6]
				SEK->EK_SALDO   := a1yxx[_R8RXXXX][nX][6]
				SEK->EK_VENCTO  := dDataBase
				SEK->EK_FORNECE := c2mxxxxx
				SEK->EK_LOJA    := cKxxx
				SEK->EK_MOEDA	:= StrZero(1,TamSx3("EK_MOEDA")[1]) //"01"
				SEK->EK_ORDPAGO := c22xxxxx
				SEK->EK_DTDIGIT := dDataBase
				If FieldPos("EK_FORNEPG")>0
			   		SEK->EK_FORNEPG:= c2mxxxxx
				Endif
				If FieldPos("EK_LOJAPG")>0
		   			SEK->EK_LOJAPG:= cKxxx
				Endif
				If SEK->(FieldPos("EK_NATUREZ"))>0
				   SEK->EK_NATUREZ:= c1txxxxxx
				Endif
				FPxxxxxxxx()
				MsUnlock()
				a1exxxxx[1]	-=	SEK->EK_VALOR
				If lZxxxxxxx
					ExecBLock("A085ARET",.F.,.F.,"IRIC")
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				PcoDetLan("000313","05","F0xxxxxx")
			EndIf
		Next
		nMxxxxx:= Iif(ValType(a1yxx[_R2LXX])=="A",Len(a1yxx[_R2LXX]),0)
		For nX 	:= 1	To nMxxxxx
			If a1yxx[_R2LXX][nX][6] != 0
				c2gxxxxx	:=	G2xxxxx("IR  ",c2mxxxxx+cKxxx+"IR")
				RecLock("SFE",.T.)
				FE_FILIAL	:=	xFilial("SFE")
				FE_NROCERT	:=	c2gxxxxx
				FE_EMISSAO  :=	dDataBase
				FE_FORNECE  :=	c2mxxxxx
				FE_LOJA     :=	cKxxx
				FE_TIPO     :=	"I"
				FE_ORDPAGO  :=	c22xxxxx
				FE_PARCELA	:=	c1oxxxxx
				FE_NFISCAL 	:=	a1yxx[_R2LXX][nX][1]
				FE_SERIE	:=	a1yxx[_R2LXX][nX][2]
				FE_VALBASE	:=	a1yxx[_R2LXX][nX][3]
				FE_VALIMP	:=	a1yxx[_R2LXX][nX][4]
				FE_PORCRET	:=	a1yxx[_R2LXX][nX][5]
				FE_RETENC	:=	a1yxx[_R2LXX][nX][6]
				MsUnLock()

				RecLock("SEK",.T.)
				SEK->EK_FILIAL  := xFilial("SEK")
				SEK->EK_TIPODOC := "RG" //Retencion Generada
				SEK->EK_NUM     := c2gxxxxx
				SEK->EK_TIPO    := "IR-"
				SEK->EK_EMISSAO	:= dDataBase
				SEK->EK_VLMOED1 := a1yxx[_R2LXX][nX][6]
				SEK->EK_VALOR   := a1yxx[_R2LXX][nX][6]
				SEK->EK_SALDO   := a1yxx[_R2LXX][nX][6]
				SEK->EK_VENCTO  := dDataBase
				SEK->EK_FORNECE := c2mxxxxx
				SEK->EK_LOJA    := cKxxx
				SEK->EK_MOEDA	:= StrZero(1,TamSx3("EK_MOEDA")[1]) //"01"
				SEK->EK_ORDPAGO := c22xxxxx
				SEK->EK_DTDIGIT := dDataBase
				If FieldPos("EK_FORNEPG")>0
			   		SEK->EK_FORNEPG:= c2mxxxxx
				Endif
				If FieldPos("EK_LOJAPG")>0
		   			SEK->EK_LOJAPG:= cKxxx
				Endif
				If SEK->(FieldPos("EK_NATUREZ"))>0
				   SEK->EK_NATUREZ:= c1txxxxxx
				Endif
				FPxxxxxxxx()
				MsUnlock()
				a1exxxxx[1]	-=	SEK->EK_VALOR
				If lZxxxxxxx
					ExecBLock("A085ARET",.F.,.F.,"IRI")
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				PcoDetLan("000313","05","F0xxxxxx")
			EndIf
		Next
	EndIf
ElseIf cPaisLoc=="PTG"
	If !l1fx
		nMxxxxx:= Iif(ValType(a1yxx[_R3PXXX])=="A",Len(a1yxx[_R3PXXX]),0)
		For nX 	:= 1	To nMxxxxx
			If a1yxx[_R3PXXX][nX][6] != 0
				c2gxxxxx	:=	G2xxxxx("IVA  ",c2mxxxxx+cKxxx+"IVA")
				RecLock("SFE",.T.)
				FE_FILIAL	:=	xFilial("SFE")
				FE_NROCERT	:=	c2gxxxxx
				FE_EMISSAO  :=	dDataBase
				FE_FORNECE  :=	c2mxxxxx
				FE_LOJA     :=	cKxxx
				FE_TIPO     :=	"I"
				FE_ORDPAGO  :=	c22xxxxx
				FE_PARCELA	:=	c1oxxxxx
				FE_NFISCAL 	:=	a1yxx[_R3PXXX][nX][1]
				FE_SERIE	:=	a1yxx[_R3PXXX][nX][2]
				FE_VALBASE	:=	a1yxx[_R3PXXX][nX][3]
				FE_VALIMP	:=	a1yxx[_R3PXXX][nX][4]
				FE_PORCRET	:=	a1yxx[_R3PXXX][nX][5]
				FE_RETENC	:=	a1yxx[_R3PXXX][nX][6]
				MsUnLock()

				RecLock("SEK",.T.)
				SEK->EK_FILIAL  := xFilial("SEK")
				SEK->EK_TIPODOC := "RG" //Retencion Generada
				SEK->EK_NUM     := c2gxxxxx
				SEK->EK_TIPO    := "IV-"
				SEK->EK_EMISSAO	:= dDataBase
				SEK->EK_VLMOED1 := a1yxx[_R3PXXX][nX][6]
				SEK->EK_VALOR   := Round(xMoeda(a1yxx[_R3PXXX][nX][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
				SEK->EK_SALDO   := Round(xMoeda(a1yxx[_R3PXXX][nX][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
				SEK->EK_VENCTO  := dDataBase
				SEK->EK_FORNECE := c2mxxxxx
				SEK->EK_LOJA    := cKxxx
				SEK->EK_MOEDA	:= StrZero(n1zxxxxxx,TamSx3("EK_MOEDA")[1]) //"01"
				SEK->EK_ORDPAGO := c22xxxxx
				SEK->EK_DTDIGIT := dDataBase
		   		SEK->EK_FORNEPG:= c2mxxxxx
	   			SEK->EK_LOJAPG:= cKxxx
				If SEK->(FieldPos("EK_NATUREZ")) > 0
				   SEK->EK_NATUREZ:= c1txxxxxx
				Endif
				FPxxxxxxxx()
				MsUnlock()

				a1exxxxx[1]	-=	a1yxx[_R3PXXX][nX][6]
				If lZxxxxxxx
					ExecBLock("A085ARET",.F.,.F.,"IVA")
				Endif
			EndIf
		Next
		nMxxxxx:= Iif(ValType(a1yxx[_R3SXXX])=="A",Len(a1yxx[_R3SXXX]),0)
		For nX 	:= 1	To nMxxxxx
			If a1yxx[_R3SXXX][nX][5] != 0
				c2gxxxxx	:=	G2xxxxx("IRC  ",c2mxxxxx+cKxxx+"IRC")
				RecLock("SFE",.T.)
				FE_FILIAL	:=	xFilial("SFE")
				FE_NROCERT	:=	c2gxxxxx
				FE_EMISSAO  :=	dDataBase
				FE_FORNECE  :=	c2mxxxxx
				FE_LOJA     :=	cKxxx
				FE_TIPO     :=	"R"
				FE_ORDPAGO  :=	c22xxxxx
				FE_PARCELA	:=	c1oxxxxx
				FE_NFISCAL 	:=	a1yxx[_R3SXXX][nX][1]
				FE_SERIE	:=	a1yxx[_R3SXXX][nX][2]
				FE_VALBASE	:=	a1yxx[_R3SXXX][nX][3]
				FE_ALIQ   	:=	a1yxx[_R3SXXX][nX][4]
				FE_VALIMP	:=	a1yxx[_R3SXXX][nX][5]
				FE_RETENC	:=	a1yxx[_R3SXXX][nX][5]
				MsUnLock()

				RecLock("SEK",.T.)
				SEK->EK_FILIAL  := xFilial("SEK")
				SEK->EK_TIPODOC := "RG" //Retencion Generada
				SEK->EK_NUM     := c2gxxxxx
				SEK->EK_TIPO    := "IR-"
				SEK->EK_EMISSAO	:= dDataBase
				SEK->EK_VLMOED1 := a1yxx[_R3SXXX][nX][5]
				SEK->EK_VALOR   := Round(xMoeda(a1yxx[_R3SXXX][nX][5],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
				SEK->EK_SALDO   := Round(xMoeda(a1yxx[_R3SXXX][nX][5],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
				SEK->EK_VENCTO  := dDataBase
				SEK->EK_FORNECE := c2mxxxxx
				SEK->EK_LOJA    := cKxxx
				SEK->EK_MOEDA	:= StrZero(n1zxxxxxx,TamSx3("EK_MOEDA")[1]) //"01"
				SEK->EK_ORDPAGO := c22xxxxx
				SEK->EK_DTDIGIT := dDataBase
		   		SEK->EK_FORNEPG:= c2mxxxxx
	   			SEK->EK_LOJAPG:= cKxxx
				If SEK->(FieldPos("EK_NATUREZ")) > 0
				   SEK->EK_NATUREZ:= c1txxxxxx
				Endif
				FPxxxxxxxx()
				MsUnlock()

				a1exxxxx[1]	-=	a1yxx[_R3PXXX][nX][5]
				If lZxxxxxxx
					ExecBLock("A085ARET",.F.,.F.,"IRC")
				Endif
			EndIf
		Next
	Endif
ElseIf cPaisLoc=="ANG"
	If !l1fx
		nMxxxxx:= Iif(ValType(a1yxx[_R3UXXX])=="A",Len(a1yxx[_R3UXXX]),0)
		For nX 	:= 1	To nMxxxxx
			If a1yxx[_R3UXXX][nX][6] != 0
				c2gxxxxx	:=	G2xxxxx("RIE  ",c2mxxxxx+cKxxx+"RIE")
				RecLock("SFE",.T.)
				FE_FILIAL	:=	xFilial("SFE")
				FE_NROCERT	:=	c2gxxxxx
				FE_EMISSAO  :=	dDataBase
				FE_FORNECE  :=	c2mxxxxx
				FE_LOJA     :=	cKxxx
				FE_TIPO     :=	"3"
				FE_ORDPAGO  :=	c22xxxxx
				FE_PARCELA	:=	c1oxxxxx
				If l2bxxx
					FE_NFISCAL 	:=	c22xxxxx
					FE_SERIE	:=	"PA"
				Else
					FE_NFISCAL 	:=	a1yxx[_R3UXXX][nX][1]
					FE_SERIE	:=	a1yxx[_R3UXXX][nX][2]
				Endif
				FE_VALBASE	:=	a1yxx[_R3UXXX][nX][3]
				FE_VALIMP	:=	a1yxx[_R3UXXX][nX][4]
				FE_PORCRET	:=	a1yxx[_R3UXXX][nX][5]
				FE_RETENC	:=	a1yxx[_R3UXXX][nX][6]
				MsUnLock()

				RecLock("SEK",.T.)
				SEK->EK_FILIAL  := xFilial("SEK")
				SEK->EK_TIPODOC := "RG" //Retencion Generada
				SEK->EK_NUM     := c2gxxxxx
				SEK->EK_TIPO    := "IE-"
				SEK->EK_EMISSAO	:= dDataBase
				SEK->EK_VLMOED1 := a1yxx[_R3UXXX][nX][6]
				SEK->EK_VALOR   := Round(xMoeda(a1yxx[_R3UXXX][nX][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
				SEK->EK_SALDO   := Round(xMoeda(a1yxx[_R3UXXX][nX][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
				SEK->EK_VENCTO  := dDataBase
				SEK->EK_FORNECE := c2mxxxxx
				SEK->EK_LOJA    := cKxxx
				SEK->EK_MOEDA	:= StrZero(n1zxxxxxx,TamSx3("EK_MOEDA")[1]) //"01"
				SEK->EK_ORDPAGO := c22xxxxx
				SEK->EK_DTDIGIT := dDataBase
		   		SEK->EK_FORNEPG:= c2mxxxxx
	   			SEK->EK_LOJAPG:= cKxxx
				If SEK->(FieldPos("EK_NATUREZ")) > 0
				   SEK->EK_NATUREZ:= c1txxxxxx
				Endif
				FPxxxxxxxx()
				MsUnlock()

				a1exxxxx[1]	-=	a1yxx[_R3UXXX][nX][6]
				If lZxxxxxxx
					ExecBLock("A085ARET",.F.,.F.,"IVA")
				Endif
			EndIf
		Next
	Endif
ElseIf cPaisLoc=="PER"
		nC := 0   //controla a quebra de itens por comprovante
		a8xxx:= {}
		nMxxxxx:= Iif(ValType(a1yxx[_R3VXXX])=="A",Len(a1yxx[_R3VXXX]),0)
		For nX 	:= 1	To nMxxxxx
			If a1yxx[_R3VXXX][nX][4] <> 0
				IF nC == 0 .OR. nC > n5txxxx
					c2gxxxxx	:=	G2xxxxx("IGV   ",c2mxxxxx+cKxxx+"IGV")
					aadd(a8xxx,{c2gxxxxx,GETMV("MV_SERETEN"),"I"})
					nC := 1
				Else
				    nC := nC + 1
				ENDIF
				RecLock("SFE",.T.)
				FE_FILIAL	:=	xFilial("SFE")
				FE_NROCERT	:=	c2gxxxxx
				FE_EMISSAO  :=	dDataBase
				FE_FORNECE  :=	c2mxxxxx
				FE_LOJA     :=	cKxxx
				FE_TIPO     :=	"I"
				FE_ORDPAGO  :=	c22xxxxx
				FE_PARCELA	:=	c1oxxxxx
				FE_SERIEC   :=	GETMV("MV_SERETEN")
				If cpaisLoc == "PER" .AND. ColumnPos("FE_SERIE2")
					FE_SERIE2	:=  GETMV("MV_CRSERIE")
				EndIf
				If l2bxxx
					FE_NFISCAL 	:=	c22xxxxx
				Else
					FE_NFISCAL 	:=	a1yxx[_R3VXXX][nX][1]
					FE_SERIE	:=	a1yxx[_R3VXXX][nX][2]
				Endif
				FE_VALBASE	:=	a1yxx[_R3VXXX][nX][3]
				FE_VALIMP	:=	a1yxx[_R3VXXX][nX][4]
				FE_PORCRET	:=	a1yxx[_R3VXXX][nX][5]
				FE_RETENC	:=	a1yxx[_R3VXXX][nX][6]
				FE_ALIQ     :=	a1yxx[_R3VXXX][nX][9]
				FE_ESPECIE  :=	a1yxx[_R3VXXX][nX][10]
				FE_ITEM     :=  nC
				MsUnLock()

				RecLock("SEK",.T.)
				SEK->EK_FILIAL  := xFilial("SEK")
				SEK->EK_TIPODOC := "RG" //Retencion Generada
				SEK->EK_NUM     := c2gxxxxx
				SEK->EK_TIPO    := "IG-"
				SEK->EK_EMISSAO	:= dDataBase
				SEK->EK_VLMOED1 := a1yxx[_R3VXXX][nX][6]
				SEK->EK_VALOR   := Round(xMoeda(a1yxx[_R3VXXX][nX][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
				SEK->EK_SALDO   := Round(xMoeda(a1yxx[_R3VXXX][nX][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
				SEK->EK_VENCTO  := dDataBase
				SEK->EK_FORNECE := c2mxxxxx
				SEK->EK_LOJA    := cKxxx
				SEK->EK_MOEDA	:= StrZero(n1zxxxxxx,TamSx3("EK_MOEDA")[1]) //"01"
				SEK->EK_ORDPAGO := c22xxxxx
				SEK->EK_DTDIGIT := dDataBase
		   		SEK->EK_FORNEPG:= c2mxxxxx
	   			SEK->EK_LOJAPG:= cKxxx
				If SEK->(FieldPos("EK_NATUREZ")) > 0
				   SEK->EK_NATUREZ:= c1txxxxxx
				Endif
				FPxxxxxxxx()
				MsUnlock()
				a1exxxxx[1]	-=	a1yxx[_R3VXXX][nX][6]
				If lZxxxxxxx
					ExecBLock("A085ARET",.F.,.F.,"IGV")
				Endif
			EndIf
		Next nX
		/* Retencao de IR */
		nMxxxxx:= Iif(ValType(a1yxx[_R2LXX])=="A",Len(a1yxx[_R2LXX]),0)
		For nX 	:= 1	To nMxxxxx
			c2gxxxxx	:=	G2xxxxx("ISRPER",c2mxxxxx+cKxxx+"ISRPER")
			aadd(a8xxx,{c2gxxxxx,PadR(GETMV("MV_SERETEN"),TamSX3("FE_SERIEC")[1]),"R"})
			RecLock("SFE",.T.)
			FE_FILIAL	:=	xFilial("SFE")
			FE_NROCERT	:=	c2gxxxxx
			FE_EMISSAO  :=	dDataBase
			FE_FORNECE  :=	c2mxxxxx
			FE_LOJA     :=	cKxxx
			FE_TIPO     :=	"R"
			FE_ORDPAGO  :=	c22xxxxx
			FE_PARCELA	:=	c1oxxxxx
			FE_SERIEC   :=	GETMV("MV_SERETEN")
			If l2bxxx
				FE_NFISCAL 	:=	c22xxxxx
			Else
				FE_NFISCAL 	:=	a1yxx[_R2LXX][nX][1]
				FE_SERIE	:=	a1yxx[_R2LXX][nX][2]
			Endif
			FE_VALBASE	:=	a1yxx[_R2LXX][nX][3]
			FE_VALIMP	:=	a1yxx[_R2LXX][nX][4]
			FE_PORCRET	:=	a1yxx[_R2LXX][nX][5]
			FE_RETENC	:=	a1yxx[_R2LXX][nX][6]
			FE_ALIQ     :=	a1yxx[_R2LXX][nX][9]
			FE_ESPECIE  :=	a1yxx[_R2LXX][nX][10]
			FE_ITEM     :=  nC
			MsUnLock()

			RecLock("SEK",.T.)
			SEK->EK_FILIAL  := xFilial("SEK")
			SEK->EK_TIPODOC := "RG" //Retencion Generada
			SEK->EK_NUM     := c2gxxxxx
			SEK->EK_TIPO    := "IR-"
			SEK->EK_EMISSAO	:= dDataBase
			SEK->EK_VLMOED1 := a1yxx[_R2LXX][nX][6]
			SEK->EK_VALOR   := Round(xMoeda(a1yxx[_R2LXX][nX][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
			SEK->EK_SALDO   := Round(xMoeda(a1yxx[_R2LXX][nX][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
			SEK->EK_VENCTO  := dDataBase
			SEK->EK_FORNECE := c2mxxxxx
			SEK->EK_LOJA    := cKxxx
			SEK->EK_MOEDA	:= StrZero(n1zxxxxxx,TamSx3("EK_MOEDA")[1]) //"01"
			SEK->EK_ORDPAGO := c22xxxxx
			SEK->EK_DTDIGIT := dDataBase
	   		SEK->EK_FORNEPG:= c2mxxxxx
   			SEK->EK_LOJAPG:= cKxxx
   			If SEK->(FieldPos("EK_NATUREZ")) > 0
			   SEK->EK_NATUREZ:= c1txxxxxx
			Endif
			FPxxxxxxxx()
			MsUnlock()
			a1exxxxx[1]	-=	a1yxx[_R2LXX][nX][6]
			If lZxxxxxxx
				ExecBLock("A085ARET",.F.,.F.,"ISR")
			Endif
		Next nX
ElseIf cPaisLoc=="VEN"
		nC := 0   //controla a quebra de itens por comprovante
		a8xxx:= {}
 		dbSelectArea("SFF")
		dbSetOrder(9)
		dbSeek(xFilial("SFF")+"IVA")
		n2zxxxxx:= SFF->FF_IMPORTE
		If Len(a1yxx[_R3PXXX]) == 0
			If SFE->(dbSeek(xFilial("SFE")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_NUM+SE2->E2_PREFIXO)) //Forncedor+Loja+NotaFisal+Serie
				While !SFE->(Eof()) .and. SFE->FE_FILIAL == xFilial("SFE") .and.;
				       SFE->FE_FORNECE == SE2->E2_FORNECE .and. SFE->FE_LOJA == SE2->E2_LOJA .and.;
				       SFE->FE_NFISCAL == SE2->E2_NUM .and. SFE->FE_SERIE == SE2->E2_PREFIXO
					RecLock("SFE",.F.)
					FE_ORDPAGO  :=	c22xxxxx
       		        If Empty(SFE->FE_EMISSAO)
       	    	       	FE_EMISSAO := dDataBase
       	        	EndIf
					MsUnLock()
					SFE->(dbSkip())
				End
			EndIf
		EndIf
		nMxxxxx:= Iif(ValType(a1yxx[_R3PXXX])=="A",Len(a1yxx[_R3PXXX]),0)
		For nX 	:= 1	To nMxxxxx
			If a1yxx[_R3PXXX][nX][3] >= n2zxxxxx

				IF nC == 0 .OR. nC > n5txxxx
					If Empty(c2gxxxxx)
						c2gxxxxx	:=	G2xxxxx("IVA   ",c2mxxxxx+cKxxx+"IVA")
						nC := 1
					EndIf
				Else
				    nC := nC + 1
				ENDIF
				SFE->(dbSetOrder(4))
				If ! SFE->(dbSeek(xFilial("SFE")+c2mxxxxx+cKxxx+a1yxx[_R3PXXX][nX][1]+a1yxx[_R3PXXX][nX][2]+"I")) //Forncedor+Loja+NotaFisal+Serie
					RecLock("SFE",.T.)
					FE_FILIAL	:=	xFilial("SFE")
					FE_NROCERT	:=	StrZero(Year(dDataBase),4)+StrZero(Month(dDataBase),2)+c2gxxxxx
					FE_EMISSAO  :=	dDataBase
					FE_FORNECE  :=	c2mxxxxx
					FE_LOJA     :=	cKxxx
					FE_TIPO     :=	"I"
					FE_ORDPAGO  :=	c22xxxxx
					FE_PARCELA	:=	c1oxxxxx
					FE_SERIEC   :=	" "
					If l2bxxx
						FE_NFISCAL 	:=	c22xxxxx
					Else
						FE_NFISCAL 	:=	a1yxx[_R3PXXX][nX][1]
						FE_SERIE	:=	a1yxx[_R3PXXX][nX][2]
					Endif
					FE_VALBASE	:=	a1yxx[_R3PXXX][nX][3]
					FE_VALIMP	:=	a1yxx[_R3PXXX][nX][4]
					FE_PORCRET	:=	a1yxx[_R3PXXX][nX][5]
					FE_RETENC	:=	a1yxx[_R3PXXX][nX][6]
					FE_ALIQ     :=	a1yxx[_R3PXXX][nX][9]
					FE_ESPECIE  :=	a1yxx[_R3PXXX][nX][10]
					FE_CONCEPT  :=  a1yxx[_R3PXXX][nX][14]
					FE_ITEM     :=  nC
					MsUnLock()
				Else
					RecLock("SFE",.F.)
					FE_ORDPAGO  :=	c22xxxxx
					FE_VALBASE	+=	a1yxx[_R3PXXX][nX][3]
					FE_VALIMP	+=	a1yxx[_R3PXXX][nX][4]
					FE_RETENC	+=	a1yxx[_R3PXXX][nX][6]
					If Empty(SFE->FE_CONCEPT)
						FE_CONCEPT := a1yxx[_R3PXXX][nX][14]
					EndIf
                    If Empty(SFE->FE_EMISSAO)
                    	FE_EMISSAO := dDataBase
                    EndIf
					MsUnLock()
	            EndIf

				RecLock("SEK",.T.)
				SEK->EK_FILIAL  := xFilial("SEK")
				SEK->EK_TIPODOC := "RG" //Retencion Generada
				SEK->EK_NUM     := c2gxxxxx
				SEK->EK_TIPO    := "IV-"
				SEK->EK_EMISSAO	:= dDataBase
				SEK->EK_VLMOED1 := a1yxx[_R3PXXX][nX][6]
				SEK->EK_VALOR   := Round(xMoeda(a1yxx[_R3PXXX][nX][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
				SEK->EK_SALDO   := Round(xMoeda(a1yxx[_R3PXXX][nX][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
				SEK->EK_VENCTO  := dDataBase
				SEK->EK_FORNECE := c2mxxxxx
				SEK->EK_LOJA    := cKxxx
				SEK->EK_MOEDA	:= StrZero(n1zxxxxxx,TamSx3("EK_MOEDA")[1]) //"01"
				SEK->EK_ORDPAGO := c22xxxxx
				SEK->EK_DTDIGIT := dDataBase
		   		SEK->EK_FORNEPG:= c2mxxxxx
	   			SEK->EK_LOJAPG:= cKxxx
				If SEK->(FieldPos("EK_NATUREZ")) > 0
				   SEK->EK_NATUREZ:= c1txxxxxx
				Endif
				FPxxxxxxxx()
				MsUnlock()
				a1exxxxx[1]	-=	a1yxx[_R3PXXX][nX][6]
				If lZxxxxxxx
					ExecBLock("A085ARET",.F.,.F.,"IVA")
				Endif
			EndIf
		Next nX
		/* Retencao de IR */
		If Len(a1yxx[_R2LXX]) == 0
			If SFE->(dbSeek(xFilial("SFE")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_NUM+SE2->E2_PREFIXO)) //Forncedor+Loja+NotaFisal+Serie
				While !SFE->(Eof()) .and. SFE->FE_FILIAL == xFilial("SFE") .and.;
				       SFE->FE_FORNECE == SE2->E2_FORNECE .and. SFE->FE_LOJA == SE2->E2_LOJA .and.;
				       SFE->FE_NFISCAL == SE2->E2_NUM .and. SFE->FE_SERIE == SE2->E2_PREFIXO
					RecLock("SFE",.F.)
					FE_ORDPAGO  :=	c22xxxxx
        	        If Empty(SFE->FE_EMISSAO)
            	       	FE_EMISSAO := dDataBase
                	EndIf
					MsUnLock()
					SFE->(dbSkip())
				End
			EndIf
		EndIf
		nC := 0
		nMxxxxx:= Iif(ValType(a1yxx[_R2LXX])=="A",Len(a1yxx[_R2LXX]),0)
		For nX 	:= 1	To nMxxxxx
			IF nC == 0 .OR. nC > n5txxxx
				If Empty(c2gxxxxx)
					c2gxxxxx	:=	G2xxxxx("ISRVEN",c2mxxxxx+cKxxx+"ISRVEN")
					nC := 1
				EndIf
			Else
			    nC := nC + 1
			ENDIF
			SFE->(dbSetOrder(4))
			If ! SFE->(dbSeek(xFilial("SFE")+c2mxxxxx+cKxxx+a1yxx[_R2LXX][nX][1]+a1yxx[_R2LXX][nX][2]+"R"+a1yxx[_R2LXX][nX][14])) //Fornecedor+Loja+NotaFiscal+Serie
				RecLock("SFE",.T.)
				FE_FILIAL	:=	xFilial("SFE")
				FE_NROCERT	:=	StrZero(Year(dDataBase),4)+StrZero(Month(dDataBase),2)+c2gxxxxx
				FE_EMISSAO  :=	dDataBase
				FE_FORNECE  :=	c2mxxxxx
				FE_LOJA     :=	cKxxx
				FE_TIPO     :=	"R"
				FE_ORDPAGO  :=	c22xxxxx
				FE_PARCELA	:=	c1oxxxxx
	   			FE_SERIEC   :=	" "
				If l2bxxx
					FE_NFISCAL 	:=	c22xxxxx
				Else
					FE_NFISCAL 	:=	a1yxx[_R2LXX][nX][1]
					FE_SERIE	:=	a1yxx[_R2LXX][nX][2]
				Endif
				FE_VALBASE	:=	a1yxx[_R2LXX][nX][3]
				FE_VALIMP	:=	a1yxx[_R2LXX][nX][4]
				FE_PORCRET	:=	a1yxx[_R2LXX][nX][5]
				FE_RETENC	:=	a1yxx[_R2LXX][nX][6]
				FE_ALIQ     :=	a1yxx[_R2LXX][nX][9]
				FE_ESPECIE  :=	a1yxx[_R2LXX][nX][10]
				FE_CONCEPT  :=  a1yxx[_R2LXX][nX][14]
				FE_DEDUC    :=  a1yxx[_R2LXX][nX][15]
				FE_ITEM     :=  nC
				MsUnLock()
			Else
				RecLock("SFE",.F.)
				FE_ORDPAGO  :=	c22xxxxx
				If Empty(SFE->FE_CONCEPT)
					FE_CONCEPT := a1yxx[_R2LXX][nX][14]
				EndIf
				If Empty(SFE->FE_EMISSAO)
					FE_EMISSAO := dDataBase
				EndIf
				MsUnLock()
			EndIf

			RecLock("SEK",.T.)
			SEK->EK_FILIAL  := xFilial("SEK")
			SEK->EK_TIPODOC := "RG" //Retencion Generada
			SEK->EK_NUM     := c2gxxxxx
			SEK->EK_TIPO    := "IR-"
			SEK->EK_EMISSAO	:= dDataBase
			SEK->EK_VLMOED1 := a1yxx[_R2LXX][nX][6]
			SEK->EK_VALOR   += Round(xMoeda(a1yxx[_R2LXX][nX][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
			SEK->EK_SALDO   += Round(xMoeda(a1yxx[_R2LXX][nX][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
			SEK->EK_VENCTO  := dDataBase
			SEK->EK_FORNECE := c2mxxxxx
			SEK->EK_LOJA    := cKxxx
			SEK->EK_MOEDA	:= StrZero(n1zxxxxxx,TamSx3("EK_MOEDA")[1]) //"01"
			SEK->EK_ORDPAGO := c22xxxxx
			SEK->EK_DTDIGIT := dDataBase
	   		SEK->EK_FORNEPG:= c2mxxxxx
   			SEK->EK_LOJAPG:= cKxxx
				If SEK->(FieldPos("EK_NATUREZ")) > 0
				   SEK->EK_NATUREZ:= c1txxxxxx
				Endif
			FPxxxxxxxx()
			MsUnlock()
			a1exxxxx[1]	-=	a1yxx[_R2LXX][nX][6]
			If lZxxxxxxx
				ExecBLock("A085ARET",.F.,.F.,"ISR")
			Endif
		Next nX
ElseIf cPaisLoc == "PAR"
	For nX	:= 1	To Len(a1yxx[_R3PXXX])
		If(a1yxx[_R3PXXX][nX][3] != 0) .or. (a1yxx[_R3PXXX][nX][6] = 0 .and. a1yxx[_T24X]= "NCP" )

				c5uxxxx	:=	""
				lNaoAchou:= .T.
				a10xx:=GetArea()
				a2jxxxxx:=SFE->(GetArea())
				DbSelectArea("SFE")
				DbSetOrder(2)
				If SFE->(DBSEEK(xFilial("SFE")+c22xxxxx))
					While(xFilial("SFE")+c22xxxxx== FE_FILIAL+FE_ORDPAGO) .And. lNaoAchou .and. !SFE->(EOF())
						If FE_FORNECE ==c2mxxxxx  .And.  FE_PARCELA	 ==	c1oxxxxx  .And.  FE_NFISCAL ==	a1yxx[_R3PXXX][nX][1]  .And.  FE_SERIE	==	a1yxx[_R3PXXX][nX][2]
					      	If FE_VALIMP>0
					      		c2gxxxxx:= FE_NROCERT
								lNaoAchou:=.F.
							EndIf
						EndIf
						DbSkip()
					EndDo
				End
				RestArea(a10xx)
				SFE->(Restarea(a2jxxxxx))

				If lNaoAchou
					c2gxxxxx	:=	G2xxxxx("IVA  ",c2mxxxxx+cKxxx+"IVA",.F.)
				EndIf

		    nMxx:=AScan(a8xxx,{|x| x[1]==Padr(c2gxxxxx,TamSx3("FE_NROCERT")[1],"") .And. x[2]=="I"})
			If nMxx = 0
				AAdd(a8xxx,{Padr(c2gxxxxx,TamSx3("FE_NROCERT")[1],""),"I",c22xxxxx})
			EndIf
			RecLock("SFE",.T.)
			FE_FILIAL	:=	xFilial("SFE")
			FE_NROCERT	:=	Iif (a1yxx[_R3PXXX][nX][4]<> 0,c2gxxxxx,"NORET")
			FE_EMISSAO  :=	dDataBase
			FE_FORNECE  :=	c2mxxxxx
			FE_LOJA     :=	cKxxx
			FE_TIPO     :=	"I"
			FE_ORDPAGO  :=	c22xxxxx
			FE_PARCELA	 :=	c1oxxxxx
			FE_NFISCAL :=	a1yxx[_R3PXXX][nX][1]
			FE_SERIE	:=	a1yxx[_R3PXXX][nX][2]
			FE_VALBASE	:=	a1yxx[_R3PXXX][nX][3]
			FE_VALIMP	:=	a1yxx[_R3PXXX][nX][4]
			FE_PORCRET	:=	a1yxx[_R3PXXX][nX][5]
			FE_RETENC	:=	a1yxx[_R3PXXX][nX][4]
			If  Len(a1yxx[_R3PXXX][nX]) >= 10
				FE_ALIQ   	:=	a1yxx[_R3PXXX][nX][10]
			EndIf
			FE_CFO 		:= a1yxx[_R3PXXX][nX][9]
			MsUnLock()
			n13xxx := Round(xMoeda(a1yxx[_R3PXXX][nX][4],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
			If n13xxx != 0
				RecLock("SEK",.T.)
				SEK->EK_FILIAL  := xFilial("SEK")
				SEK->EK_TIPODOC := "RG" //Retencion Generada
				SEK->EK_NUM     := c2gxxxxx
				SEK->EK_TIPO    := "IV-"
				SEK->EK_EMISSAO	:= dDataBase
				SEK->EK_VLMOED1 := a1yxx[_R3PXXX][nX][4]
				SEK->EK_VALOR   := n13xxx
				SEK->EK_SALDO   := n13xxx
				SEK->EK_VENCTO  := dDataBase
				SEK->EK_FORNECE := c2mxxxxx
				SEK->EK_LOJA    := cKxxx
				SEK->EK_MOEDA	:= StrZero(n1zxxxxxx,TamSx3("EK_MOEDA")[1]) //"01"
				SEK->EK_ORDPAGO := c22xxxxx
				SEK->EK_DTDIGIT := dDataBase
				SEK->EK_FORNEPG:= c2mxxxxx
				SEK->EK_LOJAPG:= cKxxx
				If SEK->(FieldPos("EK_NATUREZ")) > 0
				SEK->EK_NATUREZ:= c1txxxxxx
				Endif
				FPxxxxxxxx()
				MsUnlock()
			EndIf




			a1exxxxx[1]	-=	a1yxx[_R3PXXX][nX][6]
			If lZxxxxxxx
				ExecBLock("A085ARET",.F.,.F.,"IVA")
			Endif
		EndIf
	Next

	For nX	:= 1 To Len(a1yxx[_R2LXX])
		If a1yxx[_R2LXX][nX][6] != 0
			c5uxxxx	:=	""
			lNaoAchou:= .T.
			a10xx:=GetArea()
			a2jxxxxx:=SFE->(GetArea())
			DbSelectArea("SFE")
			DbSetOrder(2)
			If SFE->(DBSEEK(xFilial("SFE")+c22xxxxx))
				While(xFilial("SFE")+c22xxxxx== FE_FILIAL+FE_ORDPAGO) .And. lNaoAchou .and. !SFE->(EOF())
					If FE_FORNECE ==c2mxxxxx  .And.  FE_PARCELA	 ==	c1oxxxxx  .And.  FE_NFISCAL ==	a1yxx[_R2LXX][nX][1]  .And.  FE_SERIE	==	a1yxx[_R2LXX][nX][2]
				      	If FE_VALIMP>0
				      		c2gxxxxx:= FE_NROCERT
							lNaoAchou:=.F.
						EndIf
					EndIf
					DbSkip()
				EndDo
			End
			RestArea(a10xx)
			SFE->(Restarea(a2jxxxxx))

			If lNaoAchou
				c2gxxxxx	:=	G2xxxxx("IR  ",c2mxxxxx+cKxxx+"IR",.F.)
			EndIf
		    nMxx:=AScan(a8xxx,{|x| x[1]==Padr(c2gxxxxx,TamSx3("FE_NROCERT")[1],"") .And. x[2]=="R"})
			If nMxx = 0
				AAdd(a8xxx,{Padr(c2gxxxxx,TamSx3("FE_NROCERT")[1],""),"R",c22xxxxx})
			EndIf
			RecLock("SFE",.T.)
			FE_FILIAL	:=	xFilial("SFE")
			FE_NROCERT	:=	c2gxxxxx
			FE_EMISSAO  :=	dDataBase
			FE_FORNECE  :=	c2mxxxxx
			FE_LOJA     :=	cKxxx
			FE_TIPO     :=	"R"
			FE_ORDPAGO  :=	c22xxxxx
			FE_PARCELA	:=	c1oxxxxx
			FE_NFISCAL 	:=	a1yxx[_R2LXX][nX][1]
			FE_SERIE	:=	a1yxx[_R2LXX][nX][2]
			FE_VALBASE	:=	a1yxx[_R2LXX][nX][3]
			FE_VALIMP	:=	a1yxx[_R2LXX][nX][4]
			FE_PORCRET	:=	a1yxx[_R2LXX][nX][5]
			FE_RETENC	:=	a1yxx[_R2LXX][nX][6]
			FE_ALIQ		:=	a1yxx[_R2LXX][nX][9]
			MsUnLock()

			RecLock("SEK",.T.)
			SEK->EK_FILIAL  := xFilial("SEK")
			SEK->EK_TIPODOC := "RG" //Retencion Generada
			SEK->EK_NUM     := c2gxxxxx
			SEK->EK_TIPO    := "IR-"
			SEK->EK_EMISSAO	:= dDataBase
			SEK->EK_VLMOED1 := a1yxx[_R2LXX][nX][6]
			SEK->EK_VALOR   := a1yxx[_R2LXX][nX][6]
			SEK->EK_SALDO   := a1yxx[_R2LXX][nX][6]
			SEK->EK_VENCTO  := dDataBase
			SEK->EK_FORNECE := c2mxxxxx
			SEK->EK_LOJA    := cKxxx
			SEK->EK_MOEDA	:= StrZero(1,TamSx3("EK_MOEDA")[1]) //"01"
			SEK->EK_ORDPAGO := c22xxxxx
			SEK->EK_DTDIGIT := dDataBase
			If FieldPos("EK_FORNEPG")>0
		   		SEK->EK_FORNEPG:= c2mxxxxx
			Endif
			If FieldPos("EK_LOJAPG")>0
	   			SEK->EK_LOJAPG:= cKxxx
			Endif
			If SEK->(FieldPos("EK_NATUREZ"))>0
			   SEK->EK_NATUREZ:= c1txxxxxx
			Endif
			If SEK->(FieldPos("EK_NROCERT")) > 0
			   SEK->EK_NROCERT:= c2gxxxxx
			Endif
			FPxxxxxxxx()
			MsUnlock()
			a1exxxxx[1]	-=	SEK->EK_VALOR
			If lZxxxxxxx
				ExecBLock("A085ARET",.F.,.F.,"IRI")
			Endif
		EndIf
	Next
EndIf

Return a8xxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ G2xxxxx    ºAutor  ³Microsiga           º Data ³    /  /   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Pega os numeros de certificados de retencao                 º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function G2xxxxx(c5hxxxxx,c7xxxx,l2cxxx)
Local c2gxxxxx   := ""
Local n5ixxxxx   := 0
Local a5vxxxx    := {}
Local n3lxxxxxxx := GetSx3Cache("FE_NROCERT", "X3_TAMANHO")

DEFAULT l2cxxx	:=	.T.

	If l2cxxx
		n5ixxxxx :=	Ascan(aCxxxx,{|x| X[1] == c7xxxx } )
	Endif

	If n5ixxxxx > 0
		Return  aCxxxx[n5ixxxxx][2]
	Endif

	If AllTrim(c5hxxxxx) $ "IGV"
		c2gxxxxx := SAxxxxxxx(c5hxxxxx,n3lxxxxxxx) //Conforme orientação da SUNAT, crio um registro de numeração para cada filial dessa forma, cada filial pode gerar o recibo com sequencial próprio
	Else
		a5vxxxx := FwGetSX5("99", c5hxxxxx)
		IF Len(a5vxxxx) == 0 //Caso no existe el registro estándar en la tabla SX5 para el impuesto especificado, se crea un registro nuevo
			c2gxxxxx := StrZero(1,n3lxxxxxxx)
		Else
			c2gxxxxx := StrZero(Val(a5vxxxx[1][4])+1,n3lxxxxxxx)
		EndIf
		FwPutSX5(, "99", c5hxxxxx, c2gxxxxx, c2gxxxxx, c2gxxxxx, c2gxxxxx)
	EndIf

	AAdd(aCxxxx,{c7xxxx,c2gxxxxx})

Return c2gxxxxx

/*/{Protheus.doc} SAxxxxxxx
Función utilizada obtener el certificado para SUNAT por filial logeada
@author 	carlos.espinoza
@since 		06/2025
@version	12.1.2210 / Superior
Parametros
	c5hxxxxx    - caracter - Impuesto
@Return 
	c2gxxxxx    - caracter - Certificado para SUNAT
	n3lxxxxxxx - numérico - Tamaño del campo FE_NROCERT
/*/
Function SAxxxxxxx(c5hxxxxx,n3lxxxxxxx)
Local a15x 		:= {}
Local a2dxxx 	:= {}
Local c2gxxxxx	:= ""
Local a10xx		:= GetArea()

Default c5hxxxxx := ""
Default n3lxxxxxxx := 0

	DbSelectArea("SX5")
	SX5->(DbSetOrder(1)) //X5_FILIAL+X5_TABELA+X5_CHAVE
	If !SX5->(MsSeek(cFilAnt+"99"+c5hxxxxx,.F.)) //Se crea el certificado en caso de no existir para la Filial logeada
		c2gxxxxx       		:= '00000001'
		RecLock("SX5", .T.)               
		SX5->X5_TABELA 		:= "99"
		SX5->X5_FILIAL 		:= cFilAnt
		SX5->X5_CHAVE  		:= c5hxxxxx
		SX5->X5_DESCRI 		:= c2gxxxxx
		SX5->X5_DESCSPA 	:= c2gxxxxx
		SX5->X5_DESCENG 	:= c2gxxxxx
		SX5->(MsUnLock())
	Else
		c2gxxxxx := StrZero(Val(X5DESCRI())+1,n3lxxxxxxx) //Se actualiza el certificado a la numeración consecutiva
		If mv_par14 == 1
			aAdd(a2dxxx,{1,STR0253,c2gxxxxx,,,,,60,.T.})
			If Parambox(a2dxxx,STR0252,@a15x,,,.T.,,,,,.F.,.F.)
				c2gxxxxx := a15x[1]
			EndIf
		EndIf
		Reclock("SX5",.F.)
		SX5->X5_DESCRI  := c2gxxxxx
		SX5->X5_DESCSPA := c2gxxxxx
		SX5->X5_DESCENG := c2gxxxxx
		SX5->(MsUnLock())
	EndIf

	SX5->(DbCloseArea())
	RestArea(a10xx)

Return c2gxxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a085aZeraRetºAutor  ³Bruno Sobieski      º Data ³  07/29/01 º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Zera os valores de retencoes cuando é mudado algum dado que º±±
±±º          ³determina que as retencoes devem ser recalculadas           º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx (Argentina)                                       º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A9xxxxxxxxxx(n2cxxxx,n3dxxxx,n1nxxx,n3zxxxxx,n5wxxxx,n3gxxxx,;
o3bxxxx,o3lxxxx,o1mxxx,o40xxxxx,o3vxxxxx,o3nxxxx,n1pxxx,o1qxxx,n3fxxxx,o3oxxxx,o3mxxxx,n3exxxx,o3qxxxx,n3ixxxx)
n2cxxxx		:=	0
n1nxxx		:=	0
n3dxxxx		:=	0
n3zxxxxx    :=  0
n3fxxxx    	:=  0
n1pxxx    	:=  0
n3wxxxxx    :=  0
n3gxxxx 	:=  0
If l1cxx .and. cPaisLoc  == "URU"
n47xxxx		:= n47xxxxx - ((n47xxxxx * n49xxxxx) /100)
Else
n47xxxx		:=	n47xxxxx - n48xxxxx
EndIf
If cPaisLoc=="ARG"
	o3bxxxx:Refresh()
	o1mxxx:Refresh()
	o3lxxxx:Refresh()
	o3vxxxxx:Refresh()
	o3nxxxx:Refresh()
	o3mxxxx:Refresh()
Endif
If cPaisLoc $ "URU|BOL"
	o40xxxxx:Refresh()
	o1qxxx:Refresh()
Endif
If cPaisLoc == "PTG"
	o3oxxxx:Refresh()
	o3bxxxx:Refresh()
Endif

If cPaisLoc == "PER"
	n3ixxxx := 0
Endif

o46xxxxx:Refresh()
o46xxxx:Refresh()
l48xxxx	:=	.F.

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºProgram   ³A085AORDPGºAuthor ³Microsiga           º Date ³  08/02/01   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Atualiza os contadores de ordem de pago e a marca de selecaoº±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUse       ³ AP5                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function aKxxxxxxxx()

aGxxxx[o5xx:nAt,H26X] := aGxxxx[o5xx:nAt,H26X] * -1

n29xxxxxxx:=n29xxxxxxx+aGxxxx[o5xx:nAt,H26X]
n28xxxxxxx:=n28xxxxxxx+(aGxxxx[o5xx:nAt,H5CXXXXXX]*aGxxxx[o5xx:nAt,H26X])
If aGxxxx[o5xx:nAt,H5EXXXXXX] ==0
	Alert(STR0257)
	aGxxxx[o5xx:nAt,H26X] := -1
EndIf

o2axxxxxxx:Refresh()
o2bxxxxxxx:Refresh()

SysRefresh()

Return

//----------------------------------------------------------
Static Function E3xxxxx()

o4lxxxx:ColPos := 1
lEditCell(@a4rxxxxx,o4lxxxx,a4rxxxxx[o4lxxxx:nAT][3],2)
a4rxxxxx[o4lxxxx:nAT][2] := o4lxxxx:Aarray[o4lxxxx:nAT][2]

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F3xxxxxx  ºAutor  ³Sergio S. Fuzinaka  ºFecha ³  20/01/03   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Validacion de proveedores Observados por DGI - MarkBrowse   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³F0xxxxxx()                                                  º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F3xxxxxx(l16x)
Local a10xx     := GetArea()
Local lOxx      := .T.
Local l4bxxxxxx := (SA2->(FieldPos("A2_IVRVCOB")) > 0 .And. SA2->(FieldPos("A2_IVPCCOB")) > 0)

// Executa PE para validacao da MarkBrowse...
If ExistBlock("A085MRKB")
	lOxx := ExecBLock("A085MRKB",.F.,.F.,l16x)
Endif

If l4bxxxxxx
	If lOxx
		dbSelectArea( "SA2" )
		dbSetOrder ( 1 )
		If !Empty(xFilial("SA2")) .And. lExxxx .And. xFilial("SF1") == xFilial("SA2")
			dbSeek( SE2->E2_MSFIL + SE2->E2_FORNECE + SE2->E2_LOJA, .F. )
		Else
			dbSeek( xFilial( "SA2" ) + SE2->E2_FORNECE + SE2->E2_LOJA, .F. )
		Endif
		If !SA2->( Found() )
			MsgStop( OemToAnsi(STR0146) )
			lOxx := .F.
		Else
			If lOxx .And. !Empty(SA2->A2_IVRVCOB) .And. SA2->A2_IVRVCOB < dDataBase
				MsgAlert( OemToAnsi(STR0146) + CRLF + CRLF + ;
				OemToAnsi(STR0147) )
				lOxx := .F.
			EndIf
		EndIf
	Endif

Endif

If lOxx .and. !l16x
	If !Empty(xFilial("SA2")) .And. lExxxx .And. xFilial("SF1") == xFilial("SA2")
		lOxx := dbSeek( SE2->E2_MSFIL + SE2->E2_FORNECE + SE2->E2_LOJA, .F. )
	Else
		lOxx:=ExistCpo("SA2",SE2->E2_FORNECE + SE2->E2_LOJA)
	Endif
ElseIf lOxx .And. FieldPos("A2_MSBLQL")>0
	lOxx:= Iif(SA2->A2_MSBLQL == "1",.F.,.T.)
EndIf
RestArea( a10xx )

Return( lOxx )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F4xxxxxx  ºAutor  ³Sergio S. Fuzinaka  ºFecha ³  20/01/03   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Validacion de proveedores Observados por DGI - MsGet        º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³F0xxxxxx()                                                  º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F4xxxxxx(c2mxxxxx,cKxxx)

Local a10xx     := GetArea()
Local lOxx      := .T.
Local l4bxxxxxx := (SA2->(FieldPos("A2_IVRVCOB")) > 0 .And. SA2->(FieldPos("A2_IVPCCOB")) > 0)

// Executa PE validacao do MsGet
If ExistBlock("A085VFOR")
	lOxx := ExecBlock("A085VFOR",.F.,.F.,{c2mxxxxx,cKxxx})
Endif

If l4bxxxxxx

	If lOxx
		dbSelectArea( "SA2" )
		dbSetOrder ( 1 )
		dbSeek( xFilial( "SA2" ) + c2mxxxxx + cKxxx, .F. )
		If !SA2->( Found() )
			MsgStop( OemToAnsi(STR0147) )
			lOxx := .F.
		Else
			If SA2->A2_PORIVA < 100.00 .And. (Empty(SA2->A2_IVPCCOB) .Or. Dtos(SA2->A2_IVPCCOB) < Dtos(dDataBase))
				MsgAlert( OemToAnsi(STR0155) + CRLF + CRLF + ; //"La fecha de validad para la reducción del porcentaje de la retención del IVA del proveedor ya se ha vencido. "
				OemToAnsi(STR0147) )
				lOxx := .F.
			EndIf

			If lOxx .And. !Empty(SA2->A2_IVRVCOB) .And. SA2->A2_IVRVCOB < dDataBase
				MsgAlert( OemToAnsi(STR0146) + CRLF + CRLF + ;
				OemToAnsi(STR0147) )
				lOxx := .F.
			EndIf
		EndIf
	Endif

Endif

RestArea( a10xx )

Return( lOxx )

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° CalcRetIRIC° Autor ° Julio Cesar         ° Data ° 22.01.03 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes de IRIC.                        °°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° F0xxxxxx                                                   °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/
Static Function C3xxxxxxxxx(cAxxxxx,nWxxxx,nYxxxx)
Local n47xxxxx := 0
Local a5jxxxxx := {}
Local l2qxxxxx:=.T.
Local l5kxxxxx	:=.F.
Local a10xx:=GetArea()
Local n2exxx := 0
Local n2fxxx := 0
Local n2vxxxxx := 0
Local n5yxxxx := 0
Local n5zxxxx := 0
Local nI
DEFAULT nWxxxx := 1

If ExistBlock("F0851IMP")
	l2qxxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"IRIC"})
EndIf
If cPaisLoc == "PAR"
	a1hxxxxx:=GetArea()
	dbSelectArea("SF1")
	dbSetOrder(1)
	dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
	 a10xx:=GetArea()
	dbSelectArea("SD1")
	SD1->(DbSetOrder(1))
	SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
	Do while xFilial("SD1")==SD1->D1_FILIAL.And.SF1->F1_DOC==SD1->D1_DOC.AND.;
	SF1->F1_SERIE==SD1->D1_SERIE.AND.SF1->F1_FORNECE==SD1->D1_FORNECE;
	.AND.SF1->F1_LOJA==SD1->D1_LOJA.AND.!SD1->(EOF())
		a2rxxxx := TesImpInf(SD1->D1_TES)
		For nI := 1 To Len(a2rxxxx)
			If "RIR"$Trim(a2rxxxx[nI][01]) .Or. "R15"$Trim(a2rxxxx[nI][01])
				n2fxxx:=SD1->(FieldGet(FieldPos(a2rxxxx[nI][02])))
				n5yxxxx:=SD1->(FieldGet(FieldPos(a2rxxxx[nI][07])))
				n5zxxxx := SD1->(FieldGet(FieldPos(a2rxxxx[nI][10])))
				n2exxx += n2fxxx
				n2vxxxxx += n5yxxxx
			Endif
		Next
	 SD1->(DbSkip())
	Enddo

	nMxxx := Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,5)/xMoeda(se2->e2_valor,SE2->E2_MOEDA,1,,5),3)
	n2vxxxxx :=	n2vxxxxx * nMxxx
	nTotImpIR := n2exxx * nMxxx
	RestArea(a10xx)

	If AllTrim(SF1->F1_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
				xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
				SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA

				AAdd(a2ixxx,array(9))
				a2ixxx[Len(a2ixxx)][1] := SF1->F1_DOC         		//FE_NFISCAL
				a2ixxx[Len(a2ixxx)][2] := SF1->F1_SERIE       		//FE_SERIE
				a2ixxx[Len(a2ixxx)][3] := Round(xMoeda(n2vxxxxx,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))* nWxxxx	//FE_VALBASE
				a2ixxx[Len(a2ixxx)][4] := Round(xMoeda(nTotImpIR,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))* nWxxxx	//FE_VALIMP
				a2ixxx[Len(a2ixxx)][5] := SA2->A2_PORIVA
				a2ixxx[Len(a2ixxx)][6] := a2ixxx[Len(a2ixxx)][4]
				a2ixxx[Len(a2ixxx)][7] := SE2->E2_VALOR
				a2ixxx[Len(a2ixxx)][8] := SE2->E2_EMISSAO
				a2ixxx[Len(a2ixxx)][9] := n5zxxxx
	EndIf
	RestArea(a1hxxxxx)
//+---------------------------------------------------------------------+
//° Obter Impostos somente qdo a Empresa Usuario for Agente de Retençäo.°
//+---------------------------------------------------------------------+
ElseIf Subs(cAxxxxx,1,1) == "S" .And. SA2->(FieldPos("A2_RETIRIC")) > 0 .And. SA2->(FieldPos("A2_PORIRIC")) > 0 .And. l2qxxxxx
	SA2->( dbSetOrder(1) )
	If !Empty(xFilial("SA2")) .And. lExxxx .And. xFilial("SF1") == xFilial("SA2")
		SA2->( dbSeek(SE2->E2_MSFIL+SE2->E2_FORNECE+SE2->E2_LOJA) )
	Else
		SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o fornecedor retem IRIC e se e estrangeiro              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SA2->A2_RETIRIC == "1" .And. SA2->A2_TIPO == "3"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula a retencao.                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		n47xxxxx := Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1))

		AAdd(a5jxxxxx,array(8))
		a5jxxxxx[Len(a5jxxxxx)][1] := SE2->E2_NUM      //FE_NFISCAL
		a5jxxxxx[Len(a5jxxxxx)][2] := SE2->E2_PREFIXO  //FE_SERIE
		a5jxxxxx[Len(a5jxxxxx)][3] := n47xxxxx*nWxxxx	//FE_VALBASE
		a5jxxxxx[Len(a5jxxxxx)][4] := n47xxxxx*nWxxxx  //FE_VALIMP
		a5jxxxxx[Len(a5jxxxxx)][5] := SA2->A2_PORIRIC  //FE_PORCRET
		a5jxxxxx[Len(a5jxxxxx)][6] := (a5jxxxxx[Len(a5jxxxxx)][4]*(SA2->A2_PORIRIC/100))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Generar Titulo de Impuesto no Contas a Pagar.                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		a5jxxxxx[Len(a5jxxxxx)][7] := SE2->E2_VALOR
		a5jxxxxx[Len(a5jxxxxx)][8] := SE2->E2_EMISSAO
	EndIf
EndIf

Return a5jxxxxx

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° CalcRetSUSS° Autor ° Julio Cesar         ° Data ° 30.01.03 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes de SUSS                         °°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° F0xxxxxx                                                   °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³Fa085AcRe2ºAutor  ³Microsiga           º Data ³  10/17/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Acumula os valores base de calculo de retencao por Conceito.º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ Fina085,F0xxxxxx                                           º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FLxxxxxxxx(a3dxxxxxxx,nWxxxx,nYxxxx,a2fxxxxxxx,l1x,l1dxxxxx)
Local n2lxxxx
Local n2vxxxxxxx
Local n32xxxxx
Local n2fxxxxxx
Local n4mxxxx,cQxxx
Local nX,nY,n18xxx   := 1
Local a1exxxx	:=	{}
Local a2gxxxxxxx	:=	{}
Local l5lxxxxx := .T.
Local n2qxxxxxx:=0
Local nI:=1
Local a2rxxxx := {}
DEFAULT nWxxxx	:=	-1
DEFAULT l1x		:=	.F.
DEFAULT l1dxxxxx := .F.

If lBxxxx == Nil
	lBxxxx := (GetNewPar("MV_RETPA","N") == "S")
EndIf

//+----------------------------------------------------------------+
//° Obter o Valor do Imposto e Base baseando se no rateio do valor °
//° do titulo pelo total da Nota Fiscal.                           °
//+----------------------------------------------------------------+
If ExistBlock("F0851IMP")
	l5lxxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"GN2"})
EndIf

If l5lxxxxx
	If SE2->E2_TIPO $ MVPAGANT .And. lBxxxx
		nRatPa	:=	(nYxxxx/SE2->E2_VALOR)
		//Procurar no SFE qual foi a base utilizada para calculo da retencao
		DbSelectArea("SFE")
		DbSetOrder(2)
		If MsSeek(xFilial("SFE")+ Substr(SE2->E2_NUM,1,Len(SFE->FE_ORDPAGO))+"G")
			For nY := 1 To Len(a2fxxxxxxx)
				n4mxxxx:=ASCAN(a2gxxxxxxx,{|x| x[1]==a2fxxxxxxx[nY][5] .And. x[3]==''.And. x[4] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3] .And. If(lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2"),x[5] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][6],.T.)})
				If n4mxxxx<>0
					a2gxxxxxxx[n4mxxxx][2]+= SFE->FE_VALBASE *nRatPA * a2fxxxxxxx[nY][4]  * nWxxxx
				Else
					Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],SFE->FE_VALBASE * nRatPA * a2fxxxxxxx[nY][4]* nWxxxx,'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3]})
				Endif
			Next
		Endif
	Else
	If !l1x
		dbSelectArea("SF2")
		dbSetOrder(1)
		If lExxxx
			dbSeek(SE2->E2_MSFIL+(SE2->E2_NUM)+(SE2->E2_PREFIXO)+(SE2->E2_FORNECE)+SE2->E2_LOJA)
		Else
			dbSeek(xFilial("SF2")+(SE2->E2_NUM)+(SE2->E2_PREFIXO)+(SE2->E2_FORNECE)+SE2->E2_LOJA)
		EndIf
		While Alltrim(SF2->F2_ESPECIE)<>Alltrim(SE2->E2_TIPO).And.!Eof()
			SF2->(DbSkip())
			Loop
		Enddo
	Endif

	If !l1x .And. Alltrim(SF2->F2_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
		Iif(lExxxx,SF2->F2_MSFIL,xFilial("SF2"))+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
		F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA

		n18xxx      := Max(SF2->F2_MOEDA,1)

		If cPaisLoc<>"ARG"
			n2lxxxx := 1
		else
			n2lxxxx     := SF2->F2_VALMERC / SF2->F2_VALBRUT
		Endif

		n2vxxxxxxx	:= ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) / Round(xMoeda(SF2->F2_VALBRUT,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) )
		n32xxxxx 	:= ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) * n2lxxxx )
		If SF2->F2_FRETE > 0
			MV_FRETLOC := GetNewPar("MV_FRETLOC","IVA162GAN06")
			cQxxx   := Alltrim(Subs( MV_FRETLOC, At("N",MV_FRETLOC)+1))
			n4mxxxx := ASCAN(a1exxxx,{|x| x[1]==cQxxx.And.x[3]==''})
			If n4mxxxx<>0
				a1exxxx[n4mxxxx][2]:=a1exxxx[n4mxxxx][2]+((Round(xMoeda(SF2->F2_FRETE,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx) * nWxxxx)
			Else
				Aadd(a1exxxx,{cQxxx,(Round(xMoeda(SF2->F2_FRETE,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx)*nWxxxx,''})
			Endif
		EndIf
		If SF2->F2_DESPESA >  0
			MV_GASTLOC  := GetNewPar("MV_GASTLOC","IVA112GAN06")
			cQxxx   := Alltrim(Subs( MV_GASTLOC, At("N",MV_GASTLOC)+1))
			n4mxxxx := ASCAN(a1exxxx,{|x| x[1]==cQxxx.And.x[3]==''})
			If n4mxxxx<>0
				a1exxxx[n4mxxxx][2]:=a1exxxx[n4mxxxx][2]+(Round(xMoeda(SF2->F2_DESPESA,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx)*nWxxxx
			Else
				Aadd(a1exxxx,{cQxxx,(Round(xMoeda(SF2->F2_DESPESA,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx) * nWxxxx,''})
			Endif
		EndIf

		SD2->(DbSetOrder(3))
		If lExxxx
			SD2->(DbSeek(SD2->D2_MSFIL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
		Else
			SD2->(DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
		EndIf
		If SD2->(Found())
			Do while Iif(lExxxx,SD2->D2_MSFIL,xFilial("SD2"))==SD2->D2_FILIAL.And.SF2->F2_DOC==SD2->D2_DOC.AND.;
				SF2->F2_SERIE==SD2->D2_SERIE.AND.SF2->F2_CLIENTE==SD2->D2_CLIENTE;
				.AND.SF2->F2_LOJA==SD2->D2_LOJA.And.!SD2->(EOF())

				IF AllTrim(SD2->D2_ESPECIE)<>AllTrim(SE2->E2_TIPO)
					SD2->(DbSkip())
					Loop
				Endif
					a2rxxxx := TesImpInf(SD2->D2_TES)
					SFF->(DbSetOrder(2))
					If SFF->(Dbseek(xfilial("SFF")+Pad(SF2->F2_SERIE,len(SFF->FF_ITEM))) )  .and. Round(xMoeda(SF2->F2_VALMERC,SF2->F2_MOEDA,1,,,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) > SFF->FF_FXDE
						n2qxxxxxx:= 0
						If SFF->(FieldPos("FF_INCIMP")) > 0
							For nI := 1 To Len(a2rxxxx)
					  			If(Trim(a2rxxxx[nI][01])$ SFF->FF_INCIMP)
									If a2rxxxx[nI][03] <> "3"
										n2qxxxxxx+=SD2->(FieldGet(FieldPos(a2rxxxx[nI][02])))
									EndIf
								EndIf
							Next nI
                        EndIf
			  		 	n4mxxxx:=ASCAN(a1exxxx,{|x| x[1]==Pad(SF2->F2_SERIE,len(SFF->FF_ITEM))} )
						If n4mxxxx<>0
							a1exxxx[n4mxxxx][2]:=a1exxxx[n4mxxxx][2]+(Round(xMoeda((SD2->D2_TOTAL+n2qxxxxxx),SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx)
						Else
							Aadd(a1exxxx,{Pad(SF2->F2_SERIE,len(SFF->FF_ITEM)),Round(xMoeda((SD2->D2_TOTAL+n2qxxxxxx),SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx,''})
						Endif
					Else
					SB1->(DbSetOrder(1))
					SB1->(DbSeek(Iif(lExxxx .And. !Empty(xFilial("SB1")),SD2->D2_MSFIL,xFilial("SB1")) + SD2->D2_COD))
					If SB1->(Found()) .And. ((!l1dxxxxx .And. !Empty(SB1->B1_CONCGAN)) .Or. (SB1->(FieldPos("B1_CMONGAN"))>0 .And. !Empty(SB1->B1_CMONGAN) .And. l1dxxxxx))
						cConc2	:=	''
						If SB1->(FieldPos('B1_CONGANI'))>0 .AND.SB1->B1_CONCGAN=='02'
			              	cConc2	:=	SB1->B1_CONGANI
						Endif

						a3gxxxxx:=GetArea()
						a37xxxxx:=SFF->(GetArea())
						dbSelectArea("SFF")
						dbSetOrder(2)
						If dbSeek(xFilial("SFF")+Iif(l1dxxxxx .And. SB1->(FieldPos("B1_CMONGAN"))>0,SB1->B1_CMONGAN,SB1->B1_CONCGAN)+'GAN')
							n2qxxxxxx:= 0
							If SFF->(FieldPos("FF_INCIMP")) > 0
								For nI := 1 To Len(a2rxxxx)
			  						If(Trim(a2rxxxx[nI][01])$ SFF->FF_INCIMP)
										If a2rxxxx[nI][03] <> "3"
									   		n2qxxxxxx+=SD2->(FieldGet(FieldPos(a2rxxxx[nI][02])))
										EndIf
									EndIf
								Next nI
						   EndIf
						Endif

						RestArea(a3gxxxxx)
						SFF->(RestArea(a37xxxxx))

						n4mxxxx:=ASCAN(a1exxxx,{|x| x[1]==SB1->B1_CONCGAN .And. x[3]==cConc2})

						If n4mxxxx<>0
							a1exxxx[n4mxxxx][2]:=a1exxxx[n4mxxxx][2]+((Round(xMoeda(SD2->D2_TOTAL,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx) * nWxxxx)
						Else
							Aadd(a1exxxx,{Iif(l1dxxxxx .And. SB1->(FieldPos("B1_CMONGAN"))>0,SB1->B1_CMONGAN,SB1->B1_CONCGAN),(Round(xMoeda(SD2->D2_TOTAL,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx ) * nWxxxx,cConc2})
						Endif
					Else

							For nY := 1 To Len(a2fxxxxxxx)
								n4mxxxx:=ASCAN(a2gxxxxxxx,{|x| x[1]==a2fxxxxxxx[nY][5] .And. x[3]==''.And. x[4] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3] .And. If(lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2"),x[5] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][6],.T.)})
								If n4mxxxx<>0
									a2gxxxxxxx[n4mxxxx][2]+= (Round(xMoeda((SD2->D2_TOTAL+n2qxxxxxx),SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) 	* n2vxxxxxxx) * a2fxxxxxxx[nY][4]  * nWxxxx
								Else
									If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
										Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],n32xxxxx*a2fxxxxxxx[nY][4]* nWxxxx,'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3],a2fxxxxxxx[nY,6]})
								    Else
										Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],n32xxxxx*a2fxxxxxxx[nY][4]* nWxxxx,'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3]})
									Endif
								Endif
							Next
						Endif
					EndIf
					SD2->(DbSkip())
				Enddo
			Else
				For nY := 1 To Len(a2fxxxxxxx)
					n4mxxxx:=ASCAN(a2gxxxxxxx,{|x| x[1]==a2fxxxxxxx[nY][5] .And. x[3]==''.And. x[4] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3] .And. If(lExxxx .And. !Empty(xFilial("SA2")),x[5] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][6],.T.)})
					If n4mxxxx<>0
						a2gxxxxxxx[n4mxxxx][2]+= n32xxxxx * a2fxxxxxxx[nY][4]  * nWxxxx
					Else
						If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
							Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],(n32xxxxx+n2qxxxxxx)*a2fxxxxxxx[nY][4]* nWxxxx,'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3],a2fxxxxxxx[nY][6]})
						Else
							Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],(n32xxxxx+n2qxxxxxx)*a2fxxxxxxx[nY][4]* nWxxxx,'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3]})
						Endif
					Endif
				Next
			Endif
		Else
			If l1x
				n32xxxxx	 := nYxxxx
			Else
				n32xxxxx	 := Iif( lBxxxx,Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)),0)
			Endif
			For nY := 1 To Len(a2fxxxxxxx)

				a3gxxxxx:=GetArea()
				a37xxxxx:=SFF->(GetArea())
				dbSelectArea("SFF")
				dbSetOrder(2)
				If dbSeek(xFilial("SFF")+a2fxxxxxxx[nY][5]+'GAN')
					n2qxxxxxx:= 0
					nVlrTotIt:=0
					If SFF->(FieldPos("FF_INCIMP")) > 0
						For nI := 1 To Len(a2rxxxx)
							If(Trim(a2rxxxx[nI][01])$ SFF->FF_INCIMP)
									If a2rxxxx[nI][03] <> "3"
								   		n2qxxxxxx+=SD2->(FieldGet(FieldPos(a2rxxxx[nI][02])))
									EndIf
							EndIf
						Next nI
			   		EndIf
				Endif

			RestArea(a3gxxxxx)
			SFF->(RestArea(a37xxxxx))

				n4mxxxx:=ASCAN(a2gxxxxxxx,{|x| x[1]==a2fxxxxxxx[nY][5] .And. x[3]==''.And. x[4] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3] .And. If(lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2"),x[5] == a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][6],.T.)})
				If n4mxxxx<>0
					a2gxxxxxxx[n4mxxxx][2]+= (n32xxxxx+n2qxxxxxx) * a2fxxxxxxx[nY][4]  * nWxxxx
				Else
					If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
						Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],(n32xxxxx+n2qxxxxxx)*a2fxxxxxxx[nY][4]* nWxxxx,'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3],a2fxxxxxxx[nY][6]})
					Else
						Aadd(a2gxxxxxxx,{a2fxxxxxxx[nY][5],(n32xxxxx+n2qxxxxxx)*a2fxxxxxxx[nY][4]* nWxxxx,'',a2fxxxxxxx[nY][2]+a2fxxxxxxx[nY][3]})
					Endif
				Endif
			Next
		EndIf
	Endif
	//Faz o rateio dos condominos
	For nY	:=	1	To Len(a1exxxx)
		For nX:= 1 To Len(a2fxxxxxxx)
			If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
				AAdd(a2gxxxxxxx,{a1exxxx[nY][1],a1exxxx[nY][2]*a2fxxxxxxx[nX][4],a1exxxx[nY][3],a2fxxxxxxx[nX][2]+a2fxxxxxxx[nX][3],a2fxxxxxxx[nY][6]})
			Else
				AAdd(a2gxxxxxxx,{a1exxxx[nY][1],a1exxxx[nY][2]*a2fxxxxxxx[nX][4],a1exxxx[nY][3],a2fxxxxxxx[nX][2]+a2fxxxxxxx[nX][3] })
			Endif
		Next
	Next

	//Distribue os acumulados ja rateados no array de acumulados total
	For nY := 1 TO Len(a2gxxxxxxx)
		n4mxxxx   := ASCAN(a3dxxxxxxx,{|x|  x[1]+x[3]+x[4] == a2gxxxxxxx[nY][1]+a2gxxxxxxx[nY][3]+a2gxxxxxxx[nY][4] })
		If n4mxxxx<>0
			a3dxxxxxxx[n4mxxxx][2]	+= a2gxxxxxxx[nY][2]
		Else
			Aadd(a3dxxxxxxx,aClone(a2gxxxxxxx[nY]))
		Endif
	Next
EndIf
Return

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° CMxxxxxxxx ° Autor ° Jose Lucas          ° Data ° 25.06.98 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes sobre IVA.                      °°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° PAGO007                                                    °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/
Static Function CMxxxxxxxx(cAxxxxx,nWxxxx,nYxxxx,nMxxx)
Local a21xxxx  := {}
Local a22xxxx  := {}
Local a4cxxxxxx := {}
Local a23xxxx 	:= {}
Local a2oxxxxx 	:= {}
Local n24xxxx
Local cQxxx
Local oRxxx
Local n14xxx
Local n25xxxx    := 0
Local n2sxxxxxxx := 0
Local c2jxxxxxx  := ""
Local c3mxxxxxxx := ""
Local c3nxxxxxxx := ""
Local l2axxxx	 := .F.
Local l2txxxxxxx	:= .T.
Local l2kxxxxxx   :=	.F.
Local l27xxxx	:=.F.
Local l2qxxxxx := .T.
Local l28xxxx := .F.
Local l2rxxxxx:=.F.
Local l2pxxxxx	:= GetNewPar("MV_GRETIVA","N") == "S"
Local l2lxxxxxx:=.F.
Local  nI := 1
Local nX := 0
Local n2uxxxxx:=0
Local n2vxxxxx:=0
Local n2bxxxx:=0
Local l2dxxxx :=.T.
Local n60xxxx := 0
Local n2cxxxx:= 0
Local n2fxxxx:=0
Local n5mxxxxx := 0
Local l2wxxxxx := .T.
Local l29xxxx  := .F.
Local l2sxxxxx := .F.
Local c26xxxx	:= ""
Local xY 	:= 0
Local c2jxxxx	:= ""
Local a2kxxxx := {}
Local nTxxx		:= 0
Local l1bxxxx := .F.
Local a30xxxxx := {}
DEFAULT nWxxxx	:=	-1
DEFAULT nMxxx := 1

//+---------------------------------------------------------------------+
//° Obter Impostos somente qdo a Empresa Usuario for Agente de Retençäo.°
//+---------------------------------------------------------------------+
dbSelectArea("SF2")
dbSetOrder(1)
If lExxxx
	SF2->(dbSeek(SE2->E2_MSFIL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA))
Else
	SF2->(dbSeek(xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA))
EndIf

l27xxxx := Iif(Alltrim(SF2->F2_SERIE) == "M",.T.,.F.)
l2sxxxxx := Subs(cAxxxxx,2,1) == "N"
If(SF2->(FieldPos("F2_TPNFEXP"))>0 .And. SFF->(FieldPos("FF_VLRLEX"))>0 .And. SFF->(FieldPos("FF_ALIQLEX"))>0 .And.  SF2->F2_TPNFEXP=="1")  //1 - Exportador 2- Normal
	l2lxxxxxx:=.T.
EndIf
If ExistBlock("F0851IMP")
	l2qxxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"IV2"})
EndIf

// Tratamento do Reproweb - Situação igual a 0 não deve reter Resolución General ( AFIP) 2226/07
SA2->( dbSetOrder(1) )
If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
	SA2->(DbSeek(SE2->E2_MSFIL+SE2->E2_FORNECE+SE2->E2_LOJA) )
Else
	SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )
Endif

If SA2->(FieldPos("A2_SITU")>0) .and. Alltrim(SA2->A2_SITU)$("0")
	l2dxxxx:=.F.
EndIf

If cPaisLoc == "PTG"
	SA2->( dbSetOrder(1) )
	SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fornecedor ? Reter IVA                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SA2->A2_RETIVA == "1"

		While Alltrim(SF2->F2_ESPECIE)<>AllTrim(SE2->E2_TIPO).And.!EOF()
			SF2->(DbSkip())
			Loop
		Enddo

		If AllTrim(SF2->F2_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
			xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
			F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA

			n2vxxxxx:=SF2->F2_BASIMP1+SF2->F2_BASIMP3+SF2->F2_BASIMP4+SF2->F2_BASIMP5+SF2->F2_BASIMP6
			n2bxxxx:=SF2->F2_VALIMP1+SF2->F2_VALIMP3+SF2->F2_VALIMP4+SF2->F2_VALIMP5+SF2->F2_VALIMP6

			AAdd(a22xxxx,array(8))
			a22xxxx[Len(a22xxxx)][1] := SF2->F2_DOC         		//FE_NFISCAL
			a22xxxx[Len(a22xxxx)][2] := SF2->F2_SERIE       		//FE_SERIE
			a22xxxx[Len(a22xxxx)][3] := Round(xMoeda(n2vxxxxx,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALBASE
			a22xxxx[Len(a22xxxx)][4] := Round(xMoeda(n2bxxxx,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALIMP
			a22xxxx[Len(a22xxxx)][5] := 100
			a22xxxx[Len(a22xxxx)][6] := a22xxxx[Len(a22xxxx)][4]
			a22xxxx[Len(a22xxxx)][7] := SE2->E2_VALOR
			a22xxxx[Len(a22xxxx)][8] := SE2->E2_EMISSAO
		Endif
	Endif
ElseIf (Subs(cAxxxxx,2,1) == "S" .Or. l27xxxx .Or. l2sxxxxx)  .And.  l2qxxxxx  .And.  l2dxxxx
	SA2->( dbSetOrder(1) )
	If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
		SA2->( dbSeek(SE2->E2_MSFIL+SE2->E2_FORNECE+SE2->E2_LOJA) )
	Else
		SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fornecedor ? Agente de Reten??o n?o Retem IVA.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SA2->A2_AGENRET == "N" .Or. l27xxxx

		If (SA2->(FieldPos("A2_IVRVCOB")) >0  .And.  !Empty(SA2->A2_IVRVCOB) .And. SA2->A2_IVRVCOB > dDataBase)
			l2rxxxxx:=Iif(!Empty(SA2->A2_IVPCCOB) .Or. !Empty(SA2->A2_IVPCCOB) ,.F.,.T.)
		EndIf

		l28xxxx := Iif(SA2->(FieldPos("A2_SITU")>0) .and. Alltrim(SA2->A2_SITU)$("2/4"),.T.,.F.)

		While Alltrim(SF2->F2_ESPECIE)<>AllTrim(SE2->E2_TIPO).And.!EOF()
			SF2->(DbSkip())
			Loop
		Enddo

		If AllTrim(SF2->F2_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
			Iif(lExxxx,SF2->F2_MSFIL,xFilial("SF2"))+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
			F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Obter o Valor do Imposto e Base baseando se no rateio do valor ³
			//³ do titulo pelo total da Nota Fiscal.                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SD2->(DbSetOrder(3))
			If lExxxx
				SD2->(DbSeek(SF2->F2_MSFIL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
			Else
				SD2->(DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
			EndIf
			If SD2->(Found())
				Do while Iif(lExxxx,SD2->D2_MSFIL,xFilial("SD2"))==SD2->D2_FILIAL.And.SF2->F2_DOC==SD2->D2_DOC.AND.;
					SF2->F2_SERIE==SD2->D2_SERIE.AND.SF2->F2_CLIENTE==SD2->D2_CLIENTE;
					.AND.SF2->F2_LOJA==SD2->D2_LOJA.AND.!SD2->(EOF())

					If AllTrim(SD2->D2_ESPECIE)<>AllTrim(SF2->F2_ESPECIE)
						SD2->(DbSkip())
						Loop
					Endif
					SB1->(DbSetOrder(1))
					If !Empty(SD2->D2_CF)
						If !l2sxxxxx
							n2lxxxx := ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) / Round(xMoeda(SF2->F2_VALBRUT,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) )
						Else
							n2lxxxx := 1
						EndIf
						n24xxxx:=ASCAN(a21xxxx,{|x| x[1]==SD2->D2_CF})
						If l2pxxxxx   // Calcula IVA metodo Novo
							If n24xxxx<>0
								If SD2->(FieldPos("D2_IVAFRET"))>0  .And.  SD2->(FieldPos("D2_IVAGAST"))>0  .And. SD2->(FieldPos("D2_BAIVAGA"))>0   .And.  SD2->(FieldPos("D2_BAIVAFR"))>0
									a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+((a21xxxx[n24xxxx][4] * (SD2->D2_TOTAL ) )- ((SD2->D2_IVAFRET+SD2->D2_IVAGAST))) * n2lxxxx
									a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+((SD2->D2_TOTAL ) - ((SD2->D2_BaIVAFR+SD2->D2_BaIVAGA)) )  * n2lxxxx
								Else
									a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+(a21xxxx[n24xxxx][4] * (SD2->D2_TOTAL ) )  * n2lxxxx
									a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+(SD2->D2_TOTAL )  * n2lxxxx
								EndIf
							Else
								If  l28xxxx .Or. l2rxxxxx
									a2rxxxx := TesImpInf(SD2->D2_TES)
									For nI := 1 To Len(a2rxxxx)
										If  "IV"$Trim(a2rxxxx[nI][01]) .And.  Trim(a2rxxxx[nI][01])<>"IVP"

											Aadd(a21xxxx,{SD2->D2_CF,SD2->(FieldGet(FieldPos(a2rxxxx[nI][02]))),SD2->(FieldGet(FieldPos(a2rxxxx[nI][07]))), (SD2->(FieldGet(FieldPos(a2rxxxx[nI][10]))) /100)})
										EndIf
									Next
								Else
									SFF->(DbSetOrder(5))
									If SFF->(DbSeek(xFilial("SFF")+"IVR"))
										nTxxx:=0
										l3hxxx:=.F.
										While SFF->(!EOF() ).and. (xFilial("SFF")+"IVR") ==(SFF->FF_FILIAL+SFF->FF_IMPOSTO) .And.  !l3hxxx
											If (cPaisLoc<> "PAR" .and.Alltrim(SFF->FF_SERIENF)==Alltrim(SD2->D2_SERIE)  .And.  SD2->D2_CF==  SFF->FF_CFO_V)  ;
											.or. (cPaisLoc=="PAR" .and. SD2->D2_CF==  SFF->FF_CFO_V)
												l3hxxx:=.T.
												nTxxx:=SFF->FF_ALIQ
												If SFF->(FieldPos("FF_TPLIM")) > 0
													c26xxxx := SFF->FF_TPLIM
													nMxxxxx := SFF->FF_LIMITE
												EndIf
											Else
												SFF->(DbSkip())
											EndIf
										EndDo
										/*************************************************
										//Verifica o acumulado para o cálculo do imposto
										//************************************************/
										//caso seja branco ou não foi selecionado nenhum método de acumulo
										If Type("a1fxxxxxx") <> "A"
											a1fxxxxxx := Array(3)
										EndIf
										If c26xxxx <> "" .And. c26xxxx <> "0" .And. l2sxxxxx
											a4cxxxxxx 	:= F1gxxxxxxx(c26xxxx,SF2->F2_EMISSAO,SF2->F2_CLIENTE,SF2->F2_LOJA)
											If a4cxxxxxx[4]
												nSxxx := a4cxxxxxx[1] - a4cxxxxxx[2]

												If nSxxx > nMxxxxx .Or. a4cxxxxxx[2]  > 0
													l29xxxx := .T.
													l2axxxx := .T.

													For nX := 1 to Len(a4cxxxxxx[3])
														If Empty(a4cxxxxxx[3][nX][2])
															aAdd(a23xxxx, {a4cxxxxxx[3][nX][3], a4cxxxxxx[3][nX][4], Iif(a4cxxxxxx[3][nX][1],.F.,.T.)})
														EndIf
													Next nX

													If Len(a23xxxx) > 0
														aAdd(a2oxxxxx,nTxxx)

														a1fxxxxxx[1] :=  a2oxxxxx

														If a1fxxxxxx[2] == Nil
															a1fxxxxxx[2] := {}
														EndIf

														For nX := 1 to Len(a23xxxx)
															If a23xxxx[nX][2] == "SF1"
																n2gxxxx := aScan(a1fxxxxxx[2],{|x| x[1]==a23xxxx[nX][1] .And. x[2]=="SF1"})
															Else
																n2gxxxx := aScan(a1fxxxxxx[2],{|x| x[1]==a23xxxx[nX][1] .And. x[2]=="SF2"})
															EndIf
															If n2gxxxx == 0
																Aadd(a1fxxxxxx[2],a23xxxx[nX])
															EndIf
														Next nX

													EndIf

												EndIf
											Else
												l29xxxx := .T.
											EndIf

										Else
											//Se não usa cumulatividade de IVA, calcula no método antigo
											l29xxxx := .T.
										EndIf
										If  l2lxxxxxx  .And. l3hxxx
											n2uxxxxx:=Round(xmoeda(SF2->F2_VALBRUT,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))
											nTxxx:=Iif(n2uxxxxx>SFF->FF_VLRLEX,SFF->FF_ALIQ,SFF->FF_ALIQLEX)
										EndIf

										If l29xxxx
											If SD2->(FieldPos("D2_IVAFRET"))>0  .And.  SD2->(FieldPos("D2_IVAGAST"))>0  .And. SD2->(FieldPos("D2_BAIVAGA"))>0   .And.  SD2->(FieldPos("D2_BAIVAFR"))>0
												Aadd(a21xxxx,{SD2->D2_CF,(((nTxxx /100) * (SD2->D2_TOTAL ))  - (SD2->D2_IVAFRET+SD2->D2_IVAGAST)),((SD2->D2_TOTAL )- (SD2->D2_BaIVAFR +SD2->D2_BaIVAGA)), (nTxxx /100)})
											Else
												If cPaisLoc=="PAR"
													c2jxxxx:= SuperGetMv("MV_IMPRETI",.F.,"")
													a30xxxxx:= SFB->(GetArea())
													a2kxxxx:={}
													dbSelectArea("SFB")
			        								SFB->(DbSetOrder(1))
													SFB->(dbGoTop())
													While SFB->(!EOF() ) .and. (xFilial("SFB")==SFB->FB_FILIAL)
														If SFB->FB_CODIGO $ c2jxxxx	 .And. ASCAN(a2kxxxx,{|x| x[1]==SFB->FB_CPOLVRO}) == 0
															aAdd(a2kxxxx,{SFB->FB_CPOLVRO})
														EndIf
														SFB->(DbSkip())
													EndDo
													nTotbas := 0
													n2uxxxxxxx:= 0
													For xY := 1 to len (a2kxxxx)
														nTotBas:= nTotBas + &("SD2->D2_BASIMP"+(Alltrim(a2kxxxx[xY][1])))
														n2uxxxxxxx:= n2uxxxxxxx + &("SD2->D2_VALIMP"+(Alltrim(a2kxxxx[xY][1])))
													Next
													nTotBas:=Round(nTotBas*n2lxxxx,Msdecimais(SF2->F2_MOEDA))
													n2uxxxxxxx:=Round(n2uxxxxxxx*n2lxxxx,Msdecimais(SF2->F2_MOEDA))
													n2uxxxxxxx := ((n2uxxxxxxx * IIf(cPaisLoc=="PAR" .and. nTxxx>0,nTxxx,SA2->A2_PORIVA)/100 ))

													If cPaisLoc=="PAR"
														n2uxxxxxxx :=Round(n2uxxxxxxx,Msdecimais(SF2->F2_MOEDA))
													EndIf

													Aadd(a21xxxx,{SD2->D2_CF,(n2uxxxxxxx) ,(nTotBas ), nTxxx })
												Else
													Aadd(a21xxxx,{SD2->D2_CF,((nTxxx /100) * (SD2->D2_TOTAL )) ,(SD2->D2_TOTAL ), (SFF->FF_ALIQ /100)})
												EndIf
											EndIf
										EndIf
									EndIf
								EndIf
							EndIF
						Else
							If n24xxxx<>0
								If SD2->(FieldPos("D2_IVAFRET"))>0  .And.  SD2->(FieldPos("D2_IVAGAST"))>0  .And. SD2->(FieldPos("D2_BaIVAGA"))>0   .And.  SD2->(FieldPos("D2_BAIVAFR"))>0
									a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+(SD2->D2_VALIMP1-SD2->D2_IVAFRET+SD2->D2_IVAGAST)
									a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+(SD2->D2_BASIMP1-SD2->D2_BaIVAFR+SD2->D2_BaIVAGA)
								ElseIf cPaisLoc=="PAR"
									SFF->(DbSetOrder(5)) // FF_FILIAL+FF_IMPOSTO+FF_CFO_C+FF_ZONFIS
									SFF->(DbGotop())

									If SFF->(DbSeek(xFilial("SFF")+"IVR"))
										nTxxx:=0
										l3hxxx:=.F.
										While SFF->(!EOF() ).and. (xFilial("SFF")+"IVR") ==(SFF->FF_FILIAL+SFF->FF_IMPOSTO) .And.  !l3hxxx
											If  SD2->D2_CF==  SFF->FF_CFO_V
												l3hxxx:=.T.
										   		nTxxx:=SFF->FF_ALIQ
											Else
												SFF->(DbSkip())
											EndIf
										EndDO
										c2jxxxx:= SuperGetMv("MV_IMPRETI",.F.,"")
										a30xxxxx:= SFB->(GetArea())
										a2kxxxx:={}
										dbSelectArea("SFB")
				        				SFB->(DbSetOrder(1))
										SFB->(dbGoTop())
										While SFB->(!EOF() ) .and. (xFilial("SFB")==SFB->FB_FILIAL)
											If SFB->FB_CODIGO $ c2jxxxx	 .And. ASCAN(a2kxxxx,{|x| x[1]==SFB->FB_CPOLVRO}) == 0
													aAdd(a2kxxxx,{SFB->FB_CPOLVRO})
											EndIf
											SFB->(DbSkip())
										EndDo
										SFB->(RestArea(a30xxxxx))
										nTotbas := 0
										n2uxxxxxxx:= 0
										For xY := 1 to len (a2kxxxx)
									   		nTotBas:= nTotBas + &("SD2->D2_BASIMP"+(Alltrim(a2kxxxx[xY][1])))
											n2uxxxxxxx:= n2uxxxxxxx + &("SD2->D2_VALIMP"+(Alltrim(a2kxxxx[xY][1])))
										Next
										nTotBas := nTotBas * n2lxxxx
										n2uxxxxxxx := n2uxxxxxxx * n2lxxxx
										n2uxxxxxxx := ((n2uxxxxxxx * IIf(cPaisLoc=="PAR" .and. nTxxx>0,nTxxx,SA2->A2_PORIVA)/100 ))

								   		a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+(n2uxxxxxxx)
										a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+(nTotBas)
									EndIf
								Else
									a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+(SD2->D2_VALIMP1)
									a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+(SD2->D2_BASIMP1)
								EndIf
							ElseIf n24xxxx == 0 .and. cPaisLoc == "PAR"
								SFF->(DbSetOrder(5)) // FF_FILIAL+FF_IMPOSTO+FF_CFO_C+FF_ZONFIS
								SFF->(DbGotop())
								If SFF->(DbSeek(xFilial("SFF")+"IVR"))
									nTxxx:=0
									l3hxxx:=.F.
									While SFF->(!EOF() ).and. (xFilial("SFF")+"IVR") ==(SFF->FF_FILIAL+SFF->FF_IMPOSTO) .And.  !l3hxxx
										If    SD2->D2_CF==  SFF->FF_CFO_V
											l3hxxx:=.T.
											nTxxx:=SFF->FF_ALIQ
										Else
											SFF->(DbSkip())
										EndIf
									EnddO
									c2jxxxx:= SuperGetMv("MV_IMPRETI",.F.,"")
									a30xxxxx:= SFB->(GetArea())
									a2kxxxx:={}
									dbSelectArea("SFB")
									SFB->(DbSetOrder(1))
									SFB->(dbGoTop())
									While SFB->(!EOF() ) .and. (xFilial("SFB")==SFB->FB_FILIAL)
											If SFB->FB_CODIGO $ c2jxxxx	 .And. ASCAN(a2kxxxx,{|x| x[1]==SFB->FB_CPOLVRO}) == 0
												aAdd(a2kxxxx,{SFB->FB_CPOLVRO})
											EndIf
											SFB->(DbSkip())
									EndDo
									SFB->(RestArea(a30xxxxx))
									nTotbas := 0
									n2uxxxxxxx:= 0
									For xY := 1 to len (a2kxxxx)
										nTotBas:= nTotBas + &("SD2->D2_BASIMP"+(Alltrim(a2kxxxx[xY][1])))
										n2uxxxxxxx:= n2uxxxxxxx + &("SD2->D2_VALIMP"+(Alltrim(a2kxxxx[xY][1])))
									Next
									nTotBas := nTotBas * n2lxxxx
									n2uxxxxxxx :=  n2uxxxxxxx * n2lxxxx
									n2uxxxxxxx := ((n2uxxxxxxx * IIf(cPaisLoc=="PAR" .and. nTxxx>0,nTxxx,SA2->A2_PORIVA)/100 ))

									Aadd(a21xxxx,{SD2->D2_CF,(n2uxxxxxxx) ,(nTotBas ), nTxxx })
								EndIf
							Else
								Aadd(a21xxxx,{SD2->D2_CF,SD2->D2_VALIMP1,SD2->D2_BASIMP1,0})
							Endif
						Endif
					ElseIf SB1->(DbSeek(Iif(lExxxx .And. !Empty(xFilial("SB1")),SD2->D2_MSFIL,xFilial("SB1")) + SD2->D2_COD)) .And. !l2sxxxxx
						n24xxxx:=ASCAN(a21xxxx,{|x| x[1]==SB1->B1_CONCIVA})
						If n24xxxx<>0
							a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+SD2->D2_VALIMP1
							a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+SD2->D2_BASIMP1
						Else
							Aadd(a21xxxx,{SB1->B1_CONCIVA,SD2->D2_VALIMP1,SD2->D2_BASIMP1})
						Endif
					ElseIf !l2sxxxxx
						n24xxxx:=ASCAN(a21xxxx,{|x| x[1]==SA2->A2_ACTRET})
						If n24xxxx<>0
							a21xxxx[n24xxxx][2]:=a21xxxx[n24xxxx][2]+(SD2->D2_VALIMP1)
							a21xxxx[n24xxxx][3]:=a21xxxx[n24xxxx][3]+(SD2->D2_BASIMP1)
						Else
							Aadd(a21xxxx,{SA2->A2_ACTRET,SD2->D2_VALIMP1,SD2->D2_BASIMP1})
						Endif
					Endif
					SD2->(DbSkip())
				EndDo
			Endif
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar Retenciones.                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For n14xxx:=1  to Len(a21xxxx)
			a21xxxx[n14xxx][2]   := Round(xMoeda(a21xxxx[n14xxx][2],SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))
			a21xxxx[n14xxx][3]   := Round(xMoeda(a21xxxx[n14xxx][3],SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))
			If cPaisLoc=="PAR"
             	nTxxx:=a21xxxx[n14xxx][4]
            EndIf

			AAdd(a22xxxx,array(10))
			a22xxxx[Len(a22xxxx)][1] := SF2->F2_DOC         		//FE_NFISCAL
			a22xxxx[Len(a22xxxx)][2] := SF2->F2_SERIE       		//FE_SERIE
			a22xxxx[Len(a22xxxx)][3] := (a21xxxx[n14xxx][3]*nMxxx)*nWxxxx	//FE_VALBASE
			a22xxxx[Len(a22xxxx)][4] := (a21xxxx[n14xxx][2]*nMxxx)*nWxxxx	//FE_VALIMP
			If cPaisLoc=="PAR"
			   	a22xxxx[Len(a22xxxx)][5] := nTxxx
			Else
				a22xxxx[Len(a22xxxx)][5] := Iif(l27xxxx  .or.  l2rxxxxx,100,SA2->A2_PORIVA)      		//FE_PORCRET
			EndIf
			a22xxxx[Len(a22xxxx)][6] := 0
			a22xxxx[Len(a22xxxx)][9] := a21xxxx[n14xxx][1]  // Gravar CFOP da operação
			If cPaisloc = "PAR"
				a22xxxx[Len(a22xxxx)][10]:= a21xxxx[n14xxx][4] // Gravar A PORCENTAGEM DA ALIQUOTA
			Else
				a22xxxx[Len(a22xxxx)][10]:= a21xxxx[n14xxx][4]*100 // Gravar A PORCENTAGEM DA ALIQUOTA
			EndIf
			If LEN(a21xxxx[1])==3 //pROVISORIO, PARA QUE NO DE ERROR EN BASES DESACTUALIZADAS
				If !l2kxxxxxx
					SFF->(DbSetOrder(6))
					SFF->(DbSeek(xFilial("SFF")+"IVR"+a21xxxx[n14xxx][1]))
				Endif
				If SFF->(FOUND())
					If SA2->(FieldPos("A2_IVRVCOB")) > 0 .And. SA2->(FieldPos("A2_IVPCCOB")) > 0
						If SA2->A2_PORIVA < 100.00 .And. (Empty(SA2->A2_IVPCCOB) .Or. Dtos(SA2->A2_IVPCCOB) < Dtos(dDataBase))
							MsgAlert(OemToAnsi(STR0154)+SA2->A2_COD+OemToAnsi(STR0146)) //"La fecha de validad para la reducción del porcentaje de la retención del IVA del proveedor ya se ha vencido. ". Ingrese una fecha valida para el proveedor en el archivo de proveedores."
							//Zera o array das retencoes de IVA...
							a22xxxx := {}
							//Sai do loop...
							Exit
						EndIf

						If Empty(SA2->A2_IVRVCOB)
							a22xxxx[Len(a22xxxx)][6] := (a22xxxx[Len(a22xxxx)][4]*(SFF->FF_ALIQ/100))*(SA2->A2_PORIVA/100)
						ElseIf Dtos(SA2->A2_IVRVCOB) < Dtos(dDataBase)
							MsgAlert(OemToAnsi(STR0145)+SA2->A2_COD+OemToAnsi(STR0146)) //	"Ha vencido el perido de observacion del proveedor  "+SA2->A2_COD+". Ingrese una fecha valida para el proveedor en el archivo de proveedores."
							//Zera o array das retencoes de IVA...
							a22xxxx := {}
							//Sai do loop...
							Exit
						Else
							a22xxxx[Len(a22xxxx)][6] := a22xxxx[Len(a22xxxx)][4]
						EndIf
					Else
						a22xxxx[Len(a22xxxx)][6] := (a22xxxx[Len(a22xxxx)][4]*(SFF->FF_ALIQ/100))*(Iif(l27xxxx,100,SA2->A2_PORIVA)/100)
					EndIf

					n25xxxx += a22xxxx[Len(a22xxxx)][6]
				ELSE
					DEFINE MSDIALOG oRxxx FROM 65,0 To 218,312 Title OemToAnsi(STR0074) Pixel //"Inconsistencia"
					@ 2,3 To 51,150 Pixel of oRxxx
					//"La actividad ", " de IVA no esta registrada en la Tabla SFF"
					//"por lo tanto no se generara retenci¢n de IVA. Si desea Continuar con la "
					//"Orden de Pago acepte, sino cancele. "
					@ 10,004 SAY OemToAnsi(STR0050)+ a21xxxx[n14xxx][1] +OemToAnsi(STR0051) PIXEL Of oRxxx
					@ 23,004 SAY OemToAnsi(STR0052)	PIXEL Of oRxxx
					@ 36,004 SAY OemToAnsi(STR0053) 	PIXEL	Of oRxxx
					DEFINE SBUTTON FROM 57,064  Type 1 Action (lRetOk	:=	.T.,oRxxx:End())    Pixel ENABLE Of oRxxx
					DEFINE SBUTTON FROM 57,104  Type 2 Action (lRetOk	:=	.F.,oRxxx:End())  Pixel ENABLE Of oRxxx
					Activate Dialog oRxxx CENTERED
				Endif
			Else
				If SA2->(FieldPos("A2_IVRVCOB")) > 0 .And. SA2->(FieldPos("A2_IVPCCOB")) > 0
					If SA2->A2_PORIVA < 100.00 .And. (Empty(SA2->A2_IVPCCOB) .Or. Dtos(SA2->A2_IVPCCOB) < Dtos(dDataBase))
						MsgAlert(OemToAnsi(STR0154)+SA2->A2_COD+OemToAnsi(STR0146)) //"La fecha de validad para la reducción del porcentaje de la retención del IVA del proveedor ya se ha vencido. ". Ingrese una fecha valida para el proveedor en el archivo de proveedores."
						//Zera o array das retencoes de IVA...
						a22xxxx := {}
						//Sai do loop...
						Exit
					EndIf

					If l2pxxxxx
						If l28xxxx .or. l2rxxxxx
							a22xxxx[Len(a22xxxx)][6] := (a22xxxx[Len(a22xxxx)][4])
						Else
							a22xxxx[Len(a22xxxx)][6] := (a22xxxx[Len(a22xxxx)][4]) *(SA2->A2_PORIVA/100)
						EndIf
					ElseIf Dtos(SA2->A2_IVRVCOB) < Dtos(dDataBase)
						MsgAlert(OemToAnsi(STR0146)+SA2->A2_COD+OemToAnsi(STR0147)) //	"Ha vencido el perido de observacion del proveedor  "+SA2->A2_COD+". Ingrese una fecha valida para el proveedor en el archivo de proveedores."
						//Zera o array das retencoes de IVA...
						a22xxxx := {}
						//Sai do loop...
						Exit
					Else
						a22xxxx[Len(a22xxxx)][6] := a22xxxx[Len(a22xxxx)][4]
					EndIf

				EndIf
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Generar Titulo de Impuesto no Contas a Pagar.                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			a22xxxx[Len(a22xxxx)][7] := SE2->E2_VALOR
			a22xxxx[Len(a22xxxx)][8] := SE2->E2_EMISSAO
		Next
		//Levanta quanto ja foi retido para a factura corrente, para em seguida
		//abater do total calculado para retencao.
		SFE->(dbSetOrder(4))
		If SFE->(dbSeek(xFilial("SFE")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_DOC+SF2->F2_SERIE+"I"))
			c2jxxxxxx := SFE->FE_FILIAL+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE+"I"
			While !SFE->(Eof()) .And. c2jxxxxxx == xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE+"I"
				n2sxxxxxxx += SFE->FE_RETENC
				SFE->(dbSkip())
			End

			//Proporcionaliza o que ja foi retido e abate da retencao que
			//foi calculada.
			For n14xxx:= 1 To Len(a22xxxx)
				a22xxxx[n14xxx][6] -= (n2sxxxxxxx * (a22xxxx[n14xxx][6] / n25xxxx))
			Next n14xxx
		Else
			If nYxxxx <= Abs(n25xxxx) .And. !l2axxxx
				//Proporcionaliza o que ja foi retido e abate da retencao que
				//foi calculada.
				For n14xxx:= 1 To Len(a22xxxx)
					a22xxxx[n14xxx][6] := (nYxxxx * (a22xxxx[n14xxx][6] / n25xxxx))
				Next n14xxx
			EndIf
		EndIf
		//Verifica se o valor de retencao calculado supera o valor
		//minimo a ser retido, caso seja inferior nao eh realizada
		//a retencao.
		If !l2sxxxxx
			n25xxxx := 0
			aEval(a22xxxx,{|x| n25xxxx += (x[6]*-1)})
			If SA2->(FieldPos("A2_IVRVCOB")) > 0
				If  n25xxxx < SFF->FF_IMPORTE .And. Empty(SA2->A2_IVRVCOB)
					aEval(a22xxxx,{|x| x[6] := 0})
				EndIf
			Else
				If  n25xxxx < SFF->FF_IMPORTE
					aEval(a22xxxx,{|x| x[6] := 0})
				EndIf
			Endif
		EndIf
	EndIf
EndIf

Return a22xxxx

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° CalcRetSU2  ° Autor ° Julio Cesar         ° Data ° 30.01.03 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes de SUSS                         °°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° F0xxxxxx                                                   °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° CalcRetIB2 ° Autor ° Jose Lucas          ° Data ° 25.06.98 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes sobre IB Ingressos Brutos.      °°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° PAGO011                                                    °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°|Funçào    | M0xxxx     | Autor | Julio Cesar         | Data | 03.09.03 |°°
°°+----------+-------------------------------------------------------------°°
°°|Descricao | Monta o array com os registros utilizados na Ordem de Pago |°°
°°+----------+------------------------------------------------------------|°°
°°|Uso       | F0xxxxxx                                                   |°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/
Static Function M0xxxx(nI,c1txxxx,nQxxxxxx,a10xxx)
Local nX := 0

Do Case
	Case nQxxxxxx <= 1 //Filial + Fornecedor + Loja
		nX := aScan(a10xxx,{|x| x[1] == c1txxxx .And. x[2] == a1dxxxxxx[nI][2] .And. x[3] == a1dxxxxxx[nI][3]})
	Case nQxxxxxx == 2 //Filial + Fornecedor
		nX := aScan(a10xxx,{|x| x[1] == c1txxxx .And. x[2] == a1dxxxxxx[nI][2]})
	OtherWise //Filial
		nX := aScan(a10xxx,{|x| x[1] == c1txxxx})
EndCase

If nX == 0
	Do Case
		Case nQxxxxxx <= 1 //Filial + Fornecedor + Loja
			AAdd(a10xxx,{a1dxxxxxx[nI][1],a1dxxxxxx[nI][2],a1dxxxxxx[nI][3],{a1dxxxxxx[nI][8]}})
		Case nQxxxxxx == 2 //Filial + Fornecedor
			AAdd(a10xxx,{a1dxxxxxx[nI][1],a1dxxxxxx[nI][2],"",{a1dxxxxxx[nI][8]}})
		OtherWise //Filial
			AAdd(a10xxx,{a1dxxxxxx[nI][1],"","",{a1dxxxxxx[nI][8]}})
	EndCase
Else
	AAdd(a10xxx[nX][4],a1dxxxxxx[nI][8])
EndIf

Return(Nil)

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° CNxxxxxxxx ° Autor ° Julio Cesar         ° Data ° 30.01.03 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes de Servico de Limpeza de Imoveis°°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° F0xxxxxx                                                   °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/
Static Function CNxxxxxxxx(cAxxxxx,nWxxxx,nYxxxx)
Local a61xxxx  := {}
Local n2lxxxx  := 0
Local n1wxxxx  := 0
Local n5nxxxxx := 0
Local n2qxxxxxx:= 0
Local nVxxx    := 0
Local c7xxxx   := ""
Local nI	   := 0
Local l4dxxxxxx	:=.T.

DEFAULT nWxxxx	:=	1
//+---------------------------------------------------------------------+
//° Obter Impostos somente qdo a Empresa Usuario for Agente de Retençäo.°
//+---------------------------------------------------------------------+
SA2->( dbSetOrder(1) )
If SA2->(DbSeek(If(lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2"),SE2->E2_MSFIL,xFilial("SA2"))+SE2->E2_FORNECE+SE2->E2_LOJA)) .And. SA2->(FieldPos("A2_DTICALL")) > 0 ;
	.And. SA2->(FieldPos("A2_DTFCALL")) > 0  .And. !Empty(SA2->A2_DTICALL) .And. !Empty(SA2->A2_DTFCALL)
    If  ( Dtos(dDataBase)>= Dtos(SA2->A2_DTICALL) ) .And. ( Dtos(Ddatabase) <= Dtos(SA2->A2_DTFCALL) )
   		l4dxxxxxx	:=.F.
    EndIf
EndIf

If ExistBlock("F0851IMP")
	l4dxxxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"SLI"})
EndIf
If Subs(cAxxxxx,7,1) == "S" .And. l4dxxxxxx

	dbSelectArea("SF1")
	dbSetOrder(1)
	If lExxxx
		SF1->(dbSeek(SE2->E2_MSFIL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA))
	Else
		dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
	EndIf
	While !Eof() .And. (Alltrim(SF1->F1_ESPECIE) <> AllTrim(SE2->E2_TIPO))
		dbSkip()
		Loop
	End

	If (AllTrim(SF1->F1_ESPECIE) == Alltrim(SE2->E2_TIPO)) .And. ;
		(Iif(lExxxx,SF1->F1_MSFIL,xFilial("SF1"))+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA == ;
		F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)

		n2lxxxx := ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) / ROund(xMoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) )

		c7xxxx := SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
		SD1->(DbSetOrder(1))
		If lExxxx
			SD1->(DbSeek(SF1->F1_MSFIL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
		Else
			SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
		EndIf
		While !SD1->(Eof()) .And. Iif(lExxxx,SD1->D1_MSFIL,xFilial("SD1"))==SD1->D1_FILIAL .And. SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == c7xxxx
			If AllTrim(SD1->D1_ESPECIE) <> Alltrim(SF1->F1_ESPECIE)
				SD1->(DbSkip())
				Loop
			Endif

			SFF->(dbSetOrder(10))
			SFF->(dbSeek(xFilial()+"SLI"+SD1->D1_CF))
			If SFF->(Found())
				nVxxx     := SFF->FF_ALIQ
				n2qxxxxxx += SD1->D1_TOTAL

				//Verifica as caracteristicas do TES para que os impostos
				//possam ser somados ao valor da base de calculo da retencao...
				a2rxxxx := TesImpInf(SD1->D1_TES)

				For nI := 1 To Len(a2rxxxx)
					//Caso o fornecedor seja "Responsable Inscripto" o IVA
					//nao eh considerado na soma dos impostos...
					If (SA2->A2_TIPO == "I")
						If !("IVA"$Trim(a2rxxxx[nI][01])) .And. (a2rxxxx[nI][03] <> "3")
							n2qxxxxxx += (SD1->(FieldGet(FieldPos(a2rxxxx[nI][02]))) * Iif(a2rxxxx[nI][03]=="1",1,-1))
						ElseIf ("IVA"$Trim(a2rxxxx[nI][01])) .And. (a2rxxxx[nI][03] == "3")
							n2qxxxxxx -= SD1->(FieldGet(FieldPos(a2rxxxx[nI][02])))
						EndIf
					Else
						If a2rxxxx[nI][03] <> "3"
							n2qxxxxxx += (SD1->(FieldGet(FieldPos(a2rxxxx[nI][02]))) * Iif(a2rxxxx[nI][03]=="1",1,-1))
						EndIf
					EndIf
				Next
			EndIf
			SD1->(dbSkip())
		End

		If n2qxxxxxx > 0
			n5nxxxxx := (n2qxxxxxx * n2lxxxx)
			n1wxxxx  := Round((n5nxxxxx*(nVxxx/100))*nWxxxx,TamSX3("FE_VALIMP")[2])

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar Retenciones.                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AAdd(a61xxxx,array(6))
			a61xxxx[Len(a61xxxx)][1] := SF1->F1_DOC   //FE_NFISCAL
			a61xxxx[Len(a61xxxx)][2] := SF1->F1_SERIE //FE_SERIE
			a61xxxx[Len(a61xxxx)][3] := nYxxxx	       //FE_VALBASE
			a61xxxx[Len(a61xxxx)][4] := nYxxxx	       //FE_VALIMP
			a61xxxx[Len(a61xxxx)][5] := Round((n1wxxxx*100)/nYxxxx,2)//FE_PORCRET
			a61xxxx[Len(a61xxxx)][6] := n1wxxxx
		EndIf
	EndIf
EndIf

Return a61xxxx

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° COxxxxxxxx  ° Autor ° Julio Cesar        ° Data ° 30.01.03 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes de Servico de Limpeza de Imoveis°°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° F0xxxxxx                                                   °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/
Static Function COxxxxxxxx(cAxxxxx,nWxxxx,nYxxxx)
Local a61xxxx  := {}
Local n2lxxxx  := 0
Local n1wxxxx  := 0
Local n5nxxxxx := 0
Local n2qxxxxxx:= 0
Local nVxxx    := 0
Local c7xxxx   := ""
Local nI	   := 0
Local 	l4dxxxxxx	:=.T.
DEFAULT nWxxxx:= -1

SA2->( dbSetOrder(1) )
If SA2->(DbSeek(If(lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2"),SE2->E2_MSFIL,xFilial("SA2"))+SE2->E2_FORNECE+SE2->E2_LOJA)) .And. SA2->(FieldPos("A2_DTICALL")) > 0 ;
	.And. SA2->(FieldPos("A2_DTFCALL")) > 0  .And. !Empty(SA2->A2_DTICALL) .And. !Empty(SA2->A2_DTFCALL)
    If  ( Dtos(dDataBase)>= Dtos(SA2->A2_DTICALL) ) .And. ( Dtos(Ddatabase) <= Dtos(SA2->A2_DTFCALL) )
   		l4dxxxxxx	:=.F.
    EndIf
EndIf

If ExistBlock("F0851IMP")
	l4dxxxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"SL2"})
EndIf

//+---------------------------------------------------------------------+
//° Obter Impostos somente qdo a Empresa Usuario for Agente de Retençäo.°
//+---------------------------------------------------------------------+
If Subs(cAxxxxx,7,1) == "S"   .And. l4dxxxxxx

	dbSelectArea("SF2")
	dbSetOrder(1)
	If lExxxx
		SF2->(dbSeek(SE2->E2_MSFIL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA))
	Else
		SF2->(dbSeek(xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA))
	EndIf
	While !Eof() .And. (Alltrim(SF2->F2_ESPECIE) <> AllTrim(SE2->E2_TIPO))
		DbSkip()
		Loop
	Enddo

	If (AllTrim(SF2->F2_ESPECIE) == Alltrim(SE2->E2_TIPO)) .And. ;
		(Iif(lExxxx,SF2->F2_MSFIL,xFilial("SF2"))+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA == ;
		F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)

		n2lxxxx := ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) / Round(xMoeda(SF2->F2_VALBRUT,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) )

		c7xxxx := SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA
		SD2->(DbSetOrder(3))
		If lExxxx
			SD2->(DbSeek(SF2->F2_MSFIL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
		Else
			SD2->(DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
		EndIf

		While !SD2->(Eof()) .And. Iif(lExxxx,SD2->D2_MSFIL,xFilial("SD2"))==SD2->D2_FILIAL .And. SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA == c7xxxx
			If AllTrim(SD2->D2_ESPECIE) <> Alltrim(SF2->F2_ESPECIE)
				SD2->(DbSkip())
				Loop
			Endif

			SFF->( Iif(SD2->D2_CF < "500",dbSetOrder(10),dbSetOrder(12)) )
			SFF->(dbSeek(xFilial()+"SLI"+SD2->D2_CF))
			If SFF->(Found())
				nVxxx     := SFF->FF_ALIQ
				n2qxxxxxx += SD2->D2_TOTAL

				//Verifica as caracteristicas do TES para que os impostos
				//possam ser somados ao valor da base de calculo da retencao...
				a2rxxxx := TesImpInf(SD2->D2_TES)

				For nI := 1 To Len(a2rxxxx)
					//Caso o fornecedor seja "Responsable Inscripto" o IVA
					//nao eh considerado na soma dos impostos...
					If (SA2->A2_TIPO == "I")
						If !("IVA"$Trim(a2rxxxx[nI][01])) .And. (a2rxxxx[nI][03] <> "3")
							n2qxxxxxx += (SD2->(FieldGet(FieldPos(a2rxxxx[nI][02]))) * Iif(a2rxxxx[nI][03]=="1",1,-1))
						ElseIf ("IVA"$Trim(a2rxxxx[nI][01])) .And. (a2rxxxx[nI][03] == "3")
							n2qxxxxxx -= SD2->(FieldGet(FieldPos(a2rxxxx[nI][02])))
						EndIf
					Else
						If a2rxxxx[nI][03] <> "3"
							n2qxxxxxx += (SD2->(FieldGet(FieldPos(a2rxxxx[nI][02]))) * Iif(a2rxxxx[nI][03]=="1",1,-1))
						EndIf
					EndIf
				Next
			EndIf
			SD2->(dbSkip())
		End

		If n2qxxxxxx > 0
			n5nxxxxx := (n2qxxxxxx * n2lxxxx)
			n1wxxxx  := Round((n5nxxxxx*(nVxxx/100))*nWxxxx,TamSX3("FE_VALIMP")[2])

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar Retenciones.                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AAdd(a61xxxx,array(6))
			a61xxxx[Len(a61xxxx)][1] := SF2->F2_DOC   //FE_NFISCAL
			a61xxxx[Len(a61xxxx)][2] := SF2->F2_SERIE //FE_SERIE
			a61xxxx[Len(a61xxxx)][3] := nYxxxx	       //FE_VALBASE
			a61xxxx[Len(a61xxxx)][4] := nYxxxx	       //FE_VALIMP
			a61xxxx[Len(a61xxxx)][5] := Round((n1wxxxx*100)/nYxxxx,2)//FE_PORCRET
			a61xxxx[Len(a61xxxx)][6] := n1wxxxx
		EndIf
	EndIf
EndIf

Return a61xxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³FPxxxxxxxx  ºAutor  ³Cristiano Denardi   º Data ³22.01.2004 º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Grava taxa da Moeda em SEK para qdo existirem campos        º±±
±±ºDesc.     ³correspondentes ( da moeda 2 ate n informada)               º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FPxxxxxxxx()
Local nDx := 0

For nDx := 2 To Len(a19xxxxxx)
	If ( SEK->(FieldPos("EK_TXMOE"+StrZero(nDx,2))) > 0 )
		SEK->&("EK_TXMOE"+StrZero(nDx,2)) := a19xxxxxx[nDx][2]
	Endif
Next nDx

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³FBxxxxxxx   ºAutor  ³Paulo Augusto       º Data ³20.02.2004 º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Pesquisa a tea de Fornecedor que e acionada via F4          º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºVariaveis ³l62xxxx: Se muda o Indice                                   º±±
±±º          ³c1zxx: Chave de Pesquisa ou indice selecionado              º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FBxxxxxxx(l62xxxx,c1zxx)
Local n14x:=Sa2->(Recno())
If l62xxxx
	SA2->(DbSetOrder(c1zxx))
Else
	If !(SA2->(dBseek(xFilial("SA2")+Alltrim(c1zxx ))))
		SA2->(DbGoto(n14x))
	EndIf
EndIf
o5bxxxxx:Refresh()

Return

Static Function RQxxxxxxxx(a63xxxx)
Local c5oxxxxx	:=	''
Local lOxx		:=	.T.
Local n64xxxx	:=	0
Local nX			:=	0
Local aKxxxxxx,aLxxxxxx,aMxxxxxx
Local c5pxxxxx	:=	Iif(SA2->A2_TIPO == "M" .And. SA2->(FieldPos("A2_CMONGAN"))>0,SA2->A2_CMONGAN,SA2->A2_AGREGAN)
Local c2mxxxxx	:=	SA2->A2_COD
Local cKxxx		:=	SA2->A2_LOJA
Local c65xxxx	:= SA2->A2_FILIAL
Local l3oxxxxxxx := .F.
aNxxxxxx:={}
a63xxxx	:=	{}
l3oxxxxxxx:= If (SA2->(FieldPos("A2_CALRETT")) > 0,Iif(!Empty(SA2->A2_CALRETT),SA2->A2_CALRETT,.F.),l3oxxxxxxx)

If SA2->(FieldPos("A2_CODCOND")*FieldPos("A2_CONDO")*FieldPos("A2_PERCCON")) > 0 .And.SA2->A2_CONDO == "1"
	c5oxxxxx := SA2->A2_CODCOND
	DbSelectArea("SA2")
	DbSetOrder(1)
	DbSeek(xFilial("SA2")+c5oxxxxx)
	//*FAZ RATEIO ENTRE OS CONDOMINOS*//
	While !EOF() .And. xFilial("SA2") == SA2->A2_FILIAL .And. c5oxxxxx == SA2->A2_CODCOND
		If SA2->A2_CONDO =="2"//*SE CONDOMINO*//
		   AAdd(a63xxxx,{A2_CONDO,A2_COD,A2_LOJA,A2_PERCCON/100,Iif(A2_TIPO == "M" .And. SA2->(FieldPos("A2_CMONGAN"))>0,A2_CMONGAN,A2_AGREGAN) })
		   If l3oxxxxxxx
		   		AAdd(aNxxxxxx,{A2_CONDO,A2_COD,A2_LOJA,A2_PERCCON/100,Iif(A2_TIPO == "M" .And. SA2->(FieldPos("A2_CMONGAN"))>0,A2_CMONGAN,A2_AGREGAN) })
		   	EndIf
		Endif
		DbSkip()
	Enddo
	If Len(a63xxxx)==0//*CASO NAO SEJAM ACHADOS CONDOMINOS*//
		AAdd(a63xxxx,{'',c2mxxxxx,cKxxx,1,c5pxxxxx,c65xxxx})
	Endif
Else
	AAdd(a63xxxx,{'',c2mxxxxx,cKxxx,1,c5pxxxxx,c65xxxx})
Endif

For nX:= 1 To Len(a63xxxx)
	n64xxxx	+=	a63xxxx[nX][4]
Next
If Round(n64xxxx,0) <> 1
	Help(" ",1,"A085ACOND")
	lOxx	:=	.F.
Endif
If l3oxxxxxxx
	a63xxxx:={}
	AAdd(a63xxxx,{'',c2mxxxxx,cKxxx,1,c5pxxxxx,c65xxxx})
EndIf
Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F0xxxxxx  ºAutor  ³Microsiga           ºFecha ³  12-16-04   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACxxxxxxx()
Local lOxx := .T.
If Substr(ReadVar(),4,9) == "EK_DEBITO"
	lOxx	:=	(a1dxx[n][1]=="1").And.(a1dxx[n][7] <= dDataBase .And. !Empty(a1dxx[n][7]))
Endif
Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F0xxxxxx  ºAutor  ³Bruno Sobieski      ºFecha ³  12-16-04   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Retorna a moeda do pagamento                                º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GRxxxxxxxx(a2gxxx)
Local a66xxxx	:=	{}
Local nK	:=	0
If a2gxxx == Nil   // default, sem pago diferenciado
	SA6->(DbSeek(xFilial()+cNxxxx+c1axxxxx+cOxxxx))
	a66xxxx	:=	{Max(Iif(SA6->(FieldPos("A6_MOEDAP")) > 0 .And. SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA),1)}
Else
	If a2gxxx[1]	<> 4
		SA6->(DbSeek(xFilial()+a2gxxx[2]+a2gxxx[3]+a2gxxx[4]))
		a66xxxx	:=	{Max(Iif(SA6->(FieldPos("A6_MOEDAP")) > 0 .And. SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA),1)}
	Else
		For nk := 1 to Len(a2gxxx[2])
			If Ascan(a66xxxx,a2gxxx[2][nK][nUxxxxxxx])==0
				AAdd(a66xxxx,a2gxxx[2][nK][nUxxxxxxx])
			Endif
		Next
	EndIf
EndIf
Return a66xxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³a085aSaldVlºAutor  ³Paulo Augusto       º Data ³  28/02/05  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Validacao da digitacao do valor informado                   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function aAxxxxxxxxx(o1ixxx,o67xxxx,n68xxxx,a3xx,nMxx,o19xxxxx,l1vxxx)
Local a2fxxxxxxx :={}
Local nI,nP
DEFAULT l1vxxx := .T.

a1fxx[_P91XXXXX] := n68xxxx

If n68xxxx > 0
	For nI:=1 To Len(a3xx[nMxx][1])
		a1fxx[_P91XXXXX] -=  Round(xMoeda(a3xx[nMxx][1][nI][_P2JXX],a3xx[nMxx][1][nI][_M2EXX],a1fxx[_P5GXXXXXX],,5,a19xxxxxx[a3xx[nMxx][1][nI][_M2EXX]][2],a19xxxxxx[a1fxx[_P5GXXXXXX]][2]),MsDecimais(a1fxx[_P5GXXXXXX])   )
	Next
Endif
If a1fxx[_P91XXXXX]<= 0 .And. n68xxxx > 0
	Aviso(STR0163,STR0166 + STR0167 + STR0168,{"OK"} ) //"Valor"###"Este campo so devera ser"###"informado quando o valor "###"a pagar for maior que o total"
	a1fxx[_P91XXXXX]:= a1fxx[_P5FXXXXXX]
	n68xxxx:=0
	o19xxxxx:Refresh()
	Return(.F.)
EndIf
If a1fxx[_P90XXXXX] <> a1fxx[_P91XXXXX] .Or. a1fxx[_P5FXXXXXX] <> a1fxx[_P5GXXXXXX]
	If a1fxx[_P5FXXXXXX]>0
		a1xxxxxxxxx(a1fxx[_P90XXXXX],	a1fxx[_P5FXXXXXX], -1)
	EndIf
	If a1fxx[_P5GXXXXXX] > 0
		a1xxxxxxxxx(a1fxx[_P91XXXXX],	a1fxx[_P5GXXXXXX],  1)
    EndIf
	For nP	:=	1	To	Len(a3xx[nMxx][2])
		a1xxxxxxxxx(a3xx[nMxx][2][nP][5],1, 1)
	Next nP
	c2mxxxxx :=	aGxxxx[nMxx][H59XXXXXX]
	cKxxx    := aGxxxx[nMxx][H41XXX]

	SA2->( dbSetOrder(1) )
	SA2->( dbSeek(xFilial("SA2")+c2mxxxxx+cKxxx) )
	If !RQxxxxxxxx(@a2fxxxxxxx)
		a3xx	:=	{}
	Endif

	nValorPA1	:=	Round(xMoeda(a1fxx[_P91XXXXX],a1fxx[_P5GXXXXXX],1,,5,a19xxxxxx[a1fxx[_P5GXXXXXX]][2]),MsDecimais(1))

	a6xxxxxxxx(nMxx,a3xx,,,0,,0,,0,,0,,0,,,0,,0,,nValorPA1,,a2fxxxxxxx,l1vxxx,.F.)

	For nP	:=	1	To	Len(a3xx[nMxx][2])
		a1xxxxxxxxx(a3xx[nMxx][2][nP][5],1, -1)
	Next nP

	a1fxx[_P5FXXXXXX]	:=	a1fxx[_P5GXXXXXX]
	a1fxx[_P90XXXXX]	:=	a1fxx[_P91XXXXX]
EndIf
Return .T.

Function aDxxxxxxx(n1,n2,n3,n4)
Local nUxxxxxxx	:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_MOEDA"})
Local n9xxxxx	:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_VALOR"})
n0xx := n0xx +1

If(n0xx%2)==0
	Return()
EndIf

If a1dxx[n][Len(a1dxx[n])]
	a1xxxxxxxxx(a1dxx[n][n9xxxxx],	Val(a1dxx[n][nUxxxxxxx]), -1)
Else
	a1xxxxxxxxx(a1dxx[n][n9xxxxx],	Val(a1dxx[n][nUxxxxxxx]), 1)
Endif

If Type("o1ixxx")<> "U" .And. o1ixxx <> Nil
	o1ixxx:Refresh()
Endif
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³aSxxxxxxxx ºAutor  ³Paulo Augusto       º Data ³  04/03/05  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Linha OK   da digitacao dos titulos usados para pagar       º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function aSxxxxxxxx(o1ixxx,l1x)
Local n4bxxxx		:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_MOEDA"})
Local n3fxxxxxx 	:=	Ascan(a4axxxx,{|X| Alltrim(X[2]) == "EK_VALOR"})
Local nX
Local a69xxxx	:=	aClone(a4ixxxx)

l1x	:=	Iif(l1x=Nil,.F.,l1x)
If lBxxxx == Nil
	lBxxxx := (GetNewPar("MV_RETPA","N") == "S")
EndIf
If l1x
	aFill(a69xxxx,0)
Endif

For nX	:=	1	To	Len(a1dxx)
	If Val(a1dxx[nX][n4bxxxx])	>	0 .And. !a1dxx[nX][Len(a1dxx[nX])]
		a69xxxx[Val(a1dxx[nX][n4bxxxx])]	+=	a1dxx[nX][n3fxxxxxx] * Iif(l1x,1,-1)
	Endif
Next

a4ixxxx[Len(a4ixxxx)]	:=	0
For nX	:=	1	To	Len(a19xxxxxx)
	If l1x .And. !lBxxxx
		a4ixxxx[Len(a4ixxxx)]	+=	Round(xMoeda(a69xxxx[nX],nX,n1axxxxxx,,5,a19xxxxxx[nX][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
	Else
		a4ixxxx[Len(a4ixxxx)]	+=	Round(xMoeda(a69xxxx[nX],nX,n1axxxxxx,,5,a19xxxxxx[nX][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
	Endif
Next

// Arredonda o total em moeda corrente. (Apresentava msg de saldo insuficiente por problema de arredondamento.) // Guilherme
a4ixxxx[Len(a4ixxxx)] := Round(a4ixxxx[Len(a4ixxxx)],MsDecimais(n1axxxxxx))
If l1x .And. !lBxxxx
	n13xxx	:=	a4ixxxx[Len(a4ixxxx)]
	o1lxxx:Refresh()
Endif

If o1ixxx <> Nil
	o1ixxx:Refresh()
Endif
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³FTxxxxxxxx ºAutor  ³Paulo Augusto       º Data ³  04/04/05  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Recalculo das Retencoes para Sujeitos Multiplos             º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTxxxxxxxx(aNxxxxxx,a1yxx)
Local a5qxxxxx := {}
Local nI:=1
Local n2ixxxxx:= 0
Local n1vxxxx := 0
Local n1wxxxx := 0
Local n5rxxxxx:= 0

For nI:= 1 to Len(aNxxxxxx)
	n2ixxxxx:=a1yxx[1][2] * aNxxxxxx[nI][4]
	n1vxxxx :=a1yxx[1][4] * aNxxxxxx[nI][4]
	n1wxxxx :=a1yxx[1][5] * aNxxxxxx[nI][4]
	n5rxxxxx:=a1yxx[1][6] * aNxxxxxx[nI][4]

	If aNxxxxxx[nI][4] > 0
		Aadd(a5qxxxxx,{"",n2ixxxxx,a1yxx[1][3],n1vxxxx,n1wxxxx,n5rxxxxx,a1yxx[1][7],a1yxx[1][8],a1yxx[1][9],aNxxxxxx[nI][2],aNxxxxxx[nI][3]})
	EndIf
Next

Return(a5qxxxxx)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³Fa085RatSussºAutor  ³Paulo Augusto     ºFecha ³  04/07/05   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Rateio do SUSS Lei 1784                                    º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FExxxxxxxxxx(c2mxxxxx,cKxxx)
Local a1gxxxxx:= SA2->(GetArea())
Local a63xxxx:= {}
Local l5sxxxxx :=.F.

DbSelectArea("SA2")
DbSetOrder(1)
DbSeek(xFilial("SA2")+c2mxxxxx+cKxxx)
If SA2->(FieldPos("A2_PROVEMP")) > 0  .and. SA2->A2_PROVEMP == 1
	l5sxxxxx :=.T.
EndIf

If SA2->(FieldPos("A2_CODCOND")*FieldPos("A2_CONDO")*FieldPos("A2_PERCCON")) > 0 .And.SA2->A2_CONDO == "1"
	c5oxxxxx := SA2->A2_CODCOND
	DbSelectArea("SA2")
	DbSetOrder(1)
	DbSeek(xFilial("SA2")+c5oxxxxx)
	//*FAZ RATEIO ENTRE OS CONDOMINOS*//
	While !EOF() .And. xFilial("SA2") == SA2->A2_FILIAL .And. c5oxxxxx == SA2->A2_CODCOND
		If SA2->A2_CONDO =="2"//*SE CONDOMINO*//
		   AAdd(a63xxxx,{A2_COD,A2_LOJA,A2_PERCCON/100,l5sxxxxx})
		Endif
		DbSkip()
	Enddo
Endif

If Len(a63xxxx)==0//*CASO NAO SEJAM ACHADOS CONDOMINOS*//
	AAdd(a63xxxx,{c2mxxxxx,cKxxx,1,l5sxxxxx})
Endif

RestArea(a1gxxxxx)

Return(a63xxxx)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F5xxxxxx  ºAutor  ³Paulo Augusto       º Data ³  14/09/06   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Valida a digitacao do valor da moeda selecionada            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F5xxxxxx()
Local n20xxx	:=Ascan(a1bxxxxx,{|x| Alltrim(x[2])=="NVLMDINF"})
Local nUxxxxxxx	:= Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_MOEDA"})
Local n3txxxxxx	:= Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_PAGAR"})
Local n3fxxxxxx	:=	Ascan(a4axxxx,{|x| Alltrim(X[2])=="E2_VALOR"})
Local n3bxxxxxx	:=	Ascan(a4axxxx,{|x| Alltrim(X[2])=="E2_SALDO"})
Local n3cxxxxxx	:=	Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_JUROS"})
Local n3axxxxxx	:=	Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_MULTA"})
Local n3sxxxxxx :=	Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_DESCONT"})
Local n4sxxxxx 	:= Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_PREFIXO"})
Local n6xxxxx 	:= Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_NUM"})
Local n3uxxxxxx := Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_PARCELA"})
Local n3vxxxxxx := Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_EMISSAO"})
Local n3wxxxxxx := Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_FORNECE"})
Local n4txxxxx 	:= Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_LOJA"})
Local nDxxxxxx	:= Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_TIPO"})
Local nUxxxxxxxxx := &(ReadVar())
Local nWxxxxxxxxx	:= 0
Local n3exxxxxxx	:= 	Ascan(a4axxxx,{|x| Alltrim(x[2])=="E2_VLBXPAR"})
Local lOxx	:=	.T.
Local n6axxxx:=0
Local n4exxxxxx:=0
Local n3jxxxx := 0
Local n4oxxxx := 0

lGxxxxx := IIf( Type("lGxxxxx")=="U", Iif(SE2->(FieldPos("E2_VLBXPAR")>0),.T.,.F.), lGxxxxx)

If n3bxxxxxx > 0 .or. n3exxxxxxx >0
	n4exxxxxx := Iif(a1dxx[n][n20xxx]>=0,Round(xMoeda(nUxxxxxxxxx,n1axxxxxx,a1dxx[n][nUxxxxxxx],,5,a19xxxxxx[n1axxxxxx][2],a19xxxxxx[a1dxx[n][nUxxxxxxx]][2]),MsDecimais(a1dxx[n][nUxxxxxxx])),0)
	nWxxxxxxxxx := Iif(a1dxx[n][n3bxxxxxx]>0,a1dxx[n][n3bxxxxxx],0) + a1dxx[n][n3txxxxxx]
	If lGxxxxx
		nWxxxxxxxxx :=Iif(a1dxx[n][n3exxxxxxx] > 0,a1dxx[n][n3exxxxxxx],nWxxxxxxxxx)
	EndIf
	If cPaisLoc == "EQU"
		n3jxxxx := SomaAbat(a1dxx[n][n4sxxxxx],a1dxx[n][n6xxxxx],a1dxx[n][n3uxxxxxx],"P",a1dxx[n][nUxxxxxxx],a1dxx[n][n3vxxxxxx],a1dxx[n][n3wxxxxxx],a1dxx[n][n4txxxxx],,,a1dxx[n][nDxxxxxx])
		n4oxxxx := (nWxxxxxxxxx + a1dxx[n][n3axxxxxx]+ a1dxx[n][n3cxxxxxx]) - a1dxx[n][n3sxxxxxx]
		n4oxxxx := n4oxxxx - n3jxxxx
	Else
		n4oxxxx := (nWxxxxxxxxx + a1dxx[n][n3axxxxxx]+ a1dxx[n][n3cxxxxxx]) - a1dxx[n][n3sxxxxxx]
	EndIf
	If	n4exxxxxx  > n4oxxxx
		MsgStop(OemToAnsi(STR0119)) //"El valor tipeado es MAYOR que el saldo"
		lOxx:=.F.
	ElseIf n4exxxxxx < 0
		MsgStop(OemToAnsi(STR0120)) //"El valor debe ser MAYOR o IGUAL a 0"
		lOxx:=.F.
	EndIf
Else
	MsgStop(OemToAnsi(STR0129)) //"Habilite el campo E2_SALDO via configurador"
	lOxx:=.F.
Endif
If lOxx
	a1dxx[n][n3txxxxxx]:= n4exxxxxx
	a1dxx[n][n3bxxxxxx]:=nWxxxxxxxxx -  n4exxxxxx
	a1dxx[n][n20xxx]:= M->NVLMDINF
EndIf
Return( lOxx )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³21/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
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
±±ÀÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef(nZxxxxxx,n10xxxxx)
Local l5txxxxx := ExistBlock("F085ABT")
	Local aRotina  := {}

	AAdd(aRotina, { OemToAnsi(STR0007), 'PesqBrw(c7xxxx,c6xxxx)', 0, 1})				//"Buscar"
	AAdd(aRotina, { OemToAnsi(STR0009), 'AxVisual("SE2",SE2->(RECNO()),2)', 0, 2})		//"Visualizar"
	AAdd(aRotina, { OemToAnsi(STR0010), 'A0xxxxxxxx(@nZxxxxxx,@n10xxxxx)', 0, 3})		// Pago Automatico
	AAdd(aRotina, { OemToAnsi(STR0136), 'AIxxxxxxxx()', 0, 3})							// Generar PA
	AAdd(aRotina, { OemToAnsi(STR0070), 'F9xxxxxxxx()', 0, 3})							// Modificar tasas
	If cPaisLoc=="PER"
		AAdd(aRotina, {OemToAnsi(STR0274), 'F1vxxxxxxx(a1dxxxxxx)', 0, 6, , .F.})		// Certificado de Percepción
	EndIf
	AAdd(aRotina, { OemToAnsi(STR0239), 'f3xxxxxxxxxxx()', 0, 6, , .F.})

	If l5txxxxx
		aRotina := Execblock ("F085ABT",.F.,.F.,aRotina)
	EndIf

Return(aRotina)


/*/{Protheus.doc} aLxxxxxxxxxx
	Actualizacion de campos de impuestos en tablas SE5 y SEK.
	@type  Function
	@since 12/10/2021
	@version 1.0
	@param c6bxxxx, string, Filial del documento
	@example
		aLxxxxxxxxxx(c6bxxxx)
	/*/
Static Function aLxxxxxxxxxx(c6bxxxx)
Local a10xx      := GetArea()
LOCAL _V5uxxxxx  := 0
Local _V5vxxxxx  := 0
Local _V5wxxxxx  := 0
Local _V5yxxxxx  := 0
Local _V5zxxxxx  := 0
Local _V60xxxxx  := 0
Local _P20xx     := 0
Local _P6cxxxx   := 0
Local _V61xxxxx  := 0
Local _V62xxxxx  := 0
Local _V63xxxxx  := 0
Local _V64xxxxx  := 0
Local _V65xxxxx  := 0
Local _V66xxxxx  := 0
LOCAL _B6dxxxx  := 0
Local _B6exxxx  := 0
Local _B6fxxxx  := 0
Local _B6gxxxx  := 0
Local _B6hxxxx  := 0
Local _B6ixxxx  := 0
LOCAL _A6jxxxx  := 0
Local _A6kxxxx  := 0
Local _A6lxxxx  := 0
Local _A6mxxxx  := 0
Local _A6nxxxx  := 0
Local _A6oxxxx  := 0

Local a2hxxx   := {} //campos das tabelas SEK e SE5 a serem gravados.
Local nX

Default c6bxxxx := xFilial("SEK")

dbSelectArea("SE2")
SE2->(dbSetOrder(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA

If SE2->(MsSeek( c6bxxxx + SEK->(EK_PREFIXO+EK_NUM+EK_PARCELA+EK_TIPO+EK_FORNECE+EK_LOJA )))

	_P20xx   := (SEK->EK_VALOR   * 100) / SE2->E2_VALOR
	_P6cxxxx := (SEK->EK_DESCONT * 100) / SE2->E2_VALOR

	If SE2->E2_VALIMP1 > 0
		_V5uxxxxx := SE2->E2_VALIMP1 * (_P20xx / 100)
		_B6dxxxx := SE2->E2_BASIMP1 * (_P20xx / 100)
		_A6jxxxx := SE2->E2_ALQIMP1
	EndIf
	If SE2->E2_VALIMP2 > 0
		_V5vxxxxx := SE2->E2_VALIMP2 * (_P20xx / 100)
		_B6exxxx := SE2->E2_BASIMP2 * (_P20xx / 100)
		_A6kxxxx := SE2->E2_ALQIMP2
	EndIf
	If SE2->E2_VALIMP3 > 0
		_V5wxxxxx := SE2->E2_VALIMP3 * (_P20xx / 100)
		_B6fxxxx := SE2->E2_BASIMP3 * (_P20xx / 100)
		_A6lxxxx := SE2->E2_ALQIMP3
	EndIf
	If SE2->E2_VALIMP4 > 0
		_V5yxxxxx := SE2->E2_VALIMP4 * (_P20xx / 100)
		_B6gxxxx := SE2->E2_BASIMP4 * (_P20xx / 100)
		_A6mxxxx := SE2->E2_ALQIMP4
	EndIf
	If SE2->E2_VALIMP5 > 0
		_V5zxxxxx := SE2->E2_VALIMP5 * (_P20xx / 100)
		_B6hxxxx := SE2->E2_BASIMP5 * (_P20xx / 100)
		_A6nxxxx := SE2->E2_ALQIMP5
	EndIf
	If SE2->E2_VALIMP6 > 0
		_V60xxxxx := SE2->E2_VALIMP6 * (_P20xx / 100)
		_B6ixxxx := SE2->E2_BASIMP6 * (_P20xx / 100)
		_A6oxxxx := SE2->E2_ALQIMP6
	EndIf
	If SEL->EL_DESCONT > 0 .and. SE2->E2_VALIMP1 > 0
		_V61xxxxx  := SE2->E2_VALIMP1 * (_P6cxxxx / 100)
	EndIf
	If SEL->EL_DESCONT > 0 .and. SE2->E2_VALIMP2 > 0
		_V62xxxxx  := SE2->E2_VALIMP2 * (_P6cxxxx / 100)
	EndIf
	If SEL->EL_DESCONT > 0 .and. SE2->E2_VALIMP3 > 0
		_V63xxxxx  := SE2->E2_VALIMP3 * (_P6cxxxx / 100)
	EndIf
	If SEL->EL_DESCONT > 0 .and. SE2->E2_VALIMP4 > 0
		_V64xxxxx  := SE2->E2_VALIMP4 * (_P6cxxxx / 100)
	EndIf
	If SEL->EL_DESCONT > 0 .and. SE2->E2_VALIMP5 > 0
		_V65xxxxx  := SE2->E2_VALIMP5 * (_P6cxxxx / 100)
	EndIf
	If SEL->EL_DESCONT > 0 .and. SE2->E2_VALIMP6 > 0
		_V66xxxxx  := SE2->E2_VALIMP6 * (_P6cxxxx / 100)
	EndIf

	//Campos da tabela SEK
	//             Tab.      Campo        Valor
	Aadd(a2hxxx, {"SEK", "EK_VALIMP1", _V5uxxxxx})
	Aadd(a2hxxx, {"SEK", "EK_VALIMP2", _V5vxxxxx})
	Aadd(a2hxxx, {"SEK", "EK_VALIMP3", _V5wxxxxx})
	Aadd(a2hxxx, {"SEK", "EK_VALIMP4", _V5yxxxxx})
	Aadd(a2hxxx, {"SEK", "EK_VALIMP5", _V5zxxxxx})
	Aadd(a2hxxx, {"SEK", "EK_VALIMP6", _V60xxxxx})
	Aadd(a2hxxx, {"SEK", "EK_BASIMP1", _B6dxxxx})
	Aadd(a2hxxx, {"SEK", "EK_BASIMP2", _B6exxxx})
	Aadd(a2hxxx, {"SEK", "EK_BASIMP3", _B6fxxxx})
	Aadd(a2hxxx, {"SEK", "EK_BASIMP4", _B6gxxxx})
	Aadd(a2hxxx, {"SEK", "EK_BASIMP5", _B6hxxxx})
	Aadd(a2hxxx, {"SEK", "EK_BASIMP6", _B6ixxxx})
	Aadd(a2hxxx, {"SEK", "EK_ALQIMP1", _A6jxxxx})
	Aadd(a2hxxx, {"SEK", "EK_ALQIMP2", _A6kxxxx})
	Aadd(a2hxxx, {"SEK", "EK_ALQIMP3", _A6lxxxx})
	Aadd(a2hxxx, {"SEK", "EK_ALQIMP4", _A6mxxxx})
	Aadd(a2hxxx, {"SEK", "EK_ALQIMP5", _A6nxxxx})
	Aadd(a2hxxx, {"SEK", "EK_ALQIMP6", _A6oxxxx})
	Aadd(a2hxxx, {"SEK", "EK_IMPDES1", _V61xxxxx})
	Aadd(a2hxxx, {"SEK", "EK_IMPDES2", _V62xxxxx})
	Aadd(a2hxxx, {"SEK", "EK_IMPDES3", _V63xxxxx})
	Aadd(a2hxxx, {"SEK", "EK_IMPDES4", _V64xxxxx})
	Aadd(a2hxxx, {"SEK", "EK_IMPDES5", _V65xxxxx})
	Aadd(a2hxxx, {"SEK", "EK_IMPDES6", _V66xxxxx})

	//Campos da tabela SE5
	//             Tab.      Campo        Valor
	Aadd(a2hxxx, {"SE5", "E5_VALIMP1", _V5uxxxxx})
	Aadd(a2hxxx, {"SE5", "E5_VALIMP2", _V5vxxxxx})
	Aadd(a2hxxx, {"SE5", "E5_VALIMP3", _V5wxxxxx})
	Aadd(a2hxxx, {"SE5", "E5_VALIMP4", _V5yxxxxx})
	Aadd(a2hxxx, {"SE5", "E5_VALIMP5", _V5zxxxxx})
	Aadd(a2hxxx, {"SE5", "E5_VALIMP6", _V60xxxxx})
	Aadd(a2hxxx, {"SE5", "E5_BASIMP1", _B6dxxxx})
	Aadd(a2hxxx, {"SE5", "E5_BASIMP2", _B6exxxx})
	Aadd(a2hxxx, {"SE5", "E5_BASIMP3", _B6fxxxx})
	Aadd(a2hxxx, {"SE5", "E5_BASIMP4", _B6gxxxx})
	Aadd(a2hxxx, {"SE5", "E5_BASIMP5", _B6hxxxx})
	Aadd(a2hxxx, {"SE5", "E5_BASIMP6", _B6ixxxx})
	Aadd(a2hxxx, {"SE5", "E5_ALQIMP1", _A6jxxxx})
	Aadd(a2hxxx, {"SE5", "E5_ALQIMP2", _A6kxxxx})
	Aadd(a2hxxx, {"SE5", "E5_ALQIMP3", _A6lxxxx})
	Aadd(a2hxxx, {"SE5", "E5_ALQIMP4", _A6mxxxx})
	Aadd(a2hxxx, {"SE5", "E5_ALQIMP5", _A6nxxxx})
	Aadd(a2hxxx, {"SE5", "E5_ALQIMP6", _A6oxxxx})

	//verifica se o campo existe e grava o valor na tabela
	For nX := 1 to Len(a2hxxx)
		//a2hxxx[nX,1] = Tabela
		//a2hxxx[nX,2] = Campo
		//a2hxxx[nX,3] = Valor a ser atribuido no campo

		//verifica se o campo existe.
		If (a2hxxx[nX,1])->(FieldPos(a2hxxx[nX,2]))> 0
			RecLock(a2hxxx[nX,1], .F.)
			//atribuição de valor no campo, caso o mesmo exista.
			(a2hxxx[nX,1])->&(a2hxxx[nX,2]) := a2hxxx[nX,3]
			MsUnlock()
		Endif
	Next nX

	dbSelectArea("SEK")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SEK->EK_TIPODOC == "TB"
		PcoDetLan("000313","01","F0xxxxxx")

	ElseIf SEK->EK_TIPODOC == "PA"
		PcoDetLan("000313","02","F0xxxxxx")

	ElseIf SEK->EK_TIPODOC == "CT"
		PcoDetLan("000313","03","F0xxxxxx")

	ElseIf SEK->EK_TIPODOC == "CP"
		PcoDetLan("000313","04","F0xxxxxx")

	ElseIf SEK->EK_TIPODOC == "RG"
		PcoDetLan("000313","05","F0xxxxxx")

	EndIf

EndIf

RestArea( a10xx )

RETURN .T.

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° CalcRetIR° Autor ° Paulo Augusto       ° Data ° 18.07.06 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes de IR .                        °°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° F0xxxxxx                                                   °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/
Static Function CExxxxxxx(cAxxxxx,nWxxxx,nYxxxx)
Local n47xxxxx := 0
Local a2ixxx := {}
Local l5kxxxxx	:=.F.
Local a10xx:=GetArea()
Local n2exxx := 0
Local n2fxxx := 0
Local n2vxxxxx := 0
Local n5yxxxx := 0
Local n5zxxxx := 0
Local nI
DEFAULT nWxxxx := 1

If cPaisLoc == "PAR"
	a1hxxxxx:=GetArea()
	dbSelectArea("SF1")
	dbSetOrder(1)
	If lExxxx
		SF1->(dbSeek(SE2->E2_MSFIL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA))
	Else
		dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
	EndIf
	 a10xx:=GetArea()
	dbSelectArea("SD1")
	SD1->(DbSetOrder(1))
	If lExxxx
		SD1->(DbSeek(SF1->F1_MSFIL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
	Else
		SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
	EndIf
	Do while Iif(lExxxx,SF1->F1_MSFIL,xFilial("SD1"))==SD1->D1_FILIAL.And.SF1->F1_DOC==SD1->D1_DOC.AND.;
							SF1->F1_SERIE==SD1->D1_SERIE.AND.SF1->F1_FORNECE==SD1->D1_FORNECE;
							.AND.SF1->F1_LOJA==SD1->D1_LOJA.AND.!SD1->(EOF())
		a2rxxxx := TesImpInf(SD1->D1_TES)
		For nI := 1 To Len(a2rxxxx)
			If "RIR"$Trim(a2rxxxx[nI][01]) .Or. "R15"$Trim(a2rxxxx[nI][01])
				n2fxxx:=SD1->(FieldGet(FieldPos(a2rxxxx[nI][02])))
				n5yxxxx:=SD1->(FieldGet(FieldPos(a2rxxxx[nI][07])))
				n5zxxxx := SD1->(FieldGet(FieldPos(a2rxxxx[nI][10])))
				n2exxx += n2fxxx
				n2vxxxxx += n5yxxxx
			Endif
		Next
	 SD1->(DbSkip())
	Enddo

	nMxxx := xMoeda(nYxxxx, SE2->E2_MOEDA, 1, SE2->E2_EMISSAO, 5) / xMoeda(SF1->F1_VALBRUT, SF1->F1_MOEDA, 1, SE2->E2_EMISSAO, 5)
	n2vxxxxx :=	n2vxxxxx * nMxxx
	nTotImpIR := n2exxx * nMxxx
	RestArea(a10xx)



	If AllTrim(SF1->F1_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
				Iif(lExxxx,SF1->F1_MSFIL,xFilial("SD1"))+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
				SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA

				AAdd(a2ixxx,array(9))
				a2ixxx[Len(a2ixxx)][1] := SF1->F1_DOC         		//FE_NFISCAL
				a2ixxx[Len(a2ixxx)][2] := SF1->F1_SERIE       		//FE_SERIE
				a2ixxx[Len(a2ixxx)][3] := Round(xMoeda(n2vxxxxx,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))* nWxxxx	//FE_VALBASE
				a2ixxx[Len(a2ixxx)][4] := Round(xMoeda(nTotImpIR,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))* nWxxxx	//FE_VALIMP
				a2ixxx[Len(a2ixxx)][5] := SA2->A2_PORIVA
				a2ixxx[Len(a2ixxx)][6] := a2ixxx[Len(a2ixxx)][4]
				a2ixxx[Len(a2ixxx)][7] := SE2->E2_VALOR
				a2ixxx[Len(a2ixxx)][8] := SE2->E2_EMISSAO
				a2ixxx[Len(a2ixxx)][9] := n5zxxxx
	EndIf
	RestArea(a1hxxxxx)
//+---------------------------------------------------------------------+
//° Obter Impostos somente qdo a Empresa Usuario for Agente de Retençäo.°
//+---------------------------------------------------------------------+
ElseIf  SA2->(FieldPos("A2_RETIR"))>0

	DbSelectArea("SED")
	If SED->(FieldPos("ED_IRALIQ"))>0
	   	If (SED->(dbSeek(xFilial("SED")+SE2->E2_NATUREZ) ))
		    nVxxx :=SED->ED_IRALIQ
			l5kxxxxx:=.T.
		EndIf
	EndIf

EndIf
RestArea(a10xx)
//+---------------------------------------------------------------------+
//° Obter Impostos somente qdo a Empresa Usuario for Agente de Retençäo.°
//+---------------------------------------------------------------------+
If  SA2->(FieldPos("A2_RETIR"))>0 .And. l5kxxxxx

	SA2->( dbSetOrder(1) )
	SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o fornecedor retem IR e se e estrangeiro              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula a retencao.                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	n47xxxxx := Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1))

	AAdd(a2ixxx,array(8))
	a2ixxx[Len(a2ixxx)][1] := SE2->E2_NUM      //FE_NFISCAL
	a2ixxx[Len(a2ixxx)][2] := SE2->E2_PREFIXO  //FE_SERIE
	a2ixxx[Len(a2ixxx)][3] := n47xxxxx*nWxxxx	//FE_VALBASE
	a2ixxx[Len(a2ixxx)][4] := n47xxxxx*nWxxxx  //FE_VALIMP
	a2ixxx[Len(a2ixxx)][5] := nVxxx  //FE_PORCRET
	a2ixxx[Len(a2ixxx)][6] := (a2ixxx[Len(a2ixxx)][4]*(nVxxx/100))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Generar Titulo de Impuesto no Contas a Pagar.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	a2ixxx[Len(a2ixxx)][7] := SE2->E2_VALOR
	a2ixxx[Len(a2ixxx)][8] := SE2->E2_EMISSAO

EndIf

Return a2ixxx


/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° CUxxxxxxxx ° Autor ° Bruno Sobieski      ° Data ° 18.05.08 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes sobre IRC (Portugal)            °°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° PAGO007                                                    °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/
Static Function CUxxxxxxxx(nWxxxx,nYxxxx)
Local l2qxxxxx	:=	.T.
Local a6pxxxx	:=	{}
DEFAULT nWxxxx	:=	1

If ExistBlock("F0851IMP")
	l2qxxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"IRC",nWxxxx})
EndIf

If l2qxxxxx
	If nWxxxx == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fornecedor ‚ Reter IRC                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SA2->A2_RETIRC == "1"

			While Alltrim(SF1->F1_ESPECIE) <> AllTrim(SE2->E2_TIPO).And.SF1->(!EOF())
				SF1->(DbSkip())
				Loop
			Enddo

			If AllTrim(SF1->F1_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
				xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
				F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA

				AAdd(a6pxxxx,array(8))
				a6pxxxx[Len(a6pxxxx)][1] := SF1->F1_DOC         		//FE_NFISCAL
				a6pxxxx[Len(a6pxxxx)][2] := SF1->F1_SERIE       		//FE_SERIE
				a6pxxxx[Len(a6pxxxx)][3] := Round(xMoeda(SF1->F1_BASIMP2,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALBASE
				a6pxxxx[Len(a6pxxxx)][4] := 100
				a6pxxxx[Len(a6pxxxx)][5] := Round(xMoeda(SF1->F1_VALIMP2a,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALIMP
				a6pxxxx[Len(a6pxxxx)][6] := a6pxxxx[Len(a6pxxxx)][5]
				a6pxxxx[Len(a6pxxxx)][7] := SE2->E2_VALOR
				a6pxxxx[Len(a6pxxxx)][8] := SE2->E2_EMISSAO
			Endif
		Endif

	Else
		dbSelectArea("SF2")
		dbSetOrder(1)
		dbSeek(xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
		SA2->( dbSetOrder(1) )
		SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fornecedor ‚ Reter IRC                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SA2->A2_RETIRC == "1"

			While Alltrim(SF2->F2_ESPECIE)<>AllTrim(SE2->E2_TIPO).And.!EOF()
				SF2->(DbSkip())
				Loop
			Enddo

			If AllTrim(SF2->F2_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
				xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
				F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA

				AAdd(a6pxxxx,array(8))

				a6pxxxx[Len(a6pxxxx)][1] := SF2->F2_DOC         		//FE_NFISCAL
				a6pxxxx[Len(a6pxxxx)][2] := SF2->F2_SERIE       		//FE_SERIE
				a6pxxxx[Len(a6pxxxx)][3] := Round(xMoeda(SF2->F2_BASIMP2,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALBASE
				a6pxxxx[Len(a6pxxxx)][4] := 100
				a6pxxxx[Len(a6pxxxx)][5] := Round(xMoeda(SF2->F2_VALIMP2,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALIMP
				a6pxxxx[Len(a6pxxxx)][6] := a6pxxxx[Len(a6pxxxx)][5]
				a6pxxxx[Len(a6pxxxx)][7] := SE2->E2_VALOR
				a6pxxxx[Len(a6pxxxx)][8] := SE2->E2_EMISSAO
			Endif
		Endif
	Endif
Endif
Return a6pxxxx

Function FMxxxxxxxxxx(n18xxx,o2jxxx)
Local n24xxx	:=	0
Local nX
Local lOxx	:=	.T.
If lOxx .And. !("EK_TPDESP"$ReadVar())
	For nX:= 1 to Len(a1dxx)
		If !a1dxx[nX,Len(a1dxx[nX]) ]
			IF n==nX
				If "EK_MOEDA" $ READVAR()
					nMoeAtu := 	Val(M->EK_MOEDA)
					nValAtu	:=	a1dxx[nX,2]
				Else
					nMoeAtu := 	Val(a1dxx[nX,3])
					nValAtu	:=	M->EK_VALOR
				Endif
			Else
				nMoeAtu := 	Val(a1dxx[nX,3])
				nValAtu	:=	a1dxx[nX,2]
	  	Endif
			n24xxx	+=	 Round(xMoeda(nValAtu,nMoeAtu,n18xxx,dDataBase,5,a19xxxxxx[nMoeAtu][2],a19xxxxxx[n18xxx][2]),MsDecimais(n18xxx))
		Endif
	Next
	o2jxxx:SetText(TransForm(n24xxx,'@E 999,999,999.99'))
Endif
Return lOxx

Function FFxxxxxxxxx()
Local lOxx		:=	.T.
If !a1dxx[n,Len(a1dxx[n])]
	If Empty(a1dxx[n,1]) .Or.Empty(a1dxx[n,2]).Or. Empty(a1dxx[n,3])
		Help(" ",1,'OBRIGAT')
		lOxx	:=	.F.
	Endif
Endif
Return lOxx

Static Function	GFxxxxxxx( c2mxxxxx,cKxxx,a19xx )
Local nX	:=	1

For nX:= 1 To Len(a19xx)
		RecLock("SEK",.T.)
		SEK->EK_FILIAL   := xFilial("SEK")
		SEK->EK_TIPODOC  := "DE" //Despesas
		SEK->EK_VALOR    := a19xx[nX][2]
		SEK->EK_SALDO    := a19xx[nX][2]
		SEK->EK_MOEDA    := AllTrim( a19xx[nX][3])
		SEK->EK_EMISSAO  := dDataBase
		SEK->EK_VLMOED1  := Round(xMoeda( a19xx[nX][2],Val(a19xx[nX][3]),1, dDataBase,5,a19xxxxxx[(Val(a19xx[nX][3]))][2]),MsDecimais(1))
		SEK->EK_ORDPAGO  := c22xxxxx
		SEK->EK_DTDIGIT  := dDataBase
		SEK->EK_FORNECE  := c2mxxxxx
		SEK->EK_LOJA     := cKxxx
		SEK->EK_FORNEPG  := c2mxxxxx
		SEK->EK_LOJAPG 	 := cKxxx
		If SEK->(FieldPos("EK_TPDESP"))<>0
			SEK->EK_TPDESP		:= a19xx[nX][1]
		EndIf
		If SEK->(FieldPos("EK_NATUREZ")) > 0
		   SEK->EK_NATUREZ:= c1txxxxxx
		Endif
		FPxxxxxxxx()
		MsUnlock()
Next nX

Return

Function P6xxxxxx(a10xxx)
Local n2kxxx :=0
Local n1oxxx:=0
Local n2lxxx:=0
Local nX:=0
Local nI:=0
Local n27xxxxx:= 1

For nI := 1 To Len(a10xxx)

	For nX := 1 To Len(a10xxx[nI][4])
		DbSelectArea('SE2')
		MsGoTo(a10xxx[nI][4][nX])
		c2mxxxxx := E2_FORNECE
		cKxxx    := E2_LOJA
		If (SE2->E2_TIPO $ MVPAGANT)
  			If lGxxxxx .and. SE2->E2_VLBXPAR > 0  .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
 				n2kxxx   += Round(xMoeda(SE2->E2_VLBXPAR,SE2->E2_MOEDA,1,dDataBase,5,a19xxxxxx[SE2->E2_MOEDA][2]),MsDecimais(1))
 			Else
  				n2kxxx   += Round(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,1,dDataBase,5,a19xxxxxx[SE2->E2_MOEDA][2]),MsDecimais(1))
 	   		EndIf
		ElseIf (SE2->E2_TIPO$MV_CPNEG)
  			If lGxxxxx .and. SE2->E2_VLBXPAR > 0  .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
 				n2lxxx   += Round(xMoeda(SE2->E2_VLBXPAR,SE2->E2_MOEDA,1,dDataBase,5,a19xxxxxx[SE2->E2_MOEDA][2]),MsDecimais(1))
 			Else
  				n2lxxx   += Round(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,1,dDataBase,5,a19xxxxxx[SE2->E2_MOEDA][2]),MsDecimais(1))
 	   		EndIf

		Else
  			If lGxxxxx .and. SE2->E2_VLBXPAR > 0  .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
   				n1oxxx   += Round(xMoeda(SE2->E2_VLBXPAR,SE2->E2_MOEDA,1,dDataBase,5,a19xxxxxx[SE2->E2_MOEDA][2]),MsDecimais(1))
  			Else
   				n1oxxx   += Round(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,1,dDataBase,5,a19xxxxxx[SE2->E2_MOEDA][2]),MsDecimais(1))
  			EndIf
		EndIf
	Next
	n27xxxxx:=(n1oxxx-(n2kxxx+n2lxxx) )/(n1oxxx-n2lxxx)

Next

Return n27xxxxx

Function P7xxxxxx(c2mxxxxx,cKxxx)
Local nX
Local nVxxx := 0
Local a67xxxxx := {}
Private a3pxxxxxxx := {0,0,0,0,0,{}}
Private c2mxxx	:=	"A  "

DEFAULT c2mxxxxx := ""
DEFAULT cKxxx    := ""

a3pxxxxxxx[1] := 1 		// nQuant
a3pxxxxxxx[2] := 1 		//nPrcVen
a3pxxxxxxx[3] := n13xxx	//nValorItem
a3pxxxxxxx[4] := 0.00
a3pxxxxxxx[5] := 0.00
a3pxxxxxxx[6] := {}

CalcTesXIp( "E",n13xxx /*nTotBaseImp*/, n13xxx/*nValorItem*/, ""/*cProduto*/, /*n84xxxxx*/, 1 /*nPosRow*/, "RAPIDA"/*cVenda*/ ,/*nDescontos*/,/*nDescTot*/,1 /*nMaxArray*/,/*aUltItem*/)

For nX:= 1 To Len(a3pxxxxxxx[6])
	If a3pxxxxxxx[6,nX,4] > 0
		If !("IB"$a3pxxxxxxx[6,nX,1])

		 	If a3pxxxxxxx[6,nX,2] > 0
		 		nVxxx += a3pxxxxxxx[6,nX,2]
		 	Else
		 		dbSelectArea("SFH")
		 		a67xxxxx := SFH->(GetArea())
		 		SFH->(dbSetOrder(1))

		 		If SFH->(dbSeek(xFilial("SFH")+c2mxxxxx+cKxxx+a3pxxxxxxx[6,nX,1]))
		 			nVxxx += SFH->FH_ALIQ
		 		Else
		 			nVxxx += 0
		 		Endif

		 		SFH->(RestArea(a67xxxxx))
		 	Endif

		Elseif  (a3pxxxxxxx[6,nX,20] == cDxxx .Or. Empty(a3pxxxxxxx[6,nX,20])) .And. "IB"$a3pxxxxxxx[6,nX,1]

		    If a3pxxxxxxx[6,nX,2] > 0
		    	nVxxx += a3pxxxxxxx[6,nX,2]
			Else
				dbSelectArea("SFH")
				a67xxxxx := SFH->(GetArea())
		 		SFH->(dbSetOrder(1))

		 		If SFH->(dbSeek(xFilial("SFH")+c2mxxxxx+cKxxx+a3pxxxxxxx[6,nX,1]+a3pxxxxxxx[6,nX,20]))
		 			nVxxx += SFH->FH_ALIQ
		 		Else
		 			nVxxx += 0
		 		Endif

		 		SFH->(RestArea(a67xxxxx))
			Endif

		Endif
	EndIf
Next
Return nVxxx

Function FGxxxxxxx(oUxx,a3xx,c18x,o17x,oTxx,nSxx,n13xxx,n3sxxxxx,o3txxxxx,n1nxxx,o1mxxx,n2cxxxx,o3bxxxx,n3wxxxxx,o3vxxxxx)
Local nX,nA,nP,nC
Local o4xx,o36xxxxxx
Local l37xxxxxx	:=	.F.
Local a1axx
Local a1exxxx
Local o41xxxxx
Local nVxx
Local l1dxxxxx := .F.

Local o3lxxxx
Static aWxx
Private	o6qxxxx,n48xxxxx	:=	0,n49xxxxx	:=	0,n45xxxx:=0
Private	o2nxxx ,o4axxxxx ,o4bxxxxx ,o2oxxx,o6rxxxx, o68xxxxx

//Verifica se o fornecedor atualizado é monotributista

DEFINE MSDIALOG o4xx FROM 30,40  TO 300,550 TITLE OemToAnsi(STR0189) Of oUxx PIXEL  // "Orden de pago del proveedor "

//Titulos por pagar
@ 17,004 To 85,250 Pixel Of  o4xx LABEL OemToAnsi(STR0089)

@ 25,006 SAY OemToAnsi(STR0185)  	Size 70,08  Of o4xx Pixel COLOR CLR_HBLUE  //"Numero da operacao
@ 25,050 MSGET o2nxxx  Var cQxxxx    Valid FHxxxxxxx(cQxxxx,n12xxxx)Size 60,08 Pixel Of o4xx

@ 25,145 SAY OemToAnsi(STR0186)Size 70,08 Pixel Of o4xx COLOR CLR_HBLUE //Valor base para calculo da ret SUSS e IVA
@ 25,185 GET o6qxxxx Var n12xxxx  Valid FHxxxxxxx(cQxxxx,n12xxxx) .And. FVxxxxxxxx(1,c2mxxxxx,@c18x,o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@a3xx,cKxxx,c0x,cDxxx,o1mxxx,@n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,@n2cxxxx,o3vxxxxx,@n3wxxxxx,,,,,,o68xxxxx,c2nxxxxx) Size 60,08 Pixel Of o4xx Picture Tm(n12xxxx,19,n7xxx)

@ 38,006 SAY OemToAnsi(STR0187) SIZE 45, 7 OF o4xx PIXEL //Zona Geografica
@ 38,050 MSGET o2oxxx   VAR cPxxxx F3 "ZG" Picture "@S3"  Valid FVxxxxxxxx(1,c2mxxxxx,@c18x,o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@a3xx,cKxxx,c0x,cDxxx,o1mxxx,@n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,@n2cxxxx,o3vxxxxx,@n3wxxxxx,,,,,,o68xxxxx,c2nxxxxx) SIZE 15, 7 PIXEL OF o4xx // WHEN nJxxxx<>4

@ 38,145 SAY OemToAnsi(STR0188) SIZE 45, 7 OF o4xx PIXEL //Tipo de Obra
@ 38,185 MSGET o6rxxxx   VAR n11xxxx F3 "CO" Picture "@S3" Valid FVxxxxxxxx(1,c2mxxxxx,@c18x,o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@a3xx,cKxxx,c0x,cDxxx,o1mxxx,@n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,@n2cxxxx,o3vxxxxx,@n3wxxxxx,,,,,,o68xxxxx,c2nxxxxx) SIZE 15, 7 PIXEL OF o4xx // WHEN nJxxxx<>4

@ 50,006 SAY OemToAnsi(STR0184) SIZE 30, 7 OF o4xx PIXEL COLOR CLR_HBLUE //Codigo Fiscal
@ 50,050 MSGET oCx   VAR c0x	F3 "SF4" Picture "@S3"  Valid (ExistCpo("SF4",c0x) .And. FVxxxxxxxx(1,c2mxxxxx,@c18x,o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@a3xx,cKxxx,c0x,cDxxx,o1mxxx,@n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,@n2cxxxx,o3vxxxxx,@n3wxxxxx,,,,,,o68xxxxx,c2nxxxxx)) SIZE 15, 7 PIXEL OF o4xx // WHEN nJxxxx<>4

@ 50,145 SAY OemToAnsi(STR0159) SIZE 45, 7 OF o4xx PIXEL COLOR CLR_HBLUE //Provincia
@ 50,185 MSGET o1pxx   VAR cDxxx F3 "12" Picture "@!" Valid FVxxxxxxxx(1,c2mxxxxx,@c18x,o17x,oTxx,@nSxx,n13xxx,@n3sxxxxx,o3txxxxx,@a3xx,cKxxx,c0x,cDxxx,o1mxxx,@n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,@n2cxxxx,o3vxxxxx,@n3wxxxxx,,,,,,o68xxxxx,c2nxxxxx) SIZE 15, 7 PIXEL OF o4xx // WHEN nJxxxx<>4

	@ 85,004 To 120,250 Pixel Of o4xx LABEL OemToAnsi(STR0098) // "&Recalc. Ret."
	@ 95,006 SAY OemToAnsi("Ganancias : ")  		Size 40,08 Pixel Of  o4xx
	@ 95,050 SAY oTxx VAR nSxx Size 60,08 PIXEL OF o4xx Picture Tm(nSxx,19,n7xxx)  COLOR CLR_BLUE

	@ 95,110 SAY OemToAnsi("Ingresos Brutos : ") Size 40,08 Pixel Of  o4xx
	@ 95,154 SAY o1mxxx Var n1nxxx  Size 60,08 Pixel Of  o4xx Picture Tm(n1nxxx,19,n7xxx)  COLOR CLR_BLUE

	@ 105,110 SAY OemToAnsi("IVA : ")  Size 15,08 Pixel Of  o4xx
	@ 105,154 SAY o3bxxxx Var n2cxxxx  Size 60,08 Pixel Of  o4xx Picture Tm(n2cxxxx,19,n7xxx)  COLOR CLR_BLUE

	@ 105,006 SAY OemToAnsi("SUSS : ")  		Size 40,08 Pixel Of  o4xx
	@ 105,050 SAY o3vxxxxx VAR n3wxxxxx Size 60,08 PIXEL OF o4xx Picture Tm(n3wxxxxx,19,n7xxx)  COLOR CLR_BLUE

ACTIVATE MSDIALOG o4xx CENTERED ON INIT EnchoiceBar(o4xx,{||n1uxx:=1,if(FGxxxxxxxxx(cQxxxx,n12xxxx,cPxxxx,n11xxxx,c0x,cDxxx),o4xx:End(),n1uxx := 0)},{||o4xx:End()})

Return .T.

// Função para verificar se ja exiuste o numero de operacao informado
// caso exista o valor total da operação(valor utilizado ocmo base de calculo)
// nao poderá ser diferente do valor da operação original.
Function FHxxxxxxx()
DbSelectArea("SEK")
SEK->(dbSetOrder(2))
If SEK->(dbSeek(xFilial("SEK")+c2mxxxxx+cKxxx))    //criar um indide com numero da operacao
	cChaveSEK := xFilial("SEK")+SEK->EK_FORNECE+SEK->EK_LOJA
	While !SEK->(Eof()) .And. cChaveSEK == SEK->EK_FILIAL+SEK->EK_FORNECE+SEK->EK_LOJA
		If SEK->EK_TIPODOC =="PA"  .And. SEK->EK_NUMOPER == cQxxxx
			n12xxxx:=SEK->EK_TOTANT
		EndIf
		SEK->(dbSkip())
	End
EndIf
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F085VldRetºAutor  ³Ana PAula			 ºFecha ³  10/12/08   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Calcula retenções de IVA, SUSS, IB e Ganancias na inclussãoº±±
±±º          ³ de pagamentos antecipados quando o parametro MV_RETPA=S    º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FVxxxxxxxx(nPxx,c2mxxxxx,c18x,o17x,oTxx,nSxx,n13xxx,n3sxxxxx,o3txxxxx,a3xx,cKxxx,c0x,cDxxx,o1mxxx,n1nxxx,cPxxxx,n11xxxx,n12xxxx,o3bxxxx,n2cxxxx,o3vxxxxx,n3wxxxxx,n53xxxxx,n69xxxxx,n2bxxxxx,o3yxxxxx,n2dxxxxx,o68xxxxx,c2nxxxxx)
Local a1exxxx	:= {}
Local aGxx		:= {}
Local aHxxx		:= {}
Local a6sxxxx 	:= {}
Local a6txxxx 	:= {}
Local aSxxxx	:= {}
Local a2fxxxxxxx   := {}
Local a2gxxxxxxx   := {}
Local nX,nY
Local l1x:=.F.

Local nA:=0
Local l2pxxx:=.T.
Local l6axxxxx := .F.
Local l2qxxxx  := .F.
Local l5lxxxxx := .F.
Local l1dxxxxx := .F.
Local n2qxxx :=0

Default n12xxxx:=0
DEfault n53xxxxx := 0
DEfault n69xxxxx := 0
DEfault n2dxxxxx := 0
DEfault n2bxxxxx := 0
lBxxxx		:=	(GetNewPar("MV_RETPA","N") == "S")
l1dxxxxx := Iif(SA2->A2_TIPO == 'M' .And. SA2->(FieldPos("A2_CMONGAN"))>0,.T.,.F.)

If lBxxxx .And. n13xxx > 0 .And. cPaisLoc == "ANG"
	o3yxxxxx:Refresh()
	a3xx	:=	{}
	A0xxxxx(1,a3xx,.T.)
	a6zxxxx := {}
	AAdd(a6zxxxx,array(8))
	a6zxxxx[Len(a6zxxxx)][1] := ""
	a6zxxxx[Len(a6zxxxx)][2] := "PA"
	a6zxxxx[Len(a6zxxxx)][3] := Round(n53xxxxx,MsDecimais(1)) 	//FE_VALBASE
	a6zxxxx[Len(a6zxxxx)][4] := Round(n53xxxxx * n69xxxxx/100,MsDecimais(1))	//FE_VALIMP
	a6zxxxx[Len(a6zxxxx)][5] := 100
	a6zxxxx[Len(a6zxxxx)][6] := a6zxxxx[Len(a6zxxxx)][4]
	a6zxxxx[Len(a6zxxxx)][7] := n53xxxxx
	a6zxxxx[Len(a6zxxxx)][8] := dDataBase

	a3xx[1,1,1,_R3UXXX]	:= aClone(a6zxxxx)
	n3sxxxxx:= n13xxx - a3xx[1,1,1,_R3UXXX,1,6]

ElseIf lBxxxx .And. n13xxx > 0  .AND. SUBSTR(cAxxxxx,1,1) =='S'	.And. cPaisLoc == "PER"
//	CALCULO DA RETENCAO DO IGV
	IF SA2->A2_AGENRET $ 'N|2' .AND. EMPTY(SA2->A2_BCRESOL) .And. n13xxx >= SFF->FF_IMPORTE
	    n2dxxxxx := n13xxx
	    n2bxxxxx := SFF->FF_ALIQ
		a3xx	:=	{}
		A0xxxxx(1,a3xx,.T.)
		a20xxxx := {}
		AAdd(a20xxxx,array(12))
		a20xxxx[Len(a20xxxx)][1]  := ""
		a20xxxx[Len(a20xxxx)][2]  := "PA"
		a20xxxx[Len(a20xxxx)][3]  := Round(n2dxxxxx,MsDecimais(1)) 	//FE_VALBASE
		a20xxxx[Len(a20xxxx)][4]  := Round(n2dxxxxx * n2bxxxxx/100,MsDecimais(1))	//FE_VALIMP
		a20xxxx[Len(a20xxxx)][5]  := 100
		a20xxxx[Len(a20xxxx)][6]  := a20xxxx[Len(a20xxxx)][4]
		a20xxxx[Len(a20xxxx)][7]  := n2dxxxxx
		a20xxxx[Len(a20xxxx)][8]  := dDataBase
		a20xxxx[Len(a20xxxx)][9]  := n2bxxxxx
		a20xxxx[Len(a20xxxx)][10] := " "
		a20xxxx[Len(a20xxxx)][11] := 0
		a20xxxx[Len(a20xxxx)][12] := 0
		a3xx[1,1,1,_R3VXXX]	:= aClone(a20xxxx)
		n3sxxxxx:= n13xxx - a3xx[1,1,1,_R3VXXX,1,6]

    ENDIF

Endif

If o3txxxxx <> NIL
	o3txxxxx:Refresh()
EndIF



Return .T.

Function FGxxxxxxxxx()
Local lOxx:= .T.
Local a6bxxxxx := {}
Local aLxxxxxx := {}
Local aMxxxxxx := {}

If Empty (cQxxxx) .Or. Empty(n12xxxx) .Or. Empty (c0x) .Or. Empty(cDxxx)
	Help(" ",1,"Obrigat")
	lOxx:=.F.
EndIf

If Empty (cPxxxx) .And. !Empty(n11xxxx)
	Help(" ",1,"OBRIZNGEO")
	lOxx:=.F.
EndIf

If !Empty (cPxxxx) .And. Empty(n11xxxx)
	Help(" ",1,"OBRIGATPOBRA")
	lOxx:=.F.
EndIf

Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³Fa085SegF2ºAutor  ³ Acacio Egas        º Data ³  10/12/08   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Acumula os valores base de calculo de retencao por Conceito.º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ Fina085,F0xxxxxx                                           º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FWxxxxxxxx(cAxxxxx,nWxxxx,nYxxxx)
Local a6uxxxx  := {}
Local n2lxxxx  := 0
Local n1wxxxx  := 0
Local n6vxxxx  := 0
Local n5nxxxxx := 0
Local n2qxxxxxx:= 0
Local nVxxx    := 0
Local n2rxxx   := 0
Local n2sxxx   := 0
Local n3cxxxxx := 0
Local n3qxxxxxxx := 0
Local a4x	   := {}
Local c7xxxx   := ""
Local nI,nJ
Local 	l4dxxxxxx	:=.T.
DEFAULT nWxxxx:= -1

If SA2->(Found()) .And. SA2->(FieldPos("A2_RETISI")) >0.And. (SA2->A2_RETISI == "1").and.;
	SA2->(FieldPos("A2_ISICM")) >0
	l4dxxxxxx	:=.F.
EndIf


If ExistBlock("F0851IMP")
	l4dxxxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"ZA2"})
EndIf

//+---------------------------------------------------------------------+
//° Obter Impostos somente qdo a Empresa Usuario for Agente de Retençäo.°
//+---------------------------------------------------------------------+
If Subs(cAxxxxx,8,1) == "S"   .And. l4dxxxxxx

	dbSelectArea("SF2")
	dbSetOrder(1)
	If lExxxx
		dbSeek(SE2->E2_MSFIL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
	Else
		dbSeek(xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
	EndIf
	While !Eof() .And. (Alltrim(SF2->F2_ESPECIE) <> AllTrim(SE2->E2_TIPO))
		DbSkip()
		Loop
	Enddo

	If (AllTrim(SF2->F2_ESPECIE) == Alltrim(SE2->E2_TIPO)) .And. ;
		(Iif(lExxxx,SF2->F2_MSFIL,xFilial("SF2"))+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA == ;
		F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)

		n2lxxxx := ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) / Round(xMoeda(SF2->F2_VALBRUT,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) )

		c7xxxx := SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA
		SD2->(DbSetOrder(3))
		If lExxxx
			SD2->(DbSeek(SF2->F2_MSFIL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
		Else
			SD2->(DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
		EndIf

		While !SD2->(Eof()) .And. Iif(lExxxx,SF2->F2_MSFIL,xFilial("SD2"))==SD2->D2_FILIAL .And. SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA == c7xxxx
			If AllTrim(SD2->D2_ESPECIE) <> Alltrim(SF2->F2_ESPECIE)
				SD2->(DbSkip())
				Loop
			Endif

			// Controla CF
			If (nJ := aScan(a4x, {|x| x[1]==SD2->D2_CF}))==0
				aAdd( a4x , {SD2->D2_CF,0,0} ) // CF , Total , Aliq
				nJ := Len(a4x)
			EndIf
			a4x[nJ,2]	+= SD2->D2_TOTAL

			//Verifica as caracteristicas do TES para que os impostos
			//possam ser somados ao valor da base de calculo da retencao...
			a2rxxxx := TesImpInf(SD2->D2_TES)

			For nI := 1 To Len(a2rxxxx)
				//Caso o fornecedor recolha Zarate
			   If(Trim(a2rxxxx[nI][01])$ SFF->FF_INCIMP)
			   		l2txxxxxx:=.T.
			    	a4x[nJ,2]-=SD2->(FieldGet(FieldPos(a2rxxxx[nI][02])))
			  	Endif
			Next
			SD2->(dbSkip())
		End

		// Loacaliza CF para totalizar
		For nJ:=1 To Len(a4x)

			SFF->(dbSetOrder(10))
			SFF->(dbSeek(xFilial()+"ISI"+a4x[nJ,1]))
			Do While !SFF->(Eof()) .and. "ISI"+a4x[nJ,1]==SFF->(FF_IMPOSTO+FF_CFO_C)
				If SFF->FF_IMPORTE <= n2qxxxxxx .and. n2rxxx < SFF->FF_IMPORTE
					n2rxxx := SFF->FF_IMPORTE
					n2sxxx := SFF->(Recno())
				EndIf
				SFF->(DbSkip())
			EndDo

			// Verrica se encotrou SFF para o valor total e se o valor é > 0
			If n2sxxx > 0 .and. a4x[nJ,2] > 0
				SFF->(DbGoTo(n2sxxx))

				// ISI com controle de Aliq por parametro
				If SA2->A2_ISICM=="1" .and. ALLTRIM(SA2->A2_MUN)=="ZARATE"
					a4x[nJ,3]	:= 0.2 // Parametrizar
				ElseIf ALLTRIM(SA2->A2_MUN)=="ZARATE"
					a4x[nJ,3]	:= 0.3
				Else
					a4x[nJ,3]	:= 0.4
				EndIf
			Else
				a4x[nJ,2]	:= 0
			EndIf
			n2sxxx := 0
			n2rxxx := 0
		Next

		If l4dxxxxxx
			// Totaliza Base de calculo por CFOP
			For nJ:=1 To Len(a4x)
				n5nxxxxx := (a4x[nJ,2] * n2lxxxx)
				nVxxx	 :=  a4x[nJ,3] // Aliquota
				n1wxxxx  := Round((n5nxxxxx*(a4x[nJ,3]/100))*nWxxxx,TamSX3("FE_VALIMP")[2])
				n1wxxxx	 := (n1wxxxx * n3cxxxxx) // Redução de imposto
				n6vxxxx	 += n1wxxxx
				n3qxxxxxxx += n5nxxxxx
			Next
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar Retenciones.                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AAdd(a6uxxxx,array(8))
			a6uxxxx[Len(a6uxxxx)][1] := SF2->F2_DOC   //FE_NFISCAL
			a6uxxxx[Len(a6uxxxx)][2] := SF2->F2_SERIE //FE_SERIE
			a6uxxxx[Len(a6uxxxx)][3] := n3qxxxxxxx	       //FE_VALBASE
			a6uxxxx[Len(a6uxxxx)][4] := n6vxxxx	       //FE_VALIMP
			a6uxxxx[Len(a6uxxxx)][5] := Round((n6vxxxx*100)/nYxxxx,2)//FE_PORCRET
			a6uxxxx[Len(a6uxxxx)][6] := n6vxxxx // FE_RETENC
			a6uxxxx[Len(a6uxxxx)][7] := n3cxxxxx //FE_DEDUC
			a6uxxxx[Len(a6uxxxx)][8] := nVxxx		//FE_ALIQ
		EndIf
	EndIf
EndIf

Return a6uxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³FYxxxxxxxx ºAutor  ³ acrosiga          º Data ³  10/17/00   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Acumula os valores base de calculo de retencao por Conceito.º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ Fina085,F0xxxxxx                                           º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FYxxxxxxxx(cAxxxxx,nWxxxx,nYxxxx)
Local a6uxxxx  := {}
Local n2lxxxx  := 0
Local n1wxxxx  := 0
Local n6vxxxx  := 0
Local n5nxxxxx := 0
Local n2qxxxxxx:= 0
Local nVxxx    := 0
Local n2rxxx   := 0
Local n2sxxx   := 0
Local n3cxxxxx := 1
Local n3qxxxxxxx := 0
Local a4x	   := {}
Local c7xxxx   := ""
Local nI,nJ
Local l4fxxxxxx
Local l4dxxxxxx	:=.F.

DEFAULT nWxxxx	:=	1
//+---------------------------------------------------------------------+
//° Obter Impostos somente qdo a Empresa Usuario for Agente de Retençäo.°
//+---------------------------------------------------------------------+
SA2->( dbSetOrder(1) )
If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
	SA2->(DbSeek(SE2->E2_MSFIL+SE2->E2_FORNECE+SE2->E2_LOJA))
Else
	SA2->(DbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA))
Endif

If SA2->(Found()) .And. SA2->(FieldPos("A2_RETISI")) >0.And. (SA2->A2_RETISI == "1").and.;
	SA2->(FieldPos("A2_ISICM")) >0
	l4dxxxxxx	:=.T.
EndIf

If ExistBlock("F0851IMP")
	l4dxxxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"ZA1"})
EndIf

If Subs(cAxxxxx,8,1) == "S" .And. l4dxxxxxx

	dbSelectArea("SF1")
	If lExxxx
		dbSeek(SE2->E2_MSFIL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
	Else
		dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
	EndIf
	dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
	While !Eof() .And. (Alltrim(SF1->F1_ESPECIE) <> AllTrim(SE2->E2_TIPO))
		dbSkip()
		Loop
	End

	If (AllTrim(SF1->F1_ESPECIE) == Alltrim(SE2->E2_TIPO)) .And. ;
		(Iif(lExxxx,SF1->F1_MSFIL,xFilial("SF1"))+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA == ;
		F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)

		n2lxxxx := ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) / ROund(xMoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) )

		c7xxxx := SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
		SD1->(DbSetOrder(1))
		If lExxxx
			SD1->(DbSeek(SF1->F1_MSFIL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
		Else
			SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
		EndIf

		While !SD1->(Eof()) .And. Iif(lExxxx,SF1->F1_MSFIL,xFilial("SD1"))==SD1->D1_FILIAL .And. SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == c7xxxx
			If AllTrim(SD1->D1_ESPECIE) <> Alltrim(SF1->F1_ESPECIE)
				SD1->(DbSkip())
				Loop
			Endif

			// Controla CF
			If (nJ := aScan(a4x, {|x| x[1]==SD1->D1_CF}))==0
				aAdd( a4x , {SD1->D1_CF,0,0} ) // CF , Total , Aliq
				nJ := Len(a4x)
			EndIf
			a4x[nJ,2]	+= SD1->D1_TOTAL

			//Verifica as caracteristicas do TES para que os impostos
			//possam ser somados ao valor da base de calculo da retencao...

			a2rxxxx := TesImpInf(SD1->D1_TES)

			For nI := 1 To Len(a2rxxxx)
				//Caso o fornecedor recolha Zarate
			   If(Trim(a2rxxxx[nI][01])$ SFF->FF_INCIMP)
			   		l2txxxxxx:=.T.
			    	a4x[nJ,2]-=SD1->(FieldGet(FieldPos(a2rxxxx[nI][02])))
			  	Endif
			Next

			SD1->(dbSkip())
		End

		// Loacaliza CF para totalizar
		For nJ:=1 To Len(a4x)

			SFF->(dbSetOrder(10))
			SFF->(dbSeek(xFilial()+"ISI"+a4x[nJ,1]))
			Do While !SFF->(Eof()) .and. "ISI"+a4x[nJ,1]==SFF->(FF_IMPOSTO+FF_CFO_C)
				If SFF->FF_IMPORTE <= a4x[nJ,2] .and. n2rxxx < SFF->FF_IMPORTE
					n2rxxx := SFF->FF_IMPORTE
					n2sxxx := SFF->(Recno())
				EndIf
				SFF->(DbSkip())
			EndDo

			// Verrica se encotrou SFF para o valor total e se o valor é > 0
			If n2sxxx > 0 .and. a4x[nJ,2] > 0
				SFF->(DbGoTo(n2sxxx))
				// ISI com controle de Aliq por parametro
				If SA2->A2_ISICM=="1" .and. ALLTRIM(SA2->A2_MUN)=="ZARATE"
					a4x[nJ,3]	:= SuperGetMV("MV_ISIALQ1",.F.,0) //0.2 Parametrizar
				ElseIf ALLTRIM(SA2->A2_MUN)=="ZARATE"
					a4x[nJ,3]	:= SuperGetMV("MV_ISIALQ2",.F.,0)//0.3
				Else
					a4x[nJ,3]	:= SuperGetMV("MV_ISIALQ3",.F.,0) //0.4
				EndIf
			Else
				a4x[nJ,2]	:= 0 // Zera base de calculo quando nao tem CFOP no SFF
			EndIf
			n2sxxx := 0
			n2rxxx := 0
		Next

		If l4dxxxxxx

			// Totaliza Base de calculo por CFOP
			For nJ:=1 To Len(a4x)
				n5nxxxxx := (a4x[nJ,2] * n2lxxxx)
				nVxxx	 :=  a4x[nJ,3] // Aliquota
				n1wxxxx  := Round((n5nxxxxx*(a4x[nJ,3]/100))*nWxxxx,TamSX3("FE_VALIMP")[2])
				n1wxxxx	 := (n1wxxxx * n3cxxxxx) // Redução de imposto
				n6vxxxx	 += n1wxxxx
            n3qxxxxxxx += n5nxxxxx

			Next
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar Retenciones.                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AAdd(a6uxxxx,array(8))
			a6uxxxx[Len(a6uxxxx)][1] := SF1->F1_DOC   //FE_NFISCAL
			a6uxxxx[Len(a6uxxxx)][2] := SF1->F1_SERIE //FE_SERIE
			a6uxxxx[Len(a6uxxxx)][3] := n3qxxxxxxx	       //FE_VALBASE
			a6uxxxx[Len(a6uxxxx)][4] := n6vxxxx	       //FE_VALIMP
			a6uxxxx[Len(a6uxxxx)][5] := Round((n6vxxxx*100)/nYxxxx,2)//FE_PORCRET
			a6uxxxx[Len(a6uxxxx)][6] := n6vxxxx // FE_RETENC
			a6uxxxx[Len(a6uxxxx)][7] := n3cxxxxx //FE_DEDUC
			a6uxxxx[Len(a6uxxxx)][8] := nVxxx		//FE_ALIQ
			//FE_EST
		EndIf
	EndIf
EndIf

Return a6uxxxx

// Proporcionalização para retenções de IVA e SUSS
Function FZxxxxxxxx(a10xxx)
Local n2kxxx :=0
Local n1oxxx:=0
Local nX:=0
Local nI:=0
Local nMxxx:= 1
For nI := 1 To Len(a10xxx)

	For nX := 1 To Len(a10xxx[nI][4])
		DbSelectArea('SE2')
		MsGoTo(a10xxx[nI][4][nX])
		c2mxxxxx := E2_FORNECE
		cKxxx    := E2_LOJA
		SEK->(DbsetOrder(1))
		SEK->(DbSeek(xFilial("SE2")+SE2->E2_NUM+SE2->E2_TIPO) )
		If (SE2->E2_TIPO $ MVPAGANT)
  			n2kxxx   += Round(xMoeda(SEK->EK_TOTANT,SE2->E2_MOEDA,1,dDataBase,5,a19xxxxxx[SE2->E2_MOEDA][2]),MsDecimais(1))
 	   	Else
  			If lGxxxxx .and. SE2->E2_VLBXPAR > 0   .And.  SE2->E2_VLBXPAR <=SE2->E2_SALDO
   				n1oxxx   += Round(xMoeda(SE2->E2_VLBXPAR,SE2->E2_MOEDA,1,dDataBase,5,a19xxxxxx[SE2->E2_MOEDA][2]),MsDecimais(1))
  			Else
   				n1oxxx   += Round(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,1,dDataBase,5,a19xxxxxx[SE2->E2_MOEDA][2]),MsDecimais(1))
  			EndIf
		EndIf
	Next
  	   	nMxxx:=(n1oxxx-n2kxxx)/n1oxxx
Next

Return nMxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F085ImpTesºAutor  ³ Ana Paula          º Data ³  07/04/09   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Calcula base de calculo para PA automatico abatendo os      º±±
±±º          ³ impostos relacionados na TES informada                     º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                           º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F10xxxxxxx(n4exxxxx,c2mxxxxx,cKxxx)
Local n2bxxxx := 0
Private a4axxxx:={}

DEFAULT c2mxxxxx := ""
DEFAULT cKxxx    := ""

a10xx:=GetArea()

			SF4->(DbSetOrder(1))
			SF4->(DbSeek(xFilial("SF4")+c8xx))

			nYxxxx:=a4ixxxx[Len(a4ixxxx)]*-1
			n2bxxxx:= P7xxxxxx(c2mxxxxx,cKxxx)

		  	n1cxxxxx:= Round((nYxxxx/(n2bxxxx/100+1)),MsDecimais(1))

		If o4fxxxxx != Nil
			o4fxxxxx:Refresh()
		EndIf

Restarea(a10xx)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³CalcRetGNMntºAutor  ³Marcos Berto      º Data ³  15/04/09   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Calculo de Ganancia para monotributista.                   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CPxxxxxxxxxx(cAxxxxx,nWxxxx,a1exxxx,c2mxxxxx,cKxxx,c1gx,c2mxxx,l1x,nOxxx)
Local nVxxx
Local n34xxxxx
Local n30xxxxxxx
Local n32xxxxxxx
Local a1cxxx   := {}
Local a10xx		:=	GetArea()
Local l2vxxxxxx	:= .T.
Local l36xxxxx 	:= .F. //Validacao do calculo de Ganancia e IVA para monotributista
Local n2uxxxx 	:= 0
Local n35xxxxx	:= 0
Local a3hxxxxx	:= {}
Local nI

DEFAULT nWxxxx	:=	1
DEFAULT l1x 	:= .F.

For nI:=1  to Len(a1exxxx)
	If a1exxxx[nI][2] < 0
		aAdd(a3hxxxxx,-1)
	Else
		aAdd(a3hxxxxx,1)
	Endif
Next nI

For nI := 1 to Len(a1exxxx)

	dbSelectArea("SFF")
	dbGoTop()
	dbSetOrder(2)

	If dbSeek(xFilial("SFF")+a1exxxx[nI][1])
		If a1exxxx[nI][1] $ "G1|G2"
			n2uxxxx  	:= Iif(SFF->(FieldPos("FF_LIMITE"))>0,SFF->FF_LIMITE,0)
			n35xxxxx 	:= Iif(SFF->(FieldPos("FF_MINUNIT"))>0,SFF->FF_MINUNIT,0)
			n32xxxxxxx 	:= SFF->FF_IMPORTE
		Endif

		If SFF->FF_TIPO == "M"
			//Verifica se deve calcular a Ganancia
			l36xxxxx := FQxxxxxxxxxx(a1exxxx[nI][1],,c2mxxxxx,n2uxxxx,c1gx,c2mxxx,n35xxxxx,"GAN",l1x,nOxxx,Iif(lExxxx,SE2->E2_MSFIL,""))
		Endif
	Endif

	If l36xxxxx
		SA2->( dbSetOrder(1) )
		If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SE2")
			SA2->( dbSeek(a1exxxx[n14xxx][5]+a1exxxx[n14xxx][4]) )
		Else
			SA2->( dbSeek(xFilial("SA2")+a1exxxx[nI][4]) )
		Endif

		If SA2->(FieldPos("A2_DTIREDG")) > 0 .And. SA2->(FieldPos("A2_DTFREDG")) > 0 ;
		   .And. !Empty(SA2->A2_DTIREDG) .And. !Empty(SA2->A2_DTFREDG)
		    If  ( Dtos(dDataBase)< Dtos(SA2->A2_DTIREDG) ) .Or. ( Dtos(Ddatabase) > Dtos(SA2->A2_DTFREDG) )
		    	l2vxxxxxx:= .F.
		    EndIf
		EndIf

		If SA2->(FieldPos("A2_DTICALG")) > 0 .And. SA2->(FieldPos("A2_DTFCALG")) > 0 ;
		   .And. !Empty(SA2->A2_DTICALG) .And. !Empty(SA2->A2_DTFCALG)
		    If  ( Dtos(dDataBase)>= Dtos(SA2->A2_DTICALG) ) .And. ( Dtos(Ddatabase) <= Dtos(SA2->A2_DTFCALG) )
		   		Return(a1cxxx)
		    EndIf
		EndIf

		c2mxxxxx	:=	SA2->A2_COD
		cKxxx		:=	SA2->A2_LOJA

		If !Empty(a1exxxx[nI][1]).And. a1exxxx[nI][2] <> 0.00

			nVxxx      := 0.00
			n34xxxxx   := 0.00
			n30xxxxxxx := a1exxxx[nI][2] * a3hxxxxx[nI]

			dbSelectArea("SFF")
			dbSetOrder(2)
			dbSeek(xFilial("SFF")+a1exxxx[nI][1])

			If ( n30xxxxxxx > SFF->FF_IMPORTE )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calcular Ganƒncia baseando na Tabela de Ganƒncias.         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calculo da Ganƒncia:                                                  ³
				//³ Imposto := ( Retencao+Base de Calculo) * (Alquota Inscrito/100)       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

					nVxxx    := SFF->FF_ALQNOIN
					n34xxxxx := ((n30xxxxxxx - SFF->FF_IMPORTE) * (nVxxx/100))* Iif(l2vxxxxxx,(SA2->A2_PORGAN/100),1) * a3hxxxxx[nI]

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Generar las Retenci¢n de Ganƒncias                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Aadd(a1cxxx,Array(12))
				a1cxxx[Len(a1cxxx)][1] := ""
				a1cxxx[Len(a1cxxx)][2] := a1exxxx[nI][2]                            // FE_VALBASE
				a1cxxx[Len(a1cxxx)][3] := nVxxx                                         // FE_ALIQ
				a1cxxx[Len(a1cxxx)][4] := Round(n34xxxxx * nWxxxx,TamSX3("FE_VALIMP")[2])  // FE_VALIMP
				a1cxxx[Len(a1cxxx)][5] := Round(n34xxxxx * nWxxxx,TamSX3("FE_RETENC")[2])  // FE_RETENC
				a1cxxx[Len(a1cxxx)][6] := 0/*n1bxxx*/                                        // FE_DEDUC
				a1cxxx[Len(a1cxxx)][7] := a1exxxx[nI][1]                                     // FE_CONCEPT
				a1cxxx[Len(a1cxxx)][8] := SA2->A2_PORGAN                                // FE_PORCRET
				a1cxxx[Len(a1cxxx)][9] := a1exxxx[nI][3]                               // FE_CONCEPT
		   		If SA2->(FieldPos("A2_CODCOND")*FieldPos("A2_CONDO")*FieldPos("A2_PERCCON")) > 0 .And.SA2->A2_CONDO == "2"
					a1cxxx[Len(a1cxxx)][10] := SA2->A2_COD                              // FE_PORCRET
					a1cxxx[Len(a1cxxx)][11] := SA2->A2_LOJA                                // FE_PORCRET
				Else
					a1cxxx[Len(a1cxxx)][10] := ''                              // FE_PORCRET
					a1cxxx[Len(a1cxxx)][11] := ''                              // FE_PORCRET
				Endif
				a1cxxx[Len(a1cxxx)][12] := Iif(a3hxxxxx[nI] < 0,.T.,.F.)
			Endif
		EndIf
	Endif
Next nI
RestArea(a10xx)
Return a1cxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³CalcRetIM ºAutor  ³Marcos Berto        º Data ³  15/04/09   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Calculo de IVA para monotributista                         º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³CalcRetIM2ºAutor  ³Marcos Berto        º Data ³  15/04/09   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Calculo de IVA para monotributista - Nota de Crédito       º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³FQxxxxxxxxxx  ºAutor  ³Bruno S./Marcos º Data ³  15/04/09   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Realizaza a verificacao das operacoes dos ultimos 12 meses,º±±
±±º          ³ pagos ou não                                               º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FQxxxxxxxxxx(c2uxxxxxx,a4x,c2mxxxxx,n2uxxxx,c1gx,c2mxxx,n35xxxxx,c5hxxxxx,l1x,nEx,c2txxx)
Local c6cxxxxx	:=	""
Local c6dxxxxx	:= 	""
Local d6exxxxx	:=	dDataBase
Local n6fxxxxx	:=	0
Local nI   		:= 0
Local lOxx := .F.

#IFDEF TOP
	Local c3xxxx	:=	""
	Local cRxxxx	:=	""
#ELSE
	Local n6wxxxx 	:= 0
	Local n6yxxxx 	:= 0
	Local n18xxx	:= 1
#ENDIF

DEFAULT l1x := .F.
DEFAULT nEx := 1
DEFAULT c2txxx := ""

//Considera 12 meses retroativo, a partir do penultimo mes do fato gerador - para Ingresos Brutos.
If c5hxxxxx == "IB"
	d6exxxxx := Ctod("01/"+StrZero(Month(dDataBase)-1,2)+"/"+Str(Iif(Month(dDataBase)==12,Year(dDataBase)-1,Year(dDataBase)),4))-1
Endif

c6dxxxxx := Dtos(d6exxxxx)
If c5hxxxxx == "IB"
	d6exxxxx++
	c6cxxxxx :=	Str(Year(d6exxxxx)-1,4)+StrZero(Month(d6exxxxx),2)+StrZero(Day(d6exxxxx),2)
Else // Para IVA e GN será considerado o mes da ordem de pago + os 11 meses anteiores
	IF  (Month(d6exxxxx) - 11) <= 0
		c6cxxxxx := Str(Year(d6exxxxx)-1,4) + StrZero(Month(d6exxxxx)+1,2)+ "01"
	Else
		c6cxxxxx := Str(Year(d6exxxxx),4) + StrZero(Month(d6exxxxx)-11,2)+ "01"
	EndIf
EndIf

#IFDEF TOP

	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	1a. Validacao                                       ³
	//³		Cosas muebles - Preco unitario superior a $870  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	If (c2uxxxxxx == "G2" .Or. c2uxxxxxx == "I2" .Or. c2uxxxxxx == "B2") .And. !l1x

		If nEx == 1	.And. c5hxxxxx == "IB"
			c3xxxx 	:=  "SELECT D1_VUNIT, F1_MOEDA FROM "+RetSqlName("SD1")+" SD1, "+RetSqlName("SB1")+" SB1 , "+RetSqlName("SF1")+" SF1 "
			c3xxxx	+=	" WHERE"

			If !lExxxx
				c3xxxx	+=	" D1_FILIAL = '"+xFilial("SD1")+"' AND "
				c3xxxx	+=	" F1_FILIAL = '"+xFilial("SF1")+"' AND "
				c3xxxx	+=	" B1_FILIAL = '"+xFilial("SB1")+"' AND "
			Else
				c3xxxx	+=	" F1_FILIAL = D1_FILIAL AND "
				If xFilial('SB1') == xFilial('SD1')
					c3xxxx  +=  " D1_FILIAL  = B1_FILIAL AND "
				Endif
			Endif

			If c5hxxxxx == "IVA" .Or. c5hxxxxx == "IB"
				c3xxxx += "("
				For nI := 1 to Len(a4x)
					c3xxxx  +=  " D1_CF    = '"+a4x[nI][1]+"' "

					If nI == Len(a4x)
						c3xxxx += ") AND "
					Else
						c3xxxx += " OR "
					Endif
				Next nI
			Elseif c5hxxxxx == "GAN"
				c3xxxx  +=  " B1_CMONGAN    = '"+c2uxxxxxx+"' AND "
			Endif
			c3xxxx	+=	" D1_FORNECE 	= '"+c2mxxxxx+"' AND " //NAO INCLUIR A LOJA
			c3xxxx	+=	SerieNfId("SD1",3,"D1_SERIE")+" = '"+c2mxxx+"' AND "
			c3xxxx	+=	" D1_DOC        = '"+c1gx+"' AND "

			c3xxxx  += " D1_COD     = B1_COD AND "
			c3xxxx  += " D1_FORNECE = F1_FORNECE AND "
			c3xxxx  += " D1_SERIE   = F1_SERIE AND "
			c3xxxx  += " D1_DOC     = F1_DOC AND "

			c3xxxx	+=	" SB1.D_E_L_E_T_ = '' AND "
			c3xxxx	+=	" SD1.D_E_L_E_T_ = '' AND "
			c3xxxx	+=	" SF1.D_E_L_E_T_ = '' "

			c3xxxx 	:= 	ChangeQuery(c3xxxx)
			cRxxxx	:=	GetNextAlias()
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,c3xxxx),cRxxxx,.F.,.T.)

			While !Eof()
				If xMoeda(D1_VUNIT,F1_MOEDA,1,dDataBase) > n35xxxxx .And. n35xxxxx > 0
					lOxx := .T.
					Exit
				Endif
				dbSkip()
			Enddo

			DbCloseArea()

		Elseif nEx == 2 .And. c5hxxxxx == "IB"

			c3xxxx 	:=  "SELECT D2_PRCVEN, F2_MOEDA FROM "+RetSqlName("SD2")+" SD2, "+RetSqlName("SB1")+" SB1 , "+RetSqlName("SF2")+" SF2 "
			c3xxxx	+=	" WHERE B1_FILIAL = '"+xFilial("SB1")+"' AND "

			If !lExxxx
				c3xxxx	+=	" D2_FILIAL = '"+xFilial("SD2")+"' AND "
				c3xxxx	+=	" F2_FILIAL = '"+xFilial("SF2")+"' AND "
				c3xxxx	+=	" B1_FILIAL = '"+xFilial("SB1")+"' AND "
			Else
				c3xxxx	+=	" F2_FILIAL = D2_FILIAL AND "
				If xFilial('SB1') == xFilial('SD2')
					c3xxxx  +=  " D2_FILIAL  = B1_FILIAL AND "
				Endif
			Endif

			If c5hxxxxx == "IVA" .Or. c5hxxxxx == "IB"
				c3xxxx += "("
				For nI := 1 to Len(a4x)
					c3xxxx  +=  " D2_CF    = '"+a4x[nI][2]+"' "

					If nI == Len(a4x)
						c3xxxx += ") AND "
					Else
						c3xxxx += " OR "
					Endif
				Next nI
			Elseif c5hxxxxx == "GAN"
				c3xxxx  +=  " B1_CMONGAN    = '"+c2uxxxxxx+"' AND "
			Endif
			c3xxxx	+=	" D2_CLIENTE 	= '"+c2mxxxxx+"' AND " //NAO INCLUIR A LOJA
			c3xxxx	+=	SerieNfId("SD2",3,"D2_SERIE")+" = '"+c2mxxx+"' AND "
			c3xxxx	+=	" D2_DOC        = '"+c1gx+"' AND "

			c3xxxx  += " D2_COD     = B1_COD AND "
			c3xxxx  += " D2_CLIENTE = F2_CLIENTE AND "
			c3xxxx  += " D2_SERIE   = F2_SERIE AND "
			c3xxxx  += " D2_DOC     = F2_DOC AND "

			c3xxxx	+=	" SB1.D_E_L_E_T_ = '' AND "
			c3xxxx	+=	" SD2.D_E_L_E_T_ = '' AND "
			c3xxxx	+=	" SF2.D_E_L_E_T_ = '' "

			c3xxxx 	:= 	ChangeQuery(c3xxxx)
			cRxxxx	:=	GetNextAlias()
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,c3xxxx),cRxxxx,.F.,.T.)

			While !Eof()
				If xMoeda(D2_PRCVEN,F2_MOEDA,1,dDataBase) > n35xxxxx .And. n35xxxxx > 0
					lOxx := .T.
					Exit
				Endif
				dbSkip()
			Enddo

			DbCloseArea()

		Endif

	Endif

	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	2a. Validacao                                                   ³
	//³		a. Locaciones - Soma superior a $72.000 (concepto = G1)     ³
	//³		b. Cosas muebles - Soma superior a $144.000 (concepto = G2) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/

	If !lOxx .And. (!c5hxxxxx == "IB" .Or. (c5hxxxxx == "IB" .And. c2uxxxxxx == "B2") )
		//Somar acumulado
		c3xxxx	:=	" SELECT SUM(D1_TOTAL) D1_TOTAL, F1_MOEDA FROM "+RetSqlName("SD1")+" SD1, "+RetSqlName("SF1")+" SF1, "+RetSqlName("SB1")+" SB1 "
		c3xxxx	+=	" WHERE "
		If !lExxxx
			c3xxxx	+=	" D1_FILIAL = '"+xFilial("SD1")+"' AND "
			c3xxxx	+=	" F1_FILIAL = '"+xFilial("SF1")+"' AND "
			c3xxxx	+=	" B1_FILIAL = '"+xFilial("SB1")+"' AND "
		Else
			c3xxxx	+=	" F1_FILIAL = D1_FILIAL AND "
			If xFilial('SB1') == xFilial('SD1')
				c3xxxx  +=  " D1_FILIAL  = B1_FILIAL AND "
			Endif
		Endif
		c3xxxx	+=	" D1_FORNECE 	= '"+c2mxxxxx+ "' AND " //NAO INCLUIR A LOJA
		c3xxxx	+=	" F1_SERIE 		= D1_SERIE AND "
		c3xxxx	+=	" F1_DOC 		= D1_DOC AND "
		c3xxxx	+=	" F1_ESPECIE 	= D1_ESPECIE AND "
		c3xxxx	+=	" F1_LOJA 		= D1_LOJA AND "
		c3xxxx	+=	" F1_FORNECE	= D1_FORNECE AND "
		c3xxxx	+=	" F1_FILIAL		= D1_FILIAL AND "
		c3xxxx  +=  " D1_COD        = B1_COD AND "

		c3xxxx	+=	" D1_TIPO IN ('C','N') AND "

		If c5hxxxxx == "IVA" .Or. c5hxxxxx == "IB"
			c3xxxx += "("
			For nI := 1 to Len(a4x)
				c3xxxx  +=  " D1_CF    = '"+a4x[nI][1]+"' "

				If nI == Len(a4x)
					c3xxxx += ") AND "
				Else
					c3xxxx += " OR "
				Endif
			Next nI
		Elseif c5hxxxxx == "GAN"
			c3xxxx  +=  " B1_CMONGAN    = '"+c2uxxxxxx+"' AND "
		Endif

		c3xxxx	+=	" D1_EMISSAO between '"+c6cxxxxx+"' AND '"+c6dxxxxx+"' AND "

		c3xxxx	+=	" SF1.D_E_L_E_T_ = '' AND "
		c3xxxx	+=	" SB1.D_E_L_E_T_ = '' AND "
		c3xxxx	+=	" SD1.D_E_L_E_T_ = '' "
		c3xxxx	+=	" GROUP BY F1_MOEDA "

		c3xxxx 	:= 	ChangeQuery(c3xxxx)
		cRxxxx	:=	GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,c3xxxx),cRxxxx,.F.,.T.)
		While !Eof()
			n6fxxxxx +=	xMoeda(D1_TOTAL,F1_MOEDA,1,dDataBase)
			DbSkip()
		EndDo

		DbCloseArea()

		c3xxxx	:=	" SELECT SUM(D2_TOTAL) D2_TOTAL, F2_MOEDA FROM "+RetSqlName("SD2")+" SD2, "+RetSqlName("SF2")+" SF2, "+RetSqlName("SB1")+" SB1 "
		c3xxxx	+=	" WHERE "
		If !lExxxx
			c3xxxx	+=	" D2_FILIAL = '"+xFilial("SD2")+"' AND "
			c3xxxx	+=	" F2_FILIAL = '"+xFilial("SF2")+"' AND "
			c3xxxx	+=	" B1_FILIAL = '"+xFilial("SB1")+"' AND "
		Else
			c3xxxx	+=	" F2_FILIAL = D2_FILIAL AND "
			If xFilial('SB1') == xFilial('SD2')
				c3xxxx  +=  " D2_FILIAL  = B1_FILIAL AND "
			Endif
		Endif
		c3xxxx	+=	" D2_CLIENTE 	= '"+c2mxxxxx+ "' AND " //NAO INCLUIR A LOJA
		c3xxxx	+=	" F2_SERIE 		= D2_SERIE AND "
		c3xxxx	+=	" F2_DOC 		= D2_DOC AND "
		c3xxxx	+=	" F2_ESPECIE 	= D2_ESPECIE AND "
		c3xxxx	+=	" F2_LOJA 		= D2_LOJA AND "
		c3xxxx	+=	" F2_CLIENTE	= D2_CLIENTE AND "
		c3xxxx	+=	" F2_FILIAL		= D2_FILIAL AND "
		c3xxxx  +=  " D2_COD        = B1_COD AND "

		c3xxxx	+=	" D2_TIPO = 'D' AND "

		If c5hxxxxx == "IVA" .Or. c5hxxxxx == "IB"
			c3xxxx += "("
			For nI := 1 to Len(a4x)
				c3xxxx  +=  " D2_CF    = '"+a4x[nI][2]+"' "

				If nI == Len(a4x)
					c3xxxx += ") AND "
				Else
					c3xxxx += " OR "
				Endif

			Next nI
		Elseif c5hxxxxx == "GAN"
			c3xxxx  +=  " B1_CMONGAN    = '"+c2uxxxxxx+"' AND "
		Endif

		c3xxxx	+=	" D2_EMISSAO between '"+c6cxxxxx+"' AND '"+c6dxxxxx+"' AND "

		c3xxxx	+=	" SF2.D_E_L_E_T_ = '' AND "
		c3xxxx	+=	" SB1.D_E_L_E_T_ = '' AND "
		c3xxxx	+=	" SD2.D_E_L_E_T_ = '' "
		c3xxxx	+=	" GROUP BY F2_MOEDA "
		c3xxxx 	:= 	ChangeQuery(c3xxxx)
		cRxxxx	:=	GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,c3xxxx),cRxxxx,.F.,.T.)

		While !Eof()
			n6fxxxxx -=	xMoeda(D2_TOTAL,F2_MOEDA,1,dDataBase)
			DbSkip()
		EndDo
		DbCloseArea()

		//Verificacao dos titulos inserido manualmente - Ganancia
		If c2uxxxxxx $ "G1|G2"
			c3xxxx := " SELECT SUM(E2_VALOR) E2_VALOR, E2_MOEDA  FROM "+RetSqlName("SE2")+" SE2 ,"+RetSqlName("SA2")+" SA2 "
			c3xxxx += " WHERE "
			//se o SA2 é exclusivo entao trabalho com as filiais normalmente
			If !EMPTY(xFilial('SA2'))
				c3xxxx	+=	" E2_FILIAL = '"+xFilial("SE2")+"' AND "
			Endif
			c3xxxx += " E2_FORNECE = '"+c2mxxxxx+"' AND "
			c3xxxx += " E2_TIPO <> '" + MVCHEQUE + "' AND "
			c3xxxx += " A2_CMONGAN = '"+c2uxxxxxx+"' AND "
			c3xxxx += " A2_COD = E2_FORNECE AND "
			c3xxxx += " E2_EMISSAO BETWEEN '"+c6cxxxxx+"' AND '"+c6dxxxxx+"' AND "

			c3xxxx += " NOT EXISTS ( "
			c3xxxx += " SELECT D1_SERIE, D1_DOC FROM "+RetSqlName("SD1")+" SD1 "
			c3xxxx += " WHERE "
			If xFilial('SE2') == xFilial('SD1')
				c3xxxx	+=	" E2_FILIAL = D1_FILIAL AND "
			ElseIf lExxxx
				c3xxxx	+=	" E2_MSFIL = D1_FILIAL AND "
			EndIf
			c3xxxx += " D1_EMISSAO BETWEEN '"+c6cxxxxx+"' AND '"+c6dxxxxx+"' AND "
			c3xxxx += " D1_FORNECE = '"+c2mxxxxx+"' AND "
			c3xxxx += " D1_SERIE   = E2_PREFIXO AND "
			c3xxxx += " D1_DOC     = E2_NUM AND "

			c3xxxx += " SD1.D_E_L_E_T_ = ' ' "

			c3xxxx += " GROUP BY D1_DOC, D1_SERIE ) AND "

			c3xxxx += " SE2.D_E_L_E_T_ = ' ' "

			c3xxxx += " GROUP BY E2_MOEDA "

			c3xxxx 	:= 	ChangeQuery(c3xxxx)
			cRxxxx	:=	GetNextAlias()
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,c3xxxx),cRxxxx,.F.,.T.)
			While !Eof()
				n6fxxxxx +=	xMoeda(E2_VALOR,E2_MOEDA,1,dDatabase)
				DbSkip()
			EndDo

			DbCloseArea()
		Endif

		lOxx := n6fxxxxx >= n2uxxxx
	Endif

#ELSE

	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	1a. Validacao                                       ³
	//³		Cosas muebles - Preco unitario superior a $870  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	If (c2uxxxxxx == "G2" .Or. c2uxxxxxx == "I2" .Or. c2uxxxxxx == "B2") .And. !l1x
		If nEx == 1	.And. c5hxxxxx == "IB"

			dbSelectArea("SD1")
			dbGoTop()
			If lExxxx
				SD1->(dbSeek(c2txxx+c1gx+c2mxxx+c2mxxxxx))
			Else
				SD1->(dbSeek(xFilial("SD1")+c1gx+c2mxxx+c2mxxxxx))
			EndIf
			If SD1->(FOUND())
				While !Eof() .And.;
					   SD1->D1_FILIAL == Iif(lExxxx,SD1->D1_MSFIL,xFilial("SD1")) .And. SD1->D1_DOC == c1gx .And.;
					   SerieNfId('SD1',2,'D1_SERIE') == c2mxxx .And. SD1->D1_FORNECE == c2mxxxxx

						dbSelectArea("SF1")
						dbGoTop()
		   				dbSetOrder(1)
						If lExxxx
							SF1->(dbSeek(c2txxx+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_TIPO))
						Else
							SF1->(dbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_TIPO))
						EndIf
						If SF1->(Found())
							n18xxx := SF1->F1_MOEDA
						Endif

						//Ganancia
					   If c5hxxxxx == "GAN"
							dbSelectArea("SB1")
							dbGoTop()
							dbSetOrder(1)

							If SB1->(DbSeek(Iif(lExxxx .And. !Empty(xFilial("SB1")),SD1->D1_MSFIL,xFilial("SB1")) + SD1->D1_COD))
								If SB1->B1_CMONGAN == c2uxxxxxx
									n6yxxxx := xMoeda(SD1->D1_VUNIT,n18xxx,1,dDataBase)
									If n6yxxxx > n6wxxxx
										n6wxxxx := n6yxxxx
									Endif
								Endif
							Endif
						ElseIf c5hxxxxx == "IVA" .Or. c5hxxxxx == "IB"

							For nI := 1 to Len(a4x)
								If 	a4x[nI][1] == SD1->D1_CF
										n6yxxxx := xMoeda(SD1->D1_VUNIT,n18xxx,1,dDataBase)
										If n6yxxxx > n6wxxxx
											n6wxxxx := n6yxxxx
										Endif
								Endif
							Next nI
						Endif
				SD1->(dbSkip())
				Enddo
			Endif

		Elseif nEx == 2 .And. c5hxxxxx == "IB"

			dbSelectArea("SD2")
			dbGoTop()
			dbSetOrder(1)

			If lExxxx
				SD2->(dbSeek(c2txxx+c1gx+c2mxxx+c2mxxxxx))
			Else
				SD2->(dbSeek(xFilial("SD2")+c1gx+c2mxxx+c2mxxxxx))
			EndIf

			If SD2->(Found())
				While !Eof() .And.;
					   SD2->D2_FILIAL == Iif(lExxxx,SD2->D2_MSFIL,xFilial("SD2")) .And. SD2->D2_DOC == c1gx .And.;
					   SerieNfId('SD2',2,'D2_SERIE') == c2mxxx .And. SD2->D2_CLIENTE == c2mxxxxx

						dbSelectArea("SF2")
						dbGoTop()
						dbSetOrder(1)
						If lExxxx
							SF2->(dbSeek(SD2->D2_MSFIL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_TIPO))
			         Else
							SF2->(dbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_TIPO))
			         EndIf
						If SF2->(FOUND())
							n18xxx := SF2->F2_MOEDA
						Endif

						//Ganancia
					   If c5hxxxxx == "GAN"
							dbSelectArea("SB1")
							dbGoTop()
							dbSetOrder(1)

							If SB1->(DbSeek(Iif(lExxxx .And. !Empty(xFilial("SB1")),SD2->D2_MSFIL,xFilial("SB1")) + SD2->D2_COD))
								If SB1->B1_CMONGAN == c2uxxxxxx
									n6yxxxx := xMoeda(SD2->D2_PRCVEN,n18xxx,1,dDataBase)
									If n6yxxxx > n6wxxxx
										n6wxxxx := n6yxxxx
									Endif
								Endif
							Endif
						ElseIf c5hxxxxx == "IVA" .Or. c5hxxxxx == "IB"
							For nI := 1 to Len(a4x)
								If 	a4x[nI][2] == SD2->D2_CF
									n6yxxxx := xMoeda(SD2->D2_PRCVEN,n18xxx,1,dDataBase)
									If n6yxxxx > n6wxxxx
										n6wxxxx := n6yxxxx
									Endif
								Endif
							Next nI
						Endif
				SD1->(dbSkip())
				Enddo
			Endif

		Endif

		If n6wxxxx > n35xxxxx .And. n35xxxxx > 0
			lOxx := .T.
		Endif

	Endif

	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	2a. Validacao                                                   ³
	//³		a. Locaciones - Soma superior a $72.000 (concepto = G1)     ³
	//³		b. Cosas muebles - Soma superior a $144.000 (concepto = G2) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	If !lOxx .And. (!c5hxxxxx == "IB" .Or. (c5hxxxxx == "IB" .And. c2uxxxxxx == "B2") )

		//Faturas de entrada
		dbSelectArea("SD1")
		dbGoTop()
		dbSetOrder(10)

		If lExxxx
			SD1->(dbSeek(c2txxx+c2mxxxxx))
		Else
			SD1->(dbSeek(xFilial("SD1")+c2mxxxxx))
		EndIf
		If SD1->(FOUND())
			While !Eof() .And.;
				   SD1->D1_FILIAL == Iif(lExxxx,SD1->D1_MSFIL,xFilial("SD1")) .And. SD1->D1_FORNECE == c2mxxxxx

				If (SD1->D1_EMISSAO >= Stod(c6cxxxxx) .And. SD1->D1_EMISSAO <= Stod(c6dxxxxx))

					dbSelectArea("SF1")
					dbGoTop()
	   				dbSetOrder(1)

					If lExxxx
						SF1->(dbSeek(SD1->D1_MSFIL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_TIPO))
					Else
						SF1->(dbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_TIPO))
					EndIf
					If SF1->(Found())
						n18xxx := SF1->F1_MOEDA
					Endif

					//Ganancia
					If c5hxxxxx == "GAN"
						dbSelectArea("SB1")
						dbGoTop()
						dbSetOrder(1)
						If SB1->(DbSeek(Iif(lExxxx .And. !Empty(xFilial("SB1")),SD1->D1_MSFIL,xFilial("SB1")) + SD1->D1_COD))
							If SB1->B1_CMONGAN == c2uxxxxxx
								n6fxxxxx += xMoeda(SD1->D1_TOTAL,n18xxx,1,dDatabase)
							Endif
						Endif
					ElseIf c5hxxxxx == "IVA" .Or. c5hxxxxx == "IB"
						For nI := 1 to Len(a4x)
							If 	a4x[nI][1] == SD1->D1_CF
								n6fxxxxx += xMoeda(SD1->D1_TOTAL,n18xxx,1,dDatabase)
							Endif
						Next nI
					Endif
				Endif
			SD1->(dbSkip())
			Enddo
		Endif

		//Notas de Credito
		dbSelectArea("SD2")
		dbGoTop()
		dbSetOrder(9)
		If lExxxx
			SD2->(dbSeek(c2txxx+c2mxxxxx))
		Else
			SD2->(dbSeek(xFilial("SD2")+c2mxxxxx))
		EndIf
		If SD2->(Found())
			While !Eof() .And. SD2->D2_FILIAL == Iif(lExxxx,SD2->D2_MSFIL,xFilial("SD2")) .And. SD2->D2_CLIENTE == c2mxxxxx

				If (SD2->D2_EMISSAO >= Stod(c6cxxxxx) .And. SD2->D2_EMISSAO <= Stod(c6dxxxxx))

					dbSelectArea("SF2")
					dbGoTop()
	   				dbSetOrder(1)

					If lExxxx
		   				SF2->(dbSeek(SD2->D2_MSFIL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_TIPO))
	   				Else
		   				SF2->(dbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_TIPO))
	   				EndIf

					If SF2->(Found())
						n18xxx := SF2->F2_MOEDA
					Endif

					//Ganancia
					If c5hxxxxx == "GAN"
						dbSelectArea("SB1")
						dbGoTop()
						dbSetOrder(1)
						If SB1->(DbSeek(Iif(lExxxx .And. !Empty(xFilial("SB1")),SD2->D2_MSFIL,xFilial("SB1")) + SD2->D2_COD))
							If SB1->B1_CMONGAN == c2uxxxxxx
								n6fxxxxx -= xMoeda(SD2->D2_TOTAL,n18xxx,1,dDatabase)
							Endif
						Endif
					ElseIf c5hxxxxx == "IVA" .Or. c5hxxxxx == "IB"
						For nI := 1 to Len(a4x)
							If 	a4x[nI][2] == SD2->D2_CF
								n6fxxxxx -= xMoeda(SD2->D2_TOTAL,n18xxx,1,dDatabase)
							Endif
						Next nI
					Endif
				Endif
			SD2->(dbSkip())
			Enddo
		Endif

		//Titulos manuais
		dbSelectArea("SE2")
		dbGoTop()
		dbSetOrder(6)

		If lExxxx
			SE2->(dbSeek(c2txxx+c2mxxxxx))
		Else
			SE2->(dbSeek(xFilial("SE2")+c2mxxxxx))
		EndIf
		If SE2->(Found())
			While !Eof() .And. SE2->E2_FILIAL == Iif(lExxxx,c2txxx,xFilial("SE2")) .And. SE2->E2_FORNECE == c2mxxxxx
				If (SE2->E2_EMISSAO >= Stod(c6cxxxxx) .And. SE2->E2_EMISSAO <= Stod(c6dxxxxx))

					n18xxx := SE2->E2_MOEDA

						dbSelectArea("SD1")
						dbGoTop()
						dbSetOrder(1)

						If lExxxx
							SD1->(dbSeek(SE2->E2_MSFIL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE))
						Else
							SD1->(dbSeek(xFilial("SD1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE))
						EndIf

						If !Found()
							n6fxxxxx += xMoeda(SE2->E2_VALOR,n18xxx,1,dDatabase)
						Endif
				Endif
			SE2->(dbSkip())
			Enddo
		Endif
		lOxx := n6fxxxxx >= n2uxxxx
	Endif

#ENDIF

Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F11xxxxxxx ºAutor  ³Totvs              º Data ³  27/08/09   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Inicializar Array com as cotacoes e Nomes de Moedas segundo º±±
±±º          ³o arquivo SM2                                               º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F11xxxxxxx()
Local nC := MoedFin()
Local nA := 0
Local a19xxxxxx := {}
Local cOxxxxxx	:= ""

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A moeda 1 e tambem inclusa como um dummy, nao vai ter uso,            ³
//³mas simplifica todas as chamadas a funcao xMoeda, ja que posso        ³
//³passara a taxa usando a moeda como elemento do Array a19xxxxxx        ³
//³Exemplo xMoeda(E1_VALOR,E1_MOEDA,1,dDataBase,,a19xxxxxx[E1_MOEDA][2]) ³
//³Bruno - Paraguay 25/07/2000                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
//Inicializar Array com as cotacoes e Nomes de Moedas segundo o arquivo SM2
Aadd(a19xxxxxx,{"",1,PesqPict("SM2","M2_MOEDA1")})
For nA	:=	2	To nC
	cOxxxxxx	:=	Str(nA,IIf(nA <= 9,1,2))
	If !Empty(GetMv("MV_MOEDA"+cOxxxxxx))
		Aadd(a19xxxxxx,{GetMv("MV_MOEDA"+cOxxxxxx),RecMoeda(dDataBase,nA),PesqPict("SM2","M2_MOEDA"+cOxxxxxx) })
	Else
		Exit
	Endif
Next

Return a19xxxxxx

/*
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
°°+-----------------------------------------------------------------------+°°
°°°Funçào    ° C12xxxxxxx ° Autor ° Jose Lucas          ° Data ° 25.06.98 °°°
°°+----------+------------------------------------------------------------°°°
°°°Descriçào ° Calcular e Gerar Retencoes sobre Imposto sobre Empreitada  °°°
°°+----------+------------------------------------------------------------°°°
°°°Uso       ° PAGO007                                                    °°°
°°+-----------------------------------------------------------------------+°°
°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°
*/
Static Function C12xxxxxxx(nYxxxx,l1x,nWxxxx)
Local a6zxxxx  	:= {}
Local n2vxxxxx	:=	0
Local n2bxxxx	:=	0
Local n6gxxxxx	:=	1

DEFAULT nYxxxx 	:= 	0
DEFAULT l1x		:=	.F.
DEFAULT nWxxxx 	:= 	1

a10xx:=GetArea()

If !l1x
	dbSelectArea("SF1")
	dbSetOrder(1)
	dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)

	SA2->( dbSetOrder(1) )
	SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retencao do Imposto sobre Empreitada                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While Alltrim(SF1->F1_ESPECIE) <> AllTrim(SE2->E2_TIPO).And.!EOF()
		SF1->(DbSkip())
		Loop
	Enddo

	If AllTrim(SF1->F1_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
			xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
			F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA

		nMxxx := Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,5),MsDecimais(1))/Round(xMoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,1,SF1->F1_DTDIGIT,5),MsDecimais(1))
		n2vxxxxx	:=	SF1->F1_BASIMP3 * nMxxx
		n2bxxxx		:=	SF1->F1_VALIMP3 * nMxxx
		n6gxxxxx	:=	SF1->F1_MOEDA

		If n2vxxxxx > 0
			AAdd(a6zxxxx,array(8))
			a6zxxxx[Len(a6zxxxx)][1] := SF1->F1_DOC
			a6zxxxx[Len(a6zxxxx)][2] := SF1->F1_SERIE
			a6zxxxx[Len(a6zxxxx)][3] := Round(xMoeda(n2vxxxxx,n6gxxxxx,1,,5,a19xxxxxx[Max(n6gxxxxx,1)][2]),MsDecimais(1)) * nWxxxx	//FE_VALBASE
			a6zxxxx[Len(a6zxxxx)][4] := Round(xMoeda(n2bxxxx ,n6gxxxxx,1,,5,a19xxxxxx[Max(n6gxxxxx,1)][2]),MsDecimais(1)) * nWxxxx	//FE_VALIMP
			a6zxxxx[Len(a6zxxxx)][5] := 100
			a6zxxxx[Len(a6zxxxx)][6] := a6zxxxx[Len(a6zxxxx)][4]
			a6zxxxx[Len(a6zxxxx)][7] := SE2->E2_VALOR
			a6zxxxx[Len(a6zxxxx)][8] := SE2->E2_EMISSAO
		Endif

	Endif
Else
	If SE2->E2_TIPO $ MVPAGANT
		n2kxxx := 0
		//PROCURA A RETENCAO GERADA PARA O PA
		nSaldoOri	:=	nYxxxx
		nYxxxx		:=	Round(xMoeda(nYxxxx ,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1))
		SFE->(DbsetOrder(4))
		If	SFE->(DbSeek(xFilial("SFE")+SE2->E2_FORNECE+SE2->E2_LOJA+PADR(SE2->E2_ORDPAGO,Len(SFE->FE_NFISCAL))+"PA "+"3") )
 			n2kxxx   += (nSaldoOri/SE2->E2_VALOR)*(SFE->FE_VALBASE/SE2->E2_VLCRUZ) * SFE->FE_RETENC
			If n2kxxx > 0
				AAdd(a6zxxxx,array(8))
				a6zxxxx[Len(a6zxxxx)][1] := SFE->FE_NFISCAL
				a6zxxxx[Len(a6zxxxx)][2] := SFE->FE_SERIE
				a6zxxxx[Len(a6zxxxx)][3] := nYxxxx
				a6zxxxx[Len(a6zxxxx)][4] := n2kxxx * -1
				a6zxxxx[Len(a6zxxxx)][5] := 100
				a6zxxxx[Len(a6zxxxx)][6] := n2kxxx * -1
				a6zxxxx[Len(a6zxxxx)][7] := SE2->E2_VALOR
				a6zxxxx[Len(a6zxxxx)][8] := SE2->E2_EMISSAO
			Endif
		Endif
    Else
		dbSelectArea("SF2")
		dbSetOrder(1)
		dbSeek(xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)

		SA2->( dbSetOrder(1) )
		SA2->( dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retencao do Imposto sobre Empreitada                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While Alltrim(SF2->F2_ESPECIE) <> AllTrim(SE2->E2_TIPO).And.!EOF()
			SF2->(DbSkip())
			Loop
		Enddo

		If AllTrim(SF2->F2_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
				xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
				F2_FILIAL+F2_DOC+F2_SERIE+F2_FORNECE+F2_LOJA

			nMxxx := Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,5),MsDecimais(1))/Round(xMoeda(SF2->F2_VALBRUT,SF2->F2_MOEDA,1,SF2->F2_DTDIGIT,5),MsDecimais(1))
			n2vxxxxx	:=	SF1->F1_BASIMP3 * nMxxx
			n2bxxxx		:=	SF1->F1_VALIMP3 * nMxxx
			n6gxxxxx	:=	SF1->F1_MOEDA

			If n2vxxxxx > 0
				AAdd(a6zxxxx,array(8))
				a6zxxxx[Len(a6zxxxx)][1] := SF2->F2_DOC
				a6zxxxx[Len(a6zxxxx)][2] := SF2->F2_SERIE
				a6zxxxx[Len(a6zxxxx)][3] := Round(xMoeda(n2vxxxxx,n6gxxxxx,1,,5,a19xxxxxx[Max(n6gxxxxx,1)][2]),MsDecimais(1)) * nWxxxx	//FE_VALBASE
				a6zxxxx[Len(a6zxxxx)][4] := Round(xMoeda(n2bxxxx ,n6gxxxxx,1,,5,a19xxxxxx[Max(n6gxxxxx,1)][2]),MsDecimais(1)) * nWxxxx	//FE_VALIMP
				a6zxxxx[Len(a6zxxxx)][5] := 100
				a6zxxxx[Len(a6zxxxx)][6] := a6zxxxx[Len(a6zxxxx)][4]
				a6zxxxx[Len(a6zxxxx)][7] := SE2->E2_VALOR
				a6zxxxx[Len(a6zxxxx)][8] := SE2->E2_EMISSAO
			Endif

		Endif
    Endif
Endif
RestArea(a10xx)

Return a6zxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³C4xxxxx   ºAutor  ³ROBERTO R.MEZZALIRA º Data ³  27/11/09   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Calculo de IGV 											  º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION C4xxxxx(n1hx)
Local n2dxxxxx	:= 0
Local n6hxxxxx	:= 0
Local a20xxxx	:= {}
Local c6ixxxxx	:= ""

/* O parametro MV_NRETIGV indica quais comprovantes estao livres da retencao de igv. Nesse parametro devem ser
informados os códigos dos comprovantes segundo a tabela CCL (CCL_CODGOV) */
c6ixxxxx := GetMV("MV_NRETIGV",.T.,"")
SF2->(DbSetOrder(2))
If SF2->(DbSeek(xFilial("SF2") + SE2->E2_FORNECE + SE2->E2_LOJA + SE2->E2_NUM + SE2->E2_PREFIXO))
	/* a retencao ocorre se nao houve detracao e se o tipo da fatura permitir */
	If SF2->F2_BASIMP1 > 0 .And. SF2->F2_BASIMP5 == 0 .And. !(SF2->F2_TPDOC $ c6ixxxxx)
		n6hxxxxx := xMoeda(SF2->F2_BASIMP1 + SF2->F2_VALIMP1,SF2->F2_MOEDA,1,,5,,MsDecimais(1))
	Endif
EndIf
If n6hxxxxx > 0
	/* a retencao de IGV deve ser feita com valores na moeda 1 */
	n2dxxxxx := xMoeda(n1hx,SE2->E2_MOEDA,1,,5,,MsDecimais(1))
	/*-*/
	AAdd(a20xxxx,array(12))
	a20xxxx[Len(a20xxxx)][1] := SE2->E2_NUM
	a20xxxx[Len(a20xxxx)][2] := SE2->E2_PREFIXO
	a20xxxx[Len(a20xxxx)][3] := n2dxxxxx 	//FE_VALBASE
	a20xxxx[Len(a20xxxx)][4] := 0
	a20xxxx[Len(a20xxxx)][5] := 100
	a20xxxx[Len(a20xxxx)][6] := 0
	a20xxxx[Len(a20xxxx)][7] := n2dxxxxx
	a20xxxx[Len(a20xxxx)][8] := dDataBase
	a20xxxx[Len(a20xxxx)][9] := 0
	a20xxxx[Len(a20xxxx)][10] := SE2->E2_TIPO
	a20xxxx[Len(a20xxxx)][11] := -(n6hxxxxx)
	a20xxxx[Len(a20xxxx)][12] := -1
Endif
Return(Aclone(a20xxxx))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ C5xxxxx   º José Lucas				º Data ³  17/09/10    º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Geração do array a1yxx com as retenções de ISRL, conforme  º±±
±±º          ³ requerimentos para localização Venezuela.                  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºSintaxe   ³ ExpA := C5xxxxx(ExpN1,ExpN2)                               º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºParametros³ ExpN1 := n1hx := Valor do título (E2_VALOR).               º±±
±±º          ³ ExpN2 := n2fxxxxxx := Total da Ordem de Pago.              º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C5xxxxx(n1hx,n2fxxxxxx)
Local a6jxxxxx  := GetArea()
Local n6kxxxxx  := 0.00
Local n6lxxxxx  := 0.00
Local a70xxxx   := {}
Local c3xxxx    := ""
Local n4gxxxxxx := 0

SB1->(dbSetOrder(1))
SFF->(dbSetOrder(14))

SA2->(dbSetOrder(1))
SA2->(dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA))

//Verificar se já existe Retenções geradas para o Documento NF/NDP/NCP
SFE->(dbSetOrder(4))
If SFE->(dbSeek(xFilial("SFE")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_NUM+SE2->E2_PREFIXO)) //Forncedor+Loja+NotaFisal+Serie
	RestArea(a6jxxxxx)
	Return a70xxxx
EndIf

If SE2->E2_TIPO $ "NF |NDP"	//Nota Fiscal de Compras e Nota de Debito a Proveedores.

	dbSelectArea("SF1")
	dbSetOrder(1)
	If dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
    	dbSelectArea("SD1")
    	dbSetOrder(1)
		If dbSeek(xFilial("SD1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
    		While !Eof() .and. D1_FILIAL == xFilial("SD1") .and. D1_DOC == SE2->E2_NUM;
    	    	         .and. D1_SERIE == SE2->E2_PREFIXO .and. D1_FORNECE == SE2->E2_FORNECE;
    	       		     .and. D1_LOJA == SE2->E2_LOJA

	   			// Verificar se o Item tem RIR
				SB1->(dbSeek(xFilial("SB1")+SD1->D1_COD))
   		 		If !Empty(SB1->B1_GRTRIB)
    				// Pegar a aliquota de RIR na tela de complemento de impostos RIR
					If SFF->(dbSeek(xFilial("SFF")+"RIR"+SA2->A2_GRTRIB+SB1->B1_GRTRIB))
                	   n6lxxxxx := SFF->FF_ALIQ
               	    EndIf
					n6kxxxxx := SD1->D1_TOTAL
				EndIf
				//Inicializar array com as retenções
				If n6lxxxxx > 0 .and. n6kxxxxx > 0 .and. f0xxxxxxxxxxx("RIR","SD1")[3] > 0.00
					n4gxxxxxx := Ascan(a70xxxx,{|x| AllTrim(x[14]) == AllTrim(SFF->FF_CONCEPT)})
					If n4gxxxxxx == 0
						AAdd(a70xxxx,{"","",0,0,0,0,0,CTOD(""),0,"","","","","",""})
						n4gxxxxxx := Len(a70xxxx)
					EndIf
					a70xxxx[n4gxxxxxx][01] := SE2->E2_NUM
					a70xxxx[n4gxxxxxx][02] := SE2->E2_PREFIXO
					a70xxxx[n4gxxxxxx][03] += f0xxxxxxxxxxx("RIR","SD1")[1]		//SF1->F1_BASIMPn###SD1->D1_BASIMPn
					a70xxxx[n4gxxxxxx][04] += f0xxxxxxxxxxx("RIR","SD1")[3]		//SF1->F1_VALIMPn###SD1->D1_VALIMPn
   					a70xxxx[n4gxxxxxx][06] := a70xxxx[n4gxxxxxx][04]			//SF1->F1_VALIMPn
 					If a70xxxx[n4gxxxxxx][04] > 0.00
						a70xxxx[n4gxxxxxx][05] := Round((a70xxxx[n4gxxxxxx][06]/a70xxxx[n4gxxxxxx][04])*100,2)
					Else
						a70xxxx[n4gxxxxxx][05] := 0.00
					EndIf
   					a70xxxx[n4gxxxxxx][06] := a70xxxx[n4gxxxxxx][04]			//SF1->F1_VALIMPn
   					a70xxxx[n4gxxxxxx][07] += a70xxxx[n4gxxxxxx][03]  			//SF1->F1_BASIMPn
					a70xxxx[n4gxxxxxx][08] := dDataBase
					If a70xxxx[n4gxxxxxx][04] > 0 .and. a70xxxx[n4gxxxxxx][03] > 0.00
						a70xxxx[n4gxxxxxx][09] := Round((a70xxxx[n4gxxxxxx][04]/a70xxxx[n4gxxxxxx][03])*100,2)
					Else
						a70xxxx[n4gxxxxxx][09] := 0.00
					EndIf
					a70xxxx[n4gxxxxxx][10] := SE2->E2_TIPO
					a70xxxx[n4gxxxxxx][14] := SFF->FF_CONCEPT
					a70xxxx[n4gxxxxxx][15] := SFF->FF_IMPORTE
				EndIf
				SD1->(dbSkip())
			End
		EndIf
		If Len(a70xxxx) == 0
			//Garantir que se houve abatimentos na geração da nota gravar as retenções como gravado em Compras.
			If Select("QRYRET") > 0
				dbSelectArea("QRYRET")
				dbCloseArea()
			EndIf
  	      	c3xxxx := "SELECT DISTINCT "
  	      	c3xxxx += "E2_PREFIXO, "
        	c3xxxx += "E2_NUM, "
        	c3xxxx += "E2_FORNECE, "
        	c3xxxx += "E2_LOJA, "
        	c3xxxx += "E2_TIPO, "
        	c3xxxx += "E2_VALOR, "
        	c3xxxx += "E2_SALDO "
        	c3xxxx += " FROM "
        	c3xxxx += RetSqlName("SE2") + " SE2 "
        	c3xxxx += "WHERE "
        	c3xxxx += " E2_FILIAL = '" + xFilial("SE2") + "' "
        	c3xxxx += " AND E2_PREFIXO = '" + SF1->F1_SERIE + "' "
        	c3xxxx += " AND E2_NUM = '" + SF1->F1_DOC + "' "
        	c3xxxx += " AND E2_FORNECE = '" + SF1->F1_FORNECE + "' "
        	c3xxxx += " AND E2_LOJA = '" + SF1->F1_LOJA + "' "
			c3xxxx += "ORDER BY E2_PREFIXO, E2_NUM, E2_FORNECE, E2_LOJA, E2_TIPO"
        	c3xxxx := ChangeQuery( c3xxxx )
			dbUseArea( .t., "TopConn", TCGenQry(,,c3xxxx),"QRYRET", .F., .F. )
			TCSetField( "QRYRET", "E2_VALOR", "N", TamSX3("E2_VALOR")[1], TamSX3("E2_VALOR")[2])
			TCSetField( "QRYRET", "E2_SALDO", "N", TamSX3("E2_SALDO")[1], TamSX3("E2_SALDO")[2])

        	QRYRET->(dbGoTop())

        	While QRYRET->(!Eof())

           		If AllTrim(QRYRET->E2_TIPO) $ "IR-" .and. QRYRET->E2_SALDO > 0.00

   					dbSelectArea("SD1")
    				dbSetOrder(1)
					If dbSeek(xFilial("SD1")+QRYRET->E2_NUM+QRYRET->E2_PREFIXO+QRYRET->E2_FORNECE+QRYRET->E2_LOJA)
    					While !Eof() .and. D1_FILIAL == xFilial("SD1") .and. D1_DOC == QRYRET->E2_NUM;
    	          		  	 		 .and. D1_SERIE == QRYRET->E2_PREFIXO .and. D1_FORNECE == QRYRET->E2_FORNECE;
    	             			     .and. D1_LOJA == QRYRET->E2_LOJA

                        	If f0xxxxxxxxxxx("RIR","SF1")[3] > 0.00
   						   		// Verificar se o Item tem RIR
								SB1->(dbSeek(xFilial("SB1")+SD1->D1_COD))
   								// Pegar a aliquota de RIR na tela de complemento de impostos RIR
								SFF->(dbSeek(xFilial("SFF")+"RIR"+SA2->A2_GRTRIB+SB1->B1_GRTRIB))
 								//Montar array para gravar as retenções na tabela SFE
								n4gxxxxxx := Ascan(a70xxxx,{|x| AllTrim(x[14]) == AllTrim(SFF->FF_CONCEPT)})
								If n4gxxxxxx == 0
									AAdd(a70xxxx,{"","",0,0,0,0,0,CTOD(""),0,"","","","","",""})
									n4gxxxxxx := Len(a70xxxx)
								EndIf
								a70xxxx[n4gxxxxxx][01] := QRYRET->E2_NUM
								a70xxxx[n4gxxxxxx][02] := QRYRET->E2_PREFIXO
								a70xxxx[n4gxxxxxx][03] := f0xxxxxxxxxxx("RIR","SD1")[1]		//SF1->F1_BASIMPn
								a70xxxx[n4gxxxxxx][04] := f0xxxxxxxxxxx("RIR","SD1")[3]		//SF1->F1_VALIMPn
   								a70xxxx[n4gxxxxxx][06] := QRYRET->E2_VALOR
								If a70xxxx[n4gxxxxxx][04] > 0.00
									a70xxxx[n4gxxxxxx][05] := Round((a70xxxx[n4gxxxxxx][06]/a70xxxx[n4gxxxxxx][04])*100,2)
								Else
									a70xxxx[n4gxxxxxx][05] := 0.00
								EndIf
   								a70xxxx[n4gxxxxxx][06] := QRYRET->E2_VALOR
   								a70xxxx[n4gxxxxxx][07] := a70xxxx[n4gxxxxxx][03]  //SF1->F1_VALMERC
								a70xxxx[n4gxxxxxx][08] := dDataBase
								If a70xxxx[n4gxxxxxx][04] > 0 .and. a70xxxx[n4gxxxxxx][03] > 0.00
									a70xxxx[n4gxxxxxx][09] := Round((a70xxxx[n4gxxxxxx][04]/a70xxxx[n4gxxxxxx][03])*100,2)
								Else
									a70xxxx[n4gxxxxxx][09] := 0.00
								EndIf
								a70xxxx[n4gxxxxxx][10] := QRYRET->E2_TIPO
								a70xxxx[n4gxxxxxx][14] := SFF->FF_CONCEPT
								a70xxxx[n4gxxxxxx][15] := SFF->FF_IMPORTE
            				EndIf
            				SD1->(dbSkip())
            			End
            		EndIf
            	EndIf
            	QRYRET->(dbSkip())
    		End
        	QRYRET->(dbCloseArea())
    	Endif
	EndIf

ElseIf SE2->E2_TIPO $ "NCP"	//Nota de Credito de Proveedores.

	dbSelectArea("SF2")
	dbSetOrder(1)
	If dbSeek(xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
    	dbSelectArea("SD2")
    	dbSetOrder(3)
		If dbSeek(xFilial("SD2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
    		While !Eof() .and. D2_FILIAL == xFilial("SD2") .and. D2_DOC == SE2->E2_NUM;
    	    	         .and. D2_SERIE == SE2->E2_PREFIXO .and. D2_CLIENTE == SE2->E2_FORNECE;
    	       		     .and. D2_LOJA == SE2->E2_LOJA

	   			// Verificar se o Item tem RIR
				SB1->(dbSeek(xFilial("SB1")+SD2->D2_COD))
   		 		If !Empty(SB1->B1_GRTRIB)
    				// Pegar a aliquota de RIR na tela de complemento de impostos RIR
					If SFF->(dbSeek(xFilial("SFF")+"RIR"+SA2->A2_GRTRIB+SB1->B1_GRTRIB))
                	   n6lxxxxx := SFF->FF_ALIQ
               	    EndIf
					n6kxxxxx := SD2->D2_TOTAL
				EndIf
				//Inicializar array com as retenções
				If n6lxxxxx > 0 .and. n6kxxxxx > 0 .and. f0xxxxxxxxxxx("RIR","SD2")[3] > 0.00
					n4gxxxxxx := Ascan(a70xxxx,{|x| AllTrim(x[14]) == AllTrim(SFF->FF_CONCEPT)})
					If n4gxxxxxx == 0
						AAdd(a70xxxx,{"","",0,0,0,0,0,CTOD(""),0,"","","","","",""})
						n4gxxxxxx := Len(a70xxxx)
					EndIf
					a70xxxx[n4gxxxxxx][01] := SE2->E2_NUM
					a70xxxx[n4gxxxxxx][02] := SE2->E2_PREFIXO
					a70xxxx[n4gxxxxxx][03] += f0xxxxxxxxxxx("RIR","SD2")[1]		//SF1->F1_BASIMPn###SD1->D1_BASIMPn
					a70xxxx[n4gxxxxxx][04] += f0xxxxxxxxxxx("RIR","SD2")[3]		//SF1->F1_VALIMPn###SD1->D1_VALIMPn
   					a70xxxx[n4gxxxxxx][06] := a70xxxx[n4gxxxxxx][04]			//SF1->F1_VALIMPn
					If a70xxxx[n4gxxxxxx][04] > 0.00
						a70xxxx[n4gxxxxxx][05] := Round((a70xxxx[n4gxxxxxx][06]/a70xxxx[n4gxxxxxx][04])*100,2)
					Else
						a70xxxx[n4gxxxxxx][05] := 0.00
					EndIf
   					a70xxxx[n4gxxxxxx][06] := a70xxxx[n4gxxxxxx][04]			//SF1->F1_VALIMPn
   					a70xxxx[n4gxxxxxx][07] += a70xxxx[n4gxxxxxx][03]  			//SF1->F1_BASIMPn
					a70xxxx[n4gxxxxxx][08] := dDataBase
					If a70xxxx[n4gxxxxxx][04] > 0 .and. a70xxxx[n4gxxxxxx][06] > 0.00
						a70xxxx[n4gxxxxxx][09] := Round((a70xxxx[n4gxxxxxx][04]/a70xxxx[n4gxxxxxx][03])*100,2)
					Else
						a70xxxx[n4gxxxxxx][09] := 0.00
					EndIf
					a70xxxx[n4gxxxxxx][10] := SE2->E2_TIPO
					a70xxxx[n4gxxxxxx][14] := SFF->FF_CONCEPT
					a70xxxx[n4gxxxxxx][15] := SFF->FF_IMPORTE
				EndIf
				SD2->(dbSkip())
			End
		EndIf
		If Len(a70xxxx) == 0
			//Garantir que se houve abatimentos na geração da nota gravar as retenções como gravado em Compras.
			If Select("QRYRET") > 0
				dbSelectArea("QRYRET")
				dbCloseArea()
			EndIf
  	      	c3xxxx := "SELECT DISTINCT "
  	      	c3xxxx += "E2_PREFIXO, "
        	c3xxxx += "E2_NUM, "
        	c3xxxx += "E2_FORNECE, "
        	c3xxxx += "E2_LOJA, "
        	c3xxxx += "E2_TIPO, "
        	c3xxxx += "E2_VALOR, "
        	c3xxxx += "E2_SALDO "
        	c3xxxx += " FROM "
        	c3xxxx += RetSqlName("SE2") + " SE2 "
        	c3xxxx += "WHERE "
        	c3xxxx += " E2_FILIAL = '" + xFilial("SE2") + "' "
        	c3xxxx += " AND E2_PREFIXO = '" + SF2->F2_SERIE + "' "
        	c3xxxx += " AND E2_NUM = '" + SF2->F2_DOC + "' "
        	c3xxxx += " AND E2_FORNECE = '" + SF2->F2_CLIENTE + "' "
        	c3xxxx += " AND E2_LOJA = '" + SF2->F2_LOJA + "' "
			c3xxxx += "ORDER BY E2_PREFIXO, E2_NUM, E2_FORNECE, E2_LOJA, E2_TIPO"
        	c3xxxx := ChangeQuery( c3xxxx )
			dbUseArea( .t., "TopConn", TCGenQry(,,c3xxxx),"QRYRET", .F., .F. )
			TCSetField( "QRYRET", "E2_VALOR", "N", TamSX3("E2_VALOR")[1], TamSX3("E2_VALOR")[2])
			TCSetField( "QRYRET", "E2_SALDO", "N", TamSX3("E2_SALDO")[1], TamSX3("E2_SALDO")[2])

        	QRYRET->(dbGoTop())

        	While QRYRET->(!Eof())

           		If AllTrim(QRYRET->E2_TIPO) $ "IR-" .and. QRYRET->E2_SALDO > 0.00

   					dbSelectArea("SD2")
    				dbSetOrder(3)
					If dbSeek(xFilial("SD2")+QRYRET->E2_NUM+QRYRET->E2_PREFIXO+QRYRET->E2_FORNECE+QRYRET->E2_LOJA)
    					While !Eof() .and. D2_FILIAL == xFilial("SD2") .and. D2_DOC == QRYRET->E2_NUM;
    	          		  	 		 .and. D2_SERIE == QRYRET->E2_PREFIXO .and. D2_CLIENTE == QRYRET->E2_FORNECE;
    	             			     .and. D2_LOJA == QRYRET->E2_LOJA

                        	If f0xxxxxxxxxxx("RIR","SD2")[3] > 0.00
   						   		// Verificar se o Item tem RIR
								SB1->(dbSeek(xFilial("SB1")+SD1->D1_COD))
   								// Pegar a aliquota de RIR na tela de complemento de impostos RIR
								SFF->(dbSeek(xFilial("SFF")+"RIR"+SA2->A2_GRTRIB+SB1->B1_GRTRIB))
 								//Montar array para gravar as retenções na tabela SFE
								n4gxxxxxx := Ascan(a70xxxx,{|x| AllTrim(x[14]) == AllTrim(SFF->FF_CONCEPT)})
								If n4gxxxxxx == 0
									AAdd(a70xxxx,{"","",0,0,0,0,0,CTOD(""),0,"","","","","",""})
									n4gxxxxxx := Len(a70xxxx)
								EndIf
								a70xxxx[n4gxxxxxx][01] := QRYRET->E2_NUM
								a70xxxx[n4gxxxxxx][02] := QRYRET->E2_PREFIXO
								a70xxxx[n4gxxxxxx][03] := f0xxxxxxxxxxx("RIR","SD2")[1]		//SF1->F1_BASIMPn
								a70xxxx[n4gxxxxxx][04] := f0xxxxxxxxxxx("RIR","SD2")[3]		//SF1->F1_VALIMPn
   								a70xxxx[n4gxxxxxx][06] := QRYRET->E2_VALOR
								If a70xxxx[n4gxxxxxx][04] > 0.00 .and. a70xxxx[n4gxxxxxx][06] > 0.00
									a70xxxx[n4gxxxxxx][05] := Round((a70xxxx[n4gxxxxxx][06]/a70xxxx[n4gxxxxxx][04])*100,2)
								Else
									a70xxxx[n4gxxxxxx][05] := 0.00
								EndIf
   								a70xxxx[n4gxxxxxx][06] := QRYRET->E2_VALOR
   								a70xxxx[n4gxxxxxx][07] := a70xxxx[n4gxxxxxx][03]  //SF1->F1_VALMERC
								a70xxxx[n4gxxxxxx][08] := dDataBase
								If a70xxxx[n4gxxxxxx][04] > 0 .and. a70xxxx[n4gxxxxxx][06] > 0.00
									a70xxxx[n4gxxxxxx][09] := Round((a70xxxx[n4gxxxxxx][04]/a70xxxx[n4gxxxxxx][03])*100,2)
								Else
									a70xxxx[n4gxxxxxx][09] := 0.00
								EndIf
								a70xxxx[n4gxxxxxx][10] := QRYRET->E2_TIPO
								a70xxxx[n4gxxxxxx][14] := SFF->FF_CONCEPT
								a70xxxx[n4gxxxxxx][15] := SFF->FF_IMPORTE
            				EndIf
            				SD1->(dbSkip())
            			End
            		EndIf
            	EndIf
            	QRYRET->(dbSkip())
    		End
        	QRYRET->(dbCloseArea())
    	Endif
	EndIf

EndIf
RestArea(a6jxxxxx)
Return a70xxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ C13xxxxxxx  º José Lucas				º Data ³  17/09/10    º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Geração do array a1yxx com as retenções de IVA,  conforme  º±±
±±º          ³ requerimentos para localização Venezuela.                  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºSintaxe   ³ ExpA := C13xxxxxxx(ExpN1,ExpN2)                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºParametros³ ExpN1 := n1hx := Valor do título (E2_VALOR).               º±±
±±º          ³ ExpN2 := n2fxxxxxx := Total da Ordem de Pago.              º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C13xxxxxxx(n1hx,n2fxxxxxx)
Local a6jxxxxx    := GetArea()
Local a3rxxxxxxx  := {}
Local c3xxxx      := ""
Local n4gxxxxxx   := 0

SA2->(dbSetOrder(1))
SA2->(dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA))

//Verificar se já existe Retenções geradas para o Documento NF/NDP/NCP
SFE->(dbSetOrder(4))
If SFE->(dbSeek(xFilial("SFE")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_NUM+SE2->E2_PREFIXO)) //Forncedor+Loja+NotaFisal+Serie
	RestArea(a6jxxxxx)
	Return a3rxxxxxxx
EndIf
If SE2->E2_TIPO $ "NF |NDP"	//Nota Fiscal de Compras e Nota de Debito a Proveedores.

	// Pesquisar nos documentos e verificar se possui itens com retenção de IVA calculado.
	dbSelectArea("SF1")
	dbSetOrder(1)
	If dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
    	dbSelectArea("SD1")
	    dbSetOrder(1)
		If dbSeek(xFilial("SD1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
    		While !Eof() .and. D1_FILIAL == xFilial("SD1") .and. D1_DOC == SE2->E2_NUM;
    		             .and. D1_SERIE == SE2->E2_PREFIXO .and. D1_FORNECE == SE2->E2_FORNECE;
    	    	         .and. D1_LOJA == SE2->E2_LOJA

				//Verificar de existe retenção de IVA calculada.
				If f0xxxxxxxxxxx("RV","SD1")[3] > 0
 					//Montar array para gravar as retenções na tabela SFE
					AAdd(a3rxxxxxxx,{"","",0,0,0,0,0,CTOD(""),0,"","","","","",""})
					n4gxxxxxx := Len(a3rxxxxxxx)
					a3rxxxxxxx[n4gxxxxxx][01] := SE2->E2_NUM
					a3rxxxxxxx[n4gxxxxxx][02] := SE2->E2_PREFIXO
					a3rxxxxxxx[n4gxxxxxx][03] := f0xxxxxxxxxxx("RV","SD1")[1]		//SF1->F1_BASIMPn###SD1->D1_BASIMPn
					a3rxxxxxxx[n4gxxxxxx][04] := SD1->D1_VALIMP1
					a3rxxxxxxx[n4gxxxxxx][05] := f0xxxxxxxxxxx("RV","SD1")[2]
   					a3rxxxxxxx[n4gxxxxxx][06] := f0xxxxxxxxxxx("RV","SD1")[3]
					a3rxxxxxxx[n4gxxxxxx][07] := a3rxxxxxxx[n4gxxxxxx][03]
					a3rxxxxxxx[n4gxxxxxx][08] := dDataBase
					a3rxxxxxxx[n4gxxxxxx][09] := SD1->D1_ALQIMP1
					a3rxxxxxxx[n4gxxxxxx][10] := SE2->E2_TIPO
					a3rxxxxxxx[n4gxxxxxx][14] := ""
					a3rxxxxxxx[n4gxxxxxx][15] := ""
				Endif
				SD1->(dbSkip())
			End

			If Len(a3rxxxxxxx) == 0
				//Garantir que se houve abatimentos na geração da nota gravar as retenções como gravado em Compras.
				If Select("QRYRET") > 0
					dbSelectArea("QRYRET")
					dbCloseArea()
				EndIf
        		c3xxxx := "SELECT DISTINCT "
        		c3xxxx += "E2_PREFIXO, "
        		c3xxxx += "E2_NUM, "
        		c3xxxx += "E2_FORNECE, "
        		c3xxxx += "E2_LOJA, "
        		c3xxxx += "E2_TIPO, "
        		c3xxxx += "E2_VALOR, "
        		c3xxxx += "E2_SALDO "
        		c3xxxx += " FROM "
        		c3xxxx += RetSqlName("SE2") + " SE2 "
        		c3xxxx += "WHERE "
        		c3xxxx += " E2_FILIAL = '" + xFilial("SE2") + "' "
        		c3xxxx += " AND E2_PREFIXO = '" + SF1->F1_SERIE + "' "
        		c3xxxx += " AND E2_NUM = '" + SF1->F1_DOC + "' "
        		c3xxxx += " AND E2_FORNECE = '" + SF1->F1_FORNECE + "' "
        		c3xxxx += " AND E2_LOJA = '" + SF1->F1_LOJA + "' "
				c3xxxx += "ORDER BY E2_PREFIXO, E2_NUM, E2_FORNECE, E2_LOJA, E2_TIPO"
        		c3xxxx := ChangeQuery( c3xxxx )
				dbUseArea( .t., "TopConn", TCGenQry(,,c3xxxx),"QRYRET", .F., .F. )
				TCSetField( "QRYRET", "E2_VALOR", "N", TamSX3("E2_VALOR")[1], TamSX3("E2_VALOR")[2])
				TCSetField( "QRYRET", "E2_SALDO", "N", TamSX3("E2_SALDO")[1], TamSX3("E2_SALDO")[2])

        		QRYRET->(dbGoTop())

           		While QRYRET->(!Eof())

           			If AllTrim(QRYRET->E2_TIPO) $ "IV-" .and. QRYRET->E2_SALDO > 0.00
 						dbSelectArea("SD1")
    					dbSetOrder(1)
						If dbSeek(xFilial("SD1")+QRYRET->E2_NUM+QRYRET->E2_PREFIXO+QRYRET->E2_FORNECE+QRYRET->E2_LOJA)
    						While !Eof() .and. D1_FILIAL == xFilial("SD1") .and. D1_DOC == QRYRET->E2_NUM;
    	             					 .and. D1_SERIE == QRYRET->E2_PREFIXO .and. D1_FORNECE == QRYRET->E2_FORNECE;
    	             					 .and. D1_LOJA == QRYRET->E2_LOJA

								//Verificar de existe retenção de IVA calculada.
								If f0xxxxxxxxxxx("RV","SD1")[3] > 0
									//Montar array para gravar as retenções na tabela SFE
 									AAdd(a3rxxxxxxx,{"","",0,0,0,0,0,CTOD(""),0,"","","","","",""})
									n4gxxxxxx := Len(a3rxxxxxxx)
									a3rxxxxxxx[n4gxxxxxx][01] := QRYRET->E2_NUM
									a3rxxxxxxx[n4gxxxxxx][02] := QRYRET->E2_PREFIXO
									a3rxxxxxxx[n4gxxxxxx][03] := f0xxxxxxxxxxx("RV","SD1")[1]		//SF1->F1_BASIMPn
									a3rxxxxxxx[n4gxxxxxx][04] := SD1->D1_VALIMP1
									a3rxxxxxxx[n4gxxxxxx][05] := f0xxxxxxxxxxx("RV","SD1")[2]
   									a3rxxxxxxx[n4gxxxxxx][06] := f0xxxxxxxxxxx("RV","SD1")[3]
									a3rxxxxxxx[n4gxxxxxx][07] := a3rxxxxxxx[n4gxxxxxx][03]
									a3rxxxxxxx[n4gxxxxxx][08] := dDataBase
									a3rxxxxxxx[n4gxxxxxx][09] := SD1->D1_ALQIMP1
									a3rxxxxxxx[n4gxxxxxx][10] := QRYRET->E2_TIPO
									a3rxxxxxxx[n4gxxxxxx][14] := ""
									a3rxxxxxxx[n4gxxxxxx][15] := ""
					 			EndIf
					 			SD1->(dbSkip())
					 		End
					 	EndIf
            		EndIf
            		QRYRET->(dbSkip())
            	End
            	QRYRET->(dbCloseArea())
        	Endif
    	Endif
    EndIf

ElseIf SE2->E2_TIPO $ "NCP"	//Nota de Credito de Proveedores.

	// Pesquisar nos documentos e verificar se possui itens com retenção de IVA calculado.
	dbSelectArea("SF2")
	dbSetOrder(1)
	If dbSeek(xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
    	dbSelectArea("SD2")
	    dbSetOrder(3)
		If dbSeek(xFilial("SD2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)
    		While !Eof() .and. D2_FILIAL == xFilial("SD2") .and. D2_DOC == SE2->E2_NUM;
    		             .and. D2_SERIE == SE2->E2_PREFIXO .and. D2_CLIENTE == SE2->E2_FORNECE;
    	    	         .and. D2_LOJA == SE2->E2_LOJA

				//Verificar de existe retenção de IVA calculada.
				If f0xxxxxxxxxxx("RV","SD2")[3] > 0
 					//Montar array para gravar as retenções na tabela SFE
					AAdd(a3rxxxxxxx,{"","",0,0,0,0,0,CTOD(""),0,"","","","","",""})
					n4gxxxxxx := Len(a3rxxxxxxx)
					a3rxxxxxxx[n4gxxxxxx][01] := SE2->E2_NUM
					a3rxxxxxxx[n4gxxxxxx][02] := SE2->E2_PREFIXO
					a3rxxxxxxx[n4gxxxxxx][03] := f0xxxxxxxxxxx("RV","SD2")[1]		//SF1->F1_BASIMPn###SD1->D1_BASIMPn
					a3rxxxxxxx[n4gxxxxxx][04] := SD2->D2_VALIMP1
					a3rxxxxxxx[n4gxxxxxx][05] := f0xxxxxxxxxxx("RV","SD2")[2]
   					a3rxxxxxxx[n4gxxxxxx][06] := f0xxxxxxxxxxx("RV","SD2")[3]
					a3rxxxxxxx[n4gxxxxxx][07] := a3rxxxxxxx[n4gxxxxxx][03]
					a3rxxxxxxx[n4gxxxxxx][08] := dDataBase
					a3rxxxxxxx[n4gxxxxxx][09] := SD2->D2_ALQIMP1
					a3rxxxxxxx[n4gxxxxxx][10] := SE2->E2_TIPO
					a3rxxxxxxx[n4gxxxxxx][14] := ""
					a3rxxxxxxx[n4gxxxxxx][15] := ""
				Endif
				SD2->(dbSkip())
			End

			If Len(a3rxxxxxxx) == 0
				//Garantir que se houve abatimentos na geração da nota gravar as retenções como gravado em Compras.
				If Select("QRYRET") > 0
					dbSelectArea("QRYRET")
					dbCloseArea()
				EndIf
        		c3xxxx := "SELECT DISTINCT "
        		c3xxxx += "E2_PREFIXO, "
        		c3xxxx += "E2_NUM, "
        		c3xxxx += "E2_FORNECE, "
        		c3xxxx += "E2_LOJA, "
        		c3xxxx += "E2_TIPO, "
        		c3xxxx += "E2_VALOR, "
        		c3xxxx += "E2_SALDO "
        		c3xxxx += " FROM "
        		c3xxxx += RetSqlName("SE2") + " SE2 "
        		c3xxxx += "WHERE "
        		c3xxxx += " E2_FILIAL = '" + xFilial("SE2") + "' "
        		c3xxxx += " AND E2_PREFIXO = '" + SF2->F2_SERIE + "' "
        		c3xxxx += " AND E2_NUM = '" + SF2->F2_DOC + "' "
        		c3xxxx += " AND E2_FORNECE = '" + SF2->F2_CLIENTE + "' "
        		c3xxxx += " AND E2_LOJA = '" + SF2->F2_LOJA + "' "
				c3xxxx += "ORDER BY E2_PREFIXO, E2_NUM, E2_FORNECE, E2_LOJA, E2_TIPO"
        		c3xxxx := ChangeQuery( c3xxxx )
				dbUseArea( .t., "TopConn", TCGenQry(,,c3xxxx),"QRYRET", .F., .F. )
				TCSetField( "QRYRET", "E2_VALOR", "N", TamSX3("E2_VALOR")[1], TamSX3("E2_VALOR")[2])
				TCSetField( "QRYRET", "E2_SALDO", "N", TamSX3("E2_SALDO")[1], TamSX3("E2_SALDO")[2])

        		QRYRET->(dbGoTop())

           		While QRYRET->(!Eof())

           			If AllTrim(QRYRET->E2_TIPO) $ "IV-" .and. QRYRET->E2_SALDO > 0.00
 						dbSelectArea("SD2")
    					dbSetOrder(3)
						If dbSeek(xFilial("SD2")+QRYRET->E2_NUM+QRYRET->E2_PREFIXO+QRYRET->E2_FORNECE+QRYRET->E2_LOJA)
    						While !Eof() .and. D2_FILIAL == xFilial("SD2") .and. D2_DOC == QRYRET->E2_NUM;
    	             					 .and. D2_SERIE == QRYRET->E2_PREFIXO .and. D2_CLIENTE == QRYRET->E2_FORNECE;
    	             					 .and. D2_LOJA == QRYRET->E2_LOJA

								//Verificar de existe retenção de IVA calculada.
								If f0xxxxxxxxxxx("RV","SD2")[3] > 0
									//Montar array para gravar as retenções na tabela SFE
 									AAdd(a3rxxxxxxx,{"","",0,0,0,0,0,CTOD(""),0,"","","","","",""})
									n4gxxxxxx := Len(a3rxxxxxxx)
									a3rxxxxxxx[n4gxxxxxx][01] := QRYRET->E2_NUM
									a3rxxxxxxx[n4gxxxxxx][02] := QRYRET->E2_PREFIXO
									a3rxxxxxxx[n4gxxxxxx][03] := f0xxxxxxxxxxx("RV","SD2")[1]		//SF1->F1_BASIMPn
									a3rxxxxxxx[n4gxxxxxx][04] := SD2->D2_VALIMP1
									a3rxxxxxxx[n4gxxxxxx][05] := f0xxxxxxxxxxx("RV","SD2")[2]
   									a3rxxxxxxx[n4gxxxxxx][06] := f0xxxxxxxxxxx("RV","SD2")[3]
									a3rxxxxxxx[n4gxxxxxx][07] := a3rxxxxxxx[n4gxxxxxx][03]
									a3rxxxxxxx[n4gxxxxxx][08] := dDataBase
									a3rxxxxxxx[n4gxxxxxx][09] := SD2->D2_ALQIMP1
									a3rxxxxxxx[n4gxxxxxx][10] := QRYRET->E2_TIPO
									a3rxxxxxxx[n4gxxxxxx][14] := ""
									a3rxxxxxxx[n4gxxxxxx][15] := ""
					 			EndIf
					 			SD2->(dbSkip())
					 		End
					 	EndIf
            		EndIf
            		QRYRET->(dbSkip())
            	End
            	QRYRET->(dbCloseArea())
        	Endif
    	Endif
    EndIf

EndIf
RestArea(a6jxxxxx)
Return a3rxxxxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³C8xxxxxx  ºAutor  ³ROBERTO R.MEZZALIRA º Data ³  27/11/09   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Calculo de IGV 											  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION C8xxxxxx(n1hx)
Local n2dxxxxx	:= 0
Local n6hxxxxx	:= 0
Local n1ix		:= 0
Local c1jx		:= ""
Local a71xxxx	:= {}
Local a20xxxx	:= {}
Local c6ixxxxx	:= ""
Local n57xxxxx  := 0

/* O parametro MV_NRETIGV indica quais comprovantes estao livres da retencao de igv. Nesse parametro devem ser
informados os códigos dos comprovantes segundo a tabela CCL (CCL_CODGOV) */
c6ixxxxx := GetMV("MV_NRETIGV",.T.,"")
SF1->(DbSetOrder(1))
If SF1->(DbSeek(xFilial("SF1") + SE2->E2_NUM + SE2->E2_PREFIXO + SE2->E2_FORNECE + SE2->E2_LOJA))
	/* a retencao ocorre se nao houve detracao e se o tipo da fatura permitir */
	If SF1->F1_BASIMP1 > 0 .And. SF1->F1_BASIMP5 == 0 .And. !(SF1->F1_TIPODOC $ c6ixxxxx)
		//Considero para moeda da orden de pago:
		// 1 - Moeda da taxa modificada/digitada quando for diferente da cotação do dia (significa que foi modificada)
		// 2 - Taxa da inclusão do título (E2_TXMOEDA)
		// 3 - Taxa do dia (SM2)
		If a19xxxxxx[SE2->E2_MOEDA][2] <> Round(RecMoeda(dDataBase,SE2->E2_MOEDA),MsDecimais(SE2->E2_MOEDA))
			n57xxxxx := a19xxxxxx[SE2->E2_MOEDA][2]
		ElseIf SE2->E2_TXMOEDA <> 0
			n57xxxxx := SE2->E2_TXMOEDA
		Else
			n57xxxxx := Round(RecMoeda(dDataBase,SE2->E2_MOEDA),MsDecimais(SE2->E2_MOEDA))
		EndIf

		n6hxxxxx := xMoeda(SF1->F1_BASIMP1 + SF1->F1_VALIMP1,SF1->F1_MOEDA,1,,5,n57xxxxx)
		n6mxxxxx := n6hxxxxx
		If SF1->F1_TIPODOC $ "09|08"
			/* se nota de debito o valor da operacao tambem compreende o da fatura original */
			c1jx := xFilial("SD1")
			If SD1->(DbSeek(c1jx + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA))
				While !(SD1->(Eof())) .And. (SD1->D1_FILIAL == c1jx) .And. (SD1->D1_DOC == SF1->F1_DOC) .And. (SD1->D1_SERIE == SF1->F1_SERIE) .And. (SD1->D1_FORNECE == SF1->F1_FORNECE) .And. (SD1->D1_LOJA == SF1->F1_LOJA)
					If !Empty(SD1->D1_NFORI)
						Aadd(a71xxxx,{SD1->D1_NFORI,SD1->D1_SERIORI})
					Endif
					SD1->(DbSkip())
				Enddo
				If !Empty(a71xxxx)
					c1jx := xFilial("SF1")
					For n1ix := 1 To Len(a71xxxx)
						If SF1->(DbSeek(c1jx + a71xxxx[n1ix,1] + a71xxxx[n1ix,2] + SF1->F1_FORNECE + SF1->F1_LOJA))
							If SF1->F1_BASIMP1 > 0 .And. SF1->F1_BASIMP5 == 0
								n6hxxxxx += xMoeda((SF1->F1_BASIMP1 + SF1->F1_VALIMP1),SF1->F1_MOEDA,1,,5,,MsDecimais(1))
							Endif
						Endif
					Next
				Endif
			Endif
		Endif
	Endif
EndIf
If n6hxxxxx > 0
	/* a retencao de IGV deve ser feita com valores na moeda 1 */
	n2dxxxxx := xMoeda(n1hx,SE2->E2_MOEDA,1,,5,n57xxxxx)
	/*-*/
	AAdd(a20xxxx,array(12))
	a20xxxx[Len(a20xxxx)][1] := SE2->E2_NUM
	a20xxxx[Len(a20xxxx)][2] := SE2->E2_PREFIXO
	a20xxxx[Len(a20xxxx)][3] := Round(n2dxxxxx,MsDecimais(1)) 	//FE_VALBASE
	a20xxxx[Len(a20xxxx)][4] := 0	//FE_VALIMP
	a20xxxx[Len(a20xxxx)][5] := 100
	a20xxxx[Len(a20xxxx)][6] := 0   //a20xxxx[Len(a20xxxx)][4]
	a20xxxx[Len(a20xxxx)][7] := n2dxxxxx
	a20xxxx[Len(a20xxxx)][8] := dDataBase
	a20xxxx[Len(a20xxxx)][9] := 0
	a20xxxx[Len(a20xxxx)][10] := SE2->E2_TIPO
	a20xxxx[Len(a20xxxx)][11] := n6hxxxxx
	a20xxxx[Len(a20xxxx)][12] := -1		//valor total de pagamentos anteriores dentro do mes
Endif
Return(Aclone(a20xxxx))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³CALCRETIGVºAutor  ³Microsiga           ºFecha ³ 27/02/2012  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Calculo do valor da retencao sobr IGV - Peru               º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function C14xxxxxxx(a3xx,n72xxxx,n1kx)
Local n6mxxxxx	:= 0
Local n6nxxxxx	:= -1
Local n73xxxx	:= 0
Local nSxxx		:= 0
Local n1lx		:= 0
Local n1mx		:= 0
Local n1nx		:= 0
Local nMxx		:= 0
Local a1mxx		:= {}
Local a1jxxxxx	:= {}
Local c3xxxx	:= ""
Local c4hxxxxxx	:= ""
Local c21xx		:= ""
Local c6ixxxxx	:= ""

Default n72xxxx	:= 1
Default n1kx	:= Len(a3xx)

c6ixxxxx := GetMV("MV_NRETIGV",.T.,"")
SFF->(DbSetOrder(9))
SFF->(DbSeek(xFilial("SFF")+"IGR"))
For n1lx := n72xxxx To n1kx
	n6mxxxxx := 0
	n6nxxxxx := -1
	n73xxxx := 0
	n1nx := 0
	For n1mx := 1 To Len(a3xx[n1lx,1])
		If !Empty(a3xx[n1lx,1,n1mx,_R3VXXX])
			If a3xx[n1lx,1,n1mx,_R3VXXX,1,12] < 0
				/* verifica os pagamentos ja efetuados dentro do mes */
				If n6nxxxxx < 0
					n6nxxxxx := 0
					#IFDEF TOP
						c21xx := Alias()
						c3xxxx := "select EK_VLMOED1,EK_TIPO,F1_TIPODOC from " + RetSQLName("SEK") + " SEK," + RetSQLName("SF1") + " SF1"
						c3xxxx += " where EK_FILIAL = '" + xFilial("SEK") + "'"
						c3xxxx += " and EK_TIPODOC = 'TB'"
						c3xxxx += " and EK_CANCEL <> 'T'"
						c3xxxx += " and EK_FORNECE = '" + a3xx[n1lx,1,1,_F8LXXXX] + "'"
						c3xxxx += " and EK_LOJA = '" + a3xx[n1lx,1,1,_L23X] + "'"
						c3xxxx += " and EK_EMISSAO = '" + Dtos(dDatabase) + "'"
						c3xxxx += " and SEK.D_E_L_E_T_ = ''"
						c3xxxx += " and F1_FORNECE = EK_FORNECE"
						c3xxxx += " and F1_LOJA = EK_LOJA"
						c3xxxx += " and F1_DOC = EK_NUM"
						c3xxxx += " and F1_SERIE = EK_PREFIXO
						c3xxxx += " and F1_VALIMP1 <> 0
						c3xxxx += " and F1_VALIMP5 = 0
						c3xxxx += " and SF1.D_E_L_E_T_ = ''"
						c3xxxx := ChangeQuery(c3xxxx)
						c4hxxxxxx := GetNextAlias()
						DbUseArea(.T.,"TOPCONN",TcGenQry(,,c3xxxx),c4hxxxxxx,.F.,.T.)
						DbSelectArea(c4hxxxxxx)
						(c4hxxxxxx)->(DbGoTop())
						While !((c4hxxxxxx)->(Eof()))
							If !((c4hxxxxxx)->F1_TIPODOC $ c6ixxxxx)
								If (c4hxxxxxx)->EK_TIPO $ MV_CPNEG
									n6nxxxxx -= (c4hxxxxxx)->EK_VLMOED1
								Else
									n6nxxxxx += (c4hxxxxxx)->EK_VLMOED1
								Endif
							Endif
							(c4hxxxxxx)->(DbSkip())
						Enddo
						DbCloseArea()
						DbSelectArea(c21xx)
					#ELSE
						a1jxxxxx := SEK->(GetArea())
						SF1->(DbSetOrder(1))
						SEK->(DbSetOrder(2))
						SEK->(DbSeek(xFilial("SEK") + a3xx[n1lx,1,1,_F8LXXXX] + a3xx[n1lx,1,1,_L23X] + Substr(Dtos(dDatabase),1,6) + "01"),.T.)
						While SEK->EK_FILIAL == xFilial("SEK") .And. !(SEK->(Eof())) .And. SEK->EK_FORNECE == a3xx[n1lx,1,1,_F8LXXXX] .And. SEK->EK_LOJA == a3xx[n1lx,1,1,_L23X] .And. EK_EMISSAO <= dDataBase
							If SEK->EK_TIPODOC == "TB" .And. !(SEK->EK_CANCEL)
								If SF1->(DbSeek(xFilial("SF1") + SEK->EK_NUM + SEK->EK_PREFIXO + SEK->EK_FORNECE + SEK->EK_LOJA))
									If SF1->F1_VALIMP1 <> 0 .And. SF1->F1_VALIMP5 == 0 .And. !(SF1->F1_TIPODOC $ c6ixxxxx)
										If (c4hxxxxxx)->EK_TIPO $ MV_CPNEG
											n6nxxxxx -= SEK->EK_VLMOED1
										Else
											n6nxxxxx += SEK->EK_VLMOED1
										Endif
									Endif
								Endif
							Endif
							SEK->(DBSkip())
						Enddo
						SEK->(RestArea(a1jxxxxx))
					#ENDIF
				Endif
				a3xx[n1lx,1,n1mx,_R3VXXX,1,12] := n6nxxxxx
			Endif

			If a19xxxxxx[a3xx[n1lx,1,n1mx,_M2EXX]][2] <> 0
				nSxxx := xMoeda(a3xx[n1lx,1,n1mx,_P2JXX],a3xx[n1lx,1,n1mx,_M2EXX],1,,5,a19xxxxxx[a3xx[n1lx,1,n1mx,_M2EXX]][2])
			Else
				nSxxx := xMoeda(a3xx[n1lx,1,n1mx,_P2JXX],a3xx[n1lx,1,n1mx,_M2EXX],1,,5,a3xx[n1lx,1,n1mx,_T8TXXXX])
			EndIf

			If a3xx[n1lx,1,n1mx,_T24X] $ MV_CPNEG
				n1nx += nSxxx
				nSxxx := -nSxxx
			Endif
			a3xx[n1lx,1,n1mx,_R3VXXX,1,3] := nSxxx
			a3xx[n1lx,1,n1mx,_R3VXXX,1,7] := nSxxx
			n6mxxxxx += nSxxx
			nMxx := Ascan(a1mxx,{|docs| docs[1] == a3xx[n1lx,1,n1mx,_F8LXXXX] .And. docs[2] == a3xx[n1lx,1,n1mx,_F8LXXXX] .And. docs[3] == a3xx[n1lx,1,n1mx,_P8NXXXX] .And. docs[4] == a3xx[n1lx,1,n1mx,_NFX]})
			If nMxx == 0
				n73xxxx += a3xx[n1lx,1,n1mx,_R3VXXX,1,11]
				Aadd(a1mxx,{a3xx[n1lx,1,n1mx,_F8LXXXX],a3xx[n1lx,1,n1mx,_F8LXXXX],a3xx[n1lx,1,n1mx,_P8NXXXX],a3xx[n1lx,1,n1mx,_NFX]})
			Endif
		Endif
	Next
	For n1mx := 1 To Len(a3xx[n1lx,1])
		If !Empty(a3xx[n1lx,1,n1mx,_R3VXXX])

			lCalc:=.F.
			If (n6mxxxxx +n6nxxxxx >= SFF->FF_IMPORTE)  .or. ((a3xx[n1lx,1,n1mx,_R3VXXX,1,3] + a3xx[n1lx,1,n1mx,_R3VXXX,1,12] - n1nx)  >= SFF->FF_IMPORTE)
			      lCalc:=.T.
			ElseIf 	a3xx[n1lx,1,n1mx,_R3VXXX,1,11] > SFF->FF_IMPORTE
				lCalc:=.T.

			EndIf

			If !lCalc
				a3xx[n1lx,1,n1mx,_R3VXXX,1,3] := 0
				a3xx[n1lx,1,n1mx,_R3VXXX,1,4] := 0
				a3xx[n1lx,1,n1mx,_R3VXXX,1,6] := 0
				a3xx[n1lx,1,n1mx,_R3VXXX,1,7] := 0
				a3xx[n1lx,1,n1mx,_R3VXXX,1,9] := 0
			End
	  		a3xx[n1lx,1,n1mx,_R3VXXX,1,4] := Round(a3xx[n1lx,1,n1mx,_R3VXXX,1,3] * SFF->FF_ALIQ/100,MsDecimais(1))
			a3xx[n1lx,1,n1mx,_R3VXXX,1,6] := a3xx[n1lx,1,n1mx,_R3VXXX,1,4]
			a3xx[n1lx,1,n1mx,_R3VXXX,1,9] := SFF->FF_ALIQ

		Endif
	Next
Next
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³CHxxxxxxxxx  ºAutor  ³Marcos Berto        º Data ³14/04/10  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Configuração de calculo de IIBB - SFH - CCO                 º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CHxxxxxxxxx(cYxxxxxxxxx, cKxxx, c3sxxxxxxx,c65xxxx)
Local nI				:= 0
Local a2hxxxxxx	:= {}
Local c4ixxxxxx	:= ""
Local n74xxxx := 0

Default c3sxxxxxxx	:= ""
Default c65xxxx		:= xFilial("SA2")

nI := 1
If AliasInDic("CCO") .And. CCO->(FieldPos("CCO_AGRET")) > 0 .And. CCO->(FieldPos("CCO_TPRET")) > 0
	CCO->(DbSetOrder(1))
	CCO->(DbSeek(xFilial("CCO")))
	While CCO->(!Eof()) .And. CCO->CCO_FILIAL == xFilial("CCO")
			SFH->(DbSetOrder(1))
			SFH->(DbGoTop())
			n74xxxx := 0
			SFH->(DbSeek(xFilial()+cYxxxxxxxxx+cKxxx+"IBR"+CCO->CCO_CODPROV))

			While !(SFH->(Eof())) .and. n74xxxx == 0 .and. SFH->FH_FORNECE == cYxxxxxxxxx .and. SFH->FH_LOJA == cKxxx .and. SFH->FH_IMPOSTO == "IBR" .and. SFH->FH_ZONFIS == CCO->CCO_CODPROV
				IF (dDataBase >= SFH->FH_INIVIGE .And. dDataBase <= SFH->FH_FIMVIGE) .Or. Iif(!Empty(SFH->FH_INIVIGE),dDataBase>=SFH->FH_INIVIGE,.T.) .And. Iif(!Empty(SFH->FH_FIMVIGE),dDataBase<=SFH->FH_FIMVIGE,.T.)
			      	n74xxxx := SFH->(Recno())
	    	   	EndIf
		    	SFH->(DbSkip())
		   	EndDo
			SFH->(DbGoTo(n74xxxx))

			aAdd(a2hxxxxxx, Array(4))

			If n74xxxx > 0 .and. !Eof()
				a2hxxxxxx[nI][1] := SFH->FH_ZONFIS //Provincia
				a2hxxxxxx[nI][2] := CCO->CCO_AGRET //Agente de retenção
				a2hxxxxxx[nI][3] := CCO->CCO_TPRET //Tipo de retenção

				If SFH->(FieldPos("FH_TIPO")) > 0 .And. !Empty(SFH->FH_TIPO) .And. Iif(!Empty(SFH->FH_INIVIGE),dDataBase>=SFH->FH_INIVIGE,.T.) .And. Iif(!Empty(SFH->FH_FIMVIGE),dDataBase<=SFH->FH_FIMVIGE,.T.)
					c4ixxxxxx := SFH->FH_TIPO
				Else
					//Caso o tipo não seja informado na amarração, o fornecedor deve ser tratado como No Inscripto (N)
					c4ixxxxxx := "N"
				Endif

				a2hxxxxxx[nI][4] := c4ixxxxxx //Tipo
			Else
				a2hxxxxxx[nI][1] := CCO->CCO_CODPRO//Provincia
				a2hxxxxxx[nI][2] := CCO->CCO_AGRET //Agente de retenção
				a2hxxxxxx[nI][3] := CCO->CCO_TPRET //Tipo de retenção
				a2hxxxxxx[nI][4] := "N" //Caso não exista a amarração de exceções, o fornecedor deve ser tratado como No Inscripto (N)
			Endif
			nI++
		CCO->(DbSkip())
	EndDo
Endif

//Configuração padrão -> cadastro de Fornecedor - SA2
If Len(a2hxxxxxx) == 0
	dbSelectArea("SA2")
	SA2->(dbSetOrder(1))
	If !Empty(xFilial("SA2")) .And. lExxxx .And. xFilial("SF1") == xFilial("SA2")
		SA2->(DbSeek(c65xxxx+cYxxxxxxxxx+cKxxx))
	Else
		SA2->(DbSeek(xFilial("SA2")+cYxxxxxxxxx+cKxxx))
	Endif
	If SA2->(Found())
		aAdd(a2hxxxxxx,{c3sxxxxxxx, Iif(SA2->A2_RETIB == "S", "1", "2"), "1", SA2->A2_TIPO})
	Endif
Endif

Return a2hxxxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³C9xxxxxx     ºAutor  ³Marcos Berto        º Data ³26/04/10  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Verifica os títulos gerados dentro do periodo de controle   º±±
±±º          ³de CBU.                                                     º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function C9xxxxxx(a10xxx)
Local nI			:= 0
Local nX			:= 0
Local a1hxxxxx := {}
Local a1gxxxxx := {}
Local a5fxxxxx := {}
Local a5gxxxxx := {}
Local a4jxxxxxx := {}
Local a3txxxxxxx := {}
Local a4kxxxxxx := {}
Local n5gxxxx	:= GetMV("MV_MINCBU",.F.,0)
Local n32xxxxx	:= 0

Default a10xxx := {}

dbSelectArea("SA2")
a1gxxxxx := SA2->(GetArea())

dbSelectArea("SE2")
a1hxxxxx := SE2->(GetArea())

For nI := 1 to Len(a10xxx)
	SA2->(dbSetOrder(1))
	If lExxxx .And. !Empty(xFilial("SA2")) .And. xFilial("SF1") == xFilial("SA2") .And. (nQxxxxxx <> 3)
		SE2->(dbGoTo(a10xxx[nI][4][1]))
		SA2->(dbSeek(SE2->E2_MSFIL+a10xxx[nI][2]+a10xxx[nI][3]))
	Else
		SA2->(dbSeek(xFilial("SA2")+a10xxx[nI][2]+a10xxx[nI][3]))
	Endif
	If SA2->(Found())

		If Empty(SA2->A2_CBUINI) .And. Empty(SA2->A2_CBUFIM)
			aAdd(a4kxxxxxx, {a10xxx[nI][1], a10xxx[nI][2], a10xxx[nI][3], a10xxx[nI][4], .F. } )
		Else
			For nX := 1 to Len(a10xxx[nI][4])
				SE2->(dbGoTo(a10xxx[nI][4][nX]))

				If SE2->E2_TIPO $ MVPAGANT+"|"+MV_CPNEG
					dbSelectArea("SF2")
					a5gxxxxx := SF2->(GetArea())
					SF2->(dbSetOrder(1))
					If lExxxx
						SF2->(dbSeek(SE2->E2_MSFIL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA))
					Else
						SF2->(dbSeek(xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA))
					Endif
					If SF2->(Found())
						n32xxxxx := xMoeda(SF2->F2_VALMERC,SF2->F2_MOEDA,1,SE2->E2_EMISSAO,MsDecimais(1))
					Else
						n32xxxxx := xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,MsDecimais(1))
					Endif
				Else
					dbSelectArea("SF1")
				   	a5fxxxxx := SF1->(GetArea())
					SF1->(dbSetOrder(1))
					If lExxxx
						SF1->(dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA))
					Else
						SF1->(dbSeek(xFilial("SF1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA))
					Endif
					If SF1->(Found())
						n32xxxxx := xMoeda(SF1->F1_VALMERC,SF1->F1_MOEDA,1,SE2->E2_EMISSAO,MsDecimais(1))
					Else
						n32xxxxx := xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,MsDecimais(1))
					Endif
				Endif

				If (SE2->E2_EMISSAO >= SA2->A2_CBUINI .And.  SE2->E2_EMISSAO <= SA2->A2_CBUFIM) .And. n32xxxxx >= n5gxxxx
					aAdd(a4jxxxxxx, a10xxx[nI][4][nX])
				Else
					aAdd(a3txxxxxxx, a10xxx[nI][4][nX])
				Endif
			Next nX

			If Len(a4jxxxxxx) > 0
				aAdd(a4kxxxxxx, { a10xxx[nI][1], a10xxx[nI][2], a10xxx[nI][3], a4jxxxxxx, .T. } )
			Endif

			If Len(a3txxxxxxx) > 0
				aAdd(a4kxxxxxx, { a10xxx[nI][1], a10xxx[nI][2], a10xxx[nI][3], a3txxxxxxx, .F. } )
			Endif
		Endif
	Endif
Next nI

//Remonta o array a10xxx
If Len(a4kxxxxxx) > 0
	a10xxx := a4kxxxxxx
Endif

RestArea(a1gxxxxx)
RestArea(a1hxxxxx)
If Len(a5gxxxxx) > 0
	RestArea(a5gxxxxx)
Endif
If Len(a5fxxxxx) > 0
	RestArea(a5fxxxxx)
Endif

Return Nil

Static Function a15xxxxxxx(nPxx,c1txxxxxx,cAxx,n22xx)
Local lOxx		:= .T.
Local c48xxxxxx	:= ""
Local c3nxxxxx  := SuperGetMv("MV_CALCITF",.F.,"2")
Local l75xxxx	:= .T.

Default n22xx :=0
Default __l22xxxxxxx := ExistBlock("F085VLNAT")

c48xxxxxx	:= xFilial("SED")+c1txxxxxx

If nPxx	==	1 .and.	!Empty(c1txxxxxx)
    SED->(DbSetOrder(1))
	If SED->(DbSeek(c48xxxxxx))
		cAxx:= SED->ED_DESCRIC
 	   if cPaisLoc$"PER|DOM|COS"
   	      If n22xx==0
		     lOxx:= .T.
		    Else
	      If (cPaisLoc=="PER" .and. ALLTRIM(STR(n22xx))==SED->ED_CALCITF) .or. (cPaisLoc$"DOM|COS" .and. ALLTRIM(STR(n22xx))==If(F18xxxxxxx(c1txxxxxx),"1","2"))
		        lOxx:= .T.
		  Else
		        lOxx:= .F.
		  If n22xx==1
		           MsgAlert(STR0213)//"Os Titulos selecionados incidem ITF, selecione uma Natureza com incidencia de ITF.")
		  Else
		           MsgAlert(STR0214)//"Os Titulos selecionados não incidem ITF, selecione uma Natureza sem incidencia de ITF.")
		  Endif
		     Endif
		  Endif
	   Endif
	Else
      If !Empty(c1txxxxxx)
         MsgAlert(STR0208)//"A natureza selecionada nao existe."
      Endif
      lOxx	:=	.F.
   Endif
Endif
If lOxx .and. cPaisLoc$"PER|DOM|COS" .and. Empty(c1txxxxxx) .and. AllTrim(c3nxxxxx) == "1"
   MsgAlert(STR0218)//"O campo Natureza é obrigatório!"
   lOxx	:=	.F.
Endif

//294 - Natureza sintetica/Analitica
If lOxx .and. IIf(!__l22xxxxxxx,!FinVldNat( .F., c1txxxxxx ),.F.)
	lOxx := .F.
ElseIf __l22xxxxxxx //Faço a validação pelo ponto de entrada
	l75xxxx := ExecBlock("F085VLNAT",.F.,.F.,{c1txxxxxx})
	If ValType(l75xxxx) == "L"
		lOxx := l75xxxx
	EndIf
Endif

Return lOxx

Static Function lAxxxxxx(n,c15xxxx,cNxxxx,nJxxxx,n76xxxx)
Local l2uxxx:=.T.
Local l3uxxxxxxx := ExistBlock("F85ABCVLD")

Default n76xxxx := 0

If l10xxxxxx .and. nJxxxx==1
	nJxxxx++
Endif

If cPaisLoc$"PER|DOM"
   If Empty(cNxxxx) .and. nJxxxx<>4
      l2uxxx:=.F.
   Endif
	If !l3uxxxxxxx
	   If n==0
	   	If !Empty(cNxxxx) .and. cNxxxx $ (Left(GetMv("MV_CXFIN"),TamSX3("A6_COD")[1])+"/"+GetMv("MV_CARTEIR")) .or. IsCaixaLoja(cNxxxx)
	   		If nJxxxx=3 .and. c15xxxx="TF"
	            l2uxxx:=.F.
	              MsgAlert(STR0215+cNxxxx+STR0216)
	         Elseif nJxxxx=1 .or. nJxxxx=2
	            l2uxxx:=.F.
	            MsgAlert(STR0215+cNxxxx+STR0217)
	         Endif
	      Else
	        If !Empty(cNxxxx) .and.  nJxxxx=3 .and. c15xxxx="EF"
	           l2uxxx:=.F.
				  MsgAlert(STR0215+cNxxxx+" no recibe asientos del tipo EF.")
	        Endif
	      Endif
		Elseif n==1
	      If !Empty(cNxxxx) .and. cNxxxx $ (Left(GetMv("MV_CXFIN"),TamSX3("A6_COD")[1])+"/"+GetMv("MV_CARTEIR"))  .or. IsCaixaLoja(cNxxxx)
	         If nJxxxx=3 .and. c15xxxx="TF"
	            l2uxxx:=.F.
	            MsgAlert(STR0215+cNxxxx+STR0216)
	          Elseif nJxxxx=1 .or. nJxxxx=2
	            l2uxxx:=.F.
	            If(cNxxxx $ GetMv("MV_CARTEIR"),l2uxxx:=.F.,MsgAlert(STR0215+cNxxxx+STR0217))
	         Endif
	      Else
	        If !Empty(cNxxxx) .and. nJxxxx=3 .and. c15xxxx="EF"
	           l2uxxx:=.F.
				  MsgAlert(STR0215+cNxxxx+" no recibe asientos del tipo EF.")
	        Endif
	      Endif
	   Elseif n==2
	      If !Empty(cNxxxx) .and. cNxxxx $ (Left(GetMv("MV_CXFIN"),TamSX3("A6_COD")[1])+"/"+GetMv("MV_CARTEIR"))  .or. IsCaixaLoja(cNxxxx)
	         If nJxxxx=2 .and. c15xxxx="TF"
	            l2uxxx:=.F.
	            MsgAlert(STR0215+cNxxxx+STR0216)
	          Elseif nJxxxx=1
	            l2uxxx:=.F.
	            MsgAlert(STR0215+cNxxxx+STR0217)
	         Endif
	      Else
	        If !Empty(cNxxxx) .and. nJxxxx=3 .and. c15xxxx="EF"
	           l2uxxx:=.F.
				  MsgAlert(STR0215+cNxxxx+" no recibe asientos del tipo EF.")
	        Endif
	      Endif
	   Elseif n==3
	      If cNxxxx $ (Left(GetMv("MV_CXFIN"),TamSX3("A6_COD")[1])+"/"+GetMv("MV_CARTEIR"))  .or. IsCaixaLoja(cNxxxx)
	         l2uxxx:=.F.
	      Endif
	   Endif
	Else
		l2uxxx := ExecBlock("F85ABCVLD",.F.,.F.,{c15xxxx,cNxxxx,nJxxxx})
	EndIf
   If cPaisLoc$"DOM|COS" .and. n==0 .and. l2uxxx //passa aqui tb no informar do pa
		If !l3uxxxxxxx
	   	If n76xxxx >= n12xxxxx .and. nJxxxx=3 .and. c15xxxx="EF"
	   		Help(" ",1,"HELP",STR0229,STR0230,1,0)//"FA085A - LIMITE ITF","Pagamento disponivel apenas com Cheque ou Transferência Bancária."
	         l2uxxx:=.F.
	      Endif
		Else
			l2uxxx := ExecBlock("F85ABCVLD",.F.,.F.,{c15xxxx,cNxxxx,nJxxxx})
		EndIf
   Endif
Endif
Return(l2uxxx)

/*
*/
Function F16xxxxxxx(nSxxx,c1ox,l1x)
Local n2vxxx	:= 0
Local n6oxxxxx	:= 0
Local n4lxxxxxx	:= 0
Local c2wxxx	:= ""
Local a2yxxx	:= {}
Local n2zxxx := SED->ED_IRALIQ
Local l77xxxx:= .F.

Default c1ox	:= ""
Default nSxxx	:= 0
Default l1x		:= .F.

If (SED->(FieldPos("ED_IRALIQ")) > 0) .And. (SED->(FieldPos("ED_BASELIQ")) > 0) .And. (SED->(FieldPos("ED_VALMIN")) > 0)
	If l1x
		c2wxxx := c1ox
	Else
		c2wxxx := SE2->E2_NATUREZ
	Endif
	If !Empty(c2wxxx)
		If SED->(DbSeek(xFilial("SED") + c2wxxx))
			If SED->ED_IRALIQ <> 0
				If l1x
					n4lxxxxxx := Round(xMoeda(nSxxx,n1axxxxxx,1,dDataBase,5,),MsDecimais(1))
				Else
					If nSxxx == 0
						If lGxxxxx .and. SE2->E2_VLBXPAR > 0 .And.  SE2->E2_VLBXPAR <= SE2->E2_SALDO
							n4lxxxxxx := Round(xMoeda(SE2->E2_VLBXPAR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1))
						Else
							n4lxxxxxx := Round(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1))
						Endif
					Else
						n4lxxxxxx := Round(xMoeda(nSxxx,n1axxxxxx,1,dDataBase,5,),MsDecimais(1))
					Endif
				Endif

				IF ExistBlock("F085ABIRF")
				    n2zxxx := ExecBlock("F085ABIRF",.f.,.f.)
				    l77xxxx:= .T.  // Se existir o ponto de entrada não será verificado o Minimo para calculo do IR
				    	IF valtype (n2zxxx) <> "N"
				            n2zxxx := SED->ED_IRALIQ
						EndIF
				Else
						n2zxxx 	:= SED->ED_IRALIQ
						If n4lxxxxxx >= SED->ED_VALMIN
							l77xxxx:= .T.
						EndIf
				EndIf

				If l77xxxx .and. n2zxxx > 0 // Só será gerado registro de retenção se a aliquota for maior que zero.
					Aadd(a2yxxx,array(11))
					n2vxxx := Len(a2yxxx)
					If SED->ED_BASELIQ > 0
						n6oxxxxx := SED->ED_BASELIQ / 100
						n6oxxxxx := Min(1,n6oxxxxx)
						n4lxxxxxx := Round(n4lxxxxxx * n6oxxxxx,MsDecimais(1))
					Endif

					a2yxxx[n2vxxx,01] := If(l1x,"",SE2->E2_NUM)
					a2yxxx[n2vxxx,02] := If(l1x,"PA",SE2->E2_PREFIXO)
					a2yxxx[n2vxxx,03] := n4lxxxxxx		//FE_VALBASE
					a2yxxx[n2vxxx,04] := Round((n4lxxxxxx * n2zxxx / 100),MsDecimais(1))	//FE_VALIMP
					a2yxxx[n2vxxx,05] := n6oxxxxx * 100
					a2yxxx[n2vxxx,06] := a2yxxx[Len(a2yxxx)][4]
					a2yxxx[n2vxxx,07] := n4lxxxxxx
					a2yxxx[n2vxxx,08] := dDataBase
					a2yxxx[n2vxxx,09] := SED->ED_IRALIQ
					a2yxxx[n2vxxx,10] := If(l1x," ",SE2->E2_TIPO)
					a2yxxx[n2vxxx,11] := SED->ED_VALMIN
				Endif
			Endif
		Endif
	Endif
Endif
Return(Aclone(a2yxxx))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  F085AtuSFF  ºAutor  ³Ana Paula	         º Data ³  22/05/10   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Chamada do assinante de certificado                         º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ fIxxxxxxxxx  ºAutor  ³ José Lucas     º Data ³  01/12/10   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Validar a data de vencimento do cheque informado.          º±±
±±º          ³ Obs: Redefinir no cliente se é permitido cheque com vencto º±±
±±º          ³      futura.                                               º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fIxxxxxxxxx(d1rxxxxxx)
Local a10xx := GetArea()
Local lOxx      := .T.
Local l4mxxxxxx := ExistBlock("FA085DTV")

If l4mxxxxxx
   lOxx := ExecBlock("FA085DTV",.F.,.F.,{d1rxxxxxx})
Else
	If (d1rxxxxxx >= dDataBase)
   		lOxx := .T.
   	Else
   		MsgAlert(STR0228,STR0223)
   		lOxx := .F.
   	EndIf
EndIf
RestArea(a10xx)
Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  F17xxxxxxx  ºAutor  ³Paulo Leme         º Data ³  02/12/10   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Baixa de Abatimentos Localizações				          º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F17xxxxxxx(c22xxxxx)
Local a3gxxxxx  := {}
Local a1hxxxxx  := {}
Local c4nxxxxxx	:= ""
Local l6pxxxxx  := .F.
Local c2jxxxxxx := ""
Local c1px      := ""
Local c1qx      := ""
Local c1rx      := ""

a3gxxxxx 	:= GetArea()
a1hxxxxx 	:= SE2->(GetArea())
c4nxxxxxx 	:= SE2->E2_FILIAL+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM

#IFDEF TOP
	EndFilBrw("SE2",a1cxxxxxx)
#ENDIF

dbSelectArea("SE2")
SE2->(DbSetOrder(6))

If ( SE2->(MsSeek(c4nxxxxxx)))
  c4nxxxxxx := xFilial("SE2")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM

  While !SE2->(Eof()) .And. c4nxxxxxx == xFilial("SE2")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM

		If cPaisLoc $ "DOM|COS"
		    l6pxxxxx  := F1axxxxxxx(SE2->E2_NATUREZ, SE2->E2_TIPO)
  	    EndIf

  		If 	(SE2->E2_TIPO $ MVABATIM .Or. l6pxxxxx) .And. Empty(E2_BAIXA)
		    RecLock("SE2",.F.)
			Replace E2_SALDO    With 0
			Replace E2_BAIXA    With dDataBase
			Replace E2_MOVIMEN  With dDataBase
			Replace E2_ORDPAGO  With c22xxxxx
			SE2->(MsUnLock())
			//Atualiza SFE
			SEK->(DbSetOrder(1)) //EK_FILIAL+EK_ORDPAGO+EK_TIPODOC+EK_PREFIXO+EK_NUM+EK_PARCELA+EK_TIPO+EK_SEQ
			SEK->(DbSeek(xFilial("SEK")+AvKey(c22xxxxx,"EK_ORDPAGO")))
			Do while xFilial() == SEK->EK_FILIAL .And. AllTrim(c22xxxxx)==SEK->EK_ORDPAGO .AND. SEK->(!EOF())
				If ALLTRIM(SEK->EK_TIPODOC) $ "CP"
					c1px      := SEK->EK_BANCO
					c1qx      := SEK->EK_AGENCIA
					c1rx      := SEK->EK_CONTA
				EndIf
				SEK->(DbSkip())
			Enddo
			SFE->(dbSetOrder(4))
			If SFE->(dbSeek(xFilial("SFE")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_NUM+SE2->E2_PREFIXO))
				c2jxxxxxx := xFilial("SFE")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_NUM+SE2->E2_PREFIXO
				While !SFE->(Eof()) .And. c2jxxxxxx == xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE
					RecLock("SFE",.F.)
					If Empty(FE_ORDPAGO)
						FE_ORDPAGO  :=  c22xxxxx
					EndIf
					FE_BANCO    :=	c1px
					FE_AGENCIA  :=	c1qx
					FE_NUMCOM   := 	c1rx
					SFE->(MsUnLock())
					SFE->(dbSkip())
				Enddo
			EndIf
  		EndIf
   		SE2->(dbSkip())
  EndDo
Endif
RestArea(a1hxxxxx)
#IFDEF TOP
	Eval( b25xxxxxxx )
#ENDIF

RestArea(a3gxxxxx)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ AMxxxxxxxxx º Autor ³ Gustavo Henrique º Data ³  18/02/11  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDescricao ³ Faz a validacao de uma data com o periodo de vigencia      º±±
±±º          ³ de Ingressos Brutos                                        º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AMxxxxxxxxx( d23xx )

Local lOxx := .F.

Default d23xx := dDataBase

If d23xx >= SFH->FH_INIVIGE
	lOxx := .T.
EndIf

If lOxx .And. !Empty( SFH->FH_FIMVIGE )
	lOxx := ( d23xx <= SFH->FH_FIMVIGE )
EndIf

Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ F18xxxxxxx ³ Autor ³ Wagner Montenegro	³ Data ³ 11.05.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Verifica a Natureza possui configuração c/ Aliquota de ITF  ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Lógico       											               ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Rep. Dominicana                                 ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION F18xxxxxxx(c6qxxxxx)
Local a6rxxxxx 	:= GetArea()
Local n6sxxxxx		:= 0
Local l4oxxxxxx	:= .F.
FRM->(DbSetOrder(3))
If SED->ED_USO $ "24" .and. (FRM->(DbSeek(xFilial("FRM")+"ITF"+Space(TamSX3("FRM_SIGLA")[1]-3)+"1"+"2")) .OR. FRM->(DbSeek(xFilial("FRM")+"ITF"+Space(TamSX3("FRM_SIGLA")[1]-3)+"3"+"2"))) .or.;
 	SED->ED_USO $ "13" .and. (FRM->(DbSeek(xFilial("FRM")+"ITF"+Space(TamSX3("FRM_SIGLA")[1]-3)+"2"+"2")) .OR. FRM->(DbSeek(xFilial("FRM")+"ITF"+Space(TamSX3("FRM_SIGLA")[1]-3)+"3"+"2")))
 	While !FRM->(EOF()) .and. FRM->FRM_FILIAL==xFilial("FRM") .and. FRM->FRM_SIGLA==("ITF"+Space(TamSX3("FRM_SIGLA")[1]-3))
		If FRM->FRM_MSBLQL <> "1" .and. FRM->FRM_BLOQ <> "1" .and. FRM->FRM_SEQ <> "000" .and. (SED->ED_USO $ "24" .and. FRM->FRM_CARTEI $ "13" .or. SED->ED_USO $ "13" .and. FRM->FRM_CARTEI $ "23") .and. FRM->FRM_INIVIG <= dDataBase .and. FRM->FRM_FIMVIG >= dDataBase
	  		l4oxxxxxx:=.T.
	  		Exit
		Else
		   FRM->(DbSkip())
  		Endif
  	Enddo
   If l4oxxxxxx
      FRN->(DbSetOrder(2))
      If FRN->(DbSeek(xFilial("FRN")+SED->ED_CODIGO+FRM->FRM_COD+FRM->FRM_SEQ))
      	While !FRN->(EOF()) .and. FRN->FRN_FILIAL==xFilial("FRN") .AND. FRN->FRN_CODNAT==SED->ED_CODIGO .AND. FRN->FRN_IMPOST==FRM->FRM_COD .AND. FRN->FRN_SEQ==FRM->FRM_SEQ
      		If FRN->FRN_MSBLQL == "2"
      			If !Empty(FRN->FRN_CONCEP)
      				If CCR->(DbSeek(xFilial("CCR")+FRN->FRN_CONCEP))
      					If CCR->CCR_REDUC > 0
	      					n6sxxxxx := CCR->CCR_ALIQ - (CCR->CCR_ALIQ * (CCR->CCR_REDUC / 100))
      					Else
				      		n6sxxxxx := CCR->CCR_ALIQ / 100
				      	Endif
			      	Else
		      			n6sxxxxx := FRM->FRM_ALIQ / 100
		      		Endif
		      	Else
		      		n6sxxxxx := FRM->FRM_ALIQ / 100
		      	Endif
		      	lDomITF:=.T.
		      	Exit
		      Endif
		      FRN->(DbSkip())
		 	Enddo
		Endif
	Endif
Endif
RestArea(a6rxxxxx)
Return(If(n6sxxxxx>0,.T.,.F.))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ FIxxxxxxx ³ Autor ³ Wagner Montenegro	³ Data ³ 11.05.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Verifica se valor de pagto é > que Limite p/ pgto em especie³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Lógico       											               ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Rep. Dominicana                                 ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION FIxxxxxxx(a1sx)
Local lOxx := .T.
Local nX
Local n30xxx:=0
For nX := 1 to Len(a1sx)
	n30xxx+=DesTrans(a1sx[nX,7])
Next
If n30xxx >= n12xxxxx
//	Help(" ",1,"HELP","FA085A - LIMITE ITF","Pagamento disponivel apenas com Cheque ou Transferência Bancária.",1,0)
	lOxx:=.F.
Endif
Return(lOxx)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Função	 ³ fa085GetImpos³ Autor ³ José Lucas		³ Data ³ 15.05.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Retornar array com valor base, aliquota e imposto para as   ³±
±±³          ³ retenções de IVA, ISRL à partir dos valores gerados pela NF ³±
±±³          ³ de Compras.                                                 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ ExpC1 := Sigla da retenção definida na tabela SFB-Impostos  ³±
±±³          ³          Exemplo: "RV", "RIR"                               ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ ExpA1 {Valor Base,Aliquota,Valor do Imposto}				   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Venezuela                                       ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function f0xxxxxxxxxxx(c4pxxxxxx,cRxxxx)
LOCAL a6jxxxxx  := GetArea()
LOCAL a6txxxxx  := {0.00,0.00,0.00}
LOCAL c4qxxxxxx := ""
LOCAL c4rxxxxxx := ""
LOCAL n2ixxxxx  := 0.00
LOCAL n4sxxxxxx := 0.00

SFB->(dbSetOrder(1))
If SFB->(dbSeek(xFilial("SFB")+c4pxxxxxx))
	While SFB->(!Eof()) .and. SFB->FB_FILIAL == xFilial("SFB") .and. AllTrim(c4pxxxxxx) $ SFB->FB_CODIGO
		If cRxxxx == "SD1"
			c4qxxxxxx := "SD1->D1_BASIMP"+AllTrim(SFB->FB_CPOLVRO)
   			c4rxxxxxx := "SD1->D1_VALIMP"+AllTrim(SFB->FB_CPOLVRO)
   		Else
			c4qxxxxxx := "SD2->D2_BASIMP"+AllTrim(SFB->FB_CPOLVRO)
   			c4rxxxxxx := "SD2->D2_VALIMP"+AllTrim(SFB->FB_CPOLVRO)
   		EndIF
   		n2ixxxxx  := &(c4qxxxxxx)
        n4sxxxxxx := &(c4rxxxxxx)
        If n4sxxxxxx > 0
        	a6txxxxx[1] := n2ixxxxx
        	a6txxxxx[2] := SFB->FB_ALIQ
			a6txxxxx[3] := n4sxxxxxx
		EndIf
		SFB->(dbSkip())
	End
EndIf
RestArea(a6jxxxxx)
Return a6txxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Função	 ³ fa085GetConcept³ Autor ³ José Lucas		³ Data ³ 15.05.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Retornar o codigo do conceito de retenção de ISRL à partir  ³±
±±³          ³ do campo D1_CONCEPT do item da NF de Compras.               ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ ExpC1 := Numero da Nota Fiscal                              ³±
±±³          ³ ExpC2 := Serie da Nota Fiscal                               ³±
±±³          ³ ExpC3 := Código do Fornecedor                               ³±
±±³          ³ ExpC4 := Loja do Fornecedor                                 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ ExpC5 := Conceito                        				   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Venezuela                                       ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function f2xxxxxxxxxxxxx(c6uxxxxx,c2mxxx,c2mxxxxx,cKxxx)
LOCAL a6jxxxxx  := GetArea()
LOCAL c4txxxxxx := ""

SD1->(dbSetOrder(1))
If SD1->(dbSeek(xFilial("SD1")+c6uxxxxx+c2mxxx+c2mxxxxx+cKxxx))
	While SD1->(!Eof()) .and. SD1->D1_FILIAL == xFilial("SD1") .and.;
		  SD1->D1_DOC == c6uxxxxx .and. SD1->D1_SERIE == c2mxxx .and. SD1->D1_FORNECE == c2mxxxxx .and. SD1->D1_LOJA == cKxxx
		If !Empty(SD1->D1_CONCEPT)
			c4txxxxxx := SD1->D1_CONCEPT
		EndIf
		SD1->(dbSkip())
	End
EndIf
RestArea(a6jxxxxx)
Return c4txxxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ fNxxxxxxxxx º Autor ³ Paulo Leme       º Data ³  05/04/11  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDescricao ³ //Geração das Retenções de Impostos  - Republica Dominicanaº±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fNxxxxxxxxx(c6vxxxxx, c2wxxx, n13xxx, c2hxxxxx, nDxx, c78xxxx)


/* Geração das Retenções de Impostos - Republica Dominicana */
/* Function fa050CalcRet(cCarteira, cFatoGerador)           */
/* 1-Contas a Pagar ou 3-Ambos e Fato Gerador 2-Baixa       */
 fa050CalcRet("'1|3'", c6vxxxxx, c2wxxx, n13xxx, c2hxxxxx, nDxx, c78xxxx,.T.,c22xxxxx)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  F19xxxxxxx  ºAutor  ³Paulo Leme         º Data ³  05/04/11   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Pesquisa de Abatimentos Localizações				          º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F19xxxxxxx()
Local a3gxxxxx  := {}
Local a1hxxxxx  := {}
Local c4nxxxxxx	:= ""
Local c6wxxxxx	:= ""
Local n1jxxxx 	:= 0
Local l6pxxxxx  := .F.

a3gxxxxx 	:= GetArea()
a1hxxxxx 	:= SE2->(GetArea())
c4nxxxxxx 	:= SE2->E2_FILIAL+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM

#IFDEF TOP
	c6wxxxxx		:=	DbFilter()
	DbClearFilter()
#ENDIF

dbSelectArea("SE2")
SE2->(DbSetOrder(6))
lOxx := .F.
If ( SE2->(MsSeek(c4nxxxxxx)))
  While !SE2->(Eof()) .And. c4nxxxxxx == xFilial("SE2")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM
  	    If cPaisLoc $ "DOM|COS"
		    l6pxxxxx  := F1axxxxxxx(SE2->E2_NATUREZ, SE2->E2_TIPO)
  	    EndIf

  		If 	SE2->E2_TIPO $ MVABATIM .Or. l6pxxxxx
  			n1jxxxx += SE2->E2_VALOR
  		EndIf
		SE2->(dbSkip())
  		Loop
  EndDo
Endif

RestArea(a1hxxxxx)
#IFDEF TOP
	SET FILTER TO &c6wxxxxx
#ENDIF
RestArea(a1hxxxxx)
RestArea(a3gxxxxx)

Return n1jxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  F1axxxxxxx  ºAutor  ³Paulo Leme         º Data ³  05/04/11   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³  IDENTIFICA IMPOSTO - ITBIS - ISR - REP DOM                º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F1axxxxxxx(c2wxxx, c1vxx)
Local lOxx := .F.
FRN->( DbSetOrder(2) )
If 	FRN->( DbSeek(xFilial("FRN") + c2wxxx ) )
	FRM->( DbSetOrder(2) )
	If FRM->( dbSeek(xFilial("FRM") + FRN->FRN_IMPOST + FRN->FRN_SEQ ) )
	   If FRM->FRM_APLICA == "1"
	      lOxx := .T.
	   EndIf
	EndIf
EndIf
If cPaisLoc $ "DOM|COS" .And. !c1vxx $ "IT |ISR|IR"
   lOxx := .F.
EndIf
Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  F1bxxxxxxx  ºAutor  ³Paulo Leme         º Data ³  25/05/11   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Deleta Abatimentos Localizações				          º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F1bxxxxxxx(c4nxxxxxx)
Local a3gxxxxx  := {}
Local a1hxxxxx  := {}
Local c6wxxxxx	:= ""
Local n1jxxxx 	:= 0
Local l6pxxxxx  := .F.

a3gxxxxx 	:= GetArea()
a1hxxxxx 	:= SE2->(GetArea())

dbSelectArea("SE2")
#IFDEF TOP
	c6wxxxxx		:=	DbFilter()
	SET FILTER TO
	DbClearFilter()
#ENDIF

SE2->(DbSetOrder(6))

lOxx := .F.
If (SE2->(DbSeek(c4nxxxxxx)))
  While !SE2->(Eof()) .And. c4nxxxxxx == xFilial("SE2")+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM
  	    If cPaisLoc $ "DOM|COS"
		    l6pxxxxx  := F1axxxxxxx(SE2->E2_NATUREZ, SE2->E2_TIPO)
	  		If 	SE2->E2_TIPO $ MVABATIM .Or. l6pxxxxx
			   	RecLock("SE2")
				SE2->(DbDelete())
				MsUnlock()
  			EndIf
  		EndIf
		SE2->(dbSkip())
		Loop
  EndDo
Endif
RestArea(a1hxxxxx)

#IFDEF TOP
	SET FILTER TO &c6wxxxxx
#ENDIF

RestArea(a3gxxxxx)

Return lOxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  F1cxxxxxxx  ºAutor  ³Paulo Leme         º Data ³  25/05/11   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³  Identifica Fato Gerador da Retenção 1-Emissao ou 2-Baixa  º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F1cxxxxxxx(c2wxxx)
Local c5jxxxx := "1"

FRN->( DbSetOrder(2) )
If 	FRN->( DbSeek( xFilial("FRN") + c2wxxx ) )
	While 	!FRN->( Eof() ) .And. FRN->(xFilial("FRN") + FRN_CODNAT) 	== 	xFilial('FRN') 	+ c2wxxx
		If 	FRN->FRN_MSBLQL	<>	'1'
			FRM->( DbSetOrder(2) )
			FRM->( dbSeek(xFilial("FRM") + FRN->FRN_IMPOST + FRN->FRN_SEQ ) )
			While 	!FRM->( Eof() ) .And. FRM->(xFilial("FRM") + FRM->FRM_COD + FRM->FRM_SEQ) 	== 	xFilial('FRM') 	+ FRN->FRN_IMPOST + FRN->FRN_SEQ
				//1-Contas a Pagar ou 3-Ambos e Fato Gerador 2-Emissao.
			    If 	FRM->FRM_CARTEI	   	$ 	"1|3"
					c5jxxxx	:= FRM->FRM_FATGER
					Exit
				EndIf
				FRM->( DbSkip() )
			EndDo
		EndIf
		If 	c5jxxxx	<> " "
			Exit
		EndIf
		FRN->( DbSkip() )
	EndDo
EndIf
Return c5jxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  |FA85AtuSFEºAutor  ³Rodrigo Gimenes     º Data ³  29/07/11   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³  Quando for débito imediato, atualiza o campo com o número º±±
±±º          ³  da ordem de pago.                                         º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F1dxxxxxxx(c7xxxx,c22xxxxx)
Local a3gxxxxx  := {}

a3gxxxxx 	:= GetArea()

dbSelectArea("SFE")

SFE->(DbSetOrder(4))
If (SFE->(DbSeek(c7xxxx)))
  While !SFE->(Eof())
  		If Empty(SFE->FE_ORDPAGO )
			RecLock("SFE")
			SFE->FE_ORDPAGO := c22xxxxx
			MsUnlock()
		EndIf
	SFE->(dbSkip())
	Loop
  EndDo
Endif
RestArea(a3gxxxxx)
Return()

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³f3xxxxxxxxxxx Autor ³ Jose Lucas          ³ Data ³ 10.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define a Legenda para os títulos do Contas a Pagar na      ³±±
±±³          ³ Orden de Pago...                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ F0xxxxxx                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function f3xxxxxxxxxxx(cRxxxx, n1tx)

Local a6yxxxxx := { 	{"BR_VERDE"	  , STR0232 },;			//1. "Titulo em aberto"
						{"BR_AZUL"	  , STR0233 },;			//2. "Baixado parcialmente"
						{"BR_VERMELHO", STR0234	},;			//3. "Titulo Baixado"
						{"BR_PRETO"   , STR0235 },;			//4. "Titulo em Bordero"
						{"BR_BRANCO"  , STR0236 },;			//5. "Adiantamento com saldo"
						{"BR_CINZA"   ,	STR0237 }	} 		//6. "Titulo baixado parcialmente e em bordero"
Local u6zxxxxx := .T.

DEFAULT cRxxxx := "SE2"
DEFAULT n1tx   := 0

u6zxxxxx := {}

Aadd(u6zxxxxx, { 'Empty(E2_BAIXA) .and. E2_SALDO == E2_VALOR'	 , a6yxxxxx[1][1] } )
Aadd(u6zxxxxx, { 'E2_SALDO + E2_SDACRES > 0 .and. E2_SALDO <> E2_VALOR'		 , a6yxxxxx[2][1] } )
Aadd(u6zxxxxx, { '!Empty(E2_BAIXA) .and. E2_SALDO + E2_SDACRES == 0'			 , a6yxxxxx[3][1] } )
Aadd(u6zxxxxx, { '!Empty(E2_NUMBOR)'							 , a6yxxxxx[4][1] } )
Aadd(u6zxxxxx, { 'E2_TIPO == "'+MVPAGANT+'" .and. ROUND(E2_SALDO,2) > 0',"BR_BRANCO", a6yxxxxx[5][1] } )
Aadd(u6zxxxxx, { '!Empty(E2_NUMBOR) .and. E2_SALDO > 0 .and. E2_SALDO <> E2_VALOR'  , a6yxxxxx[6][1] } )

If !Empty(GetMv("MV_APRPAG")) .or. GetMv("MV_CTLIPAG")
	Aadd(a6yxxxxx, { "BR_AMARELO", OemToAnsi(STR0238)}) //Titulo aguardando liberacao
	Aadd(u6zxxxxx, { 'Empty(E2_BAIXA) .and. E2_SALDO == E2_VALOR .and. Empty(E2_DATALIB)', a6yxxxxx[Len(a6yxxxxx)][1] } )
EndIf

BrwLegenda(cCadastro, OemToAnsi(STR0240), a6yxxxxx)      //Estado de Contas à Pagar"

Return u6zxxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ fOxxxxxxxxx   ºAutor  ³ Jose Lucas     º Data ³  09/10/11  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Retornar o valor das retenções de IVA e IR separadamente   º±±
±±           ³ somente quando estas possuirem saldos.                     º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±³Sintaxe   ³ ExpN1 := fOxxxxxxxxx(ExpC,ExpA1,ExpA2)                     ³±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±³Parametros³ ExpC  := Tipo da retenção ("IV-" ou "IR-").			      ³±±
±±³          ³ ExpA1 := Valor total de retenções do titulo original.      ³±±
±±³          ³ ExpA2 := Array dos Titulos selecionados na Ordem de Pago.  ³±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±³Retorno   ³ ExpN1 := Valor da retenção.               			      ³±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ FINA100                                                    º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fOxxxxxxxxx(c70xxxxx,n4uxxxxxx,a3xx,aGxxxx)
Local a10xx     := GetArea()
Local n2sxxxxxx := 0.00
Local c79xxxx   := ""
Local a4vxxxxxx := TamSX3("E2_VALOR")
Local a4wxxxxxx := TamSX3("E2_SALDO")
Local a71xxxxx  := {}
Local a72xxxxx  := {}
Local a73xxxxx  := {}
Local a74xxxxx  := {}
Local a24xx     := {}
Local n1ux      := 0
Local nX        := 0
Local lOxx      := .T.

If ValType(n4uxxxxxx) == "C"
	n4uxxxxxx := StrTran(n4uxxxxxx,",","")
	n4uxxxxxx := Val(n4uxxxxxx)
EndIf

If n4uxxxxxx <= 0.00 .or. Len(a3xx) == 0
	lOxx := .F.
EndIf
If lOxx
	n1ux := Len(aGxxxx)
	If n1ux > 0
		For nX:= 1 To Len(a3xx[n1ux][1])
			If AllTrim(a3xx[n1ux][1][nX][_T24X]) $ "NDP|NF"
				AADD(a71xxxxx,a3xx[n1ux][1][nX][_P8NXXXX])
				AADD(a72xxxxx,a3xx[n1ux][1][nX][_NFX    ])
				AADD(a73xxxxx,a3xx[n1ux][1][nX][_P8OXXXX])
				AADD(a74xxxxx,a3xx[n1ux][1][nX][_F8LXXXX])
				AADD(a24xx   ,a3xx[n1ux][1][nX][_L23X])
			EndIf
		Next nX

		If Select("QRYSE2")> 0
			QRYSE2->(dbCloseArea())
		EndIf

		c79xxxx := "SELECT "
		c79xxxx += " E2_PREFIXO, "
		c79xxxx += " E2_NUM, "
		c79xxxx += " E2_PARCELA, "
		c79xxxx += " E2_TIPO, "
		c79xxxx += " E2_VALOR, "
		c79xxxx += " E2_SALDO "
		c79xxxx	+= " FROM "
		c79xxxx += RetSqlName("SE2") + " SE2 "
		c79xxxx += "WHERE "
		c79xxxx += " E2_FILIAL = '" + xFilial("SE2") + "' "
		c79xxxx += " AND E2_PREFIXO BETWEEN '"+a71xxxxx[1]+"' AND '"+a71xxxxx[Len(a71xxxxx)]+"' "
		c79xxxx	+= " AND E2_NUM BETWEEN '"+a72xxxxx[1]+"' AND '"+a72xxxxx[Len(a72xxxxx)]+"' "
		c79xxxx	+= " AND E2_PARCELA BETWEEN '"+a73xxxxx[1]+"' AND '"+a73xxxxx[Len(a73xxxxx)]+"' "
		c79xxxx	+= " AND E2_TIPO = '" + c70xxxxx + "' "
		c79xxxx	+= " AND E2_FORNECE BETWEEN '"+a74xxxxx[1]+"' AND '"+a74xxxxx[Len(a74xxxxx)]+"' "
		c79xxxx	+= " AND E2_LOJA BETWEEN '"+a24xx[1]+"' AND '"+a24xx[Len(a24xx)]+"' "
		c79xxxx	+= " AND E2_SALDO > 0.00 "
		c79xxxx	+= " AND D_E_L_E_T_ <> '*' "
		c79xxxx += "ORDER BY E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO "

		c79xxxx	:= ChangeQuery(c79xxxx)

		dbUseArea(.T., "TOPCONN", TCGenQry(,,c79xxxx), "QRYSE2", .T., .T.)

		TcSetField("QRYSE2","E2_VALOR" 	,"N",a4vxxxxxx[1],a4vxxxxxx[2])
		TcSetField("QRYSE2","E2_SALDO"  ,"N",a4wxxxxxx[1],a4wxxxxxx[2])

		QRYSE2->(dbGoTop())
		While QRYSE2->(!Eof())
    		n2sxxxxxx += QRYSE2->E2_SALDO
			QRYSE2->(dbSkip())
		End
		QRYSE2->(dbCloseArea())
	EndIf
EndIf

RestArea(a10xx)
Return n2sxxxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F0xxxxxx  ºAutor  ³Microsiga           º Data ³  01/06/12   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F1exxxxxxx()
Local nX := 0
Local nY := 0

dbSelectArea("SE2")
SE2->(dbSetOrder(1))

//Array a1gxxxxxx - Preenchido na função fa050CalcRet()
If Len(a1gxxxxxx) > 0
	For nX := 1 to Len(a1gxxxxxx)
		If SE2->(dbSeek(a1gxxxxxx[nX][1]+a1gxxxxxx[nX][2]+a1gxxxxxx[nX][3]+a1gxxxxxx[nX][4]+a1gxxxxxx[nX][5]+a1gxxxxxx[nX][6]+a1gxxxxxx[nX][7]))
			For nY := 1 to Len(a1gxxxxxx[nX][8])
				If a1gxxxxxx[nX][8][nY][3] == "1"
					RecLock("SE2",.F.)
					SE2->E2_VALOR    += a1gxxxxxx[nX][8][nY][2]
					SE2->E2_SALDO    += a1gxxxxxx[nX][8][nY][2]
					SE2->E2_VLCRUZ   += a1gxxxxxx[nX][8][nY][2]
					SE2->(MsUnlock())
				EndIf
			Next nY
		EndIf
	Next nX
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F085GeraVencºAutor  ³Ana Paula Nasci     Data ³  01/09/10   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Função para gerar a data de vencimento dos titulos de       º±±
±±º          ³retenção de IVA para o Paraguai, segundo tabela oficial que º±±
±±º          ³estabelece o dia de acordo com o ultimo digito do RUC       º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FRxxxxxxxxxx(c2hxxxxx,c1vx)
Local n7axxxx		:= Len(SM0->M0_CGC)
Local d1rxxxxxx		:= Ctod("//")
Local c7bxxxx		:= Subs(SM0->M0_CGC,n7axxxx,1)
Local c1wx			:= ""
Local c1yx			:= ""

DEFAULT c2hxxxxx	:= ""
DEFAULT c1vx		:= ""

If cPaisLoc == "PER"
	If FindFunction("FR0CHAVE")
		If !Empty(c1vx)
			/* procura por uma data especifica para o imposto */
			c1wx := FR0Chave("PE4",Substr(Dtos(dDataBase),1,6),c1vx,"01")
			If Empty(c1wx)
				/* se nao encontrar uma data especifica, procura por uma padrão ("uso geral") */
				c1wx := FR0Chave("PE4",Substr(Dtos(dDataBase),1,6),"","01")
			Endif
		Else
			/* se nao informado o imposto, procura por uma data de "uso geral" */
			c1wx := FR0Chave("PE4",Substr(Dtos(dDataBase),1,6),"","01")
		Endif
		d1rxxxxxx := Ctod(c1wx)
		If Empty(d1rxxxxxx)
			d1rxxxxxx := dDataBase
			/* se a data nao e valida, ou a tabela PE4 esta errada ou ela nao existe na FR0 */
			c1yx += AllTrim(STR0245)
			c1yx += ": " + Strzero(Month(dDataBase),2) + "/" + Strzero(Year(dDataBase),4) + "." + CRLF
			c1yx += AllTrim(STR0246) + "."
			MsgAlert(c1yx,STR0223)
		Endif
	Endif
ElseIf cPaisLoc == "PAR"
	If c2hxxxxx == "EXT" .And. c1vx=="R"
		d1rxxxxxx:= cTod("30/"+StrZero(Iif(Month(dDataBase)==12,01,Month(dDataBase)),2)+"/"+StrZero(Iif(Month(dDataBase)==12,Year(dDataBase)+1,Year(dDataBase)),4))
	Else
		Do Case
		Case c7bxxxx == "0"
			d1rxxxxxx:= cTod("07/"+StrZero(Iif(Month(dDataBase)==12,01,Month(dDataBase)+1),2)+"/"+StrZero(Iif(Month(dDataBase)==12,Year(dDataBase)+1,Year(dDataBase)),4))
		Case c7bxxxx == "1"
			d1rxxxxxx:= cTod("09/"+StrZero(Iif(Month(dDataBase)==12,01,Month(dDataBase)+1),2)+"/"+StrZero(Iif(Month(dDataBase)==12,Year(dDataBase)+1,Year(dDataBase)),4))
		Case c7bxxxx == "2"
			d1rxxxxxx:= cTod("11/"+StrZero(Iif(Month(dDataBase)==12,01,Month(dDataBase)+1),2)+"/"+StrZero(Iif(Month(dDataBase)==12,Year(dDataBase)+1,Year(dDataBase)),4))
		Case c7bxxxx == "3"
			d1rxxxxxx:= cTod("13/"+StrZero(Iif(Month(dDataBase)==12,01,Month(dDataBase)+1),2)+"/"+StrZero(Iif(Month(dDataBase)==12,Year(dDataBase)+1,Year(dDataBase)),4))
		Case c7bxxxx == "4"
			d1rxxxxxx:= cTod("15/"+StrZero(Iif(Month(dDataBase)==12,01,Month(dDataBase)+1),2)+"/"+StrZero(Iif(Month(dDataBase)==12,Year(dDataBase)+1,Year(dDataBase)),4))
		Case c7bxxxx == "5"
			d1rxxxxxx:= cTod("17/"+StrZero(Iif(Month(dDataBase)==12,01,Month(dDataBase)+1),2)+"/"+StrZero(Iif(Month(dDataBase)==12,Year(dDataBase)+1,Year(dDataBase)),4))
		Case c7bxxxx == "6"
			d1rxxxxxx:= cTod("19/"+StrZero(Iif(Month(dDataBase)==12,01,Month(dDataBase)+1),2)+"/"+StrZero(Iif(Month(dDataBase)==12,Year(dDataBase)+1,Year(dDataBase)),4))
		Case c7bxxxx == "7"
			d1rxxxxxx:= cTod("21/"+StrZero(Iif(Month(dDataBase)==12,01,Month(dDataBase)+1),2)+"/"+StrZero(Iif(Month(dDataBase)==12,Year(dDataBase)+1,Year(dDataBase)),4))
		Case c7bxxxx == "8"
			d1rxxxxxx:= cTod("23/"+StrZero(Iif(Month(dDataBase)==12,01,Month(dDataBase)+1),2)+"/"+StrZero(Iif(Month(dDataBase)==12,Year(dDataBase)+1,Year(dDataBase)),4))
		Case c7bxxxx == "9"
			d1rxxxxxx:= cTod("25/"+StrZero(Iif(Month(dDataBase)==12,01,Month(dDataBase)+1),2)+"/"+StrZero(Iif(Month(dDataBase)==12,Year(dDataBase)+1,Year(dDataBase)),4))
		End
	EndIf
Endif
Return(d1rxxxxxx)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F085TITIMPºAutor  ³Microsiga           ºFecha ³ 27/02/2012  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Gera titulos no contas a pagar referentes aos impostos e   º±±
±±º          ³ retencoes.                                                 º±±
±±º          ³ Os titulos gerados tem o mesmo numero da ordem de pago,    º±±
±±º          ³ com as parcelas em sequencia crescente (1,2,3...)          º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F1fxxxxxxx(a3xx,c22xxxxx)
Local a72xxxxx	:= {}
Local c78xxxx	:= ""
Local c75xxxxx	:= ""
Local c1oxxxxx	:= ""
Local n1lx		:= 0
Local n1mx		:= 0
Local n7cxxxx	:= 0
Local n7dxxxx	:= 0
Local l76xxxxx  := ExistBlock("F085GER")

Default a3xx	:= {{}}
/* Verifica os impostos e retencoes praticados
Estrutura do array de titulos: {valor,data de vencimento,moeda,tipo,historico} */
If cPaisLoc == "PER"
	For	n1lx := 1 To Len(a3xx[1])
		/* cria um titulo por tipo de retencao */
		If !Empty(a3xx[1,n1lx,_R3VXXX])		//IGV
			For n1mx := 1 To Len(a3xx[1,n1lx,_R3VXXX])
				n7cxxxx += a3xx[1,n1lx,_R3VXXX,n1mx,4]
			Next
		Endif
		If !Empty(a3xx[1,n1lx,_R2LXX])		//IR
			For n1mx := 1 To Len(a3xx[1,n1lx,_R2LXX])
				n7dxxxx += a3xx[1,n1lx,_R2LXX,n1mx,4]
			Next
		Endif
	Next
	If n7cxxxx > 0
		Aadd(a72xxxxx,{n7cxxxx,FRxxxxxxxxxx("","IG-"),1,"IG-",STR0196})
	Endif
	If n7dxxxx > 0
		Aadd(a72xxxxx,{n7dxxxx,FRxxxxxxxxxx("","IR-"),1,"IR-",STR0203})
	Endif
Endif
/* Grava os titulos referentes a impostos e retencoes */
If !Empty(a72xxxxx)
	c75xxxxx := PadR("00",TamSX3("A2_LOJA")[1],"0")
	c1oxxxxx := PadR("0",TamSX3("E2_PARCELA")[1],"")
	/* Verifica se o fornecedor padrao para impostos existe e em caso negativo, o insere no cadastro */
	c78xxxx := GetMV("MV_UNIAO",.T.,"FISCO")
	c78xxxx := Padr(c78xxxx,TamSX3("A2_COD")[1])
	If !SA2->(DbSeek(xFilial("SA2") + c78xxxx))
		Reclock("SA2",.T.)
		Replace A2_FILIAL	With xFilial("SA2")
		Replace A2_COD		With c78xxxx
		Replace A2_NOME		With OemToAnsi(STR0219)  // "UNIAO"
		Replace A2_NREDUZ	With OemToAnsi(STR0219)  // "UNIAO"
		Replace A2_LOJA		With c75xxxxx
		Replace A2_MUN		With "."
		Replace A2_EST		With "."
		Replace A2_BAIRRO	With "."
		Replace A2_END		With "."
		Replace A2_TIPO		With "J"
		SA2->(MsUnLock())
		SA2->(DbCommit())
	Endif
	/* insere os titulos */
	For n1mx := 1 To Len(a72xxxxx)
		c1oxxxxx := Soma1(c1oxxxxx)
		RecLock("SE2",.T.)
		SE2->E2_FILIAL 	:= xFilial("SE2")
		SE2->E2_NUM		:= c22xxxxx
	 	SE2->E2_PARCELA := c1oxxxxx
		SE2->E2_EMISSAO	:= dDataBase
		SE2->E2_VENCTO 	:= a72xxxxx[n1mx,2]
		SE2->E2_VENCORI	:= a72xxxxx[n1mx,2]
		SE2->E2_VENCREA	:= DataValida(a72xxxxx[n1mx,2])
		SE2->E2_VALOR	:= a72xxxxx[n1mx,1]
		SE2->E2_SALDO	:= a72xxxxx[n1mx,1]
		SE2->E2_NATUREZ	:= SA2->A2_NATUREZ
		SE2->E2_TIPO	:= a72xxxxx[n1mx,4]
		SE2->E2_NOMFOR  := SA2->A2_NREDUZ
		SE2->E2_PREFIXO	:= "  "			//o prefixo sempre e deixado em branco, para facilitar na exclusao da OP (ver fina086)
		SE2->E2_FORNECE := SA2->A2_COD
		SE2->E2_LOJA	:= SA2->A2_LOJA
		SE2->E2_EMIS1	:= dDataBase
		SE2->E2_VLCRUZ 	:= a72xxxxx[n1mx,1]
		SE2->E2_MOEDA	:= a72xxxxx[n1mx,3]
		SE2->E2_HIST	:= a72xxxxx[n1mx,5]
		SE2->E2_ORIGEM	:= "F0xxxxxx"
		SE2->(MsUnLock())
		SE2->(DbCommit())
		IF l76xxxxx
	       ExecBlock("F085GER",.f.,.f.)
	   Endif
	Next
Endif
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F0xxxxxx  ºAutor  ³Microsiga           º Data ³  10/16/11   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F1gxxxxxxx(c31xxx,d32xxx,c2mxxxxx,cKxxx)
Local d77xxxxx	:=	""
Local d78xxxxx	:= 	""
Local c2jxxxxxx :=  ""
Local c1gx 		:=  ""
Local l33xxx	:= .F.
Local lValid	:= .F.
Local n1vxxxx 	:= 0
Local n1wxxxx	:= 0
Local n24xxx	:= 0
Local n34xxx	:= 0
Local a15x		:= Array(5)
Local a22xxx 	:= {}

#IFDEF TOP
	Local c3xxxx	:=	""
	Local cRxxxx	:=	""
#ENDIF

DEFAULT c31xxx		:= 0
DEFAULT d32xxx 		:= dDataBase
DEFAULT c2mxxxxx	:= ""
DEFAULT cKxxx    	:= ""

If c31xxx == "1" //Acumulo anual
	d77xxxxx := Ctod("01/01/"+Str(Year(d32xxx),4))
	d78xxxxx := Ctod("31/12/"+Str(Year(d32xxx),4))
ElseIf c31xxx == "2" //Acumulo mensal
	d77xxxxx := FirstDay(d32xxx)
	d78xxxxx := LastDay(d32xxx)
Else
	d77xxxxx := d32xxx
	d78xxxxx := d32xxx
Endif

#IFDEF TOP

   		//Somar acumulado
		c3xxxx	:=	" SELECT D1_TOTAL, F1_DOC, F1_SERIE, F1_MOEDA, E2_OK, E2_SALDO, "
		If SF1->(FieldPos("F1_ORDPAGO")) > 0
			c3xxxx	+=	" F1_ORDPAGO, "
		EndIf
		c3xxxx 	+=  " SF1.R_E_C_N_O_ F1_RECNO"
		c3xxxx 	+=  " FROM "+RetSqlName("SD1")+" SD1, "+RetSqlName("SF1")+" SF1, "+RetSqlName("SE2")+" SE2 "
		c3xxxx	+=	" WHERE "
		c3xxxx	+=	" D1_FILIAL = '"+xFilial("SD1")+"' AND "
		c3xxxx	+=	" D1_FORNECE 	= '"+c2mxxxxx+ "' AND "
		c3xxxx	+=	" D1_LOJA	 	= '"+cKxxx+ "' AND "
		c3xxxx	+=	" F1_SERIE 		= D1_SERIE AND "
		c3xxxx	+=	" F1_DOC 		= D1_DOC AND "
		c3xxxx	+=	" F1_ESPECIE 	= D1_ESPECIE AND "
		c3xxxx	+=	" F1_LOJA 		= D1_LOJA AND "
		c3xxxx	+=	" F1_FORNECE	= D1_FORNECE AND "
		//Ajuste para a diferença de compartilhamento
		If !Empty(xFilial("SE2")) .And. !Empty(xFilial("SF1"))
			c3xxxx	+=	" F1_FILIAL	= E2_FILIAL AND "
		EndIf
		c3xxxx	+=	" F1_SERIE 		= E2_PREFIXO AND "
		c3xxxx	+=	" F1_DOC 		= E2_NUM AND "
		c3xxxx	+=	" F1_ESPECIE 	= E2_TIPO AND "
		c3xxxx	+=	" F1_LOJA 		= E2_LOJA AND "
		c3xxxx	+=	" F1_FORNECE	= E2_FORNECE AND "

		c3xxxx	+=	" D1_TIPO IN ('C','N') AND "

		c3xxxx	+=	" F1_EMISSAO BETWEEN '"+Dtos(d77xxxxx)+"' AND '"+Dtos(d78xxxxx)+"' AND "

		c3xxxx	+=	" SE2.D_E_L_E_T_ = '' AND "
		c3xxxx	+=	" SF1.D_E_L_E_T_ = '' AND "
		c3xxxx	+=	" SD1.D_E_L_E_T_ = '' "

		c3xxxx 	:= 	ChangeQuery(c3xxxx)
		cRxxxx	:=	GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,c3xxxx),cRxxxx,.F.,.T.)
		While !Eof()

		    n24xxx += xMoeda(D1_TOTAL,F1_MOEDA,1,dDataBase)

			If FieldPos("F1_ORDPAGO") > 0
				If !Empty(F1_ORDPAGO)
					c1gx := F1_DOC+F1_SERIE

					//Valida se não foi retenção parcial
					SFE->(dbSetOrder(4))
					If SFE->(dbSeek(xFilial("SFE")+c2mxxxxx+cKxxx+c1gx+"I"))
				  	   	c2jxxxxxx := xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE
						While !SFE->(Eof()) .And. c2jxxxxxx == SFE->FE_FILIAL+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE
							If SFE->FE_TIPO =="I" .and. SFE->FE_RETENC > 0
								n1vxxxx := SFE->FE_VALIMP
								n1wxxxx += SFE->FE_RETENC
							EndIf
							SFE->(dbSkip())
						EndDo

						If n1vxxxx == n1wxxxx
				   			n34xxx += xMoeda(D1_TOTAL,F1_MOEDA,1,dDataBase)
				   			l33xxx := .F. //Não zero o numero da OP nos casos de baixas totais
				  		Else
				  			l33xxx := .T. //Zero o numero da OP nos casos de baixas parciais
				  			lValid := .T. //Recalcula os impostos para o saldo nas baixas parciais
				  		EndIf

				  		n1vxxxx := 0
						n1wxxxx := 0
					Else
						n34xxx += xMoeda(D1_TOTAL,F1_MOEDA,1,dDataBase)
					EndIf
				Else
					lValid := .T.
				EndIf
			EndIf
			//a22xxx - Dados adicionais do cálculo de cumulatividade
			//1 = Selecionado na OP - .T. ou .F.
			//2 = Retido em alguma OP - campo F1_ORDPAGO
			//3 = Recno da nota (SF1) - para gravação do nº da OP para retenção acumulada
			aAdd(a22xxx,{Iif(E2_OK == cUxxxxxx,.T.,.F.),If(l33xxx,"",F1_ORDPAGO),F1_RECNO,"SF1"})
			l33xxx := .F.
			(cRxxxx)->(DbSkip())
		EndDo

		(cRxxxx)->(DbCloseArea())

		c3xxxx	:=	" SELECT D2_TOTAL, F2_MOEDA, F2_DOC, F2_SERIE, E2_OK, "
		If SF2->(FieldPos("F2_ORDPAGO")) > 0
			c3xxxx	+=	" F2_ORDPAGO, "
		EndIf
		c3xxxx 	+=  " SF2.R_E_C_N_O_ F2_RECNO"
		c3xxxx 	+=  " FROM "+RetSqlName("SD2")+" SD2, "+RetSqlName("SF2")+" SF2, "+RetSqlName("SE2")+" SE2 "
		c3xxxx	+=	" WHERE "
		c3xxxx	+=	" D2_FILIAL = '"+xFilial("SD2")+"' AND "
		c3xxxx	+=	" D2_CLIENTE 	= '"+c2mxxxxx+ "' AND "
		c3xxxx	+=	" D2_LOJA	 	= '"+cKxxx+ "' AND "
		c3xxxx	+=	" F2_SERIE 		= D2_SERIE AND "
		c3xxxx	+=	" F2_DOC 		= D2_DOC AND "
		c3xxxx	+=	" F2_ESPECIE 	= D2_ESPECIE AND "
		c3xxxx	+=	" F2_LOJA 		= D2_LOJA AND "
		c3xxxx	+=	" F2_CLIENTE	= D2_CLIENTE AND "
		//Ajuste da diferença de compartilhamento
		If !Empty(xFilial("SE2")) .And. !Empty(xFilial("SF2"))
			c3xxxx	+=	" F2_FILIAL	= E2_FILIAL AND "
		EndIf
		c3xxxx	+=	" F2_SERIE 		= E2_PREFIXO AND "
		c3xxxx	+=	" F2_DOC 		= E2_NUM AND "
		c3xxxx	+=	" F2_ESPECIE 	= E2_TIPO AND "
		c3xxxx	+=	" F2_LOJA 		= E2_LOJA AND "
		c3xxxx	+=	" F2_CLIENTE	= E2_FORNECE AND "

		c3xxxx	+=	" D2_TIPO IN ('D','N') AND "

		c3xxxx	+=	" F2_EMISSAO BETWEEN '"+Dtos(d77xxxxx)+"' AND '"+Dtos(d78xxxxx)+"' AND "

		c3xxxx	+=	" SE2.D_E_L_E_T_ = '' AND "
		c3xxxx	+=	" SF2.D_E_L_E_T_ = '' AND "
		c3xxxx	+=	" SD2.D_E_L_E_T_ = '' "

		c3xxxx 	:= 	ChangeQuery(c3xxxx)
		cRxxxx	:=	GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,c3xxxx),cRxxxx,.F.,.T.)
		While !Eof()

		    n24xxx -= xMoeda(D2_TOTAL,F2_MOEDA,1,dDataBase)

			If FieldPos("F2_ORDPAGO") > 0
				If !Empty(F2_ORDPAGO)
					c1gx := F2_DOC+F2_SERIE
					//Valida se não foi retenção parcial
					SFE->(dbSetOrder(4))
					If SFE->(dbSeek(xFilial("SFE")+c2mxxxxx+cKxxx+c1gx+"I"))
				  	   	c2jxxxxxx := xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE
						While !SFE->(Eof()) .And. c2jxxxxxx == SFE->FE_FILIAL+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE
							If SFE->FE_TIPO =="I" .and. SFE->FE_RETENC < 0
								n1vxxxx := SFE->FE_VALIMP
								n1wxxxx += SFE->FE_RETENC
							EndIf
							SFE->(dbSkip())
						EndDo

						If n1vxxxx == n1wxxxx
				   			n34xxx -= xMoeda(D2_TOTAL,F2_MOEDA,1,dDataBase)
				   			l33xxx := .F. //Não zero o numero da OP nos casos de baixas totais
				  		Else
				  			l33xxx := .T. //Zero o numero da OP nos casos de baixas parciais
				  			lValid := .T. //Recalcula os impostos para o saldo nas baixas parciais
				  		EndIf

				  		n1vxxxx := 0
						n1wxxxx := 0
					Else
						n34xxx -= xMoeda(D2_TOTAL,F2_MOEDA,1,dDataBase)
					EndIf
				Else
					lValid := .T.
				EndIf
			EndIf

			//a22xxx - Dados adicionais do cálculo de cumulatividade
			//1 = Selecionado na OP - .T. ou .F.
			//2 = Retido em alguma OP - campo F1_ORDPAGO
			//3 = Recno da nota (SF1) - para gravação do nº da OP para retenção acumulada
			aAdd(a22xxx,{Iif(E2_OK == cUxxxxxx,.T.,.F.),Iif(l33xxx,"",F2_ORDPAGO),F2_RECNO,"SF2"})
			(cRxxxx)->(DbSkip())
		EndDo

		a15x[1] := n24xxx
		a15x[2] := n34xxx
		a15x[3] := a22xxx
		a15x[4] := lValid

		(cRxxxx)->(DbCloseArea())

#ENDIF

Return a15x

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F0xxxxxx  ºAutor  ³Microsiga           º Data ³  10/16/11   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ IVA acumulado de outros documentos					     º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F1hxxxxxxx(c2mxxxxx,cKxxx)

Local a1gxxxxx := SA2->(GetArea())
Local a1hxxxxx := SE2->(GetArea())
Local a5fxxxxx := SF1->(GetArea())
Local a79xxxxx := SD1->(GetArea())
Local a5gxxxxx := SF2->(GetArea())
Local a7axxxxx := SD2->(GetArea())

Local aHxx 		:= {}
Local a2oxxxxx 	:= {}
Local a1mxx		:= {}

Local c7bxxxxx		:= ""
Local c7cxxxxx		:= ""
Local c7dxxxxx		:= ""
Local c35xxx		:= ""
Local c2mxxx		:= ""
Local c1gx			:= ""
Local c1zx			:= ""
Local c20x			:= ""
Local c2jxxxxxx		:= ""
Local nX 			:= 0
Local nY        	:= 0
Local nVxxx 		:= 0
Local nWxxxx	 	:= 1
Local n7exxxxx 		:= 1
Local n13xxx		:= 0
Local n2sxxxxxxx	:= 0

DEFAULT c2mxxxxx := ""
DEFAULT cKxxx	 := ""

If Len(a1fxxxxxx) > 0

	If a1fxxxxxx[1] <> Nil
		a2oxxxxx := a1fxxxxxx[1]
	EndIf

	If a1fxxxxxx[2] <> Nil
		a1mxx := a1fxxxxxx[2]
	EndIf

EndIf

If c2mxxxxx <> Nil .And. cKxxx <> Nil
	dbSelectArea("SA2")
	SA2->(dbSetOrder(1))
	If SA2->(dbSeek(xFilial("SA2")+c2mxxxxx+cKxxx))
		n7exxxxx := SA2->A2_PORIVA/100
	EndIf
EndIf

If Len(a1mxx) > 0 .And. Len(a2oxxxxx) > 0

	nVxxx := a2oxxxxx[1]/100

	For nX := 1 to Len(a1mxx)

		If a1mxx[nX][3] //Calcula IVA para o documento

			c7bxxxxx := a1mxx[nX][2]
			dbSelectArea(c7bxxxxx)

			(c7bxxxxx)->(dbGoTo(a1mxx[nX][1]))

			If c7bxxxxx == "SF1"
				c7cxxxxx := "SD1"
				nWxxxx 	 := 1
				c7dxxxxx := "F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA"
				c35xxx	 := "D1_TOTAL"
				c2mxxx	 := "F1_SERIE"
				c1gx	 := "F1_DOC"
				c1zx	 := "D1_CF"
				c20x 	 := "F1_FORNECE+F1_LOJA+F1_DOC+F1_SERIE"
				cForn	 := "D1_FORNECE"
				cLojaForn:= "D1_LOJA"
				cDocSD  := "D1_DOC"
				cSerieSD:= "D1_SERIE"
			Else
				c7cxxxxx := "SD2"
				nWxxxx 	 := -1
				c7dxxxxx := "F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA"
				c35xxx	 := "D2_TOTAL"
				c2mxxx	 := "F2_SERIE"
				c1gx	 := "F2_DOC"
				c1zx	 := "D2_CF"
				c20x 	 := "F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE"
				cForn	 := "D2_CLIENTE"
				cLojaForn:= "D2_LOJA
				cDocSD  := "D2_DOC"
				cSerieSD:= "D2_SERIE"
			EndIf

			dbSelectArea(c7cxxxxx)
			If c7cxxxxx == "SD1"
				(c7cxxxxx)->(dbSetOrder(1))
			Else
				(c7cxxxxx)->(dbSetOrder(3))
			EndIf

		   (c7cxxxxx)->(DbSeek(xFilial(c7cxxxxx)+(c7bxxxxx)->&(c7dxxxxx)))
			While !(c7cxxxxx)->(Eof()) .And. (c7cxxxxx)->&(cDocSD)+ (c7cxxxxx)->&(cSerieSD)+(c7cxxxxx)->&(cForn)+(c7cxxxxx)->&(cLojaForn) ==(c7bxxxxx)->&(c7dxxxxx)
				If SFF->(dbSeek(xFilial()+"SLI"+(c7cxxxxx)->&(c1zx)))
					n13xxx += (c7cxxxxx)->&(c35xxx)
				Endif
				(c7cxxxxx)->(dbSkip())
			EndDo

			AAdd(aHxx,Array(10))
			aHxx[Len(aHxx)][1]  := (c7bxxxxx)->&(c1gx)        			//FE_NFISCAL
			aHxx[Len(aHxx)][2]  := (c7bxxxxx)->&(c2mxxx)       			//FE_SERIE
			aHxx[Len(aHxx)][3]  := (n13xxx*nWxxxx)						//FE_VALBASE
			aHxx[Len(aHxx)][4]  := (n13xxx*nVxxx)*nWxxxx				//FE_VALIMP
			aHxx[Len(aHxx)][5]  := n7exxxxx*100    						//FE_PORCRET
			aHxx[Len(aHxx)][6]  := (aHxx[Len(aHxx)][4] * n7exxxxx)  	//FE_RETENC
			aHxx[Len(aHxx)][9]  := (c7cxxxxx)->&(c1zx) 					//Gravar CFOP da operação
			aHxx[Len(aHxx)][10] := nVxxx					            //Aliquota do imposto

	        //Levanta quanto ja foi retido
			SFE->(dbSetOrder(4))
			If SFE->(dbSeek(xFilial("SFE")+(c7bxxxxx)->&(c20x)+"I"))
		  	   	c2jxxxxxx := xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE
				While !SFE->(Eof()) .And. c2jxxxxxx == SFE->FE_FILIAL+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE
					If SFE->FE_TIPO =="I" .and. ((SFE->FE_RETENC < 0 .and. c7bxxxxx == "SF2") .or. (SFE->FE_RETENC > 0 .and. c7bxxxxx == "SF1"))
						n2sxxxxxxx += SFE->FE_RETENC
					EndIf
					SFE->(dbSkip())
				EndDo

				//Abate da retencao que foi calculada.
				aHxx[Len(aHxx)][6] -= n2sxxxxxxx
				n2sxxxxxxx := 0
			EndIf

	        n13xxx := 0
	        (c7cxxxxx)->(dbCloseArea())
	        (c7bxxxxx)->(dbCloseArea())

		EndIf

	Next nX

EndIf

a1fxxxxxx[3] := aHxx

SA2->(RestArea(a1gxxxxx))
SE2->(RestArea(a1hxxxxx))
SD1->(RestArea(a79xxxxx))
SF1->(RestArea(a5fxxxxx))
SD2->(RestArea(a7axxxxx))
SF2->(RestArea(a5gxxxxx))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F0xxxxxx  ºAutor  ³Microsiga           º Data ³  10/25/11   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F1ixxxxxxx(n31xxxx,n2cxxxx,a3rxxxx)

Local nX 	:= 0
Local nA 	:= 0
Local nMxxx := 0
Local n25xx := 0

DEFAULT n31xxxx	  := 0
DEFAULT n2cxxxx	  := 0
DEFAULT a3rxxxx   := {}

//Proporcionalização
If n31xxxx < n2cxxxx
	nMxxx := n31xxxx/n2cxxxx
Else
	nMxxx := 1
EndIf

If nMxxx < 1
	//Proporcionaliza o valor de IVA das notas pendentes
	For nX := 1 to Len(a1fxxxxxx[3])
		a1fxxxxxx[3][nX][6] := Round(a1fxxxxxx[3][nX][6] * nMxxx,MsDecimais(1))
	 	n25xx += a1fxxxxxx[3][nX][6]
	Next nX

	//Proporcionaliza o valor do IVA das notas selecionadas na OP
	If Len(a3rxxxx) > 0
		For nA	:=	1	To	Len(a3rxxxx[1])
			For nX	:=	1	To	Len(a3rxxxx[1][nA][_R3PXXX])
				a3rxxxx[1][nA][_R3PXXX][nX][6] := Round(a3rxxxx[1][nA][_R3PXXX][nX][6] * nMxxx,MsDecimais(1))
				n25xx += a3rxxxx[1][nA][_R3PXXX][nX][6]
			Next nX
		Next nA
	EndIf

	//Ajusta os centavos no último título
	If n25xx > n31xxxx .and. !(SE2->E2_TIPO $ MVPAGANT + "/" + MV_CPNEG)
		If Len(a3rxxxx) > 0
			If Len(a3rxxxx[1][Len(a3rxxxx[1])][_R3PXXX]) > 0
				a3rxxxx[1][Len(a3rxxxx[1])][_R3PXXX][Len(a3rxxxx[1][Len(a3rxxxx[1])][_R3PXXX])][6] -= (n25xx - n31xxxx)
			EndIf
		EndIf
	ElseIf (n31xxxx - n25xx) == 0.01
		If Len(a3rxxxx) > 0
			If Len(a3rxxxx[1][Len(a3rxxxx[1])][_R3PXXX]) > 0
				a3rxxxx[1][Len(a3rxxxx[1])][_R3PXXX][Len(a3rxxxx[1][Len(a3rxxxx[1])][_R3PXXX])][6] += 0.01
			EndIf
		EndIf
	EndIf

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³PJxxxxxxx ºAutor  ³Jandir Deodato      ºFecha ³ 04/09/12    º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Caso a integração com o Totvs Obras e Projetos esteja      º±±
±±º              ligada chama a tela de rateio do projeto.                º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PJxxxxxxx()
Local a10xx
Local b3vxxxxxxx	:= {||PmsDlgFI(3,SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA)}//integração pms
a10xx:=GetArea()
M->E2_NUM 		:= SE2->E2_NUM
M->E2_PREFIXO := SE2->E2_PREFIXO
M->E2_FORNECE := SE2->E2_FORNECE
M->E2_LOJA		:=SE2->E2_LOJA
M->E2_ORIGEM	:=SE2->E2_ORIGEM
M->E2_VALOR	:=SE2->E2_VALOR
M->E2_MOEDA	:=SE2->E2_MOEDA
M->E2_TXMOEDA	:=SE2->E2_TXMOEDA
Eval(b3vxxxxxxx)
PmsWriteFI(1,"SE2")
RestArea(a10xx)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³CalcRetCmr ºAutor  ³Marivaldo		     ºFecha ³ 25/03/13    º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Calcular e Gerar Retencoes sobre Caja Medica               º±±
±±º                           											  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³C1jxxxxxxx ºAutor  ³Marivaldo		     ºFecha ³ 25/03/13    º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Calcular e Gerar Retencoes sobre Caja Medica               º±±
±±º                           											  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function C1jxxxxxxx(cAxxxxx,nWxxxx,nYxxxx)

Local n2lxxxx
Local n2vxxxxxxx
Local n32xxxxx
Local n2fxxxxxx
Local n4mxxxx,cQxxx
Local nX,nY,n18xxx   := 1
Local a7exxxx	:=	{}
Local a3wxxxxxxx	:=	{}
Local l4nxxxx := .T.
Local nI:=1
Local n2qxxxxxx:=0
Local a2rxxxx := {}
Local l5kxxxxx:=.F.
Local n7fxxxxx:=0
Local n1wxxxx	:= 0
DEFAULT nWxxxx	:=	1

//As retencoes sao calculadas com a taxa do día e nao com a taxa variavel....
//Bruno.
	If ExistBlock("F0851IMP")
		l4nxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"GN"})
	EndIf

DbSelectArea("SFH")
DbSetOrder(1)
If Dbseek(xFilial("SFH")+SE2->E2_FORNECE+SE2->E2_LOJA+"CMR")
  	l5kxxxxx:=.T.
	n7fxxxxx:= SFH->FH_ALIQ
EndIf

//+----------------------------------------------------------------+
//° Obter o Valor do Imposto e Base baseando se no rateio do valor °
//° do titulo pelo total da Nota Fiscal.                           °
//+----------------------------------------------------------------+
If l5kxxxxx .and. (SE2->E2_TIPO $ MV_CPNEG).and. AMxxxxxxxxx()
   		DbSelectArea("SF2")
   		DbSetOrder(1)
		If lExxxx
			dbSeek(SE2->E2_MSFIL+(SE2->E2_NUM)+(SE2->E2_PREFIXO)+(SE2->E2_FORNECE)+SE2->E2_LOJA)
		Else
			dbSeek(xFilial("SF2")+(SE2->E2_NUM)+(SE2->E2_PREFIXO)+(SE2->E2_FORNECE)+SE2->E2_LOJA)
		EndIf
	While Alltrim(SF2->F2_ESPECIE)<>Alltrim(SE2->E2_TIPO).And.!Eof()
		SF2->(DbSkip())
		Loop
	Enddo

	If Alltrim(SF2->F2_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
		Iif(lExxxx, SF2->F2_MSFIL,xFilial("SF2"))+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
		F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA

		n18xxx      := Max(SF2->F2_MOEDA,1)

		If cPaisLoc<>"ARG"
			n2lxxxx := 1
		else
			n2lxxxx := ( SF2->F2_VALMERC - SF2->F2_DESCONT ) / SF2->F2_VALBRUT
		Endif

		n2vxxxxxxx	:= ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) / Round(xMoeda(SF2->F2_VALBRUT,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) )
		n32xxxxx 	:= ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) * n2lxxxx )
		If SF2->F2_FRETE > 0
			MV_FRETLOC := GetNewPar("MV_FRETLOC","IVA162GAN06")
			cQxxx   := Alltrim(Subs( MV_FRETLOC, At("N",MV_FRETLOC)+1))
			n4mxxxx := ASCAN(a7exxxx,{|x| x[1]==cQxxx.And. x[3]==''})
			If n4mxxxx<>0
				a7exxxx[n4mxxxx][2]:=a7exxxx[n4mxxxx][2]+(Round(xMoeda(SF2->F2_FRETE,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx)
			Else
				Aadd(a7exxxx,{cQxxx,Round(xMoeda(SF2->F2_FRETE,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx,''})
			Endif
		EndIf
		If SF2->F2_DESPESA >  0
			MV_GASTLOC  := GetNewPar("MV_GASTLOC","IVA112GAN06")
			cQxxx   := Alltrim(Subs( MV_GASTLOC, At("N",MV_GASTLOC)+1))
			n4mxxxx := ASCAN(a7exxxx,{|x| x[1]==cQxxx.And. x[3]==''})
			If n4mxxxx<>0
				a7exxxx[n4mxxxx][2]:=a7exxxx[n4mxxxx][2]+Round(xMoeda(SF2->F2_DESPESA,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx
			Else
				Aadd(a7exxxx,{cQxxx,Round(xMoeda(SF2->F2_DESPESA,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx,''})
			Endif
		EndIf

		SD2->(DbSetOrder(3))
			If lExxxx
				SD2->(DbSeek(SF2->F2_MSFIL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
			Else
				SD2->(DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
			EndIf
		If SD2->(Found())
		    Do while Iif(lExxxx, SD2->D2_MSFIL,xFilial("SD2"))==SD2->D2_FILIAL.And.SF2->F2_DOC==SD2->D2_DOC.AND.;
				SF2->F2_SERIE==SD2->D2_SERIE.AND.SF2->F2_CLIENTE==SD2->D2_CLIENTE;
				.AND.SF2->F2_LOJA==SD2->D2_LOJA.And.!SD2->(EOF())

				IF AllTrim(SD2->D2_ESPECIE)<>AllTrim(SE2->E2_TIPO)
					SD2->(DbSkip())
					Loop
				Endif
					a2rxxxx := TesImpInf(SD2->D2_TES)
					SFF->(DbSetOrder(6))

					 // Imposto +CFO
					If SFF->(Dbseek(xfilial("SFF")+"CMR"+Pad(SD2->D2_CF,len(SFF->FF_CFO)) )) .and. Round(xMoeda(( SF2->F2_VALMERC - SF2->F2_DESCONT ),SF2->F2_MOEDA,1,,,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) > SFF->FF_FXDE

			 			nVxxx:= SFF-> FF_ALIQ

			 			If n7fxxxxx>0
			 				nVxxx:=n7fxxxxx
			 			EndIf

			 				n4mxxxx:=ASCAN(a7exxxx,{|x| x[1]==Pad(SF2->F2_CFO,len(SFF->FF_CFOC)) })
							If n4mxxxx<>0
								n13xxx:=(Round(xMoeda((SD2->D2_TOTAL-SD2->D2_VALDESC+n2qxxxxxx),SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx)
								n1wxxxx:=n13xxx *  nVxxx
								a7exxxx[n4mxxxx][2]:=a7exxxx[n4mxxxx][2]+n13xxx
								a7exxxx[n4mxxxx][3]:=a7exxxx[n4mxxxx][3]+n1wxxxx
							Else
								n13xxx:=Round(xMoeda((SD2->D2_TOTAL-SD2->D2_DESC+n2qxxxxxx),SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx
								n1wxxxx:=n13xxx *(nVxxx/100)

								Aadd(a7exxxx,{Pad(SD1->D1_CF,len(SFF->FF_CFO)),"CMR",n13xxx,n1wxxxx,SFF->FF_ALIQ,SF2->F2_SERIE,SF2->F2_DOC,SF2->F2_CLIENTE,SF2->F2_LOJA,,})

						Endif

						// cfo , impostp, base, valor ret
						If (SFF->FF_IMPORTE <  SD2->D2_TOTAL*(SFF->FF_ALIQ   / 100))
							AAdd(a3wxxxxxxx,array(10))
							a3wxxxxxxx[Len(a7exxxx)][1] := a7exxxx[1][1] //CFO
							a3wxxxxxxx[Len(a7exxxx)][2] := a7exxxx[1][2] //IMPOSTO
 							a3wxxxxxxx[Len(a7exxxx)][3] := Round(xMoeda(n13xxx,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALBASE
							a3wxxxxxxx[Len(a7exxxx)][4] := Round(xMoeda(n1wxxxx,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALIMP
							a3wxxxxxxx[Len(a7exxxx)][5] := a7exxxx[1][5]
							a3wxxxxxxx[Len(a7exxxx)][6] := a7exxxx[1][6]
							a3wxxxxxxx[Len(a7exxxx)][7] := a7exxxx[1][7]
							a3wxxxxxxx[Len(a7exxxx)][8] := a7exxxx[1][8]
							a3wxxxxxxx[Len(a7exxxx)][9] := a7exxxx[1][9]
							a3wxxxxxxx[Len(a7exxxx)][10] := 100
						Else
							AAdd(a3wxxxxxxx, {,0,0,0,0,0,0,0,0,0,0})
						Endif
					EndIf
				SD2->(DbSkip())
			Enddo
		Endif
	Endif
Else
	AAdd(a3wxxxxxxx, {,0,0,0,0,0,0,0,0,0,0})
EndIf

If Empty(a3wxxxxxxx)
	AAdd(a3wxxxxxxx, {,0,0,0,0,0,0,0,0,0,0})
Endif

Return a3wxxxxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³C1kxxxxxxx ºAutor  ³Marivaldo		     ºFecha ³ 25/03/13    º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Calcular e Gerar Retencoes sobre CPR	                      º±±
±±º                           											  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function C1kxxxxxxx(cAxxxxx,nWxxxx,nYxxxx)

Local n2lxxxx
Local n2vxxxxxxx
Local n32xxxxx
Local n2fxxxxxx
Local n4mxxxx,cQxxx
Local nX,nY,n18xxx   := 1
Local a7fxxxx	:=	{}
Local a3yxxxxxxx	:=	{}
Local l4nxxxx := .T.
Local nI:=1
Local n2qxxxxxx:=0
Local a2rxxxx := {}
Local l5kxxxxx:=.F.
Local n7fxxxxx:=0
Local n1wxxxx	:= 0
DEFAULT nWxxxx	:=	1

//As retencoes sao calculadas com a taxa do día e nao com a taxa variavel....
//Bruno.
	If ExistBlock("F0851IMP")
		l4nxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"GN"})
	EndIf

DbSelectArea("SFH")
DbSetOrder(1)
If Dbseek(xFilial("SFH")+SE2->E2_FORNECE+SE2->E2_LOJA+"CPR")
  	l5kxxxxx:=.T.
	n7fxxxxx:= SFH->FH_ALIQ
EndIf

//+----------------------------------------------------------------+
//° Obter o Valor do Imposto e Base baseando se no rateio do valor °
//° do titulo pelo total da Nota Fiscal.                           °
//+----------------------------------------------------------------+
If l5kxxxxx .and.  !(SE2->E2_TIPO $ MV_CPNEG) .and. AMxxxxxxxxx()
	dbSelectArea("SF1")
	dbSetOrder(1)
		If lExxxx
			dbSeek(SE2->E2_MSFIL+(SE2->E2_NUM)+(SE2->E2_PREFIXO)+(SE2->E2_FORNECE)+SE2->E2_LOJA)
		Else
			dbSeek(xFilial("SF1")+(SE2->E2_NUM)+(SE2->E2_PREFIXO)+(SE2->E2_FORNECE)+SE2->E2_LOJA)
		EndIf
	While Alltrim(SF1->F1_ESPECIE)<>Alltrim(SE2->E2_TIPO).And.!Eof()
		SF1->(DbSkip())
		Loop
	Enddo

	If Alltrim(SF1->F1_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
		Iif(lExxxx, SF1->F1_MSFIL,xFilial("SF1"))+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
		F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA

		n18xxx      := Max(SF1->F1_MOEDA,1)

		If cPaisLoc<>"ARG"
			n2lxxxx := 1
		else
			n2lxxxx := ( SF1->F1_VALMERC - SF1->F1_DESCONT ) / SF1->F1_VALBRUT
		Endif

		n2vxxxxxxx	:= ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) / Round(xMoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) )
		n32xxxxx 	:= ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) * n2lxxxx )
		If SF1->F1_FRETE > 0
			MV_FRETLOC := GetNewPar("MV_FRETLOC","IVA162GAN06")
			cQxxx   := Alltrim(Subs( MV_FRETLOC, At("N",MV_FRETLOC)+1))
			n4mxxxx := ASCAN(a7fxxxx,{|x| x[1]==cQxxx.And. x[3]==''})
			If n4mxxxx<>0
				a7fxxxx[n4mxxxx][2]:=a7fxxxx[n4mxxxx][2]+(Round(xMoeda(SF1->F1_FRETE,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx)
			Else
				Aadd(a7fxxxx,{cQxxx,Round(xMoeda(SF1->F1_FRETE,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx,''})
			Endif
		EndIf
		If SF1->F1_DESPESA >  0
			MV_GASTLOC  := GetNewPar("MV_GASTLOC","IVA112GAN06")
			cQxxx   := Alltrim(Subs( MV_GASTLOC, At("N",MV_GASTLOC)+1))
			n4mxxxx := ASCAN(a7fxxxx,{|x| x[1]==cQxxx.And. x[3]==''})
			If n4mxxxx<>0
				a7fxxxx[n4mxxxx][2]:=a7fxxxx[n4mxxxx][2]+Round(xMoeda(SF1->F1_DESPESA,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx
			Else
				Aadd(a7fxxxx,{cQxxx,Round(xMoeda(SF1->F1_DESPESA,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx,''})
			Endif
		EndIf

		SD1->(DbSetOrder(1))
			If lExxxx
				SD1->(DbSeek(SF1->F1_MSFIL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
			Else
				SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
			EndIf
		If SD1->(Found())
		    Do while Iif(lExxxx, SD1->D1_MSFIL,xFilial("SD1"))==SD1->D1_FILIAL.And.SF1->F1_DOC==SD1->D1_DOC.AND.;
				SF1->F1_SERIE==SD1->D1_SERIE.AND.SF1->F1_FORNECE==SD1->D1_FORNECE;
				.AND.SF1->F1_LOJA==SD1->D1_LOJA.And.!SD1->(EOF())

				IF AllTrim(SD1->D1_ESPECIE)<>AllTrim(SE2->E2_TIPO)
					SD1->(DbSkip())
					Loop
				Endif
					a2rxxxx := TesImpInf(SD1->D1_TES)
					SFF->(DbSetOrder(5))

					 // Imposto +CFO
					If SFF->(Dbseek(xfilial("SFF")+"CPR"+Pad(SD1->D1_CF,len(SFF->FF_CFO)) )) .and. Round(xMoeda(( SF1->F1_VALMERC - SF1->F1_DESCONT ),SF1->F1_MOEDA,1,,,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) > SFF->FF_FXDE

			 			nVxxx:= SFF-> FF_ALIQ

			 			If n7fxxxxx>0
			 				nVxxx:=n7fxxxxx
			 			EndIf
			 		 	n4mxxxx:=ASCAN(a7fxxxx,{|x| x[1]==Pad(SF1->F1_CFO,len(SFF->FF_CFO_C)) })
						If n4mxxxx <>0
							n13xxx:=(Round(xMoeda((SD1->D1_TOTAL-SD1->D1_VALDESC+n2qxxxxxx),SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx)
							n1wxxxx:=n13xxx *  nVxxx
							Aadd(a7fxxxx,{Pad(SD1->D1_CF,len(SFF->FF_CFO)),"CPR",n13xxx,n1wxxxx,SFF->FF_ALIQ,SF1->F1_SERIE,SF1->F1_DOC,SF1->F1_FORNECE,SF1->F1_LOJA,,})
							a7fxxxx[n4mxxxx][2]:=a7fxxxx[n4mxxxx][2]+n13xxx
							a7fxxxx[n4mxxxx][3]:=a7fxxxx[n4mxxxx][3]+n1wxxxx
						Else
							n13xxx:=Round(xMoeda((SD1->D1_TOTAL-SD1->D1_VALDESC+n2qxxxxxx),SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx
							n1wxxxx:=Round(n13xxx *(nVxxx/100),4)
							Aadd(a7fxxxx,{Pad(SD1->D1_CF,len(SFF->FF_CFO)),"CPR",n13xxx,n1wxxxx,nVxxx,SF1->F1_SERIE,SF1->F1_DOC,SF1->F1_FORNECE,SF1->F1_LOJA,,})

						EndIf

						// cfo , impostp, base, valor ret
						If (SFF->FF_IMPORTE <  SD1->D1_TOTAL*(SFF->FF_ALIQ   / 100))
					   		AAdd(a3yxxxxxxx,array(10))
							a3yxxxxxxx[Len(a3yxxxxxxx)][1] := a7fxxxx[1][1] //CFO
							a3yxxxxxxx[Len(a3yxxxxxxx)][2] := a7fxxxx[1][2] //IMPOSTO
 							a3yxxxxxxx[Len(a3yxxxxxxx)][3] := Round(xMoeda(n13xxx,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALBASE
							a3yxxxxxxx[Len(a3yxxxxxxx)][4] := Round(xMoeda(n1wxxxx,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),4)*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALIMP
							a3yxxxxxxx[Len(a3yxxxxxxx)][5] := a7fxxxx[1][5]
							a3yxxxxxxx[Len(a3yxxxxxxx)][6] := a7fxxxx[1][6]
							a3yxxxxxxx[Len(a3yxxxxxxx)][7] := a7fxxxx[1][7]
							a3yxxxxxxx[Len(a3yxxxxxxx)][8] := a7fxxxx[1][8]
							a3yxxxxxxx[Len(a3yxxxxxxx)][9] := a7fxxxx[1][9]
							a3yxxxxxxx[Len(a3yxxxxxxx)][10] := 100
						Else
							AAdd(a3yxxxxxxx, {,0,0,0,0,0,0,0,0,0,0})
						Endif
					EndIf
				SD1->(DbSkip())
			Enddo
		Endif
	Endif
Else

AAdd(a3yxxxxxxx, {,0,0,0,0,0,0,0,0,0,0})

Return a3yxxxxxxx

EndIf

If Empty(a3yxxxxxxx)
	AAdd(a3yxxxxxxx, {,0,0,0,0,0,0,0,0,0,0})
EndIf

Return a3yxxxxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³C1lxxxxxxx ºAutor  ³Marivaldo		     ºFecha ³ 25/03/13    º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Calcular e Gerar Retencoes sobre CPR			              º±±
±±º                           											  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function C1lxxxxxxx(cAxxxxx,nWxxxx,nYxxxx)

Local n2lxxxx
Local n2vxxxxxxx
Local n32xxxxx
Local n2fxxxxxx
Local n4mxxxx,cQxxx
Local nX,nY,n18xxx   := 1
Local a7fxxxx	:=	{}
Local a3yxxxxxxx	:=	{}
Local l4nxxxx := .T.
Local nI:=1
Local n2qxxxxxx:=0
Local a2rxxxx := {}
Local l5kxxxxx:=.F.
Local n7fxxxxx:=0
Local n1wxxxx	:= 0
DEFAULT nWxxxx	:=	1

//As retencoes sao calculadas com a taxa do día e nao com a taxa variavel....
//Bruno.
	If ExistBlock("F0851IMP")
		l4nxxxx:=ExecBlock("F0851IMP",.F.,.F.,{"GN"})
	EndIf

DbSelectArea("SFH")
DbSetOrder(1)
If Dbseek(xFilial("SFH")+SE2->E2_FORNECE+SE2->E2_LOJA+"CPR")
  	l5kxxxxx:=.T.
	n7fxxxxx:= SFH->FH_ALIQ
EndIf

//+----------------------------------------------------------------+
//° Obter o Valor do Imposto e Base baseando se no rateio do valor °
//° do titulo pelo total da Nota Fiscal.                           °
//+----------------------------------------------------------------+
If l5kxxxxx .and. (SE2->E2_TIPO $ MV_CPNEG).and. AMxxxxxxxxx()
   		DbSelectArea("SF2")
   		DbSetOrder(1)
		If lExxxx
			dbSeek(SE2->E2_MSFIL+(SE2->E2_NUM)+(SE2->E2_PREFIXO)+(SE2->E2_FORNECE)+SE2->E2_LOJA)
		Else
			dbSeek(xFilial("SF2")+(SE2->E2_NUM)+(SE2->E2_PREFIXO)+(SE2->E2_FORNECE)+SE2->E2_LOJA)
		EndIf
	While Alltrim(SF2->F2_ESPECIE)<>Alltrim(SE2->E2_TIPO).And.!Eof()
		SF2->(DbSkip())
		Loop
	Enddo

	If Alltrim(SF2->F2_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
		Iif(lExxxx, SF2->F2_MSFIL,xFilial("SF2"))+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
		F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA

		n18xxx      := Max(SF2->F2_MOEDA,1)

		If cPaisLoc<>"ARG"
			n2lxxxx := 1
		else
			n2lxxxx := ( SF2->F2_VALMERC - SF2->F2_DESCONT ) / SF2->F2_VALBRUT
		Endif

		n2vxxxxxxx	:= ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) / Round(xMoeda(SF2->F2_VALBRUT,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) )
		n32xxxxx 	:= ( Round(xMoeda(nYxxxx,SE2->E2_MOEDA,1,,5,a19xxxxxx[Max(SE2->E2_MOEDA,1)][2]),MsDecimais(1)) * n2lxxxx )
		If SF2->F2_FRETE > 0
			MV_FRETLOC := GetNewPar("MV_FRETLOC","IVA162GAN06")
			cQxxx   := Alltrim(Subs( MV_FRETLOC, At("N",MV_FRETLOC)+1))
			n4mxxxx := ASCAN(a7fxxxx,{|x| x[1]==cQxxx.And. x[3]==''})
			If n4mxxxx<>0
				a7fxxxx[n4mxxxx][2]:=a7fxxxx[n4mxxxx][2]+(Round(xMoeda(SF2->F2_FRETE,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx)
			Else
				Aadd(a7fxxxx,{cQxxx,Round(xMoeda(SF2->F2_FRETE,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx,''})
			Endif
		EndIf
		If SF2->F2_DESPESA >  0
			MV_GASTLOC  := GetNewPar("MV_GASTLOC","IVA112GAN06")
			cQxxx   := Alltrim(Subs( MV_GASTLOC, At("N",MV_GASTLOC)+1))
			n4mxxxx := ASCAN(a7fxxxx,{|x| x[1]==cQxxx.And. x[3]==''})
			If n4mxxxx<>0
				a7fxxxx[n4mxxxx][2]:=a7fxxxx[n4mxxxx][2]+Round(xMoeda(SF2->F2_DESPESA,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx
			Else
				Aadd(a7fxxxx,{cQxxx,Round(xMoeda(SF2->F2_DESPESA,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))*n2vxxxxxxx,''})
			Endif
		EndIf

		SD2->(DbSetOrder(3))
			If lExxxx
				SD2->(DbSeek(SF2->F2_MSFIL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
			Else
				SD2->(DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
			EndIf
		If SD2->(Found())
		    Do while Iif(lExxxx, SD2->D2_MSFIL,xFilial("SD2"))==SD2->D2_FILIAL.And.SF2->F2_DOC==SD2->D2_DOC.AND.;
				SF2->F2_SERIE==SD2->D2_SERIE.AND.SF2->F2_CLIENTE==SD2->D2_CLIENTE;
				.AND.SF2->F2_LOJA==SD2->D2_LOJA.And.!SD2->(EOF())

				IF AllTrim(SD2->D2_ESPECIE)<>AllTrim(SE2->E2_TIPO)
					SD2->(DbSkip())
					Loop
				Endif
					a2rxxxx := TesImpInf(SD2->D2_TES)
					SFF->(DbSetOrder(5))

					 // Imposto +CFO
					If SFF->(Dbseek(xfilial("SFF")+"CPR"+Pad(SD2->D2_CF,len(SFF->FF_CFO)) )) .and. Round(xMoeda(( SF2->F2_VALMERC - SF2->F2_DESCONT ),SF2->F2_MOEDA,1,,,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) > SFF->FF_FXDE

			 			nVxxx:= SFF-> FF_ALIQ

			 			If n7fxxxxx>0
			 				nVxxx:=n7fxxxxx
			 			EndIf

							If SF1->(FieldPos("F2_CFO"))  > 0
				 				n4mxxxx:=ASCAN(a7fxxxx,{|x| x[1]==Pad(SF2->F2_CFO,len(SFF->FF_CFO_C)) })
					 		EndIf
							If n4mxxxx<>0
								n13xxx:=(Round(xMoeda((SD2->D2_TOTAL-SD2->D2_VALDESC+n2qxxxxxx),SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx)
								n1wxxxx:=n13xxx *  nVxxx
								a7fxxxx[n4mxxxx][2]:=a7fxxxx[n4mxxxx][2]+n13xxx
								a7fxxxx[n4mxxxx][3]:=a7fxxxx[n4mxxxx][3]+n1wxxxx
							Else
								n13xxx:=Round(xMoeda((SD2->D2_TOTAL-SD2->D2_DESC+n2qxxxxxx),SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1)) * n2vxxxxxxx
								n1wxxxx:=n13xxx *(nVxxx/100)

								Aadd(a7fxxxx,{Pad(SD1->D1_CF,len(SFF->FF_CFO)),"CPR",n13xxx,n1wxxxx,SFF->FF_ALIQ,SF2->F2_SERIE,SF2->F2_DOC,SF2->F2_CLIENTE,SF2->F2_LOJA,,})

						Endif

						// cfo , impostp, base, valor ret
						If (SFF->FF_IMPORTE <  SD2->D2_TOTAL*(SFF->FF_ALIQ   / 100))
							AAdd(a3yxxxxxxx,array(10))
							a3yxxxxxxx[Len(a7fxxxx)][1] := a7fxxxx[1][1] //CFO
							a3yxxxxxxx[Len(a7fxxxx)][2] := a7fxxxx[1][2] //IMPOSTO
 							a3yxxxxxxx[Len(a7fxxxx)][3] := Round(xMoeda(n13xxx,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALBASE
							a3yxxxxxxx[Len(a7fxxxx)][4] := Round(xMoeda(n1wxxxx,SF1->F1_MOEDA,1,,5,a19xxxxxx[Max(SF1->F1_MOEDA,1)][2]),MsDecimais(1))*nYxxxx/SE2->E2_VALOR * nWxxxx	//FE_VALIMP
							a3yxxxxxxx[Len(a7fxxxx)][5] := a7fxxxx[1][5]
							a3yxxxxxxx[Len(a7fxxxx)][6] := a7fxxxx[1][6]
							a3yxxxxxxx[Len(a7fxxxx)][7] := a7fxxxx[1][7]
							a3yxxxxxxx[Len(a7fxxxx)][8] := a7fxxxx[1][8]
							a3yxxxxxxx[Len(a7fxxxx)][9] := a7fxxxx[1][9]
							a3yxxxxxxx[Len(a7fxxxx)][10] := 100
						Else
							AAdd(a3yxxxxxxx, {,0,0,0,0,0,0,0,0,0,0})
						Endif
					EndIf
				SD2->(DbSkip())
			Enddo
		Endif
	Endif
Else

AAdd(a3yxxxxxxx, {,0,0,0,0,0,0,0,0,0,0})

Return a3yxxxxxxx

EndIf

If Empty(a3yxxxxxxx)
	AAdd(a3yxxxxxxx, {,0,0,0,0,0,0,0,0,0,0})
EndIf

Return a3yxxxxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³F085TotGanºAutor  ³ Pedro Pereira Lima º Data ³  08/02/12   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Verifica se o acumulado para o fornecedor ultrapassou o    º±±
±±º          ³ valor de 10.000.                                           º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F1mxxxxxxx(c31xxx,c2mxxxxx,cKxxx,nMxxxxx,n2ixxxxx)
Local n7gxxxx   := 0
Local n7hxxxx	 := 0
Local n7ixxxx	 := 0
Local a7jxxxx	 := {0,.F.,.F.}
Local d77xxxxx	 := CtoD("01/01/2000")
Local d78xxxxx  := CtoD("31/12/2000")
Local l4yxxxxxx	:= (FindFunction("F850PagoCn") .And. F850PagoCn())
Local n36xxx	:= 0

Static c7gxxxxx	:= Nil
Static c7hxxxxx	:= Nil
Static c7ixxxxx	:= Nil

If c31xxx == "3" //Derechos de Autor
	d77xxxxx := Ctod("01/01/"+Str(Year(dDataBase),4))
	d78xxxxx := Ctod("31/12/"+Str(Year(dDataBase),4))
ElseIf c31xxx == "2" //Não usado para Ganancias
//	d77xxxxx := FirstDay(d32xxx)
//	d78xxxxx := LastDay(d32xxx)
ElseIf c31xxx == "1" //Não usado para Ganancias
//	d77xxxxx := Ctod("01/01/"+Str(Year(d32xxx),4))
//	d78xxxxx := Ctod("31/12/"+Str(Year(d32xxx),4))
Else //Não usado para Ganancias
//	d77xxxxx := d32xxx
//	d78xxxxx := d32xxx
Endif

If c7gxxxxx == Nil
	c7gxxxxx := "SELECT SUM(SFE.FE_VALBASE) TOTRET "
	c7gxxxxx += "FROM " + RetSqlName("SFE") + " SFE "
	c7gxxxxx += "WHERE " + IIf(!l4yxxxxxx, "FE_FILIAL = ? AND ", "")
	c7gxxxxx += "FE_FORNECE = ? AND "
	c7gxxxxx += "FE_LOJA = ? AND "
	c7gxxxxx += "FE_EMISSAO BETWEEN ? AND ? AND "
	c7gxxxxx += "FE_CONCEPT = ? AND "
	c7gxxxxx += "D_E_L_E_T_ = ? " 
	c7gxxxxx := ChangeQuery(c7gxxxxx)
EndIf 

o29xx := FwExecStatement():New(c7gxxxxx)

If !l4yxxxxxx
	o29xx:SetString(++n36xxx,xFilial("SFE"))
EndIf
o29xx:SetString(++n36xxx,c2mxxxxx)
o29xx:SetString(++n36xxx,cKxxx)
o29xx:SetDate(++n36xxx,d77xxxxx)
o29xx:SetDate(++n36xxx,d78xxxxx)
o29xx:SetString(++n36xxx,'DA')
o29xx:SetString(++n36xxx,' ')
n7gxxxx := o29xx:ExecScalar("TOTRET")

o29xx:Destroy()
o29xx := Nil

If (Empty(n7gxxxx) .And. n2ixxxxx <= nMxxxxx) .Or. SA2->A2_TIPO <> "I" //Não há registro de movimento ainda
	Return a7jxxxx
EndIf

If c7hxxxxx == Nil
	c7hxxxxx := "SELECT COUNT(SFE.FE_NROCERT) CERTF "
	c7hxxxxx += "FROM " + RetSqlName("SFE") + " SFE "
	c7hxxxxx += "WHERE " + IIf(!l4yxxxxxx, "FE_FILIAL = ? AND ", "")
	c7hxxxxx += "FE_FORNECE = ? AND "
	c7hxxxxx += "FE_LOJA = ? AND "
	c7hxxxxx += "FE_EMISSAO BETWEEN ? AND ? AND "
	c7hxxxxx += "FE_CONCEPT = ? AND "
	c7hxxxxx += "FE_NROCERT <> ? AND "
	c7hxxxxx += "D_E_L_E_T_ = ? " 
	c7hxxxxx := ChangeQuery(c7hxxxxx)
EndIf 

o29xx := FwExecStatement():New(c7hxxxxx)
n36xxx := 0

If !l4yxxxxxx
	o29xx:SetString(++n36xxx,xFilial("SFE"))
EndIf
o29xx:SetString(++n36xxx,c2mxxxxx)
o29xx:SetString(++n36xxx,cKxxx)
o29xx:SetDate(++n36xxx,d77xxxxx)
o29xx:SetDate(++n36xxx,d78xxxxx)
o29xx:SetString(++n36xxx,'DA')
o29xx:SetString(++n36xxx,'NORET')
o29xx:SetString(++n36xxx,' ')
n7ixxxx := o29xx:ExecScalar("CERTF")

o29xx:Destroy()
o29xx := Nil

Do Case
	Case Month(dDataBase) == 1
		d77xxxxx := CtoD("01/01/"+Str(Year(dDataBase),4))
		d78xxxxx := CtoD("31/01/"+Str(Year(dDataBase),4))
	Case Month(dDataBase) == 2
		d77xxxxx := CtoD("01/02/"+Str(Year(dDataBase),4))
		d78xxxxx := IIf(Empty(CtoD("29/02/"+Str(Year(dDataBase),4))),CtoD("28/02/"+Str(Year(dDataBase),4)),CtoD("29/02/"+Str(Year(dDataBase),4)))
	Case Month(dDataBase) == 3
		d77xxxxx := CtoD("01/03/"+Str(Year(dDataBase),4))
		d78xxxxx := CtoD("31/03/"+Str(Year(dDataBase),4))
	Case Month(dDataBase) == 4
		d77xxxxx := CtoD("01/04/"+Str(Year(dDataBase),4))
		d78xxxxx := CtoD("30/04/"+Str(Year(dDataBase),4))
	Case Month(dDataBase) == 5
		d77xxxxx := CtoD("01/05/"+Str(Year(dDataBase),4))
		d78xxxxx := CtoD("31/05/"+Str(Year(dDataBase),4))
	Case Month(dDataBase) == 6
		d77xxxxx := CtoD("01/06/"+Str(Year(dDataBase),4))
		d78xxxxx := CtoD("30/06/"+Str(Year(dDataBase),4))
	Case Month(dDataBase) == 7
		d77xxxxx := CtoD("01/07/"+Str(Year(dDataBase),4))
		d78xxxxx := CtoD("31/07/"+Str(Year(dDataBase),4))
	Case Month(dDataBase) == 8
		d77xxxxx := CtoD("01/08/"+Str(Year(dDataBase),4))
		d78xxxxx := CtoD("31/08/"+Str(Year(dDataBase),4))
	Case Month(dDataBase) == 9
		d77xxxxx := CtoD("01/09/"+Str(Year(dDataBase),4))
		d78xxxxx := CtoD("30/09/"+Str(Year(dDataBase),4))
	Case Month(dDataBase) == 10
		d77xxxxx := CtoD("01/10/"+Str(Year(dDataBase),4))
		d78xxxxx := CtoD("31/10/"+Str(Year(dDataBase),4))
	Case Month(dDataBase) == 11
		d77xxxxx := CtoD("01/11/"+Str(Year(dDataBase),4))
		d78xxxxx := CtoD("30/11/"+Str(Year(dDataBase),4))
	Case Month(dDataBase) == 12
		d77xxxxx := CtoD("01/12/"+Str(Year(dDataBase),4))
		d78xxxxx := CtoD("31/12/"+Str(Year(dDataBase),4))
EndCase

If c7ixxxxx == Nil
	c7ixxxxx := "SELECT SUM(SFE.FE_VALBASE) VALBASE "
	c7ixxxxx += "FROM " + RetSqlName("SFE") + " SFE "
	c7ixxxxx += "WHERE " + IIf(!l4yxxxxxx, "FE_FILIAL = ? AND ", "")
	c7ixxxxx += "FE_FORNECE = ? AND "
	c7ixxxxx += "FE_LOJA = ? AND "
	c7ixxxxx += "FE_EMISSAO BETWEEN ? AND ? AND "
	c7ixxxxx += "FE_CONCEPT = ? AND "
	c7ixxxxx += "D_E_L_E_T_ = ? " 
	c7ixxxxx := ChangeQuery(c7ixxxxx)
EndIf 

o29xx := FwExecStatement():New(c7ixxxxx)
n36xxx := 0

If !l4yxxxxxx
	o29xx:SetString(++n36xxx,xFilial("SFE"))
EndIf
o29xx:SetString(++n36xxx,c2mxxxxx)
o29xx:SetString(++n36xxx,cKxxx)
o29xx:SetDate(++n36xxx,d77xxxxx)
o29xx:SetDate(++n36xxx,d78xxxxx)
o29xx:SetString(++n36xxx,'DA')
o29xx:SetString(++n36xxx,' ')
n7hxxxx := o29xx:ExecScalar("VALBASE")

o29xx:Destroy()
o29xx := Nil

If n7ixxxx == 0 //Não foi feita nenhuma retencao (FE_NROCERT <> 'NORET')
	If (n7gxxxx + n2ixxxxx) > nMxxxxx
		a7jxxxx[1] := (n2ixxxxx + n7gxxxx) - nMxxxxx	//Valor para retenção já descontando o limite
		a7jxxxx[2] := .T.
		a7jxxxx[3] := .T.
	EndIf
Else
	a7jxxxx[1] := n2ixxxxx + n7hxxxx	//Valor para retenção já descontando o limite
	a7jxxxx[2] := .T.
	a7jxxxx[3] := .F.
EndIf

Return a7jxxxx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³Fa085aNFRAºAutor  ³Laura Medina        º Data ³  11/10/13   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Caso a natureza do titulo seja de adiantamento ED_OPERADT=1º±±
±±º          ³ gera o titulo do tipo RA (E2_TIPODOC) com base no titulo   º±±
±±º          ³ de adiantamento.                                           º±±
±±º          ³ Se realizo sin IGV el PA                                   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ SIGAFIN - PERU                                             º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F1nxxxxxxx(n4zxxxxxx,n50xxxxxx)
Local c37xxx		:= Substr(MVPAGANT,1,3) //"PA" para Peru
Local c7jxxxxx		:= CriaVar("E2_PARCELA",.T.)
Local a51xxxxxx		:= GetArea()
Local a7kxxxxx		:= SE2->(GetArea())
Local a7lxxxxx		:= SEK->(GetArea())

Default n4zxxxxxx	:= 0

If SE2->(!EOF())

	RegToMemory("SE2",.F.) //Carrega o titulo base na memória

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso o titulo do tipo RA ja exista (processo de baixa ³
	// ³parcial) o campo E2_PARCELA eh incrementado.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SE2->(DbSetOrder(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
	While  SE2->(DbSeek(XFilial("SE2")+M->E2_PREFIXO+M->E2_NUM+c7jxxxxx+c37xxx))
		c7jxxxxx := Soma1(c7jxxxxx)
	SE2->(DbSkip())
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o novo titulo do tipo RA                         ³
	//³ O conceito de criacao eh semelhante ao gerado na NCC. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("SE2",.T.)
	SE2->E2_FILIAL   	:= XFilial("SE2")
	SE2->E2_PREFIXO  	:= M->E2_PREFIXO
	SE2->E2_NUM			:= M->E2_NUM
	SE2->E2_PARCELA		:= c7jxxxxx
	SE2->E2_TIPO     	:= c37xxx
	SE2->E2_EMISSAO  	:= d1zxxxxx
	SE2->E2_EMIS1    	:= CtoD("")
	SE2->E2_VENCTO  	:= d1zxxxxx
	SE2->E2_VENCREA 	:= DataValida(d1zxxxxx)
	SE2->E2_EMISSAO  	:= d1zxxxxx
	SE2->E2_VENCORI 	:= DataValida(d1zxxxxx)
	SE2->E2_NATUREZ  	:= M->E2_NATUREZ
	SE2->E2_MOEDA   	:= M->E2_MOEDA
	SE2->E2_VLCRUZ		:= n50xxxxxx
	SE2->E2_VALOR   	:= n4zxxxxxx
	SE2->E2_SALDO   	:= n4zxxxxxx - M->E2_VALIMP1 //Subtrai o valor referente ao IVA para compensacao no faturamento
	SE2->E2_FORNECE 	:= c2nxxxxxxx
	SE2->E2_LOJA    	:= cKxxx
	SE2->E2_ORDPAGO     := c22xxxxx
	SE2->E2_NOMFOR   	:= SA2->A2_NOME
	SE2->E2_SITUACA  	:= "0"
	SE2->E2_ORIGEM   	:= "F0xxxxxx"
	SE2->E2_LA       	:= "S"
	SE2->E2_STATUS   	:= "A"
	SE2->E2_TXMOEDA		:= M->E2_TXMOEDA
	Iif(SE2->(FieldPos("E2_CGC"))>0, SE2->E2_CGC := SA2->A2_CGC,Nil)
	SE2->(MsUnlock())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera la OP del titulo PA generado arriba³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("SEK",.T.)
	EK_FILIAL   := XFilial("SEK")
	EK_TIPODOC  := c37xxx
	EK_PREFIXO  := SE2->E2_PREFIXO
	EK_NUM      := SE2->E2_NUM
	EK_PARCEKA  := SE2->E2_PARCELA
	EK_TIPO   	:= "PA"
	EK_EMISSAO  := d1zxxxxx
	EK_DTDIGIT  := dDataBase
	EK_DTVCTO   := d1zxxxxx
	EK_NATUREZ  := SE2->E2_NATUREZ
	EK_MOEDA    := StrZero(SE2->E2_MOEDA,2)
    EK_DESCONT  := SE2->E2_DESCONT
	EK_VLMOED1 	:= Round(n50xxxxxx, MsDecimais(1))
	EK_VALOR    := n4zxxxxxx
	EK_FORNECE 	:= c2nxxxxxxx
	EK_LOJA	 	:= cKxxx
	EK_ORDPAGO 	:= c22xxxxx
	EK_FORNEPG	:= c2nxxxxxxx
	EK_LOJAPG	:= cKxxx
	SEK->(MsUnlock())

EndIf

RestArea(a7lxxxxx)
RestArea(a7kxxxxx)
RestArea(a51xxxxxx)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ OBxxxxxx ºAutor  ³Laura Medina        º Data ³  21/01/14   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Funcion para obtener el desgloce de las alicuotas que      º±±
±±º          ³ existan para la provincia que se esta procesando.          º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ SIGAFIN - PERU                                             º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OBxxxxxx(c7kxxxx,c26xx,cUxxx,c1vxx,c7lxxxx,n3exxxxx)
Local c38xxxxx:= criatrab(nil,.F.)
Local n39xxxxx:= 0
Local lOxx    := .F.
Local c3xxxx  := ""

c3xxxx := "SELECT * "
c3xxxx += "FROM " + RetSqlName("SFF")+ " SFF "
c3xxxx += "WHERE FF_TIPO ='"+ c1vxx +"' AND "
c3xxxx += "FF_CFO_C   ='" + c7lxxxx + "' AND "
c3xxxx += "FF_IMPOSTO ='" + c7kxxxx +"' AND "
c3xxxx += "FF_ZONFIS  ='" + cUxxx +"' AND "
c3xxxx += "FF_FILIAL='" +XFILIAL("SFF") + "' AND "
c3xxxx += "D_E_L_E_T_<>'*'"

c3xxxx := ChangeQuery(c3xxxx)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,c3xxxx),c38xxxxx,.T.,.T.)

Count to n39xxxxx

If  n39xxxxx > 0	//Verificar que exista un registro adicional
	(c38xxxxx)->(dbGoTop())
	If (c38xxxxx)->(!eof())
		n3exxxxx:= (c38xxxxx)->FF_ALIQ
		lOxx    := .T.
	Endif
Endif

Return lOxx

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ FCxxxxxx ºAutor  ³	Bruno Schmidt     º Data ³  10/02/14  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Projeto Em Implantação									  º±±
±±º          ³ 															  º±±
±±º          ³ 					                                          º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ SIGAFIN                                                    º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FCxxxxxx(a3xx,nA,nC,nP,l30xxxxxx)
Local c3zxxxxxxx := ""
Local a21x	    := {}
Local nW			:=0
Local nZ			:=0
Local nY			:=0

For nZ :=	1	To	Len(a3xx[nA][1])
	If !Empty(a3xx[nA][1][nz][15])
			For nW	:=	1	To	Len(a3xx[nA][1][nz][15])
				CCO->(dbSeek(xFilial()+a3xx[nA][1][nz][15][nW][9]))
				c3zxxxxxxx:= CCO->CO_TPMINRE
				cCOMMINRE := CCO->CO_IMMINRE

				If !Empty(a21x)//nPosProv > 0 .and. nPosTES > 0
					If c3zxxxxxxx = '1'
						a21x[1][1] += a3xx[nA][1][nZ][15][nW][3] // Base Valor(Fixo por que não utilzia separação por TES a21x[nPosTES][1])
						a21x[1][6] += a3xx[nA][1][nZ][15][nW][5]
					Else
						a21x[1][1] += a3xx[nA][1][nZ][15][nW][5]  // Valor Reais(Fixo por que não utilzia separação por TES a21x[nPosTES][1])
					EndIf
				Else
					AAdd(a21x,{"","","","","",""})
					If c3zxxxxxxx = '1'
						a21x[nW][1] := a3xx[nA][1][nZ][15][nW][3] //Base Valor
						a21x[nW][2] := a3xx[nA][1][nZ][15][nW][11]//TES
						a21x[nW][3] := a3xx[nA][1][nZ][15][nW][9] //Provincia
						a21x[nW][4] := c3zxxxxxxx				  //Tipo
						a21x[nW][5] := cCOMMINRE			      //Valor
						a21x[nW][6] := a3xx[nA][1][nZ][15][nW][5]

					Else
						a21x[nW][1] := a3xx[nA][1][nZ][15][nW][5] //Valor Reais
						a21x[nW][2] := a3xx[nA][1][nZ][15][nW][11]//TES
						a21x[nW][3] := a3xx[nA][1][nZ][15][nW][9] //Provincia
						a21x[nW][4] := c3zxxxxxxx				  //Tipo
						a21x[nW][5] := cCOMMINRE			      //Valor
					EndIf
				EndIf
			Next nW
			nW := 0
	EndIf
Next nZ

If a21x[1][4] = '1'
	IF a21x[1][1] < a21x[1][5]
		a21x[1][1]:= 0
	Else
		a21x[1][1]:= a21x[1][6]
	EndIf
Else
	IF a21x[1][1] < a21x[1][5]
		a21x[1][1]:= 0
	EndIf
ENdIF

l30xxxxxx:= .T.

Return Round(xMoeda(a21x[1][1],1,n1axxxxxx,,5,,a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ APxxxxxxxxx º Autor ³ Emanuel Villicañaº Data ³  12/02/14  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDescricao ³ Validacion de periodo de SA2 para obtener el Porcentaje de º±±
±±º          ³ Exención de Percepción y Retención del IVA 		          º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function APxxxxxxxxx( d23xx )

Local lOxx := .F.

Default d23xx := dDataBase

If d23xx >= SA2->A2_IVPDCOB
	lOxx := .T.
EndIf

If lOxx .And. !Empty( SA2->A2_IVPCCOB )
	lOxx := ( d23xx <= SA2->A2_IVPCCOB )
EndIf

Return lOxx

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ fKxxxxxxx   º Autor ³ Emanuel Villicañaº Data ³  11/03/14  º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDescricao ³ Obtiene el impuesto del Anticipo en cuentas por pagar      º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ F0xxxxxx                                                   º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//obtiene el impuesto del Anticipo en cuentas por pagar
Static function fKxxxxxxx(c1cx,c1hxxxx,c1oxxxxx,c1vxx,c38xxx,cKxxx)
	Local a10xx			:= GetArea()
	Local c7mxxxxx		:= ""
	Local n13xxx		:= 0
	Local c7mxxxx		:= ""
	Local c39xxx		:= ""

	DBSelectArea("SD1")
	SD1->(DBSetOrder(1)) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	If SD1->(DBSeek(xFilial("SD1") + c1cx + c1hxxxx + c38xxx + cKxxx,.F.))
		c39xxx := &("SD1->D1_TES")
	EndIf

	DbSelectArea("SFC")
	SFC->(DBSetOrder(2)) //FC_FILIAL + FC_TES + FC_IMPOSTO
	If SFC->(DBSeek(xFilial("SFC") + c39xxx))
		c7mxxxx:= &("SFC->FC_IMPOSTO")
		c7mxxxxx := POSICIONE("SFB",1,xFilial("SFB") + PADR(c7mxxxx,TamSx3("FB_CODIGO")[1]) ,"FB_CPOLVRO")
    EndIf

	If !Empty(c1cx) .and. !Empty(c7mxxxxx)
		DBSelectArea("SF1")
		SF1->(DBSetOrder(1)) //F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
		If SF1->(DBSeek(xFilial("SF1") + c1cx + c1hxxxx + c38xxx + cKxxx))
			n13xxx := &("SF1->F1_VALIMP" + c7mxxxxx)
		EndIf
	EndIf
	RestArea(a10xx)
Return  n13xxx

//obtiene el concecutivo para la E2_PARCELA
Static Function f1oxxxxxxx(c1hxxxx,c1cx,c1vxx,c38xxx, cKxxx)

	Local c3axxx := CriaTrab(Nil, .F.)
	Local c3xxxx := ''
	Local c7jxxxxx := ''

	c3xxxx := "SELECT E2_PARCELA FROM " +  RetSqlName("SE2")+" WHERE  E2_PREFIXO='" +  c1hxxxx + "' AND "
	c3xxxx += " E2_NUM ='" + c1cx + "' AND E2_TIPO='"+ c1vxx +"' AND E2_FORNECE='"+c38xxx+"' AND E2_LOJA ='"+cKxxx+"'   AND "
	c3xxxx += "D_E_L_E_T_ = '' AND E2_FILIAL = '"+xFilial("SE2")+"' ORDER BY E2_PARCELA desc "
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,c3xxxx),c3axxx,.T.,.T.)
	(c3axxx)->(dbGoTop())
	While (!(c3axxx)->(EOF()))
    	c7jxxxxx := Soma1((c3axxx)->E2_PARCELA)
    	 Exit
	EndDo
	if (EMPTY(c7jxxxxx),c7jxxxxx:= '1',)
	(c3axxx)->(dbCloseArea())

Return c7jxxxxx

/*
°°°Funçào    ° CalcRetIR° Autor °  				       ° Data °   	°°°
°°°Descriçào ° Calcular e Gerar Retencoes de IR .                     °°°
°°°Uso       ° F0xxxxxx                                               °°°
*/

Static Function C1pxxxxxxx(cAxxxxx,nWxxxx,nYxxxx)
Local n47xxxxx := 0
Local a2ixxx := {}
Local l5kxxxxx	:=.F.
Local a10xx:=GetArea()
Local n2exxx := 0
Local n2fxxx := 0
Local n2vxxxxx := 0
Local n5yxxxx := 0
Local n5zxxxx := 0
Local nI
DEFAULT nWxxxx := 1



If cPaisLoc == "PAR"
			dbSelectArea("SF2")
			dbSetOrder(1)
			dbSeek(xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)

		  	dbSelectArea("SD2")
	   		SD2->(DbSetOrder(3))
		 	SD2->(DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
		   	Do while xFilial("SD2")==SD2->D2_FILIAL.And.SF2->F2_DOC==SD2->D2_DOC.AND.;
					SF2->F2_SERIE==SD2->D2_SERIE.AND.SF2->F2_CLIENTE==SD2->D2_CLIENTE;
					.AND.SF2->F2_LOJA==SD2->D2_LOJA.AND.!SD2->(EOF())
			 		a2rxxxx := TesImpInf(SD2->D2_TES)
					For nI := 1 To Len(a2rxxxx)
						If "RIR"$Trim(a2rxxxx[nI][01]) .Or. "R15"$Trim(a2rxxxx[nI][01])
							n2fxxx:=SD2->(FieldGet(FieldPos(a2rxxxx[nI][02])))
							n5yxxxx:=SD2->(FieldGet(FieldPos(a2rxxxx[nI][07])))
							n5zxxxx := SD2->(FieldGet(FieldPos(a2rxxxx[nI][10])))
							n2exxx += n2fxxx
							n2vxxxxx += n5yxxxx


						Endif
					Next
			 SD2->(DbSkip())
			Enddo
			nMxxx := xMoeda(nYxxxx, SE2->E2_MOEDA, 1, SE2->E2_EMISSAO, 5) / xMoeda(SF2->F2_VALBRUT, SF2->F2_MOEDA, 1, SF2->F2_EMISSAO, 5)
			n2vxxxxx	:=	n2vxxxxx * nMxxx
			nTotImpIR		:=	n2exxx * nMxxx



			If AllTrim(SF2->F2_ESPECIE)==Alltrim(SE2->E2_TIPO).And.;
				xFilial("SF2")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA==;
				SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA

				AAdd(a2ixxx,array(9))
				a2ixxx[Len(a2ixxx)][1] := SF2->F2_DOC         		//FE_NFISCAL
				a2ixxx[Len(a2ixxx)][2] := SF2->F2_SERIE       		//FE_SERIE
				a2ixxx[Len(a2ixxx)][3] := Round(xMoeda(n2vxxxxx,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))* nWxxxx	//FE_VALBASE
				a2ixxx[Len(a2ixxx)][4] := Round(xMoeda(nTotImpIR,SF2->F2_MOEDA,1,,5,a19xxxxxx[Max(SF2->F2_MOEDA,1)][2]),MsDecimais(1))* nWxxxx	//FE_VALIMP
				a2ixxx[Len(a2ixxx)][5] := SA2->A2_PORIVA
				a2ixxx[Len(a2ixxx)][6] := a2ixxx[Len(a2ixxx)][4]
				a2ixxx[Len(a2ixxx)][7] := SE2->E2_VALOR
				a2ixxx[Len(a2ixxx)][8] := SE2->E2_EMISSAO
				a2ixxx[Len(a2ixxx)][9] := n5zxxxx
			EndIf

EndIf
RestArea(a10xx)

Return a2ixxx

/*
±±ºPrograma  ³ F1qxxxxxxx  º Autor ³ TOTVS            º Data ³  13/05/14  º±±
±±ºDescricao ³ Função para gravar a retenção do IR para Paraguai          º±±
±±ºUso       ³ F0xxxxxx                                                   º±±
*/

Function F1qxxxxxxx(a1yxx,n1zxxxxxx,aGxxxx,c22xxxxx,c2mxxxxx,cKxxx)
Local n2cxxxx := 0
Local n1pxxx := 0
Local nj
Local c75xxxxx  := PadR( "00", TamSX3( "A2_LOJA" )[1], "0" )
Local n7nxxxxx := PadR( "0", TamSX3( "E2_PARCELA" )[1], "" )
Local l7oxxxxx    := ExistBlock("F085CERTIVA")
Local l1rxxxxx    := ExistBlock("FA085CERT")
Local c2hxxxxx	  := ""
Local nX := 1
Local nR := 1

For nj := 1 to Len( a1yxx[1])

	If cPaisLoc =="PAR"
		For nR := 1 To Len(a1yxx[1][nj][_R3PXXX])
			If a1yxx[1][nj][_R3PXXX][nR][6] != 0
				n2cxxxx+=Round(xMoeda(a1yxx[1][nj][_R3PXXX][nR][4],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
			Endif
		Next nR
		If Len(a1yxx[1][nj][_R2LXX]) > 0 .And. a1yxx[1][nj][_R2LXX][1][6] != 0
			n1pxxx+=Round(xMoeda(a1yxx[1][nj][_R2LXX][1][4],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
		EndIf
	Else
		If Len(a1yxx[1][nj][14]) > 0 .And. a1yxx[1][nj][_R3PXXX][1][6] != 0
			n2cxxxx+=Round(xMoeda(a1yxx[1][nj][_R3PXXX][1][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
		EndIf

		If Len(a1yxx[1][nj][_R2LXX]) > 0 .And. a1yxx[1][nj][_R2LXX][1][6] != 0
			n1pxxx+=Round(xMoeda(a1yxx[1][nj][_R2LXX][1][6],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
		EndIf
	EndIf

Next nj

SA2->(DbSetOrder(1))
SA2->(DbSeek(xFilial("SA2")+c2mxxxxx+ cKxxx) )

If SA2->A2_PAIS <> "586" .And. !Empty(SA2->A2_PAIS)
	c2hxxxxx:= "EXT" // Fornecedor do tipo exterior
ElseIf (Subs(cAxxxxx,1,1) == "E")
	c2hxxxxx:="EXP"  // Agente Exportador
ElseIf (Subs(cAxxxxx,1,1) == "D")
	c2hxxxxx:="DES"  // Agente Designado
EndIf

	//³ Cria o fornecedor, caso nao exista			  ³
	a1gxxxxx:=GetArea()
	dbSelectArea("SA2")
	If !(dbSeek(cFilial+GetMV("MV_UNIAO")))
		Reclock("SA2",.T.)
		Replace A2_FILIAL With cFilial
		Replace A2_COD   With GetMV("MV_UNIAO")
		Replace A2_NOME	With OemToAnsi(STR0219)  // "UNIAO"
		Replace A2_NREDUZ With OemToAnsi(STR0219)  // "UNIAO"
		Replace A2_LOJA	With c75xxxxx
		Replace A2_MUN 	With "."
		Replace A2_EST 	With SuperGetMv("MV_DEPART")
		Replace A2_BAIRRO With "."
		Replace A2_END 	With "."
		Replace A2_TIPO	With "J"
		RestArea(a1gxxxxx)
	EndIf
If n2cxxxx  > 0 	// Gravação do titulo de retenção de IVA no SE2 como titulo em aberto
	n7nxxxxx		:= Soma1(n7nxxxxx)
	RecLock("SE2",.T.)
	SE2->E2_FILIAL 	:= xFilial("SE2")
	SE2->E2_NUM		:= c22xxxxx
 	SE2->E2_PARCELA := n7nxxxxx
	SE2->E2_EMISSAO	:= dDataBase
	SE2->E2_VENCTO 	:= FRxxxxxxxxxx()
	SE2->E2_VENCREA	:= DataValida(SE2->E2_VENCTO)
	SE2->E2_VALOR	:= n2cxxxx
	SE2->E2_SALDO	:= n2cxxxx
	SE2->E2_NATUREZ	:= SA2->A2_NATUREZ
	SE2->E2_TIPO	:= "TX"
	SE2->E2_NOMFOR  := OemToAnsi(STR0219)
	SE2->E2_PREFIXO	:= c2hxxxxx
	SE2->E2_FORNECE := GetMv("MV_UNIAO")
	SE2->E2_LOJA	:= c75xxxxx
	SE2->E2_EMIS1	:= dDataBase
	SE2->E2_VLCRUZ 	:= Round(xMoeda(aGxxxx[nX][H5CXXXXXX],1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
	SE2->E2_MOEDA	:= n1zxxxxxx
	SE2->E2_ORDPAGO := c22xxxxx
	SE2->E2_HIST	:= "Ret. IVA"
	SE2->E2_ORIGEM	:= "F0xxxxxx"
	SE2->E2_FILORIG := cFilAnt

	MsUnLock()
EndIf
If n1pxxx  > 0 	// Gravação do titulo de retenção de IR no SE2 como titulo em aberto
	n7nxxxxx		:= Soma1(n7nxxxxx)
	RecLock("SE2",.T.)
	SE2->E2_FILIAL 	:= xFilial("SE2")
	SE2->E2_NUM		:= c22xxxxx
 	SE2->E2_PARCELA := n7nxxxxx
	SE2->E2_EMISSAO	:= dDataBase
	SE2->E2_VENCTO 	:= FRxxxxxxxxxx(c2hxxxxx,"R")
	SE2->E2_VENCREA	:= DataValida(SE2->E2_VENCTO)
	SE2->E2_VALOR	:= n1pxxx
	SE2->E2_SALDO	:= n1pxxx
	SE2->E2_NATUREZ	:= SA2->A2_NATUREZ
	SE2->E2_TIPO	:= "TX"
	SE2->E2_NOMFOR  := OemToAnsi(STR0219)
	SE2->E2_PREFIXO	:= c2hxxxxx
	SE2->E2_FORNECE := GetMv("MV_UNIAO")
	SE2->E2_LOJA	:= c75xxxxx
	SE2->E2_EMIS1	:= dDataBase
	SE2->E2_VLCRUZ 	:= Round(xMoeda(n1pxxx,1,n1zxxxxxx,,3,,a19xxxxxx[n1zxxxxxx][2]),MsDecimais(n1zxxxxxx))
	SE2->E2_MOEDA	:= n1zxxxxxx
	SE2->E2_ORDPAGO := c22xxxxx
	SE2->E2_HIST	:= "Ret. Impuesto de Renta"
	SE2->E2_ORIGEM	:= "F0xxxxxx"
	SE2->E2_FILORIG := cFilAnt
	MsUnLock()
EndIf

IF l7oxxxxx .And. !l1rxxxxx .And. Len(a8xxx) > 0
	ExecBlock("F085CERTIVA",.F.,.F.,{a8xxx})
EndIf

Return

/*/{Protheus.doc} a1rxxxxxxx
Calcula el valor del porcentaje global por porcentaje o por valor.
@type function
@author oscar.lopez
@since 29/05/2020
@version 1.0
@param nPxx, numerico, Descuento por porcentaje o por valor
@param o4axxxxx, objeto, Objeto visual con el porcentaje de decuento
@param n49xxxxx, numerico, Porcentaje de descuento
@param o4bxxxxx, objeto, Objeto visual con el valor de decuento
@param n48xxxxx, numerico, Valor de descuento
@param n47xxxxx, numerico, Valor bruto de los títulos
@param n47xxxx, numerico, Valor a pagar por los titulos
@param o46xxxx, objeto, Objeto visual con el valor a pagar por los titulos
@param a35xxxxxxx, array, Array con el valor de descuentos para cada titulo
@param b38xxxxxx, bloque, Bloque de codigo para retenciones
@param o41xxxxx, objeto, Objeto con el detalle de los títulos a pagar
@param b49xxxx, bloque, Bloque de codigo para recalculo de valores de titulos
@param n51xxxxx, numerico, Valor adicional al valor a liquidar
@return lOxx, Falso si no se cumple alguna validacion antes de calculo de descuentos
@example
a1rxxxxxxx(nPxx,o4axxxxx,n49xxxxx,o4bxxxxx,@n48xxxxx,n47xxxxx,@n47xxxx,o46xxxx,@a35xxxxxxx,b38xxxxxx,@o41xxxxx,b49xxxx,n51xxxxx)
@see (links_or_references)
/*/
Static Function a1rxxxxxxx(nPxx,o4axxxxx,n49xxxxx,o4bxxxxx,n48xxxxx,n47xxxxx,n47xxxx,o46xxxx,a35xxxxxxx,b38xxxxxx,o41xxxxx,b49xxxx,n51xxxxx)
	Local n3hxxxxxx	:= Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_TIPO"})
	Local n3ixxxxxx	:= Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_MOEDA"})
	Local n3jxxxxxx	:= Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_PAGAR"})
	Local n3mxxxxxx	:= Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_JUROS"})
	Local n3lxxxxxx	:= Ascan(a4axxxx,{ |x| Alltrim(x[2])=="E2_MULTA"})
	Local n47xxxxxx	:= Ascan(a4axxxx,{ |x| Alltrim(x[2])=="NVLMDINF"})
	Local lOxx		:= .T.
	Local nX		:= 0
	Local n5bxxxx	:= 0
	Local n24xxx	:= 0
	Local n7nxxxx	:= 0

	DEFAULT n51xxxxx	:=	0

	If nPxx ==	2
		l1cxx := .F.
		If n48xxxxx >= n47xxxxx
			lOxx	:=	.F.
			Help("",1,"No 100 %")
		Endif
	Else
		l1cxx = .T.
	EndIf

	If lOxx
		If nPxx ==	2
			For nX:=1	To	Len(a1dxx)
				n5bxxxx	:=	a1dxx[nX][n3jxxxxxx]+a1dxx[nX][n44xxxxx]
				n24xxx += Round(xMoeda(n5bxxxx,a1dxx[nX][n3ixxxxxx],n1axxxxxx,,n7xxx+2,a19xxxxxx[a1dxx[nX][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			Next nX
			n49xxxxx :=	(n48xxxxx * 100 ) / n24xxx
		Else
			n48xxxxx := 0
		EndIf

		For nX:=1	To	Len(a1dxx)
			n5bxxxx	:=	a1dxx[nX][n3jxxxxxx]+a1dxx[nX][n44xxxxx]
			a1dxx[nX][n47xxxxxx] := Round(xMoeda(n5bxxxx,a1dxx[nX][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[nX][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			If !a1dxx[nX][Len(a1dxx[nX])]  .And. !(a1dxx[nX][n3hxxxxxx] $ MVPAGANT+"/"+MV_CPNEG)
				If n1axxxxxx<>a1dxx[nX][n3ixxxxxx]
					n7nxxxx := xMoeda((a1dxx[nX][n47xxxxxx]*(n49xxxxx /100)),n1axxxxxx,a1dxx[nX][n3ixxxxxx],,n7xxx+2,a19xxxxxx[n1axxxxxx][2],a19xxxxxx[a1dxx[nX][n3ixxxxxx]][2])
				Else
					n7nxxxx := n5bxxxx * (n49xxxxx /100)
				EndIf
				a35xxxxxxx[nX] := n7nxxxx
			EndIf

			a1dxx[nX][n44xxxxx] := a35xxxxxxx[nX]
			a1dxx[nX][n3jxxxxxx] := n5bxxxx - a1dxx[nX][n44xxxxx]

			If nPxx <> 2
				n48xxxxx += Round(xMoeda(a35xxxxxxx[nX],a1dxx[nX][n3ixxxxxx],n1axxxxxx,,n7xxx+1,a19xxxxxx[a1dxx[nX][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),MsDecimais(n1axxxxxx))
			EndIf
		Next

		n47xxxx := 0
		AEval(a1dxx,{|x,y|,Iif(a1dxx[y][n3hxxxxxx] $ MV_CPNEG+"/"+MVPAGANT,n47xxxx -= xMoeda(a1dxx[y][n3jxxxxxx],a1dxx[y][n3ixxxxxx],n1axxxxxx,,n7xxx+2,a19xxxxxx[a1dxx[y][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]),n47xxxx += xMoeda(a1dxx[y][n3jxxxxxx],a1dxx[y][n3ixxxxxx],n1axxxxxx,,n7xxx+2,a19xxxxxx[a1dxx[y][n3ixxxxxx]][2],a19xxxxxx[n1axxxxxx][2]))})
		n47xxxx	+= n51xxxxx
		n47xxxx := Round(n47xxxx,n7xxx)
		If nPxx <> 2
			o4axxxxx:Refresh()
		EndIf
		o46xxxx:Refresh()
		o4bxxxxx:Refresh()
		o41xxxxx:Refresh()
	EndIf

	n1wxxxxxx := n49xxxxx
	n1vxxxxxx := n48xxxxx
	l48xxxx	:=	.F.
Return lOxx

/*/{Protheus.doc} VLxxxxxxx
Función utilizada para validar si el ambiente tiene la libreria para
utilización de Metrícas Protheus.

@type  Static Function
@author marco.rivera
@since 13/09/2021
/*/
Static Function VLxxxxxxx()
	Local lOxx	:= .F.

	lOxx := (FWLibVersion() >= "20210517") .And. FindClass('FWCustomMetrics')

Return lOxx

/*/{Protheus.doc} P1sxxxxxxx
Función que valida si la parcialidad inicial contiene retenciones,
y gestiona la aprobación/prohibición de selección de las parcialidades.
@type
@author diego.rivera
@since 14/10/2022
@version 1.0
@param c7oxxxx , caracter , Numero de la cuenta por pagar
@param c2mxxx , caracter , Serie de la cuenta por pagar
@param c3bxxx , caracter , Proveedor de la cuenta por pagar
@param cKxxx , caracter , Tienda de la cuenta por pagar
@param c1oxxxxx , caracter , Parcialidad de la cuenta por pagar

@return l46xxxxxx , Lógico.
@example
 P1sxxxxxxx(c7oxxxx,c2mxxx,c3bxxx,cKxxx,c1oxxxxx)
/*/
Static Function P1sxxxxxxx(c7oxxxx,c2mxxx,c3bxxx,cKxxx,c1oxxxxx)

	Local l48xxxx      := .F.
	Local l46xxxxxx    := .F.
	Local c4uxxxxx     := SuperGetMV("MV_1DUP",.F.,"")
	Local c1vxx        := PadR('NF',TamSX3("E2_TIPO")[1])
	Local a10xx        := GetArea()
	Local c40xxxxxxx   := GetNextAlias()
	Local c41xxxxxxx   := GetNextAlias()
	Local cZxxxxxxxxx  := GetNextAlias()
	Local cWxxxxxxxxxx := GetNextAlias()

	Default c7oxxxx  := ""
	Default c2mxxx   := ""
	Default c3bxxx   := ""
	Default cKxxx    := ""
	Default c1oxxxxx := ""

	//Query - Valida si parcialidad inicial tiene retenciones
	BeginSQL Alias c40xxxxxxx
			SELECT COUNT(*) Retencs
			FROM %Table:SE2% SE2
			WHERE SE2.E2_NUM=%Exp:cNumDoc% AND
			SE2.E2_PREFIXO=%Exp:cSerie% AND
			SE2.E2_PARCELA=%Exp:cParcIni% AND
			SE2.E2_TIPO!=%Exp:cTipo% AND
			SE2.E2_FORNECE=%Exp:cProvr% AND
			SE2.E2_LOJA=%Exp:cLoja% AND
			SE2.E2_FILIAL= %xfilial:SE2%
			AND SE2.%NotDel%
	EndSQL
	//Si existen retenciones l48xxxx = .T. - Si no l48xxxx sigue siendo .F.
	If (c40xxxxxxx)->Retencs > 0
			l48xxxx := .T.
	EndIf
	(c40xxxxxxx)->(Dbclosearea())

	If c1oxxxxx <> c4uxxxxx
		//Query busca si existe registro de Parcialidad inicial no marcada y/o no saldada
		BeginSQL Alias c41xxxxxxx
			SELECT COUNT(*) ParcIn
			FROM %Table:SE2% SE2
			WHERE SE2.E2_NUM=%Exp:cNumDoc% AND
			SE2.E2_PREFIXO=%Exp:cSerie% AND
			SE2.E2_PARCELA=%Exp:cParcIni% AND
			SE2.E2_TIPO=%Exp:cTipo% AND
			SE2.E2_FORNECE=%Exp:cProvr% AND
			SE2.E2_LOJA=%Exp:cLoja% AND
			SE2.E2_SALDO>%Exp:0% AND
			SE2.E2_OK=%Exp:''% AND
			SE2.E2_FILIAL= %xfilial:SE2%
			AND SE2.%NotDel%
		EndSQL
		//Si las encuentra y existen retenciones l46xxxxxx = .T. - Si no l46xxxxxx sigue siendo .F.
		If (c41xxxxxxx)->ParcIn > 0 .AND. l48xxxx
			l46xxxxxx := .T.
		Else
			//Query para buscar parcelas no marcadas entre la inicial y la seleccionada
			BeginSQL Alias cZxxxxxxxxx
				SELECT COUNT(*) ParcEnt
				FROM %Table:SE2% SE2
				WHERE SE2.E2_NUM=%Exp:cNumDoc% AND
				SE2.E2_PREFIXO=%Exp:cSerie% AND
				SE2.E2_PARCELA>%Exp:cParcIni% AND
				SE2.E2_PARCELA<%Exp:cParcela% AND
				SE2.E2_TIPO=%Exp:cTipo% AND
				SE2.E2_FORNECE=%Exp:cProvr% AND
				SE2.E2_LOJA=%Exp:cLoja% AND
				SE2.E2_SALDO>%Exp:0% AND
				SE2.E2_OK=%Exp:''% AND
				SE2.E2_FILIAL= %xfilial:SE2%
				AND SE2.%NotDel%
			EndSQL
			//Si las encuentra y existen retenciones l46xxxxxx = .T. - Si no l46xxxxxx sigue siendo .F.
			If (cZxxxxxxxxx)->ParcEnt > 0 .AND. l48xxxx
				l46xxxxxx := .T.
			Else
			//Query - busca parcelas marcadas posteriores a la seleccionada
				BeginSQL Alias cWxxxxxxxxxx
					SELECT COUNT(*) ParcPost
					FROM %Table:SE2% SE2
					WHERE SE2.E2_NUM=%Exp:cNumDoc% AND
					SE2.E2_PREFIXO=%Exp:cSerie% AND
					SE2.E2_PARCELA>%Exp:cParcela% AND
					SE2.E2_TIPO=%Exp:cTipo% AND
					SE2.E2_FORNECE=%Exp:cProvr% AND
					SE2.E2_LOJA=%Exp:cLoja% AND
					SE2.E2_SALDO>%Exp:0% AND
					SE2.E2_OK!=%Exp:''% AND
					SE2.E2_FILIAL= %xfilial:SE2%
					AND SE2.%NotDel%
				EndSQL
				//Si las encuentra y existen retenciones l46xxxxxx = .T. - Si no l46xxxxxx sigue siendo .F.
				If (cWxxxxxxxxxx)->ParcPost > 0 .AND. l48xxxx
					l46xxxxxx := .T.
				EndIf
				(cWxxxxxxxxxx)->(Dbclosearea())
			EndIf
			(cZxxxxxxxxx)->(Dbclosearea())
		EndIf
		(c41xxxxxxx)->(Dbclosearea())
	Else
		BeginSQL Alias c41xxxxxxx
			SELECT COUNT(*) ParcNoIn
			FROM %Table:SE2% SE2
			WHERE SE2.E2_NUM=%Exp:cNumDoc% AND
			SE2.E2_PREFIXO=%Exp:cSerie% AND
			SE2.E2_PARCELA!=%Exp:cParcIni% AND
			SE2.E2_TIPO=%Exp:cTipo% AND
			SE2.E2_FORNECE=%Exp:cProvr% AND
			SE2.E2_LOJA=%Exp:cLoja% AND
			SE2.E2_OK!=%Exp:''% AND
			SE2.E2_FILIAL= %xfilial:SE2%
			AND SE2.%NotDel%
		EndSQL
		If (c41xxxxxxx)->ParcNoIn > 0 .AND. l48xxxx
			l46xxxxxx := .T.
		EndIf
		(c41xxxxxxx)->(Dbclosearea())
	EndIf
RestArea(a10xx)
Return l46xxxxxx

/*/{Protheus.doc} FMxxxxxxx
	Función para generación de movimiento a FKs, retorna RECNO en SE5 para movimiento de tipo BA, VL
	@type Function
	@author oscar.lopez
	@since 14/11/2022
	@version 1.1
	@param c7pxxxx, caracter, Modelo a utilizar para generación de movimiento y relacion a FKs
	@param c52xxxxxx, caracter, Campos para generación de informacion en SE5
	@param a7pxxxxx, arreglo, Arreglo con información de campos para relación a FK2
	@param a4zxxxxx, arreglo, Arreglo con información de campos para relación a FK5
	@param a7qxxxxx, arreglo, Arreglo con información de campos para relación a FK6
	@return nSxx, numero, RECNO de movmiento BA VL en SE5 generado
	@example
		n14x := FMxxxxxxx(c7pxxxx, c52xxxxxx, a7pxxxxx, a4zxxxxx, a7qxxxxx)
	/*/
Function FMxxxxxxx(c7pxxxx, c52xxxxxx, a7pxxxxx, a4zxxxxx, a7qxxxxx)

	Local o3cxxx 	:= Nil
	Local o7qxxxx	:= Nil
	Local o7rxxxx	:= Nil
	Local o7sxxxx	:= Nil
	Local o7txxxx	:= Nil
	Local nSxx		:= 0
	Local nX		:= 0
	Local nY		:= 0
	Local a10xx		:= {}
	Local l7rxxxxx	:= .F.
	Local l7sxxxxx	:= .F.
	Local l7uxxxx	:= .T.
	Local c7vxxxx	:= ""
	Local c7txxxxx	:= ""

	Default c27xxxxxx	:= ""
	Default c52xxxxxx	:= ""
	Default c7pxxxx		:= ""
	Default a7pxxxxx	:= {}
	Default a4zxxxxx	:= {}
	Default a7qxxxxx	:= {}

	l7rxxxxx	:= (c7pxxxx == "FINM020")
	l7sxxxxx	:= (c7pxxxx == "FINM030")
	c7vxxxx		:= IIf(l7rxxxxx, "FK2", "FK5")

	If Empty(cCxxxxx)
		cCxxxxx := FINFKSID('FKA','FKA_IDPROC')
	Endif

	If  (l7rxxxxx .Or. l7sxxxxx) .And. !Empty(c52xxxxxx)
		a10xx := GetArea()
		//Carrego model de Bx Pagar
		o3cxxx := FWLoadModel(c7pxxxx)					//Model de Baja CxP # Model de Mov. Bco.
		o3cxxx:SetOperation( MODEL_OPERATION_INSERT )	//Inclusión
		o3cxxx:Activate()
		o3cxxx:SetValue( "MASTER", "E5_GRV"		, .T. )		//Habilita gravación de SE5
		o3cxxx:SetValue( "MASTER", "NOVOPROC"	, .F. )		//Nuevo proceso
		o3cxxx:SetValue( "MASTER", "IDPROC"	    , cCxxxxx )		//ID Processo

		//Sub Models utilizados en proceso
		o7txxxx  := o3cxxx:GetModel("FKADETAIL")
		o7rxxxx  := o3cxxx:GetModel("FK5DETAIL")
		If l7rxxxxx
			o7qxxxx  := o3cxxx:GetModel("FK2DETAIL")
			o7sxxxx  := o3cxxx:GetModel("FK6DETAIL")
		EndIf

		//Genera llave unica de FKA
		cIdOrigFK2	:= FWUUIDV4()
		o7txxxx:SetValue( 'FKA_IDORIG', cIdOrigFK2	)
		o7txxxx:SetValue( 'FKA_TABORI', c7vxxxx		)
		o7txxxx:SetValue( 'FKA_IDPROC', cCxxxxx		)

		If !Empty(a7pxxxxx)
			For nX := 1 To Len(a7pxxxxx)
				o7qxxxx:SetValue( a7pxxxxx[nX][1], a7pxxxxx[nX][2] )
			Next nX
		EndIf

		If !Empty(a4zxxxxx)
			For nX := 1 To Len(a4zxxxxx)
				o7rxxxx:SetValue( a4zxxxxx[nX][1], a4zxxxxx[nX][2] )
			Next nX
		EndIf

		If !Empty(a7qxxxxx)
			For nX := 1 To Len(a7qxxxxx)
				If !Empty(a7qxxxxx[nX]) .And. o7txxxx:SeekLine({{'FKA_TABORI',"FK2"}})
					If !o7sxxxx:IsEmpty()
						o7sxxxx:AddLine() //Inclui a quantidade de linhas necessárias
						o7sxxxx:GoLine( o7sxxxx:Length() ) //Vai para linha criada
					EndIf
					o7sxxxx:SetValue( "FK6_IDORIG", cIdOrigFK2)
					For nY := 1 To Len(a7qxxxxx[nX])
						o7sxxxx:SetValue( a7qxxxxx[nX][nY][1], a7qxxxxx[nX][nY][2] )
					Next nY
				EndIf
			Next nX
		EndIf

		//Informo que o model ativo é o da baixa (já carregado anteriormente0
		FWModelActive(o3cxxx)
		o3cxxx:SetValue( "MASTER", "E5_CAMPOS", c52xxxxxx ) //Seto os campos do SE5 que não estão nas FKs

		l7uxxxx := o3cxxx:VldData()
		If l7uxxxx
			o3cxxx:CommitData()
			nSxx := o3cxxx:GetValue( "MASTER", "E5_RECNO" )
			l7uxxxx := (nSxx>0) //Si pasa validaciones no es generado movimiento en SE5/FKs
		EndIf
		If !l7uxxxx
			c7txxxxx := IIf(l7rxxxxx, "M020VLD", "M030VLD")
			cLog := cValToChar(o3cxxx:GetErrorMessage()[4]) + ' - '
			cLog += cValToChar(o3cxxx:GetErrorMessage()[5]) + ' - '
			cLog += cValToChar(o3cxxx:GetErrorMessage()[6])
			o3cxxx:DeActivate()
			o3cxxx:Destroy()
			o3cxxx := NIL
			IIf(!IsBlind(), Help( ,,c7txxxxx,,cLog, 1, 0 ), ConOut(cLog))
			DisarmTransaction()
			Break
		EndIf
		o3cxxx:DeActivate()
		o3cxxx:Destroy()
		o3cxxx := NIL
		RestArea(a10xx)
	EndIf

Return nSxx

/*/{Protheus.doc} F1txxxxxxx
	Validación para suma como parte de Base ITF
	@type  Function
	@author oscar.lopez
	@since 15/11/2022
	@version 1.0
	@param c7uxxxxx, caracter, Llave de campos generados para movimiento de Orden de Pago
	@return n1nxxxxx, numero, Valor a sumar a base para cálculo de ITF
	@example
		n1nxxxxx += F1txxxxxxx(c7uxxxxx)
	/*/
Static Function F1txxxxxxx(c7uxxxxx)

	Local a10xx		:= GetArea()
	Local a7wxxxx	:= {}
	Local n1nxxxxx	:= 0
	Local l7vxxxxx	:= .F.

	DbSelectArea("SE5")
	a7wxxxx	:= SE5->(GetArea())
	SE5->(DbSetOrder(7)) //E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ
	SE5->(DbGoTop())
	SE5->(MsSeek(c7uxxxxx))
	While SE5->(!EoF()) .And. SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ) == c7uxxxxx
		If AllTrim(SE5->E5_TIPODOC) $ "MT|JR|DC|BA"
			l7vxxxxx := (l11xxxxx .And. FinProcITF( SE5->( RecNo() ),1 ) .and. lAxxxxxx(3,,SE5->E5_BANCO))//Comprueba si esta entrada debe componer la base de cálculo para el impuesto ITF
			n1nxxxxx += IIf(l7vxxxxx, SE5->E5_VALOR, 0)
		EndIf
		SE5->(DbSkip())
	EndDo
	SE5->(RestArea(a7wxxxx))
	RestArea(a10xx)

Return n1nxxxxx

/*/{Protheus.doc} F1uxxxxxxx
	Funcion que permite validar si un documento puede o no ser marcado.
	@type Function
	@author oscar.lopez
	@since 08/11/2023
	@version 1.0
	@return lOxx, logica, Verdadero si no se puede seleccionar, de lo contrario Falso
	@example
		F1uxxxxxxx()
	/*/
Function F1uxxxxxxx()
	Local lOxx := .F.
	lOxx := (SE2->E2_SALDO + SE2->E2_SDACRES <= 0)
	If cPaisLoc == "PER"
		lOxx := (!(AllTrim(SE2->E2_TIPO) $ "NF|NDP") .And. lOxx)
	EndIf
Return lOxx

/*/{Protheus.doc} F1vxxxxxxx
	Muestra la ventana para añadir certificados de tipo P relacionados a las OP del título
	@type Function
	@author oscar.lopez
	@since 09/11/2023
	@version version
	@param a1dxxxxxx, arreglo, Arreglo con los títulos seleccionados para buscar las OP relacionadas
	@return Nil
	@example
		F1vxxxxxxx(a1dxxxxxx)
	/*/
Function F1vxxxxxxx(a1dxxxxxx)
	Local a10xx		:= GetArea()
	Local c7yxxxx	:= GetNextAlias()
	Local o4xx		:= Nil
	Local o53xxxxxx	:= Nil
	Local o54xxxxxx	:= FWTemporaryTable():New(c7yxxxx)
	Local o27xx		:= FwDefSize():New(.F.)
	Local a7wxxxxx	:= {0, 0, (o27xx:aWindSize[3]*0.5)-20, (o27xx:aWindSize[4]*0.5)}
	Local a55xxxxxx	:= {}
	Local l7zxxxx	:= .F.

	Private a4axxxx		:= {}
	Private a1dxx		:= {}

	If F1wxxxxxxx(o54xxxxxx, c7yxxxx, a1dxxxxxx, a4axxxx, a1dxx, a55xxxxxx)
		DEFINE MSDIALOG o4xx TITLE STR0274 FROM 00,00 TO o27xx:aWindSize[3],o27xx:aWindSize[4] PIXEL //"Certificado de Percepción"
		o53xxxxxx := MsGetDados():New(a7wxxxxx[1], a7wxxxxx[2], a7wxxxxx[3], a7wxxxxx[4], 4, /*"LINHAOK"*/, /*"TUDOOK"*/, , , a55xxxxxx, , .F., 0, /*"FIELDOK"*/, /*"SUPERDEL"*/, , /*"DELOK"*/, o4xx)
		DEFINE SBUTTON FROM a7wxxxxx[3]+5,a7wxxxxx[4]-60 TYPE 13 ENABLE OF o4xx ACTION (Processa({|| l7zxxxx := F1yxxxxxxx(c7yxxxx, a4axxxx, a1dxx)}), IIf(l7zxxxx, o4xx:End(), ))
		DEFINE SBUTTON FROM a7wxxxxx[3]+5,a7wxxxxx[4]-30 TYPE 2 ENABLE OF o4xx ACTION (o4xx:End())
		ACTIVATE MSDIALOG o4xx CENTERED
	EndIf

	//Se elimina tabla temporal
	If o54xxxxxx <> Nil
		o54xxxxxx:Delete()
		o54xxxxxx := Nil
	EndIf
	RestArea(a10xx)
Return Nil

/*/{Protheus.doc} F1wxxxxxxx
	Creacion de tabla temporal con OPs relacioandas a títulos seleccionados.
	@type Function
	@author oscar.lopez
	@since 07/11/2023
	@version 1.0
	@param c7yxxxx, caracter, Nombre de tabla temporal
	@param a4axxxx, arreglo, Campos encabezado a1dxx
	@param a1dxx, arreglo, a1dxx con registros de MsGetDados
	@return lOxx, lógico, Retorna .T. si se encuentran registros, de lo contrario .F.
	@example
		F1wxxxxxxx(o54xxxxxx, c7yxxxx, a1dxxxxxx, a4axxxx, a1dxx, a55xxxxxx)
/*/
Function F1wxxxxxxx(o54xxxxxx, c7yxxxx, a1dxxxxxx, a4axxxx, a1dxx, a55xxxxxx)
	Local a10xx		:= GetArea()
	Local a1hxxxxx	:= SE2->(GetArea())
	Local a1gxxxxx	:= SA2->(GetArea())
	Local a1jxxxxx	:= SEK->(GetArea())
	Local a2jxxxxx	:= SFE->(GetArea())
	Local c80xxxx	:= FWxFilial("SEK")
	Local c81xxxx	:= FWxFilial("SA2")
	Local cFilSFE	:= FWxFilial("SFE")
	Local cNomProv	:= ""
	Local cNumCert	:= ""
	Local c28xx		:= Space(TamSX3("FE_NROCERT")[1])
	Local dFchCert	:= CToD("  /  /    ")
	Local a7yxxxxx	:= {}
	Local a7zxxxxx	:= {}
	Local a82xxxx	:= {"FE_FILIAL", "FE_SERIE", "FE_NFISCAL", "FE_PARCELA", "FE_FORNECE", "FE_LOJA", "EK_EMISSAO"}
	Local a83xxxx	:= {"FE_FILIAL", "FE_ESPECIE", "FE_SERIE", "FE_NFISCAL", "FE_PARCELA", "FE_FORNECE", "FE_LOJA", "EK_ORDPAGO", "EK_EMISSAO"}
	Local a80xxxxx	:= FWSX3Util():GetFieldStruct("FE_NROCERT")
	Local a81xxxxx	:= FWSX3Util():GetFieldStruct("FE_EMISSAO")
	Local a82xxxxx	:= FWSX3Util():GetFieldStruct("FE_ALIQ")
	Local a83xxxxx	:= FWSX3Util():GetFieldStruct("FE_VALIMP")
	Local nPercep	:= 0
	Local nImport	:= 0
	Local nItera 	:= 0
	Local nRecnoSFE	:= 0
	Local n3dxxx	:= 0
	Local n84xxxxx	:= 0
	Local lOxx		:= .F.

	AAdd(a7zxxxxx, {STR0275, "FE_FILIAL",	.F.})	//"Sucursal"
	AAdd(a7zxxxxx, {STR0276, "FE_ESPECIE",	.F.})	//"Tipo"
	AAdd(a7zxxxxx, {STR0277, "FE_NFISCAL",	.F.})	//"Número"
	AAdd(a7zxxxxx, {STR0278, "FE_SERIE",	.F.})	//"Serie"
	AAdd(a7zxxxxx, {STR0279, "FE_PARCELA",	.F.})	//"Parcialidad"
	AAdd(a7zxxxxx, {STR0054, "FE_FORNECE",	.F.})	//"Proveedor"
	AAdd(a7zxxxxx, {STR0055, "FE_LOJA",		.F.})	//"Tienda"
	AAdd(a7zxxxxx, {STR0056, "A2_NOME",		.F.})	//"Nombre"
	AAdd(a7zxxxxx, {STR0280, "E2_VALOR",	.F.})	//"Importe Total"
	AAdd(a7zxxxxx, {STR0281, "EK_VALOR",	.F.})	//"Importe Pagado"
	AAdd(a7zxxxxx, {STR0282, "EK_ORDPAGO",	.F.})	//"Orden de pago"
	AAdd(a7zxxxxx, {STR0283, "EK_EMISSAO",	.F.})	//"Fecha Orden de pago"
	AAdd(a7zxxxxx, {STR0284, "FE_NROCERT",	.T.})	//"Serie y Correlativo del Certificado"
	AAdd(a7zxxxxx, {STR0285, "FE_EMISSAO",	.T.})	//"Fecha Certificado"
	AAdd(a7zxxxxx, {STR0286, "FE_ALIQ",		.T.})	//"% Percepcion"
	AAdd(a7zxxxxx, {STR0287, "FE_VALIMP",	.T.})	//"Importe del Certificado"

	For nItera := 1 To Len(a7zxxxxx)
		AAdd(a7yxxxxx, FWSX3Util():GetFieldStruct( a7zxxxxx[nItera][2] ))
		If !Empty(a7zxxxxx[nItera][1])
			n3dxxx++
			AAdd(a4axxxx, {})
			AAdd(a4axxxx[n3dxxx], a7zxxxxx[nItera][1])								//Título
			AAdd(a4axxxx[n3dxxx], a7zxxxxx[nItera][2])								//Campo
			AAdd(a4axxxx[n3dxxx], GetSx3Cache( a7zxxxxx[nItera][2], "X3_PICTURE" ))	//Picture
			AAdd(a4axxxx[n3dxxx], GetSx3Cache( a7zxxxxx[nItera][2], "X3_TAMANHO" ))	//Tamaño
			AAdd(a4axxxx[n3dxxx], GetSx3Cache( a7zxxxxx[nItera][2], "X3_DECIMAL" ))	//Decimal
			AAdd(a4axxxx[n3dxxx], "")												//Validación
			AAdd(a4axxxx[n3dxxx], "")												//Reservado
			AAdd(a4axxxx[n3dxxx], GetSx3Cache( a7zxxxxx[nItera][2], "X3_TIPO" ))	//Tipo
			AAdd(a4axxxx[n3dxxx], "")												//Reservado
			AAdd(a4axxxx[n3dxxx], "")												//Reservado
		EndIf

		//Campos editables en grid
		If a7zxxxxx[nItera][3]
			AAdd(a55xxxxxx, a7zxxxxx[nItera][2])
		EndIf
	Next nItera

	AAdd(a7yxxxxx, {"NUMCERT",	a80xxxxx[2], a80xxxxx[3], a80xxxxx[4]})
	AAdd(a7yxxxxx, {"FCHCERT",	a81xxxxx[2], a81xxxxx[3], a81xxxxx[4]})
	AAdd(a7yxxxxx, {"PERCEP",	a82xxxxx[2], a82xxxxx[3], a82xxxxx[4]})
	AAdd(a7yxxxxx, {"IMPORTE",	a83xxxxx[2], a83xxxxx[3], a83xxxxx[4]})
	AAdd(a7yxxxxx, {"RECNOSFE",	"N", 10, 0})

	//Creación de tabla temporal
	o54xxxxxx:SetFields( a7yxxxxx )
	o54xxxxxx:AddIndex("I1", a82xxxx)
	o54xxxxxx:AddIndex("I2", a83xxxx)

	//Creación de la tabla
	o54xxxxxx:Create()

	(c7yxxxx)->(DbSetOrder(1))
	DbSelectArea("SE2")
	SE2->(DbSetOrder(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
	DbSelectArea("SFE")
	SFE->(DbSetOrder(2)) //FE_FILIAL+FE_ORDPAGO+FE_TIPO
	DbSelectArea("SEK")
	SEK->(DbSetOrder(6)) //EK_FILIAL+EK_PREFIXO+EK_NUM+EK_PARCELA+EK_TIPO+EK_FORNECE+EK_LOJA+EK_TIPODOC+EK_ORDPAGO
	DbSelectArea("SA2")
	SA2->(DbSetOrder(1)) //A2_FILIAL+A2_COD+A2_LOJA

	For nItera := 1 To Len(a1dxxxxxx)
		SE2->(MsGoTo(a1dxxxxxx[nItera][08]))
		If SE2->(IsMark("E2_OK",cUxxxxxx)) .And. AllTrim(SE2->E2_TIPO) $ "NF|NDP"
			If SEK->(MsSeek(c80xxxx+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA))
				While SEK->(!EoF()) .And. SEK->EK_FILIAL == c80xxxx .And. SEK->EK_PREFIXO == SE2->E2_PREFIXO .And. SEK->EK_NUM == SE2->E2_NUM .And. SEK->EK_PARCELA == SE2->E2_PARCELA;
						.And. SEK->EK_TIPO == SE2->E2_TIPO .And. SEK->EK_FORNECE == SE2->E2_FORNECE .And. SEK->EK_LOJA == SE2->E2_LOJA

					If SEK->EK_CANCEL
						SEK->(DbSkip())
						Loop
					EndIf
					If Empty(cNomProv) .Or. !(SA2->A2_COD == SEK->EK_FORNECE .And. SA2->A2_LOJA == SEK->EK_LOJA)
						SA2->(MsSeek(c81xxxx+SEK->EK_FORNECE+SEK->EK_LOJA))
						cNomProv := AllTrim(SA2->A2_NOME)
					EndIf
					cNumCert	:= c28xx
					dFchCert	:= CToD("  /  /    ")
					nPercep		:= 0
					nImport		:= 0
					nRecnoSFE	:= 0
					If SFE->(MsSeek(cFilSFE+SEK->EK_ORDPAGO +"P"))
						While SFE->(!EoF()) .And. SFE->FE_FILIAL == cFilSFE .And. SFE->FE_ORDPAGO == SEK->EK_ORDPAGO .And. SFE->FE_TIPO == "P"
							If SFE->FE_SERIE == SE2->E2_PREFIXO .And. SFE->FE_NFISCAL == SE2->E2_NUM .And. SFE->FE_PARCELA == SE2->E2_PARCELA;
									.And. SFE->FE_ESPECIE == SE2->E2_TIPO .And. SFE->FE_FORNECE == SEK->EK_FORNECE .And. SFE->FE_LOJA == SEK->EK_LOJA
								cNumCert	:= SFE->FE_NROCERT
								dFchCert	:= SFE->FE_EMISSAO
								nPercep		:= SFE->FE_ALIQ
								nImport		:= SFE->FE_VALIMP
								nRecnoSFE	:= SFE->(Recno())
								Exit
							EndIf
							SFE->(DbSkip())
						EndDo
					EndIf
					RecLock(c7yxxxx, .T.)
					(c7yxxxx)->FE_FILIAL	:= cFilSFE
					(c7yxxxx)->FE_ESPECIE	:= SE2->E2_TIPO
					(c7yxxxx)->FE_NFISCAL	:= SE2->E2_NUM
					(c7yxxxx)->FE_SERIE		:= SE2->E2_PREFIXO
					(c7yxxxx)->FE_PARCELA	:= SE2->E2_PARCELA
					(c7yxxxx)->FE_FORNECE	:= SE2->E2_FORNECE
					(c7yxxxx)->FE_LOJA		:= SE2->E2_LOJA
					(c7yxxxx)->A2_NOME		:= cNomProv
					(c7yxxxx)->E2_VALOR		:= SE2->E2_VALOR
					(c7yxxxx)->EK_VALOR		:= SEK->EK_VALOR
					(c7yxxxx)->EK_ORDPAGO	:= SEK->EK_ORDPAGO
					(c7yxxxx)->EK_EMISSAO	:= SEK->EK_EMISSAO
					(c7yxxxx)->FE_NROCERT	:= cNumCert
					(c7yxxxx)->FE_EMISSAO	:= dFchCert
					(c7yxxxx)->FE_ALIQ		:= nPercep
					(c7yxxxx)->FE_VALIMP	:= nImport
					//Validacion de cambios en certificado
					(c7yxxxx)->NUMCERT		:= cNumCert
					(c7yxxxx)->FCHCERT		:= dFchCert
					(c7yxxxx)->PERCEP		:= nPercep
					(c7yxxxx)->IMPORTE		:= nImport
					(c7yxxxx)->RECNOSFE		:= nRecnoSFE
					(c7yxxxx)->(MsUnlock())
					SEK->(DbSkip())
				EndDo
			EndIf
		EndIf
	Next nItera

	(c7yxxxx)->(DbGoTop())
	While (c7yxxxx)->(!EoF())
		AAdd(a1dxx, Array(n3dxxx+1))
		n84xxxxx++
		For nItera := 1 To Len(a4axxxx)
			a1dxx[n84xxxxx][nItera] := (c7yxxxx)->&(a4axxxx[nItera][2])
		Next nItera
		a1dxx[n84xxxxx][n3dxxx+1] := .F.
		(c7yxxxx)->(DbSkip())
	EndDo
	lOxx := (Len(a1dxx) > 0)
	SE2->(RestArea(a1hxxxxx))
	SEK->(RestArea(a1jxxxxx))
	SFE->(RestArea(a2jxxxxx))
	SA2->(RestArea(a1gxxxxx))
	RestArea(a10xx)
Return lOxx

/*/{Protheus.doc} F1yxxxxxxx
	Funcion para grabar certificado de percepción
	@type Function
	@author oscar.lopez
	@since 13/11/2023
	@version 1.0
	@param c7yxxxx, caracter, Nombre de tabla temporal
	@param a4axxxx, arreglo, Campos encabezado a1dxx
	@param a1dxx, arreglo, a1dxx con registros de MsGetDados
	@return l89xxxxx, lógico, .T. si se confirmó el grabado/actualizacion de los certificados, de lo contrario .F.
	@example
		F1yxxxxxxx(c7yxxxx, a4axxxx, a1dxx)
	/*/
Function F1yxxxxxxx(c7yxxxx, a4axxxx, a1dxx)
	Local nItera	:= 0
	Local c3exxx	:= ""
	Local cFilSFE	:= FWxFilial("SFE")
	Local n7xxx		:= GetSx3Cache("FE_NROCERT", "X3_DECIMAL")
	Local n84xxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'FE_FILIAL' })
	Local n85xxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'FE_ESPECIE' })
	Local n41xxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'FE_SERIE' })
	Local n86xxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'FE_NFISCAL' })
	Local n87xxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'FE_PARCELA' })
	Local n88xxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'FE_FORNECE' })
	Local n43xxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'FE_LOJA' })
	Local n3fxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'EK_ORDPAGO' })
	Local n89xxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'EK_EMISSAO' })
	Local n85xxxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'FE_NROCERT' })
	Local n86xxxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'FE_EMISSAO' })
	Local n87xxxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'FE_ALIQ' })
	Local n88xxxxx	:= AScan(a4axxxx, { |x| AllTrim(x[2]) == 'FE_VALIMP' })
	Local l89xxxxx	:= .T.
	Local l8axxxxx	:= .F.
	Local a2jxxxxx	:= SFE->(GetArea())

	DbSelectArea(c7yxxxx)
	(c7yxxxx)->(DbSetOrder(2))
	DbSelectArea("SFE")
	SFE->(DbSetOrder(2)) //FE_FILIAL+FE_ORDPAGO+FE_TIPO

	For nItera := 1 To Len(a1dxx)
		If !Empty(a1dxx[nItera][n85xxxxx]) .And. (Empty(a1dxx[nItera][n86xxxxx]) .Or. a1dxx[nItera][n87xxxxx]<=0 .Or. a1dxx[nItera][n88xxxxx]<=0)
			l89xxxxx := MsgYesNo( STR0288+CHR(13)+CHR(10)+STR0289 ) //"Existen registros con un Certificado informado..." # "¿Desea continuar?"
		EndIf
	Next nItera

	If l89xxxxx
		For nItera := 1 To Len(a1dxx)
			c3exxx := a1dxx[nItera][n84xxxx]
			c3exxx += a1dxx[nItera][n85xxxx]
			c3exxx += a1dxx[nItera][n41xxxx]
			c3exxx += a1dxx[nItera][n86xxxx]
			c3exxx += a1dxx[nItera][n87xxxx]
			c3exxx += a1dxx[nItera][n88xxxx]
			c3exxx += a1dxx[nItera][n43xxxx]
			c3exxx += a1dxx[nItera][n3fxxx]
			c3exxx += DToS(a1dxx[nItera][n89xxxx])
			If (c7yxxxx)->(MsSeek(c3exxx))
				l8axxxxx := ((c7yxxxx)->RECNOSFE==0)
				If !l8axxxxx
					If (a1dxx[nItera][n85xxxxx]==(c7yxxxx)->NUMCERT .And. a1dxx[nItera][n86xxxxx]==(c7yxxxx)->FCHCERT .And. ;
						a1dxx[nItera][n87xxxxx]==(c7yxxxx)->PERCEP .And. a1dxx[nItera][n88xxxxx]==(c7yxxxx)->IMPORTE)
						Loop
					Else
						SFE->(DbGoTo((c7yxxxx)->RECNOSFE))
					EndIf
				EndIf
				If (l8axxxxx .And. Empty(a1dxx[nItera][n85xxxxx])) .Or. (!Empty(a1dxx[nItera][n85xxxxx]) .And. ;
					(Empty(a1dxx[nItera][n86xxxxx]) .Or. a1dxx[nItera][n87xxxxx]<=0 .Or. a1dxx[nItera][n88xxxxx]<=0))
					Loop
				EndIf

				RecLock("SFE",l8axxxxx)
				If !l8axxxxx .And. Empty(a1dxx[nItera][n85xxxxx])
					SFE->(dbDelete())
					SFE->(MsUnlock())
				Else
					If l8axxxxx
						SFE->FE_FILIAL	:= cFilSFE
						SFE->FE_ESPECIE	:= (c7yxxxx)->FE_ESPECIE
						SFE->FE_FORNECE	:= (c7yxxxx)->FE_FORNECE
						SFE->FE_LOJA	:= (c7yxxxx)->FE_LOJA
						SFE->FE_TIPO	:= "P"
						SFE->FE_SERIE	:= (c7yxxxx)->FE_SERIE
						SFE->FE_NFISCAL	:= (c7yxxxx)->FE_NFISCAL
						SFE->FE_PARCELA	:= (c7yxxxx)->FE_PARCELA
						SFE->FE_ORDPAGO	:= (c7yxxxx)->EK_ORDPAGO
					EndIf
					SFE->FE_NROCERT	:= a1dxx[nItera][n85xxxxx]
					SFE->FE_EMISSAO	:= a1dxx[nItera][n86xxxxx]
					SFE->FE_ALIQ	:= a1dxx[nItera][n87xxxxx]
					SFE->FE_VALIMP	:= a1dxx[nItera][n88xxxxx]
					SFE->FE_VALBASE	:= NoRound((100*a1dxx[nItera][n88xxxxx])/a1dxx[nItera][n87xxxxx], n7xxx)
					SFE->(MsUnLock())
				EndIf
			EndIf
		Next nItera
	EndIf
	SFE->(RestArea(a2jxxxxx))
Return l89xxxxx

/*/{Protheus.doc} F1zxxxxxxx
	Determina último número de OP asignado y lo incrementa
	Si el consecutivo retornado por GetSxeNum() es más alto, asigna el determinado en esta función  
	@type  Static Function
	@author ARodriguez
	@since 22/08/2024
	@version 1.0
	@param c22xxxxx, c, Número de orden de pago
	@return c22xxxxx, c, Número de orden de pago
	@example
	c22xxxxx := F1zxxxxxxx(c22xxxxx)
/*/
Static Function F1zxxxxxxx(c22xxxxx)
	Local l8bxxxxx	:= (FwModeAccess("SEK",3) == "C")	// Tabla SEK compartida a nivel sucursal?
	Local n3gxxx    := GetSX3Cache("EK_ORDPAGO","X3_TAMANHO")
	Local c3xxxx	:= ""
	Local n36xxx	:= 1
	Local o29xx		:= Nil

	Default c22xxxxx	:= ""

	c3xxxx := " SELECT MAX(SEK.EK_ORDPAGO) ORDENPAG "
	c3xxxx += " FROM " + RetSqlName( "SEK" ) + " SEK "
	c3xxxx += " WHERE "
	If !l8bxxxxx
		c3xxxx += " SEK.EK_FILIAL = ? AND "
	EndIf
	c3xxxx += " SEK.D_E_L_E_T_ = ? "	
	
	c3xxxx := ChangeQuery(c3xxxx)
	o29xx := FwExecStatement():New(c3xxxx)
	If !l8bxxxxx
		o29xx:SetString(n36xxx++,xFilial("SEK"))
	EndIf
	o29xx:SetString(n36xxx++,' ')	

	cConsec := o29xx:ExecScalar("ORDENPAG") 
	If !Empty(cConsec)
		// Próximo número de OP
		If cPaisLoc == 'PAR'
			cConsec := Soma1(SubStr(cConsec,1,n3gxxx),n3gxxx)
		Else
			cConsec := Soma1(cConsec,n3gxxx)
		EndIf
		If c22xxxxx > cConsec
			// Si el asignado es mayor (SXE), forza consecutivo
			c22xxxxx := cConsec
		EndIF
	EndIf
	o29xx:Destroy()
	o29xx := Nil

Return c22xxxxx



/*/{Protheus.doc} CNxxxxxxx
    Verifica se existe retenção de IVA para o documento de entrada.
    @type Static Function
    @author alan.lunardi
    @since 09/06/2025
    @version 1.1
    @param nil
    @return n2cxxxx, numérico, valor da retenção de IVA encontrada (0 se não encontrado)
    @example n2cxxxx := CNxxxxxxx()
/*/
Static Function CNxxxxxxx()
	Local c3xxxx     := ""
	Local o29xx      := nil
	Local n2cxxxx 	 := 0

	c3xxxx := "SELECT SUM(SFE.FE_RETENC) AS TOTAL "
	c3xxxx += "FROM " + RetSqlName("SFE") + " SFE "
	c3xxxx += "WHERE FE_FILIAL = ? "
	c3xxxx += "	AND FE_FORNECE = ? "
	c3xxxx += "	AND FE_LOJA = ? "
	c3xxxx += "	AND FE_NFISCAL = ? "
	c3xxxx += "	AND FE_SERIE = ? "
	c3xxxx += "	AND FE_TIPO = ? "
	c3xxxx += "	AND SFE.D_E_L_E_T_= ? "
	c3xxxx := ChangeQuery(c3xxxx)

	o29xx := FwExecStatement():New(c3xxxx)
	o29xx:SetString(1,xFilial("SFE"))
	o29xx:SetString(2,SE2->E2_FORNECE)
	o29xx:SetString(3,SE2->E2_LOJA)
	o29xx:SetString(4,SE2->E2_NUM)
	o29xx:SetString(5,SE2->E2_PREFIXO)
	o29xx:SetString(6,'I')
	o29xx:SetString(7,' ')

	n2cxxxx := o29xx:ExecScalar("TOTAL") 

	o29xx:Destroy()
	o29xx := nil

Return n2cxxxx


/*/{Protheus.doc} SOxxxxxxx
   Verifica limites retencao IVA do Fornecedor - Especifico Paraguai
   @type Static Function
   @author e.tinti
   @since 07/08/2025
   @version 1.1
   @param aSEe - Array Ordens de Pago
   @param c2mxxxxx - Char Codigo Proveedor
   @param cKxxx - Char Loja Proveedor
	@return Nil
 */
Static Function SOxxxxxxx(a3xx, c2mxxxxx, cKxxx)
	Local nA, nX, nZ
	Local a2jxxxxx  := SFE->(GetArea())
	Local n8cxxxxx  := SuperGetMV("MV_VLRIVAT",.F.,0)
	Local n8dxxxxx  := SuperGetMV("MV_VLRIVAD",.F.,0)
	Local n8exxxxx  := SuperGetMV("MV_VLRIVAM",.F.,0)
	Local d78xxxxx  := LastDate(dDataBase)	
	Local d77xxxxx  := FirstDate(dDataBase)
	Local d8axxxx   := d77xxxxx
	Local n56xxxxxx := 0
	Local n57xxxxxx := 0
	Local n4hxxxxx  := 0
	Local n13xxx    := 0
	Local n8bxxxx   := 0
	Local l3hxxx    := .F.
	Local l3ixxx    := .T.
	Local a15x      := {}
	//Parametros
	Default a3xx     := {}
	Default c2mxxxxx := ""
	Default cKxxx    := ""

	n8bxxxx :=  CSxxxxxxx(a3xx,c2mxxxxx, cKxxx)
	For nX := 1 to Len(a3xx) //Ordens de Pago	
		For nZ := 1 To Len(a3xx[nX,1]) //Notas
			//Apenas o Fornecedor Corrente
			If a3xx[nX,1,nZ,_F8LXXXX] == c2mxxxxx .And. a3xx[nX,1,nZ,_L23X] == cKxxx 
				//Retenção do Fornecedor
				If l3ixxx 
					l3ixxx := .F.
					SFE->(DbSetOrder(3))
					SFE->(MsSeek(xFilial("SFE")+c2mxxxxx+cKxxx))
					//Pesquisa pela data 
					While !l3hxxx .And. d8axxxx <= d78xxxxx
						If SFE->(MsSeek(xFilial("SFE")+c2mxxxxx+cKxxx+DTOS(d8axxxx)))
							l3hxxx := .T.
						EndIf
						d8axxxx := d8axxxx+1
					EndDo
					If l3hxxx
						//Periodos Retencão do IVA
						While SFE->(!Eof()) .And. xFilial("SFE")+c2mxxxxx+cKxxx == SFE->FE_FILIAL+SFE->FE_FORNECE+SFE->FE_LOJA
							If SFE->FE_TIPO == "I" .And. SFE->FE_EMISSAO <= d78xxxxx
								If SFE->FE_EMISSAO == dDataBase
									n56xxxxxx := n56xxxxxx + SFE->FE_VALBASE //Soma Diario
								Endif	
								n57xxxxxx := n57xxxxxx + SFE->FE_VALBASE //Soma Mensal
							EndIf
							SFE->(DbSkip())
						EndDo
					EndIf
					RestArea(a2jxxxxx)
				Endif	
				//Soma Ret.IVA - _R3PXXX [14] 
				For nA := 1 To Len(a3xx[nX,1,nZ,_R3PXXX])
					If a3xx[nX,1,nZ,_R3PXXX,nA,4] > 0
						aAdd(a15x, {nX,1,nZ,_R3PXXX,nA}) //Salva posicão do array para validacao do limite
						n13xxx := Round((a3xx[nX,1,nZ,_R3PXXX,nA,3]),MsDecimais(a3xx[nX][1][nZ][4]))      
						n4hxxxxx += n13xxx 
					Endif
				Next nA
			Endif	
		Next nZ
	Next nX
	
	//Valida Limites do Fornecedor com a Ret. de IVA
	If Len(a15x) > 0 .And. !(n4hxxxxx >= n8cxxxxx .Or. (n56xxxxxx + n4hxxxxx) >= n8dxxxxx .Or. (n57xxxxxx + n4hxxxxx) >= n8exxxxx) .Or. n8bxxxx <= 0 
		For nA := 1 To Len(a15x) //Não Reter
			a3xx[a15x[nA,1],a15x[nA,2],a15x[nA,3],a15x[nA,4],a15x[nA,5],4] := 0
			a3xx[a15x[nA,1],a15x[nA,2],a15x[nA,3],a15x[nA,4],a15x[nA,5],6] := 0
		Next nA
	Endif

	//Clean Arrays
	FwFreeArray(a2jxxxxx)
	FwFreeArray(a15x)
Return Nil
/*/{Protheus.doc} L20xxxxxxx
Obtiene propiedades del diccionario de datos (SX3) para el campo inidicado.
@author Alfredo.Medrano
@since 24/11/2025
@version 1.0
@param c1txxx, caracter, Nombre del campo.
@return a8fxxxxx, array, Arreglo con contenido de la tabla SX3 para el campo.
@see (links_or_references)
/*/
Function L20xxxxxxx(c1txxx)
    Local a8fxxxxx := {}
    Default c1txxx := ""

    If !Empty(c1txxx)
        a8fxxxxx := {GetSX3Cache(c1txxx,"X3_PICTURE"), ; //1
        GetSX3Cache(c1txxx,"X3_TAMANHO"), ; //2
        GetSX3Cache(c1txxx,"X3_DECIMAL"), ; //3
        GetSX3Cache(c1txxx,"X3_VALID"), ;   //4
        GetSX3Cache(c1txxx,"X3_USADO"), ;   //5
        GetSX3Cache(c1txxx,"X3_TIPO"), ;    //6
        GetSX3Cache(c1txxx,"X3_CONTEXT"), ; //7
        GetSX3Cache(c1txxx,"X3_F3"), ;      //8
		GETSX3CACHE(c1txxx,"X3_ARQUIVO"), ; //9
		GETSX3CACHE(c1txxx,"X3_NIVEL"), ;   //10
		GETSX3CACHE(c1txxx,"X3_CBOX")}      //11
    EndIf
Return a8fxxxxx

/*/{Protheus.doc} CPxxxxxxx
Valida la existencia de los asientos contables de una orden de pago especifica.
@author luis.mata
@since 15/01/2026
@version 1.0
@param c22x, caracter, Asiento contable.
@param n28xxx, Numerico, numero de registro de la tabla SEK.
@return n1xx, Numerico, numero de registro de la tabla CT2.
@see (links_or_references)
/*/

Function CPxxxxxxx(c22x,n28xxx)
	Local a8gxxxxx := GetArea()	
	Local a8hxxxxx := CTL->(GetArea())
	Local a2axx    := {}
	Local nX       := 0
	Local n1xx     := 0
	Local c2bxx    := ""
	Local c3jxxx   := ""
	Local c8cxxxx  := ""
	Local c3kxxx   := ""
	Local c8dxxxx  := ""
	Local c8exxxx  := ""
	Local c3xxxx   := ""
	Local c2cxx    := ""
	Local o29xx    := Nil
	Local c4hxxxxxx	:= "SEK"

	DEFAULT c22x   := ""
	DEFAULT n28xxx   := 0

	CTL->(dbSetOrder(1)) 
	If CTL->(MsSeek(xFilial("CTL")+c22x))   
		c8cxxxx := Trim(CTL->CTL_KEY)
	EndIf

	If !Empty(c8cxxxx)
		a2axx := StrTokArr(c8cxxxx, "+")
		If Len(a2axx) > 0			
			c8exxxx := SubStr(c4hxxxxxx,2,2)
			c3jxxx  := RetSqlName(c4hxxxxxx)
			If c8exxxx $ a2axx[1]

				For nX := 1 To Len(a2axx) 
					c8dxxxx += a2axx[nX] + ", "
				Next 
				c8dxxxx += "R_E_C_N_O_"
				
				c3xxxx := " SELECT " + c8dxxxx
				c3xxxx += " FROM " + c3jxxx
				c3xxxx += " WHERE " + c8exxxx+"_F3ZXXX = ? AND R_E_C_N_O_ = ? AND  D_E_L_E_T_ = ? "
				c3xxxx := ChangeQuery(c3xxxx)

				o29xx := FwExecStatement():New(c3xxxx)
				o29xx:SetString(1, xFilial(c4hxxxxxx))
				o29xx:SetNumeric(2, n28xxx)
				o29xx:SetString(3, ' ')

				c2bxx := o29xx:OpenAlias()
				If (c2bxx)->(!Eof())
					For nX := 1 To Len(a2axx)
						c3kxxx += (c2bxx)->&(a2axx[nX])
					Next
					(c2bxx)->(DbSkip())
				EndIf
				o29xx:Destroy()
				(c2bxx)->(DbCloseArea())
				
				If !Empty(c3kxxx) .and. SEK->EK_TIPO  <> "NF"
				   c2cxx := DTOS(Min((c4hxxxxxx)->&(c8exxxx+"_E8MXXXX"),dDataBase))

					c3xxxx := " SELECT R_E_C_N_O_" 
					c3xxxx += " FROM " + RetSqlName("CT2")
					c3xxxx += " WHERE CT2_FILIAL = ? AND CT2_DATA >= ? AND CT2_KEY = ? AND CT2_LP = ? AND D_E_L_E_T_ = ? "
					c3xxxx := ChangeQuery(c3xxxx)
				
					o29xx := FwExecStatement():New(c3xxxx)
					o29xx:SetString(1, xFilial("CT2"))
					o29xx:SetString(2, c2cxx) //N�o processar toda a tabela (Lentidao muitos registros)		
					o29xx:SetString(3, c3kxxx)
					o29xx:SetString(4, c22x)			
					o29xx:SetString(5, ' ')

					c2bxx := o29xx:OpenAlias()
					While (c2bxx)->(!Eof())
						n1xx := (c2bxx)->R_E_C_N_O_
						(c2bxx)->(DbSkip())
					EndDo 
					o29xx:Destroy()
					(c2bxx)->(DbCloseArea())
				EndIf 

			EndIf
		EndIf
	EndIf

	RestArea(a8hxxxxx)
	RestArea(a8gxxxxx)  

Return (n1xx)

/*/{Protheus.doc} lSxxxxxxxxxx
   Actualiza las marcas de contabilidad posterior al borrado del asiento contable
   @type Static Function
   @author luis.mata
   @since 15/01/2026
   @version 1.0
   @param l1yxxxxx, 	logico,		Asientos activos
   @param c22xxxxx, 	Caracter,	numero Orden de Pago
   @param c1mxxxx, 		Caracter,	Filial SE5
   @param l2lxxxxxxx, 	logico,		Existe funcion FINXACTSE5()
	@return Nil
 */
Function lSxxxxxxxxxx(l1yxxxxx,c22xxxxx,c1mxxxx,l2lxxxxxxx)
Local a1wxxxxx	:= GetArea()
Local n8fxxxx	:= 0
Local c22x		:= ""
Local n28xxx 	:= 0
Local o14xxxxxx	:= Nil //Instancia reutilizable de FINM030 (movimientos NO FK2) para el desmarcado de _LA
Local o15xxxxxx	:= Nil //Instancia reutilizable de FINM020 (movimientos FK2) para el desmarcado de _LA

Default l1yxxxxx 	:= .F.
Default l2lxxxxxxx	:= .F.
Default c22xxxxx 	:= ""
Default c1mxxxx 	:= ""

	If l1yxxxxx 
		SEK->(DbSeek(xFilial("SEK")+c22xxxxx))
		While !SEK->(EOf()) .and.;
			SEK->EK_FILIAL == xFilial("SEK") .and.;
			SEK->EK_ORDPAGO == c22xxxxx .and.;
			SEK->EK_TIPO  <> "NF"
				n28xxx  := SEK->(RecNo())
				c22x   := '570'
				n8fxxxx := CPxxxxxxx(c22x,n28xxx)
			SEK->(DbSkip())			
		End

		If n8fxxxx == 0 
			SEK->(DbSetOrder(1))
			SEK->(DbSeek(xFilial("SEK")+c22xxxxx))
			DbSelectArea("SE5")
			SE5->(DbSetOrder(8)) //E5_FILIAL+E5_ORDREC+E5_SERREC
			If l2lxxxxxxx
				o14xxxxxx := FWLoadModel("FINM030") //Movimientos NO FK2
				o15xxxxxx := FWLoadModel("FINM020") //Movimientos FK2
			EndIf
			Do while xFilial() == SEK->EK_FILIAL .And. c22xxxxx==SEK->EK_ORDPAGO.AND.SEK->(!EOF())
				RecLock("SEK",.F.)
				Replace SEK->EK_LA With ""
				MsUnLock()
				//Actualiza SE5
				If l2lxxxxxxx
					SE5->(MsSeek(xFilial("SE5") + SEK->EK_ORDPAGO))
					Do while SE5->(!EOF()) .And. SE5->E5_FILIAL == c1mxxxx .And. SE5->E5_ORDREC == SEK->EK_ORDPAGO
						RecLock("SE5",.F.)
						Replace SE5->E5_LA With ""
						MsUnLock()
						FINXACTSE5(.F., o14xxxxxx, o15xxxxxx)
						SE5->(DbSkip())
					EndDo
					
				EndIf	
				SEK->(DbSkip())
			Enddo
			If l2lxxxxxxx
				o14xxxxxx:Destroy()
				o14xxxxxx := Nil
				o15xxxxxx:Destroy()
				o15xxxxxx := Nil
			EndIf
		EndIf
	EndIf	

	RestArea(a1wxxxxx)	

Return .T.

/*/{Protheus.doc} CQxxxxxxx
    Devuelve el valor del cambio al retener el IVA del documento
    @type Static Function
    @author Eduardo Arévalo
    @since 10/06/2026
    @version 1.3
    @param c6bxxxx, caracter, Filial del documento
	@param c2mxxxxx, caracter, Código de proveedor del documento		
	@param cKxxx, caracter, Código de tienda del documento
	@param c1cx, caracter, Número del documento		
	@param c8ixxxxx, caracter, Prefijo del documento	
    @param c22xxxxx	, caracter, Orden de pago del documento
	@param c1vxx, caracter, Tipo del documento (NF, NC, etc)	
	@param c1pxxxxx, caracter, Tipo de documento (TB, etc)
	@param c8gxxxx, caracter, Indicador de cancelado (F o T)

    @return n8hxxxx, numérico, Devuelve el valor del cambio al retener el IVA del documento (0 sí no encontro)
    @example n8hxxxx := CQxxxxxxx(xFilial("SFE"), SFE->FE_FORNECE, SFE->FE_LOJA, SFE->FE_NFISCAL, SFE->FE_SERIE, SFE->FE_ORDPAGO, 'NF', 'TB', 'F'))
/*/
Static Function CQxxxxxxx(c6bxxxx, c2mxxxxx, cKxxx, c1cx, c8ixxxxx, c22xxxxx, c1vxx, c1pxxxxx, c8gxxxx)
    Local c3xxxx     := ""
    Local o29xx      := nil
    Local n8hxxxx    := 0
    Default c6bxxxx  := ''
	Default c2mxxxxx := ''
	Default cKxxx    := ''
	Default c1cx     := ''
    Default c8ixxxxx := ''
	Default c22xxxxx := ''
	Default c1vxx    := ''
	Default c1pxxxxx := ''
	Default c8gxxxx   := ''	

    c3xxxx := "SELECT SEK.EK_TXMOE02 AS CAMBIO "
    c3xxxx += "FROM " + RetSqlName("SEK") + " SEK "  
    c3xxxx += "WHERE SEK.EK_FILIAL   = ? "
    c3xxxx += "  AND SEK.EK_FORNECE  = ? "
    c3xxxx += "  AND SEK.EK_LOJA     = ? "
    c3xxxx += "  AND SEK.EK_NUM      = ? "
    c3xxxx += "  AND SEK.EK_PREFIXO  = ? "
	c3xxxx += "  AND SEK.EK_ORDPAGO  = ? "
    c3xxxx += "  AND SEK.EK_TIPO     = ? "
    c3xxxx += "  AND SEK.EK_TIPODOC  = ? "
	c3xxxx += "  AND SEK.EK_CANCEL   = ? "
    c3xxxx += "  AND SEK.D_E_L_E_T_  = ? "

    c3xxxx := ChangeQuery(c3xxxx)

    o29xx := FwExecStatement():New(c3xxxx)

    o29xx:SetString(1,c6bxxxx)		// FE_FILIAL
    o29xx:SetString(2, c2mxxxxx)	// FE_FORNECE
    o29xx:SetString(3, cKxxx)		// FE_LOJA
    o29xx:SetString(4, c1cx)		// FE_NFISCAL
    o29xx:SetString(5, c8ixxxxx)	// FE_SERIE
	o29xx:SetString(6, c22xxxxx)	// FE_ORDPAGO
    o29xx:SetString(7, c1vxx)		// EK_TIPO
    o29xx:SetString(8, c1pxxxxx)	// EK_TIPODOC
	o29xx:SetString(9, c8gxxxx)		// EK_CANCEL  
    o29xx:SetString(10, ' ')		// SEK.D_E_L_E_T_

    n8hxxxx := o29xx:ExecScalar("CAMBIO")

    o29xx:Destroy()
    o29xx := nil

Return n8hxxxx

/*/{Protheus.doc} CRxxxxxxx
    Devuelve el valor total retenido del IVA del documento actual
    @type Static Function
    @author Eduardo Arévalo
    @since 10/06/2026
    @version 1.3
    @param c6bxxxx, caracter, Filial del documento
	@param c2mxxxxx, caracter, Código de proveedor del documento	
	@param cKxxx, caracter, Código de tienda del documento
	@param c1cx, caracter, Número del documento
	@param c8ixxxxx, caracter, Prefijo del documento
	@param n18xxx, number, Indicador de moneda (1 para moneda local, otro valor para moneda extranjera)
		
    @return n8ixxxx, numérico, valor total retenido del IVA del documento actual (0 si no hubo retención).
    @example n8ixxxx := CRxxxxxxx(SF1->F1_FILIAL, SF1->F1_FORNECE, SF1->F1_LOJA, SF1->F1_DOC, SF1->F1_SERIE, SF1->F1_MOEDA)
/*/
Static Function CRxxxxxxx(c6bxxxx, c2mxxxxx, cKxxx, c1cx, c8ixxxxx, n18xxx)
    Local n8ixxxx    := 0
	Local c2jxxxxxx  := ""
	Local a8gxxxxx	 := GetArea()
	Default c6bxxxx  := ''
	Default c2mxxxxx := ''
	Default cKxxx    := ''
	Default c1cx     := ''	
	Default c8ixxxxx := ''	
    Default n18xxx  := 0
    SFE->(dbSetOrder(4))
		If SFE->(dbSeek(c6bxxxx+c2mxxxxx+cKxxx+c1cx+c8ixxxxx+"I"))
			c2jxxxxxx := xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE
			While !SFE->(Eof()) .And. c2jxxxxxx == SFE->FE_FILIAL+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE
				If SFE->FE_TIPO =="I" .and. SFE->FE_RETENC > 0 .and. EMPTY(SFE->FE_DTESTOR)
				   If n18xxx == 1
					  n8ixxxx += SFE->FE_RETENC
                   Else
				      n8ixxxx += SFE->FE_RETENC/CQxxxxxxx(xFilial("SFE"), SFE->FE_FORNECE, SFE->FE_LOJA, SFE->FE_NFISCAL, SFE->FE_SERIE, SFE->FE_ORDPAGO, 'NF', 'TB', 'F')
				   Endif	  
				EndIf
				SFE->(dbSkip())
			End		
		EndIf
	RestArea(a8gxxxxx)
	FwFreeArray(a8gxxxxx) 
Return n8ixxxx				

/*/{Protheus.doc} CSxxxxxxx
    Calcula que el valor de la retención no sea negativa.
    @type Static Function
    @author Eduardo Arévalo
    @since 20/07/2026
    @version 1.0
    @param a3xx, array, Array de registros de pago/documento
	@param c2mxxxxx, Codigo del proveedor
	@param cKxxx, Codigo de la tienda
    @return n8jxxxx, numeric, total acumulado de retención del IVA
    @example n8jxxxx := CSxxxxxxx(a3xx,c2mxxxxx, cKxxx)
*/
Static Function CSxxxxxxx(a3xx,c2mxxxxx, cKxxx)
Local n8jxxxx := 0
Local n1tx := 0
Local nX := 0
Local n13xxx := 0

Default c2mxxxxx := ""
Default cKxxx    := ""
Default a3xx  := {}	

For nX := 1 to Len(a3xx) //Ordens de Pago	
	For n1tx := 1 To Len(a3xx[nX,1]) //Notas
		If a3xx[nX,1,n1tx,_F8LXXXX] == c2mxxxxx .And. a3xx[nX,1,n1tx,_L23X] == cKxxx 	       
        	n13xxx := a3xx[nX,1,n1tx,_P2JXX]
	    	If (a3xx[nX,1,n1tx,_T24X] $ MVPAGANT + "/" + MV_CPNEG)
       	      n13xxx := n13xxx * -1
      	   Endif
           n8jxxxx += n13xxx
		Endif  
	Next n1tx
Next nX	

Return n8jxxxx

/*/{Protheus.doc} F21xxxxxxx
Define se o titulo do SE2 pode ser listado na Orden de Pago (PAR).
@type function
@author Marcos Antonio Sanches
@since 06/10/2026
@version 1.0
@param [d3lxxx], date, E2_DATALIB do titulo
@param [nYxxxx], numeric, E2_SALDO do titulo
@param [n8jxxxxx], numeric, E2_SDACRES do titulo
@param [n8kxxxxx], numeric, E2_SDDECRE do titulo
@param [n18xxx], numeric, E2_MOEDA do titulo
@param [d3mxxx], date, E2_EMIS1 do titulo (data da conversao para a moeda 1)
@param [nIxxxxxx], numeric, valor de MV_VLMINPG em moeda 1 (padrao 0)
@return logical, .T. se o titulo deve ser listado; .F. se exige liberacao
@see F0xxxxxx
@obs Usada na expressao de filtro do browse quando MV_CTLIPAG = .T. (por isso
Function e nao Static Function); os campos do SE2 chegam por parametro. Lista o
titulo com E2_DATALIB preenchida ou cujo saldo, convertido para a moeda 1, seja
menor ou igual a MV_VLMINPG.
/*/
Function F21xxxxxxx(d3lxxx, nYxxxx, n8jxxxxx, n8kxxxxx, n18xxx, d3mxxx, nIxxxxxx)
Local lOxx		:= .T.
Local n58xxxxxx	:= 0
Local n8lxxxxx	:= 0
Local n8kxxxx	:= MsDecimais(1)

Default d3lxxx	:= CToD("")
Default nYxxxx	:= 0
Default n8jxxxxx:= 0
Default n8kxxxxx:= 0
Default n18xxx	:= 1
Default d3mxxx	:= CToD("")
Default nIxxxxxx:= 0

If Empty(d3lxxx)
	n58xxxxxx := nYxxxx + n8jxxxxx - n8kxxxxx
	If n18xxx <> 1
		n8lxxxxx := xMoeda(n58xxxxxx, n18xxx, 1, d3mxxx, n8kxxxx)
	Else
		n8lxxxxx := n58xxxxxx
	EndIf
	If n8lxxxxx > nIxxxxxx
		lOxx := .F.
	EndIf
EndIf

Return lOxx

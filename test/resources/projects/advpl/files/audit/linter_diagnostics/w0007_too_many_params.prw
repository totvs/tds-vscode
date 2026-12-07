// Do not submit this file to the repository if any corrections are made.
// Chamadas com um argumento a mais que o maximo de funcoes nativas nao variadicas: cada uma deve
// gerar W0007 "Too many parameters calling <funcao>". Origem de cada funcao em comentario:
// funcao nativa (classe tFunction) - <arquivo>:<linha>, assinatura e maximo de parametros
// (metade do tamanho da assinatura, tFunction::staticCheckParms: retorna 1 quando a chamada tem
// mais argumentos que o maximo e a funcao nao e variadica).
// Mesma lista de w0008_too_few_params.prw, sem as funcoes variadicas (isVariadic() retorna True).
// Fora da lista: funcoes de uso restrito (C9909), exclusivas de TLPP (C9908), com nome tratado a
// parte em advyacc.cpp, cujo nome e palavra reservada do lexer e as definidas pela gramatica
// (argumentos a mais nao casam com a regra e geram C2003).
Function W0007()
	Local cText := DToS(Date(), 1)           // W0007: too many parameters calling DTOS

	ctod(Nil, Nil, Nil)                        // W0007 (max. 2, "CRCO"): advpl/advpldatetime.inl:6
	dtoc(Nil, Nil, Nil)                        // W0007 (max. 2, "DRCO"): advpl/advpldatetime.inl:33
	dtos(Nil, Nil)                             // W0007 (max. 1, "DR"): advpl/advpldatetime.inl:116
	dt2dbl(Nil, Nil)                           // W0007 (max. 1, "CR"): advpl/advpldatetime.inl:135
	dbl2dt(Nil, Nil)                           // W0007 (max. 1, "NR"): advpl/advpldatetime.inl:187
	gettimestamp(Nil, Nil, Nil)                // W0007 (max. 2, "DRAO"): advpl/advpldatetime.inl:214
	day(Nil, Nil)                              // W0007 (max. 1, "DR"): advpl/advpldatetime.inl:259
	month(Nil, Nil)                            // W0007 (max. 1, "DR"): advpl/advpldatetime.inl:279
	year(Nil, Nil)                             // W0007 (max. 1, "DR"): advpl/advpldatetime.inl:299
	cmonth(Nil, Nil)                           // W0007 (max. 1, "DR"): advpl/advpldatetime.inl:324
	dow(Nil, Nil)                              // W0007 (max. 1, "DR"): advpl/advpldatetime.inl:405
	cdow(Nil, Nil)                             // W0007 (max. 1, "DR"): advpl/advpldatetime.inl:438
	unixms2dt(Nil, Nil)                        // W0007 (max. 1, "NR"): advpl/advpldatetime.inl:665
	elaptime(Nil, Nil, Nil)                    // W0007 (max. 2, "CRCR"): advpl/advpldatetime.inl:698
	LS_GetLicense(Nil, Nil, Nil)               // W0007 (max. 2, "NRLO"): advpl/advpllicense.inl:15
	VarIsUID(Nil, Nil)                         // W0007 (max. 1, "CR"): advpl/advpllicense.inl:2230
	VarGetXA(Nil, Nil, Nil, Nil, Nil)          // W0007 (max. 4, "CR*RBOLO"): advpl/advpllicense.inl:4081
	mqconnect(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRCRNRNRNR"): advpl/advplmq.inl:15
	mqdisconnect(Nil, Nil, Nil, Nil)           // W0007 (max. 3, "NRNRNR"): advpl/advplmq.inl:51
	mqopen(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 7, "NRCRNRNRNRNRCO"): advpl/advplmq.inl:84
	mqclose(Nil, Nil, Nil, Nil, Nil, Nil)      // W0007 (max. 5, "NRNRNRNRNR"): advpl/advplmq.inl:123
	mqget(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 8, "NRNRNRNRNRCRNRCO"): advpl/advplmq.inl:156
	mqput(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 7, "NRNRNRNRNRCRCO"): advpl/advplmq.inl:195
	_VTOut(Nil, Nil)                           // W0007 (max. 1, "CR"): advpl/apliservers.hpp:1456
	_VTReadBytes(Nil, Nil, Nil, Nil)           // W0007 (max. 3, "NRNRNR"): advpl/apliservers.hpp:1486
	makedir(Nil, Nil, Nil, Nil)                // W0007 (max. 3, "CRNOLO"): advpl/arqdirfuncs.inl:24
	dirremove(Nil, Nil, Nil, Nil)              // W0007 (max. 3, "CRNOLO"): advpl/arqdirfuncs.inl:64
	CpyS2Tex(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRCRLO"): advpl/arqdirfuncs.inl:194
	CpyS2TW(Nil, Nil, Nil, Nil)                // W0007 (max. 3, "CRLOLO"): advpl/arqdirfuncs.inl:290
	CpyF2Web(Nil, Nil, Nil, Nil, Nil, Nil)     // W0007 (max. 5, "CRLOLOLOLO"): advpl/arqdirfuncs.inl:330
	CpyT2S(Nil, Nil, Nil, Nil, Nil, Nil)       // W0007 (max. 5, "CRCRLOLONO"): advpl/arqdirfuncs.inl:476
	CpyS2T(Nil, Nil, Nil, Nil, Nil, Nil)       // W0007 (max. 5, "CRCRLOLONO"): advpl/arqdirfuncs.inl:591
	frename(Nil, Nil, Nil, Nil, Nil)           // W0007 (max. 4, "CRCRNOLO"): advpl/arqdirfuncs.inl:764
	frenameex(Nil, Nil, Nil, Nil)              // W0007 (max. 3, "CRCRNO"): advpl/arqdirfuncs.inl:808
	fcreate(Nil, Nil, Nil, Nil, Nil)           // W0007 (max. 4, "CRNONOLO"): advpl/arqdirfuncs.inl:856
	ferase(Nil, Nil, Nil, Nil)                 // W0007 (max. 3, "CRNOLO"): advpl/arqdirfuncs.inl:946
	file(Nil, Nil, Nil, Nil)                   // W0007 (max. 3, "CRNOLO"): advpl/arqdirfuncs.inl:1045
	fopen(Nil, Nil, Nil, Nil, Nil)             // W0007 (max. 4, "CRNONOLO"): advpl/arqdirfuncs.inl:1141
	fopenPort(Nil, Nil, Nil, Nil, Nil)         // W0007 (max. 4, "CRCRNOLO"): advpl/arqdirfuncs.inl:1227
	fseek(Nil, Nil, Nil, Nil)                  // W0007 (max. 3, "NRNRNO"): advpl/arqdirfuncs.inl:1319
	directory(Nil, Nil, Nil, Nil, Nil, Nil)    // W0007 (max. 5, "CRCONOLONO"): advpl/arqdirfuncs.inl:1342
	memowrite(Nil, Nil, Nil)                   // W0007 (max. 2, "CRCR"): advpl/arqdirfuncs.inl:1685
	memoread(Nil, Nil, Nil)                    // W0007 (max. 2, "CRLO"): advpl/arqdirfuncs.inl:1724
	memoline(Nil, Nil, Nil, Nil, Nil, Nil)     // W0007 (max. 5, "CRNONONOLO"): advpl/arqdirfuncs.inl:1770
	mlcount(Nil, Nil, Nil, Nil, Nil)           // W0007 (max. 4, "CRNONOLO"): advpl/arqdirfuncs.inl:1836
	fread(Nil, Nil, Nil, Nil)                  // W0007 (max. 3, "NRCRNR"): advpl/arqdirfuncs.inl:1893
	freadstr(Nil, Nil, Nil)                    // W0007 (max. 2, "NRNR"): advpl/arqdirfuncs.inl:1936
	freadln(Nil, Nil, Nil)                     // W0007 (max. 2, "NRNR"): advpl/arqdirfuncs.inl:1965
	fwrite(Nil, Nil, Nil, Nil)                 // W0007 (max. 3, "NRCRNO"): advpl/arqdirfuncs.inl:2003
	mscompress(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "*RCOCOLO"): advpl/arqdirfuncs.inl:2050
	msdecomp(Nil, Nil, Nil, Nil, Nil, Nil)     // W0007 (max. 5, "CRCOCONOLO"): advpl/arqdirfuncs.inl:2231
	SplitPath(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCOCOCOCOLO"): advpl/arqdirfuncs.inl:2327
	crccalc(Nil, Nil, Nil, Nil)                // W0007 (max. 3, "NRCRCO"): advpl/arqdirfuncs.inl:2388
	mscrc32(Nil, Nil)                          // W0007 (max. 1, "CR"): advpl/arqdirfuncs.inl:2472
	mscrc32str(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/arqdirfuncs.inl:2495
	chmod(Nil, Nil, Nil, Nil, Nil)             // W0007 (max. 4, "CRNRNOLO"): advpl/arqdirfuncs.inl:2519
	GzStrComp(Nil, Nil, Nil, Nil)              // W0007 (max. 3, "CRCRNR"): advpl/arqdirfuncs.inl:2558
	GzStrDecomp(Nil, Nil, Nil, Nil)            // W0007 (max. 3, "CRNRCR"): advpl/arqdirfuncs.inl:2592
	gzcompress(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRCOLO"): advpl/arqdirfuncs.inl:2620
	gzdecomp(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRCRLO"): advpl/arqdirfuncs.inl:2672
	TarCompress(Nil, Nil, Nil, Nil)            // W0007 (max. 3, "ARCRLO"): advpl/arqdirfuncs.inl:2720
	tardecomp(Nil, Nil, Nil, Nil, Nil)         // W0007 (max. 4, "CRCRNOLO"): advpl/arqdirfuncs.inl:2799
	FListZip(Nil, Nil, Nil, Nil, Nil)          // W0007 (max. 4, "CRNOCOLO"): advpl/arqdirfuncs.inl:2872
	FUnZip(Nil, Nil, Nil, Nil, Nil)            // W0007 (max. 4, "CRCRCOLO"): advpl/arqdirfuncs.inl:2951
	FZip(Nil, Nil, Nil, Nil, Nil, Nil)         // W0007 (max. 5, "CRARCOCOLO"): advpl/arqdirfuncs.inl:3035
	aadd(Nil, Nil, Nil)                        // W0007 (max. 2, "AR*R"): advpl/arrayfuncs.inl:5
	aclone(Nil, Nil)                           // W0007 (max. 1, "*R"): advpl/arrayfuncs.inl:53
	adel(Nil, Nil, Nil)                        // W0007 (max. 2, "ARNR"): advpl/arrayfuncs.inl:79
	ains(Nil, Nil, Nil)                        // W0007 (max. 2, "ARNR"): advpl/arrayfuncs.inl:115
	afill(Nil, Nil, Nil, Nil, Nil)             // W0007 (max. 4, "AR*RNONO"): advpl/arrayfuncs.inl:154
	acopy(Nil, Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 5, "ARARNONONO"): advpl/arrayfuncs.inl:196
	ascan(Nil, Nil, Nil, Nil, Nil)             // W0007 (max. 4, "*R*RNONO"): advpl/arrayfuncs.inl:326
	ascanx(Nil, Nil, Nil, Nil, Nil)            // W0007 (max. 4, "*R*RNONO"): advpl/arrayfuncs.inl:460
	asize(Nil, Nil, Nil)                       // W0007 (max. 2, "ARNR"): advpl/arrayfuncs.inl:542
	aeval(Nil, Nil, Nil, Nil, Nil)             // W0007 (max. 4, "ARBRNONO"): advpl/arrayfuncs.inl:572
	asort(Nil, Nil, Nil, Nil, Nil)             // W0007 (max. 4, "*RNONOBO"): advpl/arrayfuncs.inl:768
	atail(Nil, Nil)                            // W0007 (max. 1, "AR"): advpl/arrayfuncs.inl:1020
	VarNToArr(Nil, Nil, Nil)                   // W0007 (max. 2, "CRNR"): advpl/arrayfuncs.inl:1042
	PropRef(Nil, Nil, Nil)                     // W0007 (max. 2, "CRCR"): advpl/arrayfuncs.inl:1108
	VarRef(Nil, Nil, Nil)                      // W0007 (max. 2, "*R*R"): advpl/arrayfuncs.inl:1170
	VarUnref(Nil, Nil)                         // W0007 (max. 1, "CR"): advpl/arrayfuncs.inl:1306
	aadd4glrec(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "ARORCR"): advpl/arrayfuncs.inl:1390
	atohm(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 17, "ARNONONONONONONONONONONONONONONONO"): advpl/arrayfuncs.inl:2055
	hmadd(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 18, "ORARNONONONONONONONONONONONONONONONO"): advpl/arrayfuncs.inl:2070
	hmkey(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 17, "ARNONONONONONONONONONONONONONONONO"): advpl/arrayfuncs.inl:2097
	hmget(Nil, Nil, Nil, Nil)                  // W0007 (max. 3, "OR*R*R"): advpl/arrayfuncs.inl:2112
	hmset(Nil, Nil, Nil, Nil)                  // W0007 (max. 3, "OR*R*R"): advpl/arrayfuncs.inl:2136
	hmcount(Nil, Nil)                          // W0007 (max. 1, "OR"): advpl/arrayfuncs.inl:2166
	hmdel(Nil, Nil, Nil)                       // W0007 (max. 2, "OR*R"): advpl/arrayfuncs.inl:2190
	hmlist(Nil, Nil, Nil, Nil)                 // W0007 (max. 3, "OR*RNO"): advpl/arrayfuncs.inl:2218
	hmclean(Nil, Nil)                          // W0007 (max. 1, "OR"): advpl/arrayfuncs.inl:2248
	hmsetn(Nil, Nil, Nil, Nil)                 // W0007 (max. 3, "ORNRNR"): advpl/arrayfuncs.inl:2269
	hmgetn(Nil, Nil, Nil, Nil)                 // W0007 (max. 3, "ORNRNR"): advpl/arrayfuncs.inl:2304
	BTVCanOpen(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCO"): advpl/btrieve.inl:9
	BTVCreateDDFs(Nil, Nil, Nil)               // W0007 (max. 2, "ARCR"): advpl/btrieve.inl:92
	BTVDropFileIdxs(Nil, Nil)                  // W0007 (max. 1, "CR"): advpl/btrieve.inl:205
	CTreeDelInt(Nil, Nil)                      // W0007 (max. 1, "CR"): advpl/ctreefair.inl:55
	CTUpdateIntName(Nil, Nil)                  // W0007 (max. 1, "CR"): advpl/ctreefair.inl:107
	CTDelFileIdxs(Nil, Nil, Nil)               // W0007 (max. 2, "CRLO"): advpl/ctreefair.inl:185
	SPF_Insert(Nil, Nil, Nil, Nil, Nil, Nil)   // W0007 (max. 5, "CRCRCOCOCR"): advpl/ctreefair.inl:259
	SPF_Seek(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRCRNR"): advpl/ctreefair.inl:319
	SPF_Update(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRNRCRCOCOCR"): advpl/ctreefair.inl:355
	SPF_Delete(Nil, Nil, Nil)                  // W0007 (max. 2, "CRNR"): advpl/ctreefair.inl:439
	SPF_GetFields(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRNRCOCOCOCO"): advpl/ctreefair.inl:481
	SPF_Close(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/ctreefair.inl:575
	SPF_GoTop(Nil, Nil, Nil)                   // W0007 (max. 2, "CRNR"): advpl/ctreefair.inl:640
	SPF_Skip(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRNRNR"): advpl/ctreefair.inl:682
	SPF_CanOpen(Nil, Nil)                      // W0007 (max. 1, "CR"): advpl/ctreefair.inl:724
	SPF_RecCount(Nil, Nil, Nil)                // W0007 (max. 2, "CRNR"): advpl/ctreefair.inl:754
	CTCanOpen(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/ctreefair.inl:801
	SPF_CopyTo(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCR"): advpl/ctreefair.inl:916
	CTMemFileDiff(Nil, Nil, Nil)               // W0007 (max. 2, "CRCO"): advpl/ctreefair.inl:992
	ax_exprvalid(Nil, Nil)                     // W0007 (max. 1, "CR"): advpl/dbfads.inl:130
	fieldname(Nil, Nil)                        // W0007 (max. 1, "NR"): advpl/dbfuncs.inl:327
	fieldpos(Nil, Nil)                         // W0007 (max. 1, "CR"): advpl/dbfuncs.inl:352
	fieldblock(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/dbfuncs.inl:369
	fieldwblock(Nil, Nil, Nil)                 // W0007 (max. 2, "CRNR"): advpl/dbfuncs.inl:386
	fieldget(Nil, Nil)                         // W0007 (max. 1, "NR"): advpl/dbfuncs.inl:404
	fieldput(Nil, Nil, Nil)                    // W0007 (max. 2, "NR*R"): advpl/dbfuncs.inl:421
	DBSetActFld(Nil, Nil, Nil)                 // W0007 (max. 2, "CRLR"): advpl/dbfuncs.inl:440
	ordbagname(Nil, Nil)                       // W0007 (max. 1, "*R"): advpl/dbfuncs.inl:643
	ordcreate(Nil, Nil, Nil, Nil, Nil, Nil)    // W0007 (max. 5, "COCOCRBOLO"): advpl/dbfuncs.inl:704
	dbeval(Nil, Nil, Nil, Nil, Nil, Nil, Nil)  // W0007 (max. 6, "BRBOBONONOLO"): advpl/dbfuncs.inl:837
	ordkey(Nil, Nil, Nil)                      // W0007 (max. 2, "*RCO"): advpl/dbfuncs.inl:863
	ordlistadd(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCO"): advpl/dbfuncs.inl:888
	ordname(Nil, Nil, Nil)                     // W0007 (max. 2, "NRCO"): advpl/dbfuncs.inl:943
	ordnumber(Nil, Nil, Nil)                   // W0007 (max. 2, "CRCO"): advpl/dbfuncs.inl:962
	dbtblcopy(Nil, Nil, Nil)                   // W0007 (max. 2, "CRCR"): advpl/dbfuncs.inl:1054
	dbsqltoarr(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "ARCRCRCO"): advpl/dbfuncs.inl:1078
	dbsqlexec(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRCRNO*OLO"): advpl/dbfuncs.inl:1116
	dbsqldml(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 8, "CRCRNRCONONO*OLO"): advpl/dbfuncs.inl:1183
	dbsqlddl(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 7, "CRCRNRCONO*OLO"): advpl/dbfuncs.inl:1255
	dbtmpidx(Nil, Nil)                         // W0007 (max. 1, "CR"): advpl/dbfuncs.inl:1322
	dbsqlplan(Nil, Nil, Nil, Nil, Nil, Nil)    // W0007 (max. 5, "CRCRARNOCO"): advpl/dbfuncs.inl:1341
	dbofuscate(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/dbfuncs.inl:1379
	dbcreate(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRARCO"): advpl/dbfuncs.inl:1552
	dbcreateindex(Nil, Nil, Nil, Nil, Nil)     // W0007 (max. 4, "CRCRBOLO"): advpl/dbfuncs.inl:1581
	dbfieldinfo(Nil, Nil, Nil)                 // W0007 (max. 2, "NRNR"): advpl/dbfuncs.inl:1640
	dborderinfo(Nil, Nil, Nil, Nil)            // W0007 (max. 3, "NRCO*O"): advpl/dbfuncs.inl:1657
	dbgoto(Nil, Nil)                           // W0007 (max. 1, "NR"): advpl/dbfuncs.inl:1721
	dbinfo(Nil, Nil)                           // W0007 (max. 1, "NR"): advpl/dbfuncs.inl:1764
	dbrecordinfo(Nil, Nil, Nil, Nil)           // W0007 (max. 3, "NRNO*O"): advpl/dbfuncs.inl:1799
	__dbapp(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 8, "CRAOBOBONONOLOCO"): advpl/dbfuncs.inl:1908
	dbseek(Nil, Nil, Nil, Nil)                 // W0007 (max. 3, "*RLOLO"): advpl/dbfuncs.inl:1959
	dbseeklock(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "*RLOLO"): advpl/dbfuncs.inl:1982
	dbsetfilter(Nil, Nil, Nil)                 // W0007 (max. 2, "BRCR"): advpl/dbfuncs.inl:2047
	dbsetindex(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/dbfuncs.inl:2067
	dbusearea(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "LOCOCRCOLOLO"): advpl/dbfuncs.inl:2215
	__dbcopystruct(Nil, Nil, Nil)              // W0007 (max. 2, "CRAO"): advpl/dbfuncs.inl:2265
	__dbcopy(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 8, "CRAOBOBONONOLOCO"): advpl/dbfuncs.inl:2286
	__dbsdf(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 8, "LRCRAOBOBONONOLO"): advpl/dbfuncs.inl:2316
	__dbdelim(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 9, "LRCRCOAOBOBONONOLO"): advpl/dbfuncs.inl:2343
	DBSetNickName(Nil, Nil, Nil)               // W0007 (max. 2, "CRCO"): advpl/dbfuncs.inl:2397
	DBOrderNickName(Nil, Nil)                  // W0007 (max. 1, "CR"): advpl/dbfuncs.inl:2440
	DBNickIndexKey(Nil, Nil)                   // W0007 (max. 1, "CR"): advpl/dbfuncs.inl:2495
	DBDelIndex(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/dbfuncs.inl:2661
	DBCreateEx(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCR"): advpl/dbfuncs.inl:2731
	DBUseEx(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "LOCRCOLOLOCR"): advpl/dbfuncs.inl:2845
	DBSetOrdEx(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/dbfuncs.inl:3026
	DBCreateDefEx(Nil, Nil, Nil, Nil)          // W0007 (max. 3, "CRARAO"): advpl/dbfuncs.inl:3062
	DBAlterDefEx(Nil, Nil, Nil, Nil)           // W0007 (max. 3, "CRARAO"): advpl/dbfuncs.inl:3082
	DBRDDEx(Nil, Nil, Nil)                     // W0007 (max. 2, "CRCR"): advpl/dbfuncs.inl:3111
	ordfor(Nil, Nil, Nil)                      // W0007 (max. 2, "*RCO"): advpl/dbfuncs.inl:3132
	msparse(Nil, Nil, Nil, Nil)                // W0007 (max. 3, "CRCRLO"): advpl/dbfuncs.inl:3157
	msparsefull(Nil, Nil, Nil, Nil, Nil, Nil)  // W0007 (max. 5, "CRCRCRCRLO"): advpl/dbfuncs.inl:3245
	dbchangealias(Nil, Nil, Nil)               // W0007 (max. 2, "CRCR"): advpl/dbfuncs.inl:3348
	__preparestmt(Nil, Nil, Nil)               // W0007 (max. 2, "CRCR"): advpl/dbfuncs.inl:3385
	IPCCount(Nil, Nil)                         // W0007 (max. 1, "CR"): advpl/ipcfuncs.inl:422
	ManualJob(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 13, "CRCRCRCRCRCRCRNONONONONONO"): advpl/jobmanager.hpp:560
	PTMessage(Nil, Nil, Nil, Nil)              // W0007 (max. 3, "NRNRCR"): advpl/logadvpl.hpp:12
	aSin(Nil, Nil)                             // W0007 (max. 1, "NR"): advpl/mathfuncs.inl:7
	aCos(Nil, Nil)                             // W0007 (max. 1, "NR"): advpl/mathfuncs.inl:24
	aTan(Nil, Nil)                             // W0007 (max. 1, "NR"): advpl/mathfuncs.inl:41
	aTn2(Nil, Nil, Nil)                        // W0007 (max. 2, "NRNR"): advpl/mathfuncs.inl:58
	Cos(Nil, Nil)                              // W0007 (max. 1, "NR"): advpl/mathfuncs.inl:75
	Sin(Nil, Nil)                              // W0007 (max. 1, "NR"): advpl/mathfuncs.inl:92
	Tan(Nil, Nil)                              // W0007 (max. 1, "NR"): advpl/mathfuncs.inl:109
	Log10(Nil, Nil)                            // W0007 (max. 1, "NR"): advpl/mathfuncs.inl:127
	Ceiling(Nil, Nil)                          // W0007 (max. 1, "NR"): advpl/mathfuncs.inl:144
	DEC_CREATE(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "*RNRNR"): advpl/mathfuncs.inl:197
	DEC_ADD(Nil, Nil, Nil)                     // W0007 (max. 2, "FRFR"): advpl/mathfuncs.inl:254
	DEC_SUB(Nil, Nil, Nil)                     // W0007 (max. 2, "FRFR"): advpl/mathfuncs.inl:291
	DEC_MUL(Nil, Nil, Nil)                     // W0007 (max. 2, "FRFR"): advpl/mathfuncs.inl:328
	DEC_DIV(Nil, Nil, Nil)                     // W0007 (max. 2, "FRFR"): advpl/mathfuncs.inl:365
	DEC_POW(Nil, Nil, Nil)                     // W0007 (max. 2, "FRFR"): advpl/mathfuncs.inl:402
	DEC_MOD(Nil, Nil, Nil)                     // W0007 (max. 2, "FRFR"): advpl/mathfuncs.inl:440
	DEC_RESCALE(Nil, Nil, Nil, Nil)            // W0007 (max. 3, "FRNRNO"): advpl/mathfuncs.inl:478
	DEC_RESIZE(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "FRNRNRNO"): advpl/mathfuncs.inl:545
	DEC_ROUND(Nil, Nil, Nil)                   // W0007 (max. 2, "FRNR"): advpl/mathfuncs.inl:625
	DEC_TO_DBL(Nil, Nil)                       // W0007 (max. 1, "FR"): advpl/mathfuncs.inl:673
	sleep(Nil, Nil)                            // W0007 (max. 1, "NR"): advpl/miscfuncs.inl:429
	empty(Nil, Nil)                            // W0007 (max. 1, "*R"): advpl/miscfuncs.inl:457
	getenv(Nil, Nil)                           // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:475
	isalpha(Nil, Nil)                          // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:573
	isdigit(Nil, Nil)                          // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:607
	islower(Nil, Nil)                          // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:632
	isupper(Nil, Nil)                          // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:651
	min(Nil, Nil, Nil)                         // W0007 (max. 2, "*R*R"): advpl/miscfuncs.inl:671
	max(Nil, Nil, Nil)                         // W0007 (max. 2, "*R*R"): advpl/miscfuncs.inl:704
	conttype(Nil, Nil)                         // W0007 (max. 1, "*R"): advpl/miscfuncs.inl:736
	valtype(Nil, Nil)                          // W0007 (max. 1, "*R"): advpl/miscfuncs.inl:807
	type(Nil, Nil)                             // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:844
	__ExecMacro(Nil, Nil)                      // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:903
	MemVarBlock(Nil, Nil)                      // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:1033
	set(Nil, Nil, Nil, Nil)                    // W0007 (max. 3, "NR*OLO"): advpl/miscfuncs.inl:1115
	SetKSysLog(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCR"): advpl/miscfuncs.inl:1905
	DelKSysLog(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:1926
	LogMsg(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 7, "CRNRNRNRCRCR*O"): advpl/miscfuncs.inl:1963
	Bin2Str(Nil, Nil, Nil, Nil)                // W0007 (max. 3, "CR*OLO"): advpl/miscfuncs.inl:2045
	VerByte(Nil, Nil, Nil)                     // W0007 (max. 2, "CRNO"): advpl/miscfuncs.inl:2113
	GenSql(Nil, Nil)                           // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:2141
	__msave(Nil, Nil, Nil, Nil)                // W0007 (max. 3, "CRCRLR"): advpl/miscfuncs.inl:2412
	__mrestore(Nil, Nil, Nil)                  // W0007 (max. 2, "CRLR"): advpl/miscfuncs.inl:2527
	__mpush(Nil, Nil, Nil, Nil)                // W0007 (max. 3, "CRCRLR"): advpl/miscfuncs.inl:2596
	__mpop(Nil, Nil)                           // W0007 (max. 1, "LR"): advpl/miscfuncs.inl:2668
	FindClass(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:2833
	GetFuncArray(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 7, "CRAOAOAOAOAONO"): advpl/miscfuncs.inl:2868
	GetResArray(Nil, Nil, Nil)                 // W0007 (max. 2, "CRNO"): advpl/miscfuncs.inl:2935
	GetSrcArray(Nil, Nil, Nil)                 // W0007 (max. 2, "CRNO"): advpl/miscfuncs.inl:2971
	GetClsArray(Nil, Nil)                      // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:3035
	GetDependency(Nil, Nil, Nil)               // W0007 (max. 2, "CRNO"): advpl/miscfuncs.inl:3051
	_SetOwnerPrvt(Nil, Nil, Nil)               // W0007 (max. 2, "CR*O"): advpl/miscfuncs.inl:3250
	_SetNamedPrvt(Nil, Nil, Nil, Nil)          // W0007 (max. 3, "CR*OCR"): advpl/miscfuncs.inl:3291
	UserException(Nil, Nil)                    // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:3332
	ExUserException(Nil, Nil)                  // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:3348
	AnsiToOem(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:3413
	PropSetGet(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRBRLO"): advpl/miscfuncs.inl:3538
	VarSetGet(Nil, Nil, Nil, Nil)              // W0007 (max. 3, "CRBRLO"): advpl/miscfuncs.inl:3595
	ClearVarSetGet(Nil, Nil)                   // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:3644
	FldSetTrigger(Nil, Nil, Nil, Nil)          // W0007 (max. 3, "*RNRBR"): advpl/miscfuncs.inl:3671
	FldClearTrigger(Nil, Nil)                  // W0007 (max. 1, "*R"): advpl/miscfuncs.inl:3726
	KillUser(Nil, Nil, Nil, Nil, Nil)          // W0007 (max. 4, "CRCRNRCR"): advpl/miscfuncs.inl:6065
	KillUserWait(Nil, Nil, Nil, Nil, Nil)      // W0007 (max. 4, "CRCRNRCR"): advpl/miscfuncs.inl:6090
	SendUserMsg(Nil, Nil, Nil, Nil, Nil, Nil)  // W0007 (max. 5, "CRCRNRCRCR"): advpl/miscfuncs.inl:6108
	isvalidthread(Nil, Nil)                    // W0007 (max. 1, "NR"): advpl/miscfuncs.inl:6127
	SetConnStatus(Nil, Nil, Nil)               // W0007 (max. 2, "LRNO"): advpl/miscfuncs.inl:6154
	__SetX6FLD(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:6244
	GetMv(Nil, Nil, Nil, Nil)                  // W0007 (max. 3, "CRLO*O"): advpl/miscfuncs.inl:6263
	NewClassIntf(Nil, Nil, Nil)                // W0007 (max. 2, "CRCR"): advpl/miscfuncs.inl:6534
	DelNamedClassIntf(Nil, Nil)                // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:6565
	DelObjData(Nil, Nil, Nil)                  // W0007 (max. 2, "ORCR"): advpl/miscfuncs.inl:6675
	NewClassData(Nil, Nil, Nil, Nil)           // W0007 (max. 3, "CRCRNO"): advpl/miscfuncs.inl:6701
	ClassDataArr(Nil, Nil, Nil)                // W0007 (max. 2, "*RLO"): advpl/miscfuncs.inl:6744
	NewClassMethod(Nil, Nil, Nil)              // W0007 (max. 2, "CRCR"): advpl/miscfuncs.inl:6913
	WebEncript(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRLOLO"): advpl/miscfuncs.inl:6971
	PutGlbValue(Nil, Nil, Nil)                 // W0007 (max. 2, "CRCR"): advpl/miscfuncs.inl:7002
	GetGlbVars(Nil, Nil, Nil)                  // W0007 (max. 2, "CR*O"): advpl/miscfuncs.inl:7027
	PutGlbVars(Nil, Nil, Nil)                  // W0007 (max. 2, "CR*O"): advpl/miscfuncs.inl:7075
	GetGlbValue(Nil, Nil)                      // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:7108
	ClearGlbValue(Nil, Nil, Nil)               // W0007 (max. 2, "CRNO"): advpl/miscfuncs.inl:7142
	TimeGlbValue(Nil, Nil)                     // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:7165
	GlbNmLock(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:7257
	GlbNmUnlock(Nil, Nil)                      // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:7276
	GetCBSource(Nil, Nil)                      // W0007 (max. 1, "BR"): advpl/miscfuncs.inl:7465
	RetImgType(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:7489
	__compstr(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:7529
	__runcb(Nil, Nil, Nil)                     // W0007 (max. 2, "BRLO"): advpl/miscfuncs.inl:7718
	__execstr(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:7761
	BmpToJpg(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRCRLO"): advpl/miscfuncs.inl:7820
	JpgToBmp(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRCRLO"): advpl/miscfuncs.inl:7884
	Randomize(Nil, Nil, Nil)                   // W0007 (max. 2, "NRNR"): advpl/miscfuncs.inl:7949
	ChdClsArr(Nil, Nil, Nil)                   // W0007 (max. 2, "CRNO"): advpl/miscfuncs.inl:7994
	getfuncprm(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:8037
	getapoinfo(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:8317
	prepch(Nil, Nil, Nil)                      // W0007 (max. 2, "CRCR"): advpl/miscfuncs.inl:8873
	__vsave(Nil, Nil, Nil)                     // W0007 (max. 2, "*RCR"): advpl/miscfuncs.inl:8943
	__chsave(Nil, Nil, Nil)                    // W0007 (max. 2, "CRCR"): advpl/miscfuncs.inl:8985
	__chrestore(Nil, Nil)                      // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:9027
	__vrestore(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:9085
	SHA1(Nil, Nil, Nil)                        // W0007 (max. 2, "CRNO"): advpl/miscfuncs.inl:9142
	SHA256(Nil, Nil, Nil)                      // W0007 (max. 2, "CRNO"): advpl/miscfuncs.inl:9170
	SHA512(Nil, Nil, Nil)                      // W0007 (max. 2, "CRNO"): advpl/miscfuncs.inl:9193
	SHA384(Nil, Nil, Nil)                      // W0007 (max. 2, "CRNO"): advpl/miscfuncs.inl:9216
	HMAC(Nil, Nil, Nil, Nil, Nil, Nil, Nil)    // W0007 (max. 6, "CRCRNRNONONO"): advpl/miscfuncs.inl:9284
	MD5(Nil, Nil, Nil)                         // W0007 (max. 2, "CRNO"): advpl/miscfuncs.inl:9353
	MD5FILE(Nil, Nil, Nil, Nil, Nil)           // W0007 (max. 4, "CRNONOLO"): advpl/miscfuncs.inl:9403
	Resource2File(Nil, Nil, Nil, Nil, Nil)     // W0007 (max. 4, "CRCRNOLO"): advpl/miscfuncs.inl:9512
	GetApoRes(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:9594
	mathC(Nil, Nil, Nil, Nil)                  // W0007 (max. 3, "*RCR*R"): advpl/miscfuncs.inl:9636
	TagPatch(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRCR*R"): advpl/miscfuncs.inl:9685
	GetPrgTag(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:9707
	SignPatch(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 8, "CRCRCRCRCRCRCRLO"): advpl/miscfuncs.inl:9819
	GetClassName(Nil, Nil)                     // W0007 (max. 1, "OR"): advpl/miscfuncs.inl:9907
	__xchghcons(Nil, Nil)                      // W0007 (max. 1, "AR"): advpl/miscfuncs.inl:9932
	__HashFunc(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:9949
	_SetInstrCall(Nil, Nil)                    // W0007 (max. 1, "NR"): advpl/miscfuncs.inl:10356
	__GV2STR(Nil, Nil, Nil)                    // W0007 (max. 2, "CR*O"): advpl/miscfuncs.inl:10404
	B_OR(Nil, Nil, Nil)                        // W0007 (max. 2, "NRNR"): advpl/miscfuncs.inl:10444
	B_XOR(Nil, Nil, Nil)                       // W0007 (max. 2, "NRNR"): advpl/miscfuncs.inl:10471
	B_AND(Nil, Nil, Nil)                       // W0007 (max. 2, "NRNR"): advpl/miscfuncs.inl:10498
	ADUserValid(Nil, Nil, Nil, Nil)            // W0007 (max. 3, "CRCRCR"): advpl/miscfuncs.inl:10578
	GetUserFromSID(Nil, Nil, Nil, Nil, Nil)    // W0007 (max. 4, "CR*R*RLO"): advpl/miscfuncs.inl:10665
	LDAPUserValid(Nil, Nil, Nil, Nil, Nil)     // W0007 (max. 4, "CRNRCRCR"): advpl/miscfuncs.inl:11350
	TMQSetProperty(Nil, Nil, Nil, Nil)         // W0007 (max. 3, "NRCR*R"): advpl/miscfuncs.inl:11474
	TMQGetProperty(Nil, Nil)                   // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:11522
	TMQSend(Nil, Nil, Nil, Nil)                // W0007 (max. 3, "NRNRCR"): advpl/miscfuncs.inl:11551
	TMQGetConnection(Nil, Nil)                 // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:11602
	TMQFreeConnection(Nil, Nil)                // W0007 (max. 1, "NR"): advpl/miscfuncs.inl:11630
	ntol(Nil, Nil)                             // W0007 (max. 1, "NR"): advpl/miscfuncs.inl:11691
	arc4(Nil, Nil, Nil)                        // W0007 (max. 2, "CRCR"): advpl/miscfuncs.inl:11709
	rc4crypt(Nil, Nil, Nil, Nil, Nil)          // W0007 (max. 4, "CRCRLOLO"): advpl/miscfuncs.inl:11792
	GetVarSize(Nil, Nil)                       // W0007 (max. 1, "*R"): advpl/miscfuncs.inl:11958
	AttIsMemberOf(Nil, Nil, Nil, Nil)          // W0007 (max. 3, "ORCRLO"): advpl/miscfuncs.inl:12004
	MethIsMemberOf(Nil, Nil, Nil, Nil)         // W0007 (max. 3, "ORCRLO"): advpl/miscfuncs.inl:12040
	listDrives(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "AOAONR"): advpl/miscfuncs.inl:12139
	saveIDPXML(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRCRCO"): advpl/miscfuncs.inl:12482
	setSAMLID(Nil, Nil, Nil, Nil)              // W0007 (max. 3, "CRNRCO"): advpl/miscfuncs.inl:12656
	getSAMLID(Nil, Nil, Nil, Nil)              // W0007 (max. 3, "CRNRCO"): advpl/miscfuncs.inl:12742
	setIDPConf(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRCRCO"): advpl/miscfuncs.inl:12820
	setSPCert(Nil, Nil, Nil, Nil, Nil, Nil)    // W0007 (max. 5, "CRCRCRCRCO"): advpl/miscfuncs.inl:12929
	setSAMLSvc(Nil, Nil, Nil)                  // W0007 (max. 2, "ARCO"): advpl/miscfuncs.inl:13052
	__HEXTODEC(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:13190
	__DECTOHEX(Nil, Nil, Nil)                  // W0007 (max. 2, "NRLO"): advpl/miscfuncs.inl:13209
	Match(Nil, Nil, Nil)                       // W0007 (max. 2, "CRCR"): advpl/miscfuncs.inl:13281
	GetPort(Nil, Nil, Nil, Nil)                // W0007 (max. 3, "NRLOLO"): advpl/miscfuncs.inl:13379
	GetParentTree(Nil, Nil)                    // W0007 (max. 1, "*R"): advpl/miscfuncs.inl:13448
	SetCert(Nil, Nil, Nil)                     // W0007 (max. 2, "CRCR"): advpl/miscfuncs.inl:13504
	RPOReleased(Nil, Nil, Nil)                 // W0007 (max. 2, "CRCR"): advpl/miscfuncs.inl:13553
	GetChildCt(Nil, Nil)                       // W0007 (max. 1, "OR"): advpl/miscfuncs.inl:13579
	_TGetMethods(Nil, Nil)                     // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:13667
	_TGetData(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/miscfuncs.inl:13694
	CmpBuildStr(Nil, Nil, Nil)                 // W0007 (max. 2, "CRCR"): advpl/miscfuncs.inl:13860
	TDSReplay(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 8, "LRAOAOAOCONOLOCO"): advpl/miscfuncs.inl:13878
	Random(Nil, Nil, Nil)                      // W0007 (max. 2, "NRNR"): advpl/miscfuncs.inl:13954
	SCPing(Nil, Nil, Nil, Nil, Nil, Nil)       // W0007 (max. 5, "LRAONOAONO"): advpl/miscfuncs.inl:14060
	StartLatCheck(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 9, "CRCRNONONOCOCONOCO"): advpl/miscfuncs.inl:14149
	ft_fgoto(Nil, Nil)                         // W0007 (max. 1, "NR"): advpl/nanforfuncs.inl:224
	abs(Nil, Nil)                              // W0007 (max. 1, "NR"): advpl/numfuncs.inl:6
	exp(Nil, Nil)                              // W0007 (max. 1, "NR"): advpl/numfuncs.inl:26
	int(Nil, Nil)                              // W0007 (max. 1, "NR"): advpl/numfuncs.inl:43
	log(Nil, Nil)                              // W0007 (max. 1, "NR"): advpl/numfuncs.inl:65
	mod(Nil, Nil, Nil)                         // W0007 (max. 2, "NRNR"): advpl/numfuncs.inl:82
	word(Nil, Nil)                             // W0007 (max. 1, "NR"): advpl/numfuncs.inl:118
	sqrt(Nil, Nil)                             // W0007 (max. 1, "NR"): advpl/numfuncs.inl:135
	bin2i(Nil, Nil)                            // W0007 (max. 1, "CR"): advpl/numfuncs.inl:154
	bin2w(Nil, Nil)                            // W0007 (max. 1, "CR"): advpl/numfuncs.inl:181
	bin2l(Nil, Nil)                            // W0007 (max. 1, "CR"): advpl/numfuncs.inl:208
	bin2d(Nil, Nil)                            // W0007 (max. 1, "CR"): advpl/numfuncs.inl:234
	Bin2f(Nil, Nil)                            // W0007 (max. 1, "CR"): advpl/numfuncs.inl:262
	i2bin(Nil, Nil)                            // W0007 (max. 1, "NR"): advpl/numfuncs.inl:290
	l2bin(Nil, Nil)                            // W0007 (max. 1, "NR"): advpl/numfuncs.inl:315
	w2bin(Nil, Nil)                            // W0007 (max. 1, "NR"): advpl/numfuncs.inl:341
	d2bin(Nil, Nil)                            // W0007 (max. 1, "NR"): advpl/numfuncs.inl:367
	f2Bin(Nil, Nil)                            // W0007 (max. 1, "NR"): advpl/numfuncs.inl:392
	_CgeInitData(Nil, Nil, Nil, Nil)           // W0007 (max. 3, "CRCRCR"): advpl/objsfuncs.inl:145
	ClassMethArr(Nil, Nil, Nil)                // W0007 (max. 2, "ORLO"): advpl/objsfuncs.inl:303
	TDS_VarInfo(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CR*RNONOLOLO"): advpl/objsfuncs.inl:376
	LoadFromXml(Nil, Nil, Nil)                 // W0007 (max. 2, "CROO"): advpl/objsfuncs.inl:2178
	SFTPUpld1(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRCRCRCRCO"): advpl/sftpclient.inl:78
	SFTPUpld2(Nil, Nil, Nil, Nil, Nil, Nil)    // W0007 (max. 5, "CRCRCRCRCO"): advpl/sftpclient.inl:200
	SFTPDwld1(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRCRCRCRCO"): advpl/sftpclient.inl:337
	SFTPDwld2(Nil, Nil, Nil, Nil, Nil, Nil)    // W0007 (max. 5, "CRCRCRCRCO"): advpl/sftpclient.inl:458
	SFTPDIRLS(Nil, Nil, Nil, Nil, Nil, Nil)    // W0007 (max. 5, "CRCRCRCRCO"): advpl/sftpclient.inl:603
	__noround(Nil, Nil, Nil, Nil, Nil)         // W0007 (max. 4, "NRNONONO"): advpl/sigafuncs.inl:271
	__timesum(Nil, Nil, Nil)                   // W0007 (max. 2, "*R*R"): advpl/sigafuncs.inl:384
	__timesub(Nil, Nil, Nil)                   // W0007 (max. 2, "*R*R"): advpl/sigafuncs.inl:475
	__hrs2min(Nil, Nil)                        // W0007 (max. 1, "*R"): advpl/sigafuncs.inl:562
	__min2hrs(Nil, Nil, Nil)                   // W0007 (max. 2, "NRLO"): advpl/sigafuncs.inl:617
	__fnstoh(Nil, Nil)                         // W0007 (max. 1, "NR"): advpl/sigafuncs.inl:691
	__fhtons(Nil, Nil)                         // W0007 (max. 1, "NR"): advpl/sigafuncs.inl:762
	__fnstodh(Nil, Nil, Nil)                   // W0007 (max. 2, "NRCO"): advpl/sigafuncs.inl:927
	__ChangeQuery(Nil, Nil, Nil, Nil)          // W0007 (max. 3, "CRBOCO"): advpl/sigafuncs.inl:976
	__Soma1(Nil, Nil, Nil, Nil)                // W0007 (max. 3, "CRNOLO"): advpl/sigafuncs.inl:1285
	__EvalGPI(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 7, "NRARNRCRARARAR"): advpl/sigafuncs.inl:1307
	descend(Nil, Nil)                          // W0007 (max. 1, "CR"): advpl/strfuncs.inl:5
	asc(Nil, Nil)                              // W0007 (max. 1, "CR"): advpl/strfuncs.inl:28
	at(Nil, Nil, Nil, Nil)                     // W0007 (max. 3, "CRCRNO"): advpl/strfuncs.inl:47
	rat(Nil, Nil, Nil)                         // W0007 (max. 2, "CRCR"): advpl/strfuncs.inl:88
	left(Nil, Nil, Nil)                        // W0007 (max. 2, "CRNR"): advpl/strfuncs.inl:158
	replicate(Nil, Nil, Nil)                   // W0007 (max. 2, "CRNR"): advpl/strfuncs.inl:249
	right(Nil, Nil, Nil)                       // W0007 (max. 2, "CRNR"): advpl/strfuncs.inl:298
	padl(Nil, Nil, Nil, Nil)                   // W0007 (max. 3, "*RNRCO"): advpl/strfuncs.inl:430
	padc(Nil, Nil, Nil, Nil)                   // W0007 (max. 3, "*RNRCO"): advpl/strfuncs.inl:474
	str(Nil, Nil, Nil, Nil)                    // W0007 (max. 3, "NRNONO"): advpl/strfuncs.inl:520
	strtran(Nil, Nil, Nil, Nil, Nil, Nil)      // W0007 (max. 5, "CRCRCONONO"): advpl/strfuncs.inl:661
	stuff(Nil, Nil, Nil, Nil, Nil)             // W0007 (max. 4, "CRNRNRCR"): advpl/strfuncs.inl:865
	embaralha(Nil, Nil, Nil)                   // W0007 (max. 2, "CRNR"): advpl/strfuncs.inl:905
	cValToChar(Nil, Nil)                       // W0007 (max. 1, "*R"): advpl/strfuncs.inl:971
	transform(Nil, Nil, Nil)                   // W0007 (max. 2, "*RCR"): advpl/strfuncs.inl:1028
	Look4Bit(Nil, Nil, Nil, Nil, Nil)          // W0007 (max. 4, "CRNRNRNR"): advpl/strfuncs.inl:1087
	BitOn(Nil, Nil, Nil, Nil, Nil)             // W0007 (max. 4, "CRNRNRNR"): advpl/strfuncs.inl:1148
	StuffBit(Nil, Nil, Nil, Nil, Nil)          // W0007 (max. 4, "CRNRNRNR"): advpl/strfuncs.inl:1190
	UnStuff(Nil, Nil, Nil, Nil, Nil)           // W0007 (max. 4, "CRNRNRNR"): advpl/strfuncs.inl:1248
	NotBit(Nil, Nil, Nil)                      // W0007 (max. 2, "CRNR"): advpl/strfuncs.inl:1288
	MemoTran(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRCOCO"): advpl/strfuncs.inl:1334
	strtokarr3(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCR"): advpl/strfuncs.inl:1405
	strtokarr(Nil, Nil, Nil)                   // W0007 (max. 2, "CRCR"): advpl/strfuncs.inl:1484
	strtokarr2(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRCRLO"): advpl/strfuncs.inl:1557
	Str4GL(Nil, Nil)                           // W0007 (max. 1, "*R"): advpl/strfuncs.inl:1624
	space(Nil, Nil)                            // W0007 (max. 1, "NR"): advpl/strfuncs.inl:1646
	TCInternal(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "NRCONO"): advpl/topfuncs.inl:332
	TCConfig(Nil, Nil)                         // W0007 (max. 1, "CR"): advpl/topfuncs.inl:421
	TCAPICache(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/topfuncs.inl:480
	TCCommit(Nil, Nil, Nil)                    // W0007 (max. 2, "NR*O"): advpl/topfuncs.inl:531
	TCSysExe(Nil, Nil)                         // W0007 (max. 1, "CR"): advpl/topfuncs.inl:645
	TCSetDummy(Nil, Nil)                       // W0007 (max. 1, "LR"): advpl/topfuncs.inl:672
	TCSetVIdx(Nil, Nil)                        // W0007 (max. 1, "LR"): advpl/topfuncs.inl:701
	TCStmtPrep(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/topfuncs.inl:758
	TCStmtQry(Nil, Nil, Nil)                   // W0007 (max. 2, "NRAR"): advpl/topfuncs.inl:809
	TCStmtFree(Nil, Nil)                       // W0007 (max. 1, "NR"): advpl/topfuncs.inl:1015
	TCSpExist(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/topfuncs.inl:1071
	TCGenQry(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "*O*OCR"): advpl/topfuncs.inl:1120
	TCGenQry2(Nil, Nil, Nil, Nil, Nil)         // W0007 (max. 4, "*O*OCRAR"): advpl/topfuncs.inl:1178
	TCCanOpen(Nil, Nil, Nil)                   // W0007 (max. 2, "CRCO"): advpl/topfuncs.inl:1326
	TCIsView(Nil, Nil)                         // W0007 (max. 1, "CR"): advpl/topfuncs.inl:1367
	TCHasView(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/topfuncs.inl:1407
	TCViewOne(Nil, Nil, Nil)                   // W0007 (max. 2, "CRCR"): advpl/topfuncs.inl:1477
	TCViewMulti(Nil, Nil, Nil, Nil)            // W0007 (max. 3, "CRCRCR"): advpl/topfuncs.inl:1518
	TCViewStruct(Nil, Nil, Nil, Nil)           // W0007 (max. 3, "CRCRCR"): advpl/topfuncs.inl:1561
	TCView2DB(Nil, Nil, Nil)                   // W0007 (max. 2, "CRCR"): advpl/topfuncs.inl:1633
	TCViewRen(Nil, Nil, Nil)                   // W0007 (max. 2, "CRCR"): advpl/topfuncs.inl:1674
	TCStruct(Nil, Nil)                         // W0007 (max. 1, "CR"): advpl/topfuncs.inl:1715
	TCObject(Nil, Nil, Nil)                    // W0007 (max. 2, "CRCO"): advpl/topfuncs.inl:1936
	TCConType(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/topfuncs.inl:1995
	Connect4GLTLPP(Nil, Nil, Nil, Nil)         // W0007 (max. 3, "CRCRNR"): advpl/topfuncs.inl:2048
	TCSetPool(Nil, Nil, Nil)                   // W0007 (max. 2, "CRLO"): advpl/topfuncs.inl:2463
	TCGetPool(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/topfuncs.inl:2586
	TCSetBuff(Nil, Nil, Nil, Nil)              // W0007 (max. 3, "CRNOLO"): advpl/topfuncs.inl:3011
	TCDelFile(Nil, Nil, Nil)                   // W0007 (max. 2, "CRLO"): advpl/topfuncs.inl:3035
	TCDelIndex(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCR"): advpl/topfuncs.inl:3098
	TCSqlExec(Nil, Nil, Nil)                   // W0007 (max. 2, "CRNO"): advpl/topfuncs.inl:3187
	TCSqlExec2(Nil, Nil, Nil)                  // W0007 (max. 2, "CRAR"): advpl/topfuncs.inl:3254
	TCDBInsert(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "CRCRARNO"): advpl/topfuncs.inl:3346
	TCRefresh(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/topfuncs.inl:3576
	TCSetField(Nil, Nil, Nil, Nil, Nil, Nil)   // W0007 (max. 5, "CRCRCRNONO"): advpl/topfuncs.inl:3704
	TCMultLock(Nil, Nil, Nil)                  // W0007 (max. 2, "*RCO"): advpl/topfuncs.inl:3780
	TCSrvMap(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRCOLO"): advpl/topfuncs.inl:4271
	TCMaxMap(Nil, Nil)                         // W0007 (max. 1, "NR"): advpl/topfuncs.inl:4360
	TCSrvBuff(Nil, Nil, Nil)                   // W0007 (max. 2, "CR*R"): advpl/topfuncs.inl:4398
	TCSetConn(Nil, Nil)                        // W0007 (max. 1, "NR"): advpl/topfuncs.inl:4461
	TCvLock(Nil, Nil)                          // W0007 (max. 1, "CR"): advpl/topfuncs.inl:4617
	TCAlter(Nil, Nil, Nil, Nil, Nil)           // W0007 (max. 4, "CRARARNO"): advpl/topfuncs.inl:4803
	TCSetParam(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCR"): advpl/topfuncs.inl:5100
	TCUnique(Nil, Nil, Nil)                    // W0007 (max. 2, "CRCO"): advpl/topfuncs.inl:5151
	TCSqlSetFilter(Nil, Nil)                   // W0007 (max. 1, "CR"): advpl/topfuncs.inl:5236
	TCFilterEx(Nil, Nil, Nil)                  // W0007 (max. 2, "CRNR"): advpl/topfuncs.inl:5310
	TCSQLReplay(Nil, Nil, Nil)                 // W0007 (max. 2, "NRCR"): advpl/topfuncs.inl:5380
	TCGetInfo(Nil, Nil, Nil)                   // W0007 (max. 2, "NRCO"): advpl/topfuncs.inl:5615
	TCGetIO(Nil, Nil)                          // W0007 (max. 1, "NR"): advpl/topfuncs.inl:5795
	TCSqlPlan(Nil, Nil, Nil, Nil)              // W0007 (max. 3, "CRARNO"): advpl/topfuncs.inl:5958
	TCSqlToArr(Nil, Nil, Nil, Nil, Nil, Nil)   // W0007 (max. 5, "CRARAOAOAO"): advpl/topfuncs.inl:6038
	TC_CreateNum(Nil, Nil, Nil)                // W0007 (max. 2, "CRCR"): advpl/topfuncs.inl:6226
	TC_GetNum(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/topfuncs.inl:6317
	TC_ConfirmNum(Nil, Nil, Nil)               // W0007 (max. 2, "CRCR"): advpl/topfuncs.inl:6401
	TC_RollBackNum(Nil, Nil, Nil)              // W0007 (max. 2, "CRCR"): advpl/topfuncs.inl:6478
	TC_ChangeFreeNum(Nil, Nil, Nil)            // W0007 (max. 2, "CRCR"): advpl/topfuncs.inl:6753
	TC_ChangeUsedNum(Nil, Nil, Nil, Nil)       // W0007 (max. 3, "CRCRCR"): advpl/topfuncs.inl:6830
	TC_LockName(Nil, Nil)                      // W0007 (max. 1, "CR"): advpl/topfuncs.inl:6919
	TC_UnlockName(Nil, Nil)                    // W0007 (max. 1, "CR"): advpl/topfuncs.inl:6988
	TC_IsLockName(Nil, Nil)                    // W0007 (max. 1, "CR"): advpl/topfuncs.inl:7057
	TC_DeleteNum(Nil, Nil)                     // W0007 (max. 1, "CR"): advpl/topfuncs.inl:7130
	compress(Nil, Nil, Nil, Nil, Nil)          // W0007 (max. 4, "CRNRCRNR"): advpl/webfuncs.inl:142
	uncompress(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "CRNRCRNR"): advpl/webfuncs.inl:201
	HttpSend(Nil, Nil)                         // W0007 (max. 1, "CR"): advpl/webfuncs.inl:335
	HttpSetPart(Nil, Nil)                      // W0007 (max. 1, "LR"): advpl/webfuncs.inl:374
	HttpCache(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/webfuncs.inl:528
	HttpPragma(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/webfuncs.inl:563
	HttpSRCode(Nil, Nil, Nil)                  // W0007 (max. 2, "NRCR"): advpl/webfuncs.inl:812
	HttpExitProc(Nil, Nil)                     // W0007 (max. 1, "CR"): advpl/webfuncs.inl:975
	HttpGet(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCONOAOCOLO"): advpl/webfuncs.inl:996
	HttpSGet(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 9, "CRCRCRCRCONOAOCOLO"): advpl/webfuncs.inl:1178
	HttpSGetEx(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 12, "CRCOAONO*O*O*OCOCOCOCOLO"): advpl/webfuncs.inl:1406
	HttpPost(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCOCONOAOCO"): advpl/webfuncs.inl:1757
	HttpSPostEx(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 13, "CRCOCOAONO*O*O*OCOCOCOCOLO"): advpl/webfuncs.inl:1908
	HttpSPost(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 10, "CRCRCRCRCOCONOAOCOLO"): advpl/webfuncs.inl:2220
	HttpPostXml(Nil, Nil, Nil, Nil, Nil)       // W0007 (max. 4, "CRCOCRNO"): advpl/webfuncs.inl:2436
	HttpQuote(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 7, "CRCRCOCONOAOCO"): advpl/webfuncs.inl:2547
	HTTPSQuote(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 11, "CRCRCRCRCRCOCONOAOCOLO"): advpl/webfuncs.inl:2698
	GetMailObj(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/webfuncs.inl:2958
	SetMailObj(Nil, Nil, Nil)                  // W0007 (max. 2, "CR*R"): advpl/webfuncs.inl:2980
	GetTcpObj(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/webfuncs.inl:3014
	SetTcpObj(Nil, Nil, Nil)                   // W0007 (max. 2, "CR*R"): advpl/webfuncs.inl:3048
	GetSslObj(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/webfuncs.inl:3090
	SetSslObj(Nil, Nil, Nil)                   // W0007 (max. 2, "CR*R"): advpl/webfuncs.inl:3121
	GetVdrObj(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/webfuncs.inl:3167
	SetVdrObj(Nil, Nil, Nil)                   // W0007 (max. 2, "CR*R"): advpl/webfuncs.inl:3196
	GetIpcObj(Nil, Nil)                        // W0007 (max. 1, "CR"): advpl/webfuncs.inl:3241
	SetIpcObj(Nil, Nil, Nil)                   // W0007 (max. 2, "CR*R"): advpl/webfuncs.inl:3274
	XmlC14N(Nil, Nil, Nil, Nil, Nil)           // W0007 (max. 4, "CRCRCRCR"): advpl/webfuncs.inl:3376
	XmlC14NFile(Nil, Nil, Nil, Nil, Nil)       // W0007 (max. 4, "CRCRCRCR"): advpl/webfuncs.inl:3417
	XmlSVldSch(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "CRCRCRCR"): advpl/webfuncs.inl:3459
	XmlFVldSch(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "CRCRCRCR"): advpl/webfuncs.inl:3497
	XmlParser(Nil, Nil, Nil, Nil, Nil)         // W0007 (max. 4, "CRCRCRCR"): advpl/webfuncs.inl:3535
	XmlParserFile(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRCRCRNOLO"): advpl/webfuncs.inl:3605
	XmlCloneNode(Nil, Nil, Nil)                // W0007 (max. 2, "*RCR"): advpl/webfuncs.inl:3687
	XmlChildCount(Nil, Nil)                    // W0007 (max. 1, "*R"): advpl/webfuncs.inl:3761
	XmlGetChild(Nil, Nil, Nil)                 // W0007 (max. 2, "*RNR"): advpl/webfuncs.inl:3868
	XmlChildEx(Nil, Nil, Nil)                  // W0007 (max. 2, "*RCR"): advpl/webfuncs.inl:3948
	XmlGetParent(Nil, Nil)                     // W0007 (max. 1, "*R"): advpl/webfuncs.inl:4021
	XmlNewNode(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "*RCRCRCR"): advpl/webfuncs.inl:4065
	XmlNode2Arr(Nil, Nil, Nil)                 // W0007 (max. 2, "*RCR"): advpl/webfuncs.inl:4185
	XmlDelNode(Nil, Nil, Nil)                  // W0007 (max. 2, "*RCR"): advpl/webfuncs.inl:4242
	WSDLParser(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 10, "CR*R*R*R*R*R*R*RCRCR"): advpl/webfuncs.inl:4288
	WSDL2Parser(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CR*R*R*RCRCR"): advpl/webfuncs.inl:4320
	WSDescData(Nil, Nil, Nil)                  // W0007 (max. 2, "CRLO"): advpl/webfuncs.inl:4352
	WSDescMeth(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/webfuncs.inl:4399
	WSClassNew(Nil, Nil)                       // W0007 (max. 1, "CR"): advpl/webfuncs.inl:4464
	Decode64(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRCOLO"): advpl/webfuncs.inl:4593
	EncodeUtf8(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCO"): advpl/webfuncs.inl:4665
	Is8859Encode(Nil, Nil)                     // W0007 (max. 1, "CR"): advpl/webfuncs.inl:4766
	DecodeUtf8(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCO"): advpl/webfuncs.inl:4812
	EncodeUtf16(Nil, Nil, Nil)                 // W0007 (max. 2, "CRNO"): advpl/webfuncs.inl:4910
	DecodeUtf16(Nil, Nil, Nil)                 // W0007 (max. 2, "CRNO"): advpl/webfuncs.inl:5006
	StrIConv(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRCRCR"): advpl/webfuncs.inl:5143
	socketconn(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "CRNRCRNR"): advpl/webfuncs.inl:5225
	GetWebLicense(Nil, Nil)                    // W0007 (max. 1, "CR"): advpl/webfuncs.inl:5310
	HttpSetPass(Nil, Nil, Nil, Nil)            // W0007 (max. 3, "CRCRLO"): advpl/webfuncs.inl:5326
	SetProxy(Nil, Nil, Nil, Nil, Nil, Nil)     // W0007 (max. 5, "CRNRCOCOLO"): advpl/webfuncs.inl:5361
	SetNoProxyFor(Nil, Nil, Nil)               // W0007 (max. 2, "CRLO"): advpl/webfuncs.inl:5411
	HttpGetStatus(Nil, Nil, Nil)               // W0007 (max. 2, "*RLO"): advpl/webfuncs.inl:5445
	EncryptRSA(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRCRLO"): advpl/webfuncs.inl:5481
	DecryptRSA(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCR"): advpl/webfuncs.inl:5523
	AESEncrypt(Nil, Nil, Nil, Nil, Nil, Nil)   // W0007 (max. 5, "NRCRCOCOCO"): advpl/webfuncs.inl:5553
	AESDecrypt(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "NRCRCRCO"): advpl/webfuncs.inl:5747
	PrivSignRSA(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRNRCRCONO"): advpl/webfuncs.inl:6072
	PrivVeryRSA(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRNRCRCONO"): advpl/webfuncs.inl:6270
	PFX2PEM(Nil, Nil, Nil, Nil, Nil)           // W0007 (max. 4, "CRCRCRCO"): advpl/webfuncs.inl:6363
	PFXCert2PEM(Nil, Nil, Nil, Nil, Nil)       // W0007 (max. 4, "CRCRCRCO"): advpl/webfuncs.inl:6473
	PFXKey2PEM(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "CRCRCRCO"): advpl/webfuncs.inl:6575
	PFXCA2PEM(Nil, Nil, Nil, Nil, Nil)         // W0007 (max. 4, "CRCRCRCO"): advpl/webfuncs.inl:6661
	PFXInfo(Nil, Nil, Nil)                     // W0007 (max. 2, "CRCO"): advpl/webfuncs.inl:6750
	PEMInfo(Nil, Nil, Nil, Nil)                // W0007 (max. 3, "*RCONO"): advpl/webfuncs.inl:6908
	PEMGetKey(Nil, Nil, Nil)                   // W0007 (max. 2, "CRCO"): advpl/webfuncs.inl:7145
	PEMGetCert(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCO"): advpl/webfuncs.inl:7233
	PEMCertPub(Nil, Nil, Nil)                  // W0007 (max. 2, "*RCO"): advpl/webfuncs.inl:7313
	PK8Key2PEM(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "CRCRCRCO"): advpl/webfuncs.inl:7466
	PK7Key2PEM(Nil, Nil, Nil, Nil, Nil)        // W0007 (max. 4, "CRCRCRCO"): advpl/webfuncs.inl:7549
	WriteRSAPK(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRCRCR"): advpl/webfuncs.inl:7673
	HttpSSLClient(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 13, "NONONOCRCRCRNOLONONONOCOLO"): advpl/webfuncs.inl:7748
	EVPPrivSign(Nil, Nil, Nil, Nil, Nil, Nil)  // W0007 (max. 5, "*RCRNRCRCR"): advpl/webfuncs.inl:8031
	EVPPrivVery(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "*RCRNRCRCRCR"): advpl/webfuncs.inl:8221
	HSMPrivSign(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRNRCRCOLO"): advpl/webfuncs.inl:8329
	HSMPrivVery(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRNRCRCRLO"): advpl/webfuncs.inl:8390
	HSMGetCertFile(Nil, Nil, Nil, Nil, Nil)    // W0007 (max. 4, "CRCRCOLO"): advpl/webfuncs.inl:8456
	HSMGetKeyFile(Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 5, "CRCRCOLOLO"): advpl/webfuncs.inl:8514
	EVPDigest(Nil, Nil, Nil)                   // W0007 (max. 2, "CRNR"): advpl/webfuncs.inl:8640
	HSMObjList(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "NRCRLO"): advpl/webfuncs.inl:8828
	HSMModulus(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRCOLO"): advpl/webfuncs.inl:8921
	HSMExponent(Nil, Nil, Nil, Nil)            // W0007 (max. 3, "CRCOLO"): advpl/webfuncs.inl:8992
	RSAModulus(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRLRCO"): advpl/webfuncs.inl:9045
	RSAExponent(Nil, Nil, Nil, Nil)            // W0007 (max. 3, "CRLRCO"): advpl/webfuncs.inl:9080
	SMIMESign(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "*RCRCRCRCRCO"): advpl/webfuncs.inl:9121
	WDClient(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRCRCRCR*R"): advpl/webfuncs.inl:9254
	HttpCPost(Nil, Nil, Nil, Nil, Nil, Nil)    // W0007 (max. 5, "CRCONOAOCO"): advpl/webfuncs.inl:9326
	HttpCGet(Nil, Nil, Nil, Nil, Nil, Nil)     // W0007 (max. 5, "CRCONOAOCO"): advpl/webfuncs.inl:9406
	ExistDir(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "CRNOLO"): interface/srvfunctions.inl:301
	MessageBox(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "*R*RNR"): interface/srvfunctions.inl:391
	MsgAlert(Nil, Nil, Nil)                    // W0007 (max. 2, "*R*R"): interface/srvfunctions.inl:413
	MsgInfo(Nil, Nil, Nil)                     // W0007 (max. 2, "*R*R"): interface/srvfunctions.inl:442
	MsgStop(Nil, Nil, Nil)                     // W0007 (max. 2, "*R*O"): interface/srvfunctions.inl:464
	MsgRun(Nil, Nil, Nil, Nil)                 // W0007 (max. 3, "CRCOBO"): interface/srvfunctions.inl:486
	MsgYesNo(Nil, Nil, Nil)                    // W0007 (max. 2, "*R*R"): interface/srvfunctions.inl:558
	MsgNoYes(Nil, Nil, Nil)                    // W0007 (max. 2, "*R*R"): interface/srvfunctions.inl:583
	MsgRetryCal(Nil, Nil, Nil)                 // W0007 (max. 2, "*R*R"): interface/srvfunctions.inl:608
	WinExec(Nil, Nil, Nil)                     // W0007 (max. 2, "CRNO"): interface/srvfunctions.inl:633
	PtsetAcento(Nil, Nil)                      // W0007 (max. 1, "LR"): interface/srvfunctions.inl:765
	SetKey(Nil, Nil, Nil, Nil, Nil)            // W0007 (max. 4, "NRBOCOCO"): interface/srvfunctions.inl:1127
	LoadLibrary(Nil, Nil)                      // W0007 (max. 1, "CR"): interface/srvfunctions.inl:1327
	FreeLibrary(Nil, Nil)                      // W0007 (max. 1, "NR"): interface/srvfunctions.inl:1345
	GetProcAddress(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 34, "NRCRLRNRNONONONONONONONONONONONONONONONONONONONONONONONONONONONONONO"): interface/srvfunctions.inl:1363
	ExecInClient(Nil, Nil, Nil)                // W0007 (max. 2, "NRAO"): interface/srvfunctions.inl:1401
	ExecInDllOpen(Nil, Nil)                    // W0007 (max. 1, "CR"): interface/srvfunctions.inl:1449
	ExecInDllRun(Nil, Nil, Nil, Nil)           // W0007 (max. 3, "NRNRCR"): interface/srvfunctions.inl:1465
	ExeDllRun2(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "NRNRCR"): interface/srvfunctions.inl:1483
	ExeDllRun3(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "NRNRCR"): interface/srvfunctions.inl:1509
	ExecInDllClose(Nil, Nil)                   // W0007 (max. 1, "NR"): interface/srvfunctions.inl:1533
	GetProfInt(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRCRNR"): interface/srvfunctions.inl:1549
	GetProfString(Nil, Nil, Nil, Nil, Nil)     // W0007 (max. 4, "CRCRCRLO"): interface/srvfunctions.inl:1565
	GetPvProfileInt(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRNRCRNONO"): interface/srvfunctions.inl:1589
	GetPvProfString(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRCRCRNONO"): interface/srvfunctions.inl:1611
	GetSrvProfString(Nil, Nil, Nil)            // W0007 (max. 2, "CRCR"): interface/srvfunctions.inl:1634
	WriteProfString(Nil, Nil, Nil, Nil, Nil)   // W0007 (max. 4, "CRCRCRLO"): interface/srvfunctions.inl:1654
	WritePProString(Nil, Nil, Nil, Nil, Nil)   // W0007 (max. 4, "CRCRCRCR"): interface/srvfunctions.inl:1678
	DeleteSectionIni(Nil, Nil, Nil)            // W0007 (max. 2, "CRCR"): interface/srvfunctions.inl:1703
	DeleteKeyIni(Nil, Nil, Nil, Nil)           // W0007 (max. 3, "CRCRCR"): interface/srvfunctions.inl:1719
	WriteSrvProfString(Nil, Nil, Nil)          // W0007 (max. 2, "CRCR"): interface/srvfunctions.inl:1735
	GetIniSessions(Nil, Nil, Nil)              // W0007 (max. 2, "CRNO"): interface/srvfunctions.inl:1811
	GetIniKeys(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRCRNO"): interface/srvfunctions.inl:1836
	WaitRun(Nil, Nil, Nil)                     // W0007 (max. 2, "CRNO"): interface/srvfunctions.inl:1941
	WaitRunSrv(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRLRCR"): interface/srvfunctions.inl:1982
	MsgWait(Nil, Nil, Nil, Nil)                // W0007 (max. 3, "CRCONO"): interface/srvfunctions.inl:2074
	SetRmtDate(Nil, Nil)                       // W0007 (max. 1, "DR"): interface/srvfunctions.inl:2119
	GetSenhAp(Nil, Nil, Nil, Nil)              // W0007 (max. 3, "CRCRCR"): interface/srvfunctions.inl:2135
	GetDtoVal(Nil, Nil)                        // W0007 (max. 1, "CR"): interface/srvfunctions.inl:2156
	GetDtoDate(Nil, Nil)                       // W0007 (max. 1, "CR"): interface/srvfunctions.inl:2199
	ShellExecute(Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 5, "CRCRCRCRNR"): interface/srvfunctions.inl:2413
	RunCommand(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRCOCO"): interface/srvfunctions.inl:2443
	PlayWave(Nil, Nil)                         // W0007 (max. 1, "CR"): interface/srvfunctions.inl:2489
	PtSetTheme(Nil, Nil)                       // W0007 (max. 1, "CR"): interface/srvfunctions.inl:2576
	SetFlatControls(Nil, Nil)                  // W0007 (max. 1, "LR"): interface/srvfunctions.inl:2626
	CreateSession(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 33, "CRORCRCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCOCO"): interface/srvfunctions.inl:2644
	SessionKey(Nil, Nil)                       // W0007 (max. 1, "CR"): interface/srvfunctions.inl:2694
	PtRunInSession(Nil, Nil, Nil)              // W0007 (max. 2, "CRCR"): interface/srvfunctions.inl:3612
	PtKillSession(Nil, Nil)                    // W0007 (max. 1, "CR"): interface/srvfunctions.inl:3629
	APGenTemplate(Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 5, "CRCRARCRCR"): interface/srvfunctions.inl:3646
	CopytoClipboard(Nil, Nil)                  // W0007 (max. 1, "CR"): interface/srvfunctions.inl:3901
	__DeleteRmt(Nil, Nil)                      // W0007 (max. 1, "CR"): interface/srvfunctions.inl:4181
	AddFontAlias(Nil, Nil, Nil)                // W0007 (max. 2, "CRCR"): interface/srvfunctions.inl:4293
	AddCssRule(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCR"): interface/srvfunctions.inl:4317
	SetCSS(Nil, Nil)                           // W0007 (max. 1, "CR"): interface/srvfunctions.inl:4341
	SetDefCaption(Nil, Nil)                    // W0007 (max. 1, "CR"): interface/srvfunctions.inl:4362
	GetFontPixWidths(Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 5, "CRNRLOLOLO"): interface/srvfunctions.inl:4412
	GetHeightFont(Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 5, "CRNRLOLOLO"): interface/srvfunctions.inl:4523
	GetStringPixSize(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "CRCRNRLOLOLO"): interface/srvfunctions.inl:4568
	SetTransparentColor(Nil, Nil, Nil)         // W0007 (max. 2, "NRNR"): interface/srvfunctions.inl:4717
	SetCorretor(Nil, Nil, Nil)                 // W0007 (max. 2, "CRCO"): interface/srvfunctions.inl:4738
	setStyle(Nil, Nil)                         // W0007 (max. 1, "NR"): interface/srvfunctions.inl:4777
	SetImgDict(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCR"): interface/srvfunctions.inl:4799
	CSSDictAdd(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCR"): interface/srvfunctions.inl:4823
	VVSpeak(Nil, Nil)                          // W0007 (max. 1, "CR"): interface/srvfunctions.inl:4847
	localToUtc(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRCRNO"): interface/srvfunctions.inl:4925
	utcToLocal(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRCRNO"): interface/srvfunctions.inl:4971
	file2Printer(Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 8, "CRCRCONOLOCOCOCO"): interface/srvfunctions.inl:5084
	ColorToRGB(Nil, Nil)                       // W0007 (max. 1, "NR"): interface/srvfunctions.inl:5780
	ExecLib(Nil, Nil)                          // W0007 (max. 1, "JR"): interface/srvfunctions.inl:5900
	parser(Nil, Nil, Nil, Nil)                 // W0007 (max. 3, "CRCR*O"): interface/srvfunctions.inl:6401
	tokenizer(Nil, Nil, Nil, Nil)              // W0007 (max. 3, "CRCRAR"): interface/srvfunctions.inl:6552
	GetAppPath(Nil, Nil)                       // W0007 (max. 1, "CR"): interface/srvfunctions.inl:6628
	PreparePrint(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "LRCRLRCRLONO"): interface/srvprinterfunctions.inl:86
	PrintOut(Nil, Nil, Nil, Nil, Nil, Nil)     // W0007 (max. 5, "NRNR*OCOOO"): interface/srvprinterfunctions.inl:117
	RawPrintOut(Nil, Nil)                      // W0007 (max. 1, "CR"): interface/srvprinterfunctions.inl:146
	SetPrc(Nil, Nil, Nil)                      // W0007 (max. 2, "NRNR"): interface/srvprinterfunctions.inl:419
	DevOut(Nil, Nil)                           // W0007 (max. 1, "CR"): interface/srvprinterfunctions.inl:467
	DevOutPict(Nil, Nil, Nil)                  // W0007 (max. 2, "*RCR"): interface/srvprinterfunctions.inl:483
	DevPos(Nil, Nil, Nil)                      // W0007 (max. 2, "NRNR"): interface/srvprinterfunctions.inl:501
	GetImpWindows(Nil, Nil)                    // W0007 (max. 1, "LR"): interface/srvprinterfunctions.inl:550
	GetPortActive(Nil, Nil)                    // W0007 (max. 1, "LR"): interface/srvprinterfunctions.inl:666
	GetImpInf(Nil, Nil, Nil)                   // W0007 (max. 2, "CRNO"): interface/srvprinterfunctions.inl:807
	ChkBmpRlt(Nil, Nil)                        // W0007 (max. 1, "CR"): interface/srvprinterfunctions.inl:1104
	RmvToken(Nil, Nil, Nil)                    // W0007 (max. 2, "CRCR"): interface/srvprinterfunctions.inl:1123
	SndToPrnWin(Nil, Nil, Nil, Nil, Nil, Nil)  // W0007 (max. 5, "CRLRLRNRNR"): interface/srvprinterfunctions.inl:1139
	FGL_DRAWBOX(Nil, Nil, Nil, Nil, Nil, Nil)  // W0007 (max. 5, "NRNRNRNRNO"): logix/logixfuncs.cpp:41
	SHOWHELP(Nil, Nil)                         // W0007 (max. 1, "NR"): logix/logixfuncs.cpp:90
	SET_COUNT(Nil, Nil)                        // W0007 (max. 1, "*R"): logix/logixfuncs.cpp:118
	fgl_dialog_setcurrline(Nil, Nil, Nil)      // W0007 (max. 2, "*R*R"): logix/logixfuncs.cpp:194
	MDY(Nil, Nil, Nil, Nil)                    // W0007 (max. 3, "*R*R*R"): logix/logixfuncs.cpp:346
	LENGTH(Nil, Nil)                           // W0007 (max. 1, "*R"): logix/logixfuncs.cpp:436
	ORD(Nil, Nil)                              // W0007 (max. 1, "*R"): logix/logixfuncs.cpp:503
	WEEKDAY(Nil, Nil)                          // W0007 (max. 1, "*R"): logix/logixfuncs.cpp:531
	INFIELD(Nil, Nil)                          // W0007 (max. 1, "*R"): logix/logixfuncs.cpp:1181
	DOWNSHIFT(Nil, Nil)                        // W0007 (max. 1, "*R"): logix/logixfuncs.cpp:1230
	UPSHIFT(Nil, Nil)                          // W0007 (max. 1, "*R"): logix/logixfuncs.cpp:1263
	FGL_KEYVAL(Nil, Nil)                       // W0007 (max. 1, "*R"): logix/logixfuncs.cpp:1504
	FGL_GETENV(Nil, Nil)                       // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:1545
	FGL_SETENV(Nil, Nil, Nil)                  // W0007 (max. 2, "CRCO"): logix/logixfuncs.cpp:1594
	ARG_VAL(Nil, Nil)                          // W0007 (max. 1, "NR"): logix/logixfuncs.cpp:1668
	FGL_WINBUTTON(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "*R*R*R*R*RNR"): logix/logixfuncs.cpp:1720
	FGL_DIALOG_SETKEYLABEL(Nil, Nil, Nil)      // W0007 (max. 2, "*R*R"): logix/logixfuncs.cpp:1807
	fgl_winprompt(Nil, Nil, Nil, Nil, Nil, Nil, Nil) // W0007 (max. 6, "NRNR*R*RNRNR"): logix/logixfuncs.cpp:1962
	fgl_winmessage(Nil, Nil, Nil, Nil)         // W0007 (max. 3, "*R*R*R"): logix/logixfuncs.cpp:2008
	ASCII(Nil, Nil)                            // W0007 (max. 1, "*R"): logix/logixfuncs.cpp:2064
	_4GLReplace(Nil, Nil, Nil, Nil, Nil)       // W0007 (max. 4, "*RNR*O*O"): logix/logixfuncs.cpp:2127
	STARTLOG(Nil, Nil)                         // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:2292
	ERRORLOG(Nil, Nil)                         // W0007 (max. 1, "*R"): logix/logixfuncs.cpp:2335
	fgl_getresource(Nil, Nil)                  // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:2365
	fgl_setResource(Nil, Nil, Nil)             // W0007 (max. 2, "CRCO"): logix/logixfuncs.cpp:2420
	fgl_formfield_getoption(Nil, Nil)          // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:2467
	spac(Nil, Nil)                             // W0007 (max. 1, "NR"): logix/logixfuncs.cpp:2545
	LOAD_IMAGE(Nil, Nil, Nil)                  // W0007 (max. 2, "CRNO"): logix/logixfuncs.cpp:2683
	SAVE_IMAGE(Nil, Nil, Nil, Nil)             // W0007 (max. 3, "CRYRNO"): logix/logixfuncs.cpp:2773
	SHOW_IMAGE(Nil, Nil, Nil)                  // W0007 (max. 2, "YRCR"): logix/logixfuncs.cpp:2849
	SetHelpHandler(Nil, Nil)                   // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:3031
	RunOnClient(Nil, Nil)                      // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:3064
	RGB(Nil, Nil, Nil, Nil)                    // W0007 (max. 3, "NRNRNR"): logix/logixfuncs.cpp:3103
	CapitalizeStr(Nil, Nil)                    // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:3246
	Find4GLFunction(Nil, Nil, Nil)             // W0007 (max. 2, "CRNO"): logix/logixfuncs.cpp:3370
	FindObject(Nil, Nil)                       // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:3447
	Find4GLProgram(Nil, Nil)                   // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:3489
	FillChar(Nil, Nil, Nil, Nil)               // W0007 (max. 3, "*RCRNO"): logix/logixfuncs.cpp:3523
	ISCURSORDECLARED(Nil, Nil)                 // W0007 (max. 1, "*R"): logix/logixfuncs.cpp:3916
	getrpoinfo(Nil, Nil)                       // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:4572
	RunInSession(Nil, Nil, Nil)                // W0007 (max. 2, "CRCR"): logix/logixfuncs.cpp:4659
	KillSession(Nil, Nil)                      // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:4676
	_CallFunction(Nil, Nil)                    // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:5018
	SetOracleStmtCache(Nil, Nil, Nil)          // W0007 (max. 2, "NRNO"): logix/logixfuncs.cpp:5117
	DBTableExists(Nil, Nil)                    // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:5174
	DBTriggerExists(Nil, Nil)                  // W0007 (max. 1, "CR"): logix/logixfuncs.cpp:5281
	VarSetUID(Nil, Nil, Nil)                   // W0007 (max. 2, "CRLO"): topfuncs_lite.cpp:898
Return cText

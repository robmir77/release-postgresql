/* TEMPLATE EMAIL */
INSERT INTO eplusop.apl_mtd_eml_template
(id, cd_codice, dl_descrizione, qr_oggetto_query, qr_messaggio_query, qr_cc_query, qr_ccn_query, ht_template, fl_allegati, dt_inizio_validita, dt_fine_validita)
VALUES('341753ba-8cca-48c0-bb4e-b92292f1eb8b'::uuid, 'RIP_COMUNICAZIONE_ESITO_PROGRESS', 'Email notifica esito Progress Report KA220', 'SELECT ''Programma ERASMUS+ - KA220 - Comunicazione esito Progress Report {{projectcode}}''', NULL, NULL, NULL, 'Gentile Beneficiario,<br /><br />
con la presente si comunica che l&apos;Agenzia Nazionale Erasmus+ INDIRE ha concluso l&apos;analisi del Progress Report del progetto <br /><br />
{{projectcode}}<br /><br />
presentato entro la scadenza prevista.
<br /><br />
&Egrave; necessario accedere alla piattaforma MyErasmus tramite il link <a href="https://myerasmus.indire.it/eplusop">https://myerasmus.indire.it/eplusop</a> nella sezione Dossier Progetti per visualizzare e scaricare la documentazione relativa alla valutazione del Progress Report; si prega di seguire i passaggi indicati di seguito:<br /><br />
<ol>
	<li>Tramite il link riportato in questa email &egrave; possibile accedere alla piattaforma MyErasmus</li>
	<li>Dal menù a sinistra seguire il percorso "Fasi processo amministrativo" -> "Dossier progetti"</li>
	<li>Nella sezione "Filtri", inserire nel campo "Codice progetto" il codice: {{projectcode}} .</li>
	<li>Cliccare sull''icona a forma di matita in corrispondenza del progetto per aprirne il dossier.</li>
	<li>All''interno del dossier, accedere alla sezione "Documenti".</li>
	<li>Nei filtri di ricerca disponibili posizionarsi sul campoo Tipologia e selezionare dall''elenco la voce "Comunicazione esito Progress Report".</li>
	<li>Attivare la ricerca facendo click sul pulsante "Cerca".</li>
	<li>Dall''elenco dei risultati di ricerca sarà possibile visualizzare un''anteprima o effettuare il download del docuemnto.</li>
	<ol type="a">
			<li>Per visualizzare l''anteprima del documento cliccare sull''icona <span style="background-color:#3f51b5;color:#ffffff;font-size:10px;font-weight:bold;padding:1px 3px;border-radius:2px;">PDF</span> (simbolo del pdf) in corrispondenza della riga del risultato di ricerca di interesse.</li>
			<li>Per attivare il download cliccare sull''icona <span style="color:#3f51b5;font-weight:bold;border-bottom:2px solid #3f51b5;">&#8595;</span> (freccia rivolta verso il basso con una linea sottostante) in corrispondenza della riga del risultato di ricerca di interesse.</li>	
	</ol>
</ol>
<br/><br/>Per eventuali problemi tecnici rivolgersi a <a href="mailto:servizio.indire@csi.it">servizio.indire@csi.it</a>.
	', 'NO ', '2026-05-21', '2444-12-31');
INSERT INTO eplusop.apl_mtd_eml_template
(id, cd_codice, dl_descrizione, qr_oggetto_query, qr_messaggio_query, qr_cc_query, qr_ccn_query, ht_template, fl_allegati, dt_inizio_validita, dt_fine_validita)
VALUES('d0d5698f-1306-445b-8314-14ee3ac67748'::uuid, 'RIP_ULT_INV_RPT', 'Report Intermedi - Email notifica ultimatum sollecito richiesta invio report', 'SELECT ''Programma ERASMUS+ Secondo sollecito invio {{tipo_report}} - {{projectcode}}''', NULL, NULL, NULL, '
Gentile Beneficiario,<br/>
<br/>con la presente si invita a provvedere alla richiesta di {{tipo_richiesta}} relativa al progetto {{projectcode}} entro la data di scadenza indicata nel documento disponibile in Myerasmus.<br/>
<br/>Link di accesso al sistema myErasmus: <a href="https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti">https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti</a>
<br/>
<br/>Tramite il link riportato in questa email &egrave; possibile accedere alla pagina Dossier Progetti. Per completare la richiesta di integrazione, si prega di seguire i passaggi indicati di seguito.
<ol>
	<li>Nella sezione "Filtri", inserire nel campo "Codice progetto" il codice del progetto oggetto della richiesta di integrazione.</li>
	<li>Cliccare sull''icona a forma di matita in corrispondenza del progetto per aprirne il dossier.</li>
	<li>All''interno del dossier, accedere alla sezione "Richieste".</li>
	<li>Cliccare sull''icona circolare di colore rosa nella colonna "Presa in carico", in corrispondenza della richiesta ricevuta.</li>
	<li>Inserire eventuali note (campo facoltativo) e confermare l''operazione.</li>
	<li>Selezionare la scheda "In carico".</li>
	<li>Cliccare sull''icona "&gt;" (freccia rivolta verso destra con una linea sottostante) in corrispondenza della richiesta.</li>
	<li>Per evadere la richiesta fare click sul segno di spunta rosso nella colonna "Evadi", inserire una nota facoltativa e confermare l''operazione attivando il pulsante "Conferma".</li>
</ol>A questo punto la richiesta di integrazione risulta evasa ed &egrave; consultabile nella scheda "Evase".<br/>

<br/><br/>Per eventuali problemi tecnici rivolgersi a <a href="mailto:servizio.indire@csi.it">servizio.indire@csi.it</a>.
', 'NO ', '2026-05-22', '2444-12-31');
INSERT INTO eplusop.apl_mtd_eml_template
(id, cd_codice, dl_descrizione, qr_oggetto_query, qr_messaggio_query, qr_cc_query, qr_ccn_query, ht_template, fl_allegati, dt_inizio_validita, dt_fine_validita)
VALUES('18bb0713-ca2c-42d6-bacd-0841b513779e'::uuid, 'RIP_RICH_INT_ACC_PROG', 'Report Intermedi - Email notifica richiesta integrazione Accreditation Progress Report', 'SELECT ''Programma ERASMUS+ {{tipo_richiesta}} - {{projectcode}}''', NULL, NULL, NULL, '
Gentile Beneficiario,<br/>
<br/>con la presente si invita a provvedere alla {{tipo_richiesta}} relativa al progetto {{projectcode}} entro la data di scadenza indicata nel documento disponibile in Myerasmus.<br/>
<br/>Link di accesso al sistema myErasmus: <a href="https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti">https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti</a>
<br/>
<br/>Tramite il link riportato in questa email &egrave; possibile accedere alla pagina Dossier Progetti. Per completare la richiesta di integrazione, si prega di seguire i passaggi indicati di seguito.
<ol>
	<li>Nella sezione "Filtri", inserire nel campo "Codice progetto" il codice del progetto oggetto della richiesta di integrazione.</li>
	<li>Cliccare sull''icona a forma di matita in corrispondenza del progetto per aprirne il dossier.</li>
	<li>All''interno del dossier, accedere alla sezione "Richieste".</li>
	<li>Cliccare sull''icona circolare di colore rosa nella colonna "Presa in carico", in corrispondenza della richiesta ricevuta.</li>
	<li>Inserire eventuali note (campo facoltativo) e confermare l''operazione.</li>
	<li>Selezionare la scheda "In carico".</li>
	<li>Cliccare sull''icona "&gt;" (freccia rivolta verso destra con una linea sottostante) in corrispondenza della richiesta.</li>
	<li>Per evadere la richiesta <!--NO_KA220-->senza caricare allegati <!--/NO_KA220-->fare click sul segno di spunta rosso nella colonna "Evadi", inserire una nota facoltativa e confermare l''operazione attivando il pulsante "Conferma".</li>
	<!--NO_KA220--><li>Qualora fosse necessario inserire degli allegati seguire le seguenti istruzioni:
		<ol type="a">
			<li>Cliccare su "Aggiungi allegati".</li>
			<li>Per ciascun documento da caricare, cliccare sul pulsante "Scegli il file" nella riga corrispondente e selezionare il file dal proprio dispositivo. I documenti obbligatori sono contrassegnati da un asterisco rosso (*). &Egrave; possibile caricare documentazione ulteriore tramite la riga "Altro".</li>
			<li>Dopo aver selezionato il file, cliccare sull''icona a forma di freccia blu rivolta verso l''alto nella stessa riga per completare il caricamento.</li>
			<li>Ripetere i passaggi b e c per ciascun documento obbligatorio. Una volta caricato, ciascun file pu&ograve; essere scaricato, visualizzato in anteprima o eliminato; per aggiungere ulteriori file relativi alla stessa tipologia di documento, cliccare sul pulsante verde con il simbolo "+".</li>
			<li>Dopo aver caricato tutti gli eventuali allegati, cliccare sul pulsante "Invia".</li>
			<li>Confermare l''invio cliccando su "S&igrave;".</li>
		</ol>
	</li><!--/NO_KA220-->
</ol>A questo punto la richiesta di integrazione risulta evasa ed &egrave; consultabile nella scheda "Evase".<br/>
<br/>La documentazione trasmessa sar&agrave; valutata dall’Agenzia Nazionale. Al termine della verifica, con la chiusura della richiesta di integrazione, verr&agrave; inviata una comunicazione via mail contenente l''esito.

<br/><br/>Per eventuali problemi tecnici rivolgersi a <a href="mailto:servizio.indire@csi.it">servizio.indire@csi.it</a>.
', 'NO ', '2026-05-22', '2444-12-31');
INSERT INTO eplusop.apl_mtd_eml_template
(id, cd_codice, dl_descrizione, qr_oggetto_query, qr_messaggio_query, qr_cc_query, qr_ccn_query, ht_template, fl_allegati, dt_inizio_validita, dt_fine_validita)
VALUES('d9d364c2-23c2-4a08-bab8-6ace2748b445'::uuid, 'RIP_SOLL_RICH_INT', 'Report Intermedi - Email notifica sollecito richiesta integrazione report', 'SELECT ''Programma ERASMUS+ {{tipo_richiesta}} - {{projectcode}}''', NULL, NULL, NULL, '
Gentile Beneficiario,<br/>
<br/>con la presente si sollecita l’invio dell’integrazione del {{tipo_report}} relativo al progetto {{projectcode}} entro la data di scadenza indicata nel documento disponibile in Myerasmus.<br/>

<br/>Link di accesso al sistema myErasmus: <a href="https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti">https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti</a>
<br/>
<br/>Tramite il link riportato in questa email &egrave; possibile accedere alla pagina Dossier Progetti. Per completare la richiesta di integrazione, si prega di seguire i passaggi indicati di seguito.
<ol>
	<li>Nella sezione "Filtri", inserire nel campo "Codice progetto" il codice del progetto oggetto della richiesta di integrazione.</li>
	<li>Cliccare sull''icona a forma di matita in corrispondenza del progetto per aprirne il dossier.</li>
	<li>All''interno del dossier, accedere alla sezione "Richieste".</li>
	<li>Cliccare sull''icona circolare di colore rosa nella colonna "Presa in carico", in corrispondenza della richiesta ricevuta.</li>
	<li>Inserire eventuali note (campo facoltativo) e confermare l''operazione.</li>
	<li>Selezionare la scheda "In carico".</li>
	<li>Cliccare sull''icona "&gt;" (freccia rivolta verso destra con una linea sottostante) in corrispondenza della richiesta.</li>
	<li>Per evadere la richiesta fare click sul segno di spunta rosso nella colonna "Evadi", inserire una nota facoltativa e confermare l''operazione attivando il pulsante "Conferma".</li>
</ol>A questo punto la richiesta di integrazione risulta evasa ed &egrave; consultabile nella scheda "Evase".<br/>

<br/><br/>Per eventuali problemi tecnici rivolgersi a <a href="mailto:servizio.indire@csi.it">servizio.indire@csi.it</a>.
', 'NO ', '2026-05-22', '2444-12-31');
INSERT INTO eplusop.apl_mtd_eml_template
(id, cd_codice, dl_descrizione, qr_oggetto_query, qr_messaggio_query, qr_cc_query, qr_ccn_query, ht_template, fl_allegati, dt_inizio_validita, dt_fine_validita)
VALUES('4e437351-7291-41cb-a881-0e10a009d81e'::uuid, 'RIP_SOLL_INV_RPT', 'Report Intermedi - Email notifica sollecito richiesta invio report', 'SELECT ''Programma ERASMUS+ Sollecito invio {{tipo_report}} - {{projectcode}}''', NULL, NULL, NULL, '
Gentile Beneficiario,<br/>
<br/>con la presente si sollecita con urgenza l’invio del {{tipo_report}} relativo al progetto {{projectcode}} entro la data di scadenza indicata nel documento disponibile in Myerasmus.<br/>
<br/>Link di accesso al sistema myErasmus: <a href="https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti">https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti</a>
<br/>
<br/>Tramite il link riportato in questa email &egrave; possibile accedere alla pagina Dossier Progetti. Per completare la richiesta di integrazione, si prega di seguire i passaggi indicati di seguito.
<ol>
	<li>Nella sezione "Filtri", inserire nel campo "Codice progetto" il codice del progetto oggetto della richiesta di integrazione.</li>
	<li>Cliccare sull''icona a forma di matita in corrispondenza del progetto per aprirne il dossier.</li>
	<li>All''interno del dossier, accedere alla sezione "Richieste".</li>
	<li>Cliccare sull''icona circolare di colore rosa nella colonna "Presa in carico", in corrispondenza della richiesta ricevuta.</li>
	<li>Inserire eventuali note (campo facoltativo) e confermare l''operazione.</li>
	<li>Selezionare la scheda "In carico".</li>
	<li>Cliccare sull''icona "&gt;" (freccia rivolta verso destra con una linea sottostante) in corrispondenza della richiesta.</li>
	<li>Per evadere la richiesta fare click sul segno di spunta rosso nella colonna "Evadi", inserire una nota facoltativa e confermare l''operazione attivando il pulsante "Conferma".</li>
</ol>A questo punto la richiesta di integrazione risulta evasa ed &egrave; consultabile nella scheda "Evase".<br/>

<br/><br/>Per eventuali problemi tecnici rivolgersi a <a href="mailto:servizio.indire@csi.it">servizio.indire@csi.it</a>.', 'NO ', '2026-05-22', '2444-12-31');
INSERT INTO eplusop.apl_mtd_eml_template
(id, cd_codice, dl_descrizione, qr_oggetto_query, qr_messaggio_query, qr_cc_query, qr_ccn_query, ht_template, fl_allegati, dt_inizio_validita, dt_fine_validita)
VALUES('f909c838-9cee-46b5-aa23-10c2e95d58e1'::uuid, 'RIP_ULT_SOLL_RICH_INT', 'MAIL DI TU - Report Intermedi - Email notifica ultimatum sollecito richiesta integrazione report', 'SELECT ''Programma ERASMUS+ {{tipo_richiesta}} - {{projectcode}}''', NULL, NULL, NULL, '
Gentile Beneficiario,<br/>
<br/>con la presente si invita a provvedere alla richiesta di {{tipo_richiesta}} relativa al progetto {{projectcode}} entro la data di scadenza indicata nel documento disponibile in Myerasmus.<br/>
<br/>Link di accesso al sistema myErasmus: <a href="https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti">https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti</a>
<br/>
<br/>Tramite il link riportato in questa email &egrave; possibile accedere alla pagina Dossier Progetti. Per completare la richiesta di integrazione, si prega di seguire i passaggi indicati di seguito.
<ol>
	<li>Nella sezione "Filtri", inserire nel campo "Codice progetto" il codice del progetto oggetto della richiesta di integrazione.</li>
	<li>Cliccare sull''icona a forma di matita in corrispondenza del progetto per aprirne il dossier.</li>
	<li>All''interno del dossier, accedere alla sezione "Richieste".</li>
	<li>Cliccare sull''icona circolare di colore rosa nella colonna "Presa in carico", in corrispondenza della richiesta ricevuta.</li>
	<li>Inserire eventuali note (campo facoltativo) e confermare l''operazione.</li>
	<li>Selezionare la scheda "In carico".</li>
	<li>Cliccare sull''icona "&gt;" (freccia rivolta verso destra con una linea sottostante) in corrispondenza della richiesta.</li>
	<li>Per evadere la richiesta fare click sul segno di spunta rosso nella colonna "Evadi", inserire una nota facoltativa e confermare l''operazione attivando il pulsante "Conferma".</li>
</ol>A questo punto la richiesta di integrazione risulta evasa ed &egrave; consultabile nella scheda "Evase".<br/>

<br/><br/>Per eventuali problemi tecnici rivolgersi a <a href="mailto:servizio.indire@csi.it">servizio.indire@csi.it</a>.', 'NO ', '2026-05-22', '2444-12-31');
INSERT INTO eplusop.apl_mtd_eml_template
(id, cd_codice, dl_descrizione, qr_oggetto_query, qr_messaggio_query, qr_cc_query, qr_ccn_query, ht_template, fl_allegati, dt_inizio_validita, dt_fine_validita)
VALUES('0274600c-6c88-4966-b762-f14067448376'::uuid, 'RIP_RICH_INT_PER', 'Email notifica  richiesta integrazione Periodic Report', 'SELECT ''Programma ERASMUS+ {{tipo_richiesta}} - {{projectcode}}''', NULL, NULL, NULL, '
Gentile Beneficiario,<br/>
<br/>con la presente si invita a provvedere alla {{tipo_richiesta}} relativa al progetto {{projectcode}} entro la data di scadenza indicata nel documento disponibile in Myerasmus.<br/>
<br/>Link di accesso al sistema myErasmus: <a href="https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti">https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti</a>
<br/>
<br/>Tramite il link riportato in questa email &egrave; possibile accedere alla pagina Dossier Progetti. Per completare la richiesta di integrazione, si prega di seguire i passaggi indicati di seguito.
<ol>
	<li>Nella sezione "Filtri", inserire nel campo "Codice progetto" il codice del progetto oggetto della richiesta di integrazione.</li>
	<li>Cliccare sull''icona a forma di matita in corrispondenza del progetto per aprirne il dossier.</li>
	<li>All''interno del dossier, accedere alla sezione "Richieste".</li>
	<li>Cliccare sull''icona circolare di colore rosa nella colonna "Presa in carico", in corrispondenza della richiesta ricevuta.</li>
	<li>Inserire eventuali note (campo facoltativo) e confermare l''operazione.</li>
	<li>Selezionare la scheda "In carico".</li>
	<li>Cliccare sull''icona "&gt;" (freccia rivolta verso destra con una linea sottostante) in corrispondenza della richiesta.</li>
	<li>Per evadere la richiesta <!--NO_KA220-->senza caricare allegati <!--/NO_KA220-->fare click sul segno di spunta rosso nella colonna "Evadi", inserire una nota facoltativa e confermare l''operazione attivando il pulsante "Conferma".</li>
	<!--NO_KA220--><li>Qualora fosse necessario inserire degli allegati seguire le seguenti istruzioni:
		<ol type="a">
			<li>Cliccare su "Aggiungi allegati".</li>
			<li>Per ciascun documento da caricare, cliccare sul pulsante "Scegli il file" nella riga corrispondente e selezionare il file dal proprio dispositivo. I documenti obbligatori sono contrassegnati da un asterisco rosso (*). &Egrave; possibile caricare documentazione ulteriore tramite la riga "Altro".</li>
			<li>Dopo aver selezionato il file, cliccare sull''icona a forma di freccia blu rivolta verso l''alto nella stessa riga per completare il caricamento.</li>
			<li>Ripetere i passaggi b e c per ciascun documento obbligatorio. Una volta caricato, ciascun file pu&ograve; essere scaricato, visualizzato in anteprima o eliminato; per aggiungere ulteriori file relativi alla stessa tipologia di documento, cliccare sul pulsante verde con il simbolo "+".</li>
			<li>Dopo aver caricato tutti gli eventuali allegati, cliccare sul pulsante "Invia".</li>
			<li>Confermare l''invio cliccando su "S&igrave;".</li>
		</ol>
	</li><!--/NO_KA220-->
</ol>A questo punto la richiesta di integrazione risulta evasa ed &egrave; consultabile nella scheda "Evase".<br/>
<br/>La documentazione trasmessa sar&agrave; valutata dall’Agenzia Nazionale. Al termine della verifica, con la chiusura della richiesta di integrazione, verr&agrave; inviata una comunicazione via mail contenente l''esito.

<br/><br/>Per eventuali problemi tecnici rivolgersi a <a href="mailto:servizio.indire@csi.it">servizio.indire@csi.it</a>.
', 'NO ', '2026-05-22', '2444-12-31');
INSERT INTO eplusop.apl_mtd_eml_template
(id, cd_codice, dl_descrizione, qr_oggetto_query, qr_messaggio_query, qr_cc_query, qr_ccn_query, ht_template, fl_allegati, dt_inizio_validita, dt_fine_validita)
VALUES('f4360f15-ed2e-4fc6-bebc-86505f894566'::uuid, 'RIP_RICH_INT_PROG', 'Email notifica richiesta integrazione Progress Report', 'SELECT '' Programma ERASMUS+ {{tipo_richiesta}} - {{projectcode}}''', NULL, NULL, NULL, '
Gentile Beneficiario,<br/>
<br/>con la presente si invita a provvedere alla {{tipo_richiesta}} relativa al progetto {{projectcode}} entro la data di scadenza indicata nel documento disponibile in Myerasmus.<br/>
<br/>Link di accesso al sistema myErasmus: <a href="https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti">https://myerasmus.indire.it/eplusop/fpa/dossier-progetti/elenco-progetti</a>
<br/>
<br/>Tramite il link riportato in questa email &egrave; possibile accedere alla pagina Dossier Progetti. Per completare la richiesta di integrazione, si prega di seguire i passaggi indicati di seguito.
<ol>
	<li>Nella sezione "Filtri", inserire nel campo "Codice progetto" il codice del progetto oggetto della richiesta di integrazione.</li>
	<li>Cliccare sull''icona a forma di matita in corrispondenza del progetto per aprirne il dossier.</li>
	<li>All''interno del dossier, accedere alla sezione "Richieste".</li>
	<li>Cliccare sull''icona circolare di colore rosa nella colonna "Presa in carico", in corrispondenza della richiesta ricevuta.</li>
	<li>Inserire eventuali note (campo facoltativo) e confermare l''operazione.</li>
	<li>Selezionare la scheda "In carico".</li>
	<li>Cliccare sull''icona "&gt;" (freccia rivolta verso destra con una linea sottostante) in corrispondenza della richiesta.</li>
	<li>Per evadere la richiesta <!--NO_KA220-->senza caricare allegati <!--/NO_KA220-->fare click sul segno di spunta rosso nella colonna "Evadi", inserire una nota facoltativa e confermare l''operazione attivando il pulsante "Conferma".</li>
	<!--NO_KA220--><li>Qualora fosse necessario inserire degli allegati seguire le seguenti istruzioni:
		<ol type="a">
			<li>Cliccare su "Aggiungi allegati".</li>
			<li>Per ciascun documento da caricare, cliccare sul pulsante "Scegli il file" nella riga corrispondente e selezionare il file dal proprio dispositivo. I documenti obbligatori sono contrassegnati da un asterisco rosso (*). &Egrave; possibile caricare documentazione ulteriore tramite la riga "Altro".</li>
			<li>Dopo aver selezionato il file, cliccare sull''icona a forma di freccia blu rivolta verso l''alto nella stessa riga per completare il caricamento.</li>
			<li>Ripetere i passaggi b e c per ciascun documento obbligatorio. Una volta caricato, ciascun file pu&ograve; essere scaricato, visualizzato in anteprima o eliminato; per aggiungere ulteriori file relativi alla stessa tipologia di documento, cliccare sul pulsante verde con il simbolo "+".</li>
			<li>Dopo aver caricato tutti gli eventuali allegati, cliccare sul pulsante "Invia".</li>
			<li>Confermare l''invio cliccando su "S&igrave;".</li>
		</ol>
	</li><!--/NO_KA220-->
</ol>A questo punto la richiesta di integrazione risulta evasa ed &egrave; consultabile nella scheda "Evase".<br/>
<br/>La documentazione trasmessa sar&agrave; valutata dall’Agenzia Nazionale. Al termine della verifica, con la chiusura della richiesta di integrazione, verr&agrave; inviata una comunicazione via mail contenente l''esito.

<br/><br/>Per eventuali problemi tecnici rivolgersi a <a href="mailto:servizio.indire@csi.it">servizio.indire@csi.it</a>.
', 'NO ', '2026-05-22', '2444-12-31');
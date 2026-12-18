-- TEMPLATE REPORT ED EMAIL - REL11
-- Sorgenti: 44-RIP template report e 47-RIP template email.
-- Inserimenti resi ripetibili con ON CONFLICT DO NOTHING.
-- I template Emendamenti sono tenuti separati perché hanno versioni successive
-- sovrapposte (insert/update) da confrontare con gli MD5 della baseline Docker.

/* TEMPLATE */
INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('57d61bf3-665a-488d-b8e1-acf8772da298'::uuid, 'EME_BILAT_FIRMA_DG', 'Template emendamento per firma dirigente', '
<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="EmendamentoBudget-KA121-SCH" pageWidth="595" pageHeight="842" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="650af9d8-d085-4ca4-95ec-3291b9b4307a">
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<style name="TitoloSezioneEmendamento" fontName="Arial" fontSize="12" isBold="true" pdfFontName="Helvetica-Bold"/>
	<subDataset name="cupPartnerKA2" uuid="dd3a39d5-c505-419d-b06f-68c75c55c725">
		<field name="denominazione" class="java.lang.String"/>
		<field name="cup" class="java.lang.String"/>
		<filterExpression><![CDATA[$F{cup} != null && !$F{cup}.trim().isEmpty()]]></filterExpression>
	</subDataset>
	<parameter name="progressivo" class="java.lang.Integer">
		<parameterDescription><![CDATA[Progressivo persistito dell emendamento del progetto, passato dal backend come Integer e coerente con il nome file. Non comprende anno o protocollo. Se assente, null o non positivo il titolo non espone il numero; il backend deve impedire un definitivo senza progressivo positivo. Non assegnare numeri durante l anteprima.]]></parameterDescription>
	</parameter>
	<parameter name="projectCodes" class="java.lang.String"/>
	<parameter name="hasMultipleProjectCodes" class="java.lang.Boolean"/>
	<parameter name="projectCode" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="organizzazione" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="indirizzo" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="cap" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="citta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="codiceFiscale" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="partitaIva" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="oid" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="rappresentanteLegale" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="isBozza" class="java.lang.Boolean">
		<defaultValueExpression><![CDATA[true]]></defaultValueExpression>
	</parameter>
	<parameter name="cup" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="cupPartnerKA2" class="java.util.Collection">
		<parameterDescription><![CDATA[Collection ordinata di Map<String, String> con chiavi denominazione e cup: contiene solo i CUP degli eventuali partner italiani aggiuntivi KA2, senza il coordinatore. Il primo rigo è sempre stampato usando legalName e cup. Le righe con CUP nullo o vuoto sono escluse; per KA1 la collection è ignorata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[java.util.Collections.emptyList()]]></defaultValueExpression>
	</parameter>
	<parameter name="validazioni" class="java.lang.String">
		<parameterDescription><![CDATA[HTML residuo delle sole variazioni prive di sezione dedicata. Ogni variazione residua deve avere un titolo e un blocco HTML separato preparato dal backend. Non duplicare i codici PV riconosciuti o le variazioni native dirigente.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="azioneChiave" class="java.lang.String"/>
	<parameter name="descrizioneItalianoSettore" class="java.lang.String"/>
	<parameter name="data" class="java.lang.String"/>
	<parameter name="articoloConvenzione" class="java.lang.String">
		<defaultValueExpression><![CDATA["39"]]></defaultValueExpression>
	</parameter>
	<parameter name="legalName" class="java.lang.String"/>
	<parameter name="sede" class="java.lang.String"/>
	<parameter name="nCameraCommercio" class="java.lang.String"/>
	<parameter name="pec" class="java.lang.String"/>
	<parameter name="codiceErasmus" class="java.lang.String"/>
	<parameter name="accreditamentoConsorzio" class="java.lang.String"/>
	<parameter name="eche" class="java.lang.String"/>
	<parameter name="ka" class="java.lang.String"/>
	<parameter name="naturaGiuridica" class="java.lang.String"/>
	<parameter name="titoloProgetto" class="java.lang.String"/>
	<parameter name="call" class="java.lang.String"/>
	<parameter name="azione" class="java.lang.String"/>
	<parameter name="tipiEmendamento" class="java.util.List">
		<parameterDescription><![CDATA[Lista di String contenente uno o più dei seguenti codici: EME_RV_DATI_ORG_ASSETTO_CF, EME_RV_KA210_MOTIVAZIONE, EME_RV_KA210_ACCORDO, EME_RV_KA220_MOTIVAZIONE, EME_RV_KA220_ACCORDO, EME_RV_KA220_RIP_BUDGET, EME_RV_DATA_INIZIO, EME_RV_PROROGA_DURATA_PROGETTO, EME_RV_SOSPENSIONE_DURATA_PROGETTO, EME_RV_EMENDAMENTO_UCRAINA, EME_RV_KA121_INT_AMEND_PROROGA, EME_RV_KA121_INT_RIDUZIONE_BUDGET, EME_RV_KA121_INT_AMEND_BUDGET, EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ, EME_RV_KA121_INT_AMEND_OTHER_REQ. L’ordine di stampa è quello dei modelli; i duplicati non duplicano le sezioni. Per richieste miste includere anche EME_RV_REFERENTE_RL, EME_RV_PARTNER_USCENTE, EME_RV_PARTNER_ENTRANTE, EME_RV_FORZA_MAGGIORE. Gli altri codici PV restano rappresentati in validazioni. Non filtrare la lista per firmatario.]]></parameterDescription>
		<defaultValueExpression><![CDATA[java.util.Collections.emptyList()]]></defaultValueExpression>
	</parameter>
	<parameter name="dettagliEmendamenti" class="java.util.Map">
		<parameterDescription><![CDATA[Mappa codice tipo -> String con il testo specifico della variazione (markup HTML, come validazioni). Usata per motivazioni, accordi, ripartizione budget e testi interim KA121. Per EME_RV_DATI_ORG_ASSETTO_CF (M04) passare un elenco HTML con le sole voci effettivamente variate e i nuovi valori approvati, incluso il nuovo OID se modificato. I modelli M20A–M20D rinviano ai dati interim forniti dall applicazione: AMEND_BUDGET contiene Q/R (contributi unitari e costi reali/inclusion support), EXP_ADD_GRANT_PROJ contiene T (motivazione della richiesta di contributo aggiuntivo e proroga), AMEND_OTHER_REQ contiene W (altre richieste), RIDUZIONE_BUDGET contiene U/V (importo e motivazione). Nessuna nuova codifica M20 e introdotta dal template.]]></parameterDescription>
		<defaultValueExpression><![CDATA[java.util.Collections.emptyMap()]]></defaultValueExpression>
	</parameter>
	<parameter name="projectStartDate" class="java.lang.String">
		<parameterDescription><![CDATA[Data inizio progetto aggiornata, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="projectEndDate" class="java.lang.String">
		<parameterDescription><![CDATA[Data fine progetto aggiornata, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="projectDurationInMonths" class="java.lang.String">
		<parameterDescription><![CDATA[Durata aggiornata del progetto in mesi.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="progressReportReportingIntervalDateFrom" class="java.lang.String">
		<parameterDescription><![CDATA[Data inizio del primo periodo di riferimento KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="progressReportReportingIntervalDateTo" class="java.lang.String">
		<parameterDescription><![CDATA[Data fine del primo periodo di riferimento KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="progressReportReportingIntervalDateEnd" class="java.lang.String">
		<parameterDescription><![CDATA[Data termine di presentazione del resoconto continuo KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="finalReportPeriodDateFrom" class="java.lang.String">
		<parameterDescription><![CDATA[Data inizio del periodo di riferimento del rapporto finale KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="finalReportPeriodDateTo" class="java.lang.String">
		<parameterDescription><![CDATA[Data fine del periodo di riferimento del rapporto finale KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="finalReportPeriodDateEnd" class="java.lang.String">
		<parameterDescription><![CDATA[Data termine di presentazione del rapporto finale KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="accordoConsortile" class="java.lang.String">
		<parameterDescription><![CDATA[SI / NO, secondo la Convenzione.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="motivazioneDataInizio" class="java.lang.String">
		<parameterDescription><![CDATA[Motivazione del cambio data inizio attività per KA1.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataInizioSospensione" class="java.lang.String">
		<parameterDescription><![CDATA[Data inizio sospensione, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataRipresaAttivita" class="java.lang.String">
		<parameterDescription><![CDATA[Data ripresa attività, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="mesiSospensione" class="java.lang.String">
		<parameterDescription><![CDATA[Numero di mesi di sospensione delle attività.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="articoloEntrataInVigore" class="java.lang.String">
		<parameterDescription><![CDATA[Articolo della Convenzione che disciplina l’entrata in vigore; può variare per call.]]></parameterDescription>
		<defaultValueExpression><![CDATA["39.2"]]></defaultValueExpression>
	</parameter>
	<parameter name="contributoStaffUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Contributo giornaliero KA131 in EUR, verificato per la call; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["190,00"]]></defaultValueExpression>
	</parameter>
	<parameter name="contributoStudentiUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Contributo mensile KA131 in EUR, verificato per la call; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["900,00"]]></defaultValueExpression>
	</parameter>
	<parameter name="sostegnoOrganizzativoUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Sostegno organizzativo KA121 in EUR per partecipante; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["500"]]></defaultValueExpression>
	</parameter>
	<parameter name="supportoLinguisticoUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Supporto linguistico KA121 in EUR per partecipante; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["150"]]></defaultValueExpression>
	</parameter>
	<parameter name="supportoLinguisticoAggiuntivoUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Supporto linguistico aggiuntivo KA121 in EUR; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["150"]]></defaultValueExpression>
	</parameter>
	<parameter name="kaNormalizzata" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{ka} != null && !$P{ka}.trim().isEmpty() ? $P{ka} : ($P{azione} != null && !$P{azione}.trim().isEmpty() ? $P{azione} : ($P{projectCode} == null ? "" : $P{projectCode}))).trim().toUpperCase(java.util.Locale.ROOT).replaceAll("^.*?(KA[12][0-9]{0,2})(?:[^0-9].*)?$", "$1")]]></defaultValueExpression>
	</parameter>
	<parameter name="settore" class="java.lang.String"/>
	<parameter name="isKA121" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?121(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA131" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?131(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA171" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?171(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA210" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?210(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA220" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?220(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA1" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?1[0-9]{0,2}(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA2" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?2[0-9]{0,2}(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAssetto" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_DATI_ORG_ASSETTO_CF"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaDataInizioAggiornata" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_DATA_INIZIO")
    && $P{projectStartDate} != null && !$P{projectStartDate}.trim().isEmpty()]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSospensione" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_SOSPENSIONE_DURATA_PROGETTO")]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaDatiDurataAggiornati" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSospensione}
    || ($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_PROROGA_DURATA_PROGETTO"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaDatiGenerali" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{isKA121} && $P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_PROROGA")]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA121oKA122" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{isKA121} || java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?122(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="progettiUcrainaPerKa" class="java.util.Map">
		<defaultValueExpression><![CDATA[java.util.Collections.emptyMap()]]></defaultValueExpression>
	</parameter>
	<parameter name="ucrainaPiuKa" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{progettiUcrainaPerKa}.size() > 1]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaUcrainaKA131" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{progettiUcrainaPerKa}.isEmpty() ? $P{isKA131} : $P{progettiUcrainaPerKa}.containsKey("KA131")]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaUcrainaKA121oKA122" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{progettiUcrainaPerKa}.isEmpty() ? $P{isKA121oKA122} : ($P{progettiUcrainaPerKa}.containsKey("KA121") || $P{progettiUcrainaPerKa}.containsKey("KA122"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaUcraina" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_EMENDAMENTO_UCRAINA")
    && ($P{stampaUcrainaKA121oKA122} || $P{stampaUcrainaKA131})]]></defaultValueExpression>
	</parameter>
	<parameter name="dettaglioAssetto" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_DATI_ORG_ASSETTO_CF") instanceof String
    ? (String)$P{dettagliEmendamenti}.get("EME_RV_DATI_ORG_ASSETTO_CF") : ""]]></defaultValueExpression>
	</parameter>
	<parameter name="kaPV" class="java.lang.String" isForPrompting="false">
		<parameterDescription><![CDATA[Azione normalizzata per le sezioni PV.]]></parameterDescription>
		<defaultValueExpression><![CDATA[$P{kaNormalizzata}]]></defaultValueExpression>
	</parameter>
	<parameter name="codiciEmendamentoPV" class="java.util.Set" isForPrompting="false">
		<parameterDescription><![CDATA[Tutti i codici accettati della richiesta, anche PV.]]></parameterDescription>
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} == null ? java.util.Collections.emptySet() : new java.util.HashSet($P{tipiEmendamento})]]></defaultValueExpression>
	</parameter>
	<parameter name="isRinunciaPartnerPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") && !$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")]]></defaultValueExpression>
	</parameter>
	<parameter name="isSostituzionePartnerPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") && $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")]]></defaultValueExpression>
	</parameter>
	<parameter name="isAggiuntaPartnerPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE") && !$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE")]]></defaultValueExpression>
	</parameter>
	<parameter name="riferimentoConvenzionePartner" class="java.lang.String">
		<parameterDescription><![CDATA[Riferimento completo per M11A/M11B. Default verificato sui modelli KA2 call 2025; per altre call il backend deve passare il riferimento appropriato. Non ripeterlo in validazioni. M11C non usa questo parametro.]]></parameterDescription>
		<defaultValueExpression><![CDATA[($P{projectCode} != null && $P{projectCode}.trim().startsWith("2025-") && ($P{kaPV}.startsWith("KA2") || $P{projectCode}.toUpperCase(java.util.Locale.ROOT).contains("-KA2"))) ? "Convenzione 2025, art. 32.2" : "Convenzione"]]></defaultValueExpression>
	</parameter>
	<parameter name="dettagliVariazioniPV" class="java.util.Map">
		<parameterDescription><![CDATA[Map<String,String>: dettagli HTML di tutte le variazioni PV riconosciute (denominazione con l eventuale OID da mantenere in caso di accorpamento, sede, PEC, IBAN/TU, CUP, RL, persona di contatto EME_RV_REFERENTE_PC, referente OLS EME_RV_REFERENTE_OLS, partner, organizzazioni di supporto, forza maggiore), per cd_sezione. Ogni blocco e separato; escluderlo da validazioni. Il backend deve verificare la completezza dei dettagli selezionati.]]></parameterDescription>
		<defaultValueExpression><![CDATA[java.util.Collections.emptyMap()]]></defaultValueExpression>
	</parameter>
	<parameter name="nuovoRappresentanteLegale" class="java.lang.String">
		<parameterDescription><![CDATA[Titolo nome cognome del rappresentante subentrante M08. Separato dal rappresentanteLegale dell intestazione. Se assente il testo rinvia al dettaglio M08.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="isPartnerPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")]]></defaultValueExpression>
	</parameter>
	<parameter name="dicituraPrecedenteSupportoPV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA["(?i)\\bente(?:\\s|&nbsp;|\\u00a0)+(?:esterno(?:\\s|&nbsp;|\\u00a0)+)?di(?:\\s|&nbsp;|\\u00a0)+supporto\\b"]]></defaultValueExpression>
	</parameter>
	<parameter name="rigaMotivazioneSupportoPV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA["(?im)<tr\\b[^>]*>\\s*<t[dh]\\b[^>]*>\\s*(?:<(?:b|strong|span|i|em|font)\\b[^>]*>\\s*)*Motivazione(?=\\s|&nbsp;|:|<|[-–→]|$)(?:(?!<tr\\b)[\\s\\S])*?</tr\\s*>|<(p|div|li)\\b[^>]*>\\s*(?:<(?:b|strong|span|i|em|font)\\b[^>]*>\\s*)*Motivazione(?=\\s|&nbsp;|:|<|[-–→]|$)(?:(?!<br\\b|</?\\1\\b)[\\s\\S])*?</\\1\\s*>|(?:^|(?<=\\n)|(?<=\\r)|(?<=>))[ \\t]*(?:<(?:b|strong|span|i|em|font)\\b[^>]*>\\s*)*Motivazione(?=\\s|&nbsp;|:|<|[-–→]|$)(?:(?!<br\\b|</(?:p|div|li|td|tr)\\b)[^\\r\\n])*(?:<br\\s*/?>|\\r?\\n|(?=</(?:p|div|li|td|tr)\\b)|$)"]]></defaultValueExpression>
	</parameter>
	<parameter name="dettaglioOrganizzazioneUscentePV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_ENTE_USCENTE") instanceof String
    ? ((String)$P{dettagliVariazioniPV}.get("EME_RV_ENTE_USCENTE")).replaceAll($P{rigaMotivazioneSupportoPV}, "").replaceAll("(?i)\\bente\\s+(uscente|entrante|subentrante)\\b", "Organizzazione di Supporto $1")
        .replaceAll($P{dicituraPrecedenteSupportoPV}, "Organizzazione di Supporto")
    : ""]]></defaultValueExpression>
	</parameter>
	<parameter name="dettaglioOrganizzazioneEntrantePV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_ENTE_ENTRANTE") instanceof String
    ? ((String)$P{dettagliVariazioniPV}.get("EME_RV_ENTE_ENTRANTE")).replaceAll($P{rigaMotivazioneSupportoPV}, "").replaceAll("(?i)\\bente\\s+(uscente|entrante|subentrante)\\b", "Organizzazione di Supporto $1")
        .replaceAll($P{dicituraPrecedenteSupportoPV}, "Organizzazione di Supporto")
    : ""]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAvvisoAllegatoEmendato" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{isKA2} && $P{isPartnerPV})
    || ($P{isKA210} && ($P{codiciEmendamentoPV}.contains("EME_RV_KA210_MOTIVAZIONE")
        || $P{codiciEmendamentoPV}.contains("EME_RV_KA210_ACCORDO")))
    || ($P{isKA220} && ($P{codiciEmendamentoPV}.contains("EME_RV_KA220_MOTIVAZIONE")
        || $P{codiciEmendamentoPV}.contains("EME_RV_KA220_ACCORDO")
        || $P{codiciEmendamentoPV}.contains("EME_RV_KA220_RIP_BUDGET")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAvvisoAllegatoSezioneDG" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{tipiEmendamento} != null && (
        ($P{isKA210} && ($P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE")
            || $P{tipiEmendamento}.contains("EME_RV_KA210_ACCORDO")))
        || ($P{isKA220} && ($P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE")
            || $P{tipiEmendamento}.contains("EME_RV_KA220_ACCORDO")
            || $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")))))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAvvisoAllegatoSezionePartner" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{isKA2} && $P{isPartnerPV}]]></defaultValueExpression>
	</parameter>
	<parameter name="dlAzioneChiave" class="java.lang.String"/>
	<parameter name="stampaSezioneAttivitaPartner" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{tipiEmendamento} != null && ($P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE") || $P{tipiEmendamento}.contains("EME_RV_KA210_ACCORDO")) && $P{isKA210})]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneWorkPackage" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{tipiEmendamento} != null && ($P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE") || $P{tipiEmendamento}.contains("EME_RV_KA220_ACCORDO") || $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220})]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneTrasferimentoBudget" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_M14_KA121") && $P{isKA131}]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneDataInizio" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{stampaDataInizioAggiornata} || ($P{isKA1} && $P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_DATA_INIZIO")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneAssetto" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaAssetto} && !$P{dettaglioAssetto}.trim().isEmpty()]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaTitoloProrogaInterim" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_PROROGA")) && $P{isKA121})]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneProroga" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaTitoloProrogaInterim} || (($P{stampaDatiDurataAggiornati} || $P{stampaDatiGenerali})
    && (!$P{stampaSospensione} || $P{stampaDatiGenerali} || $P{codiciEmendamentoPV}.contains("EME_RV_PROROGA_DURATA_PROGETTO")))
    || ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_PROROGA_DURATA_PROGETTO")) && $P{isKA171}))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneSospensione" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSospensione}]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneRiduzioneBudget" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_RIDUZIONE_BUDGET")) && $P{isKA121})]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneContributoAggiuntivo" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_BUDGET")) && $P{isKA121})]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneUcraina" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaUcraina}]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneDenominazione" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_DENOMINAZIONE"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneSedeLegale" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezionePEC" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_PEC"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneCoordinateBancarie" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_IBAN"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneCUP" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_CUP"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneRappresentanteLegale" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezionePartner" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneOrganizzazioniSupporto" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneForzaMaggiore" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezionePersonaContatto" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_PC")
    && $P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_PC") instanceof String
    && !((String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_PC")).trim().isEmpty()]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneReferenteOLS" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_OLS")
    && $P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_OLS") instanceof String
    && !((String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_OLS")).trim().isEmpty()]]></defaultValueExpression>
	</parameter>
	<parameter name="sezioniEmendamentoStampate" class="java.util.List" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.stream.Stream.of(
    $P{stampaSezioneAttivitaPartner} ? "AttivitaPartner" : null,
    $P{stampaSezioneWorkPackage} ? "WorkPackage" : null,
    $P{stampaSezioneTrasferimentoBudget} ? "TrasferimentoBudget" : null,
    $P{stampaSezioneDataInizio} ? "DataInizio" : null,
    $P{stampaSezioneAssetto} ? "Assetto" : null,
    $P{stampaSezioneProroga} ? "Proroga" : null,
    $P{stampaSezioneSospensione} ? "Sospensione" : null,
    $P{stampaSezioneRiduzioneBudget} ? "RiduzioneBudget" : null,
    $P{stampaSezioneContributoAggiuntivo} ? "ContributoAggiuntivo" : null,
    $P{stampaSezioneUcraina} ? "Ucraina" : null,
    $P{stampaSezioneDenominazione} ? "Denominazione" : null,
    $P{stampaSezioneSedeLegale} ? "SedeLegale" : null,
    $P{stampaSezionePEC} ? "PEC" : null,
    $P{stampaSezioneCoordinateBancarie} ? "CoordinateBancarie" : null,
    $P{stampaSezioneCUP} ? "CUP" : null,
    $P{stampaSezioneRappresentanteLegale} ? "RappresentanteLegale" : null,
    $P{stampaSezionePartner} ? "Partner" : null,
    $P{stampaSezioneOrganizzazioniSupporto} ? "OrganizzazioniSupporto" : null,
    $P{stampaSezioneForzaMaggiore} ? "ForzaMaggiore" : null,
    $P{stampaSezionePersonaContatto} ? "PersonaContatto" : null,
    $P{stampaSezioneReferenteOLS} ? "ReferenteOLS" : null
).filter(java.util.Objects::nonNull).collect(java.util.stream.Collectors.toList())]]></defaultValueExpression>
	</parameter>
	<parameter name="articoloModificaConvenzione" class="java.lang.String">
		<defaultValueExpression><![CDATA["39"]]></defaultValueExpression>
	</parameter>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="802">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="80" y="170" width="400" height="400" uuid="96a6a5a9-5f59-487e-b10c-8a3170c7df66">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="150" splitType="Stretch">
			<property name="com.jaspersoft.studio.layout"/>
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image scaleImage="FillFrame">
				<reportElement x="0" y="0" width="595" height="150" uuid="97e74663-f946-40b3-bb0b-2a4ac7a5a01a">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<imageExpression><![CDATA["images/header_sollecito.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<detail>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{isKA2} ? "CONVENZIONE PER IL PROGRAMMA ERASMUS+¹" : "Programma Erasmus+¹"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Settore " + $P{descrizioneItalianoSettore}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{isKA2} ? "AZIONE CHIAVE 2" : "Attività KA" + $P{azioneChiave}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dlAzioneChiave}]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Emendamento" + ($P{progressivo} != null && $P{progressivo}.intValue() > 0 ? " n° " + $P{progressivo} : "") + " alla Convenzione nr. " + $P{projectCode} + ($P{stampaAssetto} && $P{tipiEmendamento} != null && new java.util.HashSet($P{tipiEmendamento}).size() == 1 ? " - Cambio Assetto" : "")]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[!($P{isKA2} || ($P{azioneChiave} != null && ("2".equals($P{azioneChiave}.trim()) || "KA2".equalsIgnoreCase($P{azioneChiave}.trim()))))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="bdcb32d3-103f-43fd-809f-6f23ec3d39e8">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["CUP " + $P{cup}]]></textFieldExpression>
			</textField>
		</band>
		<band height="24" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[($P{isKA2} || ($P{azioneChiave} != null && ("2".equals($P{azioneChiave}.trim()) || "KA2".equalsIgnoreCase($P{azioneChiave}.trim()))))]]></printWhenExpression>
			<frame>
				<reportElement x="53" y="0" width="495" height="24" uuid="f48be2d5-1d12-491b-ba1c-8a0f2738dadc"/>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement stretchType="RelativeToTallestObject" x="0" y="0" width="340" height="24" uuid="ead60cb4-ec9c-4c46-b830-b9d66af1ceb2"/>
					<box padding="4">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA["COORDINATORE - " + ($P{legalName} == null ? "" : $P{legalName})]]></textFieldExpression>
				</textField>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement stretchType="RelativeToTallestObject" x="340" y="0" width="155" height="24" uuid="e5090053-9a60-4fcf-a5ee-e0f0a9fff82b"/>
					<box padding="4">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<textFieldExpression><![CDATA["CUP " + ($P{cup} == null ? "" : $P{cup})]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="24" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[($P{isKA2} || ($P{azioneChiave} != null && ("2".equals($P{azioneChiave}.trim()) || "KA2".equalsIgnoreCase($P{azioneChiave}.trim())))) && $P{cupPartnerKA2} != null && !$P{cupPartnerKA2}.isEmpty()]]></printWhenExpression>
			<componentElement>
				<reportElement x="53" y="0" width="495" height="24" isRemoveLineWhenBlank="true" uuid="819c3e55-4af0-4681-a3c5-0c7418ecaa1f"/>
				<jr:table xmlns:jr="http://jasperreports.sourceforge.net/jasperreports/components" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports/components http://jasperreports.sourceforge.net/xsd/components.xsd" whenNoDataType="Blank">
					<datasetRun subDataset="cupPartnerKA2" uuid="2d9bf88d-17e2-4ded-b51c-30ffe95d5168">
						<dataSourceExpression><![CDATA[new net.sf.jasperreports.engine.data.JRMapCollectionDataSource($P{cupPartnerKA2} == null ? java.util.Collections.emptyList() : $P{cupPartnerKA2})]]></dataSourceExpression>
					</datasetRun>
					<jr:column width="340" uuid="8e5bf5dd-7177-464f-bd29-fcea4c26e61a">
						<jr:detailCell height="24">
							<textField textAdjust="StretchHeight" isBlankWhenNull="true">
								<reportElement stretchType="RelativeToTallestObject" x="0" y="0" width="340" height="24" uuid="7b593c23-6cc4-43cf-afc8-c070600ab549"/>
								<box padding="4">
									<pen lineWidth="0.5"/>
								</box>
								<textElement textAlignment="Center" verticalAlignment="Middle">
									<font fontName="Arial" size="11" isBold="false"/>
								</textElement>
								<textFieldExpression><![CDATA["PARTNER ITALIANO" + ($F{denominazione} == null || $F{denominazione}.trim().isEmpty() ? "" : " - " + $F{denominazione})]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="155" uuid="571c2e4a-e940-4d02-a748-982c8ff0d34e">
						<jr:detailCell height="24">
							<textField textAdjust="StretchHeight" isBlankWhenNull="true">
								<reportElement stretchType="RelativeToTallestObject" x="0" y="0" width="155" height="24" uuid="c0f3cd04-5306-4762-98f5-81f85b30207d"/>
								<box padding="4">
									<pen lineWidth="0.5"/>
								</box>
								<textElement textAlignment="Center" verticalAlignment="Middle">
									<font fontName="Arial" size="11" isBold="true"/>
								</textElement>
								<textFieldExpression><![CDATA["CUP " + $F{cup}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
				</jr:table>
			</componentElement>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="false" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Il presente Emendamento alla Convenzione (‘la Convenzione’) è concluso tra le seguenti parti:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="61f4ffc7-0101-4034-b913-3402c6280fa3">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["da una parte"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="541b9b5a-67f4-48a2-aa24-ec5e0d498cba">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>l''Agenzia nazionale (\"AN\")</b>, (\"l''amministrazione erogatrice\"),"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Agenzia Nazionale Erasmus Plus INDIRE"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Ente di diritto pubblico"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Codice fiscale nr. 80030350484"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["N° di registrazione alla Camera di Commercio di Firenze: 431249 "]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["con sede legale in: "]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Palazzo Gerini "]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Via Michelangelo Buonarroti, 10 "]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["50122 Firenze "]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["e sede operativa in:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Via C. Lombroso 6/15"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["50134 Firenze"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="43dff740-363e-4cb3-86f0-7319532d039c">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["e"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="f2c05664-8ff8-4d14-8f79-71c538e119c7">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Via Guidubaldo del Monte, 54"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="ca06d5ca-022b-4a42-aae4-b5ae1983e2ab">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["00197 Roma"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["rappresentata ai fini della firma della presente convenzione dal Direttore Generale Flaminio Galli,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="3da65bec-9fcd-4720-b909-2600d317ef5c">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="styled"/>
				<textFieldExpression><![CDATA[$P{isKA2} ? "<b>e dall’altra\nil \"coordinatore\"</b>" : "<b>e dall’altra\nil \"Beneficiario\"</b>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="bacc12a5-ca9a-4800-95af-5df5b8d2ac6b">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["COORDINATORE - " + $P{legalName}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08287dfb-9505-485f-9030-980d9d64d03c">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["NUMERO OID: " + $P{oid}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="f8c48cfd-2326-4970-9c54-f47cc6c160b3">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["con sede in: " + $P{sede}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="3b5ff6d8-af8e-44f4-989e-eae6bce8a941">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Natura giuridica ufficiale: " + $P{naturaGiuridica}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{nCameraCommercio} != null && !$P{nCameraCommercio}.trim().isEmpty()]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="b145eb91-5332-4bae-b2af-45dd740eab87">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["N. di registrazione alla Camera di Commercio (se del caso): " + $P{nCameraCommercio}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="9b9b6837-4684-4ed4-9efc-67bf088b9ecf">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["PEC: " + $P{pec}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="a8af09c2-ba3e-44ea-83c7-78b98250b62c">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{codiceFiscale} != null && !$P{codiceFiscale}.trim().isEmpty() ? "Codice Fiscale: " + $P{codiceFiscale} : "Partita IVA: " + ($P{partitaIva} == null ? "" : $P{partitaIva})]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{isKA131} || $P{isKA171}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Codice Erasmus: " + ($P{codiceErasmus} == null ? "" : $P{codiceErasmus})]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{eche} != null && !$P{eche}.trim().isEmpty() && !$P{isKA131} && !$P{isKA171}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="606ae587-deb4-428c-8c22-e58e3100c453">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["ECHE (se del caso): " + $P{eche}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{isKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="d581005e-18f9-492e-a9c6-76340ee7619f">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Accreditamento per il Consorzio di mobilità: " + ($P{accreditamentoConsorzio} != null && !$P{accreditamentoConsorzio}.trim().isEmpty() ? $P{accreditamentoConsorzio} : "N/A")]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch"/>
		<band height="10">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{isKA2}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="d7d8dd78-9d49-4adf-b386-95a5cbb596e3">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["e i beneficiari identificati nell’allegato 1"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["di seguito Denominato <b>“Beneficiario”</b>, rappresentato ai fini della firma della presente Convenzione dal Rappresentante Legale <b>" + $P{rappresentanteLegale} + "</b>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaUcraina}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="4dfe666c-ed04-4b8c-9916-b94ed61788ef">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Considerato che il Beneficiario ha chiesto all’AN di emendare la suddetta Convenzione per il seguente motivo: incremento della mobilità incoming degli studenti e dello staff proveniente dall’Ucraina a causa dell’aggressione dell’Ucraina da parte della Russia, ai sensi degli Articoli 5.5 (Flessibilità di budget) e 39 (Modifiche) della Convenzione e dell’Allegato 5 alla Convenzione."]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="0f94c1b9-6e65-4c49-98e8-4d263b18a4f4">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Le parti di cui sopra"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["HANNO CONVENUTO"]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneAttivitaPartner}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="93a64769-ddc7-4123-88fc-c864a5afdf9b"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="b333c3e2-361a-4b4b-9566-4763bdc5fe9d"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("AttivitaPartner") + 1) + " – "
    : "") + ("Ridistribuzione delle attività tra i partner")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="5e16a84d-ee53-4b16-ac02-3f2cddd92fa5">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Ai sensi dell''art. " + $P{articoloModificaConvenzione} + " (Modifiche) della Convenzione, la seguente modifica alla Convenzione:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="37" splitType="Prevent">
			<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE")) && $P{isKA210})]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="24" isRemoveLineWhenBlank="true" uuid="b0ede3a4-4346-44e9-b1db-fd93c6c38eba">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE")) && $P{isKA210})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="24" uuid="8a60ac04-94d8-4c60-9fa5-55b33116a360">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["Motivazione della ridistribuzione delle attività tra i partner"]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE")) && $P{isKA210}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA210_MOTIVAZIONE") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA210_MOTIVAZIONE")).trim().isEmpty()))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="e68f4106-c989-515a-93a5-fc0730a87916"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA210_MOTIVAZIONE")]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[($P{tipiEmendamento} != null && ($P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE") || $P{tipiEmendamento}.contains("EME_RV_KA210_ACCORDO")) && $P{isKA210})]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="2ecb04bf-a5f8-45db-a56b-dc97195dc839">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Allegato I - Attività"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA210_ACCORDO")) && $P{isKA210}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA210_ACCORDO") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA210_ACCORDO")).trim().isEmpty()))]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="ae47f922-e58a-44bd-b259-71dde5726e15">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="html">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA210_ACCORDO")]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneWorkPackage}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="63a1520e-de73-42df-8084-a376128b624b"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="1833b961-c15d-4862-97d7-9a798a070609"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("WorkPackage") + 1) + " – "
    : "") + ("Variazione delle attività e del budget tra Work Package")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="abb8873d-a2aa-4ce7-a766-79703c523459">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Ai sensi dell''art. " + $P{articoloModificaConvenzione} + " (Modifiche) della Convenzione, la seguente modifica alla Convenzione:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="27" splitType="Prevent">
			<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE")) && $P{isKA220})]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="14" isRemoveLineWhenBlank="true" uuid="205386b7-a954-4351-9fb8-5507433877d9">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE")) && $P{isKA220})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="14" uuid="84987e6c-a079-4f64-9aa0-eed2070ddab8">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["Motivazione della variazione delle attività e del budget"]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE")) && $P{isKA220}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA220_MOTIVAZIONE") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA220_MOTIVAZIONE")).trim().isEmpty()))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="3d7550c6-5563-51a4-b303-900d57ac06be"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA220_MOTIVAZIONE")]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[($P{tipiEmendamento} != null && ($P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE") || $P{tipiEmendamento}.contains("EME_RV_KA220_ACCORDO") || $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220})]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="d02e34d8-04e8-4379-b0f5-ba25b84a35ec">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Allegato I - Work Package"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_ACCORDO")) && $P{isKA220}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA220_ACCORDO") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA220_ACCORDO")).trim().isEmpty()))]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="3fe48b7b-c0b5-4d92-b75b-58d445c4f860">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="html">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA220_ACCORDO")]]></textFieldExpression>
			</textField>
		</band>
		<band height="55" splitType="Prevent">
			<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220})]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="16" isRemoveLineWhenBlank="true" uuid="ef999362-2c3e-4e08-b733-b43b543aa5f8">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="16" uuid="ccb36dca-1e0d-4b2b-b157-c8eb58ed94f3">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["Ripartizione del budget tra Work Package"]]></textFieldExpression>
				</textField>
			</frame>
			<frame>
				<reportElement positionType="Float" x="0" y="42" width="595" height="13" isRemoveLineWhenBlank="true" uuid="dab546c0-c9fe-4c99-8232-955df805b588">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA220_RIP_BUDGET") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA220_RIP_BUDGET")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="15d65097-ecfe-4e59-bc61-a6aee29c3185">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA220_RIP_BUDGET")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaAvvisoAllegatoSezioneDG}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="c74a6cc8-b47d-5f7d-a738-a3d2ca9e1b92">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Si informa inoltre che a partire da oggi l''Allegato I emendato è disponibile sulla piattaforma myErasmus nella sezione Dossier Progetti nel tab Risorse Utili,  per la Convenzione Cod. Prog. " + $P{projectCode} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneTrasferimentoBudget}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="4181faad-302d-4e11-9ef7-444c417d07b3"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="55cf0edb-0026-4e7a-bac9-a98bf41aac35"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("TrasferimentoBudget") + 1) + " – "
    : "") + ("Trasferimento di budget per i programmi intensivi misti")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="1f35e861-5378-441d-8239-2e81612b9f3c">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Ai sensi dell’Articolo 5.5 (Flessibilità di budget) della Convenzione e della Sezione 2 (Flessibilità di budget) dell’Allegato 5 (Norme specifiche), l’autorizzazione al trasferimento di budget dalla categoria di budget della “mobilità degli studenti ai fini di studio” alla categoria di budget “Supporto organizzativo per i programmi intensivi misti” come riportato nell’Allegato 1 al presente Emendamento."]]></textFieldExpression>
			</textField>
		</band>
		<band height="94" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneDataInizio}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="db97c106-7012-4457-97ba-7af0a26f5692"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="7f9d7ff6-5f48-49a7-a40a-7897fb70d67a"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("DataInizio") + 1) + " – "
    : "") + ("Cambio data inizio attività")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="14" isRemoveLineWhenBlank="true" uuid="760139c3-d510-570f-b9ec-7728e7476a3c">
					<printWhenExpression><![CDATA[($P{stampaDataInizioAggiornata} || ($P{motivazioneDataInizio} != null && !$P{motivazioneDataInizio}.trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Ai sensi dell''art. " + $P{articoloModificaConvenzione} + " (Modifiche) della Convenzione, la seguente modifica alla Convenzione:"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="80" width="495" height="14" isRemoveLineWhenBlank="true" uuid="210a8ff8-8a65-593f-8df4-f79ec5bdf3c2">
					<printWhenExpression><![CDATA[($P{stampaDataInizioAggiornata} || ($P{motivazioneDataInizio} != null && !$P{motivazioneDataInizio}.trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<ul>"
    + ($P{motivazioneDataInizio} == null || $P{motivazioneDataInizio}.trim().isEmpty() ? "" : "<li><b>Motivazione:</b> " + $P{motivazioneDataInizio}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{projectStartDate} == null || $P{projectStartDate}.trim().isEmpty() ? "" : "<li><b>Data di inizio del progetto:</b> " + $P{projectStartDate}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + "</ul>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="92" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneAssetto}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="36824fe9-1583-46e7-9798-631f9bfeb3a4"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="7a78f066-fa07-4c85-b228-729b3c21828a"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Assetto") + 1) + " – "
    : "") + ("Cambio di assetto dell’organizzazione")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="c0ab379b-87ad-467f-8a11-3a8b13f8da9a"/>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Ai sensi dell''art. " + $P{articoloModificaConvenzione} + " (Modifiche) della Convenzione, la seguente modifica alla Convenzione:"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="79" width="495" height="13" uuid="fb963150-985c-4f10-91fa-32f2167c8fea"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettaglioAssetto}]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Stretch">
			<printWhenExpression><![CDATA[(($P{stampaDatiDurataAggiornati} || $P{stampaDatiGenerali})) || $P{stampaTitoloProrogaInterim}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="0f86e228-dd26-4f2f-a218-8f9c2f05380f"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="7e9a16b1-2a7f-4d11-ac86-6b7472dd0d53"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf($P{stampaSezioneProroga} ? "Proroga" : "Sospensione") + 1) + " – "
    : "") + ($P{stampaSezioneProroga} ? ($P{stampaTitoloProrogaInterim} ? "Proroga, prolungamento a 24 mesi della durata del Progetto" : "Proroga della durata del progetto") : "Sospensione della durata del progetto")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<printWhenExpression><![CDATA[($P{stampaDatiDurataAggiornati} || $P{stampaDatiGenerali})]]></printWhenExpression>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[(($P{stampaDataInizioAggiornata} || $P{stampaDatiDurataAggiornati}) ? "ai sensi della Convenzione" : "ai sensi dell’<b>art. " + $P{articoloConvenzione} + "</b>")
    + ", la seguente modifica è parte integrante della Convenzione:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="27" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneSospensione} && !$P{stampaSezioneProroga}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="14" uuid="fa94f7e1-43ee-5b85-9a67-42c8a4c7e101"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<ul>"
    + ($P{dataInizioSospensione} == null || $P{dataInizioSospensione}.trim().isEmpty() ? "" : "<li><b>Data inizio sospensione:</b> " + $P{dataInizioSospensione}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{dataRipresaAttivita} == null || $P{dataRipresaAttivita}.trim().isEmpty() ? "" : "<li><b>Data ripresa attività:</b> " + $P{dataRipresaAttivita}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{mesiSospensione} == null || $P{mesiSospensione}.trim().isEmpty() ? "" : "<li><b>Numero di mesi sospensione attività:</b> " + $P{mesiSospensione}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + "</ul>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="63" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaDatiGenerali}]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="24" isRemoveLineWhenBlank="true" uuid="565e28a7-f665-4aa2-bd55-6863a368a4f2">
					<printWhenExpression><![CDATA[$P{stampaDatiGenerali}]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="24" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["1. Dati generali aggiornati - Prolungamento a 24 mesi"]]></textFieldExpression>
				</textField>
			</frame>
			<frame>
				<reportElement positionType="Float" x="0" y="50" width="595" height="13" isRemoveLineWhenBlank="true" uuid="5396c10c-50c8-42f9-a23d-b133737cedea">
					<printWhenExpression><![CDATA[$P{stampaDatiGenerali}]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="13" uuid="397b30c5-7c17-4a2d-8c5d-5b2bca6ecbff">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["Sintesi del progetto (se applicabile cfr. allegato1)"]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaDatiGenerali}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="a561367a-7aa2-410e-b4c8-0b167920355e">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Codice del progetto: " + $P{projectCode}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaDatiGenerali}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="2" width="495" height="13" uuid="624e887d-176a-4c12-b8f3-e19f0790e071">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Titolo del progetto: " + $P{titoloProgetto}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaDatiGenerali}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="2" width="495" height="13" uuid="93916556-cee5-41a7-8c7c-d1a3765bf599">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Call: ERASMUS+ " + $P{call}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaDatiGenerali}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="2" width="495" height="13" uuid="86c964cf-8188-4e9c-8a23-bd95ea2a899d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tipo di azione: " + $P{azione}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaDatiGenerali}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="2" width="495" height="13" uuid="0a98f5b6-9192-4554-8321-80a353d2189a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Amministrazione erogatrice: Agenzia nazionale Erasmus+ INDIRE IT02"]]></textFieldExpression>
			</textField>
		</band>
		<band height="27" splitType="Stretch">
			<printWhenExpression><![CDATA[($P{stampaDatiDurataAggiornati} || $P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="14" uuid="ae77bee5-02c6-5bb1-9bb6-dac7d23fbafb"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<ul>"
    + ($P{stampaDataInizioAggiornata} ? "" : ($P{projectStartDate} == null || $P{projectStartDate}.trim().isEmpty() ? "" : "<li><b>Data di inizio del progetto:</b> " + $P{projectStartDate}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>"))
    + ($P{projectEndDate} == null || $P{projectEndDate}.trim().isEmpty() ? "" : "<li><b>Data fine progetto:</b> " + $P{projectEndDate}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{projectDurationInMonths} == null || $P{projectDurationInMonths}.trim().isEmpty() ? "" : "<li><b>Durata del progetto in mesi:</b> " + $P{projectDurationInMonths}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{accordoConsortile} == null || $P{accordoConsortile}.trim().isEmpty() ? "" : "<li><b>Accordo consortile:</b> " + $P{accordoConsortile}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + "</ul>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="358" splitType="Stretch">
			<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_PROROGA_DURATA_PROGETTO")) && $P{isKA171})]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="af7bb0e9-c822-4142-8e40-c81548594d1a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["4.2 Rapporto periodico e pagamenti"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="28" width="495" height="13" uuid="57ba6162-83ff-450f-b039-694bc2af80f7">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Calendario dei rapporti periodici e dei pagamenti (articoli 21 e 22)"]]></textFieldExpression>
			</textField>
			<staticText>
				<reportElement mode="Opaque" x="56" y="43" width="352" height="20" backcolor="#C7BBBB" uuid="9d3d2098-fdb7-4a1b-b1fe-c43ea9f97326">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Rapporti]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="408" y="43" width="140" height="20" backcolor="#C7BBBB" uuid="6d2ce980-f057-498f-ac60-a0270a8e04e4">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Pagamenti]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="56" y="63" width="199" height="35" backcolor="#C7BBBB" uuid="627e3f32-65d3-425b-ad63-94582c473615">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Periodi di riferimento]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="255" y="63" width="76" height="35" backcolor="#C7BBBB" uuid="78eebfc2-603a-49b8-bd72-e7c1644b4ffb">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Tipo]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="331" y="63" width="77" height="35" backcolor="#C7BBBB" uuid="65ce221b-8576-4293-949d-49bb9046ed81">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Termine]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="408" y="63" width="71" height="35" backcolor="#C7BBBB" uuid="a44d2079-74ec-4b4c-a5b7-04228e7e1322">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Tipo]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="479" y="63" width="69" height="35" backcolor="#C7BBBB" uuid="408c0a51-ac94-42cc-a951-e8ce4aba6c24">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Scadenza (termine di pagamento)]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="56" y="98" width="26" height="20" backcolor="#C7BBBB" uuid="d0f4e5f9-c725-4788-a487-bbbe8efc3589">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[PR n.]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="82" y="98" width="88" height="20" backcolor="#C7BBBB" uuid="b95fc663-9ceb-4abe-a08b-c8fffc7e8e26">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[da (data)]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="170" y="98" width="85" height="20" backcolor="#C7BBBB" uuid="d8535b68-f25c-44d2-9b25-2471455530db">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[a (data)]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="255" y="98" width="76" height="20" backcolor="#C7BBBB" uuid="01c5f08e-b524-45f0-988b-ff015da1caae">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="331" y="98" width="77" height="20" backcolor="#C7BBBB" uuid="e595821e-3686-486d-bda1-72e6cf5af85a">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="408" y="98" width="71" height="20" backcolor="#C7BBBB" uuid="a8fb6549-8333-47ec-b68b-07c6e8d56c18">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="479" y="98" width="69" height="20" backcolor="#C7BBBB" uuid="7173711b-ffa4-48f9-bc64-98b3511620d5">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<staticText>
				<reportElement x="56" y="118" width="352" height="110" uuid="4d4f9c94-2eab-40eb-ba81-b51a19c14c22">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<textField>
				<reportElement x="408" y="118" width="71" height="110" uuid="7779f288-1149-4f5c-bf3b-fc5ada7640ce"/>
				<box>
					<topPen lineWidth="0.25"/>
					<bottomPen lineWidth="0.25"/>
					<rightPen lineWidth="0.25"/>
				</box>
				<textElement verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Prefinanziamento"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="479" y="118" width="69" height="110" uuid="ae29a354-3a9e-44cf-b17a-52cf3106fd50">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["30 giorni"+" \n"
+"dall''entrata in vigore della convenzione"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="56" y="228" width="26" height="65" uuid="cd5d860f-3350-42e1-adce-1a70f6d7e832">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["1"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="82" y="228" width="88" height="65" uuid="f569da82-49c5-421d-be39-c90663f668eb">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{progressReportReportingIntervalDateFrom}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="170" y="228" width="85" height="65" uuid="064d3d13-7cb7-46b0-b7eb-afe0449b0c8e">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{progressReportReportingIntervalDateTo}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="255" y="228" width="76" height="65" uuid="a5869dcc-49ab-463e-b92f-e42007c9408c">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Progress"
+"\nReport"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="331" y="228" width="77" height="65" uuid="44b3e0ef-2f6a-463b-bf16-995a85502d38">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["30 giorni dopo la fine del periodo di riferimento\n"+$P{progressReportReportingIntervalDateEnd}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="408" y="228" width="71" height="65" uuid="4a3f000e-092b-4376-a0e8-aa8647cf4111">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["N/A"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="479" y="228" width="69" height="65" uuid="ba7bd730-5da8-4beb-bdf9-e7e1627ef549">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["N/A"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="56" y="293" width="26" height="65" uuid="43181f09-86be-43dd-9554-08f797e3a60a">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["2"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="82" y="293" width="88" height="65" uuid="015291c1-85b1-4db5-a65c-dabdb0ae3d47">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{finalReportPeriodDateFrom}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="170" y="293" width="85" height="65" uuid="619c0b8f-cfc1-4f71-953c-56f85bfff6d9">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{finalReportPeriodDateTo}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="255" y="293" width="76" height="65" uuid="5c2663d4-d510-4f9e-9b12-3301e54c3cbb">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Rapporto "
+"\nFinale"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="331" y="293" width="77" height="65" uuid="33f6f5eb-f336-45c2-93e7-eb5b705f9f55">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["60 giorni dopo la fine del periodo di riferimento\n"+$P{finalReportPeriodDateEnd}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="408" y="293" width="71" height="65" uuid="c6d6c088-77d0-42fb-9f54-33c7bb3977c4">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Saldo"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="479" y="293" width="69" height="65" uuid="b1724dac-db82-426a-997d-4e17c9e56e1e">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["60 giorni dal ricevimento del Rapporto finale"]]></textFieldExpression>
			</textField>
		</band>
		<band height="63" splitType="Prevent">
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121})) && $P{stampaTitoloProrogaInterim}]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="24" isRemoveLineWhenBlank="true" uuid="4430a6e8-25db-439f-b5cf-3d9e0371555b">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="24" uuid="64db8407-f05d-4505-b776-cc33911fcf18">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["KA121 - Motivazione della richiesta di contributo aggiuntivo e proroga"]]></textFieldExpression>
				</textField>
			</frame>
			<frame>
				<reportElement positionType="Float" x="0" y="50" width="595" height="13" isRemoveLineWhenBlank="true" uuid="5e301129-b0b2-4730-912b-0b4aa190ab41">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="3217676d-b984-480d-9bdf-a8608020d4c4">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="67" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneSospensione} && $P{stampaSezioneProroga}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="446c3060-998d-4f0b-a9d1-4733dcfbce8f"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="711982ca-36b6-45f3-be50-cb1483321a0c"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Sospensione") + 1) + " – "
    : "") + ("Sospensione della durata del progetto")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="14" uuid="799061e9-4b86-4682-a7d0-2e0c9ad568bd"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<ul>"
    + ($P{dataInizioSospensione} == null || $P{dataInizioSospensione}.trim().isEmpty() ? "" : "<li><b>Data inizio sospensione:</b> " + $P{dataInizioSospensione}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{dataRipresaAttivita} == null || $P{dataRipresaAttivita}.trim().isEmpty() ? "" : "<li><b>Data ripresa attività:</b> " + $P{dataRipresaAttivita}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{mesiSospensione} == null || $P{mesiSospensione}.trim().isEmpty() ? "" : "<li><b>Numero di mesi sospensione attività:</b> " + $P{mesiSospensione}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + "</ul>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneRiduzioneBudget}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="a893c95a-6e22-4f03-98fa-868293f86a97"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="96052983-a7bf-4b07-8195-a6546585ca5a"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("RiduzioneBudget") + 1) + " – "
    : "") + ("KA121 - Riduzione budget")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="dceaef36-a753-4981-813e-a3a1d73cd82b">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_RIDUZIONE_BUDGET")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_RIDUZIONE_BUDGET") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_RIDUZIONE_BUDGET")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="a5de2ba0-202e-47da-9f1a-845bc79a2b29">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_RIDUZIONE_BUDGET")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="66" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneContributoAggiuntivo}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="9d00d0c1-88b4-4506-8fbc-29f270a8663c"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="15ecde88-7c11-45ab-bb39-f561ef31f528"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("ContributoAggiuntivo") + 1) + " – "
    : "") + ("KA121 - Contributo aggiuntivo")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="c815e02e-6064-40be-b4a2-8a092f53d6ce">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_BUDGET")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_BUDGET") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_BUDGET")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="fc7dfbef-1ff0-40de-ab4c-ae4d4be4ce31">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_BUDGET")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="63" splitType="Prevent">
			<printWhenExpression><![CDATA[(((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121})) && !$P{stampaTitoloProrogaInterim}) && $P{stampaSezioneContributoAggiuntivo}]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="24" isRemoveLineWhenBlank="true" uuid="2ffdc9c3-36e5-4b98-b3e0-b692d9a3e385">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="24" uuid="da56fcdd-e900-45d0-91c6-2f01ea414512">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["KA121 - Motivazione della richiesta di contributo aggiuntivo e proroga"]]></textFieldExpression>
				</textField>
			</frame>
			<frame>
				<reportElement positionType="Float" x="0" y="50" width="595" height="13" isRemoveLineWhenBlank="true" uuid="1b18a9da-6903-4fde-aaef-fdd0cd16644e">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="2fc4c1d4-2e2d-4ebe-8b00-48f0f6df679c">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="66" splitType="Stretch">
			<printWhenExpression><![CDATA[(((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121})) && !$P{stampaTitoloProrogaInterim}) && !$P{stampaSezioneContributoAggiuntivo}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="d86d38ea-c9c1-4b86-9bc8-00dd9445e976"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="4669b446-a495-4c8d-b291-1435b8e96444"/>
				<textFieldExpression><![CDATA["KA121 - Motivazione della richiesta di contributo aggiuntivo e proroga"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="5d14ac77-406b-4c40-8a99-e93cb3a8c9c9">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="7336f06a-a918-42ba-820f-3305e0256379">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="66" splitType="Stretch">
			<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_OTHER_REQ")) && $P{isKA121})]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="5b672904-eead-412b-ab10-a7d4e6644a4f"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="aa8238da-e85a-4e7a-a39d-da7b389bc485"/>
				<textFieldExpression><![CDATA["KA121 - Altre richieste"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="4c98bc35-a10d-4a3a-8d95-b4e62a398365">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_OTHER_REQ")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_OTHER_REQ") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_OTHER_REQ")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="45f95e96-97c9-497d-a453-acfea95b02d6">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_OTHER_REQ")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="49" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="b53f4dae-39c0-418e-866c-2a0de885a10a"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="00415d8f-05ff-4dc8-b126-400d023cb961"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Ucraina") + 1) + " – "
    : "") + ("Emendamento Ucraina")]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{progettiUcrainaPerKa}.containsKey("KA131") && ($P{ucrainaPiuKa} || ((java.util.List) $P{progettiUcrainaPerKa}.get("KA131")).size() > 1)]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="28" uuid="29ea4513-01a2-4d50-8004-daa12f5d86c3"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{ucrainaPiuKa} ? "<b>KA131</b>" : "<b>Valido per i seguenti progetti:</b>") + "\n" + net.sf.jasperreports.engine.util.JRStringUtil.xmlEncode(String.join("\n", (java.util.List) $P{progettiUcrainaPerKa}.get("KA131")))]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="13" uuid="0ed8797c-d212-4e58-957b-0c992d092f88"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 1"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="28" width="495" height="13" uuid="5b0addae-3a3a-42a7-9828-6b8aff4b70d4"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["L’Allegato 3 (Importi applicabili), Sezione 2 (Supporto individuale per le mobilità fisiche), viene integrato come segue:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="113" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="15" uuid="d1c1b6cb-e8aa-4f9f-914c-ee8724180dba">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Mobilità Staff incoming"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement x="53" y="41" width="495" height="72" uuid="649676db-3db3-458b-89c5-23d8cd29b968"/>
				<staticText>
					<reportElement x="0" y="0" width="247" height="48" uuid="1f861a63-83d9-4702-8526-8abe6b64e05f"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Paese ospitante]]></text>
				</staticText>
				<staticText>
					<reportElement x="247" y="0" width="248" height="24" uuid="f4b8d7a1-89f2-46ab-935b-ba05e4d3d47c"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Partecipante dall’Ucraina]]></text>
				</staticText>
				<staticText>
					<reportElement x="247" y="24" width="248" height="24" uuid="2c288ebc-b4cd-4aa6-98dc-e399ac973f39"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Contributo unitario al giorno]]></text>
				</staticText>
				<staticText>
					<reportElement x="0" y="48" width="247" height="24" uuid="847422ec-7981-493e-8793-5ced4e348fb1"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<text><![CDATA[Italia]]></text>
				</staticText>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="247" y="48" width="248" height="24" uuid="0cd74f36-6954-4fa9-9174-160aa068e978"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA["€ " + ($P{contributoStaffUcraina} == null ? "" : $P{contributoStaffUcraina})]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="128" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="30" uuid="ea8597af-c7f5-4dee-abe9-459685928a8c">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Mobilità Studenti (contributo unitario mensile per mobilità incoming di lunga durata per studio e traineeship)"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement x="53" y="56" width="495" height="72" uuid="2cc39ed2-4bbc-4935-8700-cb593eabc932"/>
				<staticText>
					<reportElement x="0" y="0" width="247" height="48" uuid="4158ad2a-3caa-4341-8d19-eed5dc2519ec"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Paese ospitante]]></text>
				</staticText>
				<staticText>
					<reportElement x="247" y="0" width="248" height="24" uuid="c952aa0c-5469-4803-93e5-d4f94847775d"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Partecipante dall’Ucraina]]></text>
				</staticText>
				<staticText>
					<reportElement x="247" y="24" width="248" height="24" uuid="ef06bace-f2c9-4ca5-af19-12468e6ac41d"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Contributo unitario mensile]]></text>
				</staticText>
				<staticText>
					<reportElement x="0" y="48" width="247" height="24" uuid="6117b7b4-dae6-4aab-bcfe-276b130af1e7"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<text><![CDATA[Italia]]></text>
				</staticText>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="247" y="48" width="248" height="24" uuid="0d846e07-a141-4b3c-9232-1c92842b2f68"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA["€ " + ($P{contributoStudentiUcraina} == null ? "" : $P{contributoStudentiUcraina})]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="0e64dd8f-0904-4365-a271-628633265313">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tutti gli studenti e i neolaureati ucraini potranno beneficiare del contributo aggiuntivo al supporto individuale per minori opportunità."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="26515da2-3415-4e66-8f7d-c48c24b4ec0e">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Mobilità Studenti (mobilità incoming di breve durata per studio e traineeship)"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="3fdfb51c-4ea9-42d2-bfee-43936bd52f39">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tutti gli studenti e i neolaureati potranno beneficiare del contributo aggiuntivo al supporto individuale per minori opportunità."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="d17eacaf-bc8e-40e3-83fd-ab1d75313df7">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 2"]]></textFieldExpression>
			</textField>
		</band>
		<band height="14" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="1" width="495" height="13" uuid="4c1300a5-9e7b-4454-baa8-73950b4441af">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Per le categorie di budget non citate nel presente Emendamento, i contributi unitari stabiliti nell’Allegato 3 (Importi applicabili), saranno ugualmente applicati alle attività di mobilità incoming dei partecipanti provenienti dall’Ucraina."]]></textFieldExpression>
			</textField>
		</band>
		<band height="28" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{progettiUcrainaPerKa}.containsKey("KA121") && ($P{ucrainaPiuKa} || ((java.util.List) $P{progettiUcrainaPerKa}.get("KA121")).size() > 1)]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="0" width="495" height="28" uuid="06d25a22-3fdb-492d-bef8-1048213a37ac"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{ucrainaPiuKa} ? "<b>KA121</b>" : "<b>Valido per i seguenti progetti:</b>") + "\n" + net.sf.jasperreports.engine.util.JRStringUtil.xmlEncode(String.join("\n", (java.util.List) $P{progettiUcrainaPerKa}.get("KA121")))]]></textFieldExpression>
			</textField>
		</band>
		<band height="29" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{progettiUcrainaPerKa}.containsKey("KA122") && ($P{ucrainaPiuKa} || ((java.util.List) $P{progettiUcrainaPerKa}.get("KA122")).size() > 1)]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="1" width="495" height="28" uuid="ee3ce0d7-40f2-438c-85c3-1c7ff58d8325"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{ucrainaPiuKa} ? "<b>KA122</b>" : "<b>Valido per i seguenti progetti:</b>") + "\n" + net.sf.jasperreports.engine.util.JRStringUtil.xmlEncode(String.join("\n", (java.util.List) $P{progettiUcrainaPerKa}.get("KA122")))]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="13" uuid="8ea70d8f-a6e4-4f45-a774-d4ac6f651be0"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 1"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="28" width="495" height="13" uuid="c3bb91ce-1494-449c-ad1a-ae92231cd2f9"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Allegato 3 Tariffe applicabili, sezione 3 Il sostegno organizzativo è integrato come segue:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="8242dfe5-3702-4ed2-bdf7-6ee54dec6205">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["[…]\n" + $P{sostegnoOrganizzativoUcraina} + " EUR per partecipante in arrivo dall’Ucraina in attività di mobilità individuale del personale e degli alunni."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="d1e0582b-f13f-4559-8476-6082afadb7b5">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Allegato 3 Tariffe applicabili, sezione 7 “Supporto linguistico” è integrata come segue:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="0b2c066e-52db-44a5-aadd-49a86c36fe55">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["[…]\n" + $P{supportoLinguisticoUcraina} + " EUR per partecipante in arrivo dall’Ucraina."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="96e3821c-e589-4d57-8ef3-b4faad76aa44">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["In aggiunta, " + $P{supportoLinguisticoAggiuntivoUcraina} + " EUR per partecipante ucraino idoneo per il supporto linguistico online che non può riceverlo a causa dell’indisponibilità della lingua o del livello appropriato."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="5443c2f4-914f-45bd-959d-3a2516849bac">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 2"]]></textFieldExpression>
			</textField>
		</band>
		<band height="14" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="1" width="495" height="13" uuid="48eadaa8-fc1d-4430-aaf7-164d40dbdf5d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Per le categorie di budget che non sono menzionate nel presente addendum, i costi unitari definiti nell’allegato 3 si applicano anche alle attività di mobilità in entrata dei partecipanti provenienti dall’Ucraina."]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneDenominazione}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="418086c0-d79f-403f-9ab6-d6197d5591d7"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="0e0d515f-c072-415e-b023-c0ad9058403c"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Denominazione") + 1) + " – "
    : "") + ("Denominazione dell’organizzazione")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="6265e777-1313-4c84-aad8-08d69b29e548">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_DENOMINAZIONE")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_DENOMINAZIONE")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="bd4b32d0-3413-4f6b-a0de-e3979a58070a"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_DENOMINAZIONE") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_DENOMINAZIONE") : "")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneSedeLegale}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="f03f07c0-65d5-419c-88a1-8c40d0662943"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="5478f9ae-3fd4-4254-a8db-e83838c8b570"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("SedeLegale") + 1) + " – "
    : "") + ("Indirizzo Sede Legale")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="56cc6d29-363a-409d-b09d-326f5e9afd2a">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="7f9535f2-b004-4c8a-b630-44affb21f357"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_INDIRIZZO_SEDE") instanceof java.lang.String
    ? ((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_INDIRIZZO_SEDE")).replaceAll("(?i)(?<![\\p{L}\\p{N}])(?:Cambio\\s+)?Indirizzo\\s+(?:della\\s+)?Sede(?:\\s+Legale)?(?=\\s*(?:[:<\\r\\n]|$))", "Indirizzo Sede Legale")
    : ""]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezionePEC}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="6c4d843a-234d-4b97-a871-4ecfb7d223cf"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="c2e67274-f6e3-41db-a4a4-e2cc87aa4f4d"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("PEC") + 1) + " – "
    : "") + ("Indirizzo PEC")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="6e9e96f5-2ca4-4879-ad4b-8ddbe47e254f">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_PEC")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_PEC")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="03a3235a-3f26-49df-8a81-4be3b16f16f9"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_PEC") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_PEC") : "")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneCoordinateBancarie}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="a3c2f14f-aff4-426c-924e-d74ead4e5895"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="5ae0ee78-c721-4e6f-9b07-6364a4f4ea18"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("CoordinateBancarie") + 1) + " – "
    : "") + ("Coordinate bancarie")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="496f4c19-f606-4ff3-a458-5735555158da">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_IBAN")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_IBAN")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="8e7427f8-b8ec-46fd-8476-7a7d68ec4fea"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_IBAN") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_IBAN") : "")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneCUP}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="e4748718-8b0f-4615-83f6-1d3feeaba5f9"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="0565efde-633e-4e7a-b2b1-6353b26d9b10"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("CUP") + 1) + " – "
    : "") + ("Codice CUP")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="2ddbe194-ccb9-48a8-b103-b3a2526776e4">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_CUP")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_CUP")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="ac196f31-aee1-4512-9b73-a4c0f918040c"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_CUP") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_CUP") : "")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneRappresentanteLegale}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="fa03a2ae-f5ff-447f-83ee-af3aeb6bb3e8"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="0e3017f9-7de6-4940-96e1-80f2b9111376"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("RappresentanteLegale") + 1) + " – "
    : "") + ("Rappresentante legale")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="22d85bb6-e29a-4eba-84db-f7b0b45178f0">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL")) && $P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="6588ac1a-98c4-40c2-a638-9db5a9225b3b"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_RL") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_RL") : "")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL")) && ($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="b60aa67e-d70b-4bfc-ac29-2f137f348814"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si comunica che, a seguito di tale cambiamento, il Beneficiario sarà pertanto rappresentato ai fini della firma relativa agli atti della Convenzione in oggetto " + ($P{nuovoRappresentanteLegale} != null && !$P{nuovoRappresentanteLegale}.trim().isEmpty() ? "da " + $P{nuovoRappresentanteLegale}.trim() : "dal nuovo Rappresentante Legale sopra indicato") + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezionePartner}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="e0c55954-5178-402b-90af-60af499ed408"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="fe4f143a-6264-4869-a537-c2fac3d8b6eb"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Partner") + 1) + " – "
    : "") + ($P{isRinunciaPartnerPV} ? "Rinuncia e ridistribuzione del budget" : $P{isSostituzionePartnerPV} ? "Sostituzione dei partner o membri di consorzio" : "Inserimento di partner o membri di consorzio")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="9a26ce3b-8727-4b42-bc1e-991c2ed74bdb">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isPartnerPV})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="13" uuid="59f83537-b005-4cf2-8db3-9dfa7ac8b4e8"/>
					<textElement>
						<font fontName="Arial" size="12"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{isRinunciaPartnerPV}
    ? "Si comunica l’autorizzazione alla ridistribuzione del budget tra i restanti " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + "."
    : $P{isSostituzionePartnerPV}
        ? "In base a quanto previsto dalla " + ($P{riferimentoConvenzionePartner} == null || $P{riferimentoConvenzionePartner}.trim().isEmpty() ? "Convenzione" : $P{riferimentoConvenzionePartner}.trim()) + ", si autorizza la sostituzione dei seguenti " + ($P{kaPV}.contains("121") ? "membri di consorzio:" : "partner:")
    : ($P{kaPV}.contains("121") ? "Si autorizza l’introduzione dei seguenti membri di consorzio:" : "Si autorizza l’introduzione dei seguenti nuovi partner:")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="29" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE")]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="16" uuid="28e68273-8a9d-45b4-8240-7cba0ea39acd"/>
				<textElement markup="html">
					<font fontName="Arial" size="12" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_PARTNER_USCENTE") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_PARTNER_USCENTE") : "")]]></textFieldExpression>
			</textField>
		</band>
		<band height="29" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="16" uuid="3d89512a-3ff7-4286-930c-a34a03b74c1a"/>
				<textElement markup="html">
					<font fontName="Arial" size="12" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_PARTNER_ENTRANTE") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_PARTNER_ENTRANTE") : "")]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isRinunciaPartnerPV})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="5fbca4c2-cbe1-4857-b2ad-158bcee9cab9"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["In base a quanto previsto dalla " + ($P{riferimentoConvenzionePartner} == null || $P{riferimentoConvenzionePartner}.trim().isEmpty() ? "Convenzione" : $P{riferimentoConvenzionePartner}.trim()) + " e visto quanto sopra riportato, tutta la quota di budget non utilizzata dai " + ($P{kaPV}.contains("121") ? "membri di consorzio uscenti" : "partner uscenti") + " e le relative attività vengono ridistribuite ai restanti " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isSostituzionePartnerPV})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="9981dc25-dc69-4a77-8671-6cecba03ac2b"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Pertanto, la quota di budget non utilizzata dai precedenti partner viene riassegnata ai nuovi partner subentranti, secondo quanto sopra indicato."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isSostituzionePartnerPV} || ($P{isAggiuntaPartnerPV} && !$P{kaPV}.contains("171") && !$P{kaPV}.contains("121")))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="aab3c7e0-2302-4c63-a8c2-f7668dddfe5b"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si ricorda che le date indicate per l’inizio delle attività dei nuovi " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + " costituiscono anche l’inizio del relativo periodo di ammissibilità delle spese."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isAggiuntaPartnerPV} && $P{kaPV}.contains("171"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="985defca-06a0-45a5-8c51-b0e1a72e4f5b"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["L’AN acquisisce le modifiche autorizzate in relazione al progetto n. " + $P{projectCode} + " a partire dalla data di ricezione delle richieste da parte dell’Agenzia Nazionale, come sopra specificato."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isAggiuntaPartnerPV} && $P{kaPV}.contains("171"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="65847c7d-ca4d-4031-a725-c328a3e14794"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["I partner autorizzati sono già stati introdotti nel sistema “Beneficiary Module” e sono pertanto disponibili all’interno dell’elenco partner del vostro progetto."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaAvvisoAllegatoSezionePartner} && !$P{stampaAvvisoAllegatoSezioneDG}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="f9306ea3-739f-570a-a883-15cdad5aac4a">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Si informa inoltre che a partire da oggi l''Allegato I emendato è disponibile sulla piattaforma myErasmus nella sezione Dossier Progetti nel tab Risorse Utili,  per la Convenzione Cod. Prog. " + $P{projectCode} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneOrganizzazioniSupporto}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="e2257497-9b32-4119-b8bc-82d4a647d1d5"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="20e5e39c-1f9d-4bc2-bc71-4b283fcac89d"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("OrganizzazioniSupporto") + 1) + " – "
    : "") + ($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") ? ($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE") ? "Dettaglio della sostituzione dell’Organizzazione di Supporto" : "Presa visione eliminazione dell’Organizzazione di Supporto") : "Presa visione inserimento di una nuova Organizzazione di Supporto")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="c294d241-6694-4b70-8707-c1b981fc2475">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE"))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="36c71d54-0622-4400-b4b0-4707954f4055"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") ? (($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") && $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE")) ? "<b>Organizzazione di supporto uscente</b><br/>" : "") + $P{dettaglioOrganizzazioneUscentePV} : $P{dettaglioOrganizzazioneEntrantePV}]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="29" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE")) && $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE") && $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE")]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="16" uuid="dc48fbc9-1356-4bf2-a0da-891e8b24c014"/>
				<textElement markup="html">
					<font fontName="Arial" size="12" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Organizzazioni di supporto subentranti</b><br/>" + $P{dettaglioOrganizzazioneEntrantePV}]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneForzaMaggiore}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="8914465f-738e-46c4-8573-22f1141c0852"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="7aebeb88-0e2f-491a-a50f-3d520766cdd0"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("ForzaMaggiore") + 1) + " – "
    : "") + ("Causa di forza maggiore")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="3db731ca-b9b7-41bc-998c-2ef875ff175e">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")) && $P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="61415a96-d875-4a8b-8f53-031b55ce0078"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_FORZA_MAGGIORE") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_FORZA_MAGGIORE") : "")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")) && ($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="3643d2de-327b-43e9-95e8-250b2a7442a6"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si ricorda nell’Erasmus+ project management and reporting tool (BM):\n• Spuntare la casella “Force majeure”.\n• Nella relativa sezione “Force majeure explanations” potrete riportare i riferimenti della presente nota di autorizzazione."]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{validazioni} != null && !$P{validazioni}.trim().isEmpty()]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="729d9934-bcce-4b9a-bd3e-1814d78f6c27"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="993de778-ab05-4e1e-b849-337a7ae30920"/>
				<textFieldExpression><![CDATA["Dettaglio delle variazioni"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="8728a90b-98c6-4cf5-a05a-9e00e957dbb9">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="html">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{validazioni}]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{stampaAvvisoAllegatoEmendato}) && !$P{stampaAvvisoAllegatoSezioneDG} && !$P{stampaAvvisoAllegatoSezionePartner}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="db350630-8ecb-4d8c-9f52-263801f98fb2">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Si informa inoltre che a partire da oggi l''Allegato I emendato è disponibile sulla piattaforma myErasmus nella sezione Dossier Progetti nel tab Risorse Utili,  per la Convenzione Cod. Prog. " + $P{projectCode} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezionePersonaContatto}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="639fb39b-e6e8-45c5-ac1e-119c93d19d2c"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="f2526bef-0383-4e01-8b96-7b48f49f099f"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("PersonaContatto") + 1) + " – "
    : "") + ("Nuova Persona di Contatto")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="16" uuid="870e5dc5-568c-4163-9a87-82bedfe38b8b"/>
				<textElement markup="html">
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_PC")]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneReferenteOLS}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="8db224cd-0ea1-4824-a659-7eaf9e6d9e61"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="d01dbeb0-8927-42b6-a0d9-9494ff12c016"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("ReferenteOLS") + 1) + " – "
    : "") + ("Altra Persona di Contatto OLS (Online Linguistic Support - KA1)")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="16" uuid="25c34380-d7d1-49ca-bd04-8a5bc3459205"/>
				<textElement markup="html">
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_OLS")]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[!$P{stampaUcraina} && ($P{isKA131} && $P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_M14_KA121"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="d37d09c3-8396-4eca-87fc-171ca13af3dc">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tutte le altre disposizioni della Convenzione nr. <b>" + $P{projectCode} + "</b> e dei suoi Allegati non riportate nel presente Emendamento sono da considerarsi invariate."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[!$P{stampaUcraina}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="40dfee3b-a2da-4077-9d90-11102c59f74d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{isKA171} ? "In base a quanto previsto dall’art. " + $P{articoloEntrataInVigore} + " l’Emendamento entra in vigore alla data della firma dell’amministrazione erogatrice (AN)." : ($P{isKA131} && $P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_M14_KA121")) ? "In base a quanto previsto dall’Articolo " + $P{articoloEntrataInVigore} + " (Procedura) l’Emendamento entra in vigore alla data della firma del Direttore Generale dell’AN." : "L’emendamento entrerà in vigore alla data della firma del Direttore Generale dell’AN."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[!$P{stampaUcraina} && !($P{isKA131} && $P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_M14_KA121"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="634fb913-265b-460b-bb15-4c9f3ff71cac">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Le modifiche diventeranno effettive alla data di entrata in vigore dell’emendamento."]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaUcraina}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="ea77667c-bc15-4309-ac43-5622e346e648">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{ucrainaPiuKa} ? "<style isUnderline=\"false\">PER TUTTI</style>\n" : "") + "Articolo 3"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="28" width="495" height="13" uuid="d37d09c3-8396-4eca-87fc-171ca13af3dc"/>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tutte le altre disposizioni della Convenzione nr. <b>" + $P{projectCode} + "</b> e dei suoi Allegati non riportate nel presente Emendamento sono da considerarsi invariate."]]></textFieldExpression>
			</textField>
		</band>
		<band height="189" splitType="Prevent">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="10" width="495" height="26" uuid="185df1d3-02c0-42ae-838c-5bdf096b2aea">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{stampaUcraina}
    ? "<style isBold=\"true\" isUnderline=\"true\">Articolo 4</style>\n" + "Il presente Emendamento costituisce parte integrante della Convenzione ed entrerà in vigore alla data della firma dell’ultima parte."
    : ($P{isKA131} && $P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_M14_KA121"))
        ? "Le modifiche diventeranno effettive alla data di entrata in vigore dell’emendamento."
        : "Tutte le altre disposizioni della Convenzione nr. <b>" + $P{projectCode} + "</b> e dei suoi Allegati non riportate nel presente Emendamento sono da considerarsi invariate."]]></textFieldExpression>
			</textField>
			<textField>
				<reportElement positionType="Float" x="300" y="71" width="248" height="14" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Il Direttore Generale"]]></textFieldExpression>
			</textField>
			<textField>
				<reportElement positionType="Float" x="300" y="85" width="248" height="14" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Dott. Flaminio Galli"]]></textFieldExpression>
			</textField>
			<textField>
				<reportElement positionType="Float" x="270" y="103" width="278" height="48" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Documento informatico firmato digitalmente ai sensi del T.U.445/2000 e del D.Lgs 82/2005 e rispettive norme collegate, il quale sostituisce il documento cartaceo e la firma autografa."]]></textFieldExpression>
			</textField>
			<textField>
				<reportElement positionType="Float" x="56" y="71" width="244" height="14" uuid="3a49e45b-1e4c-4dc5-aca1-03caac038de6">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<printWhenExpression><![CDATA[$P{stampaUcraina}]]></printWhenExpression>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Il Rappresentante Legale"]]></textFieldExpression>
			</textField>
			<textField>
				<reportElement positionType="Float" x="56" y="85" width="244" height="14" uuid="06a9bbe1-ff2d-4f96-a30f-34e58ebc8f4d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<printWhenExpression><![CDATA[$P{stampaUcraina}]]></printWhenExpression>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{rappresentanteLegale}]]></textFieldExpression>
			</textField>
		</band>
	</detail>
	<pageFooter>
		<band height="106" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="56" y="4" width="491" height="15" uuid="29ad2b3e-2f0f-4911-af16-0845fc0e23df">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<printWhenExpression><![CDATA[$V{PAGE_NUMBER}.intValue() == 1]]></printWhenExpression>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="8" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["¹Riferimento al Regolamento (UE) n°2021/817 del Parlamento Europeo e del Consiglio del 20 maggio 2021 che istituisce \"Erasmus+\": il programma dell''Unione per l''istruzione, la formazione, la gioventù e lo sport e che abroga il Regolamento (UE) n. 1288/2013."]]></textFieldExpression>
			</textField>
			<line>
				<reportElement x="53" y="0" width="150" height="1" uuid="51a3e0cb-6ff1-4aaf-9112-870bdcab72a6">
					<printWhenExpression><![CDATA[$V{PAGE_NUMBER}.intValue() == 1]]></printWhenExpression>
				</reportElement>
			</line>
			<image>
				<reportElement x="0" y="26" width="595" height="80" uuid="57e90301-bbff-431d-b6ba-9b98ba3418b5"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
			<textField textAdjust="StretchHeight">
				<reportElement x="462" y="35" width="100" height="20" forecolor="#006FFF" uuid="cba44747-8d27-4a69-bea4-ae63c0affa87"/>
				<textElement textAlignment="Right"/>
				<textFieldExpression><![CDATA[$V{PAGE_NUMBER}]]></textFieldExpression>
			</textField>
		</band>
	</pageFooter>
</jasperReport>
', '2023-10-27', '2444-12-31', 'c45c7e49-98ca-4723-9d98-3f6ff49f6a10'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('cb3aea0f-1316-49ac-a966-aee4222e6987'::uuid, 'EME_DECRETO', 'Template decreto emendamento', '
<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="DECRETO_A1_INTERIM" pageWidth="595" pageHeight="842" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="9b1d8638-d792-4842-8056-6446aea9b7de">
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<style name="Table_TH" mode="Opaque" backcolor="#D0D0D0">
		<box>
			<pen lineWidth="0.5" lineColor="#757575"/>
			<topPen lineWidth="0.5" lineColor="#757575"/>
			<leftPen lineWidth="0.5" lineColor="#757575"/>
			<bottomPen lineWidth="0.5" lineColor="#757575"/>
			<rightPen lineWidth="0.5" lineColor="#757575"/>
		</box>
	</style>
	<style name="Table_CH" mode="Opaque" backcolor="#D9D9D9">
		<box>
			<pen lineWidth="0.5" lineColor="#757575"/>
			<topPen lineWidth="0.5" lineColor="#757575"/>
			<leftPen lineWidth="0.5" lineColor="#757575"/>
			<bottomPen lineWidth="0.5" lineColor="#757575"/>
			<rightPen lineWidth="0.5" lineColor="#757575"/>
		</box>
	</style>
	<style name="Table_TD" mode="Opaque" backcolor="#FFFFFF">
		<box>
			<pen lineWidth="0.5" lineColor="#757575"/>
			<topPen lineWidth="0.5" lineColor="#757575"/>
			<leftPen lineWidth="0.5" lineColor="#757575"/>
			<bottomPen lineWidth="0.5" lineColor="#757575"/>
			<rightPen lineWidth="0.5" lineColor="#757575"/>
		</box>
	</style>
	<subDataset name="Dataset1" uuid="c808f07d-1fb5-4fcb-8371-45073bf929be">
		<queryString>
			<![CDATA[]]>
		</queryString>
		<field name="numero" class="java.lang.String"/>
		<field name="beneficiario" class="java.lang.String"/>
		<field name="convenzione" class="java.lang.String"/>
		<field name="cup" class="java.lang.String"/>
		<field name="decreto" class="java.lang.String"/>
		<field name="impegnoSpesa" class="java.lang.String"/>
		<field name="importoDaConvenzionare" class="java.lang.String"/>
		<field name="importoDaEmendamento" class="java.lang.String"/>
		<field name="impegnoSpesaIntegrativo" class="java.lang.String"/>
	</subDataset>
	<parameter name="isBozza" class="java.lang.Boolean">
		<defaultValueExpression><![CDATA[Boolean.FALSE]]></defaultValueExpression>
	</parameter>
	<parameter name="dbDescrizioneItaliano" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="azioneChiave" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="actionTypeCode" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="call" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="tabella" class="net.sf.jasperreports.engine.data.JRBeanCollectionDataSource"/>
	<parameter name="contrattoCommissione" class="java.lang.String">
		<defaultValueExpression><![CDATA["Contribution Agreement n EAC-2025-0023 acquisito agli atti con prot. N. 16686/2025 del 10.04.2025"]]></defaultValueExpression>
	</parameter>
	<parameter name="datoEAC" class="java.lang.String">
		<defaultValueExpression><![CDATA["2025 - EAC/A08/2024"]]></defaultValueExpression>
	</parameter>
	<parameter name="datoC" class="java.lang.String">
		<defaultValueExpression><![CDATA["C/2024/6983 del 19.11.2024"]]></defaultValueExpression>
	</parameter>
	<parameter name="tsDataUltimaFirmaVerbale" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="tsDataUltimaFirmaGAD" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="cdAzioneChiaveKa" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dlAzioneChiaveKa" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="copia" class="java.lang.Boolean"/>
	<parameter name="amendment" class="java.lang.String">
		<defaultValueExpression><![CDATA["Art. 5.2 Amendment to grant agreements, punto 8"]]></defaultValueExpression>
	</parameter>
	<parameter name="dataGad" class="java.lang.String">
		<defaultValueExpression><![CDATA["00.00.00"]]></defaultValueExpression>
	</parameter>
	<parameter name="numeroEmendamento" class="java.lang.String">
		<defaultValueExpression><![CDATA[";"]]></defaultValueExpression>
	</parameter>
	<parameter name="numeroNota" class="java.lang.String">
		<defaultValueExpression><![CDATA["1/2025 del 04.06.2025"]]></defaultValueExpression>
	</parameter>
	<parameter name="numeroBeneficiari" class="java.lang.String">
		<defaultValueExpression><![CDATA["0"]]></defaultValueExpression>
	</parameter>
	<parameter name="numeroEmendamenti" class="java.lang.String"/>
	<parameter name="dlDescrizioneCapitolo" class="java.lang.String"/>
	<parameter name="cdCapitolo" class="java.lang.String"/>
	<parameter name="cdPianoDeiConti" class="java.lang.String"/>
	<parameter name="annoEsercizio" class="java.lang.String"/>
	<parameter name="spesaComplessiva" class="java.lang.String"/>
	<parameter name="dataVerbaleRipartizioneBudget" class="java.lang.String"/>
	<parameter name="dataGadRipartizioneBudget" class="java.lang.String"/>
	<parameter name="annoBudgetRiferimento" class="java.lang.String"/>
	<parameter name="budgetDisponibile" class="java.lang.String"/>
	<parameter name="budgetImpegnato" class="java.lang.String"/>
	<parameter name="riferimentoEmendamentoPrecedente" class="java.lang.String"/>
	<parameter name="numeroProgettiRinunciatari" class="java.lang.String"/>
	<parameter name="listaCodiciProgettoRinunciatari" class="java.lang.String"/>
	<parameter name="importoDisponibileDaRinunce" class="java.lang.String"/>
	<parameter name="budgetResiduoInterim" class="java.lang.String"/>
	<parameter name="importoFondiAggiuntiviAssegnati" class="java.lang.String"/>
	<parameter name="referenteSettore" class="java.lang.String"/>
	<parameter name="unita" class="java.lang.String"/>
	<parameter name="siglaSettore" class="java.lang.String"/>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="802">
			<image>
				<reportElement mode="Transparent" x="80" y="170" width="400" height="400" uuid="93c41ebf-bd92-46e2-b3bb-256ab025241c">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="150" splitType="Stretch">
			<image scaleImage="FillFrame">
				<reportElement x="0" y="0" width="595" height="150" uuid="668c44cc-cbfe-4e35-84a7-5a77dccd0341"/>
				<imageExpression><![CDATA["images/header_sollecito.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<detail>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="ff56f424-fdd5-4a34-a6ff-c7b1bf2bbbd2"/>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Oggetto: Programma Erasmus+ "+ $P{call} +" - Settore " + $P{dbDescrizioneItaliano} + " - Azione Chiave " + $P{azioneChiave} + " – " + $P{actionTypeCode} + " " + (
$P{actionTypeCode}.toLowerCase().contains("ka120") ? "Accreditamento per progetti di mobilità Erasmus+ 2021-2027" :
$P{actionTypeCode}.toLowerCase().contains("ka121") ? "Mobilità per l''apprendimento individuale" :
$P{actionTypeCode}.toLowerCase().contains("ka122") ? "Mobilità per l''apprendimento individuale" :
$P{actionTypeCode}.toLowerCase().contains("ka130") ? "Accreditamento per i Consorzi di mobilità Erasmus+" :
$P{actionTypeCode}.toLowerCase().contains("ka131") ? "Mobilità degli studenti e dello staff dell''Istruzione superiore supportate da fondi della politica interna della UE" :
$P{actionTypeCode}.toLowerCase().contains("ka171") ? "Mobilità degli studenti e dello staff dell''Istruzione superiore supportate da fondi della politica esterna della UE" :
$P{actionTypeCode}.toLowerCase().contains("ka210") ? "Partenariati su piccola scala" :
$P{actionTypeCode}.toLowerCase().contains("ka220") ? "Partenariati di cooperazione" :
""
)
 + ". Stipula emendamenti convenzioni e impegno di spesa integrativo"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="dd982565-2262-4b0d-a4e8-64c010abbecc"/>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["IL DIRETTORE GENERALE"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="cc627c05-7e70-40c9-9e5e-5480b4bf6483"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>PRESO ATTO</b> che ai sensi dell’articolo 19, comma I, del decreto legge n. 98 del 2011, al fine di attuare nei tempi stabiliti, il disposto di cui all’articolo 2, commi dal 4-septiesdecies al 4-undevicies del decreto-legge 29 dicembre 2010, n. 225, convertito, con modificazioni, dalla legge 26 febbraio 2011, n. 10, dal 01 Settembre 2012 è stato ripristinato l’Istituto Nazionale di Documentazione, Innovazione e Ricerca Educativa (INDIRE) quale Ente di ricerca con autonomia scientifica, finanziaria, patrimoniale, amministrativa e regolamentare, che succede senza soluzione di continuità all’Agenzia Nazionale per lo Sviluppo dell’Autonomia Scolastica, la quale viene contestualmente soppressa;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="df566619-4896-4959-a13f-4b660169bd65"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>PRESO ATTO</b> che con Delibera del Commissario Straordinario n. 25 del 20 dicembre 2024 è stato approvato lo Statuto di INDIRE pubblicato sul sito istituzionale dell’Ente il 23 dicembre 2024;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="0c76ee3e-f913-4a80-b645-b61db2f6a103"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTO</b> l’art. 15 del vigente Statuto in cui sono declinati compiti e responsabilità proprie del Direttore Generale dell’Ente;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="be651419-cd50-4e94-a49d-7d65c3f15a38"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTA</b> la Delibera del Consiglio di Amministrazione n. 36 del 04 luglio 2025 con la quale è stato rinnovato, per la durata di un quinquennio, il Dott. Flaminio Galli, Direttore Generale di INDIRE, a decorrere dal 01 novembre 2025;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="2d4b85bd-8590-4f9a-b7f9-786ed848365b"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTO</b> il D.Lgs. n. 213/2009, recante “Riordino degli enti di ricerca in attuazione dell''articolo 1 della legge 27 settembre 2007, n. 165”;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="3b219abd-e937-41e4-964d-3042a078177a"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTO</b> il D.Lgs n. 218/2016, recante “Semplificazione delle attività degli enti pubblici di ricerca ai sensi dell’articolo 13 della legge 7 agosto 2015, n. 124”;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="13533cdb-17cf-4121-8cbf-8e0d08680fea"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTO</b> il D.Lgs n. 165/2001 recante “Norme generali sull''ordinamento del lavoro alle dipendenze delle amministrazioni pubbliche”;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="a8e3913e-4701-4d3c-80fc-50966b59e067"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTO</b> il D.Lgs 27 ottobre 2009, n. 150 “Attuazione della legge 4 marzo 2009, n. 15, in materia di ottimizzazione della produttività del lavoro pubblico e di efficienza e trasparenza delle pubbliche amministrazioni” e ss.mm.ii;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="91dc996a-f0bc-469e-8e9a-47ffe4364991"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTA</b> la Legge 7 agosto 1990, n. 241 “Nuove norme in materia di procedimento amministrativo e di diritto di accesso ai documenti amministrativi”;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="b88e3fef-0cb6-445e-8d11-0f25e723fad3"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTO</b> il Regolamento (UE) 2021/817 del Parlamento europeo e del Consiglio del 20 maggio 2021 istituisce Erasmus+, il programma dell’Unione per l’istruzione, la formazione, la gioventù e lo sport per il periodo 2021-2027 ed abroga il regolamento (UE) n. 1288/2013;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="93f1584d-4aa1-4049-bd58-c5c17d67a895"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTA</b> la Legge 5 marzo 2020, n.12, pubblicata in Gazzetta Ufficiale il 09.03.2020, in cui agli artt. 50 e 51 ter, viene espressamente indicato INDIRE quale Agenzia Nazionale per la gestione del programma europeo per l&#x27;istruzione, la formazione, la gioventù e lo sport, con riferimento alle misure di competenza del Ministero dell’istruzione e del Ministero dell’Università e la Ricerca;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="336a79c1-8f00-456c-8579-77873c5dbb74"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTO</b> il DECRETO-LEGGE 6 luglio 2011, n. 98, convertito, con modificazioni, dalla legge 15 luglio 2011, n. 111, cosi come modificato dal DECRETO-LEGGE 31 maggio 2024, n. 71, nel quale all’art. 19 comma 1bis è indicato che in raccordo con il Ministero dell&#x27;istruzione e del merito, l&#x27;INDIRE svolge, le funzioni di agenzia nazionale per la gestione del programma europeo per l&#x27;istruzione, la formazione, la gioventù e lo sport (Erasmus+), con riferimento alle attività di competenza del Ministero dell&#x27;istruzione e del merito e, in raccordo con il Ministero dell&#x27;università e della ricerca, con riferimento alle attività di competenza di quest&#x27;ultimo"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="458f4460-f215-4ed4-84b9-93989c6626a9"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTA</b> la nota AOOGABMI prot. n. 00026656 del 11.12.2020 (acquisita agli atti dell’Istituto con prot. 5419 del 17.02.2021) con cui il Ministro dell’Istruzione in carica ha formalmente individuato, in continuità con le precedenti programmazioni, l’Istituto Nazionale di Documentazione Innovazione e Ricerca Educativa (INDIRE) quale Agenzia Nazionale designata per la gestione del Programma Erasmus+ per il periodo 2021-2027, per i settori Istruzione Scolastica ed Educazione degli Adulti;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="07c88014-fd75-4e86-bf3c-43d7389fea7b"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTA</b> la nota AOOGABMUR prot. n. 0001659 del 05.02.2021 (acquisita agli atti dell’Istituto con prot. n. 5420 del 17.02.2021) con la quale il Ministro dell’Università e della Ricerca ha formalmente individuato, in continuità con le precedenti programmazioni, l’Istituto Nazionale di Documentazione Innovazione e Ricerca Educativa (INDIRE) quale Agenzia Nazionale designata per la gestione del Programma Erasmus+ per il periodo 2021-2027, per il settore Istruzione superiore;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="57c7b69e-2b80-424e-9d16-7e7d1a915ebc"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>CONSIDERATO</b> che il Programma Erasmus+ è finanziato con fondi comunitari assegnati ed erogati direttamente all’Agenzia Nazionale a seguito di apposita convenzione annuale sottoscritta fra Commissione Europea e Agenzia Nazionale, ai sensi dell’art. 28 del Regolamento sopra citato;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="c80b1e24-2bc1-4d7e-a613-529d6776a5c2"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>CONSIDERATO</b> che la convenzione annuale, c.d. “Contribution Agreement”, stabilisce le regole per la gestione dei fondi da parte delle Agenzie nazionali e include tra i suoi allegati la “Guida per le Agenzie Nazionali che implementano il Programma Erasmus+” (annuale), vincolante per le Agenzie nazionali;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="76d6d720-74d6-41f7-b055-a3c4b689766d"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>CONSIDERATO</b> il " + $P{contrattoCommissione}+ " stipulato tra la Commissione Europea e codesto Ente per l’implementazione del Programma Erasmus+;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="db659789-90a0-43c9-88a5-660fac82ec7a"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>CONSIDERATO</b> che la Commissione Europea, nell’ambito del Programma in oggetto, ha emanato apposito Invito a presentare proposte da parte degli organismi eleggibili — Invito a presentare proposte " + $P{datoEAC} + " pubblicato nella Gazzetta Ufficiale dell’Unione Europea nr. " + $P{datoC} + " per le candidature delle Azioni Chiave del Programma Erasmus+;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="0e2ecadc-eae4-4318-9588-a47cfe5d332d"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>CONSIDERATA</b> la selezione delle candidature ricevute dall’Agenzia Nazionale Erasmus+ INDIRE, svolta sulla base dei criteri indicati nel Bando di partecipazione pubblicato sul sito dell’Agenzia Nazionale Erasmus Plus;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="54795d7a-a8b4-408a-9b01-9389a96d6bdc"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTI</b> ed integralmente qui richiamati il verbale del " +$P{tsDataUltimaFirmaVerbale} + " del Comitato di Valutazione (nominato con Decreto del Direttore Generale prot. N. 2136/2023 del 27.01.2023) e la relativa decisione di approvazione del " + $P{dataGad} + " del Direttore Generale di INDIRE archiviati agli atti dell’Agenzia Erasmus Plus;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="6185b0c0-8114-4639-9608-31b5a1b90fb3"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>ACCERTATO</b> che l’Agenzia Nazionale Erasmus+ INDIRE ha trasmesso tramite PEC ai Beneficiari selezionati nell’ambito Settore " + $P{dbDescrizioneItaliano} + " - Azione Chiave " + $P{azioneChiave} + " – " + $P{actionTypeCode} + " - Mobilità per l&#x27;apprendimento individuale una Convenzione predisposta secondo il modello fornito dalla Commissione Europea;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="1c3d6257-5f01-439e-8078-8f0dee326a86"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>PRESO ATTO</b>, inoltre, che le Convenzioni di cui sopra sono state sottoscritte da entrambe le parti;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="8fa6deb8-b943-45e3-969b-4ef2fc5f503e"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>CONSIDERATO</b> che ai sensi di quanto previsto dalla Guida delle Agenzie Nazionali 2025 (" + $P{amendment} + "), i beneficiari KA121 hanno la possibilità di richiedere attraverso la procedura dell’Interim amendment exercise ulteriori fondi per Costi eccezionali e per Supporto all’inclusione per i partecipanti con minori opportunità, oppure di richiedere la riduzione del contributo già assegnato con la Grant Award Decision del " + $P{tsDataUltimaFirmaGAD} + $P{numeroEmendamento}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="16140bf7-7c4f-4c23-90a7-00305ac550f5"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>RILEVATO</b> che a seguito della Nota nr." + $P{numeroNota} + " trasmessa dall’Agenzia Nazionale Erasmus+ INDIRE, nr. " + $P{numeroBeneficiari} + " Beneficiari nell’ambito Settore " + $P{dbDescrizioneItaliano} + " - Azione Chiave " + $P{azioneChiave} + " – " + $P{actionTypeCode} + " - Mobilità per l''apprendimento individuale hanno trasmesso tramite la piattaforma europea Beneficiary Module una richiesta ammissibile di incremento del contributo indicato in Convenzione;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="e76d3d71-1fdb-40ec-9ca4-d4cea9076603"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTO</b> e considerato il verbale del " + $P{dataVerbaleRipartizioneBudget} + " relativo alla II Ripartizione del Budget " + $P{annoBudgetRiferimento} + " e relativa Grant Award Decision del " + $P{dataGadRipartizioneBudget} + ", il budget a disposizione per l’azione KA121 " + $P{annoBudgetRiferimento} + " nell’ambito del Settore " + $P{dbDescrizioneItaliano} + " è pari a Euro " + $P{budgetDisponibile} + ". Considerato che il budget impegnato per l’Azione KA121 " + $P{annoBudgetRiferimento} + " risulta pari a Euro " + $P{budgetImpegnato} + ", e che a seguito della successiva rinuncia al finanziamento da parte di n." + $P{numeroProgettiRinunciatari} + " progetti (" + $P{listaCodiciProgettoRinunciatari} + ") si sono resi disponibili ulteriori " + $P{importoDisponibileDaRinunce} + " Euro, restano a disposizione per l’Interim amendment exercise Euro " + $P{budgetResiduoInterim} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="d1fcebf7-4385-4ec7-b9a0-58c943f4878b"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VISTI</b> ed integralmente qui richiamati il verbale del " + $P{tsDataUltimaFirmaVerbale} + " del Comitato di Valutazione (nominato con Decreto del Direttore Generale prot. 2136/2023 del 27.01.2023) e la relativa decisione di approvazione del " + $P{dataGad} + " del Direttore Generale di INDIRE archiviati agli atti dell’Agenzia Erasmus Plus attraverso i quali sono stati formalmente assegnati ai beneficiari fondi aggiuntivi pari a euro " + $P{importoFondiAggiuntiviAssegnati} + ";"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="75c042ed-02ac-4b05-94d0-368e1234ab3b"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>ACCERTATO</b> che l’Agenzia Nazionale Erasmus+ INDIRE ha trasmesso tramite PEC ai suddetti Beneficiari un emendamento alla Convenzione attraverso il quale si è provveduto ad incrementare formalmente l’importo della sovvenzione inizialmente accordato;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="26abc416-3c52-473a-a692-2eee342ba803"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>RILEVATO</b>, pertanto, che ad oggi risultano formalmente pervenuti da parte dei Beneficiari del Settore " + $P{dbDescrizioneItaliano} + "- Azione Chiave " + $P{azioneChiave} + " – " + $P{actionTypeCode} + " - Mobilità per l''apprendimento individuale in tutto n. "  + $P{numeroEmendamenti} + " emendamenti alle Convenzioni come da dettaglio di cui alla tabella riportata di seguito;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="e814b01a-65ba-437f-af91-6785d2a26628"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>RISCONTRATO</b>, che nel caso di specie l’obbligazione sarà perfezionata, sotto il profilo civilistico, con la sottoscrizione digitale dei suddetti emendamenti alle Convenzioni da parte del Direttore Generale di INDIRE;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="2c78267b-308f-497e-9332-5569da3f5c14"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>CONSIDERATO</b> che le spese relative alla stipula degli emendamenti di cui al presente atto sono da intendersi obbligatorie ai fini degli adempimenti derivanti dal " + $P{contrattoCommissione} + " stipulato tra la Commissione Europea e codesto Ente per l’implementazione del Programma Erasmus+ Call " + $P{call} + ";"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="27cc8f6e-1349-4bee-8ca8-7f80d2564368"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>VERIFICATA</b> la copertura finanziaria sul Capitolo di spesa " + $P{cdCapitolo} + " \"" + $P{dlDescrizioneCapitolo} + " \"" + " dell’esercizio finanziario " + $P{annoEsercizio}  + " Missione Ricerca e Innovazione Programma “Programmi comunitari e collaborazioni internazionali”, Classificazione COFOG II livello 09.7 R&S per l’istruzione (esclusa ricerca di base), voce del piano dei conti integrato " +$P{cdPianoDeiConti}+ ";"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="64ce0dcd-7129-4030-aee5-5e7b883db1a0"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>RITENUTO</b> pertanto di dover procedere secondo quanto riportato in premessa;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="59ff3c22-af1f-463c-a18a-fdde88e08783"/>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["DECRETA"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<staticText>
				<reportElement x="60" y="0" width="12" height="13" uuid="93b314f6-fc05-4456-917e-e6445f0374e5"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<text><![CDATA[1]]></text>
			</staticText>
			<textField textAdjust="StretchHeight">
				<reportElement x="76" y="0" width="472" height="13" uuid="787c6caa-5fc6-4127-9cc4-ca5b8c978d91"/>
				<textElement textAlignment="Justified">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["di prendere atto che gli emendamenti alle Convenzioni indicati nella tabella sottostante e allegati al presente decreto sono stati integralmente accettati dai soggetti terzi, mediante sottoscrizione digitale e restituzione degli stessi ad INDIRE tramite PEC;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<staticText>
				<reportElement x="60" y="0" width="12" height="13" uuid="3bb73460-8682-4e92-8de0-2b7885438e54"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<text><![CDATA[2]]></text>
			</staticText>
			<textField textAdjust="StretchHeight">
				<reportElement x="76" y="0" width="472" height="13" uuid="0a5634ad-3c58-4f44-a776-e852169a915e"/>
				<textElement textAlignment="Justified">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["di procedere, pertanto – ai fini del perfezionamento sotto il profilo civilistico delle obbligazioni tra le parti – alla sottoscrizione degli emendamenti alle Convenzioni ivi allegate quale parte integrante e sostanziale del presente atto, mediante apposizione di firma digitale;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<staticText>
				<reportElement x="60" y="0" width="12" height="13" uuid="3c9dcf1d-d029-40b0-be6b-c4ba64013ca4"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<text><![CDATA[3]]></text>
			</staticText>
			<textField textAdjust="StretchHeight">
				<reportElement x="76" y="0" width="472" height="13" uuid="5326f9e7-4f62-409d-9929-10c42ae89ba3"/>
				<textElement textAlignment="Justified">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["di dare atto che la spesa complessiva pari a Euro " + $P{spesaComplessiva}  + " trova copertura sul Capitolo di spesa " + $P{cdCapitolo} + " \"" + $P{dlDescrizioneCapitolo} + " \"" + " dell’esercizio finanziario " + $P{annoEsercizio} + " Missione Ricerca e Innovazione Programma “Programmi comunitari e collaborazioni internazionali”, Classificazione COFOG II livello 09.7 R&S per l’istruzione (esclusa ricerca di base), voce del piano dei conti integrato " + $P{cdPianoDeiConti} + " secondo il dettaglio riportato nella tabella sottostante;"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<staticText>
				<reportElement x="60" y="0" width="12" height="13" uuid="797587f4-6eee-4160-b3d5-89e122948cfa"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<text><![CDATA[4]]></text>
			</staticText>
			<textField textAdjust="StretchHeight">
				<reportElement x="76" y="0" width="472" height="13" uuid="0082beff-adbb-4d76-94ee-9927092341b4"/>
				<textElement textAlignment="Justified">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["di trasmettere il presente atto al Servizio Finanza Pianificazione e Controllo per l’assunzione dei necessari impegni di spesa integrativi."]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="100">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<componentElement>
				<reportElement x="60" y="10" width="488" height="80" uuid="10eb8ce1-e5bc-46b3-a2ab-5a4e3e6e434d">
					<property name="com.jaspersoft.studio.layout" value="com.jaspersoft.studio.editor.layout.VerticalRowLayout"/>
					<property name="com.jaspersoft.studio.table.style.table_header" value="Table_TH"/>
					<property name="com.jaspersoft.studio.table.style.column_header" value="Table_CH"/>
					<property name="com.jaspersoft.studio.table.style.detail" value="Table_TD"/>
				</reportElement>
				<jr:table xmlns:jr="http://jasperreports.sourceforge.net/jasperreports/components" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports/components http://jasperreports.sourceforge.net/xsd/components.xsd">
					<datasetRun subDataset="Dataset1" uuid="d7563de1-adae-490a-a5bd-804e3efad956">
						<dataSourceExpression><![CDATA[$P{tabella}]]></dataSourceExpression>
					</datasetRun>
					<jr:column width="30" uuid="4c7b9d39-b3a2-4ed8-992b-286bff40de2e">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna1"/>
						<jr:columnHeader style="Table_CH" height="50" rowSpan="1">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="30" height="50" uuid="9a0c6c83-1a86-4bb4-bdb0-4fa7c8189e46"/>
								<textElement textAlignment="Center" verticalAlignment="Middle">
									<font size="9" isBold="true"/>
								</textElement>
								<textFieldExpression><![CDATA["N"]]></textFieldExpression>
							</textField>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="30" height="30" uuid="dde65dc1-a644-4522-9304-71ed8409ad1e"/>
								<textElement textAlignment="Center" verticalAlignment="Middle"/>
								<textFieldExpression><![CDATA[$F{numero}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="57" uuid="637ead82-0995-40f0-8fd5-c0f43a24a1e8">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna2"/>
						<jr:columnHeader style="Table_CH" height="50" rowSpan="1">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="57" height="50" uuid="c3946387-5441-4bc8-97f8-0609aa6e4938"/>
								<textElement textAlignment="Center" verticalAlignment="Middle">
									<font size="9" isBold="true"/>
								</textElement>
								<textFieldExpression><![CDATA["Beneficiario"]]></textFieldExpression>
							</textField>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="57" height="30" uuid="fc570487-9e6c-480e-96c2-5cadb6065ce1"/>
								<textElement textAlignment="Center" verticalAlignment="Middle"/>
								<textFieldExpression><![CDATA[$F{beneficiario}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="59" uuid="45063e9f-62b0-4a73-988b-e235b60375d8">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna3"/>
						<jr:columnHeader style="Table_CH" height="50" rowSpan="1">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="59" height="50" uuid="c38a05cc-9507-4479-8f93-92504e629800"/>
								<textElement textAlignment="Center" verticalAlignment="Middle">
									<font size="9" isBold="true"/>
								</textElement>
								<textFieldExpression><![CDATA["Convenzione n."]]></textFieldExpression>
							</textField>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="59" height="30" uuid="ddfc4297-3951-4690-8fff-8958373c9447"/>
								<textElement textAlignment="Center" verticalAlignment="Middle"/>
								<textFieldExpression><![CDATA[$F{convenzione}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="56" uuid="8d447a30-c669-411a-a833-dcd260d1a8db">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna4"/>
						<jr:columnHeader style="Table_CH" height="50" rowSpan="1">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="56" height="50" uuid="85b8bdd4-3516-4dbb-b05f-e8e12eb3c1e9"/>
								<textElement textAlignment="Center" verticalAlignment="Middle">
									<font size="9" isBold="true"/>
								</textElement>
								<textFieldExpression><![CDATA["CUP"]]></textFieldExpression>
							</textField>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="56" height="30" uuid="936c4d79-4ccf-49e1-b61d-890edbe5b6bc"/>
								<textElement textAlignment="Center" verticalAlignment="Middle"/>
								<textFieldExpression><![CDATA[$F{cup}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="56" uuid="92abe460-a80a-4f44-8f63-b1b1a87c31de">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna5"/>
						<jr:columnHeader style="Table_CH" height="50" rowSpan="1">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="56" height="50" uuid="39cfdba1-8513-494e-8c12-36e568f7a9ea"/>
								<textElement textAlignment="Center" verticalAlignment="Middle">
									<font size="9" isBold="true"/>
								</textElement>
								<textFieldExpression><![CDATA["Decreto di impegno Convenzione"]]></textFieldExpression>
							</textField>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="56" height="30" uuid="a1996893-efe1-4dd5-8e19-2c3721680809"/>
								<textElement textAlignment="Center" verticalAlignment="Middle"/>
								<textFieldExpression><![CDATA[$F{decreto}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="59" uuid="6c9d103e-92d5-42d2-9176-eeb2c083d4f7">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna6"/>
						<jr:columnHeader style="Table_CH" height="50" rowSpan="1">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="59" height="50" uuid="c7883f6e-1406-4b2a-8768-04d74e47a942"/>
								<textElement textAlignment="Center" verticalAlignment="Middle">
									<font size="9" isBold="true"/>
								</textElement>
								<textFieldExpression><![CDATA["Impegno di spesa Convenzione"]]></textFieldExpression>
							</textField>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="59" height="30" uuid="4bc3789f-e2d3-4024-b753-b4daf8822796"/>
								<textElement textAlignment="Center" verticalAlignment="Middle"/>
								<textFieldExpression><![CDATA[$F{impegnoSpesa}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="57" uuid="48074a74-f3af-43af-bc61-981654ebad0f">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna7"/>
						<jr:columnHeader style="Table_CH" height="50" rowSpan="1">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="57" height="50" uuid="654486e4-0100-4d15-9c96-ed032671cfa5"/>
								<textElement textAlignment="Center" verticalAlignment="Middle">
									<font size="9" isBold="true"/>
								</textElement>
								<textFieldExpression><![CDATA["Importo da Convenzione"]]></textFieldExpression>
							</textField>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="57" height="30" uuid="583fd8f2-430e-460f-ab1b-120002894dbc"/>
								<textElement textAlignment="Center" verticalAlignment="Middle"/>
								<textFieldExpression><![CDATA[$F{importoDaConvenzionare}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="57" uuid="d4a93400-0fa5-4a53-8deb-9c8eb4898fb9">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna8"/>
						<jr:columnHeader style="Table_CH" height="50" rowSpan="1">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="57" height="50" uuid="246841f7-da26-4ae6-96b4-a1f1f1b76bc6"/>
								<textElement textAlignment="Center" verticalAlignment="Middle">
									<font size="9" isBold="true"/>
								</textElement>
								<textFieldExpression><![CDATA["Importo da emendamento"]]></textFieldExpression>
							</textField>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="57" height="30" uuid="b2c86fdd-7991-4737-9198-e3926b575aa1"/>
								<textElement textAlignment="Center" verticalAlignment="Middle"/>
								<textFieldExpression><![CDATA[$F{importoDaEmendamento}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="57" uuid="c29162b4-7662-44c0-8d70-d908eaa8ec79">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna9"/>
						<jr:columnHeader style="Table_CH" height="50" rowSpan="1">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="57" height="50" uuid="c58ccf9f-d2f8-4645-9c1b-93ce16bdb3ee"/>
								<textElement textAlignment="Center" verticalAlignment="Middle">
									<font size="9" isBold="true"/>
								</textElement>
								<textFieldExpression><![CDATA["Importo impegno di spesa integrativo"]]></textFieldExpression>
							</textField>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="57" height="30" uuid="cb594041-cd3c-4dfd-9a07-49ddcb22809b"/>
								<textElement textAlignment="Center" verticalAlignment="Middle"/>
								<textFieldExpression><![CDATA[$F{impegnoSpesaIntegrativo}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
				</jr:table>
			</componentElement>
		</band>
		<band height="9">
			<break>
				<reportElement x="0" y="8" width="100" height="1" uuid="d19583f5-0121-4468-8981-87518c745c7c"/>
			</break>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="9ac2d2f0-0b4b-4cb8-8aed-675e8bc9ff28"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Agenzia Nazionale Erasmus+"]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="79a698dd-c408-4870-aeb6-ad62d4daf32c"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Visto, La/Il Funzionario di Amministrazione"]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="50" y="0" width="495" height="13" forecolor="#000000" uuid="e8084d56-f314-4d78-9061-a41086166fa3">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box topPadding="0" leftPadding="0" bottomPadding="0" rightPadding="0"/>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="9" isItalic="true"/>
					<paragraph lineSpacing="1_1_2" lineSpacingSize="1.0" firstLineIndent="0"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{referenteSettore}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="c377a295-3284-4d57-9f9b-e707f89ce2d3"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["La Dirigente del Servizio"]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="195fdd20-8daf-4a5f-93fd-f6ece35c80cf"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Dott.ssa Sara Pagliai"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="c7374aca-90b0-4b5c-8c2f-bc57e728fc54"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Servizio Finanza Pianificazione e Controllo"]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="19069c81-8baf-4a9b-98b1-3466212e7577"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Visto, La/Il Funzionario di Amministrazione"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="5917888b-532d-4fd7-a4e5-aa6d0e2dba02"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["La Dirigente del Servizio"]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="e4f608a8-4363-4c87-8d0c-f03122cb8a33"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Dott.ssa Stefania De Lellis"]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="6849a412-2885-4270-a7bb-cf6bd9b51a84"/>
				<textElement textAlignment="Right">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["IL DIRETTORE GENERALE"]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="9754cff7-5ce7-47da-8fe2-6af60665db03"/>
				<textElement textAlignment="Right">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Flaminio Galli"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15"/>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="c196ed2e-ca39-4c88-a7ac-76b15a52eccf"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Visto di regolarità contabile attestante la copertura finanziaria"]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="74f31156-83bc-4a9c-9ebb-00fc917c5d49"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Il Dirigente del Servizio Finanza Pianificazione e Controllo"]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="d40d89e3-3e80-486c-af63-669b19fe737a"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Dott.ssa Stefania De Lellis"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="18" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="50" y="0" width="495" height="18" forecolor="#000000" uuid="f68bb15e-e96f-4815-bf17-bf5cc8d10723"/>
				<box topPadding="0" leftPadding="0" bottomPadding="0" rightPadding="0"/>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="8"/>
					<paragraph lineSpacing="1_1_2" lineSpacingSize="1.0" firstLineIndent="0"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{copia} ? "La firma autografa è sostituita da indicazione a stampa dei soggetti responsabili ai sensi del D. Lgs. 12/02/93, n. 39, art. 3, c.2. L’originale del documento informatico è stato prodotto e conservato dall’Amministrazione secondo le regole tecniche previste dal D. Lgs. 82/2005." : "Documento informatico firmato digitalmente ai sensi del T.U. 445/2000, del D. Lgs. 82/2005 e rispettive norme collegate, il quale sostituisce il documento cartaceo e la firma autografa."]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="4541e035-3dad-4737-8d40-bafafe9222a5"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{siglaSettore}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="17a0b9d5-5279-4603-bb01-6cb7beebc343"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Dirigente/Funzionario/collaboratore"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="d345c185-cc3c-4d00-a4dc-224c4c9cb5d4"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="9" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Uffici mittenti:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="0" width="495" height="13" uuid="6343820d-df70-4de6-9993-d13914590ff7"/>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="9" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Agenzia Erasmus+ - " + $P{unita}]]></textFieldExpression>
			</textField>
		</band>
	</detail>
	<pageFooter>
		<band height="80" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="595" height="80" uuid="a04d66cb-0ad1-4a67-877f-1be3679c0b7f"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
			<textField>
				<reportElement x="462" y="0" width="100" height="20" forecolor="#006FFF" uuid="e890af1d-4dfa-44fa-81d6-9eb799ac8b08"/>
				<textElement textAlignment="Right"/>
				<textFieldExpression><![CDATA[$V{PAGE_NUMBER}]]></textFieldExpression>
			</textField>
		</band>
	</pageFooter>
</jasperReport>
', '2023-10-27', '2444-12-31', '1a382cf9-1477-44cd-9f5a-f2f320aae435'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('070af1ef-c41f-4b82-9121-f7296ea9877c'::uuid, 'EME_LETTERA_RIFIUTO', 'Template rinuncia emendamento', '
<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="Lettera_rifiuto_richiesta_variazione" pageWidth="595" pageHeight="842" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="7125af94-e84e-462f-8d22-578ca4b7b8cc">
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<parameter name="isBozza" class="java.lang.Boolean">
		<defaultValueExpression><![CDATA[Boolean.FALSE]]></defaultValueExpression>
	</parameter>
	<parameter name="data" class="java.lang.String">
		<defaultValueExpression><![CDATA["gg/mm/aaaa"]]></defaultValueExpression>
	</parameter>
	<parameter name="organizzazione" class="java.lang.String">
		<defaultValueExpression><![CDATA["LegalName dell''Organizzazione"]]></defaultValueExpression>
	</parameter>
	<parameter name="citta" class="java.lang.String">
		<defaultValueExpression><![CDATA["Città dell''Organizzazione"]]></defaultValueExpression>
	</parameter>
	<parameter name="projectCode" class="java.lang.String">
		<defaultValueExpression><![CDATA["project_code"]]></defaultValueExpression>
	</parameter>
	<parameter name="numeroProtocolloRichiesta" class="java.lang.String">
		<defaultValueExpression><![CDATA["numero_protocollo"]]></defaultValueExpression>
	</parameter>
	<parameter name="dataRichiesta" class="java.lang.String">
		<defaultValueExpression><![CDATA["gg/mm/aaaa"]]></defaultValueExpression>
	</parameter>
	<parameter name="listaDatiVariati" class="java.lang.String">
		<defaultValueExpression><![CDATA["lista dati variati (da 1 a n)"]]></defaultValueExpression>
	</parameter>
	<parameter name="motivazioneRifiuto" class="java.lang.String">
		<defaultValueExpression><![CDATA["Inserire la motivazione del rifiuto"]]></defaultValueExpression>
	</parameter>
	<parameter name="ka" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="802">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="80" y="170" width="400" height="400" uuid="72471ca0-ad6b-4207-aea0-df360dd6838f">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="151" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="593" height="151" uuid="f55ed61a-ad71-4122-9c9a-521f45fcdcab">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<imageExpression><![CDATA["images/header_sollecito.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<columnHeader>
		<band height="3"/>
	</columnHeader>
	<detail>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="39">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="37" uuid="a795e7ef-aa3d-40c2-9473-d34ce5cd1c43">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Alla c.a. Rappresentante legale</b>\n" + $P{organizzazione} + "\n" + $P{citta}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="31">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="29" uuid="564f8c39-5926-4f2a-8d38-e99ce009a760">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>OGGETTO: Programma Erasmus+ " + $P{ka} + "\nConvenzione nr.: " + $P{projectCode} + "</b>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="f680321e-a783-4e06-9b81-fc891af760af">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Gentile Rappresentante Legale,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="46" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="44" uuid="6956e338-9f90-40af-ab83-aeec86b8006e">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["A seguito della Vs. comunicazione, ricevuta con ns. prot. " + $P{numeroProtocolloRichiesta} + " del " + $P{dataRichiesta} + ", l''Agenzia Nazionale Erasmus+ INDIRE è spiacente di comunicare il rifiuto della variazione dei seguenti dati del Vs. istituto:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="65" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="70" y="0" width="478" height="63" uuid="7400d514-257b-4f55-8788-3ce0fc4f1aa3">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified" markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{listaDatiVariati}]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="70" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="68" uuid="99f7bdf1-917f-4867-babd-bc17f7a0fbf7">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Motivazione del rifiuto:</b>\n" + $P{motivazioneRifiuto}]]></textFieldExpression>
			</textField>
		</band>
		<band height="35">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="d47caf6b-1641-42ec-8366-e8270a26f4b6">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Cordiali saluti,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="45">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="140" y="0" width="408" height="24" uuid="8d948f09-094a-42ec-9271-8168d0849f6f">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>La Dirigente Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDott.ssa Sara Pagliai\no Funzionaria Amministrativa sua delegata"]]></textFieldExpression>
			</textField>
		</band>
	</detail>
	<pageFooter>
		<band height="149" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="pixel"/>
			<image>
				<reportElement x="0" y="60" width="595" height="89" uuid="dbcc1ac4-ffb2-4609-a07c-b453a656a929"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
		</band>
	</pageFooter>
</jasperReport>
', '2023-10-27', '2444-12-31', 'c45c7e49-98ca-4723-9d98-3f6ff49f6a10'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('6230bb2b-f4a7-4ecf-8256-34ab8273e398'::uuid, 'EME_UNILAT_PV_BONARIA', 'Template emendamento senza firma', '
<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="Modello_Emendamento_PV_bonaria" pageWidth="595" pageHeight="842" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="d96b8c7f-9317-4c0b-9314-e4f009d99876">
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<style name="TitoloSezioneEmendamento" fontName="Arial" fontSize="12" isBold="true" pdfFontName="Helvetica-Bold"/>
	<parameter name="organizzazione" class="java.lang.String"/>
	<parameter name="citta" class="java.lang.String"/>
	<parameter name="ka" class="java.lang.String"/>
	<parameter name="settore" class="java.lang.String"/>
	<parameter name="isBozza" class="java.lang.Boolean"/>
	<parameter name="projectCode" class="java.lang.String"/>
	<parameter name="validazioni" class="java.lang.String"/>
	<parameter name="azioneChiave" class="java.lang.String"/>
	<parameter name="descrizioneItalianoSettore" class="java.lang.String"/>
	<parameter name="numeroProtocolloRichiesta" class="java.lang.String"/>
	<parameter name="dataRichiesta" class="java.lang.String"/>
	<parameter name="data" class="java.lang.String"/>
	<parameter name="projectTitle" class="java.lang.String"/>
	<parameter name="contactPerson" class="java.lang.String"/>
	<parameter name="contattiPrimariPV" class="java.util.List"/>
	<parameter name="contattiStampabiliPV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{contattiPrimariPV} == null || $P{contattiPrimariPV}.isEmpty()
    ? java.util.Objects.toString($P{contactPerson}, "")
    : ((java.util.List<String>) $P{contattiPrimariPV}).stream()
        .filter(nome -> nome != null && !nome.isBlank())
        .collect(java.util.stream.Collectors.joining("\n<b>P.C:</b> "))]]></defaultValueExpression>
	</parameter>
	<parameter name="descrizioniVariazioniPV" class="java.lang.String"/>
	<parameter name="pec" class="java.lang.String"/>
	<parameter name="projectCodes" class="java.lang.String"/>
	<parameter name="hasMultipleProjectCodes" class="java.lang.Boolean"/>
	<parameter name="riferimentoRichiestaPV" class="java.lang.String">
		<parameterDescription><![CDATA[Omette solo le parti assenti del riferimento in bozza. Il backend deve verificare la completezza per la stampa definitiva.]]></parameterDescription>
		<defaultValueExpression><![CDATA[($P{numeroProtocolloRichiesta} != null && !$P{numeroProtocolloRichiesta}.trim().isEmpty() ? ", ricevuta con ns. prot. " + $P{numeroProtocolloRichiesta}.trim() + ($P{dataRichiesta} != null && !$P{dataRichiesta}.trim().isEmpty() ? " del " + $P{dataRichiesta}.trim() : "") : ($P{dataRichiesta} != null && !$P{dataRichiesta}.trim().isEmpty() ? ", ricevuta in data " + $P{dataRichiesta}.trim() : ""))]]></defaultValueExpression>
	</parameter>
	<parameter name="tipiEmendamento" class="java.util.List">
		<parameterDescription><![CDATA[Codici delle variazioni accettate. Usare i cd_sezione delle variazioni incluse. Il nuovo OID appartiene al Cambio Assetto EME_RV_DATI_ORG_ASSETTO_CF. In caso di accorpamento, l OID da mantenere rientra nel dettaglio di EME_RV_DATI_ORG_DENOMINAZIONE.]]></parameterDescription>
		<defaultValueExpression><![CDATA[java.util.Collections.emptyList()]]></defaultValueExpression>
	</parameter>
	<parameter name="dettagliVariazioniPV" class="java.util.Map">
		<parameterDescription><![CDATA[Map<String,String> con un dettaglio HTML per codice, senza titolo o introduzione. Se tutti i dettagli selezionati sono disponibili, il riepilogo validazioni non viene stampato.]]></parameterDescription>
		<defaultValueExpression><![CDATA[java.util.Collections.emptyMap()]]></defaultValueExpression>
	</parameter>
	<parameter name="codiciEmendamentoPV" class="java.util.Set" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} == null ? java.util.Collections.emptySet() : new java.util.HashSet($P{tipiEmendamento})]]></defaultValueExpression>
	</parameter>
	<parameter name="articoloConvenzione" class="java.lang.String">
		<defaultValueExpression><![CDATA["39"]]></defaultValueExpression>
	</parameter>
	<parameter name="titoloProgetto" class="java.lang.String">
		<defaultValueExpression><![CDATA[$P{projectTitle}]]></defaultValueExpression>
	</parameter>
	<parameter name="call" class="java.lang.String"/>
	<parameter name="azione" class="java.lang.String"/>
	<parameter name="dettagliEmendamenti" class="java.util.Map">
		<parameterDescription><![CDATA[Mappa codice tipo -> String con il testo specifico della variazione (markup HTML, come validazioni). Usata per motivazioni, accordi, ripartizione budget e testi interim KA121. Per EME_RV_DATI_ORG_ASSETTO_CF (M04) passare un elenco HTML con le sole voci effettivamente variate e i nuovi valori approvati. I modelli M20A–M20D rinviano ai dati interim forniti dall applicazione: AMEND_BUDGET contiene Q/R (contributi unitari e costi reali/inclusion support), EXP_ADD_GRANT_PROJ contiene T (motivazione della richiesta di contributo aggiuntivo e proroga), AMEND_OTHER_REQ contiene W (altre richieste), RIDUZIONE_BUDGET contiene U/V (importo e motivazione). Nessuna nuova codifica M20 e introdotta dal template.]]></parameterDescription>
		<defaultValueExpression><![CDATA[java.util.Collections.emptyMap()]]></defaultValueExpression>
	</parameter>
	<parameter name="projectStartDate" class="java.lang.String">
		<parameterDescription><![CDATA[Data inizio progetto aggiornata, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="projectEndDate" class="java.lang.String">
		<parameterDescription><![CDATA[Data fine progetto aggiornata, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="projectDurationInMonths" class="java.lang.String">
		<parameterDescription><![CDATA[Durata aggiornata del progetto in mesi.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="progressReportReportingIntervalDateFrom" class="java.lang.String">
		<parameterDescription><![CDATA[Data inizio del primo periodo di riferimento KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="progressReportReportingIntervalDateTo" class="java.lang.String">
		<parameterDescription><![CDATA[Data fine del primo periodo di riferimento KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="progressReportReportingIntervalDateEnd" class="java.lang.String">
		<parameterDescription><![CDATA[Data termine di presentazione del resoconto continuo KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="finalReportPeriodDateFrom" class="java.lang.String">
		<parameterDescription><![CDATA[Data inizio del periodo di riferimento del rapporto finale KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="finalReportPeriodDateTo" class="java.lang.String">
		<parameterDescription><![CDATA[Data fine del periodo di riferimento del rapporto finale KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="finalReportPeriodDateEnd" class="java.lang.String">
		<parameterDescription><![CDATA[Data termine di presentazione del rapporto finale KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="accordoConsortile" class="java.lang.String">
		<parameterDescription><![CDATA[SI / NO, secondo la Convenzione.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="motivazioneDataInizio" class="java.lang.String">
		<parameterDescription><![CDATA[Motivazione del cambio data inizio attività per KA1.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataInizioSospensione" class="java.lang.String">
		<parameterDescription><![CDATA[Data inizio sospensione, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataRipresaAttivita" class="java.lang.String">
		<parameterDescription><![CDATA[Data ripresa attività, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="mesiSospensione" class="java.lang.String">
		<parameterDescription><![CDATA[Numero di mesi di sospensione delle attività.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="contributoStaffUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Contributo giornaliero KA131 in EUR, verificato per la call; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["190,00"]]></defaultValueExpression>
	</parameter>
	<parameter name="contributoStudentiUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Contributo mensile KA131 in EUR, verificato per la call; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["900,00"]]></defaultValueExpression>
	</parameter>
	<parameter name="sostegnoOrganizzativoUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Sostegno organizzativo KA121 in EUR per partecipante; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["500"]]></defaultValueExpression>
	</parameter>
	<parameter name="supportoLinguisticoUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Supporto linguistico KA121 in EUR per partecipante; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["150"]]></defaultValueExpression>
	</parameter>
	<parameter name="supportoLinguisticoAggiuntivoUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Supporto linguistico aggiuntivo KA121 in EUR; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["150"]]></defaultValueExpression>
	</parameter>
	<parameter name="kaNormalizzata" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{ka} != null && !$P{ka}.trim().isEmpty() ? $P{ka} : ($P{azione} != null && !$P{azione}.trim().isEmpty() ? $P{azione} : ($P{projectCode} == null ? "" : $P{projectCode}))).trim().toUpperCase(java.util.Locale.ROOT).replaceAll("^.*?(KA[12][0-9]{0,2})(?:[^0-9].*)?$", "$1")]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA121" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?121(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA131" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?131(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA171" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?171(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA210" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?210(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA220" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?220(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA1" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?1[0-9]{0,2}(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA2" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?2[0-9]{0,2}(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAssetto" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_DATI_ORG_ASSETTO_CF"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaDataInizioAggiornata" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_DATA_INIZIO")
    && $P{projectStartDate} != null && !$P{projectStartDate}.trim().isEmpty()]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSospensione" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_SOSPENSIONE_DURATA_PROGETTO")]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaDatiDurataAggiornati" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSospensione}
    || ($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_PROROGA_DURATA_PROGETTO"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaDatiGenerali" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{isKA121} && $P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_PROROGA")]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA121oKA122" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{isKA121} || java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?122(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="progettiUcrainaPerKa" class="java.util.Map">
		<defaultValueExpression><![CDATA[java.util.Collections.emptyMap()]]></defaultValueExpression>
	</parameter>
	<parameter name="ucrainaPiuKa" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{progettiUcrainaPerKa}.size() > 1]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaUcrainaKA131" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{progettiUcrainaPerKa}.isEmpty() ? $P{isKA131} : $P{progettiUcrainaPerKa}.containsKey("KA131")]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaUcrainaKA121oKA122" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{progettiUcrainaPerKa}.isEmpty() ? $P{isKA121oKA122} : ($P{progettiUcrainaPerKa}.containsKey("KA121") || $P{progettiUcrainaPerKa}.containsKey("KA122"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaUcraina" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_EMENDAMENTO_UCRAINA")
    && ($P{stampaUcrainaKA121oKA122} || $P{stampaUcrainaKA131})]]></defaultValueExpression>
	</parameter>
	<parameter name="dettaglioAssetto" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_DATI_ORG_ASSETTO_CF") instanceof String
    ? (String)$P{dettagliEmendamenti}.get("EME_RV_DATI_ORG_ASSETTO_CF") : ""]]></defaultValueExpression>
	</parameter>
	<parameter name="kaPV" class="java.lang.String" isForPrompting="false">
		<parameterDescription><![CDATA[Azione normalizzata per le sezioni PV.]]></parameterDescription>
		<defaultValueExpression><![CDATA[$P{kaNormalizzata}]]></defaultValueExpression>
	</parameter>
	<parameter name="isRinunciaPartnerPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") && !$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")]]></defaultValueExpression>
	</parameter>
	<parameter name="isSostituzionePartnerPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") && $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")]]></defaultValueExpression>
	</parameter>
	<parameter name="isAggiuntaPartnerPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE") && !$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE")]]></defaultValueExpression>
	</parameter>
	<parameter name="riferimentoConvenzionePartner" class="java.lang.String">
		<parameterDescription><![CDATA[Riferimento completo per M11A/M11B. Default verificato sui modelli KA2 call 2025; per altre call il backend deve passare il riferimento appropriato. Non ripeterlo in validazioni. M11C non usa questo parametro.]]></parameterDescription>
		<defaultValueExpression><![CDATA[($P{projectCode} != null && $P{projectCode}.trim().startsWith("2025-") && ($P{kaPV}.startsWith("KA2") || $P{projectCode}.toUpperCase(java.util.Locale.ROOT).contains("-KA2"))) ? "Convenzione 2025, art. 32.2" : "Convenzione"]]></defaultValueExpression>
	</parameter>
	<parameter name="nuovoRappresentanteLegale" class="java.lang.String">
		<parameterDescription><![CDATA[Titolo nome cognome del rappresentante subentrante M08. Separato dal rappresentanteLegale dell intestazione. Se assente il testo rinvia al dettaglio M08.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="isPartnerPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")]]></defaultValueExpression>
	</parameter>
	<parameter name="dicituraPrecedenteSupportoPV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA["(?i)\\bente(?:\\s|&nbsp;|\\u00a0)+(?:esterno(?:\\s|&nbsp;|\\u00a0)+)?di(?:\\s|&nbsp;|\\u00a0)+supporto\\b"]]></defaultValueExpression>
	</parameter>
	<parameter name="rigaMotivazioneSupportoPV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA["(?im)<tr\\b[^>]*>\\s*<t[dh]\\b[^>]*>\\s*(?:<(?:b|strong|span|i|em|font)\\b[^>]*>\\s*)*Motivazione(?=\\s|&nbsp;|:|<|[-–→]|$)(?:(?!<tr\\b)[\\s\\S])*?</tr\\s*>|<(p|div|li)\\b[^>]*>\\s*(?:<(?:b|strong|span|i|em|font)\\b[^>]*>\\s*)*Motivazione(?=\\s|&nbsp;|:|<|[-–→]|$)(?:(?!<br\\b|</?\\1\\b)[\\s\\S])*?</\\1\\s*>|(?:^|(?<=\\n)|(?<=\\r)|(?<=>))[ \\t]*(?:<(?:b|strong|span|i|em|font)\\b[^>]*>\\s*)*Motivazione(?=\\s|&nbsp;|:|<|[-–→]|$)(?:(?!<br\\b|</(?:p|div|li|td|tr)\\b)[^\\r\\n])*(?:<br\\s*/?>|\\r?\\n|(?=</(?:p|div|li|td|tr)\\b)|$)"]]></defaultValueExpression>
	</parameter>
	<parameter name="dettaglioOrganizzazioneUscentePV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_ENTE_USCENTE") instanceof String
    ? ((String)$P{dettagliVariazioniPV}.get("EME_RV_ENTE_USCENTE")).replaceAll($P{rigaMotivazioneSupportoPV}, "").replaceAll("(?i)\\bente\\s+(uscente|entrante|subentrante)\\b", "Organizzazione di Supporto $1")
        .replaceAll($P{dicituraPrecedenteSupportoPV}, "Organizzazione di Supporto")
    : ""]]></defaultValueExpression>
	</parameter>
	<parameter name="dettaglioOrganizzazioneEntrantePV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_ENTE_ENTRANTE") instanceof String
    ? ((String)$P{dettagliVariazioniPV}.get("EME_RV_ENTE_ENTRANTE")).replaceAll($P{rigaMotivazioneSupportoPV}, "").replaceAll("(?i)\\bente\\s+(uscente|entrante|subentrante)\\b", "Organizzazione di Supporto $1")
        .replaceAll($P{dicituraPrecedenteSupportoPV}, "Organizzazione di Supporto")
    : ""]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioniBonariaPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[!$P{codiciEmendamentoPV}.isEmpty()
    && java.util.Arrays.asList(
        "EME_RV_DATI_ORG_DENOMINAZIONE", "EME_RV_DATI_ORG_INDIRIZZO_SEDE",
        "EME_RV_DATI_ORG_PEC", "EME_RV_DATI_ORG_IBAN", "EME_RV_DATI_ORG_CUP",
        "EME_RV_REFERENTE_RL", "EME_RV_REFERENTE_PC", "EME_RV_REFERENTE_OLS",
        "EME_RV_PARTNER_USCENTE", "EME_RV_PARTNER_ENTRANTE", "EME_RV_ENTE_USCENTE",
        "EME_RV_ENTE_ENTRANTE", "EME_RV_FORZA_MAGGIORE", "EME_RV_DATI_ORG_ASSETTO_CF",
        "EME_RV_KA210_MOTIVAZIONE", "EME_RV_KA210_ACCORDO", "EME_RV_KA220_MOTIVAZIONE",
        "EME_RV_KA220_ACCORDO", "EME_RV_KA220_RIP_BUDGET", "EME_RV_KA121_INT_RIDUZIONE_BUDGET",
        "EME_RV_KA121_INT_AMEND_BUDGET", "EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ", "EME_RV_KA121_INT_AMEND_OTHER_REQ",
        "EME_M14_KA121", "EME_RV_DATA_INIZIO", "EME_RV_PROROGA_DURATA_PROGETTO",
        "EME_RV_SOSPENSIONE_DURATA_PROGETTO", "EME_RV_KA121_INT_AMEND_PROROGA", "EME_RV_EMENDAMENTO_UCRAINA"
    ).containsAll($P{codiciEmendamentoPV})
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_EMENDAMENTO_UCRAINA") || $P{stampaUcraina})
    && (!$P{codiciEmendamentoPV}.contains("EME_M14_KA121") || $P{isKA131})
    && ((!$P{codiciEmendamentoPV}.contains("EME_RV_KA210_MOTIVAZIONE") && !$P{codiciEmendamentoPV}.contains("EME_RV_KA210_ACCORDO")) || $P{isKA210})
    && ((!$P{codiciEmendamentoPV}.contains("EME_RV_KA220_MOTIVAZIONE") && !$P{codiciEmendamentoPV}.contains("EME_RV_KA220_ACCORDO")
        && !$P{codiciEmendamentoPV}.contains("EME_RV_KA220_RIP_BUDGET")) || $P{isKA220})
    && ((!$P{codiciEmendamentoPV}.contains("EME_RV_KA121_INT_AMEND_PROROGA") && !$P{codiciEmendamentoPV}.contains("EME_RV_KA121_INT_RIDUZIONE_BUDGET")
        && !$P{codiciEmendamentoPV}.contains("EME_RV_KA121_INT_AMEND_BUDGET") && !$P{codiciEmendamentoPV}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")
        && !$P{codiciEmendamentoPV}.contains("EME_RV_KA121_INT_AMEND_OTHER_REQ")) || $P{isKA121})
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_DATA_INIZIO") || $P{stampaDataInizioAggiornata})
    && ((!$P{stampaDatiDurataAggiornati} && !$P{stampaDatiGenerali})
        || ($P{projectStartDate} != null && !$P{projectStartDate}.trim().isEmpty()
            && $P{projectEndDate} != null && !$P{projectEndDate}.trim().isEmpty()
            && $P{projectDurationInMonths} != null && !$P{projectDurationInMonths}.trim().isEmpty()
            && $P{accordoConsortile} != null && !$P{accordoConsortile}.trim().isEmpty()))
    && (!$P{stampaSospensione} || ($P{dataInizioSospensione} != null && !$P{dataInizioSospensione}.trim().isEmpty()
        && $P{dataRipresaAttivita} != null && !$P{dataRipresaAttivita}.trim().isEmpty() && $P{mesiSospensione} != null && !$P{mesiSospensione}.trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_DENOMINAZIONE")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_DENOMINAZIONE") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_DENOMINAZIONE")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_INDIRIZZO_SEDE") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_INDIRIZZO_SEDE")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_PEC")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_PEC") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_PEC")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_IBAN")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_IBAN") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_IBAN")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_CUP")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_CUP") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_CUP")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_RL") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_RL")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_PC")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_PC") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_PC")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_OLS")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_OLS") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_OLS")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_PARTNER_USCENTE") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_PARTNER_USCENTE")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_PARTNER_ENTRANTE") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_PARTNER_ENTRANTE")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_ENTE_USCENTE") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_ENTE_USCENTE")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_ENTE_ENTRANTE") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_ENTE_ENTRANTE")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")
        || ($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_FORZA_MAGGIORE") instanceof String
            && !((String)$P{dettagliVariazioniPV}.get("EME_RV_FORZA_MAGGIORE")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_ASSETTO_CF")
        || ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_DATI_ORG_ASSETTO_CF") instanceof String
            && !((String)$P{dettagliEmendamenti}.get("EME_RV_DATI_ORG_ASSETTO_CF")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_KA210_MOTIVAZIONE")
        || ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA210_MOTIVAZIONE") instanceof String
            && !((String)$P{dettagliEmendamenti}.get("EME_RV_KA210_MOTIVAZIONE")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_KA210_ACCORDO")
        || ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA210_ACCORDO") instanceof String
            && !((String)$P{dettagliEmendamenti}.get("EME_RV_KA210_ACCORDO")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_KA220_MOTIVAZIONE")
        || ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA220_MOTIVAZIONE") instanceof String
            && !((String)$P{dettagliEmendamenti}.get("EME_RV_KA220_MOTIVAZIONE")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_KA220_ACCORDO")
        || ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA220_ACCORDO") instanceof String
            && !((String)$P{dettagliEmendamenti}.get("EME_RV_KA220_ACCORDO")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_KA220_RIP_BUDGET")
        || ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA220_RIP_BUDGET") instanceof String
            && !((String)$P{dettagliEmendamenti}.get("EME_RV_KA220_RIP_BUDGET")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_KA121_INT_RIDUZIONE_BUDGET")
        || ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_RIDUZIONE_BUDGET") instanceof String
            && !((String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_RIDUZIONE_BUDGET")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_KA121_INT_AMEND_BUDGET")
        || ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_BUDGET") instanceof String
            && !((String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_BUDGET")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")
        || ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ") instanceof String
            && !((String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")).trim().isEmpty()))
    && (!$P{codiciEmendamentoPV}.contains("EME_RV_KA121_INT_AMEND_OTHER_REQ")
        || ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_OTHER_REQ") instanceof String
            && !((String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_OTHER_REQ")).trim().isEmpty()))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAvvisoAllegatoI" class="java.lang.Boolean">
		<parameterDescription><![CDATA[Per M21 passare Boolean.TRUE per l avviso sulla pubblicazione dell Allegato I nei settori SCH, ADU e HED di KA210 e KA220. Il modello M21 prevede il solo avviso.]]></parameterDescription>
		<defaultValueExpression><![CDATA[Boolean.FALSE]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAvvisoRevisioneAllegatoIPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[Boolean.TRUE.equals($P{stampaAvvisoAllegatoI})
    && ($P{isKA210} || $P{isKA220})
    && ($P{ka} != null && $P{ka}.trim().matches("(?i)KA(210|220)-[A-Z]+")
        ? $P{ka}.trim().matches("(?i)KA(210|220)-(SCH|ADU|HED)")
        : ($P{settore} != null && !$P{settore}.trim().isEmpty()
            ? $P{settore}.trim().matches("(?i)SCH|ADU|HED")
            : $P{projectCode} != null && $P{projectCode}.matches("(?i).*-KA(210|220)-(SCH|ADU|HED)-.*")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAvvisoAllegatoEmendato" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaAvvisoRevisioneAllegatoIPV} || ($P{stampaSezioniBonariaPV} && (($P{isKA2} && $P{isPartnerPV})
    || ($P{isKA210} && ($P{codiciEmendamentoPV}.contains("EME_RV_KA210_MOTIVAZIONE")
        || $P{codiciEmendamentoPV}.contains("EME_RV_KA210_ACCORDO")))
    || ($P{isKA220} && ($P{codiciEmendamentoPV}.contains("EME_RV_KA220_MOTIVAZIONE")
        || $P{codiciEmendamentoPV}.contains("EME_RV_KA220_ACCORDO")
        || $P{codiciEmendamentoPV}.contains("EME_RV_KA220_RIP_BUDGET")))))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAvvisoAllegatoSezioneDG" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{tipiEmendamento} != null && (
        ($P{isKA210} && ($P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE")
            || $P{tipiEmendamento}.contains("EME_RV_KA210_ACCORDO")))
        || ($P{isKA220} && ($P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE")
            || $P{tipiEmendamento}.contains("EME_RV_KA220_ACCORDO")
            || $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")))))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAvvisoAllegatoSezionePartner" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && $P{isKA2} && $P{isPartnerPV}]]></defaultValueExpression>
	</parameter>
	<parameter name="dlAzioneChiave" class="java.lang.String"/>
	<parameter name="stampaSezioneAttivitaPartner" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{tipiEmendamento} != null && ($P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE") || $P{tipiEmendamento}.contains("EME_RV_KA210_ACCORDO")) && $P{isKA210}))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneWorkPackage" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{tipiEmendamento} != null && ($P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE") || $P{tipiEmendamento}.contains("EME_RV_KA220_ACCORDO") || $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220}))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneTrasferimentoBudget" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_M14_KA121") && $P{isKA131})]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneDataInizio" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{stampaDataInizioAggiornata} || ($P{isKA1} && $P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_DATA_INIZIO")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneAssetto" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{stampaAssetto} && !$P{dettaglioAssetto}.trim().isEmpty())]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaTitoloProrogaInterim" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_PROROGA")) && $P{isKA121}))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneProroga" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaTitoloProrogaInterim} || ($P{stampaSezioniBonariaPV} && ($P{stampaDatiDurataAggiornati} || $P{stampaDatiGenerali})
    && (!$P{stampaSospensione} || $P{stampaDatiGenerali} || $P{codiciEmendamentoPV}.contains("EME_RV_PROROGA_DURATA_PROGETTO")))
    || ($P{stampaSezioniBonariaPV} && ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_PROROGA_DURATA_PROGETTO")) && $P{isKA171})))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneSospensione" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && $P{stampaSospensione}]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneRiduzioneBudget" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_RIDUZIONE_BUDGET")) && $P{isKA121}))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneContributoAggiuntivo" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_BUDGET")) && $P{isKA121}))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneUcraina" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{stampaUcraina})]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneDenominazione" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_DENOMINAZIONE")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneSedeLegale" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezionePEC" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_PEC")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneCoordinateBancarie" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_IBAN")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneCUP" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_CUP")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneRappresentanteLegale" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezionePartner" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneOrganizzazioniSupporto" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneForzaMaggiore" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneRevisioneAllegato" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[(($P{stampaAvvisoAllegatoEmendato}) && !$P{stampaAvvisoAllegatoSezioneDG} && !$P{stampaAvvisoAllegatoSezionePartner}) && $P{codiciEmendamentoPV}.isEmpty()]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezionePersonaContatto" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_PC")
    && $P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_PC") instanceof String
    && !((String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_PC")).trim().isEmpty())]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneReferenteOLS" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_OLS")
    && $P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_OLS") instanceof String
    && !((String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_OLS")).trim().isEmpty())]]></defaultValueExpression>
	</parameter>
	<parameter name="sezioniEmendamentoStampate" class="java.util.List" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.stream.Stream.of(
    $P{stampaSezioneAttivitaPartner} ? "AttivitaPartner" : null,
    $P{stampaSezioneWorkPackage} ? "WorkPackage" : null,
    $P{stampaSezioneTrasferimentoBudget} ? "TrasferimentoBudget" : null,
    $P{stampaSezioneDataInizio} ? "DataInizio" : null,
    $P{stampaSezioneAssetto} ? "Assetto" : null,
    $P{stampaSezioneProroga} ? "Proroga" : null,
    $P{stampaSezioneSospensione} ? "Sospensione" : null,
    $P{stampaSezioneRiduzioneBudget} ? "RiduzioneBudget" : null,
    $P{stampaSezioneContributoAggiuntivo} ? "ContributoAggiuntivo" : null,
    $P{stampaSezioneUcraina} ? "Ucraina" : null,
    $P{stampaSezioneDenominazione} ? "Denominazione" : null,
    $P{stampaSezioneSedeLegale} ? "SedeLegale" : null,
    $P{stampaSezionePEC} ? "PEC" : null,
    $P{stampaSezioneCoordinateBancarie} ? "CoordinateBancarie" : null,
    $P{stampaSezioneCUP} ? "CUP" : null,
    $P{stampaSezioneRappresentanteLegale} ? "RappresentanteLegale" : null,
    $P{stampaSezionePartner} ? "Partner" : null,
    $P{stampaSezioneOrganizzazioniSupporto} ? "OrganizzazioniSupporto" : null,
    $P{stampaSezioneForzaMaggiore} ? "ForzaMaggiore" : null,
    $P{stampaSezioneRevisioneAllegato} ? "RevisioneAllegato" : null,
    $P{stampaSezionePersonaContatto} ? "PersonaContatto" : null,
    $P{stampaSezioneReferenteOLS} ? "ReferenteOLS" : null
).filter(java.util.Objects::nonNull).collect(java.util.stream.Collectors.toList())]]></defaultValueExpression>
	</parameter>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="802">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="80" y="170" width="400" height="400" uuid="96a6a5a9-5f59-487e-b10c-8a3170c7df66">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="151" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="593" height="151" uuid="97e74663-f946-40b3-bb0b-2a4ac7a5a01a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<imageExpression><![CDATA["images/header_sollecito.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<columnHeader>
		<band height="3"/>
	</columnHeader>
	<detail>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="13">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="acb66cf1-f634-49b7-adb4-b1436effc11f">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="12" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Alla c.a. Rappresentante Legale</b>\n" + $P{organizzazione} + "\n" + $P{citta} + "\n<b>PEC:</b> " + $P{pec}  + ($P{contattiStampabiliPV}.isBlank() ? "" : "\n<b>P.C:</b> " + $P{contattiStampabiliPV})]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="af6f869b-3d30-459b-9038-1252740c8df0">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="styled">
					<font fontName="Arial" size="12" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["OGGETTO: Programma Erasmus+"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{descrizioniVariazioniPV} != null && !$P{descrizioniVariazioniPV}.isBlank()]]></printWhenExpression>
			<staticText>
				<reportElement x="53" y="0" width="57" height="15" uuid="0cf8cc75-7e43-4065-95c3-8d5183ae55f6"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<text><![CDATA[Variazioni:]]></text>
			</staticText>
			<textField textAdjust="StretchHeight">
				<reportElement x="118" y="0" width="430" height="15" uuid="7c54a51c-b673-4a7f-9094-7369340632d2"/>
				<textElement markup="styled">
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{descrizioniVariazioniPV}]]></textFieldExpression>
			</textField>
		</band>
		<band height="30">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="807f86e1-1e82-40f4-8296-15a4e462d477">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="12" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Gentile Rappresentante Legale,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="15" uuid="4b7f3af9-91ea-4e34-9976-fa6aadcc6261">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["A seguito della Vs. comunicazione" + $P{riferimentoRichiestaPV} + ", l’Agenzia Nazionale Erasmus+ INDIRE prende atto della variazione dei seguenti dati della Vs. Organizzazione:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneAttivitaPartner}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="56aedb24-3d2f-4eb6-abaf-c70fa19d75bc"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="3a57b3de-f63c-4abe-8992-34ee608c0587"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("AttivitaPartner") + 1) + " – "
    : "") + ("Ridistribuzione delle attività tra i partner")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="5e16a84d-ee53-4b16-ac02-3f2cddd92fa5">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["ai sensi della Convenzione, la seguente modifica è parte integrante della Convenzione:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="37" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE")) && $P{isKA210}))]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="24" isRemoveLineWhenBlank="true" uuid="b0ede3a4-4346-44e9-b1db-fd93c6c38eba">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE")) && $P{isKA210})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="24" uuid="8a60ac04-94d8-4c60-9fa5-55b33116a360">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["Motivazione della ridistribuzione delle attività tra i partner"]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE")) && $P{isKA210}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA210_MOTIVAZIONE") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA210_MOTIVAZIONE")).trim().isEmpty()))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="e68f4106-c989-515a-93a5-fc0730a87916"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA210_MOTIVAZIONE")]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{tipiEmendamento} != null && ($P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE") || $P{tipiEmendamento}.contains("EME_RV_KA210_ACCORDO")) && $P{isKA210}))]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="2ecb04bf-a5f8-45db-a56b-dc97195dc839">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Allegato I - Attività"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA210_ACCORDO")) && $P{isKA210}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA210_ACCORDO") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA210_ACCORDO")).trim().isEmpty())))]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="ae47f922-e58a-44bd-b259-71dde5726e15">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="html">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA210_ACCORDO")]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneWorkPackage}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="dfe0df56-1d76-4afe-a6f5-b7b43098477d"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="47b4354e-2edf-435c-b8f6-bb89b57bbf95"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("WorkPackage") + 1) + " – "
    : "") + ("Variazione delle attività e del budget tra Work Package")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="abb8873d-a2aa-4ce7-a766-79703c523459">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["ai sensi della Convenzione, la seguente modifica è parte integrante della Convenzione:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="27" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE")) && $P{isKA220}))]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="14" isRemoveLineWhenBlank="true" uuid="205386b7-a954-4351-9fb8-5507433877d9">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE")) && $P{isKA220})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="14" uuid="84987e6c-a079-4f64-9aa0-eed2070ddab8">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["Motivazione della variazione delle attività e del budget"]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE")) && $P{isKA220}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA220_MOTIVAZIONE") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA220_MOTIVAZIONE")).trim().isEmpty()))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="3d7550c6-5563-51a4-b303-900d57ac06be"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA220_MOTIVAZIONE")]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{tipiEmendamento} != null && ($P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE") || $P{tipiEmendamento}.contains("EME_RV_KA220_ACCORDO") || $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220}))]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="d02e34d8-04e8-4379-b0f5-ba25b84a35ec">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Allegato I - Work Package"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_ACCORDO")) && $P{isKA220}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA220_ACCORDO") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA220_ACCORDO")).trim().isEmpty())))]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="3fe48b7b-c0b5-4d92-b75b-58d445c4f860">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="html">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA220_ACCORDO")]]></textFieldExpression>
			</textField>
		</band>
		<band height="55" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220}))]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="16" isRemoveLineWhenBlank="true" uuid="ef999362-2c3e-4e08-b733-b43b543aa5f8">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="16" uuid="ccb36dca-1e0d-4b2b-b157-c8eb58ed94f3">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["Ripartizione del budget tra Work Package"]]></textFieldExpression>
				</textField>
			</frame>
			<frame>
				<reportElement positionType="Float" x="0" y="42" width="595" height="13" isRemoveLineWhenBlank="true" uuid="dab546c0-c9fe-4c99-8232-955df805b588">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA220_RIP_BUDGET") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA220_RIP_BUDGET")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="15d65097-ecfe-4e59-bc61-a6aee29c3185">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA220_RIP_BUDGET")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaAvvisoAllegatoSezioneDG}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="c74a6cc8-b47d-5f7d-a738-a3d2ca9e1b92">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Si informa inoltre che a partire da oggi l''Allegato I emendato è disponibile sulla piattaforma myErasmus nella sezione Dossier Progetti nel tab Risorse Utili,  per la Convenzione Cod. Prog. " + $P{projectCode} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneTrasferimentoBudget}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="22eea5ad-e0c3-4d38-92de-005b856279ac"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="00cbea22-2ffb-4640-bd06-f2224b65e2ab"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("TrasferimentoBudget") + 1) + " – "
    : "") + ("Trasferimento di budget per i programmi intensivi misti")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="1f35e861-5378-441d-8239-2e81612b9f3c">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Ai sensi dell’Articolo 5.5 (Flessibilità di budget) della Convenzione e della Sezione 2 (Flessibilità di budget) dell’Allegato 5 (Norme specifiche), l’autorizzazione al trasferimento di budget dalla categoria di budget della “mobilità degli studenti ai fini di studio” alla categoria di budget “Supporto organizzativo per i programmi intensivi misti” come riportato nell’Allegato 1 al presente Emendamento."]]></textFieldExpression>
			</textField>
		</band>
		<band height="94" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneDataInizio}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="4cb042d8-d97d-44ae-b80b-16fdbc145320"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="6752b5dc-9304-4dd2-aacf-cde14b8e7905"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("DataInizio") + 1) + " – "
    : "") + ("Cambio data inizio attività")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="14" isRemoveLineWhenBlank="true" uuid="760139c3-d510-570f-b9ec-7728e7476a3c">
					<printWhenExpression><![CDATA[($P{stampaDataInizioAggiornata} || ($P{motivazioneDataInizio} != null && !$P{motivazioneDataInizio}.trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["ai sensi della Convenzione, la seguente modifica è parte integrante della Convenzione:"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="80" width="495" height="14" isRemoveLineWhenBlank="true" uuid="210a8ff8-8a65-593f-8df4-f79ec5bdf3c2">
					<printWhenExpression><![CDATA[($P{stampaDataInizioAggiornata} || ($P{motivazioneDataInizio} != null && !$P{motivazioneDataInizio}.trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<ul>"
    + ($P{motivazioneDataInizio} == null || $P{motivazioneDataInizio}.trim().isEmpty() ? "" : "<li><b>Motivazione:</b> " + $P{motivazioneDataInizio}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{projectStartDate} == null || $P{projectStartDate}.trim().isEmpty() ? "" : "<li><b>Data di inizio del progetto:</b> " + $P{projectStartDate}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + "</ul>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="92" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneAssetto}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="7533215f-145c-4f3d-8339-77863a572c9b"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="de9500fb-7a97-4309-9aa0-cf904ca55991"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Assetto") + 1) + " – "
    : "") + ("Cambio di assetto dell’organizzazione")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="c0ab379b-87ad-467f-8a11-3a8b13f8da9a"/>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["ai sensi della Convenzione, la seguente modifica è parte integrante della Convenzione:"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="79" width="495" height="13" uuid="fb963150-985c-4f10-91fa-32f2167c8fea"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettaglioAssetto}]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Stretch">
			<printWhenExpression><![CDATA[($P{stampaSezioniBonariaPV} && ($P{stampaDatiDurataAggiornati} || $P{stampaDatiGenerali})) || $P{stampaTitoloProrogaInterim}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="2b32dd5c-9e0f-49ae-a1c4-542b782b1ac4"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="b902a4e4-1cdc-4394-8853-a3efeac1030e"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf($P{stampaSezioneProroga} ? "Proroga" : "Sospensione") + 1) + " – "
    : "") + ($P{stampaSezioneProroga} ? ($P{stampaTitoloProrogaInterim} ? "Proroga, prolungamento a 24 mesi della durata del Progetto" : "Proroga della durata del progetto") : "Sospensione della durata del progetto")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{stampaDatiDurataAggiornati} || $P{stampaDatiGenerali})]]></printWhenExpression>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[(($P{stampaDataInizioAggiornata} || $P{stampaDatiDurataAggiornati}) ? "ai sensi della Convenzione" : "ai sensi dell’<b>art. " + $P{articoloConvenzione} + "</b>")
    + ", la seguente modifica è parte integrante della Convenzione:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="27" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneSospensione} && !$P{stampaSezioneProroga}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="14" uuid="fa94f7e1-43ee-5b85-9a67-42c8a4c7e101"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<ul>"
    + ($P{dataInizioSospensione} == null || $P{dataInizioSospensione}.trim().isEmpty() ? "" : "<li><b>Data inizio sospensione:</b> " + $P{dataInizioSospensione}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{dataRipresaAttivita} == null || $P{dataRipresaAttivita}.trim().isEmpty() ? "" : "<li><b>Data ripresa attività:</b> " + $P{dataRipresaAttivita}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{mesiSospensione} == null || $P{mesiSospensione}.trim().isEmpty() ? "" : "<li><b>Numero di mesi sospensione attività:</b> " + $P{mesiSospensione}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + "</ul>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="63" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{stampaDatiGenerali})]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="24" isRemoveLineWhenBlank="true" uuid="565e28a7-f665-4aa2-bd55-6863a368a4f2">
					<printWhenExpression><![CDATA[$P{stampaDatiGenerali}]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="24" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["1. Dati generali aggiornati - Prolungamento a 24 mesi"]]></textFieldExpression>
				</textField>
			</frame>
			<frame>
				<reportElement positionType="Float" x="0" y="50" width="595" height="13" isRemoveLineWhenBlank="true" uuid="5396c10c-50c8-42f9-a23d-b133737cedea">
					<printWhenExpression><![CDATA[$P{stampaDatiGenerali}]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="13" uuid="397b30c5-7c17-4a2d-8c5d-5b2bca6ecbff">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["Sintesi del progetto (se applicabile cfr. allegato1)"]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="a561367a-7aa2-410e-b4c8-0b167920355e">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Codice del progetto: " + $P{projectCode}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="2" width="495" height="13" uuid="624e887d-176a-4c12-b8f3-e19f0790e071">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Titolo del progetto: " + $P{titoloProgetto}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="2" width="495" height="13" uuid="93916556-cee5-41a7-8c7c-d1a3765bf599">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Call: ERASMUS+ " + $P{call}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="2" width="495" height="13" uuid="86c964cf-8188-4e9c-8a23-bd95ea2a899d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tipo di azione: " + $P{azione}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="2" width="495" height="13" uuid="0a98f5b6-9192-4554-8321-80a353d2189a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Amministrazione erogatrice: Agenzia nazionale Erasmus+ INDIRE IT02"]]></textFieldExpression>
			</textField>
		</band>
		<band height="27" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ($P{stampaDatiDurataAggiornati} || $P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="14" uuid="ae77bee5-02c6-5bb1-9bb6-dac7d23fbafb"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<ul>"
    + ($P{stampaDataInizioAggiornata} ? "" : ($P{projectStartDate} == null || $P{projectStartDate}.trim().isEmpty() ? "" : "<li><b>Data di inizio del progetto:</b> " + $P{projectStartDate}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>"))
    + ($P{projectEndDate} == null || $P{projectEndDate}.trim().isEmpty() ? "" : "<li><b>Data fine progetto:</b> " + $P{projectEndDate}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{projectDurationInMonths} == null || $P{projectDurationInMonths}.trim().isEmpty() ? "" : "<li><b>Durata del progetto in mesi:</b> " + $P{projectDurationInMonths}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{accordoConsortile} == null || $P{accordoConsortile}.trim().isEmpty() ? "" : "<li><b>Accordo consortile:</b> " + $P{accordoConsortile}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + "</ul>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="358" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_PROROGA_DURATA_PROGETTO")) && $P{isKA171}))]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="af7bb0e9-c822-4142-8e40-c81548594d1a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["4.2 Rapporto periodico e pagamenti"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="28" width="495" height="13" uuid="57ba6162-83ff-450f-b039-694bc2af80f7">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Calendario dei rapporti periodici e dei pagamenti (articoli 21 e 22)"]]></textFieldExpression>
			</textField>
			<staticText>
				<reportElement mode="Opaque" x="56" y="43" width="352" height="20" backcolor="#C7BBBB" uuid="9d3d2098-fdb7-4a1b-b1fe-c43ea9f97326">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Rapporti]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="408" y="43" width="140" height="20" backcolor="#C7BBBB" uuid="6d2ce980-f057-498f-ac60-a0270a8e04e4">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Pagamenti]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="56" y="63" width="199" height="35" backcolor="#C7BBBB" uuid="627e3f32-65d3-425b-ad63-94582c473615">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Periodi di riferimento]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="255" y="63" width="76" height="35" backcolor="#C7BBBB" uuid="78eebfc2-603a-49b8-bd72-e7c1644b4ffb">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Tipo]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="331" y="63" width="77" height="35" backcolor="#C7BBBB" uuid="65ce221b-8576-4293-949d-49bb9046ed81">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Termine]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="408" y="63" width="71" height="35" backcolor="#C7BBBB" uuid="a44d2079-74ec-4b4c-a5b7-04228e7e1322">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Tipo]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="479" y="63" width="69" height="35" backcolor="#C7BBBB" uuid="408c0a51-ac94-42cc-a951-e8ce4aba6c24">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Scadenza (termine di pagamento)]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="56" y="98" width="26" height="20" backcolor="#C7BBBB" uuid="d0f4e5f9-c725-4788-a487-bbbe8efc3589">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[PR n.]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="82" y="98" width="88" height="20" backcolor="#C7BBBB" uuid="b95fc663-9ceb-4abe-a08b-c8fffc7e8e26">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[da (data)]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="170" y="98" width="85" height="20" backcolor="#C7BBBB" uuid="d8535b68-f25c-44d2-9b25-2471455530db">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[a (data)]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="255" y="98" width="76" height="20" backcolor="#C7BBBB" uuid="01c5f08e-b524-45f0-988b-ff015da1caae">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="331" y="98" width="77" height="20" backcolor="#C7BBBB" uuid="e595821e-3686-486d-bda1-72e6cf5af85a">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="408" y="98" width="71" height="20" backcolor="#C7BBBB" uuid="a8fb6549-8333-47ec-b68b-07c6e8d56c18">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="479" y="98" width="69" height="20" backcolor="#C7BBBB" uuid="7173711b-ffa4-48f9-bc64-98b3511620d5">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<staticText>
				<reportElement x="56" y="118" width="352" height="110" uuid="4d4f9c94-2eab-40eb-ba81-b51a19c14c22">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<textField>
				<reportElement x="408" y="118" width="71" height="110" uuid="7779f288-1149-4f5c-bf3b-fc5ada7640ce"/>
				<box>
					<topPen lineWidth="0.25"/>
					<bottomPen lineWidth="0.25"/>
					<rightPen lineWidth="0.25"/>
				</box>
				<textElement verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Prefinanziamento"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="479" y="118" width="69" height="110" uuid="ae29a354-3a9e-44cf-b17a-52cf3106fd50">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["30 giorni"+" \n"
+"dall''entrata in vigore della convenzione"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="56" y="228" width="26" height="65" uuid="cd5d860f-3350-42e1-adce-1a70f6d7e832">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["1"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="82" y="228" width="88" height="65" uuid="f569da82-49c5-421d-be39-c90663f668eb">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{progressReportReportingIntervalDateFrom}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="170" y="228" width="85" height="65" uuid="064d3d13-7cb7-46b0-b7eb-afe0449b0c8e">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{progressReportReportingIntervalDateTo}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="255" y="228" width="76" height="65" uuid="a5869dcc-49ab-463e-b92f-e42007c9408c">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Progress"
+"\nReport"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="331" y="228" width="77" height="65" uuid="44b3e0ef-2f6a-463b-bf16-995a85502d38">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["30 giorni dopo la fine del periodo di riferimento\n"+$P{progressReportReportingIntervalDateEnd}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="408" y="228" width="71" height="65" uuid="4a3f000e-092b-4376-a0e8-aa8647cf4111">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["N/A"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="479" y="228" width="69" height="65" uuid="ba7bd730-5da8-4beb-bdf9-e7e1627ef549">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["N/A"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="56" y="293" width="26" height="65" uuid="43181f09-86be-43dd-9554-08f797e3a60a">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["2"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="82" y="293" width="88" height="65" uuid="015291c1-85b1-4db5-a65c-dabdb0ae3d47">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{finalReportPeriodDateFrom}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="170" y="293" width="85" height="65" uuid="619c0b8f-cfc1-4f71-953c-56f85bfff6d9">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{finalReportPeriodDateTo}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="255" y="293" width="76" height="65" uuid="5c2663d4-d510-4f9e-9b12-3301e54c3cbb">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Rapporto "
+"\nFinale"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="331" y="293" width="77" height="65" uuid="33f6f5eb-f336-45c2-93e7-eb5b705f9f55">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["60 giorni dopo la fine del periodo di riferimento\n"+$P{finalReportPeriodDateEnd}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="408" y="293" width="71" height="65" uuid="c6d6c088-77d0-42fb-9f54-33c7bb3977c4">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Saldo"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="479" y="293" width="69" height="65" uuid="b1724dac-db82-426a-997d-4e17c9e56e1e">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["60 giorni dal ricevimento del Rapporto finale"]]></textFieldExpression>
			</textField>
		</band>
		<band height="63" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{stampaSezioniBonariaPV} && ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}))) && $P{stampaTitoloProrogaInterim}]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="24" isRemoveLineWhenBlank="true" uuid="7e35fb46-a95d-41e5-a5cb-33ecd3b4143d">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="24" uuid="a0555d43-9e5d-4124-872c-d5d51f4afd6e">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["KA121 - Motivazione della richiesta di contributo aggiuntivo e proroga"]]></textFieldExpression>
				</textField>
			</frame>
			<frame>
				<reportElement positionType="Float" x="0" y="50" width="595" height="13" isRemoveLineWhenBlank="true" uuid="b6ab33ca-e018-44f3-a981-51188f917dc8">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="da33d599-9c30-4df7-90c8-4dff35eb0478">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="67" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneSospensione} && $P{stampaSezioneProroga}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="1c6e77ae-efd7-442a-91ac-6199fed3f91b"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="6db3c409-8612-4c62-8bfc-9568c2c6dc4a"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Sospensione") + 1) + " – "
    : "") + ("Sospensione della durata del progetto")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="14" uuid="51a64a9c-4bb9-498d-b44c-3c60d86f0f79"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<ul>"
    + ($P{dataInizioSospensione} == null || $P{dataInizioSospensione}.trim().isEmpty() ? "" : "<li><b>Data inizio sospensione:</b> " + $P{dataInizioSospensione}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{dataRipresaAttivita} == null || $P{dataRipresaAttivita}.trim().isEmpty() ? "" : "<li><b>Data ripresa attività:</b> " + $P{dataRipresaAttivita}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{mesiSospensione} == null || $P{mesiSospensione}.trim().isEmpty() ? "" : "<li><b>Numero di mesi sospensione attività:</b> " + $P{mesiSospensione}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + "</ul>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneRiduzioneBudget}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="78147b80-dfc7-460c-8dd5-071710bcc76c"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="569fe37a-3c47-486f-b495-62b8ef233097"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("RiduzioneBudget") + 1) + " – "
    : "") + ("KA121 - Riduzione budget")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="dceaef36-a753-4981-813e-a3a1d73cd82b">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_RIDUZIONE_BUDGET")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_RIDUZIONE_BUDGET") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_RIDUZIONE_BUDGET")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="a5de2ba0-202e-47da-9f1a-845bc79a2b29">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_RIDUZIONE_BUDGET")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="66" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneContributoAggiuntivo}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="8486b919-e17c-492d-905d-450553fd3a48"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="58a0c350-0283-4784-8840-627f0dc57ad2"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("ContributoAggiuntivo") + 1) + " – "
    : "") + ("KA121 - Contributo aggiuntivo")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="c815e02e-6064-40be-b4a2-8a092f53d6ce">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_BUDGET")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_BUDGET") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_BUDGET")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="fc7dfbef-1ff0-40de-ab4c-ae4d4be4ce31">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_BUDGET")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="63" splitType="Prevent">
			<printWhenExpression><![CDATA[(($P{stampaSezioniBonariaPV} && ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}))) && !$P{stampaTitoloProrogaInterim}) && $P{stampaSezioneContributoAggiuntivo}]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="24" isRemoveLineWhenBlank="true" uuid="2ffdc9c3-36e5-4b98-b3e0-b692d9a3e385">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="24" uuid="da56fcdd-e900-45d0-91c6-2f01ea414512">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["KA121 - Motivazione della richiesta di contributo aggiuntivo e proroga"]]></textFieldExpression>
				</textField>
			</frame>
			<frame>
				<reportElement positionType="Float" x="0" y="50" width="595" height="13" isRemoveLineWhenBlank="true" uuid="1b18a9da-6903-4fde-aaef-fdd0cd16644e">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="2fc4c1d4-2e2d-4ebe-8b00-48f0f6df679c">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="66" splitType="Stretch">
			<printWhenExpression><![CDATA[(($P{stampaSezioniBonariaPV} && ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}))) && !$P{stampaTitoloProrogaInterim}) && !$P{stampaSezioneContributoAggiuntivo}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="282edf68-5f8d-4496-8ad1-11a76b8b5292"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="839bc58c-8537-4e93-8ab8-d686666ea7ad"/>
				<textFieldExpression><![CDATA["KA121 - Motivazione della richiesta di contributo aggiuntivo e proroga"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="853fa616-5e0e-4f1a-8483-ae39ece4f888">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="558eb67c-d466-4661-aa65-ee7e3f8ecd6d">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="66" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && ((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_OTHER_REQ")) && $P{isKA121}))]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="f72723c7-8408-4b6b-8796-202bd766c1bc"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="7c98f316-db61-4065-b4a3-5c455d00af19"/>
				<textFieldExpression><![CDATA["KA121 - Altre richieste"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="4c98bc35-a10d-4a3a-8d95-b4e62a398365">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_OTHER_REQ")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_OTHER_REQ") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_OTHER_REQ")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="45f95e96-97c9-497d-a453-acfea95b02d6">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_OTHER_REQ")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="49" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="67c52920-af1d-4e14-82ad-bffa472a3f2d"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="d71c24be-96d6-4efe-9a3e-9982be3d2ebb"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Ucraina") + 1) + " – "
    : "") + ("Emendamento Ucraina")]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{progettiUcrainaPerKa}.containsKey("KA131") && ($P{ucrainaPiuKa} || ((java.util.List) $P{progettiUcrainaPerKa}.get("KA131")).size() > 1)]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="28" uuid="02a83a55-a7e0-4a6d-b803-8d331c2e3a83"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{ucrainaPiuKa} ? "<b>KA131</b>" : "<b>Valido per i seguenti progetti:</b>") + "\n" + net.sf.jasperreports.engine.util.JRStringUtil.xmlEncode(String.join("\n", (java.util.List) $P{progettiUcrainaPerKa}.get("KA131")))]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="13" uuid="c3b87926-1d3f-45b5-b32a-af50c77343d5"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 1"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="28" width="495" height="13" uuid="d67a219c-bad7-41f7-9592-39cfe0be13a6"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["L’Allegato 3 (Importi applicabili), Sezione 2 (Supporto individuale per le mobilità fisiche), viene integrato come segue:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="113" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="15" uuid="d1c1b6cb-e8aa-4f9f-914c-ee8724180dba">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Mobilità Staff incoming"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement x="53" y="41" width="495" height="72" uuid="649676db-3db3-458b-89c5-23d8cd29b968"/>
				<staticText>
					<reportElement x="0" y="0" width="247" height="48" uuid="1f861a63-83d9-4702-8526-8abe6b64e05f"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Paese ospitante]]></text>
				</staticText>
				<staticText>
					<reportElement x="247" y="0" width="248" height="24" uuid="f4b8d7a1-89f2-46ab-935b-ba05e4d3d47c"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Partecipante dall’Ucraina]]></text>
				</staticText>
				<staticText>
					<reportElement x="247" y="24" width="248" height="24" uuid="2c288ebc-b4cd-4aa6-98dc-e399ac973f39"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Contributo unitario al giorno]]></text>
				</staticText>
				<staticText>
					<reportElement x="0" y="48" width="247" height="24" uuid="847422ec-7981-493e-8793-5ced4e348fb1"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<text><![CDATA[Italia]]></text>
				</staticText>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="247" y="48" width="248" height="24" uuid="0cd74f36-6954-4fa9-9174-160aa068e978"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA["€ " + ($P{contributoStaffUcraina} == null ? "" : $P{contributoStaffUcraina})]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="128" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="30" uuid="ea8597af-c7f5-4dee-abe9-459685928a8c">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Mobilità Studenti (contributo unitario mensile per mobilità incoming di lunga durata per studio e traineeship)"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement x="53" y="56" width="495" height="72" uuid="2cc39ed2-4bbc-4935-8700-cb593eabc932"/>
				<staticText>
					<reportElement x="0" y="0" width="247" height="48" uuid="4158ad2a-3caa-4341-8d19-eed5dc2519ec"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Paese ospitante]]></text>
				</staticText>
				<staticText>
					<reportElement x="247" y="0" width="248" height="24" uuid="c952aa0c-5469-4803-93e5-d4f94847775d"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Partecipante dall’Ucraina]]></text>
				</staticText>
				<staticText>
					<reportElement x="247" y="24" width="248" height="24" uuid="ef06bace-f2c9-4ca5-af19-12468e6ac41d"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Contributo unitario mensile]]></text>
				</staticText>
				<staticText>
					<reportElement x="0" y="48" width="247" height="24" uuid="6117b7b4-dae6-4aab-bcfe-276b130af1e7"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<text><![CDATA[Italia]]></text>
				</staticText>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="247" y="48" width="248" height="24" uuid="0d846e07-a141-4b3c-9232-1c92842b2f68"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA["€ " + ($P{contributoStudentiUcraina} == null ? "" : $P{contributoStudentiUcraina})]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="0e64dd8f-0904-4365-a271-628633265313">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tutti gli studenti e i neolaureati ucraini potranno beneficiare del contributo aggiuntivo al supporto individuale per minori opportunità."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="26515da2-3415-4e66-8f7d-c48c24b4ec0e">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Mobilità Studenti (mobilità incoming di breve durata per studio e traineeship)"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="3fdfb51c-4ea9-42d2-bfee-43936bd52f39">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tutti gli studenti e i neolaureati potranno beneficiare del contributo aggiuntivo al supporto individuale per minori opportunità."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="61f22afc-b922-425a-bbf7-f72527a43c27">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 2"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="4c1300a5-9e7b-4454-baa8-73950b4441af">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Per le categorie di budget non citate nel presente Emendamento, i contributi unitari stabiliti nell’Allegato 3 (Importi applicabili), saranno ugualmente applicati alle attività di mobilità incoming dei partecipanti provenienti dall’Ucraina."]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{progettiUcrainaPerKa}.containsKey("KA121") && ($P{ucrainaPiuKa} || ((java.util.List) $P{progettiUcrainaPerKa}.get("KA121")).size() > 1)]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="28" uuid="48141e52-4d1f-473e-827d-c82a0425a9f7"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{ucrainaPiuKa} ? "<b>KA121</b>" : "<b>Valido per i seguenti progetti:</b>") + "\n" + net.sf.jasperreports.engine.util.JRStringUtil.xmlEncode(String.join("\n", (java.util.List) $P{progettiUcrainaPerKa}.get("KA121")))]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{progettiUcrainaPerKa}.containsKey("KA122") && ($P{ucrainaPiuKa} || ((java.util.List) $P{progettiUcrainaPerKa}.get("KA122")).size() > 1)]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="28" uuid="deb5d94c-02d2-42bd-8e45-4428c1faa224"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{ucrainaPiuKa} ? "<b>KA122</b>" : "<b>Valido per i seguenti progetti:</b>") + "\n" + net.sf.jasperreports.engine.util.JRStringUtil.xmlEncode(String.join("\n", (java.util.List) $P{progettiUcrainaPerKa}.get("KA122")))]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="13" uuid="f954c772-5010-4472-9e07-e8d731677f16"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 1"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="28" width="495" height="13" uuid="31dd2036-c1f1-42be-adc9-d6543df99c52"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Allegato 3 Tariffe applicabili, sezione 3 Il sostegno organizzativo è integrato come segue:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="8242dfe5-3702-4ed2-bdf7-6ee54dec6205">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["[…]\n" + $P{sostegnoOrganizzativoUcraina} + " EUR per partecipante in arrivo dall’Ucraina in attività di mobilità individuale del personale e degli alunni."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="d1e0582b-f13f-4559-8476-6082afadb7b5">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Allegato 3 Tariffe applicabili, sezione 7 “Supporto linguistico” è integrata come segue:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="0b2c066e-52db-44a5-aadd-49a86c36fe55">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["[…]\n" + $P{supportoLinguisticoUcraina} + " EUR per partecipante in arrivo dall’Ucraina."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="96e3821c-e589-4d57-8ef3-b4faad76aa44">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["In aggiunta, " + $P{supportoLinguisticoAggiuntivoUcraina} + " EUR per partecipante ucraino idoneo per il supporto linguistico online che non può riceverlo a causa dell’indisponibilità della lingua o del livello appropriato."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="5443c2f4-914f-45bd-959d-3a2516849bac">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 2"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="48eadaa8-fc1d-4430-aaf7-164d40dbdf5d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Per le categorie di budget che non sono menzionate nel presente addendum, i costi unitari definiti nell’allegato 3 si applicano anche alle attività di mobilità in entrata dei partecipanti provenienti dall’Ucraina."]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && $P{stampaUcraina}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="ea77667c-bc15-4309-ac43-5622e346e648">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{ucrainaPiuKa} ? "<style isUnderline=\"false\">PER TUTTI</style>\n" : "") + "Articolo 3"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="28" width="495" height="13" uuid="d37d09c3-8396-4eca-87fc-171ca13af3dc"/>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tutte le altre disposizioni della Convenzione nr. <b>" + $P{projectCode} + "</b> e dei suoi Allegati non riportate nel presente Emendamento sono da considerarsi invariate."]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && $P{stampaUcraina}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="8dc3926f-c00c-41b3-b487-97639ccec755">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 4"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="28" width="495" height="13" uuid="40dfee3b-a2da-4077-9d90-11102c59f74d"/>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Il presente Emendamento costituisce parte integrante della Convenzione ed entrerà in vigore alla data della firma dell’ultima parte."]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneDenominazione}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="2e22e1f2-881d-43a4-b745-f50ed5434c2f"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="93c8c0c3-cfb4-42a6-bc32-68783b3e7f27"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Denominazione") + 1) + " – "
    : "") + ("Denominazione dell’organizzazione")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="6265e777-1313-4c84-aad8-08d69b29e548">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_DENOMINAZIONE")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_DENOMINAZIONE")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="bd4b32d0-3413-4f6b-a0de-e3979a58070a"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_DENOMINAZIONE") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_DENOMINAZIONE") : "")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneSedeLegale}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="907be109-b480-4c4b-876f-64249b7fe39c"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="0836fb51-da4e-41e7-a49e-7010660d4cc7"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("SedeLegale") + 1) + " – "
    : "") + ("Indirizzo Sede Legale")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="56cc6d29-363a-409d-b09d-326f5e9afd2a">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="7f9535f2-b004-4c8a-b630-44affb21f357"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_INDIRIZZO_SEDE") instanceof java.lang.String
    ? ((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_INDIRIZZO_SEDE")).replaceAll("(?i)(?<![\\p{L}\\p{N}])(?:Cambio\\s+)?Indirizzo\\s+(?:della\\s+)?Sede(?:\\s+Legale)?(?=\\s*(?:[:<\\r\\n]|$))", "Indirizzo Sede Legale")
    : ""]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezionePEC}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="58dc7444-3025-4304-b995-8499f206ccac"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="0eff29fe-5782-493c-9f01-3d73dc63ba85"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("PEC") + 1) + " – "
    : "") + ("Indirizzo PEC")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="6e9e96f5-2ca4-4879-ad4b-8ddbe47e254f">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_PEC")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_PEC")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="03a3235a-3f26-49df-8a81-4be3b16f16f9"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_PEC") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_PEC") : "")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneCoordinateBancarie}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="0cb399d3-1321-481e-9015-1c3020a86658"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="52408434-64dd-4f18-82c6-dad19fdecaca"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("CoordinateBancarie") + 1) + " – "
    : "") + ("Coordinate bancarie")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="496f4c19-f606-4ff3-a458-5735555158da">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_IBAN")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_IBAN")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="8e7427f8-b8ec-46fd-8476-7a7d68ec4fea"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_IBAN") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_IBAN") : "")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneCUP}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="a96f957d-7856-4926-afa5-dd72175bdd53"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="3c19e864-8b7a-42bb-a71d-8c38cc62b5da"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("CUP") + 1) + " – "
    : "") + ("Codice CUP")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="2ddbe194-ccb9-48a8-b103-b3a2526776e4">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_CUP")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_CUP")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="ac196f31-aee1-4512-9b73-a4c0f918040c"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_CUP") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_CUP") : "")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneRappresentanteLegale}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="cd181b86-6dd2-4d4d-8194-241fd6755f46"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="a43a1be7-2a3a-43cd-9f3c-0c608c8a682b"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("RappresentanteLegale") + 1) + " – "
    : "") + ("Rappresentante legale")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="22d85bb6-e29a-4eba-84db-f7b0b45178f0">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL")) && $P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="6588ac1a-98c4-40c2-a638-9db5a9225b3b"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_RL") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_RL") : "")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL")) && ($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL")))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="b60aa67e-d70b-4bfc-ac29-2f137f348814"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si comunica che, a seguito di tale cambiamento, il Beneficiario sarà pertanto rappresentato ai fini della firma relativa agli atti della Convenzione in oggetto " + ($P{nuovoRappresentanteLegale} != null && !$P{nuovoRappresentanteLegale}.trim().isEmpty() ? "da " + $P{nuovoRappresentanteLegale}.trim() : "dal nuovo Rappresentante Legale sopra indicato") + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezionePartner}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="9aa73fcb-20ab-4ca5-b715-7ae1991f9839"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="4d89e060-3462-4b94-99a5-d5187af6920c"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Partner") + 1) + " – "
    : "") + ($P{isRinunciaPartnerPV} ? "Rinuncia e ridistribuzione del budget" : $P{isSostituzionePartnerPV} ? "Sostituzione dei partner o membri di consorzio" : "Inserimento di partner o membri di consorzio")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="9a26ce3b-8727-4b42-bc1e-991c2ed74bdb">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isPartnerPV})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="13" uuid="59f83537-b005-4cf2-8db3-9dfa7ac8b4e8"/>
					<textElement>
						<font fontName="Arial" size="12"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{isRinunciaPartnerPV}
    ? "Si comunica l’autorizzazione alla ridistribuzione del budget tra i restanti " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + "."
    : $P{isSostituzionePartnerPV}
        ? "In base a quanto previsto dalla " + ($P{riferimentoConvenzionePartner} == null || $P{riferimentoConvenzionePartner}.trim().isEmpty() ? "Convenzione" : $P{riferimentoConvenzionePartner}.trim()) + ", si autorizza la sostituzione dei seguenti " + ($P{kaPV}.contains("121") ? "membri di consorzio:" : "partner:")
    : ($P{kaPV}.contains("121") ? "Si autorizza l’introduzione dei seguenti membri di consorzio:" : "Si autorizza l’introduzione dei seguenti nuovi partner:")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="29" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="16" uuid="28e68273-8a9d-45b4-8240-7cba0ea39acd"/>
				<textElement markup="html">
					<font fontName="Arial" size="12" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_PARTNER_USCENTE") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_PARTNER_USCENTE") : "")]]></textFieldExpression>
			</textField>
		</band>
		<band height="29" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="16" uuid="3d89512a-3ff7-4286-930c-a34a03b74c1a"/>
				<textElement markup="html">
					<font fontName="Arial" size="12" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_PARTNER_ENTRANTE") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_PARTNER_ENTRANTE") : "")]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isRinunciaPartnerPV}))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="5fbca4c2-cbe1-4857-b2ad-158bcee9cab9"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["In base a quanto previsto dalla " + ($P{riferimentoConvenzionePartner} == null || $P{riferimentoConvenzionePartner}.trim().isEmpty() ? "Convenzione" : $P{riferimentoConvenzionePartner}.trim()) + " e visto quanto sopra riportato, tutta la quota di budget non utilizzata dai " + ($P{kaPV}.contains("121") ? "membri di consorzio uscenti" : "partner uscenti") + " e le relative attività vengono ridistribuite ai restanti " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isSostituzionePartnerPV}))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="9981dc25-dc69-4a77-8671-6cecba03ac2b"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Pertanto, la quota di budget non utilizzata dai precedenti partner viene riassegnata ai nuovi partner subentranti, secondo quanto sopra indicato."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isSostituzionePartnerPV} || ($P{isAggiuntaPartnerPV} && !$P{kaPV}.contains("171") && !$P{kaPV}.contains("121"))))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="aab3c7e0-2302-4c63-a8c2-f7668dddfe5b"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si ricorda che le date indicate per l’inizio delle attività dei nuovi " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + " costituiscono anche l’inizio del relativo periodo di ammissibilità delle spese."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isAggiuntaPartnerPV} && $P{kaPV}.contains("171")))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="985defca-06a0-45a5-8c51-b0e1a72e4f5b"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["L’AN acquisisce le modifiche autorizzate in relazione al progetto n. " + $P{projectCode} + " a partire dalla data di ricezione delle richieste da parte dell’Agenzia Nazionale, come sopra specificato."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isAggiuntaPartnerPV} && $P{kaPV}.contains("171")))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="65847c7d-ca4d-4031-a725-c328a3e14794"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["I partner autorizzati sono già stati introdotti nel sistema “Beneficiary Module” e sono pertanto disponibili all’interno dell’elenco partner del vostro progetto."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaAvvisoAllegatoSezionePartner} && !$P{stampaAvvisoAllegatoSezioneDG}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="f9306ea3-739f-570a-a883-15cdad5aac4a">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Si informa inoltre che a partire da oggi l''Allegato I emendato è disponibile sulla piattaforma myErasmus nella sezione Dossier Progetti nel tab Risorse Utili,  per la Convenzione Cod. Prog. " + $P{projectCode} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneOrganizzazioniSupporto}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="fb15e6c2-4df8-4a3e-bb83-b8dfff15c9d3"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="6a4ff4e0-d867-4757-a172-d50c63d5fd77"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("OrganizzazioniSupporto") + 1) + " – "
    : "") + ($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") ? ($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE") ? "Dettaglio della sostituzione dell’Organizzazione di Supporto" : "Presa visione eliminazione dell’Organizzazione di Supporto") : "Presa visione inserimento di una nuova Organizzazione di Supporto")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="c294d241-6694-4b70-8707-c1b981fc2475">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE"))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="36c71d54-0622-4400-b4b0-4707954f4055"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") ? (($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") && $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE")) ? "<b>Organizzazione di supporto uscente</b><br/>" : "") + $P{dettaglioOrganizzazioneUscentePV} : $P{dettaglioOrganizzazioneEntrantePV}]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="29" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE")) && $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE") && $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="16" uuid="dc48fbc9-1356-4bf2-a0da-891e8b24c014"/>
				<textElement markup="html">
					<font fontName="Arial" size="12" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Organizzazioni di supporto subentranti</b><br/>" + $P{dettaglioOrganizzazioneEntrantePV}]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneForzaMaggiore}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="42d95f82-33e2-417d-96f1-5736d2784f96"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="dc964c84-6f04-451d-a97a-529c9a4f0518"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("ForzaMaggiore") + 1) + " – "
    : "") + ("Causa di forza maggiore")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="3db731ca-b9b7-41bc-998c-2ef875ff175e">
					<printWhenExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")) && $P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="61415a96-d875-4a8b-8f53-031b55ce0078"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[($P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_FORZA_MAGGIORE") instanceof java.lang.String ? (String)$P{dettagliVariazioniPV}.get("EME_RV_FORZA_MAGGIORE") : "")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioniBonariaPV} && (($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")) && ($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="3643d2de-327b-43e9-95e8-250b2a7442a6"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si ricorda nell’Erasmus+ project management and reporting tool (BM):\n• Spuntare la casella “Force majeure”.\n• Nella relativa sezione “Force majeure explanations” potrete riportare i riferimenti della presente nota di autorizzazione."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[($P{validazioni} != null && !$P{validazioni}.trim().isEmpty()) && (!$P{stampaSezioniBonariaPV}
    && !($P{codiciEmendamentoPV}.isEmpty() && $P{stampaAvvisoRevisioneAllegatoIPV}))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="6c74c6e3-2235-41ca-a500-6544187d2795">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="html"/>
				<textFieldExpression><![CDATA[$P{validazioni}]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Stretch">
			<printWhenExpression><![CDATA[(($P{stampaAvvisoAllegatoEmendato}) && !$P{stampaAvvisoAllegatoSezioneDG} && !$P{stampaAvvisoAllegatoSezionePartner}) && !$P{codiciEmendamentoPV}.isEmpty()]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="db350630-8ecb-4d8c-9f52-263801f98fb2">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Si informa inoltre che a partire da oggi l''Allegato I emendato è disponibile sulla piattaforma myErasmus nella sezione Dossier Progetti nel tab Risorse Utili,  per la Convenzione Cod. Prog. " + $P{projectCode} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneRevisioneAllegato}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="05aa7299-a48f-461d-976a-e562189d0a17"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="021f37e5-1ea2-4c75-97fb-cc1dc0d74cdb"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("RevisioneAllegato") + 1) + " – "
    : "") + ("Revisione dell’Allegato I")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="5743f92d-4dd7-4a57-9598-e6095c111dcb">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Si informa inoltre che a partire da oggi l''Allegato I emendato è disponibile sulla piattaforma myErasmus nella sezione Dossier Progetti nel tab Risorse Utili,  per la Convenzione Cod. Prog. " + $P{projectCode} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezionePersonaContatto}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="967b9b3d-8207-4f63-8dab-1aeedd963036"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="78a2eab4-a4cb-4b78-b9ca-4f17d2a48665"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("PersonaContatto") + 1) + " – "
    : "") + ("Nuova Persona di Contatto")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="16" uuid="870e5dc5-568c-4163-9a87-82bedfe38b8b"/>
				<textElement markup="html">
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_PC")]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{stampaSezioneReferenteOLS}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="ce4809e5-c740-4628-ad38-1de2d4ddfb86"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="6a4fd39d-cc53-4c1f-b50d-d2e7a7ac48be"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("ReferenteOLS") + 1) + " – "
    : "") + ("Altra Persona di Contatto OLS (Online Linguistic Support - KA1)")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="16" uuid="25c34380-d7d1-49ca-bd04-8a5bc3459205"/>
				<textElement markup="html">
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_OLS")]]></textFieldExpression>
			</textField>
		</band>
		<band height="50">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="146" splitType="Prevent">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="15" uuid="852d27eb-228d-42c0-b08c-8807374b7a96">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="12" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA[Boolean.TRUE.equals($P{hasMultipleProjectCodes}) ? "Le variazioni sopra elencate sono richieste per i seguenti progetti:" : "Le variazioni sopra elencate sono richieste per il seguente progetto:"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="23" width="495" height="13" uuid="dd2c4427-cf49-4488-b376-0fa1708915aa">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="html">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{contattiPrimariPV} != null || Boolean.TRUE.equals($P{hasMultipleProjectCodes}))
        && $P{projectCodes} != null && !$P{projectCodes}.isBlank() ? $P{projectCodes}
    : "<ul><li>" + net.sf.jasperreports.engine.util.JRStringUtil.xmlEncode(java.util.Objects.toString($P{projectCode}, "")) + "</li></ul>"]]></textFieldExpression>
			</textField>
			<textField>
				<reportElement positionType="Float" x="53" y="49" width="495" height="17" uuid="2bf417e8-9c15-4bc9-b32d-a2a4dc37ace4">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Cordiali saluti,"]]></textFieldExpression>
			</textField>
			<textField>
				<reportElement positionType="Float" x="140" y="86" width="408" height="58" uuid="2d691fd1-2e9d-4d35-97ed-242b57cba4ea">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>La Dirigente Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDott.ssa Sara Pagliai\no Funzionaria Amministrativa sua delegata"]]></textFieldExpression>
			</textField>
		</band>
	</detail>
	<pageFooter>
		<band height="89" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="pixel"/>
			<image>
				<reportElement x="0" y="0" width="595" height="89" uuid="57e90301-bbff-431d-b6ba-9b98ba3418b5"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
		</band>
	</pageFooter>
</jasperReport>
', '2023-10-27', '2444-12-31', 'c45c7e49-98ca-4723-9d98-3f6ff49f6a10'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('bfda0a11-05c1-4501-8ae2-3f9ef46b199d'::uuid, 'EME_UNILAT_PV_COORD', 'Template emendamento per firma coordinatore', '<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="Modello_Emendamento_firma_dirigente" pageWidth="595" pageHeight="842" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="d96b8c7f-9317-4c0b-9314-e4f009d99876">
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<style name="TitoloSezioneEmendamento" fontName="Arial" fontSize="12" isBold="true" pdfFontName="Helvetica-Bold"/>
	<parameter name="organizzazione" class="java.lang.String"/>
	<parameter name="citta" class="java.lang.String"/>
	<parameter name="ka" class="java.lang.String"/>
	<parameter name="settore" class="java.lang.String"/>
	<parameter name="isBozza" class="java.lang.Boolean"/>
	<parameter name="projectCodes" class="java.lang.String"/>
	<parameter name="hasMultipleProjectCodes" class="java.lang.Boolean"/>
	<parameter name="projectCode" class="java.lang.String"/>
	<parameter name="validazioni" class="java.lang.String"/>
	<parameter name="azioneChiave" class="java.lang.String"/>
	<parameter name="descrizioneItalianoSettore" class="java.lang.String"/>
	<parameter name="data" class="java.lang.String"/>
	<parameter name="numeroProtocolloRichiesta" class="java.lang.String"/>
	<parameter name="dataRichiesta" class="java.lang.String"/>
	<parameter name="riferimentoRichiestaPV" class="java.lang.String" isForPrompting="false">
		<parameterDescription><![CDATA[Data di ricezione della richiesta, valorizzata con la data del primo invio.]]></parameterDescription>
		<defaultValueExpression><![CDATA[$P{dataRichiesta} != null && !$P{dataRichiesta}.trim().isEmpty() ? ", ricevuta in data " + $P{dataRichiesta}.trim() : ""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataInvioEmendamento" class="java.lang.String">
		<parameterDescription><![CDATA[Parametro mantenuto per compatibilita, non utilizzato nella stampa. Il backend attuale vi passa la prima data storica DAFIRM/EMEND; non rappresenta le decorrenze dei membri KA121. Le date individuali e il periodo di ammissibilita devono essere descritti in validazioni, associati a ciascun membro.]]></parameterDescription>
	</parameter>
	<parameter name="projectTitle" class="java.lang.String"/>
	<parameter name="contactPerson" class="java.lang.String"/>
	<parameter name="contattiPrimariPV" class="java.util.List"/>
	<parameter name="contattiStampabiliPV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{contattiPrimariPV} == null || $P{contattiPrimariPV}.isEmpty()
    ? java.util.Objects.toString($P{contactPerson}, "")
    : ((java.util.List<String>) $P{contattiPrimariPV}).stream()
        .filter(nome -> nome != null && !nome.isBlank())
        .collect(java.util.stream.Collectors.joining("\n<b>P.C:</b> "))]]></defaultValueExpression>
	</parameter>
	<parameter name="descrizioniVariazioniPV" class="java.lang.String"/>
	<parameter name="pec" class="java.lang.String"/>
	<parameter name="tipiEmendamento" class="java.util.List">
		<parameterDescription><![CDATA[Lista dei cd_sezione delle variazioni accettate. Le sezioni di presa visione previste dal template sono: EME_RV_DATI_ORG_DENOMINAZIONE, EME_RV_DATI_ORG_INDIRIZZO_SEDE, EME_RV_DATI_ORG_PEC, EME_RV_DATI_ORG_IBAN, EME_RV_DATI_ORG_CUP, EME_RV_REFERENTE_RL, EME_RV_REFERENTE_PC, EME_RV_REFERENTE_OLS, EME_RV_PARTNER_USCENTE, EME_RV_PARTNER_ENTRANTE, EME_RV_ENTE_USCENTE, EME_RV_ENTE_ENTRANTE, EME_RV_FORZA_MAGGIORE. Per partner ed organizzazioni di supporto: solo uscente indica rinuncia/eliminazione, solo entrante indica aggiunta, uscente+entrante indica sostituzione. La variante dei partner viene distinta tramite ka (KA121, KA171, KA2). Il codice delle coordinate bancarie comprende IBAN e Tesoreria Unica: i dettagli restano in validazioni. In caso di accorpamento, l OID da mantenere rientra nel dettaglio di EME_RV_DATI_ORG_DENOMINAZIONE. EME_RV_DATI_ORG_INDIRIZZO_SEDE identifica la variazione di Indirizzo Sede Legale. La revisione dell Allegato I non ha un codice cd_sezione autonomo e non e una casistica aggiuntiva di tipiEmendamento: per il modello M21 senza codici si usa il parametro esplicito stampaAvvisoAllegatoI. I duplicati non duplicano le frasi e i codici sconosciuti non attivano casistiche. Per la sostituzione M11B, validazioni deve identificare ciascun partner e le relazioni di sostituzione approvate, con indirizzi, Paese, OID, CUP ove previsto, attivita, riassegnazioni di budget, decorrenze. Il riferimento per M11A/M11B e stampato tramite riferimentoConvenzionePartner, da valorizzare per le call diverse dalla KA2 2025. Non passare liste di opzioni come valori precedenti o etichette operative della checklist. Il template non ricostruisce gli abbinamenti dai campi. validazioni resta il testo HTML completo delle variazioni, inclusi nominativi, dati ORS, partner/regioni, budget e date individuali di decorrenza/ammissibilita. Per l aggiunta KA121, validazioni deve contenere un blocco per ciascun membro con la relativa data di inizio delle attivita e del periodo di ammissibilita delle spese. Il template non aggiunge una decorrenza comune e non usa dataInvioEmendamento. Non ripetere in validazioni le frasi fisse aggiunte dal template. Se la lista manca, resta l introduzione generica. L avviso Allegato I accompagna le variazioni partner M11A, M11B e M11C per ogni progetto KA2, in qualsiasi settore.]]></parameterDescription>
		<defaultValueExpression><![CDATA[java.util.Collections.emptyList()]]></defaultValueExpression>
	</parameter>
	<parameter name="rappresentanteLegale" class="java.lang.String">
		<parameterDescription><![CDATA[Titolo, nome e cognome del nuovo rappresentante legale, facoltativi: usati nella frase relativa al cambio del rappresentante legale. Se assenti, la frase rinvia al nuovo rappresentante indicato in validazioni.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="kaPV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{ka} == null ? "" : $P{ka}).trim().toUpperCase(java.util.Locale.ROOT)]]></defaultValueExpression>
	</parameter>
	<parameter name="settorePV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{settore} == null ? "" : $P{settore}).trim().toUpperCase(java.util.Locale.ROOT)]]></defaultValueExpression>
	</parameter>
	<parameter name="codiciEmendamentoPV" class="java.util.Set" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} == null ? java.util.Collections.emptySet() : new java.util.HashSet($P{tipiEmendamento})]]></defaultValueExpression>
	</parameter>
	<parameter name="isVariazioneSedeLegalePV" class="java.lang.Boolean" isForPrompting="false">
		<parameterDescription><![CDATA[Variazione della sede legale M03. Il richiamo al portale ORS riguarda l aggiornamento dei dati di sede.]]></parameterDescription>
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE")]]></defaultValueExpression>
	</parameter>
	<parameter name="etichettaSedePrecedentePV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA["(?i)(?<![\\p{L}\\p{N}])(?:Cambio\\s+)?Indirizzo\\s+(?:della\\s+)?Sede(?:\\s+Legale)?(?=\\s*(?:[:<\\r\\n]|$))"]]></defaultValueExpression>
	</parameter>
	<parameter name="validazioniConEtichettaSedePV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{isVariazioneSedeLegalePV} && $P{validazioni} != null
    ? $P{validazioni}.replaceAll($P{etichettaSedePrecedentePV}, "Indirizzo Sede Legale")
    : $P{validazioni}]]></defaultValueExpression>
	</parameter>
	<parameter name="isRinunciaPartnerPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") && !$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")]]></defaultValueExpression>
	</parameter>
	<parameter name="isSostituzionePartnerPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") && $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")]]></defaultValueExpression>
	</parameter>
	<parameter name="isAggiuntaPartnerPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE") && !$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE")]]></defaultValueExpression>
	</parameter>
	<parameter name="numeroCasistichePV" class="java.lang.Integer" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_DENOMINAZIONE") ? 1 : 0) + ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE") ? 1 : 0) + ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_PEC") ? 1 : 0) + ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_IBAN") ? 1 : 0) + ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_CUP") ? 1 : 0) + ($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL") ? 1 : 0) + ($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_PC") ? 1 : 0) + ($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_OLS") ? 1 : 0) + ($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE") ? 1 : 0) + (($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) ? 1 : 0) + (($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE")) ? 1 : 0)]]></defaultValueExpression>
	</parameter>
	<parameter name="isPartnerPV" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAvvisoAllegatoI" class="java.lang.Boolean">
		<parameterDescription><![CDATA[Per la revisione M21 senza codici di variazione, passare Boolean.TRUE dopo la pubblicazione dell Allegato I emendato. Si applica solo a KA210 e KA220 nei settori SCH, ADU e HED. Le variazioni partner M11 sono riconosciute dai relativi codici.]]></parameterDescription>
		<defaultValueExpression><![CDATA[Boolean.FALSE]]></defaultValueExpression>
	</parameter>
	<parameter name="riferimentoConvenzionePartner" class="java.lang.String">
		<parameterDescription><![CDATA[Riferimento completo per M11A/M11B. Default verificato sui modelli KA2 call 2025; per altre call il backend deve passare il riferimento appropriato. Non ripeterlo in validazioni. M11C non usa questo parametro.]]></parameterDescription>
		<defaultValueExpression><![CDATA[($P{projectCode} != null && $P{projectCode}.trim().startsWith("2025-") && ($P{kaPV}.startsWith("KA2") || $P{projectCode}.toUpperCase(java.util.Locale.ROOT).contains("-KA2"))) ? "Convenzione 2025, art. 32.2" : "Convenzione"]]></defaultValueExpression>
	</parameter>
	<parameter name="dettagliVariazioniPV" class="java.util.Map">
		<parameterDescription><![CDATA[Facoltativo: Map<String,String>, cd_sezione -> dettaglio HTML della singola variazione, senza titolo, saluti o paragrafi fissi. Per uscente/entrante fornire un blocco distinto per codice. La stampa per sezioni si attiva solo se tutti i codici selezionati sono riconosciuti e hanno testo non vuoto. In caso contrario si stampa validazioni integralmente. Non passare un riepilogo completo in ciascuna voce.]]></parameterDescription>
		<defaultValueExpression><![CDATA[java.util.Collections.emptyMap()]]></defaultValueExpression>
	</parameter>
	<parameter name="noteParerePositivoPV" class="java.lang.String">
		<parameterDescription><![CDATA[Facoltativo: nota dell''Officer AN inserita con parere Positivo sulla Causa di forza maggiore (HTML gia'' escapato, a capo come <br/>). Stampata prima della frase BM.]]></parameterDescription>
	</parameter>
	<parameter name="stampaSezioniPV" class="java.lang.Boolean">
		<parameterDescription><![CDATA[Interno: abilita le sezioni solo con una mappa completa; non passare dal backend.]]></parameterDescription>
		<defaultValueExpression><![CDATA[$P{numeroCasistichePV} > 0 && $P{dettagliVariazioniPV} != null && java.util.Arrays.asList("EME_RV_DATI_ORG_DENOMINAZIONE","EME_RV_DATI_ORG_INDIRIZZO_SEDE","EME_RV_DATI_ORG_PEC","EME_RV_DATI_ORG_IBAN","EME_RV_DATI_ORG_CUP","EME_RV_REFERENTE_RL","EME_RV_REFERENTE_PC","EME_RV_REFERENTE_OLS","EME_RV_PARTNER_USCENTE","EME_RV_PARTNER_ENTRANTE","EME_RV_ENTE_USCENTE","EME_RV_ENTE_ENTRANTE","EME_RV_FORZA_MAGGIORE").containsAll($P{codiciEmendamentoPV}) && (!$P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_DENOMINAZIONE") || ($P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_DENOMINAZIONE") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_DENOMINAZIONE")).trim().isEmpty())) && (!$P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE") || ($P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_INDIRIZZO_SEDE") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_INDIRIZZO_SEDE")).trim().isEmpty())) && (!$P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_PEC") || ($P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_PEC") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_PEC")).trim().isEmpty())) && (!$P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_IBAN") || ($P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_IBAN") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_IBAN")).trim().isEmpty())) && (!$P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_CUP") || ($P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_CUP") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_CUP")).trim().isEmpty())) && (!$P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL") || ($P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_RL") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_RL")).trim().isEmpty())) && (!$P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_PC") || ($P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_PC") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_PC")).trim().isEmpty())) && (!$P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_OLS") || ($P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_OLS") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_OLS")).trim().isEmpty())) && (!$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || ($P{dettagliVariazioniPV}.get("EME_RV_PARTNER_USCENTE") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_PARTNER_USCENTE")).trim().isEmpty())) && (!$P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE") || ($P{dettagliVariazioniPV}.get("EME_RV_PARTNER_ENTRANTE") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_PARTNER_ENTRANTE")).trim().isEmpty())) && (!$P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") || ($P{dettagliVariazioniPV}.get("EME_RV_ENTE_USCENTE") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_ENTE_USCENTE")).trim().isEmpty())) && (!$P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE") || ($P{dettagliVariazioniPV}.get("EME_RV_ENTE_ENTRANTE") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_ENTE_ENTRANTE")).trim().isEmpty())) && (!$P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE") || ($P{dettagliVariazioniPV}.get("EME_RV_FORZA_MAGGIORE") instanceof java.lang.String && !((String)$P{dettagliVariazioniPV}.get("EME_RV_FORZA_MAGGIORE")).trim().isEmpty()))]]></defaultValueExpression>
	</parameter>
	<parameter name="dicituraPrecedenteSupportoPV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA["(?i)\\bente(?:\\s|&nbsp;|\\u00a0)+(?:esterno(?:\\s|&nbsp;|\\u00a0)+)?di(?:\\s|&nbsp;|\\u00a0)+supporto\\b"]]></defaultValueExpression>
	</parameter>
	<parameter name="rigaMotivazioneSupportoPV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA["(?im)<tr\\b[^>]*>\\s*<t[dh]\\b[^>]*>\\s*(?:<(?:b|strong|span|i|em|font)\\b[^>]*>\\s*)*Motivazione(?=\\s|&nbsp;|:|<|[-–→]|$)(?:(?!<tr\\b)[\\s\\S])*?</tr\\s*>|<(p|div|li)\\b[^>]*>\\s*(?:<(?:b|strong|span|i|em|font)\\b[^>]*>\\s*)*Motivazione(?=\\s|&nbsp;|:|<|[-–→]|$)(?:(?!<br\\b|</?\\1\\b)[\\s\\S])*?</\\1\\s*>|(?:^|(?<=\\n)|(?<=\\r)|(?<=>))[ \\t]*(?:<(?:b|strong|span|i|em|font)\\b[^>]*>\\s*)*Motivazione(?=\\s|&nbsp;|:|<|[-–→]|$)(?:(?!<br\\b|</(?:p|div|li|td|tr)\\b)[^\\r\\n])*(?:<br\\s*/?>|\\r?\\n|(?=</(?:p|div|li|td|tr)\\b)|$)"]]></defaultValueExpression>
	</parameter>
	<parameter name="dettaglioOrganizzazioneUscentePV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_ENTE_USCENTE") instanceof String
    ? ((String)$P{dettagliVariazioniPV}.get("EME_RV_ENTE_USCENTE")).replaceAll($P{rigaMotivazioneSupportoPV}, "").replaceAll("(?i)\\bente\\s+(uscente|entrante|subentrante)\\b", "Organizzazione di Supporto $1")
        .replaceAll($P{dicituraPrecedenteSupportoPV}, "Organizzazione di Supporto")
    : ""]]></defaultValueExpression>
	</parameter>
	<parameter name="dettaglioOrganizzazioneEntrantePV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{dettagliVariazioniPV} != null && $P{dettagliVariazioniPV}.get("EME_RV_ENTE_ENTRANTE") instanceof String
    ? ((String)$P{dettagliVariazioniPV}.get("EME_RV_ENTE_ENTRANTE")).replaceAll($P{rigaMotivazioneSupportoPV}, "").replaceAll("(?i)\\bente\\s+(uscente|entrante|subentrante)\\b", "Organizzazione di Supporto $1")
        .replaceAll($P{dicituraPrecedenteSupportoPV}, "Organizzazione di Supporto")
    : ""]]></defaultValueExpression>
	</parameter>
	<parameter name="validazioniConDettagliSupportoPV" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{validazioniConEtichettaSedePV} == null
    || (!$P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") && !$P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE"))
    ? $P{validazioniConEtichettaSedePV}
    : (java.util.Arrays.asList("EME_RV_ENTE_USCENTE", "EME_RV_ENTE_ENTRANTE").containsAll($P{codiciEmendamentoPV})
        ? $P{validazioniConEtichettaSedePV}.replaceAll($P{rigaMotivazioneSupportoPV}, "").replaceAll("(?i)\\bente\\s+(uscente|entrante|subentrante)\\b", "Organizzazione di Supporto $1")
        : $P{validazioniConEtichettaSedePV})
        .replaceAll($P{dicituraPrecedenteSupportoPV}, "Organizzazione di Supporto")]]></defaultValueExpression>
	</parameter>
	<parameter name="articoloConvenzione" class="java.lang.String">
		<defaultValueExpression><![CDATA["39"]]></defaultValueExpression>
	</parameter>
	<parameter name="titoloProgetto" class="java.lang.String">
		<defaultValueExpression><![CDATA[$P{projectTitle}]]></defaultValueExpression>
	</parameter>
	<parameter name="call" class="java.lang.String"/>
	<parameter name="azione" class="java.lang.String"/>
	<parameter name="dettagliEmendamenti" class="java.util.Map">
		<parameterDescription><![CDATA[Mappa codice tipo -> String con il testo specifico della variazione (markup HTML, come validazioni). Usata per motivazioni, accordi, ripartizione budget e testi interim KA121. Per EME_RV_DATI_ORG_ASSETTO_CF (M04) passare un elenco HTML con le sole voci effettivamente variate e i nuovi valori approvati. I modelli M20A–M20D rinviano ai dati interim forniti dall applicazione: AMEND_BUDGET contiene Q/R (contributi unitari e costi reali/inclusion support), EXP_ADD_GRANT_PROJ contiene T (motivazione della richiesta di contributo aggiuntivo e proroga), AMEND_OTHER_REQ contiene W (altre richieste), RIDUZIONE_BUDGET contiene U/V (importo e motivazione). Nessuna nuova codifica M20 e introdotta dal template.]]></parameterDescription>
		<defaultValueExpression><![CDATA[java.util.Collections.emptyMap()]]></defaultValueExpression>
	</parameter>
	<parameter name="projectStartDate" class="java.lang.String">
		<parameterDescription><![CDATA[Data inizio progetto aggiornata, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="projectEndDate" class="java.lang.String">
		<parameterDescription><![CDATA[Data fine progetto aggiornata, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="projectDurationInMonths" class="java.lang.String">
		<parameterDescription><![CDATA[Durata aggiornata del progetto in mesi.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="progressReportReportingIntervalDateFrom" class="java.lang.String">
		<parameterDescription><![CDATA[Data inizio del primo periodo di riferimento KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="progressReportReportingIntervalDateTo" class="java.lang.String">
		<parameterDescription><![CDATA[Data fine del primo periodo di riferimento KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="progressReportReportingIntervalDateEnd" class="java.lang.String">
		<parameterDescription><![CDATA[Data termine di presentazione del resoconto continuo KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="finalReportPeriodDateFrom" class="java.lang.String">
		<parameterDescription><![CDATA[Data inizio del periodo di riferimento del rapporto finale KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="finalReportPeriodDateTo" class="java.lang.String">
		<parameterDescription><![CDATA[Data fine del periodo di riferimento del rapporto finale KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="finalReportPeriodDateEnd" class="java.lang.String">
		<parameterDescription><![CDATA[Data termine di presentazione del rapporto finale KA171, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="accordoConsortile" class="java.lang.String">
		<parameterDescription><![CDATA[SI / NO, secondo la Convenzione.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="motivazioneDataInizio" class="java.lang.String">
		<parameterDescription><![CDATA[Motivazione del cambio data inizio attività per KA1.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataInizioSospensione" class="java.lang.String">
		<parameterDescription><![CDATA[Data inizio sospensione, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataRipresaAttivita" class="java.lang.String">
		<parameterDescription><![CDATA[Data ripresa attività, già formattata.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="mesiSospensione" class="java.lang.String">
		<parameterDescription><![CDATA[Numero di mesi di sospensione delle attività.]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="contributoStaffUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Contributo giornaliero KA131 in EUR, verificato per la call; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["190,00"]]></defaultValueExpression>
	</parameter>
	<parameter name="contributoStudentiUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Contributo mensile KA131 in EUR, verificato per la call; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["900,00"]]></defaultValueExpression>
	</parameter>
	<parameter name="sostegnoOrganizzativoUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Sostegno organizzativo KA121 in EUR per partecipante; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["500"]]></defaultValueExpression>
	</parameter>
	<parameter name="supportoLinguisticoUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Supporto linguistico KA121 in EUR per partecipante; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["150"]]></defaultValueExpression>
	</parameter>
	<parameter name="supportoLinguisticoAggiuntivoUcraina" class="java.lang.String">
		<parameterDescription><![CDATA[Supporto linguistico aggiuntivo KA121 in EUR; valore del modello fornito.]]></parameterDescription>
		<defaultValueExpression><![CDATA["150"]]></defaultValueExpression>
	</parameter>
	<parameter name="kaNormalizzata" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{ka} != null && !$P{ka}.trim().isEmpty() ? $P{ka} : ($P{azione} != null && !$P{azione}.trim().isEmpty() ? $P{azione} : ($P{projectCode} == null ? "" : $P{projectCode}))).trim().toUpperCase(java.util.Locale.ROOT).replaceAll("^.*?(KA[12][0-9]{0,2})(?:[^0-9].*)?$", "$1")]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA121" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?121(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA131" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?131(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA171" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?171(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA210" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?210(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA220" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?220(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA1" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?1[0-9]{0,2}(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAssetto" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_DATI_ORG_ASSETTO_CF"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaDataInizioAggiornata" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_DATA_INIZIO")
    && $P{projectStartDate} != null && !$P{projectStartDate}.trim().isEmpty()]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSospensione" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_SOSPENSIONE_DURATA_PROGETTO")]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaDatiDurataAggiornati" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSospensione}
    || ($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_PROROGA_DURATA_PROGETTO"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaDatiGenerali" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{isKA121} && $P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_PROROGA")]]></defaultValueExpression>
	</parameter>
	<parameter name="isKA121oKA122" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{isKA121} || java.util.regex.Pattern.compile("(?:^|[^0-9])(?:KA)?122(?:[^0-9]|$)").matcher($P{kaNormalizzata}).find()]]></defaultValueExpression>
	</parameter>
	<parameter name="progettiUcrainaPerKa" class="java.util.Map">
		<defaultValueExpression><![CDATA[java.util.Collections.emptyMap()]]></defaultValueExpression>
	</parameter>
	<parameter name="ucrainaPiuKa" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{progettiUcrainaPerKa}.size() > 1]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaUcrainaKA131" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{progettiUcrainaPerKa}.isEmpty() ? $P{isKA131} : $P{progettiUcrainaPerKa}.containsKey("KA131")]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaUcrainaKA121oKA122" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{progettiUcrainaPerKa}.isEmpty() ? $P{isKA121oKA122} : ($P{progettiUcrainaPerKa}.containsKey("KA121") || $P{progettiUcrainaPerKa}.containsKey("KA122"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaUcraina" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_EMENDAMENTO_UCRAINA")
    && ($P{stampaUcrainaKA121oKA122} || $P{stampaUcrainaKA131})]]></defaultValueExpression>
	</parameter>
	<parameter name="dettaglioAssetto" class="java.lang.String" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_DATI_ORG_ASSETTO_CF") instanceof String
    ? (String)$P{dettagliEmendamenti}.get("EME_RV_DATI_ORG_ASSETTO_CF") : ""]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAvvisoAllegatoSezioneDG" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{tipiEmendamento} != null && (
        ($P{isKA210} && ($P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE")
            || $P{tipiEmendamento}.contains("EME_RV_KA210_ACCORDO")))
        || ($P{isKA220} && ($P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE")
            || $P{tipiEmendamento}.contains("EME_RV_KA220_ACCORDO")
            || $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")))))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaAvvisoAllegatoSezionePartner" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniPV} && ($P{isPartnerPV} && ($P{kaPV}.matches("KA2[0-9]{0,2}(?:-[A-Z]+)?")
    || ($P{kaPV}.isEmpty() && $P{projectCode} != null
        && $P{projectCode}.matches("(?i).*-KA2[0-9]{0,2}(?:-.*)?"))))]]></defaultValueExpression>
	</parameter>
	<parameter name="dlAzioneChiave" class="java.lang.String"/>
	<parameter name="stampaSezioneAttivitaPartner" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[(($P{tipiEmendamento} != null && ($P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE") || $P{tipiEmendamento}.contains("EME_RV_KA210_ACCORDO")) && $P{isKA210}))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneWorkPackage" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[(($P{tipiEmendamento} != null && ($P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE") || $P{tipiEmendamento}.contains("EME_RV_KA220_ACCORDO") || $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220}))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneTrasferimentoBudget" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_M14_KA121") && $P{isKA131})]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneDataInizio" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{stampaDataInizioAggiornata} || ($P{isKA1} && $P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_DATA_INIZIO")))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneAssetto" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{stampaAssetto} && !$P{dettaglioAssetto}.trim().isEmpty())]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaTitoloProrogaInterim" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_PROROGA")) && $P{isKA121}))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneProroga" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaTitoloProrogaInterim} || (($P{stampaDatiDurataAggiornati} || $P{stampaDatiGenerali})
    && (!$P{stampaSospensione} || $P{stampaDatiGenerali} || $P{codiciEmendamentoPV}.contains("EME_RV_PROROGA_DURATA_PROGETTO")))
    || (((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_PROROGA_DURATA_PROGETTO")) && $P{isKA171})))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneSospensione" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSospensione}]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneRiduzioneBudget" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_RIDUZIONE_BUDGET")) && $P{isKA121}))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneContributoAggiuntivo" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_BUDGET")) && $P{isKA121}))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneUcraina" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[($P{stampaUcraina})]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneDenominazione" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_DENOMINAZIONE"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneSedeLegale" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezionePEC" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_PEC"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneCoordinateBancarie" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_IBAN"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneCUP" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_CUP"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneRappresentanteLegale" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezionePartner" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneOrganizzazioniSupporto" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneForzaMaggiore" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE"))]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneRevisioneAllegato" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[((($P{isPartnerPV} && ($P{kaPV}.matches("KA2[0-9]{0,2}(?:-[A-Z]+)?")
    || ($P{kaPV}.isEmpty() && $P{projectCode} != null
        && $P{projectCode}.matches("(?i).*-KA2[0-9]{0,2}(?:-.*)?"))))
    || (($P{kaPV}.matches("KA(210|220)-(SCH|ADU|HED)")
        || ($P{kaPV}.matches("KA(210|220)") && $P{settorePV}.matches("SCH|ADU|HED")))
        && $P{codiciEmendamentoPV}.isEmpty() && Boolean.TRUE.equals($P{stampaAvvisoAllegatoI}))) && !$P{stampaAvvisoAllegatoSezioneDG} && !$P{stampaAvvisoAllegatoSezionePartner}) && $P{codiciEmendamentoPV}.isEmpty()]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezionePersonaContatto" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniPV} && $P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_PC")]]></defaultValueExpression>
	</parameter>
	<parameter name="stampaSezioneReferenteOLS" class="java.lang.Boolean" isForPrompting="false">
		<defaultValueExpression><![CDATA[$P{stampaSezioniPV} && $P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_OLS")]]></defaultValueExpression>
	</parameter>
	<parameter name="sezioniEmendamentoStampate" class="java.util.List" isForPrompting="false">
		<defaultValueExpression><![CDATA[java.util.stream.Stream.of(
    $P{stampaSezioneAttivitaPartner} ? "AttivitaPartner" : null,
    $P{stampaSezioneWorkPackage} ? "WorkPackage" : null,
    $P{stampaSezioneTrasferimentoBudget} ? "TrasferimentoBudget" : null,
    $P{stampaSezioneDataInizio} ? "DataInizio" : null,
    $P{stampaSezioneAssetto} ? "Assetto" : null,
    $P{stampaSezioneProroga} ? "Proroga" : null,
    $P{stampaSezioneSospensione} ? "Sospensione" : null,
    $P{stampaSezioneRiduzioneBudget} ? "RiduzioneBudget" : null,
    $P{stampaSezioneContributoAggiuntivo} ? "ContributoAggiuntivo" : null,
    $P{stampaSezioneUcraina} ? "Ucraina" : null,
    $P{stampaSezioneDenominazione} ? "Denominazione" : null,
    $P{stampaSezioneSedeLegale} ? "SedeLegale" : null,
    $P{stampaSezionePEC} ? "PEC" : null,
    $P{stampaSezioneCoordinateBancarie} ? "CoordinateBancarie" : null,
    $P{stampaSezioneCUP} ? "CUP" : null,
    $P{stampaSezioneRappresentanteLegale} ? "RappresentanteLegale" : null,
    $P{stampaSezionePartner} ? "Partner" : null,
    $P{stampaSezioneOrganizzazioniSupporto} ? "OrganizzazioniSupporto" : null,
    $P{stampaSezioneForzaMaggiore} ? "ForzaMaggiore" : null,
    $P{stampaSezioneRevisioneAllegato} ? "RevisioneAllegato" : null,
    $P{stampaSezionePersonaContatto} ? "PersonaContatto" : null,
    $P{stampaSezioneReferenteOLS} ? "ReferenteOLS" : null
).filter(java.util.Objects::nonNull).collect(java.util.stream.Collectors.toList())]]></defaultValueExpression>
	</parameter>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="802">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="80" y="170" width="400" height="400" uuid="96a6a5a9-5f59-487e-b10c-8a3170c7df66">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="151" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="593" height="151" uuid="97e74663-f946-40b3-bb0b-2a4ac7a5a01a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<imageExpression><![CDATA["images/header_sollecito.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<columnHeader>
		<band height="3"/>
	</columnHeader>
	<detail>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="13">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="acb66cf1-f634-49b7-adb4-b1436effc11f">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="12" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Alla c.a. Rappresentante Legale</b>\n" + $P{organizzazione} + "\n" + $P{citta} + "\n<b>PEC:</b> " + $P{pec}  + ($P{contattiStampabiliPV}.isBlank() ? "" : "\n<b>P.C:</b> " + $P{contattiStampabiliPV})]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="af6f869b-3d30-459b-9038-1252740c8df0">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="styled">
					<font fontName="Arial" size="12" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["OGGETTO: Programma Erasmus+"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{descrizioniVariazioniPV} != null && !$P{descrizioniVariazioniPV}.isBlank()]]></printWhenExpression>
			<staticText>
				<reportElement x="53" y="0" width="57" height="15" uuid="e7abff57-d80c-4120-a564-cd07db466101"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<text><![CDATA[Variazioni:]]></text>
			</staticText>
			<textField textAdjust="StretchHeight">
				<reportElement x="118" y="0" width="430" height="15" uuid="7e515377-2ebd-494e-a260-2d9e16358517"/>
				<textElement markup="styled">
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{descrizioniVariazioniPV}]]></textFieldExpression>
			</textField>
		</band>
		<band height="30">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="807f86e1-1e82-40f4-8296-15a4e462d477">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="12" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Gentile Rappresentante Legale,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b7f3af9-91ea-4e34-9976-fa6aadcc6261">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{numeroCasistichePV} > 1
    ? "A seguito della Vs. comunicazione" + $P{riferimentoRichiestaPV} + ($P{isVariazioneSedeLegalePV} ? ", e dell’aggiornamento dei dati del vostro OID nel portale ORS" : "") + ", l’Agenzia Nazionale Erasmus+ INDIRE comunica quanto segue in relazione alle variazioni del progetto in oggetto:"
    : $P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")
        ? "In riferimento a quanto da Voi trasmesso" + ($P{dataRichiesta} != null && !$P{dataRichiesta}.trim().isEmpty() ? " in data " + $P{dataRichiesta}.trim() : "") + ", l’Agenzia Nazionale Erasmus+ INDIRE, a seguito della valutazione della documentazione, comunica quanto segue:"
    : $P{isRinunciaPartnerPV}
        ? "A seguito della Vs. richiesta" + ($P{riferimentoRichiestaPV}.isEmpty() ? "" : $P{riferimentoRichiestaPV} + ",") + " relativa alla rinuncia dei " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + " del progetto in oggetto indicati di seguito:"
    : $P{isSostituzionePartnerPV}
        ? "A seguito della Vs. richiesta" + ($P{riferimentoRichiestaPV}.isEmpty() ? "" : $P{riferimentoRichiestaPV} + ",") + " relativa alla rinuncia dei " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + " del progetto in oggetto indicati di seguito, valutate le motivazioni addotte in merito e in accoglimento della stessa:"
    : $P{isAggiuntaPartnerPV}
        ? "A seguito della Vs. richiesta" + $P{riferimentoRichiestaPV} + ", valutate le motivazioni addotte in merito alla modifica dei " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + " del progetto in oggetto e in accoglimento della stessa:"
    : $P{isVariazioneSedeLegalePV}
        ? "A seguito della Vs. comunicazione" + $P{riferimentoRichiestaPV} + ", e dell’aggiornamento dei dati del vostro OID nel portale ORS, l’Agenzia Nazionale Erasmus+ INDIRE prende atto della variazione dei seguenti dati della Vs. Organizzazione:"
    : ($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") && !$P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE"))
        ? "A seguito della Vs. comunicazione" + $P{riferimentoRichiestaPV} + ", l’Agenzia Nazionale Erasmus+ INDIRE prende atto dell’eliminazione della seguente Organizzazione di Supporto dal progetto in oggetto:"
    : ($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") && $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE"))
        ? "A seguito della Vs. comunicazione" + $P{riferimentoRichiestaPV} + ", l’Agenzia Nazionale Erasmus+ INDIRE prende atto della sostituzione dell’Organizzazione di Supporto presente nel progetto in oggetto, come riportato qui di seguito:"
    : ($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE") && !$P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE"))
        ? "A seguito della Vs. comunicazione" + $P{riferimentoRichiestaPV} + ", l’Agenzia Nazionale Erasmus+ INDIRE prende atto dell’inserimento della seguente Organizzazione di Supporto nel progetto in oggetto:"
        : "A seguito della Vs. comunicazione" + $P{riferimentoRichiestaPV} + ", l’Agenzia Nazionale Erasmus+ INDIRE prende atto della variazione dei seguenti dati della Vs. Organizzazione:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneAttivitaPartner}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="14591aed-5d77-4357-921e-0b5a704b674e"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="bf700c7f-9e8e-4999-adb0-56d71d260063"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("AttivitaPartner") + 1) + " – "
    : "") + ("Ridistribuzione delle attività tra i partner")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="5e16a84d-ee53-4b16-ac02-3f2cddd92fa5">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["ai sensi della Convenzione, la seguente modifica è parte integrante della Convenzione:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="37" splitType="Prevent">
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE")) && $P{isKA210}))]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="24" isRemoveLineWhenBlank="true" uuid="b0ede3a4-4346-44e9-b1db-fd93c6c38eba">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE")) && $P{isKA210})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="24" uuid="8a60ac04-94d8-4c60-9fa5-55b33116a360">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["Motivazione della ridistribuzione delle attività tra i partner"]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE")) && $P{isKA210}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA210_MOTIVAZIONE") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA210_MOTIVAZIONE")).trim().isEmpty()))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="e68f4106-c989-515a-93a5-fc0730a87916"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA210_MOTIVAZIONE")]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && ($P{tipiEmendamento}.contains("EME_RV_KA210_MOTIVAZIONE") || $P{tipiEmendamento}.contains("EME_RV_KA210_ACCORDO")) && $P{isKA210}))]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="2ecb04bf-a5f8-45db-a56b-dc97195dc839">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Allegato I - Attività"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[(((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA210_ACCORDO")) && $P{isKA210}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA210_ACCORDO") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA210_ACCORDO")).trim().isEmpty())))]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="ae47f922-e58a-44bd-b259-71dde5726e15">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="html">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA210_ACCORDO")]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneWorkPackage}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="23d845f0-64a3-4f73-8c66-00d1a0633213"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="9d72a003-0d55-41b4-be8d-35c761d80a45"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("WorkPackage") + 1) + " – "
    : "") + ("Variazione delle attività e del budget tra Work Package")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="abb8873d-a2aa-4ce7-a766-79703c523459">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["ai sensi della Convenzione, la seguente modifica è parte integrante della Convenzione:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="27" splitType="Prevent">
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE")) && $P{isKA220}))]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="14" isRemoveLineWhenBlank="true" uuid="205386b7-a954-4351-9fb8-5507433877d9">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE")) && $P{isKA220})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="14" uuid="84987e6c-a079-4f64-9aa0-eed2070ddab8">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["Motivazione della variazione delle attività e del budget"]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE")) && $P{isKA220}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA220_MOTIVAZIONE") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA220_MOTIVAZIONE")).trim().isEmpty()))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="3d7550c6-5563-51a4-b303-900d57ac06be"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA220_MOTIVAZIONE")]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && ($P{tipiEmendamento}.contains("EME_RV_KA220_MOTIVAZIONE") || $P{tipiEmendamento}.contains("EME_RV_KA220_ACCORDO") || $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220}))]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="d02e34d8-04e8-4379-b0f5-ba25b84a35ec">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Allegato I - Work Package"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[(((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_ACCORDO")) && $P{isKA220}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA220_ACCORDO") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA220_ACCORDO")).trim().isEmpty())))]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="3fe48b7b-c0b5-4d92-b75b-58d445c4f860">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="html">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA220_ACCORDO")]]></textFieldExpression>
			</textField>
		</band>
		<band height="55" splitType="Prevent">
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220}))]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="16" isRemoveLineWhenBlank="true" uuid="ef999362-2c3e-4e08-b733-b43b543aa5f8">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="16" uuid="ccb36dca-1e0d-4b2b-b157-c8eb58ed94f3">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["Ripartizione del budget tra Work Package"]]></textFieldExpression>
				</textField>
			</frame>
			<frame>
				<reportElement positionType="Float" x="0" y="42" width="595" height="13" isRemoveLineWhenBlank="true" uuid="dab546c0-c9fe-4c99-8232-955df805b588">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA220_RIP_BUDGET")) && $P{isKA220}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA220_RIP_BUDGET") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA220_RIP_BUDGET")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="15d65097-ecfe-4e59-bc61-a6aee29c3185">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA220_RIP_BUDGET")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaAvvisoAllegatoSezioneDG}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="e994c7f4-f076-57c6-b494-247bf35b3eee">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si informa inoltre che a partire da oggi l''Allegato I emendato è disponibile sulla piattaforma myErasmus nella sezione Dossier Progetti nel tab Risorse Utili,  per la Convenzione Cod. Prog. " + $P{projectCode} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneTrasferimentoBudget}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="3f4a6046-6651-4c88-9832-f46673ef89fe"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="02229a4a-cff4-4a4d-b714-b87f7311cd3c"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("TrasferimentoBudget") + 1) + " – "
    : "") + ("Trasferimento di budget per i programmi intensivi misti")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="1f35e861-5378-441d-8239-2e81612b9f3c">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Ai sensi dell’Articolo 5.5 (Flessibilità di budget) della Convenzione e della Sezione 2 (Flessibilità di budget) dell’Allegato 5 (Norme specifiche), l’autorizzazione al trasferimento di budget dalla categoria di budget della “mobilità degli studenti ai fini di studio” alla categoria di budget “Supporto organizzativo per i programmi intensivi misti” come riportato nell’Allegato 1 al presente Emendamento."]]></textFieldExpression>
			</textField>
		</band>
		<band height="94" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneDataInizio}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="c82212eb-7d6d-4dea-b394-f130aef0f457"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="343fd16c-1896-4773-8055-bb2325658940"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("DataInizio") + 1) + " – "
    : "") + ("Cambio data inizio attività")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="14" isRemoveLineWhenBlank="true" uuid="760139c3-d510-570f-b9ec-7728e7476a3c">
					<printWhenExpression><![CDATA[($P{stampaDataInizioAggiornata} || ($P{motivazioneDataInizio} != null && !$P{motivazioneDataInizio}.trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["ai sensi della Convenzione, la seguente modifica è parte integrante della Convenzione:"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="80" width="495" height="14" isRemoveLineWhenBlank="true" uuid="210a8ff8-8a65-593f-8df4-f79ec5bdf3c2">
					<printWhenExpression><![CDATA[($P{stampaDataInizioAggiornata} || ($P{motivazioneDataInizio} != null && !$P{motivazioneDataInizio}.trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<ul>"
    + ($P{motivazioneDataInizio} == null || $P{motivazioneDataInizio}.trim().isEmpty() ? "" : "<li><b>Motivazione:</b> " + $P{motivazioneDataInizio}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{projectStartDate} == null || $P{projectStartDate}.trim().isEmpty() ? "" : "<li><b>Data di inizio del progetto:</b> " + $P{projectStartDate}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + "</ul>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="92" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneAssetto}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="9cd4f26b-ccfa-4324-9077-4fa2fcf99d0b"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="1b3a3768-e771-430c-a2c3-daedd822f164"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Assetto") + 1) + " – "
    : "") + ("Cambio di assetto dell’organizzazione")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="c0ab379b-87ad-467f-8a11-3a8b13f8da9a"/>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["ai sensi della Convenzione, la seguente modifica è parte integrante della Convenzione:"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="79" width="495" height="13" uuid="fb963150-985c-4f10-91fa-32f2167c8fea"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dettaglioAssetto}]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Prevent">
			<printWhenExpression><![CDATA[(($P{stampaDatiDurataAggiornati} || $P{stampaDatiGenerali})) || $P{stampaTitoloProrogaInterim}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="087ad5b1-633d-4c11-a455-646834476e94"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="15fc5557-df88-42d5-83e9-d8d057ca4f05"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf($P{stampaSezioneProroga} ? "Proroga" : "Sospensione") + 1) + " – "
    : "") + ($P{stampaSezioneProroga} ? ($P{stampaTitoloProrogaInterim} ? "Proroga, prolungamento a 24 mesi della durata del Progetto" : "Proroga della durata del progetto") : "Sospensione della durata del progetto")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<printWhenExpression><![CDATA[($P{stampaDatiDurataAggiornati} || $P{stampaDatiGenerali})]]></printWhenExpression>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[(($P{stampaDataInizioAggiornata} || $P{stampaDatiDurataAggiornati}) ? "ai sensi della Convenzione" : "ai sensi dell’<b>art. " + $P{articoloConvenzione} + "</b>")
    + ", la seguente modifica è parte integrante della Convenzione:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="27" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneSospensione} && !$P{stampaSezioneProroga}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="14" uuid="fa94f7e1-43ee-5b85-9a67-42c8a4c7e101"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<ul>"
    + ($P{dataInizioSospensione} == null || $P{dataInizioSospensione}.trim().isEmpty() ? "" : "<li><b>Data inizio sospensione:</b> " + $P{dataInizioSospensione}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{dataRipresaAttivita} == null || $P{dataRipresaAttivita}.trim().isEmpty() ? "" : "<li><b>Data ripresa attività:</b> " + $P{dataRipresaAttivita}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{mesiSospensione} == null || $P{mesiSospensione}.trim().isEmpty() ? "" : "<li><b>Numero di mesi sospensione attività:</b> " + $P{mesiSospensione}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + "</ul>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="63" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{stampaDatiGenerali})]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="24" isRemoveLineWhenBlank="true" uuid="565e28a7-f665-4aa2-bd55-6863a368a4f2">
					<printWhenExpression><![CDATA[$P{stampaDatiGenerali}]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="24" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["1. Dati generali aggiornati - Prolungamento a 24 mesi"]]></textFieldExpression>
				</textField>
			</frame>
			<frame>
				<reportElement positionType="Float" x="0" y="50" width="595" height="13" isRemoveLineWhenBlank="true" uuid="5396c10c-50c8-42f9-a23d-b133737cedea">
					<printWhenExpression><![CDATA[$P{stampaDatiGenerali}]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="13" uuid="397b30c5-7c17-4a2d-8c5d-5b2bca6ecbff">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["Sintesi del progetto (se applicabile cfr. allegato1)"]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[($P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="a561367a-7aa2-410e-b4c8-0b167920355e">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Codice del progetto: " + $P{projectCode}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[($P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="2" width="495" height="13" uuid="624e887d-176a-4c12-b8f3-e19f0790e071">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Titolo del progetto: " + $P{titoloProgetto}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[($P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="2" width="495" height="13" uuid="93916556-cee5-41a7-8c7c-d1a3765bf599">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Call: ERASMUS+ " + $P{call}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[($P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="2" width="495" height="13" uuid="86c964cf-8188-4e9c-8a23-bd95ea2a899d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tipo di azione: " + $P{azione}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[($P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="2" width="495" height="13" uuid="0a98f5b6-9192-4554-8321-80a353d2189a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Amministrazione erogatrice: Agenzia nazionale Erasmus+ INDIRE IT02"]]></textFieldExpression>
			</textField>
		</band>
		<band height="27" splitType="Prevent">
			<printWhenExpression><![CDATA[($P{stampaDatiDurataAggiornati} || $P{stampaDatiGenerali})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="14" uuid="ae77bee5-02c6-5bb1-9bb6-dac7d23fbafb"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<ul>"
    + ($P{stampaDataInizioAggiornata} ? "" : ($P{projectStartDate} == null || $P{projectStartDate}.trim().isEmpty() ? "" : "<li><b>Data di inizio del progetto:</b> " + $P{projectStartDate}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>"))
    + ($P{projectEndDate} == null || $P{projectEndDate}.trim().isEmpty() ? "" : "<li><b>Data fine progetto:</b> " + $P{projectEndDate}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{projectDurationInMonths} == null || $P{projectDurationInMonths}.trim().isEmpty() ? "" : "<li><b>Durata del progetto in mesi:</b> " + $P{projectDurationInMonths}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{accordoConsortile} == null || $P{accordoConsortile}.trim().isEmpty() ? "" : "<li><b>Accordo consortile:</b> " + $P{accordoConsortile}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + "</ul>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="358" splitType="Stretch">
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_PROROGA_DURATA_PROGETTO")) && $P{isKA171}))]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="af7bb0e9-c822-4142-8e40-c81548594d1a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["4.2 Rapporto periodico e pagamenti"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="28" width="495" height="13" uuid="57ba6162-83ff-450f-b039-694bc2af80f7">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Calendario dei rapporti periodici e dei pagamenti (articoli 21 e 22)"]]></textFieldExpression>
			</textField>
			<staticText>
				<reportElement mode="Opaque" x="56" y="43" width="352" height="20" backcolor="#C7BBBB" uuid="9d3d2098-fdb7-4a1b-b1fe-c43ea9f97326">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Rapporti]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="408" y="43" width="140" height="20" backcolor="#C7BBBB" uuid="6d2ce980-f057-498f-ac60-a0270a8e04e4">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Pagamenti]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="56" y="63" width="199" height="35" backcolor="#C7BBBB" uuid="627e3f32-65d3-425b-ad63-94582c473615">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Periodi di riferimento]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="255" y="63" width="76" height="35" backcolor="#C7BBBB" uuid="78eebfc2-603a-49b8-bd72-e7c1644b4ffb">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Tipo]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="331" y="63" width="77" height="35" backcolor="#C7BBBB" uuid="65ce221b-8576-4293-949d-49bb9046ed81">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Termine]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="408" y="63" width="71" height="35" backcolor="#C7BBBB" uuid="a44d2079-74ec-4b4c-a5b7-04228e7e1322">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Tipo]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="479" y="63" width="69" height="35" backcolor="#C7BBBB" uuid="408c0a51-ac94-42cc-a951-e8ce4aba6c24">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[Scadenza (termine di pagamento)]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="56" y="98" width="26" height="20" backcolor="#C7BBBB" uuid="d0f4e5f9-c725-4788-a487-bbbe8efc3589">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[PR n.]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="82" y="98" width="88" height="20" backcolor="#C7BBBB" uuid="b95fc663-9ceb-4abe-a08b-c8fffc7e8e26">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[da (data)]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="170" y="98" width="85" height="20" backcolor="#C7BBBB" uuid="d8535b68-f25c-44d2-9b25-2471455530db">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<text><![CDATA[a (data)]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="255" y="98" width="76" height="20" backcolor="#C7BBBB" uuid="01c5f08e-b524-45f0-988b-ff015da1caae">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="331" y="98" width="77" height="20" backcolor="#C7BBBB" uuid="e595821e-3686-486d-bda1-72e6cf5af85a">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="408" y="98" width="71" height="20" backcolor="#C7BBBB" uuid="a8fb6549-8333-47ec-b68b-07c6e8d56c18">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<staticText>
				<reportElement mode="Opaque" x="479" y="98" width="69" height="20" backcolor="#C7BBBB" uuid="7173711b-ffa4-48f9-bc64-98b3511620d5">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#D6D0D0"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<staticText>
				<reportElement x="56" y="118" width="352" height="110" uuid="4d4f9c94-2eab-40eb-ba81-b51a19c14c22">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="1.0" lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="9"/>
				</textElement>
				<text><![CDATA[]]></text>
			</staticText>
			<textField>
				<reportElement x="408" y="118" width="71" height="110" uuid="7779f288-1149-4f5c-bf3b-fc5ada7640ce"/>
				<box>
					<topPen lineWidth="0.25"/>
					<bottomPen lineWidth="0.25"/>
					<rightPen lineWidth="0.25"/>
				</box>
				<textElement verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Prefinanziamento"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="479" y="118" width="69" height="110" uuid="ae29a354-3a9e-44cf-b17a-52cf3106fd50">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["30 giorni"+" \n"
+"dall''entrata in vigore della convenzione"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="56" y="228" width="26" height="65" uuid="cd5d860f-3350-42e1-adce-1a70f6d7e832">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["1"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="82" y="228" width="88" height="65" uuid="f569da82-49c5-421d-be39-c90663f668eb">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{progressReportReportingIntervalDateFrom}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="170" y="228" width="85" height="65" uuid="064d3d13-7cb7-46b0-b7eb-afe0449b0c8e">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{progressReportReportingIntervalDateTo}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="255" y="228" width="76" height="65" uuid="a5869dcc-49ab-463e-b92f-e42007c9408c">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Progress"
+"\nReport"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="331" y="228" width="77" height="65" uuid="44b3e0ef-2f6a-463b-bf16-995a85502d38">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["30 giorni dopo la fine del periodo di riferimento\n"+$P{progressReportReportingIntervalDateEnd}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="408" y="228" width="71" height="65" uuid="4a3f000e-092b-4376-a0e8-aa8647cf4111">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["N/A"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="479" y="228" width="69" height="65" uuid="ba7bd730-5da8-4beb-bdf9-e7e1627ef549">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["N/A"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="56" y="293" width="26" height="65" uuid="43181f09-86be-43dd-9554-08f797e3a60a">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["2"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="82" y="293" width="88" height="65" uuid="015291c1-85b1-4db5-a65c-dabdb0ae3d47">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{finalReportPeriodDateFrom}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="170" y="293" width="85" height="65" uuid="619c0b8f-cfc1-4f71-953c-56f85bfff6d9">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{finalReportPeriodDateTo}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="255" y="293" width="76" height="65" uuid="5c2663d4-d510-4f9e-9b12-3301e54c3cbb">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Rapporto "
+"\nFinale"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="331" y="293" width="77" height="65" uuid="33f6f5eb-f336-45c2-93e7-eb5b705f9f55">
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["60 giorni dopo la fine del periodo di riferimento\n"+$P{finalReportPeriodDateEnd}]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="408" y="293" width="71" height="65" uuid="c6d6c088-77d0-42fb-9f54-33c7bb3977c4">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["Saldo"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="479" y="293" width="69" height="65" uuid="b1724dac-db82-426a-997d-4e17c9e56e1e">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.x" value="px"/>
				</reportElement>
				<box>
					<pen lineColor="#D6D0D0"/>
					<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
					<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#8B8585"/>
				</box>
				<textElement textAlignment="Center" verticalAlignment="Middle">
					<font fontName="Arial" size="9"/>
				</textElement>
				<textFieldExpression><![CDATA["60 giorni dal ricevimento del Rapporto finale"]]></textFieldExpression>
			</textField>
		</band>
		<band height="63" splitType="Prevent">
			<printWhenExpression><![CDATA[(((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}))) && $P{stampaTitoloProrogaInterim}]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="24" isRemoveLineWhenBlank="true" uuid="2de36250-7a9e-42da-aeb9-319239750df5">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="24" uuid="3dc64e2e-32d5-4f55-b8dd-d8dcc99b4259">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["KA121 - Motivazione della richiesta di contributo aggiuntivo e proroga"]]></textFieldExpression>
				</textField>
			</frame>
			<frame>
				<reportElement positionType="Float" x="0" y="50" width="595" height="13" isRemoveLineWhenBlank="true" uuid="37fa7d16-1a34-4299-b2d5-d564e447dba3">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="7a639fbe-54d9-43e9-9374-5320445f39ce">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="67" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneSospensione} && $P{stampaSezioneProroga}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="fb2c0690-6a0d-4bbd-a994-30c37663022c"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="53dd5a89-5133-4409-9de4-e5b2751dd85a"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Sospensione") + 1) + " – "
    : "") + ("Sospensione della durata del progetto")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="14" uuid="7fad60a5-9fa4-47bb-be14-0066d0e302fe"/>
				<textElement markup="html">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<ul>"
    + ($P{dataInizioSospensione} == null || $P{dataInizioSospensione}.trim().isEmpty() ? "" : "<li><b>Data inizio sospensione:</b> " + $P{dataInizioSospensione}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{dataRipresaAttivita} == null || $P{dataRipresaAttivita}.trim().isEmpty() ? "" : "<li><b>Data ripresa attività:</b> " + $P{dataRipresaAttivita}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + ($P{mesiSospensione} == null || $P{mesiSospensione}.trim().isEmpty() ? "" : "<li><b>Numero di mesi sospensione attività:</b> " + $P{mesiSospensione}.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br/>") + "</li>")
    + "</ul>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneRiduzioneBudget}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="757cb37f-c3f7-4df8-975a-e258d1eb5a3d"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="5a0fe37d-f039-4f1c-bdd9-aa32824e008f"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("RiduzioneBudget") + 1) + " – "
    : "") + ("KA121 - Riduzione budget")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="dceaef36-a753-4981-813e-a3a1d73cd82b">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_RIDUZIONE_BUDGET")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_RIDUZIONE_BUDGET") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_RIDUZIONE_BUDGET")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="a5de2ba0-202e-47da-9f1a-845bc79a2b29">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_RIDUZIONE_BUDGET")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="66" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneContributoAggiuntivo}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="2ef53c2f-a15d-4e7c-b339-02ff07e0fd37"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="0bd114ba-ceb6-4cd2-83b1-0c8a82e7cf1f"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("ContributoAggiuntivo") + 1) + " – "
    : "") + ("KA121 - Contributo aggiuntivo")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="c815e02e-6064-40be-b4a2-8a092f53d6ce">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_BUDGET")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_BUDGET") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_BUDGET")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="fc7dfbef-1ff0-40de-ab4c-ae4d4be4ce31">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_BUDGET")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="63" splitType="Prevent">
			<printWhenExpression><![CDATA[((((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}))) && !$P{stampaTitoloProrogaInterim}) && $P{stampaSezioneContributoAggiuntivo}]]></printWhenExpression>
			<frame>
				<reportElement positionType="Float" x="0" y="13" width="595" height="24" isRemoveLineWhenBlank="true" uuid="2ffdc9c3-36e5-4b98-b3e0-b692d9a3e385">
					<printWhenExpression><![CDATA[(($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="24" uuid="da56fcdd-e900-45d0-91c6-2f01ea414512">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="styled">
						<font fontName="Arial" size="11" isBold="true" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA["KA121 - Motivazione della richiesta di contributo aggiuntivo e proroga"]]></textFieldExpression>
				</textField>
			</frame>
			<frame>
				<reportElement positionType="Float" x="0" y="50" width="595" height="13" isRemoveLineWhenBlank="true" uuid="1b18a9da-6903-4fde-aaef-fdd0cd16644e">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="2fc4c1d4-2e2d-4ebe-8b00-48f0f6df679c">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="66" splitType="Prevent">
			<printWhenExpression><![CDATA[((((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}))) && !$P{stampaTitoloProrogaInterim}) && !$P{stampaSezioneContributoAggiuntivo}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="218185b4-c3a6-4b0a-bfc0-253bd24cda8c"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="5da29a5e-6b91-4f83-ad01-91fec8d6a905"/>
				<textFieldExpression><![CDATA["KA121 - Motivazione della richiesta di contributo aggiuntivo e proroga"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="bbc33b8a-d888-48b9-9a1c-90d81f9af235">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="f4ae3aa6-9ea8-4527-b783-2ea0e2d69bee">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_EXP_ADD_GRANT_PROJ")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="66" splitType="Prevent">
			<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_OTHER_REQ")) && $P{isKA121}))]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="01c47795-6c51-465d-a022-4f9c67c9c354"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="458fe448-7a3b-4af3-9067-cb6b219f6f4e"/>
				<textFieldExpression><![CDATA["KA121 - Altre richieste"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="4c98bc35-a10d-4a3a-8d95-b4e62a398365">
					<printWhenExpression><![CDATA[((($P{tipiEmendamento} != null && $P{tipiEmendamento}.contains("EME_RV_KA121_INT_AMEND_OTHER_REQ")) && $P{isKA121}) && ($P{dettagliEmendamenti} != null && $P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_OTHER_REQ") != null && !String.valueOf($P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_OTHER_REQ")).trim().isEmpty()))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="53" y="0" width="495" height="13" uuid="45f95e96-97c9-497d-a453-acfea95b02d6">
						<property name="com.jaspersoft.studio.unit.width" value="px"/>
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
					</reportElement>
					<textElement textAlignment="Left" markup="html">
						<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{dettagliEmendamenti} == null ? "" : (String)$P{dettagliEmendamenti}.get("EME_RV_KA121_INT_AMEND_OTHER_REQ")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="49" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="ce20d183-f2f7-4e4a-9c7e-63a2c4a6e427"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="9e44d478-64f1-4403-b04b-3f76d786a866"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Ucraina") + 1) + " – "
    : "") + ("Emendamento Ucraina")]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{progettiUcrainaPerKa}.containsKey("KA131") && ($P{ucrainaPiuKa} || ((java.util.List) $P{progettiUcrainaPerKa}.get("KA131")).size() > 1)]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="28" uuid="2b32cc55-d878-47ad-b74d-82f67147be54"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{ucrainaPiuKa} ? "<b>KA131</b>" : "<b>Valido per i seguenti progetti:</b>") + "\n" + net.sf.jasperreports.engine.util.JRStringUtil.xmlEncode(String.join("\n", (java.util.List) $P{progettiUcrainaPerKa}.get("KA131")))]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="13" uuid="e1c0cf8b-5b36-44f1-b1ab-c9f80e31b4b5"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 1"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="28" width="495" height="13" uuid="a5c673bd-8159-4d25-ac4d-8bb15a103445"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["L’Allegato 3 (Importi applicabili), Sezione 2 (Supporto individuale per le mobilità fisiche), viene integrato come segue:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="113" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="15" uuid="d1c1b6cb-e8aa-4f9f-914c-ee8724180dba">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Mobilità Staff incoming"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement x="53" y="41" width="495" height="72" uuid="649676db-3db3-458b-89c5-23d8cd29b968"/>
				<staticText>
					<reportElement x="0" y="0" width="247" height="48" uuid="1f861a63-83d9-4702-8526-8abe6b64e05f"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Paese ospitante]]></text>
				</staticText>
				<staticText>
					<reportElement x="247" y="0" width="248" height="24" uuid="f4b8d7a1-89f2-46ab-935b-ba05e4d3d47c"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Partecipante dall’Ucraina]]></text>
				</staticText>
				<staticText>
					<reportElement x="247" y="24" width="248" height="24" uuid="2c288ebc-b4cd-4aa6-98dc-e399ac973f39"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Contributo unitario al giorno]]></text>
				</staticText>
				<staticText>
					<reportElement x="0" y="48" width="247" height="24" uuid="847422ec-7981-493e-8793-5ced4e348fb1"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<text><![CDATA[Italia]]></text>
				</staticText>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="247" y="48" width="248" height="24" uuid="0cd74f36-6954-4fa9-9174-160aa068e978"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA["€ " + ($P{contributoStaffUcraina} == null ? "" : $P{contributoStaffUcraina})]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="128" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="30" uuid="ea8597af-c7f5-4dee-abe9-459685928a8c">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Mobilità Studenti (contributo unitario mensile per mobilità incoming di lunga durata per studio e traineeship)"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement x="53" y="56" width="495" height="72" uuid="2cc39ed2-4bbc-4935-8700-cb593eabc932"/>
				<staticText>
					<reportElement x="0" y="0" width="247" height="48" uuid="4158ad2a-3caa-4341-8d19-eed5dc2519ec"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Paese ospitante]]></text>
				</staticText>
				<staticText>
					<reportElement x="247" y="0" width="248" height="24" uuid="c952aa0c-5469-4803-93e5-d4f94847775d"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Partecipante dall’Ucraina]]></text>
				</staticText>
				<staticText>
					<reportElement x="247" y="24" width="248" height="24" uuid="ef06bace-f2c9-4ca5-af19-12468e6ac41d"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="true"/>
					</textElement>
					<text><![CDATA[Contributo unitario mensile]]></text>
				</staticText>
				<staticText>
					<reportElement x="0" y="48" width="247" height="24" uuid="6117b7b4-dae6-4aab-bcfe-276b130af1e7"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<text><![CDATA[Italia]]></text>
				</staticText>
				<textField textAdjust="StretchHeight" isBlankWhenNull="true">
					<reportElement x="247" y="48" width="248" height="24" uuid="0d846e07-a141-4b3c-9232-1c92842b2f68"/>
					<box padding="3">
						<pen lineWidth="0.5"/>
					</box>
					<textElement textAlignment="Center" verticalAlignment="Middle">
						<font fontName="Arial" size="11" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA["€ " + ($P{contributoStudentiUcraina} == null ? "" : $P{contributoStudentiUcraina})]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="0e64dd8f-0904-4365-a271-628633265313">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tutti gli studenti e i neolaureati ucraini potranno beneficiare del contributo aggiuntivo al supporto individuale per minori opportunità."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="26515da2-3415-4e66-8f7d-c48c24b4ec0e">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Mobilità Studenti (mobilità incoming di breve durata per studio e traineeship)"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="3fdfb51c-4ea9-42d2-bfee-43936bd52f39">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tutti gli studenti e i neolaureati potranno beneficiare del contributo aggiuntivo al supporto individuale per minori opportunità."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="7de565ae-44a0-4f20-87ad-9568ce132864">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 2"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA131}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="4c1300a5-9e7b-4454-baa8-73950b4441af">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Per le categorie di budget non citate nel presente Emendamento, i contributi unitari stabiliti nell’Allegato 3 (Importi applicabili), saranno ugualmente applicati alle attività di mobilità incoming dei partecipanti provenienti dall’Ucraina."]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{progettiUcrainaPerKa}.containsKey("KA121") && ($P{ucrainaPiuKa} || ((java.util.List) $P{progettiUcrainaPerKa}.get("KA121")).size() > 1)]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="28" uuid="f381fb4e-81d2-43dd-967b-fa323dd020a8"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{ucrainaPiuKa} ? "<b>KA121</b>" : "<b>Valido per i seguenti progetti:</b>") + "\n" + net.sf.jasperreports.engine.util.JRStringUtil.xmlEncode(String.join("\n", (java.util.List) $P{progettiUcrainaPerKa}.get("KA121")))]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{progettiUcrainaPerKa}.containsKey("KA122") && ($P{ucrainaPiuKa} || ((java.util.List) $P{progettiUcrainaPerKa}.get("KA122")).size() > 1)]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="28" uuid="a80c0a13-c182-43f5-b9ee-0662e7b22837"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{ucrainaPiuKa} ? "<b>KA122</b>" : "<b>Valido per i seguenti progetti:</b>") + "\n" + net.sf.jasperreports.engine.util.JRStringUtil.xmlEncode(String.join("\n", (java.util.List) $P{progettiUcrainaPerKa}.get("KA122")))]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="13" width="495" height="13" uuid="8c1052b9-899d-47ad-8804-55bd2105f258"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 1"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="28" width="495" height="13" uuid="b8ce649a-6722-4ecc-93ee-c99bdfdf3f8f"/>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Allegato 3 Tariffe applicabili, sezione 3 Il sostegno organizzativo è integrato come segue:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="8242dfe5-3702-4ed2-bdf7-6ee54dec6205">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["[…]\n" + $P{sostegnoOrganizzativoUcraina} + " EUR per partecipante in arrivo dall’Ucraina in attività di mobilità individuale del personale e degli alunni."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="d1e0582b-f13f-4559-8476-6082afadb7b5">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Allegato 3 Tariffe applicabili, sezione 7 “Supporto linguistico” è integrata come segue:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="0b2c066e-52db-44a5-aadd-49a86c36fe55">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["[…]\n" + $P{supportoLinguisticoUcraina} + " EUR per partecipante in arrivo dall’Ucraina."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="96e3821c-e589-4d57-8ef3-b4faad76aa44">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["In aggiunta, " + $P{supportoLinguisticoAggiuntivoUcraina} + " EUR per partecipante ucraino idoneo per il supporto linguistico online che non può riceverlo a causa dell’indisponibilità della lingua o del livello appropriato."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="5443c2f4-914f-45bd-959d-3a2516849bac">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 2"]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaSezioneUcraina} && $P{stampaUcrainaKA121oKA122}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="48eadaa8-fc1d-4430-aaf7-164d40dbdf5d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Per le categorie di budget che non sono menzionate nel presente addendum, i costi unitari definiti nell’allegato 3 si applicano anche alle attività di mobilità in entrata dei partecipanti provenienti dall’Ucraina."]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaUcraina}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="ea77667c-bc15-4309-ac43-5622e346e648">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{ucrainaPiuKa} ? "<style isUnderline=\"false\">PER TUTTI</style>\n" : "") + "Articolo 3"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="28" width="495" height="13" uuid="d37d09c3-8396-4eca-87fc-171ca13af3dc"/>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Tutte le altre disposizioni della Convenzione nr. <b>" + $P{projectCode} + "</b> e dei suoi Allegati non riportate nel presente Emendamento sono da considerarsi invariate."]]></textFieldExpression>
			</textField>
		</band>
		<band height="41" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{stampaUcraina}]]></printWhenExpression>
			<textField textAdjust="StretchHeight" isBlankWhenNull="true">
				<reportElement x="53" y="13" width="495" height="13" uuid="8dc3926f-c00c-41b3-b487-97639ccec755">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Articolo 4"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="28" width="495" height="13" uuid="40dfee3b-a2da-4077-9d90-11102c59f74d"/>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Il presente Emendamento costituisce parte integrante della Convenzione ed entrerà in vigore alla data della firma dell’ultima parte."]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneDenominazione}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="ee1abfb1-4441-4ebe-9fdb-9dec12ae85b8"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="891864f1-5205-4266-8b76-4b550da3bb92"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Denominazione") + 1) + " – "
    : "") + ("Denominazione dell’organizzazione")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="80275d9d-5f81-4769-9e71-6e9140b53243">
					<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_DENOMINAZIONE")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_DENOMINAZIONE")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="4466e2f0-8c90-4a3f-a39e-a6fbbe59bd51"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_DENOMINAZIONE")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneSedeLegale}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="02e1760d-ad23-4680-92db-96d69ff78e61"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="79418e5f-f867-427c-9b98-ad0347df4b1f"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("SedeLegale") + 1) + " – "
    : "") + ("Indirizzo Sede Legale")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="e48095db-84b0-4429-9e2d-b57cdffe3dd0">
					<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_INDIRIZZO_SEDE")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="66214d73-e84e-4d8d-8aaf-bf2ff8f2ad73"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[((String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_INDIRIZZO_SEDE")).replaceAll($P{etichettaSedePrecedentePV}, "Indirizzo Sede Legale")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezionePEC}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="5576b256-718b-4678-a812-7dc5fb3e9927"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="5a9dc66f-5373-4ce2-aa4f-9318db9cf454"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("PEC") + 1) + " – "
    : "") + ("Indirizzo PEC")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="2c82c4f7-bfbe-4cae-bd10-e24ac921d73a">
					<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_PEC")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_PEC")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="392c5a6e-b12e-4260-bcdc-035ce4abef3c"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_PEC")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneCoordinateBancarie}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="2bbbeb57-a6e9-4b4b-bd5b-fa42f6f83fbf"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="cb3ca1e4-5c72-499e-84c6-97f750cdf5a3"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("CoordinateBancarie") + 1) + " – "
    : "") + ("Coordinate bancarie")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="48bf7794-5652-49d8-915c-06ebc0217c7c">
					<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_IBAN")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_IBAN")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="8b2636fa-0498-4aeb-abdb-a88955614c7d"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_IBAN")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneCUP}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="88b95fc3-726d-4d5d-958f-77465e6de97a"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="8de4a043-1af6-49ea-9c36-bae0076961aa"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("CUP") + 1) + " – "
    : "") + ("Codice CUP")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="16ec19d4-560a-4f42-acc6-0badce88aec8">
					<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_CUP")) && $P{codiciEmendamentoPV}.contains("EME_RV_DATI_ORG_CUP")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="45fad721-9311-419b-8076-abb954f1fb68"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_DATI_ORG_CUP")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneRappresentanteLegale}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="b06811da-f39b-4fba-8613-2b21e9802472"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="c0ad7020-4977-4e4d-a43c-72b7d22c3e0c"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("RappresentanteLegale") + 1) + " – "
    : "") + ("Rappresentante legale")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="26d6f2dc-3b8d-413b-a8bb-f256abe8cfa5">
					<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL")) && $P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="cbf0d804-dba3-4ea4-a43c-d02c665b91c4"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_RL")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL")) && ($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="24d52584-5e70-40de-88d5-0a17e9810dc6"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si comunica che, a seguito di tale cambiamento, il Beneficiario sarà pertanto rappresentato ai fini della firma relativa agli atti della Convenzione in oggetto " + ($P{rappresentanteLegale} != null && !$P{rappresentanteLegale}.trim().isEmpty() ? "da " + $P{rappresentanteLegale}.trim() : "dal nuovo Rappresentante Legale sopra indicato") + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezionePartner}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="df8c631f-fa92-4eee-90d2-a3d188d2c2f9"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="acfe0018-7cb2-4681-9766-b6f4949e249e"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("Partner") + 1) + " – "
    : "") + ($P{isRinunciaPartnerPV} ? "Rinuncia e ridistribuzione del budget" : $P{isSostituzionePartnerPV} ? "Sostituzione dei partner o membri di consorzio" : "Inserimento di partner o membri di consorzio")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="6afdca31-aa8a-43d4-adcf-186a1ff03f66">
					<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isPartnerPV})]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="13" uuid="a5db95de-36d3-4e33-9e8f-3849d9687ad4"/>
					<textElement>
						<font fontName="Arial" size="12"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{isRinunciaPartnerPV}
    ? "Si comunica l’autorizzazione alla ridistribuzione del budget tra i restanti " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + "."
    : $P{isSostituzionePartnerPV}
        ? "In base a quanto previsto dalla " + ($P{riferimentoConvenzionePartner} == null || $P{riferimentoConvenzionePartner}.trim().isEmpty() ? "Convenzione" : $P{riferimentoConvenzionePartner}.trim()) + ", si autorizza la sostituzione dei seguenti " + ($P{kaPV}.contains("121") ? "membri di consorzio:" : "partner:")
    : ($P{kaPV}.contains("121") ? "Si autorizza l’introduzione dei seguenti membri di consorzio:" : "Si autorizza l’introduzione dei seguenti nuovi partner:")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="29" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE")]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="16" uuid="73a7bf89-a73c-487b-8339-239fee9f7d56"/>
				<textElement markup="html">
					<font fontName="Arial" size="12" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_PARTNER_USCENTE")]]></textFieldExpression>
			</textField>
		</band>
		<band height="29" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="16" uuid="3f996e7c-62b5-45a0-a70c-adf24cc53481"/>
				<textElement markup="html">
					<font fontName="Arial" size="12" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_PARTNER_ENTRANTE")]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isRinunciaPartnerPV})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="28841c6d-b9ba-48d1-bdc1-5edc933c0ebb"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["In base a quanto previsto dalla " + ($P{riferimentoConvenzionePartner} == null || $P{riferimentoConvenzionePartner}.trim().isEmpty() ? "Convenzione" : $P{riferimentoConvenzionePartner}.trim()) + " e visto quanto sopra riportato, tutta la quota di budget non utilizzata dai " + ($P{kaPV}.contains("121") ? "membri di consorzio uscenti" : "partner uscenti") + " e le relative attività vengono ridistribuite ai restanti " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isSostituzionePartnerPV})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="b49854ca-fb80-4ada-92d0-b267c241ae87"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Pertanto, la quota di budget non utilizzata dai precedenti partner viene riassegnata ai nuovi partner subentranti, secondo quanto sopra indicato."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isSostituzionePartnerPV} || ($P{isAggiuntaPartnerPV} && !$P{kaPV}.contains("171") && !$P{kaPV}.contains("121")))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="96a81964-b31c-4451-80ef-42c041f52ec9"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si ricorda che le date indicate per l’inizio delle attività dei nuovi " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + " costituiscono anche l’inizio del relativo periodo di ammissibilità delle spese."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isAggiuntaPartnerPV} && $P{kaPV}.contains("171"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="cced1e72-a882-4fd5-8465-7502c060c70f"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["L’AN acquisisce le modifiche autorizzate in relazione al progetto n. " + $P{projectCode} + " a partire dalla data di ricezione delle richieste da parte dell’Agenzia Nazionale, come sopra specificato."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_PARTNER_ENTRANTE")) && ($P{isAggiuntaPartnerPV} && $P{kaPV}.contains("171"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="f21b0543-9c0f-4946-8462-7fa599cc0c0c"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["I partner autorizzati sono già stati introdotti nel sistema “Beneficiary Module” e sono pertanto disponibili all’interno dell’elenco partner del vostro progetto."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaAvvisoAllegatoSezionePartner} && !$P{stampaAvvisoAllegatoSezioneDG}]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="216e937e-1a31-5447-9c4b-1e5c264b8b7b">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si informa inoltre che a partire da oggi l''Allegato I emendato è disponibile sulla piattaforma myErasmus nella sezione Dossier Progetti nel tab Risorse Utili,  per la Convenzione Cod. Prog. " + $P{projectCode} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneOrganizzazioniSupporto}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="8de75e13-dc59-43c1-aa59-f89ce15dd435"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="5054bb8c-aded-40bc-a167-5fb68ace7485"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("OrganizzazioniSupporto") + 1) + " – "
    : "") + ($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") ? ($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE") ? "Dettaglio della sostituzione dell’Organizzazione di Supporto" : "Presa visione eliminazione dell’Organizzazione di Supporto") : "Presa visione inserimento di una nuova Organizzazione di Supporto")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="e4b32c96-d6ac-45a0-8109-7d47298c7fc4">
					<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE"))]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="43a9d31d-1a3a-44ca-a63a-9425c299e560"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") ? (($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") && $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE")) ? "<b>Organizzazione di supporto uscente</b><br/>" : "") + $P{dettaglioOrganizzazioneUscentePV} : $P{dettaglioOrganizzazioneEntrantePV}]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="29" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE") || $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE")) && $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_ENTRANTE") && $P{codiciEmendamentoPV}.contains("EME_RV_ENTE_USCENTE")]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="16" uuid="d10f878c-b68f-423b-9856-dc35accabadc"/>
				<textElement markup="html">
					<font fontName="Arial" size="12" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Organizzazioni di supporto subentranti</b><br/>" + $P{dettaglioOrganizzazioneEntrantePV}]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneForzaMaggiore}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="0bc81bda-07be-40ee-a106-bcc794e12fb6"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="862ed3db-84be-4980-aeba-ad29fcf90a63"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("ForzaMaggiore") + 1) + " – "
    : "") + ("Causa di forza maggiore")]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="16" isRemoveLineWhenBlank="true" uuid="a9e1441b-3dbe-40a7-b6b6-c592671c813a">
					<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")) && $P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="16" uuid="7aaa0c53-f8e1-4ec4-899c-118eb8724493"/>
					<textElement markup="html">
						<font fontName="Arial" size="12" isBold="false"/>
					</textElement>
					<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_FORZA_MAGGIORE")]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniPV} && $P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE") && $P{noteParerePositivoPV} != null && !$P{noteParerePositivoPV}.trim().isEmpty()]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="5c1f8a3e-2d4b-4f6a-9b7c-1e0d2f3a4b51"/>
				<textElement markup="html">
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{noteParerePositivoPV}]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE")) && ($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="ac781f09-d79f-4599-9d35-231fbc86881e"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si ricorda nell’Erasmus+ project management and reporting tool (BM):\n• Spuntare la casella “Force majeure”.\n• Nella relativa sezione “Force majeure explanations” potrete riportare i riferimenti della presente nota di autorizzazione."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[!$P{stampaSezioniPV} && ($P{isPartnerPV})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="76012c25-92cc-461f-bf07-5d8d8bf4fbee"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{isRinunciaPartnerPV}
    ? "Si comunica l’autorizzazione alla ridistribuzione del budget tra i restanti " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + "."
    : $P{isSostituzionePartnerPV}
        ? "In base a quanto previsto dalla " + ($P{riferimentoConvenzionePartner} == null || $P{riferimentoConvenzionePartner}.trim().isEmpty() ? "Convenzione" : $P{riferimentoConvenzionePartner}.trim()) + ", si autorizza la sostituzione dei seguenti " + ($P{kaPV}.contains("121") ? "membri di consorzio:" : "partner:")
    : ($P{kaPV}.contains("121") ? "Si autorizza l’introduzione dei seguenti membri di consorzio:" : "Si autorizza l’introduzione dei seguenti nuovi partner:")]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[!$P{stampaSezioniPV} && ($P{numeroCasistichePV} > 1 && $P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="3ca60477-0101-490d-8c31-0bab1589b3d1"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Per la causa di forza maggiore, l’Agenzia Nazionale comunica quanto riportato di seguito a seguito della valutazione della documentazione trasmessa."]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Prevent">
			<printWhenExpression><![CDATA[!$P{stampaSezioniPV} && $P{numeroCasistichePV} > 1]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="35e9264d-4417-40da-b52e-b19497dcb55e"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="ee74082d-fe82-4712-83e0-8a79d636aaa9"/>
				<textFieldExpression><![CDATA["Dettaglio delle variazioni"]]></textFieldExpression>
			</textField>
			<frame>
				<reportElement positionType="Float" x="0" y="53" width="595" height="13" isRemoveLineWhenBlank="true" uuid="e379b028-9682-4cec-9a03-d580ade3ebc2">
					<printWhenExpression><![CDATA[!$P{stampaSezioniPV} && (true)]]></printWhenExpression>
				</reportElement>
				<textField textAdjust="StretchHeight">
					<reportElement x="53" y="0" width="495" height="13" uuid="5953a270-2dc8-406f-8f7f-1e5ecf3de1fe">
						<property name="com.jaspersoft.studio.unit.height" value="px"/>
						<property name="com.jaspersoft.studio.unit.y" value="px"/>
					</reportElement>
					<textElement markup="html">
						<font fontName="Arial" size="12"/>
					</textElement>
					<textFieldExpression><![CDATA[$P{validazioniConDettagliSupportoPV}]]></textFieldExpression>
				</textField>
			</frame>
		</band>
		<band height="26" splitType="Prevent">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[($P{validazioniConDettagliSupportoPV} != null && !$P{validazioniConDettagliSupportoPV}.trim().isEmpty()) && (!$P{stampaSezioniPV} && $P{numeroCasistichePV} <= 1
    && !($P{codiciEmendamentoPV}.isEmpty() && Boolean.TRUE.equals($P{stampaAvvisoAllegatoI})))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="4c5dc7e7-efcd-4e8a-9378-31b89cef1649">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<textElement markup="html">
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{validazioniConDettagliSupportoPV}]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[!$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_REFERENTE_RL"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="8725acaa-f244-476d-b4bc-1fd9bca4d5e2"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si comunica che, a seguito di tale cambiamento, il Beneficiario sarà pertanto rappresentato ai fini della firma relativa agli atti della Convenzione in oggetto " + ($P{rappresentanteLegale} != null && !$P{rappresentanteLegale}.trim().isEmpty() ? "da " + $P{rappresentanteLegale}.trim() : "dal nuovo Rappresentante Legale sopra indicato") + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[!$P{stampaSezioniPV} && ($P{isRinunciaPartnerPV})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="51895e89-eb0f-4b28-a602-8c0d7f962456"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["In base a quanto previsto dalla " + ($P{riferimentoConvenzionePartner} == null || $P{riferimentoConvenzionePartner}.trim().isEmpty() ? "Convenzione" : $P{riferimentoConvenzionePartner}.trim()) + " e visto quanto sopra riportato, tutta la quota di budget non utilizzata dai " + ($P{kaPV}.contains("121") ? "membri di consorzio uscenti" : "partner uscenti") + " e le relative attività vengono ridistribuite ai restanti " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[!$P{stampaSezioniPV} && ($P{isSostituzionePartnerPV})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="9282e505-b0e9-42f1-b70a-8623375745ba"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Pertanto, la quota di budget non utilizzata dai precedenti partner viene riassegnata ai nuovi partner subentranti, secondo quanto sopra indicato."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[!$P{stampaSezioniPV} && ($P{isSostituzionePartnerPV} || ($P{isAggiuntaPartnerPV} && !$P{kaPV}.contains("171") && !$P{kaPV}.contains("121")))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="62f33243-b44a-4608-88b3-3dd6174bd278"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si ricorda che le date indicate per l’inizio delle attività dei nuovi " + ($P{kaPV}.contains("121") ? "membri di consorzio" : "partner") + " costituiscono anche l’inizio del relativo periodo di ammissibilità delle spese."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[!$P{stampaSezioniPV} && ($P{isAggiuntaPartnerPV} && $P{kaPV}.contains("171"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="67c8f99f-0cd2-4b20-8c95-9e454426b3d1"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["L’AN acquisisce le modifiche autorizzate in relazione al progetto n. " + $P{projectCode} + " a partire dalla data di ricezione delle richieste da parte dell’Agenzia Nazionale, come sopra specificato."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[!$P{stampaSezioniPV} && ($P{isAggiuntaPartnerPV} && $P{kaPV}.contains("171"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="3aadb646-1fcd-4a17-a915-85074e96cba0"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["I partner autorizzati sono già stati introdotti nel sistema “Beneficiary Module” e sono pertanto disponibili all’interno dell’elenco partner del vostro progetto."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[!$P{stampaSezioniPV} && $P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE") && $P{noteParerePositivoPV} != null && !$P{noteParerePositivoPV}.trim().isEmpty()]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="8e2b6d4f-7a1c-4e3b-a5d9-3f6c0b2e7d18"/>
				<textElement markup="html">
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{noteParerePositivoPV}]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[!$P{stampaSezioniPV} && ($P{codiciEmendamentoPV}.contains("EME_RV_FORZA_MAGGIORE"))]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="010b5312-7d82-4db6-ad00-c8001834a4ea"/>
				<textElement>
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si ricorda nell’Erasmus+ project management and reporting tool (BM):\n• Spuntare la casella “Force majeure”.\n• Nella relativa sezione “Force majeure explanations” potrete riportare i riferimenti della presente nota di autorizzazione."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26" splitType="Prevent">
			<printWhenExpression><![CDATA[((($P{isPartnerPV} && ($P{kaPV}.matches("KA2[0-9]{0,2}(?:-[A-Z]+)?")
    || ($P{kaPV}.isEmpty() && $P{projectCode} != null
        && $P{projectCode}.matches("(?i).*-KA2[0-9]{0,2}(?:-.*)?"))))
    || (($P{kaPV}.matches("KA(210|220)-(SCH|ADU|HED)")
        || ($P{kaPV}.matches("KA(210|220)") && $P{settorePV}.matches("SCH|ADU|HED")))
        && $P{codiciEmendamentoPV}.isEmpty() && Boolean.TRUE.equals($P{stampaAvvisoAllegatoI}))) && !$P{stampaAvvisoAllegatoSezioneDG} && !$P{stampaAvvisoAllegatoSezionePartner}) && !$P{codiciEmendamentoPV}.isEmpty()]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="13" width="495" height="13" uuid="9c7aabd2-7d10-4223-8abe-6e0b7952f857">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si informa inoltre che a partire da oggi l''Allegato I emendato è disponibile sulla piattaforma myErasmus nella sezione Dossier Progetti nel tab Risorse Utili,  per la Convenzione Cod. Prog. " + $P{projectCode} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="66" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneRevisioneAllegato}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="85fdd438-61d2-4e87-95d7-2d4ab2874aaa"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="32115d4a-928b-4591-9fee-66045c903276"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("RevisioneAllegato") + 1) + " – "
    : "") + ("Revisione dell’Allegato I")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="13" uuid="8e01b387-c9f3-40aa-a2ac-1577a8ab382f">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Si informa inoltre che a partire da oggi l''Allegato I emendato è disponibile sulla piattaforma myErasmus nella sezione Dossier Progetti nel tab Risorse Utili,  per la Convenzione Cod. Prog. " + $P{projectCode} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezionePersonaContatto}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="d55cb981-21c9-4b7f-86d5-da761f90cee4"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="6a4f4720-f776-4c40-a1be-dd314064e260"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("PersonaContatto") + 1) + " – "
    : "") + ("Nuova Persona di Contatto")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="16" uuid="870e5dc5-568c-4163-9a87-82bedfe38b8b"/>
				<textElement markup="html">
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_PC")]]></textFieldExpression>
			</textField>
		</band>
		<band height="69" splitType="Prevent">
			<printWhenExpression><![CDATA[$P{stampaSezioneReferenteOLS}]]></printWhenExpression>
			<line>
				<reportElement x="53" y="26" width="495" height="1" uuid="07698fbf-6fb8-4acd-af13-585c8748e902"/>
				<graphicElement>
					<pen lineWidth="0.5" lineColor="#AAAAAA"/>
				</graphicElement>
			</line>
			<textField textAdjust="StretchHeight">
				<reportElement style="TitoloSezioneEmendamento" x="53" y="32" width="495" height="17" uuid="01fb222f-94e4-42fd-b5e1-e7e40779e0e8"/>
				<textFieldExpression><![CDATA[($P{sezioniEmendamentoStampate}.size() > 1
    ? "Sezione " + ($P{sezioniEmendamentoStampate}.indexOf("ReferenteOLS") + 1) + " – "
    : "") + ("Altra Persona di Contatto OLS (Online Linguistic Support - KA1)")]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="53" width="495" height="16" uuid="25c34380-d7d1-49ca-bd04-8a5bc3459205"/>
				<textElement markup="html">
					<font fontName="Arial" size="12"/>
				</textElement>
				<textFieldExpression><![CDATA[(String)$P{dettagliVariazioniPV}.get("EME_RV_REFERENTE_OLS")]]></textFieldExpression>
			</textField>
		</band>
		<band height="50"/>
		<band height="177" splitType="Prevent">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="15" uuid="589fe62c-e7fa-4da5-adae-912a10db0625">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="12" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA[Boolean.TRUE.equals($P{hasMultipleProjectCodes}) ? "Le variazioni sopra elencate sono richieste per i seguenti progetti:" : "Le variazioni sopra elencate sono richieste per il seguente progetto:"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="23" width="495" height="13" uuid="df88f900-dddf-4d85-b7c0-102370570d19">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="html">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[($P{contattiPrimariPV} != null || Boolean.TRUE.equals($P{hasMultipleProjectCodes}))
        && $P{projectCodes} != null && !$P{projectCodes}.isBlank() ? $P{projectCodes}
    : "<ul><li>" + net.sf.jasperreports.engine.util.JRStringUtil.xmlEncode(java.util.Objects.toString($P{projectCode}, "")) + "</li></ul>"]]></textFieldExpression>
			</textField>
			<textField>
				<reportElement positionType="Float" x="53" y="49" width="495" height="17" uuid="2bf417e8-9c15-4bc9-b32d-a2a4dc37ace4">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["Cordiali saluti,"]]></textFieldExpression>
			</textField>
			<textField>
				<reportElement positionType="Float" x="140" y="84" width="408" height="54" uuid="2bef9e1a-82f3-4a91-acbb-baaf5ed7963d">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font size="12"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>La Dirigente Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDott.ssa Sara Pagliai\no Funzionaria Amministrativa sua delegata"]]></textFieldExpression>
			</textField>
			<textField>
				<reportElement positionType="Float" x="200" y="141" width="348" height="32" uuid="4e4d4444-6487-4022-a1ed-6d7165b4d70b">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font size="8"/>
				</textElement>
				<textFieldExpression><![CDATA["Documento informatico firmato digitalmente ai sensi del T.U. 445/2000 e del D.Lgs  82/2005 e rispettive norme collegate, il quale sostituisce il documento cartaceo e la firma autografa."]]></textFieldExpression>
			</textField>
		</band>
	</detail>
	<pageFooter>
		<band height="89" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="pixel"/>
			<image>
				<reportElement x="0" y="0" width="595" height="89" uuid="57e90301-bbff-431d-b6ba-9b98ba3418b5"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
		</band>
	</pageFooter>
</jasperReport>
', '2023-10-27', '2444-12-31', 'c45c7e49-98ca-4723-9d98-3f6ff49f6a10'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('25fd5f9d-6c96-4a06-a3cf-1358c628c5e9'::uuid, 'RIP_CHECKLIST', 'Checklist', '
<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="Checklist_Rapporti_Intermedi" pageWidth="595" pageHeight="842" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="d96b8c7f-9317-4c0b-9314-e4f009d99876">
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<property name="com.jaspersoft.studio.report.description" value=""/>
	<style name="Table_TH" mode="Opaque" backcolor="#384557">
		<box>
			<pen lineWidth="0.5" lineColor="#7D7D7D"/>
			<topPen lineWidth="0.5" lineColor="#7D7D7D"/>
			<leftPen lineWidth="0.5" lineColor="#7D7D7D"/>
			<bottomPen lineWidth="0.5" lineColor="#7D7D7D"/>
			<rightPen lineWidth="0.5" lineColor="#7D7D7D"/>
		</box>
	</style>
	<style name="Table_CH" mode="Opaque" backcolor="#BFE1FF">
		<box>
			<pen lineWidth="0.5" lineColor="#7D7D7D"/>
			<topPen lineWidth="0.5" lineColor="#7D7D7D"/>
			<leftPen lineWidth="0.5" lineColor="#7D7D7D"/>
			<bottomPen lineWidth="0.5" lineColor="#7D7D7D"/>
			<rightPen lineWidth="0.5" lineColor="#7D7D7D"/>
		</box>
	</style>
	<style name="Table_TD" mode="Opaque" backcolor="#FFFFFF">
		<box>
			<pen lineWidth="0.5" lineColor="#7D7D7D"/>
			<topPen lineWidth="0.5" lineColor="#7D7D7D"/>
			<leftPen lineWidth="0.5" lineColor="#7D7D7D"/>
			<bottomPen lineWidth="0.5" lineColor="#7D7D7D"/>
			<rightPen lineWidth="0.5" lineColor="#7D7D7D"/>
		</box>
	</style>
	<style name="Table 1_TH" mode="Opaque" backcolor="#384557">
		<box>
			<pen lineWidth="0.5" lineColor="#898989"/>
			<topPen lineWidth="0.5" lineColor="#898989"/>
			<leftPen lineWidth="0.5" lineColor="#898989"/>
			<bottomPen lineWidth="0.5" lineColor="#898989"/>
			<rightPen lineWidth="0.5" lineColor="#898989"/>
		</box>
	</style>
	<style name="Table 1_CH" mode="Opaque" backcolor="#BFE1FF">
		<box>
			<pen lineWidth="0.5" lineColor="#898989"/>
			<topPen lineWidth="0.5" lineColor="#898989"/>
			<leftPen lineWidth="0.5" lineColor="#898989"/>
			<bottomPen lineWidth="0.5" lineColor="#898989"/>
			<rightPen lineWidth="0.5" lineColor="#898989"/>
		</box>
	</style>
	<style name="Table 1_TD" mode="Opaque" backcolor="#FFFFFF">
		<box>
			<pen lineWidth="0.5" lineColor="#898989"/>
			<topPen lineWidth="0.5" lineColor="#898989"/>
			<leftPen lineWidth="0.5" lineColor="#898989"/>
			<bottomPen lineWidth="0.5" lineColor="#898989"/>
			<rightPen lineWidth="0.5" lineColor="#898989"/>
		</box>
	</style>
	<style name="Table 2_TH" mode="Opaque" backcolor="#2F5495">
		<box>
			<pen lineWidth="0.5" lineColor="#828282"/>
			<topPen lineWidth="0.5" lineColor="#828282"/>
			<leftPen lineWidth="0.5" lineColor="#828282"/>
			<bottomPen lineWidth="0.5" lineColor="#828282"/>
			<rightPen lineWidth="0.5" lineColor="#828282"/>
		</box>
	</style>
	<style name="Table 2_CH" mode="Opaque" backcolor="#2F5495">
		<box>
			<pen lineWidth="0.5" lineColor="#828282"/>
			<topPen lineWidth="0.5" lineColor="#828282"/>
			<leftPen lineWidth="0.5" lineColor="#828282"/>
			<bottomPen lineWidth="0.5" lineColor="#828282"/>
			<rightPen lineWidth="0.5" lineColor="#828282"/>
		</box>
	</style>
	<style name="Table 2_TD" mode="Opaque" backcolor="#FFFFFF">
		<box>
			<pen lineWidth="0.5" lineColor="#828282"/>
			<topPen lineWidth="0.5" lineColor="#828282"/>
			<leftPen lineWidth="0.5" lineColor="#828282"/>
			<bottomPen lineWidth="0.5" lineColor="#828282"/>
			<rightPen lineWidth="0.5" lineColor="#828282"/>
		</box>
	</style>
	<style name="Table 3_TH" mode="Opaque" backcolor="#F0F8FF">
		<box>
			<pen lineWidth="0.5" lineColor="#8E8E8E"/>
			<topPen lineWidth="0.5" lineColor="#8E8E8E"/>
			<leftPen lineWidth="0.5" lineColor="#8E8E8E"/>
			<bottomPen lineWidth="0.5" lineColor="#8E8E8E"/>
			<rightPen lineWidth="0.5" lineColor="#8E8E8E"/>
		</box>
	</style>
	<style name="Table 3_CH" mode="Opaque" backcolor="#2F5495">
		<box>
			<pen lineWidth="0.5" lineColor="#8E8E8E"/>
			<topPen lineWidth="0.5" lineColor="#8E8E8E"/>
			<leftPen lineWidth="0.5" lineColor="#8E8E8E"/>
			<bottomPen lineWidth="0.5" lineColor="#8E8E8E"/>
			<rightPen lineWidth="0.5" lineColor="#8E8E8E"/>
		</box>
	</style>
	<style name="Table 3_TD" mode="Opaque" backcolor="#FFFFFF">
		<box>
			<pen lineWidth="0.5" lineColor="#8E8E8E"/>
			<topPen lineWidth="0.5" lineColor="#8E8E8E"/>
			<leftPen lineWidth="0.5" lineColor="#8E8E8E"/>
			<bottomPen lineWidth="0.5" lineColor="#8E8E8E"/>
			<rightPen lineWidth="0.5" lineColor="#8E8E8E"/>
		</box>
	</style>
	<style name="Table 4_TH" mode="Opaque" backcolor="#F0F8FF">
		<box>
			<pen lineWidth="0.5" lineColor="#8B8B8C"/>
			<topPen lineWidth="0.5" lineColor="#8B8B8C"/>
			<leftPen lineWidth="0.5" lineColor="#8B8B8C"/>
			<bottomPen lineWidth="0.5" lineColor="#8B8B8C"/>
			<rightPen lineWidth="0.5" lineColor="#8B8B8C"/>
		</box>
	</style>
	<style name="Table 4_CH" mode="Opaque" backcolor="#2F5495">
		<box>
			<pen lineWidth="0.5" lineColor="#8B8B8C"/>
			<topPen lineWidth="0.5" lineColor="#8B8B8C"/>
			<leftPen lineWidth="0.5" lineColor="#8B8B8C"/>
			<bottomPen lineWidth="0.5" lineColor="#8B8B8C"/>
			<rightPen lineWidth="0.5" lineColor="#8B8B8C"/>
		</box>
	</style>
	<style name="Table 4_TD" mode="Opaque" backcolor="#FFFFFF">
		<box>
			<pen lineWidth="0.5" lineColor="#8B8B8C"/>
			<topPen lineWidth="0.5" lineColor="#8B8B8C"/>
			<leftPen lineWidth="0.5" lineColor="#8B8B8C"/>
			<bottomPen lineWidth="0.5" lineColor="#8B8B8C"/>
			<rightPen lineWidth="0.5" lineColor="#8B8B8C"/>
		</box>
	</style>
	<subDataset name="Dataset1" uuid="ee59b91f-7ca4-4fc2-b585-d9f61004cda6">
		<queryString>
			<![CDATA[]]>
		</queryString>
		<field name="proprieta" class="java.lang.String"/>
		<field name="valore" class="java.lang.String"/>
	</subDataset>
	<subDataset name="Dataset2" uuid="23bbdee5-3692-42d0-8e13-895c37d2e676">
		<queryString>
			<![CDATA[]]>
		</queryString>
	</subDataset>
	<subDataset name="CheckListDataSet" uuid="e4e22c7a-0e2a-4843-9c82-f166f5c1ca54">
		<queryString>
			<![CDATA[]]>
		</queryString>
		<field name="campo" class="java.lang.String"/>
		<field name="valore" class="java.lang.String"/>
		<field name="gruppo" class="java.lang.String"/>
		<group name="gruppo">
			<groupExpression><![CDATA[$F{gruppo}]]></groupExpression>
		</group>
	</subDataset>
	<subDataset name="WPDataSet" uuid="06305e64-a856-4b90-a9ac-dff97c521a81">
		<queryString>
			<![CDATA[]]>
		</queryString>
		<field name="tipologia" class="java.lang.String"/>
		<field name="titolo" class="java.lang.String"/>
		<field name="stato" class="java.lang.String"/>
	</subDataset>
	<subDataset name="CheckListDataSet2" uuid="c1c0865a-0c6c-4284-8a78-180f027efbc8">
		<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
		<queryString>
			<![CDATA[]]>
		</queryString>
		<field name="gruppo" class="java.lang.String"/>
		<field name="campo" class="java.lang.String"/>
		<field name="valore" class="java.lang.String"/>
		<group name="gruppo">
			<groupExpression><![CDATA[$F{gruppo}]]></groupExpression>
		</group>
	</subDataset>
	<parameter name="isBozza" class="java.lang.Boolean"/>
	<parameter name="actionTypeCode" class="java.lang.String"/>
	<parameter name="data" class="java.lang.String"/>
	<parameter name="tipoReport" class="java.lang.String"/>
	<parameter name="note" class="java.lang.String"/>
	<parameter name="descrizioneItalianoSettore" class="java.lang.String"/>
	<parameter name="checklist" class="net.sf.jasperreports.engine.data.JRBeanCollectionDataSource"/>
	<parameter name="tabella" class="net.sf.jasperreports.engine.data.JRBeanCollectionDataSource"/>
	<parameter name="checklist2" class="net.sf.jasperreports.engine.data.JRBeanCollectionDataSource"/>
	<parameter name="workPackage" class="net.sf.jasperreports.engine.data.JRBeanCollectionDataSource"/>
	<parameter name="partenariati" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="firmatario" class="java.lang.String"/>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="802">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="80" y="170" width="400" height="400" uuid="96a6a5a9-5f59-487e-b10c-8a3170c7df66">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="151" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="593" height="151" uuid="97e74663-f946-40b3-bb0b-2a4ac7a5a01a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<imageExpression><![CDATA["images/header_sollecito.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<columnHeader>
		<band height="3"/>
	</columnHeader>
	<detail>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="af6f869b-3d30-459b-9038-1252740c8df0">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Center" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>" + $P{tipoReport} + " " + $P{actionTypeCode}  + " Settore " + $P{descrizioneItalianoSettore} + "\n" + $P{partenariati} + "</b>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="30">
			<componentElement>
				<reportElement x="53" y="0" width="495" height="30" uuid="5fa10778-1309-4128-8c52-6330d6dc64b0">
					<property name="com.jaspersoft.studio.layout" value="com.jaspersoft.studio.editor.layout.VerticalRowLayout"/>
					<property name="com.jaspersoft.studio.table.style.table_header" value="Table_TH"/>
					<property name="com.jaspersoft.studio.table.style.column_header" value="Table_CH"/>
					<property name="com.jaspersoft.studio.table.style.detail" value="Table_TD"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<jr:table xmlns:jr="http://jasperreports.sourceforge.net/jasperreports/components" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports/components http://jasperreports.sourceforge.net/xsd/components.xsd">
					<datasetRun subDataset="Dataset1" uuid="df07c143-addc-4931-9493-f3c5a555280c">
						<dataSourceExpression><![CDATA[$P{tabella}]]></dataSourceExpression>
					</datasetRun>
					<jr:columnGroup width="495" uuid="1e9d6940-7c3d-4352-8a14-8535d5d6bcd7">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonne [2]"/>
						<jr:tableHeader style="Table_TH" height="15" rowSpan="1">
							<property name="com.jaspersoft.studio.unit.height" value="px"/>
							<textField>
								<reportElement x="0" y="0" width="495" height="15" forecolor="#FFFFFF" uuid="a0cfd701-b303-49d8-afee-8e5eb7d3ed29"/>
								<textElement textAlignment="Center" verticalAlignment="Middle"/>
								<textFieldExpression><![CDATA["IDENTIFICAZIONE DEL PROGETTO"]]></textFieldExpression>
							</textField>
						</jr:tableHeader>
						<jr:column width="170" uuid="21c64594-2979-4e18-8c17-5a784926a393">
							<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna1"/>
							<jr:detailCell style="Table_TD" height="15">
								<property name="com.jaspersoft.studio.unit.height" value="px"/>
								<textField textAdjust="StretchHeight">
									<reportElement x="0" y="0" width="170" height="15" uuid="bf7261e7-e2e2-467a-9b0b-87b6f6dbd2ef">
										<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
									</reportElement>
									<textElement textAlignment="Left" verticalAlignment="Middle">
										<paragraph leftIndent="5"/>
									</textElement>
									<textFieldExpression><![CDATA[$F{proprieta}]]></textFieldExpression>
								</textField>
							</jr:detailCell>
						</jr:column>
						<jr:column width="325" uuid="ff61a0aa-ccfe-45f4-aeb0-02c921bae247">
							<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna2"/>
							<jr:detailCell style="Table_TD" height="15">
								<textField textAdjust="StretchHeight">
									<reportElement x="0" y="0" width="325" height="15" uuid="28378d68-483b-4e96-b9e7-4580e9afa5cc">
										<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
									</reportElement>
									<textElement textAlignment="Left" verticalAlignment="Middle">
										<paragraph leftIndent="5"/>
									</textElement>
									<textFieldExpression><![CDATA[$F{valore}]]></textFieldExpression>
								</textField>
							</jr:detailCell>
						</jr:column>
					</jr:columnGroup>
					<jr:detail/>
				</jr:table>
			</componentElement>
		</band>
		<band height="30">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="60">
			<printWhenExpression><![CDATA[$P{checklist}.getRecordCount() != 0]]></printWhenExpression>
			<componentElement>
				<reportElement x="53" y="0" width="495" height="60" uuid="a95617c9-6b07-4fa0-afc5-e78a8180503d">
					<property name="com.jaspersoft.studio.layout" value="com.jaspersoft.studio.editor.layout.VerticalRowLayout"/>
					<property name="com.jaspersoft.studio.table.style.table_header" value="Table 2_TH"/>
					<property name="com.jaspersoft.studio.table.style.column_header" value="Table 2_CH"/>
					<property name="com.jaspersoft.studio.table.style.detail" value="Table 2_TD"/>
				</reportElement>
				<jr:table xmlns:jr="http://jasperreports.sourceforge.net/jasperreports/components" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports/components http://jasperreports.sourceforge.net/xsd/components.xsd" whenNoDataType="NoDataCell">
					<datasetRun subDataset="CheckListDataSet" uuid="00042596-3d4a-4414-abbb-75a38caf3be2">
						<dataSourceExpression><![CDATA[$P{checklist}]]></dataSourceExpression>
					</datasetRun>
					<jr:column width="210" uuid="74e4ad75-b46d-44ea-a366-a98b8c401043">
						<jr:groupHeader groupName="gruppo">
							<jr:cell style="Table 2_CH" height="30">
								<box>
									<pen lineWidth="1.0"/>
									<rightPen lineWidth="0.0" lineColor="#2F5495"/>
								</box>
								<textField>
									<reportElement x="0" y="0" width="210" height="30" forecolor="#FFFFFF" uuid="eac82cff-8a51-4659-a7c8-e387e6e427e0">
										<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
									</reportElement>
									<box>
										<pen lineWidth="1.0"/>
										<rightPen lineWidth="0.0" lineColor="#2F5495"/>
									</box>
									<textElement textAlignment="Left" verticalAlignment="Middle">
										<font isBold="true"/>
										<paragraph leftIndent="5"/>
									</textElement>
									<textFieldExpression><![CDATA[$F{gruppo}]]></textFieldExpression>
								</textField>
							</jr:cell>
						</jr:groupHeader>
						<jr:detailCell style="Table 2_TD" height="30">
							<box>
								<pen lineWidth="0.0" lineColor="#FFFFFF"/>
								<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#828282"/>
								<leftPen lineWidth="0.0" lineStyle="Solid" lineColor="#828282"/>
								<bottomPen lineWidth="0.0" lineStyle="Solid" lineColor="#828282"/>
								<rightPen lineWidth="0.0" lineStyle="Solid" lineColor="#828282"/>
							</box>
							<textField textAdjust="StretchHeight">
								<reportElement stretchType="ContainerHeight" x="0" y="0" width="210" height="30" uuid="41199177-fb83-44f6-b8ca-0ee2cefe795b">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
									<printWhenExpression><![CDATA[$F{campo} != null]]></printWhenExpression>
								</reportElement>
								<box>
									<pen lineWidth="1.0" lineColor="#AAAAAA"/>
									<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#737373"/>
									<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#737373"/>
									<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#737373"/>
									<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#737373"/>
								</box>
								<textElement verticalAlignment="Middle">
									<paragraph leftIndent="5"/>
								</textElement>
								<textFieldExpression><![CDATA[$F{campo}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="285" uuid="d768a429-3176-4d2c-a906-f2664c406723">
						<jr:groupHeader groupName="gruppo">
							<jr:cell style="Table 2_CH" height="30">
								<box>
									<pen lineWidth="1.0"/>
									<leftPen lineColor="#2F5495"/>
								</box>
							</jr:cell>
						</jr:groupHeader>
						<jr:detailCell style="Table 2_TD" height="30">
							<box>
								<pen lineWidth="0.0" lineColor="#FFFFFF"/>
								<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#828282"/>
								<leftPen lineWidth="0.0" lineStyle="Solid" lineColor="#828282"/>
								<bottomPen lineWidth="0.0" lineStyle="Solid" lineColor="#828282"/>
								<rightPen lineWidth="0.0" lineStyle="Solid" lineColor="#828282"/>
							</box>
							<textField textAdjust="StretchHeight">
								<reportElement stretchType="ContainerHeight" x="0" y="0" width="285" height="30" uuid="2b4e59b5-5684-4411-be1e-f97681beee90">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
									<printWhenExpression><![CDATA[$F{valore} != null]]></printWhenExpression>
								</reportElement>
								<box topPadding="3" bottomPadding="3">
									<pen lineColor="#AAAAAA"/>
									<topPen lineWidth="1.0" lineStyle="Solid" lineColor="#5F5F5F"/>
									<leftPen lineWidth="1.0" lineStyle="Solid" lineColor="#5F5F5F"/>
									<bottomPen lineWidth="1.0" lineStyle="Solid" lineColor="#5F5F5F"/>
									<rightPen lineWidth="1.0" lineStyle="Solid" lineColor="#5F5F5F"/>
								</box>
								<textElement verticalAlignment="Middle">
									<paragraph leftIndent="5"/>
								</textElement>
								<textFieldExpression><![CDATA[$F{valore}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:noData height="30">
						<textField>
							<reportElement x="0" y="0" width="495" height="30" uuid="cd41fffc-5c8d-4266-9f22-e40200908c12">
								<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
							</reportElement>
							<textElement verticalAlignment="Middle">
								<paragraph leftIndent="5"/>
							</textElement>
							<textFieldExpression><![CDATA["Nessun check presente"]]></textFieldExpression>
						</textField>
					</jr:noData>
				</jr:table>
			</componentElement>
		</band>
		<band height="30">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="20">
			<printWhenExpression><![CDATA[$P{actionTypeCode}.contains("KA220") && $P{workPackage}.getRecordCount() != 0]]></printWhenExpression>
			<textField>
				<reportElement x="53" y="0" width="495" height="20" uuid="a137d8e0-f8d0-4530-9948-b1c946e15e8f"/>
				<textFieldExpression><![CDATA["Attività realizzate entro la data di scadenza dei " + $P{tipoReport} + ":"]]></textFieldExpression>
			</textField>
		</band>
		<band height="60">
			<printWhenExpression><![CDATA[$P{actionTypeCode}.contains("KA220") &&  $P{workPackage}.getRecordCount() != 0]]></printWhenExpression>
			<componentElement>
				<reportElement x="53" y="0" width="495" height="60" uuid="393d38ed-1cc3-45a5-8877-564365885e12">
					<property name="com.jaspersoft.studio.layout" value="com.jaspersoft.studio.editor.layout.VerticalRowLayout"/>
					<property name="com.jaspersoft.studio.table.style.table_header" value="Table 3_TH"/>
					<property name="com.jaspersoft.studio.table.style.column_header" value="Table 3_CH"/>
					<property name="com.jaspersoft.studio.table.style.detail" value="Table 3_TD"/>
				</reportElement>
				<jr:table xmlns:jr="http://jasperreports.sourceforge.net/jasperreports/components" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports/components http://jasperreports.sourceforge.net/xsd/components.xsd" whenNoDataType="NoDataCell">
					<datasetRun subDataset="WPDataSet" uuid="12b6484d-3b4e-4e92-85be-074634bb1762">
						<dataSourceExpression><![CDATA[$P{workPackage}]]></dataSourceExpression>
					</datasetRun>
					<jr:column width="90" uuid="6f8800b4-675c-41f1-9236-eae473bf9f9a">
						<jr:columnHeader style="Table 3_CH" height="30">
							<staticText>
								<reportElement x="0" y="0" width="90" height="30" forecolor="#FFFFFF" uuid="f0abc315-73c4-4ec2-819d-b80e810a2a94">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<textElement textAlignment="Left" verticalAlignment="Middle">
									<font isBold="true"/>
									<paragraph leftIndent="5"/>
								</textElement>
								<text><![CDATA[TIPOLOGIA WP]]></text>
							</staticText>
						</jr:columnHeader>
						<jr:detailCell style="Table 3_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="90" height="30" uuid="a4515f10-4fa8-4664-bb40-973febe051b5">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<textElement verticalAlignment="Middle">
									<paragraph leftIndent="5"/>
								</textElement>
								<textFieldExpression><![CDATA[$F{tipologia}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="203" uuid="5fced6d4-dcf8-4445-93c2-c6bf46732983">
						<jr:columnHeader style="Table 3_CH" height="30">
							<staticText>
								<reportElement x="0" y="0" width="203" height="30" forecolor="#FFFFFF" uuid="1ce6f852-c38b-4b47-8161-6b37ac0d2eef">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<textElement textAlignment="Left" verticalAlignment="Middle">
									<font isBold="true"/>
									<paragraph leftIndent="5"/>
								</textElement>
								<text><![CDATA[TITOLO]]></text>
							</staticText>
						</jr:columnHeader>
						<jr:detailCell style="Table 3_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="203" height="30" uuid="4b4b3c3e-3381-475e-b40f-aa9946fafdb9">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<textElement verticalAlignment="Middle">
									<paragraph leftIndent="5"/>
								</textElement>
								<textFieldExpression><![CDATA[$F{titolo}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="202" uuid="79d551f0-161b-4c9d-9b95-7347b4fe7cac">
						<jr:columnHeader style="Table 3_CH" height="30">
							<staticText>
								<reportElement x="0" y="0" width="202" height="30" forecolor="#FFFFFF" uuid="a2ae6f39-1ac6-4cd5-866a-6dd30d6540e8">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<textElement textAlignment="Left" verticalAlignment="Middle">
									<font isBold="true"/>
									<paragraph leftIndent="5"/>
								</textElement>
								<text><![CDATA[STATO]]></text>
							</staticText>
						</jr:columnHeader>
						<jr:detailCell style="Table 3_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="202" height="30" uuid="20972b0d-3629-4313-abae-8c43b865f479">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<textElement verticalAlignment="Middle">
									<paragraph leftIndent="5"/>
								</textElement>
								<textFieldExpression><![CDATA[$F{stato}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:noData height="30">
						<textField>
							<reportElement x="0" y="0" width="495" height="30" uuid="978524b4-5876-4a90-b954-21657846d524">
								<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
							</reportElement>
							<textElement verticalAlignment="Middle">
								<paragraph leftIndent="5"/>
							</textElement>
							<textFieldExpression><![CDATA["Nessun Work Package presente"]]></textFieldExpression>
						</textField>
					</jr:noData>
				</jr:table>
			</componentElement>
		</band>
		<band height="30">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="60">
			<printWhenExpression><![CDATA[$P{checklist2}.getRecordCount() != 0]]></printWhenExpression>
			<componentElement>
				<reportElement x="53" y="0" width="495" height="60" uuid="d2323151-8915-44dd-a081-69b7e88aa0df">
					<property name="com.jaspersoft.studio.layout" value="com.jaspersoft.studio.editor.layout.VerticalRowLayout"/>
					<property name="com.jaspersoft.studio.table.style.table_header" value="Table 4_TH"/>
					<property name="com.jaspersoft.studio.table.style.column_header" value="Table 4_CH"/>
					<property name="com.jaspersoft.studio.table.style.detail" value="Table 4_TD"/>
				</reportElement>
				<jr:table xmlns:jr="http://jasperreports.sourceforge.net/jasperreports/components" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports/components http://jasperreports.sourceforge.net/xsd/components.xsd" whenNoDataType="NoDataCell">
					<datasetRun subDataset="CheckListDataSet2" uuid="f31c0b7f-9e0b-484e-b087-66da0ae3bda7">
						<dataSourceExpression><![CDATA[$P{checklist2}]]></dataSourceExpression>
					</datasetRun>
					<jr:column width="210" uuid="a2dadd91-5ff1-4d8b-a2ab-24021cc47d6a">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna1"/>
						<jr:groupHeader groupName="gruppo">
							<jr:cell style="Table 4_CH" height="30" rowSpan="1">
								<textField>
									<reportElement x="0" y="0" width="210" height="30" forecolor="#FFFFFF" uuid="c4ad41b9-7b19-4512-b934-9a74b82eabd0">
										<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
									</reportElement>
									<textElement textAlignment="Left" verticalAlignment="Middle">
										<font isBold="true"/>
										<paragraph leftIndent="5"/>
									</textElement>
									<textFieldExpression><![CDATA[$F{gruppo}]]></textFieldExpression>
								</textField>
							</jr:cell>
						</jr:groupHeader>
						<jr:detailCell style="Table 4_TD" height="30">
							<box>
								<pen lineWidth="0.0"/>
								<topPen lineWidth="1.0"/>
								<leftPen lineWidth="0.0"/>
								<bottomPen lineWidth="0.0"/>
								<rightPen lineWidth="0.0"/>
							</box>
							<textField textAdjust="StretchHeight">
								<reportElement stretchType="ContainerHeight" x="0" y="0" width="210" height="30" uuid="18e61841-a53f-49cf-bffe-5022059b73c4">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
									<printWhenExpression><![CDATA[$F{campo} != null]]></printWhenExpression>
								</reportElement>
								<box>
									<topPen lineWidth="1.0" lineColor="#8C8C8C"/>
									<leftPen lineWidth="1.0" lineColor="#8C8C8C"/>
									<bottomPen lineWidth="1.0" lineColor="#8C8C8C"/>
									<rightPen lineWidth="1.0" lineColor="#8C8C8C"/>
								</box>
								<textElement textAlignment="Left" verticalAlignment="Middle">
									<paragraph leftIndent="5"/>
								</textElement>
								<textFieldExpression><![CDATA[$F{campo}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="285" uuid="ed06209a-5f51-4c4e-84a8-f53a92673bc4">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna2"/>
						<jr:groupHeader groupName="gruppo">
							<jr:cell style="Table 4_CH" height="30" rowSpan="1"/>
						</jr:groupHeader>
						<jr:detailCell style="Table 4_TD" height="30">
							<box>
								<topPen lineWidth="1.0"/>
								<leftPen lineWidth="0.0"/>
								<bottomPen lineWidth="0.0"/>
								<rightPen lineWidth="0.0"/>
							</box>
							<textField textAdjust="StretchHeight">
								<reportElement stretchType="ContainerHeight" x="0" y="0" width="285" height="30" uuid="1cd9b100-43a7-44c7-91cf-9018d8125021">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
									<printWhenExpression><![CDATA[$F{valore} != null]]></printWhenExpression>
								</reportElement>
								<box topPadding="3" bottomPadding="3">
									<topPen lineWidth="1.0" lineColor="#898989"/>
									<leftPen lineWidth="1.0" lineColor="#898989"/>
									<bottomPen lineWidth="1.0" lineColor="#898989"/>
									<rightPen lineWidth="1.0" lineColor="#898989"/>
								</box>
								<textElement textAlignment="Left" verticalAlignment="Middle">
									<paragraph leftIndent="5"/>
								</textElement>
								<textFieldExpression><![CDATA[$F{valore}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:noData height="30">
						<textField>
							<reportElement x="0" y="0" width="495" height="30" uuid="5af28dc3-9684-4375-9070-ef00b5f29b37">
								<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
							</reportElement>
							<textElement verticalAlignment="Middle">
								<paragraph leftIndent="5"/>
							</textElement>
							<textFieldExpression><![CDATA["Nessun check presente"]]></textFieldExpression>
						</textField>
					</jr:noData>
				</jr:table>
			</componentElement>
		</band>
		<band height="14">
			<printWhenExpression><![CDATA[false]]></printWhenExpression>
			<componentElement>
				<reportElement x="53" y="0" width="495" height="14" uuid="ce5ab058-51c9-4e54-9aff-f4ad11120f2e">
					<property name="com.jaspersoft.studio.layout" value="com.jaspersoft.studio.editor.layout.VerticalRowLayout"/>
					<property name="com.jaspersoft.studio.table.style.table_header" value="Table 1_TH"/>
					<property name="com.jaspersoft.studio.table.style.column_header" value="Table 1_CH"/>
					<property name="com.jaspersoft.studio.table.style.detail" value="Table 1_TD"/>
				</reportElement>
				<jr:table xmlns:jr="http://jasperreports.sourceforge.net/jasperreports/components" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports/components http://jasperreports.sourceforge.net/xsd/components.xsd" whenNoDataType="AllSectionsNoDetail">
					<datasetRun subDataset="Dataset2" uuid="b9bb20ad-8f8c-4c6e-90a4-808774dd02ba"/>
					<jr:column width="495" uuid="1a4cd11f-c94f-4133-96f2-0c9c0c56d073">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna1"/>
						<jr:tableHeader style="Table 1_TH" height="15">
							<property name="com.jaspersoft.studio.unit.height" value="px"/>
							<textField>
								<reportElement x="0" y="0" width="495" height="15" forecolor="#FFFFFF" uuid="d0f1f1a3-2b10-4edf-9da7-17677359b291"/>
								<textElement textAlignment="Center" verticalAlignment="Middle"/>
								<textFieldExpression><![CDATA["NOTE"]]></textFieldExpression>
							</textField>
						</jr:tableHeader>
						<jr:detailCell style="Table 1_TD" height="30"/>
					</jr:column>
				</jr:table>
			</componentElement>
		</band>
		<band height="30">
			<printWhenExpression><![CDATA[false]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="30" uuid="51217757-d189-4d8f-9e1d-be1f05e9a116"/>
				<box>
					<pen lineWidth="0.5" lineStyle="Solid" lineColor="#BDBDBD"/>
					<topPen lineWidth="0.5" lineStyle="Solid" lineColor="#BDBDBD"/>
					<leftPen lineWidth="0.5" lineStyle="Solid" lineColor="#BDBDBD"/>
					<bottomPen lineWidth="0.5" lineStyle="Solid" lineColor="#BDBDBD"/>
					<rightPen lineWidth="0.5" lineStyle="Solid" lineColor="#BDBDBD"/>
				</box>
				<textElement textAlignment="Justified" verticalAlignment="Middle" markup="styled"/>
				<textFieldExpression><![CDATA[$P{note}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="20">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="347" height="20" uuid="2b7d8898-7932-43c6-b171-4eab4d64d431"/>
				<textElement textAlignment="Justified" markup="styled">
					<font fontName="Arial" size="8"/>
				</textElement>
				<textFieldExpression><![CDATA["Persona dell’Ufficio Istruzione Superiore dell’Ag.Nazionale che ha visionato la documentazione:"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="400" y="0" width="148" height="20" uuid="b744242f-d772-435d-a147-8d9a9cb3b693">
					<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="8.5" isBold="true"/>
					<paragraph leftIndent="5"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{firmatario}]]></textFieldExpression>
			</textField>
		</band>
		<band height="20">
			<textField textAdjust="StretchHeight">
				<reportElement x="400" y="0" width="148" height="20" uuid="3579f821-c632-4693-8e9f-354431bfa472">
					<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
				</reportElement>
				<textElement markup="styled">
					<font fontName="Arial" size="8.5"/>
					<paragraph leftIndent="5"/>
				</textElement>
				<textFieldExpression><![CDATA["Data: " + ($P{data} != null ?  $P{data} : "_______________________" )]]></textFieldExpression>
			</textField>
		</band>
	</detail>
	<pageFooter>
		<band height="149" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="pixel"/>
			<image>
				<reportElement x="0" y="60" width="595" height="89" uuid="57e90301-bbff-431d-b6ba-9b98ba3418b5"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
		</band>
	</pageFooter>
</jasperReport>', '2026-05-21', '2444-12-31', '7a896035-c2c9-4b82-8449-4d97548f9a3a'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('aa7d41ae-4f21-4424-a805-2595cdb7c5d2'::uuid, 'RIP_COMUNICAZIONE_ESITO_PROGRESS', 'Comunicazione esito Progress Report KA220', '<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="Comunicazione_Esito_Report" pageWidth="595" pageHeight="842" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="d96b8c7f-9317-4c0b-9314-e4f009d99876">
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<parameter name="organizzazione" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="citta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="ka" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="settore" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="isBozza" class="java.lang.Boolean"/>
	<parameter name="projectCode" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="azioneChiave" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataScadenzaRisposta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="pec" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="emailSettore" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="descrizioneSettoreItaliano" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="call" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="giudizio" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dettaglioGiudizio" class="java.lang.String"/>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="802">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="80" y="170" width="400" height="400" uuid="96a6a5a9-5f59-487e-b10c-8a3170c7df66">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="151" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="593" height="151" uuid="97e74663-f946-40b3-bb0b-2a4ac7a5a01a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<imageExpression><![CDATA["images/header_sollecito.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<columnHeader>
		<band height="3"/>
	</columnHeader>
	<detail>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<!--<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="a2610050-ca02-4f99-81f5-502569a8454d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11" isBold="false" isItalic="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Data e protocollo come da pec di trasmissione"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="e577cd81-c3fc-4381-9f21-240dfaac07cc">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11" isBold="false" isItalic="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Trasmessa a mezzo PEC: " + $P{pec}]]></textFieldExpression>
			</textField>
		</band>-->
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="a2610050-ca02-4f99-81f5-502569a8454d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11" isBold="false" isItalic="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dataScadenzaRisposta}]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="13">
			<textField textAdjust="StretchHeight">
				<reportElement x="300" y="0" width="248" height="13" uuid="acb66cf1-f634-49b7-adb4-b1436effc11f">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>c.a. Rappresentante Legale</b>\n" + $P{organizzazione}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="af6f869b-3d30-459b-9038-1252740c8df0">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Oggetto: Programma Erasmus+ Settore " + $P{descrizioneSettoreItaliano} + " - " + $P{azioneChiave} + " –  CALL " + $P{call} +  "\nComunicazione esito Progress Report Convenzione " + $P{projectCode} + "</b>"]]></textFieldExpression>
				<!--<textFieldExpression><![CDATA["<b>Oggetto: Comunicazione esito Progress Report Convenzione " + $P{projectCode} + " - Erasmus+ " + $P{ka} + "-" + $P{settore} + "</b>"]]></textFieldExpression>-->
			</textField>
		</band>
		<band height="25">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="807f86e1-1e82-40f4-8296-15a4e462d477">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Gentile Rappresentante Legale,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="8">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="18">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b7f3af9-91ea-4e34-9976-fa6aadcc6261">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified" markup="styled"/>
				<textFieldExpression><![CDATA["con la presente si comunica che l''Agenzia Nazionale Erasmus+ INDIRE ha concluso l''analisi del Progress Report del progetto " + $P{projectCode} + ", presentato entro la scadenza prevista"
/* +" del " + $P{dataScadenzaRisposta} */ + ". Il Rapporto è stato valutato come:\n"]]></textFieldExpression>
			</textField>
		</band>
		<band height="21">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b1dc1e2-ebc8-4fa2-81a7-83b7d49a7623">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified" markup="styled">
					<font isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[/*"<b>"+$P{giudizio} + "</b>: " + $P{dettaglioGiudizio}*/
(($P{dettaglioGiudizio} != null && !$P{dettaglioGiudizio}.trim().isEmpty())
    ? "<b>"+$P{giudizio} + "</b>: " + $P{dettaglioGiudizio}
    : "<b>"+$P{giudizio} + "</b>")]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="07416fbf-fde2-445f-823d-99a204f6c36c">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified" markup="styled">
					<font isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Ricordiamo che la valutazione di questo report è avvenuta secondo i parametri della regolarità formale e secondo il livello di implementazione del progetto, come evidenziato nelle varie sezioni del progress report stesso.\n"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="768922cd-3a71-4baa-82e3-74674cc9205a">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified" markup="styled">
					<font isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Questo strumento di monitoraggio in itinere è servito per verificare lo stato del progetto, valorizzarne l’implementazione, identificare e porre all’attenzione eventuali elementi di debolezza o elementi di forza.\n"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<printWhenExpression><![CDATA["HED".equals($P{settore})]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="ff13c281-fb1f-4598-9493-faa0943546b9">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified" markup="styled">
					<font isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Inoltre, si ricorda che ai sensi dell’art.10. IMPORTO DOVUTO (— ARTICOLO 22.3) per i progetti con <u>durata superiore ai 24 mesi</u>, è possibile richiedere un eventuale secondo prefinanziamento alla scadenza riportata nella scheda tecnica art. 4.2 della Convenzione e secondo le disposizioni dello stesso art. 10.\n"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="29b61c7a-293f-46bb-b709-a3a5b7965709">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified" markup="styled">
					<font isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Vi ricordiamo di tenere costantemente aggiornata la piattaforma <i>Beneficiary Module</i> al fine di avere disponibili tutte le informazioni necessarie per il prossimo Rapporto, come previsto all’art. 21- Rapporti della Convenzione.\n"]]></textFieldExpression>
			</textField>
		</band>
		<band height="10">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="d47caf6b-1641-42ec-8366-e8270a26f4b6">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Per eventuali chiarimenti scrivere a <u>" + $P{emailSettore} + "</u>.\n"]]></textFieldExpression>
			</textField>
		</band>
		<band height="63" splitType="Prevent">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="925ca371-7d7e-4af3-8710-40b9dd631618">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Ringraziamo per la consueta collaborazione e inviamo distinti saluti."]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="27" width="495" height="36" uuid="2bef9e1a-82f3-4a91-acbb-baaf5ed7963d">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="10"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>La Dirigente Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDott.ssa Sara Pagliai\no Funzionaria Amministrativa sua delegata"]]></textFieldExpression>
			</textField>
		</band>
		<!--<band height="13">
			<textField textAdjust="StretchHeight">
				<reportElement x="300" y="0" width="248" height="13" uuid="4974742c-386a-4fb3-b489-fdd0a3821d31">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font size="8" isItalic="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Documento informatico firmato digitalmente ai sensi del T.U. 445/2000 e del D.Lgs 82/2005 e rispettive norme collegate, il quale sostituisce il documento cartaceo e la firma autografa"]]></textFieldExpression>
			</textField>
		</band>-->
	</detail>
	<pageFooter>
		<band height="149" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="pixel"/>
			<image>
				<reportElement x="0" y="60" width="595" height="89" uuid="57e90301-bbff-431d-b6ba-9b98ba3418b5"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
		</band>
	</pageFooter>
</jasperReport>', '2026-05-21', '2444-12-31', 'b1eda115-b59f-4e3f-8e69-8eeb7400c781'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('c7d960e7-ae3b-431a-9e2d-ea72ef3ce3f8'::uuid, 'RIP_RIC_INT', 'Checklist richiesta integrazione', '<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="Richiesta_Integrazione" pageWidth="595" pageHeight="842" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="d96b8c7f-9317-4c0b-9314-e4f009d99876">
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<style name="Table_TH" mode="Opaque" backcolor="#F0F8FF">
		<box>
			<pen lineWidth="0.5" lineColor="#FFFFFF"/>
			<topPen lineWidth="0.5" lineColor="#FFFFFF"/>
			<leftPen lineWidth="0.5" lineColor="#FFFFFF"/>
			<bottomPen lineWidth="0.5" lineColor="#FFFFFF"/>
			<rightPen lineWidth="0.5" lineColor="#FFFFFF"/>
		</box>
	</style>
	<style name="Table_CH" mode="Opaque" backcolor="#BFE1FF">
		<box>
			<pen lineWidth="0.5" lineColor="#FFFFFF"/>
			<topPen lineWidth="0.5" lineColor="#FFFFFF"/>
			<leftPen lineWidth="0.5" lineColor="#FFFFFF"/>
			<bottomPen lineWidth="0.5" lineColor="#FFFFFF"/>
			<rightPen lineWidth="0.5" lineColor="#FFFFFF"/>
		</box>
	</style>
	<style name="Table_TD" mode="Opaque" backcolor="#FFFFFF">
		<box>
			<pen lineWidth="0.5" lineColor="#FFFFFF"/>
			<topPen lineWidth="0.5" lineColor="#FFFFFF"/>
			<leftPen lineWidth="0.5" lineColor="#FFFFFF"/>
			<bottomPen lineWidth="0.5" lineColor="#FFFFFF"/>
			<rightPen lineWidth="0.5" lineColor="#FFFFFF"/>
		</box>
	</style>
	<subDataset name="Dataset1" uuid="7fb782a2-c0c3-4845-8d32-ee3937aae141">
		<queryString>
			<![CDATA[]]>
		</queryString>
		<field name="checked" class="java.lang.Boolean"/>
		<field name="testo" class="java.lang.String"/>
	</subDataset>
	<parameter name="organizzazione" class="java.lang.String"/>
	<parameter name="citta" class="java.lang.String"/>
	<parameter name="ka" class="java.lang.String"/>
	<parameter name="settore" class="java.lang.String"/>
	<parameter name="isBozza" class="java.lang.Boolean"/>
	<parameter name="projectCode" class="java.lang.String"/>
	<parameter name="validazioni" class="java.lang.String"/>
	<parameter name="actionTypeCode" class="java.lang.String"/>
	<parameter name="data" class="java.lang.String"/>
	<parameter name="dataScadenza" class="java.lang.String">
		<parameterDescription><![CDATA[Data scadenza della richiesta]]></parameterDescription>
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataInvioRichiesta" class="java.lang.String"/>
	<parameter name="dataScadenzaRisposta" class="java.lang.String"/>
	<parameter name="tipoReport" class="java.lang.String"/>
	<parameter name="pec" class="java.lang.String"/>
	<parameter name="articolo1" class="java.lang.String">
		<defaultValueExpression><![CDATA["ll.17.3.1"]]></defaultValueExpression>
	</parameter>
	<parameter name="articolo2" class="java.lang.String">
		<defaultValueExpression><![CDATA["II.26"]]></defaultValueExpression>
	</parameter>
	<parameter name="emailSettore" class="java.lang.String"/>
	<parameter name="descrizioneSettoreItaliano" class="java.lang.String"/>
	<parameter name="call" class="java.lang.String"/>
	<parameter name="tabella" class="net.sf.jasperreports.engine.data.JRBeanCollectionDataSource"/>
	<parameter name="note" class="java.lang.String"/>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="802">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="80" y="170" width="400" height="400" uuid="96a6a5a9-5f59-487e-b10c-8a3170c7df66">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="151" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="593" height="151" uuid="97e74663-f946-40b3-bb0b-2a4ac7a5a01a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<imageExpression><![CDATA["images/header_sollecito.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<columnHeader>
		<band height="3"/>
	</columnHeader>
	<detail>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="a2610050-ca02-4f99-81f5-502569a8454d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11" isBold="false" isItalic="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{data}]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="13">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="acb66cf1-f634-49b7-adb4-b1436effc11f">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Alla c.a. Rappresentante Legale</b>\n" + $P{organizzazione} + "\n" + $P{citta} ]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="93fc8193-9bc2-4c74-ad7a-66af1301440f">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Oggetto: Richiesta integrazione " + $P{tipoReport} + " - Erasmus+ "+ $P{actionTypeCode} 
+ "\nCodice progetto:  " +  $P{projectCode}
+ "\nSCADENZA: " + $P{dataScadenza}  + "</b>."]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="807f86e1-1e82-40f4-8296-15a4e462d477">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Gentile Rappresentante Legale,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b7f3af9-91ea-4e34-9976-fa6aadcc6261">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified"/>
				<textFieldExpression><![CDATA["In riferimento al " + $P{tipoReport} + " del progetto Erasmus Plus in oggetto, inviato dalla sua organizzazione, la informiamo che in sede di valutazione formale abbiamo riscontrato che la documentazione non risulta corretta. \nCon la presente si chiede pertanto di integrare la documentazione secondo le seguenti indicazioni:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="20">
			<componentElement>
				<reportElement x="53" y="0" width="429" height="20" uuid="b32ccea5-6d5f-4bf5-ac28-2a16e54eeece">
					<property name="com.jaspersoft.studio.layout" value="com.jaspersoft.studio.editor.layout.VerticalRowLayout"/>
					<property name="com.jaspersoft.studio.table.style.table_header" value="Table_TH"/>
					<property name="com.jaspersoft.studio.table.style.column_header" value="Table_CH"/>
					<property name="com.jaspersoft.studio.table.style.detail" value="Table_TD"/>
				</reportElement>
				<jr:table xmlns:jr="http://jasperreports.sourceforge.net/jasperreports/components" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports/components http://jasperreports.sourceforge.net/xsd/components.xsd">
					<datasetRun subDataset="Dataset1" uuid="c4a67563-2f3a-4c43-9b72-4207f67a952c">
						<dataSourceExpression><![CDATA[$P{tabella}]]></dataSourceExpression>
					</datasetRun>
					<jr:column width="30" uuid="83e61273-4f2a-403d-b09e-282e1635f9b4">
						<jr:detailCell style="Table_TD" height="20">
							<textField>
								<reportElement x="9" y="1" width="12" height="12" uuid="f2b8a1c0-1111-2222-3333-444444444444">
									<property name="net.sf.jasperreports.export.pdf.field.type" value="Check"/>
									<property name="net.sf.jasperreports.export.pdf.field.check.type" value="Check"/>
									<property name="net.sf.jasperreports.export.pdf.field.border.style" value="Solid"/>
									<property name="net.sf.jasperreports.export.pdf.field.read.only" value="true"/>
									<propertyExpression name="net.sf.jasperreports.export.pdf.field.checked"><![CDATA[Boolean.TRUE.equals($F{checked}) ? "true" : "false"]]></propertyExpression>
								</reportElement>
								<box>
									<pen lineWidth="1.0" lineStyle="Solid" lineColor="#000000"/>
								</box>
								<textFieldExpression><![CDATA[""]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="399" uuid="7c0e05b0-2fe4-4b6b-b956-8390b354397f">
						<jr:detailCell style="Table_TD" height="20">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="399" height="20" uuid="f23cd130-ad73-4945-bc3f-14bb2909423f"/>
								<box bottomPadding="5"/>
								<textElement textAlignment="Justified" verticalAlignment="Top" markup="html"/>
								<textFieldExpression><![CDATA[$F{testo}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
				</jr:table>
			</componentElement>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="45">
			<printWhenExpression><![CDATA[$P{note} != null && $P{note} != ""]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="15" width="495" height="30" uuid="2c756b69-115f-4295-87db-a2c2b0b12cb2">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
					<property name="com.jaspersoft.studio.unit.rightIndent" value="px"/>
					<property name="com.jaspersoft.studio.unit.spacingBefore" value="px"/>
					<property name="com.jaspersoft.studio.unit.spacingAfter" value="px"/>
				</reportElement>
				<box>
					<pen lineWidth="0.5" lineStyle="Solid" lineColor="#BDBDBD"/>
					<topPen lineWidth="0.5" lineStyle="Solid" lineColor="#BDBDBD"/>
					<leftPen lineWidth="0.5" lineStyle="Solid" lineColor="#BDBDBD"/>
					<bottomPen lineWidth="0.5" lineStyle="Solid" lineColor="#BDBDBD"/>
					<rightPen lineWidth="0.5" lineStyle="Solid" lineColor="#BDBDBD"/>
				</box>
				<textElement textAlignment="Justified" markup="styled">
					<paragraph leftIndent="5" rightIndent="5" spacingBefore="5" spacingAfter="5"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{note}]]></textFieldExpression>
			</textField>
			<staticText>
				<reportElement mode="Opaque" x="53" y="0" width="494" height="15" forecolor="#FFFFFF" backcolor="#336699" uuid="3644a9a5-6e99-49a1-ae6c-2d3ee881da0b">
					<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
				</reportElement>
				<textElement verticalAlignment="Middle">
					<font isBold="true"/>
					<paragraph leftIndent="5"/>
				</textElement>
				<text><![CDATA[NOTE RICHIESTA INTEGRAZIONE]]></text>
			</staticText>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="1976b749-98cb-4bd9-8b45-05d8a8529e39">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Per eventuali chiarimenti scrivere a " + $P{emailSettore} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="95972c78-545b-4479-888a-99834033ac33">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified">
					<font isBold="true" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["L’invio del " + $P{tipoReport} + ", rettificato e modificato secondo le indicazioni richieste, dovrà avvenire il prima possibile e comunque entro e non oltre il " + $P{dataScadenza} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="720ba078-5e48-4bba-8717-8cd0566929eb">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified">
					<font isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Si ricorda di allegare una nuova Dichiarazione d’onore, firmata dal Rappresentante Legale, con la data aggiornata al nuovo invio."]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="104" splitType="Prevent">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="3292aa13-0ee7-485f-87fa-1e4d038d8214">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified">
					<font isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["L’Agenzia Nazionale si riserva di valutare nuovamente il " + $P{tipoReport} + " prima di procedere all’approvazione."]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="28" width="495" height="13" uuid="d47caf6b-1641-42ec-8366-e8270a26f4b6">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Cordiali saluti,"]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement positionType="Float" x="53" y="68" width="495" height="36" uuid="2bef9e1a-82f3-4a91-acbb-baaf5ed7963d">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="10"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>La Dirigente Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDott.ssa Sara Pagliai\no Funzionaria Amministrativa sua delegata"]]></textFieldExpression>
			</textField>
		</band>
	</detail>
	<pageFooter>
		<band height="149" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="pixel"/>
			<image>
				<reportElement x="0" y="60" width="595" height="89" uuid="57e90301-bbff-431d-b6ba-9b98ba3418b5"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
		</band>
	</pageFooter>
</jasperReport>', '2026-05-05', '2444-12-31', 'ef8af90d-d217-4d8d-81ca-ca0c748e4840'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('bb955592-65bc-4157-a174-cc383d60b8c9'::uuid, 'RIP_SOLL_INV_RPT', 'Sollecito invio report intermedio', '<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="Sollecito_Invio_Report" pageWidth="595" pageHeight="842" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="d96b8c7f-9317-4c0b-9314-e4f009d99876">
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<parameter name="organizzazione" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="citta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="ka" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="settore" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="isBozza" class="java.lang.Boolean"/>
	<parameter name="projectCode" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="azioneChiave" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="data" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataInvioRichiesta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataScadenzaRisposta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="tipoReport" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="pec" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="articolo1" class="java.lang.String">
		<defaultValueExpression><![CDATA["ll.17.3.1"]]></defaultValueExpression>
	</parameter>
	<parameter name="articolo2" class="java.lang.String">
		<defaultValueExpression><![CDATA["II.26"]]></defaultValueExpression>
	</parameter>
	<parameter name="emailSettore" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="descrizioneSettoreItaliano" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="call" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataScadenza" class="java.lang.String"/>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="802">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="80" y="170" width="400" height="400" uuid="96a6a5a9-5f59-487e-b10c-8a3170c7df66">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="151" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="593" height="151" uuid="97e74663-f946-40b3-bb0b-2a4ac7a5a01a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<imageExpression><![CDATA["images/header_sollecito.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<columnHeader>
		<band height="3"/>
	</columnHeader>
	<detail>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="a2610050-ca02-4f99-81f5-502569a8454d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11" isBold="false" isItalic="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{data}]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="13">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="acb66cf1-f634-49b7-adb4-b1436effc11f">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Alla c.a. Rappresentante Legale</b>\n" + $P{organizzazione} + "\n" + $P{citta} ]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="af6f869b-3d30-459b-9038-1252740c8df0">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<!--<textFieldExpression><![CDATA["<b>OGGETTO: Programma Erasmus+ " + $P{ka} + " " + $P{descrizioneSettoreItaliano} + " – Call " + $P{call} +  "\n" +  "Sollecito Invio " + $P{tipoReport}  + "\nSCADENZA: " + $P{dataScadenza} + "</b>"]]></textFieldExpression>-->
				<textFieldExpression><![CDATA["<b>Oggetto: Sollecito invio " + $P{tipoReport} + " - Erasmus+ " + $P{ka} + "-" + $P{settore} + "\nCodice progetto:  " +  $P{projectCode} + "\nSCADENZA: " + $P{dataScadenza} + "</b>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="807f86e1-1e82-40f4-8296-15a4e462d477">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Gentile Rappresentante Legale,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="18">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b7f3af9-91ea-4e34-9976-fa6aadcc6261">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified" markup="styled"/>
				<textFieldExpression><![CDATA["in riferimento al Progetto " + $P{projectCode} + ", ed in ottemperanza a quanto indicato dalla Convenzione da lei sottoscritta, la informiamo che la sua organizzazione <b>non</b> ha provveduto ad effettuare la compilazione e l’invio on-line del <b>" +$P{tipoReport}+ "</b> entro 30 giorni dalla data indicata in Convenzione."]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b1dc1e2-ebc8-4fa2-81a7-83b7d49a7623">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified">
					<font isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["L’invio del " + $P{tipoReport} + " dovrà avvenire entro e non oltre il "+ $P{dataScadenza}+"."]]></textFieldExpression>
			</textField>
		</band>
		<band height="20">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="d47caf6b-1641-42ec-8366-e8270a26f4b6">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Per eventuali chiarimenti scrivere a " + $P{emailSettore} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="30">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="d47caf6b-1641-42ec-8366-e8270a26f4b6">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Cordiali saluti,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="50">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="2bef9e1a-82f3-4a91-acbb-baaf5ed7963d">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>				
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="10"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>La Dirigente Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDott.ssa Sara Pagliai\no Funzionaria Amministrativa sua delegata"]]></textFieldExpression>
			</textField>
		</band>
	</detail>
	<pageFooter>
		<band height="149" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="pixel"/>
			<image>
				<reportElement x="0" y="60" width="595" height="89" uuid="57e90301-bbff-431d-b6ba-9b98ba3418b5"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
		</band>
	</pageFooter>
</jasperReport>', '2026-05-05', '2444-12-31', '267674f8-66cd-429f-a2e1-df7cc2ffb1fa'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('45bca277-7b81-48c6-88e0-7602b9658c31'::uuid, 'RIP_SOLL_RETT_RPT', 'Sollecito integrazioni rettifiche report', '<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="Sollecito_Integrazioni_Rettifiche_Report" pageWidth="595" pageHeight="842" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="d96b8c7f-9317-4c0b-9314-e4f009d99876">
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<parameter name="organizzazione" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="citta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="ka" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="settore" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="isBozza" class="java.lang.Boolean"/>
	<parameter name="projectCode" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="actionTypeCode" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="data" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataComunicazione" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataScadenzaRisposta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="tipoReport" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="pec" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataScadenza" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="802">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="80" y="170" width="400" height="400" uuid="96a6a5a9-5f59-487e-b10c-8a3170c7df66">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="151" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="593" height="151" uuid="97e74663-f946-40b3-bb0b-2a4ac7a5a01a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<imageExpression><![CDATA["images/header_sollecito.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<columnHeader>
		<band height="3"/>
	</columnHeader>
	<detail>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="a2610050-ca02-4f99-81f5-502569a8454d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11" isBold="false" isItalic="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{data}]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="13">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="acb66cf1-f634-49b7-adb4-b1436effc11f">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Alla c.a. Rappresentante Legale</b>\n" + $P{organizzazione} + "\n" + $P{citta} ]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="af6f869b-3d30-459b-9038-1252740c8df0">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Oggetto: Primo sollecito richiesta integrazione " + $P{tipoReport} + " - Erasmus+ KA"+ $P{actionTypeCode} + "-" + $P{settore} + "\nCodice progetto:  " +  $P{projectCode} 
+ "\nSCADENZA: " + $P{dataScadenza} + "</b>."]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="807f86e1-1e82-40f4-8296-15a4e462d477">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Gentile Rappresentante Legale,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b7f3af9-91ea-4e34-9976-fa6aadcc6261">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified" markup="styled"/>
				<textFieldExpression><![CDATA["Con la presente si sollecita - con urgenza, entro il "  + $P{dataScadenza}+  " - un riscontro alla ns. richiesta del " + $P{dataComunicazione} + " inerente la richiesta di integrazioni del <b>" + $P{tipoReport} + "</b> da voi inviato."]]></textFieldExpression>
			</textField>
		</band>
		<band height="30">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="d47caf6b-1641-42ec-8366-e8270a26f4b6">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Cordiali saluti,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="50">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="2bef9e1a-82f3-4a91-acbb-baaf5ed7963d">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="10"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>La Dirigente Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDott.ssa Sara Pagliai\no Funzionaria Amministrativa sua delegata"]]></textFieldExpression>
			</textField>
		</band>
	</detail>
	<pageFooter>
		<band height="149" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="pixel"/>
			<image>
				<reportElement x="0" y="60" width="595" height="89" uuid="57e90301-bbff-431d-b6ba-9b98ba3418b5"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
		</band>
	</pageFooter>
</jasperReport>', '2026-05-05', '2444-12-31', 'fb1c4c83-9820-4b2e-a973-1ad6456f10e8'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('b9d93d08-3289-4c65-9a4e-6b6218fb661d'::uuid, 'RIP_SOLL_ULTIM_INV_RPT', 'Sollecito invio con ultimatum report intermedio', '<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="Sollecito_Invio_Report" pageWidth="595" pageHeight="842" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="d96b8c7f-9317-4c0b-9314-e4f009d99876">
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<parameter name="organizzazione" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="citta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="ka" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="settore" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="isBozza" class="java.lang.Boolean"/>
	<parameter name="projectCode" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="azioneChiave" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="data" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataInvioRichiesta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataScadenzaRisposta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="tipoReport" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="pec" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="articolo1" class="java.lang.String">
		<defaultValueExpression><![CDATA["ll.17.3.1"]]></defaultValueExpression>
	</parameter>
	<parameter name="articolo2" class="java.lang.String">
		<defaultValueExpression><![CDATA["II.26"]]></defaultValueExpression>
	</parameter>
	<parameter name="emailSettore" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="descrizioneSettoreItaliano" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="call" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataScadenza" class="java.lang.String"/>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="802">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="80" y="170" width="400" height="400" uuid="96a6a5a9-5f59-487e-b10c-8a3170c7df66">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="151" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="593" height="151" uuid="97e74663-f946-40b3-bb0b-2a4ac7a5a01a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<imageExpression><![CDATA["images/header_sollecito.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<columnHeader>
		<band height="3"/>
	</columnHeader>
	<detail>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="a2610050-ca02-4f99-81f5-502569a8454d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11" isBold="false" isItalic="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{data}]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="13">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="acb66cf1-f634-49b7-adb4-b1436effc11f">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Alla c.a. Rappresentante Legale</b>\n" + $P{organizzazione} + "\n" + $P{citta} ]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="af6f869b-3d30-459b-9038-1252740c8df0">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<!--<textFieldExpression><![CDATA["<b>OGGETTO: Programma Erasmus+ " + $P{ka} + " " + $P{descrizioneSettoreItaliano} + " – Call " + $P{call} +  "\n" +  "Sollecito Invio " + $P{tipoReport}  + "\nSCADENZA: " + $P{dataScadenza} + "</b>"]]></textFieldExpression>-->
				<textFieldExpression><![CDATA["<b>Oggetto: Secondo sollecito invio " + $P{tipoReport} + " - Erasmus+ " + $P{ka} + "-" + $P{settore} + "\nCodice progetto:  " +  $P{projectCode} + "\nSCADENZA: " + $P{dataScadenza} + "</b>"]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="807f86e1-1e82-40f4-8296-15a4e462d477">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Gentile Rappresentante Legale,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="18">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b7f3af9-91ea-4e34-9976-fa6aadcc6261">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified" markup="styled"/>
				<textFieldExpression><![CDATA["in riferimento al Progetto " + $P{projectCode} + ", ed in ottemperanza a quanto indicato dalla Convenzione da lei sottoscritta, la informiamo che la sua organizzazione <b>non</b> ha provveduto ad effettuare la compilazione e l’invio on-line del <b>" +$P{tipoReport}+ "</b> entro 30 giorni dalla data indicata in Convenzione."]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b1dc1e2-ebc8-4fa2-81a7-83b7d49a7623">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified">
					<font isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["L’invio del " + $P{tipoReport} + " dovrà avvenire entro e non oltre il "+ $P{dataScadenza}+". In caso di mancato ricevimento l’Agenzia Nazionale, in base a quanto previsto dal regolamento comunitario, procederà alla rescissione della Convenzione e alla richiesta di rimborso dell’intero ammontare del prefinanziamento erogato, come indicato in Convenzione."]]></textFieldExpression>
			</textField>
		</band>
		<band height="20">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="d47caf6b-1641-42ec-8366-e8270a26f4b6">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Per eventuali chiarimenti scrivere a " + $P{emailSettore} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="30">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="d47caf6b-1641-42ec-8366-e8270a26f4b6">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Cordiali saluti,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="50">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="2bef9e1a-82f3-4a91-acbb-baaf5ed7963d">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>				
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="10"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>La Dirigente Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDott.ssa Sara Pagliai\no Funzionaria Amministrativa sua delegata"]]></textFieldExpression>
			</textField>
		</band>
	</detail>
	<pageFooter>
		<band height="149" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="pixel"/>
			<image>
				<reportElement x="0" y="60" width="595" height="89" uuid="57e90301-bbff-431d-b6ba-9b98ba3418b5"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
		</band>
	</pageFooter>
</jasperReport>', '2026-05-05', '2444-12-31', '9c3eeb80-6f47-4a10-9f57-747f2bb1c1a7'::uuid) ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_rpt_template
(id, cd_code, db_desc, xm_template, dt_inizio_validita, dt_fine_validita, id_tipo_documento)
VALUES('f428f17d-2cc6-4a53-ac49-423220acb341'::uuid, 'RIP_SOLL_ULTIM_RPT', 'Sollecito integrazioni con ultimatum', '<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="Sollecito_Integrazioni_con_Ultimatum" pageWidth="595" pageHeight="842" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="d96b8c7f-9317-4c0b-9314-e4f009d99876">
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<parameter name="organizzazione" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="citta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="ka" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="settore" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="isBozza" class="java.lang.Boolean">
		<defaultValueExpression><![CDATA[true]]></defaultValueExpression>
	</parameter>
	<parameter name="projectCode" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="actionTypeCode" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="data" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataInvioRichiesta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataScadenzaRisposta" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="tipoReport" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="pec" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="articolo1" class="java.lang.String">
		<defaultValueExpression><![CDATA["ll.17.3.1"]]></defaultValueExpression>
	</parameter>
	<parameter name="articolo2" class="java.lang.String">
		<defaultValueExpression><![CDATA["II.26"]]></defaultValueExpression>
	</parameter>
	<parameter name="emailSettore" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="dataComunicazione" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="protocolloRichiesta" class="java.lang.String">
		<defaultValueExpression><![CDATA[null]]></defaultValueExpression>
	</parameter>
	<parameter name="protocolloSollecito" class="java.lang.String">
		<defaultValueExpression><![CDATA[null]]></defaultValueExpression>
	</parameter>
	<parameter name="dataScadenza" class="java.lang.String"/>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<variable name="isProtocolloRichiestaPresente" class="java.lang.Boolean">
		<variableExpression><![CDATA[$P{protocolloRichiesta} != null && (!$P{protocolloRichiesta}.equals(""))]]></variableExpression>
		<initialValueExpression><![CDATA[$P{protocolloRichiesta} != null && (!$P{protocolloRichiesta}.equals(""))]]></initialValueExpression>
	</variable>
	<variable name="isProtocolloSollecitoPresente" class="java.lang.Boolean">
		<variableExpression><![CDATA[$P{protocolloSollecito} != null && (!$P{protocolloSollecito}.equals(""))]]></variableExpression>
	</variable>
	<background>
		<band height="802">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="80" y="170" width="400" height="400" uuid="96a6a5a9-5f59-487e-b10c-8a3170c7df66">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
		</band>
	</background>
	<pageHeader>
		<band height="151" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="593" height="151" uuid="97e74663-f946-40b3-bb0b-2a4ac7a5a01a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<imageExpression><![CDATA["images/header_sollecito.png"]]></imageExpression>
			</image>
		</band>
	</pageHeader>
	<columnHeader>
		<band height="3"/>
	</columnHeader>
	<detail>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="a2610050-ca02-4f99-81f5-502569a8454d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11" isBold="false" isItalic="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{data}]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="13">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="acb66cf1-f634-49b7-adb4-b1436effc11f">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Alla c.a. Rappresentante Legale</b>\n" + $P{organizzazione} + "\n" + $P{citta} ]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="af6f869b-3d30-459b-9038-1252740c8df0">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="styled">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Oggetto: Secondo sollecito richiesta integrazione " + $P{tipoReport} + " - Erasmus+ KA"+ $P{actionTypeCode} + "-" + $P{settore} + "\nCodice progetto:  " +  $P{projectCode} + "\nSCADENZA: " + $P{dataScadenza} + "</b>."]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="807f86e1-1e82-40f4-8296-15a4e462d477">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified">
					<font fontName="Arial" size="11" isBold="false" isItalic="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Gentile Rappresentante Legale,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="18">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b7f3af9-91ea-4e34-9976-fa6aadcc6261">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified"/>
				<textFieldExpression><![CDATA["Con la presente si sollecita - con urgenza entro il " + $P{dataScadenza} + " - all''invio delle integrazioni richieste come da nostra comunicazione del " + $P{dataComunicazione} + ($V{isProtocolloRichiestaPresente} ? (" (ns. Prot. "+ $P{protocolloRichiesta} +")") : "" ) + " e successivamente come da nostro sollecito del " + $P{dataInvioRichiesta} + ($V{isProtocolloSollecitoPresente} ? (" (ns. Prot. "+ $P{protocolloSollecito} +");") : ";" )]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b1dc1e2-ebc8-4fa2-81a7-83b7d49a7623">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Justified">
					<font isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["In caso di mancato ricevimento l’Agenzia Nazionale, in base a quanto previsto dal regolamento comunitario, procederà alla rescissione della Convenzione e alla richiesta di rimborso dell’intero ammontare del prefinanziamento erogato, come indicato in Convenzione."]]></textFieldExpression>
			</textField>
		</band>
		<band height="20">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="d47caf6b-1641-42ec-8366-e8270a26f4b6">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Per eventuali chiarimenti scrivere a " + $P{emailSettore} + "."]]></textFieldExpression>
			</textField>
		</band>
		<band height="30">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="d47caf6b-1641-42ec-8366-e8270a26f4b6">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["Cordiali saluti,"]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="50">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="2bef9e1a-82f3-4a91-acbb-baaf5ed7963d">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>				
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="10"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>La Dirigente Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDott.ssa Sara Pagliai\no Funzionaria Amministrativa sua delegata"]]></textFieldExpression>
			</textField>
		</band>
	</detail>
	<pageFooter>
		<band height="149" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="pixel"/>
			<image>
				<reportElement x="0" y="60" width="595" height="89" uuid="57e90301-bbff-431d-b6ba-9b98ba3418b5"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
		</band>
	</pageFooter>
</jasperReport>', '2026-05-05', '2444-12-31', '21d8c8f1-849f-4bea-896c-684e9580d0e0'::uuid) ON CONFLICT DO NOTHING;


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
	', 'NO ', '2026-05-21', '2444-12-31') ON CONFLICT DO NOTHING;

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
', 'NO ', '2026-05-22', '2444-12-31') ON CONFLICT DO NOTHING;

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
', 'NO ', '2026-05-22', '2444-12-31') ON CONFLICT DO NOTHING;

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
', 'NO ', '2026-05-22', '2444-12-31') ON CONFLICT DO NOTHING;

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

<br/><br/>Per eventuali problemi tecnici rivolgersi a <a href="mailto:servizio.indire@csi.it">servizio.indire@csi.it</a>.', 'NO ', '2026-05-22', '2444-12-31') ON CONFLICT DO NOTHING;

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

<br/><br/>Per eventuali problemi tecnici rivolgersi a <a href="mailto:servizio.indire@csi.it">servizio.indire@csi.it</a>.', 'NO ', '2026-05-22', '2444-12-31') ON CONFLICT DO NOTHING;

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
', 'NO ', '2026-05-22', '2444-12-31') ON CONFLICT DO NOTHING;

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
', 'NO ', '2026-05-22', '2444-12-31') ON CONFLICT DO NOTHING;

INSERT INTO eplusop.apl_mtd_eml_template
(id, cd_codice, dl_descrizione, qr_oggetto_query, qr_messaggio_query, qr_cc_query, qr_ccn_query, ht_template, fl_allegati, dt_inizio_validita, dt_fine_validita)
VALUES('4acc8bc3-b468-4ffd-ac0e-462392dd1f66'::uuid, 'EME_RICH_VAR_SOTTOMESSA', 'Email notifica RICHIESTA VARIAZIONE sottomessa - allegati richiesti disponibili', 'select ''Richiesta di Variazione Sottomessa''', NULL, NULL, NULL, 'E’ stata inoltrata la richiesta di <br /><br />{{data_invio_richiesta}} relativa al progetto <br /><br />{{projectcode}} <br /><br />Organizzazione: {{legalName}}<br /><br />Rappresentante Legale: {{rappresentanteLegale}}<br /><br />Progetti coinvolti: {{projectCodes}}<br /><br />Variazioni richieste:<br /><br />{{variazioniHtml}}<br /><br />Gli allegati richiesti sono stati inviati e disponibili nella sezione MyErasmus a Voi riservata', 'NO ', '2026-03-17', '2444-12-31') ON CONFLICT (id) DO NOTHING;

-- Template email esito emendamento positivo e negativo.
INSERT INTO eplusop.apl_mtd_eml_template
(id, cd_codice, dl_descrizione, qr_oggetto_query, qr_messaggio_query, qr_cc_query, qr_ccn_query, ht_template, fl_allegati, dt_inizio_validita, dt_fine_validita)
VALUES('e8682547-a71a-4509-8de4-25f600719138'::uuid, 'EME_ESITO_EMENDAMENTO_POS', 'Email notifica creazione emendamento positivamente', 'select ''MAIL DI TU - Programma Erasmus+ {{tipiVariazione}}''', NULL, NULL, NULL, 'MAIL DI TU - <p>Alla c.a. Rappresentante Legale<br/>{{legalName}}<br/>{{citta}}<br/>PEC: {{pec}}<br/>{{personeContatto}}<br/>Oggetto: Programma Erasmus+ {{tipiVariazione}}<br/><br/>Gentile Rappresentante Legale,<br/><br/>A seguito della Vs. comunicazione, ricevuta in data {{data_invio_richiesta}}, l''Agenzia Nazionale Erasmus+ INDIRE prende atto della variazione dei seguenti dati del Vs. Organizzazione:<br/><br/>{{variazioniHtml}}Le variazioni sopra elencate sono state accettate per i seguenti progetti:<br/>{{projectCodes}}<br/><br/>Cordiali saluti,<br/>Agenzia Nazionale Erasmus+ INDIRE</p>', 'NO ', '2026-03-17', '2444-12-31') ON CONFLICT (id) DO UPDATE SET
  cd_codice = EXCLUDED.cd_codice,
  dl_descrizione = EXCLUDED.dl_descrizione,
  qr_oggetto_query = EXCLUDED.qr_oggetto_query,
  qr_messaggio_query = EXCLUDED.qr_messaggio_query,
  qr_cc_query = EXCLUDED.qr_cc_query,
  qr_ccn_query = EXCLUDED.qr_ccn_query,
  ht_template = EXCLUDED.ht_template,
  fl_allegati = EXCLUDED.fl_allegati,
  dt_inizio_validita = EXCLUDED.dt_inizio_validita,
  dt_fine_validita = EXCLUDED.dt_fine_validita;

INSERT INTO eplusop.apl_mtd_eml_template
(id, cd_codice, dl_descrizione, qr_oggetto_query, qr_messaggio_query, qr_cc_query, qr_ccn_query, ht_template, fl_allegati, dt_inizio_validita, dt_fine_validita)
VALUES('9eb22ba2-f6c0-4b56-ba23-37c72187624a'::uuid, 'EME_ESITO_EMENDAMENTO_NEG', 'Email notifica creazione emendamento negativamente', 'select ''MAIL DI TU - Emendamento Rifiutato''', NULL, NULL, NULL, 'MAIL DI TU L''emendamento per il progetto {{projectcode}} <br /> richiesto in data {{data_invio_richiesta}}<br /><br /> &egrave stato respinto.', 'NO ', '2026-03-17', '2444-12-31') ON CONFLICT (id) DO UPDATE SET
  cd_codice = EXCLUDED.cd_codice,
  dl_descrizione = EXCLUDED.dl_descrizione,
  qr_oggetto_query = EXCLUDED.qr_oggetto_query,
  qr_messaggio_query = EXCLUDED.qr_messaggio_query,
  qr_cc_query = EXCLUDED.qr_cc_query,
  qr_ccn_query = EXCLUDED.qr_ccn_query,
  ht_template = EXCLUDED.ht_template,
  fl_allegati = EXCLUDED.fl_allegati,
  dt_inizio_validita = EXCLUDED.dt_inizio_validita,
  dt_fine_validita = EXCLUDED.dt_fine_validita;

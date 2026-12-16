-- TEMPLATE REPORT ED EMAIL - REL11
-- Sorgenti: 44-RIP template report e 47-RIP template email.
-- Inserimenti resi ripetibili con ON CONFLICT DO NOTHING.
-- I template Emendamenti sono tenuti separati perché hanno versioni successive
-- sovrapposte (insert/update) da confrontare con gli MD5 della baseline Docker.

/* TEMPLATE */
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

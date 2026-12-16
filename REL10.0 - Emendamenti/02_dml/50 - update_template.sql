UPDATE eplusop.apl_mtd_rpt_template
SET cd_code='EME_LETTERA_RIFIUTO', db_desc='Template rinuncia emendamento', xm_template='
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
		<band height="28">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="26" uuid="fd40d572-d8b0-469b-b36d-c43c34172d9e">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11" isItalic="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{data}]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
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
		<band height="50">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="40" uuid="6c96d51f-8682-4675-bb7e-a9152ca59c38">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>La Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDott.ssa Sara Pagliai"]]></textFieldExpression>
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
', dt_inizio_validita='2023-10-27', dt_fine_validita='2444-12-31', id_tipo_documento='c45c7e49-98ca-4723-9d98-3f6ff49f6a10'::uuid
WHERE id='070af1ef-c41f-4b82-9121-f7296ea9877c'::uuid;
UPDATE eplusop.apl_mtd_rpt_template
SET cd_code='EME_BILAT_FIRMA_DG', db_desc='Template emendamento per firma dirigente', xm_template='UPDATE eplusop.apl_mtd_rpt_template
SET cd_code=''EME_LETTERA_RIFIUTO'', db_desc=''Template rinuncia emendamento'', xm_template=''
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
		<defaultValueExpression><![CDATA["LegalName dell''''Organizzazione"]]></defaultValueExpression>
	</parameter>
	<parameter name="citta" class="java.lang.String">
		<defaultValueExpression><![CDATA["Città dell''''Organizzazione"]]></defaultValueExpression>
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
		<band height="28">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="26" uuid="fd40d572-d8b0-469b-b36d-c43c34172d9e">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11" isItalic="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{data}]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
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
				<textFieldExpression><![CDATA["A seguito della Vs. comunicazione, ricevuta con ns. prot. " + $P{numeroProtocolloRichiesta} + " del " + $P{dataRichiesta} + ", l''''Agenzia Nazionale Erasmus+ INDIRE è spiacente di comunicare il rifiuto della variazione dei seguenti dati del Vs. istituto:"]]></textFieldExpression>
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
		<band height="50">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="40" uuid="6c96d51f-8682-4675-bb7e-a9152ca59c38">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Right" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>La Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDott.ssa Sara Pagliai"]]></textFieldExpression>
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
'', dt_inizio_validita=''2023-10-27'', dt_fine_validita=''2444-12-31'', id_tipo_documento=''c45c7e49-98ca-4723-9d98-3f6ff49f6a10''::uuid
WHERE id=''070af1ef-c41f-4b82-9121-f7296ea9877c''::uuid;
UPDATE eplusop.apl_mtd_rpt_template
SET cd_code=''EME_BILAT_FIRMA_DG'', db_desc=''Template emendamento per firma dirigente'', xm_template=''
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
	<parameter name="validazioni" class="java.lang.String">
		<defaultValueExpression><![CDATA[""]]></defaultValueExpression>
	</parameter>
	<parameter name="azioneChiave" class="java.lang.String"/>
	<parameter name="descrizioneItalianoSettore" class="java.lang.String"/>
	<parameter name="data" class="java.lang.String"/>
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
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="f3bcc02c-bfeb-4728-969e-32350c80373e">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement>
					<font fontName="Arial" size="11" isBold="false" isItalic="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{data}]]></textFieldExpression>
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
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Programma Erasmus+¹"]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["Attività KA" + $P{azioneChiave}]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["Mobilità per l’apprendimento individuale"]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["Emendamento n° 1 alla Convenzione nr. " + $P{projectCode}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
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
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11"/>
				</textElement>
				<textFieldExpression><![CDATA["<b>Agenzia Nazionale Erasmus Plus</b> - Mobilità per l’apprendimento individuale "]]></textFieldExpression>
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
		<band height="5">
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
				<textFieldExpression><![CDATA["Codice fiscale nr. 80030350484"]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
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
		<band height="5">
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
		<band height="5">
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
				<textFieldExpression><![CDATA["qui di seguito denominata <b>Agenzia Nazionale (AN)</b>"]]></textFieldExpression>
			</textField>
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
				<textFieldExpression><![CDATA["rappresentata dal Direttore Dott. Flaminio Galli"]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["e"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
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
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{organizzazione}]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{indirizzo}]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{cap} + ", " + $P{citta}]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{codiceFiscale} != "" ? "CF: " + $P{codiceFiscale} : "PI: " + $P{partitaIva}]]></textFieldExpression>
			</textField>
		</band>
		<band height="5">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["OID: " + $P{oid}]]></textFieldExpression>
			</textField>
		</band>
		<band height="10">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="20" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="5" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="9" isBold="false" isUnderline="false"/>
				</textElement>
				<textFieldExpression><![CDATA["²Riferimento al Regolamento (UE) n°2021/817 del Parlamento Europeo e del Consiglio del 20 maggio 2021 che istituisce \"Erasmus+\": il programma dell''''Unione per l''''istruzione, la formazione, la gioventù e lo sport e che abroga il Regolamento (UE) n. 1288/2013."]]></textFieldExpression>
			</textField>
			<line>
				<reportElement x="50" y="0" width="150" height="1" uuid="852294d9-2810-4973-a52b-443f2975bb54"/>
			</line>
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
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["ai sensi dell’<b>art. 39</b>, la modifica della Scheda tecnica, 1. Dati generali del seguente articolo alla presente Convenzione"]]></textFieldExpression>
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
					<font fontName="Arial" size="11" isBold="true" isUnderline="true"/>
				</textElement>
				<textFieldExpression><![CDATA["1. Dati generali"]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["DATI GENERALI DELLA CONVENZIONE"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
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
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Ai sensi dell’<b>ALLEGATO 5 – NORME SPECIFICHE - art. 1.3. Aumento della sovvenzione per sostegno all''''inclusione e costi eccezionali</b>, la modifica della Scheda tecnica, punto 3. Sovvenzione del seguente articolo alla presente Convenzione:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="13" splitType="Stretch">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="2329bdfb-ad2e-49f6-a5b3-1b6592b88f03">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["3. Sovvenzione"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="8728a90b-98c6-4cf5-a05a-9e00e957dbb9">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="html">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{validazioni}]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="d37d09c3-8396-4eca-87fc-171ca13af3dc">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Tutte le altre disposizioni della Convenzione nr. 2024-1-IT02-KA121-SCH-000198698 e dei suoi Allegati non riportate nel presente Emendamento sono da considerarsi invariate."]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="40dfee3b-a2da-4077-9d90-11102c59f74d">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["In base a quanto previsto dall’art. 39.2 l’Emendamento entra in vigore alla data della firma del Direttore Generale dell''''Agenzia Nazionale."]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="634fb913-265b-460b-bb15-4c9f3ff71cac">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["Le modifiche diventeranno effettive alla data di entrata in vigore dell’emendamento."]]></textFieldExpression>
			</textField>
		</band>
		<band height="50"/>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="df2a0891-de9a-44a7-b460-77b99a9f98f0">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Per il Beneficiario"]]></textFieldExpression>
			</textField>
		</band>
		<band height="10">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="96c634c4-9ee8-4127-a60c-b14e16df1897">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Il Rappresentante Legale"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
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
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["FIRMA"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA["firmato digitalmente ai sensi del D.P.R. 445/2000 e del D.Lgs 82/2005 e s.s.mm.i."]]></textFieldExpression>
			</textField>
		</band>
		<band height="26">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Per la AN"]]></textFieldExpression>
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
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Il Direttore Generale"]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="styled">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Dott. Flaminio Galli"]]></textFieldExpression>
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
					<font fontName="Arial" size="9" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Documento informatico firmato digitalmente ai sensi del T.U.445/2000 e del D.Lgs 82/2005 e rispettive norme collegate, il quale sostituisce il documento cartaceo e la firma autografa."]]></textFieldExpression>
			</textField>
		</band>
	</detail>
	<pageFooter>
		<band height="80" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="595" height="80" uuid="57e90301-bbff-431d-b6ba-9b98ba3418b5"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
			<textField textAdjust="StretchHeight">
				<reportElement x="462" y="0" width="100" height="20" forecolor="#006FFF" uuid="cba44747-8d27-4a69-bea4-ae63c0affa87"/>
				<textElement textAlignment="Right"/>
				<textFieldExpression><![CDATA[$V{PAGE_NUMBER}]]></textFieldExpression>
			</textField>
		</band>
	</pageFooter>
</jasperReport>
'', dt_inizio_validita=''2023-10-27'', dt_fine_validita=''2444-12-31'', id_tipo_documento=''c45c7e49-98ca-4723-9d98-3f6ff49f6a10''::uuid
WHERE id=''57d61bf3-665a-488d-b8e1-acf8772da298''::uuid;
UPDATE eplusop.apl_mtd_rpt_template
SET cd_code=''EME_UNILAT_PV_BONARIA'', db_desc=''Template emendamento senza firma'', xm_template=''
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
				<reportElement x="53" y="0" width="495" height="13" uuid="1f2c2748-3eea-4c3a-8ac7-64c107842e94">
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
				<textFieldExpression><![CDATA["<b>Alla c.a. Rappresentante Legale</b>\n" + $P{organizzazione} + "\n" + $P{citta}]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["Oggetto: Progrmma Erasmus+ KA"+ $P{azioneChiave} + " - " + $P{descrizioneItalianoSettore} + "\n<b>Convenzione nr.: " + $P{projectCode} + "</b>."]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["A seguito della Vs. comunicazione, ricevuta con ns. prot. " + $P{numeroProtocolloRichiesta} + " del " + $P{dataRichiesta} + ", l’Agenzia Nazionale Erasmus+ INDIRE prende atto della variazione dei seguenti dati del Vs. istituto:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="70" y="0" width="478" height="13" uuid="6c74c6e3-2235-41ca-a500-6544187d2795">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="html"/>
				<textFieldExpression><![CDATA[$P{validazioni}]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="2bf417e8-9c15-4bc9-b32d-a2a4dc37ace4">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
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
				<textElement textAlignment="Right" markup="styled"/>
				<textFieldExpression><![CDATA["<b>La Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDr.ssa Sara Pagliai "]]></textFieldExpression>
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
</jasperReport>
'', dt_inizio_validita=''2023-10-27'', dt_fine_validita=''2444-12-31'', id_tipo_documento=''c45c7e49-98ca-4723-9d98-3f6ff49f6a10''::uuid
WHERE id=''6230bb2b-f4a7-4ecf-8256-34ab8273e398''::uuid;
UPDATE eplusop.apl_mtd_rpt_template
SET cd_code=''EME_UNILAT_PV_COORD'', db_desc=''Template emendamento per firma coordinatore'', xm_template=''
<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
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
	<parameter name="organizzazione" class="java.lang.String"/>
	<parameter name="citta" class="java.lang.String"/>
	<parameter name="ka" class="java.lang.String"/>
	<parameter name="settore" class="java.lang.String"/>
	<parameter name="isBozza" class="java.lang.Boolean"/>
	<parameter name="projectCode" class="java.lang.String"/>
	<parameter name="validazioni" class="java.lang.String"/>
	<parameter name="azioneChiave" class="java.lang.String"/>
	<parameter name="descrizioneItalianoSettore" class="java.lang.String"/>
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
				<textFieldExpression><![CDATA["<b>Alla c.a. Rappresentante Legale</b>\n" + $P{organizzazione} + "\n" + $P{citta}]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["Oggetto: Progrmma Erasmus+ KA"+ $P{azioneChiave} + " - " + $P{descrizioneItalianoSettore} + "\n<b>Convenzione nr.: " + $P{projectCode} + "</b>."]]></textFieldExpression>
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
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b7f3af9-91ea-4e34-9976-fa6aadcc6261">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textFieldExpression><![CDATA["A seguito della Vs. comunicazione, ricevuta con ns. prot. " + $P{numeroProtocolloRichiesta} + " del " + $P{dataRichiesta} + ", l’Agenzia Nazionale Erasmus+ INDIRE prende atto della variazione dei seguenti dati del Vs. istituto:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="5953a270-2dc8-406f-8f7f-1e5ecf3de1fe">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<textElement markup="html"/>
				<textFieldExpression><![CDATA[$P{validazioni}]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="2bf417e8-9c15-4bc9-b32d-a2a4dc37ace4">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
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
				<textElement textAlignment="Right" markup="styled"/>
				<textFieldExpression><![CDATA["<b>La Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDr.ssa Sara Pagliai "]]></textFieldExpression>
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
</jasperReport>
'', dt_inizio_validita=''2023-10-27'', dt_fine_validita=''2444-12-31'', id_tipo_documento=''c45c7e49-98ca-4723-9d98-3f6ff49f6a10''::uuid
WHERE id=''bfda0a11-05c1-4501-8ae2-3f9ef46b199d''::uuid;
UPDATE eplusop.apl_mtd_rpt_template
SET cd_code=''EME_DECRETO'', db_desc=''Template decreto emendamento'', xm_template=''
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
$P{actionTypeCode}.toLowerCase().contains("ka121") ? "Mobilità per l''''apprendimento individuale" :
$P{actionTypeCode}.toLowerCase().contains("ka122") ? "Mobilità per l''''apprendimento individuale" :
$P{actionTypeCode}.toLowerCase().contains("ka130") ? "Accreditamento per i Consorzi di mobilità Erasmus+" :
$P{actionTypeCode}.toLowerCase().contains("ka131") ? "Mobilità degli studenti e dello staff dell''''Istruzione superiore supportate da fondi della politica interna della UE" :
$P{actionTypeCode}.toLowerCase().contains("ka171") ? "Mobilità degli studenti e dello staff dell''''Istruzione superiore supportate da fondi della politica esterna della UE" :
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
				<textFieldExpression><![CDATA["<b>VISTO</b> il D.Lgs. n. 213/2009, recante “Riordino degli enti di ricerca in attuazione dell''''articolo 1 della legge 27 settembre 2007, n. 165”;"]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["<b>VISTO</b> il D.Lgs n. 165/2001 recante “Norme generali sull''''ordinamento del lavoro alle dipendenze delle amministrazioni pubbliche”;"]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["<b>RILEVATO</b> che a seguito della Nota nr." + $P{numeroNota} + " trasmessa dall’Agenzia Nazionale Erasmus+ INDIRE, nr. " + $P{numeroBeneficiari} + " Beneficiari nell’ambito Settore " + $P{dbDescrizioneItaliano} + " - Azione Chiave " + $P{azioneChiave} + " – " + $P{actionTypeCode} + " - Mobilità per l''''apprendimento individuale hanno trasmesso tramite la piattaforma europea Beneficiary Module una richiesta ammissibile di incremento del contributo indicato in Convenzione;"]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["<b>RILEVATO</b>, pertanto, che ad oggi risultano formalmente pervenuti da parte dei Beneficiari del Settore " + $P{dbDescrizioneItaliano} + "- Azione Chiave " + $P{azioneChiave} + " – " + $P{actionTypeCode} + " - Mobilità per l''''apprendimento individuale in tutto n. "  + $P{numeroEmendamenti} + " emendamenti alle Convenzioni come da dettaglio di cui alla tabella riportata di seguito;"]]></textFieldExpression>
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
'', dt_inizio_validita=''2023-10-27'', dt_fine_validita=''2444-12-31'', id_tipo_documento=''1a382cf9-1477-44cd-9f5a-f2f320aae435''::uuid
WHERE id=''cb3aea0f-1316-49ac-a966-aee4222e6987''::uuid;', dt_inizio_validita='2023-10-27', dt_fine_validita='2444-12-31', id_tipo_documento='c45c7e49-98ca-4723-9d98-3f6ff49f6a10'::uuid
WHERE id='57d61bf3-665a-488d-b8e1-acf8772da298'::uuid;
UPDATE eplusop.apl_mtd_rpt_template
SET cd_code='EME_UNILAT_PV_BONARIA', db_desc='Template emendamento senza firma', xm_template='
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
				<reportElement x="53" y="0" width="495" height="13" uuid="1f2c2748-3eea-4c3a-8ac7-64c107842e94">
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
				<textFieldExpression><![CDATA["<b>Alla c.a. Rappresentante Legale</b>\n" + $P{organizzazione} + "\n" + $P{citta}]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["Oggetto: Progrmma Erasmus+ KA"+ $P{azioneChiave} + " - " + $P{descrizioneItalianoSettore} + "\n<b>Convenzione nr.: " + $P{projectCode} + "</b>."]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["A seguito della Vs. comunicazione, ricevuta con ns. prot. " + $P{numeroProtocolloRichiesta} + " del " + $P{dataRichiesta} + ", l’Agenzia Nazionale Erasmus+ INDIRE prende atto della variazione dei seguenti dati del Vs. istituto:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="70" y="0" width="478" height="13" uuid="6c74c6e3-2235-41ca-a500-6544187d2795">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement markup="html"/>
				<textFieldExpression><![CDATA[$P{validazioni}]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="2bf417e8-9c15-4bc9-b32d-a2a4dc37ace4">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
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
				<textElement textAlignment="Right" markup="styled"/>
				<textFieldExpression><![CDATA["<b>La Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDr.ssa Sara Pagliai "]]></textFieldExpression>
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
</jasperReport>
', dt_inizio_validita='2023-10-27', dt_fine_validita='2444-12-31', id_tipo_documento='c45c7e49-98ca-4723-9d98-3f6ff49f6a10'::uuid
WHERE id='6230bb2b-f4a7-4ecf-8256-34ab8273e398'::uuid;
UPDATE eplusop.apl_mtd_rpt_template
SET cd_code='EME_DECRETO', db_desc='Template decreto emendamento', xm_template='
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
', dt_inizio_validita='2023-10-27', dt_fine_validita='2444-12-31', id_tipo_documento='1a382cf9-1477-44cd-9f5a-f2f320aae435'::uuid
WHERE id='cb3aea0f-1316-49ac-a966-aee4222e6987'::uuid;
UPDATE eplusop.apl_mtd_rpt_template
SET cd_code='EME_UNILAT_PV_COORD', db_desc='Template emendamento per firma coordinatore', xm_template='
<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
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
	<parameter name="organizzazione" class="java.lang.String"/>
	<parameter name="citta" class="java.lang.String"/>
	<parameter name="ka" class="java.lang.String"/>
	<parameter name="settore" class="java.lang.String"/>
	<parameter name="isBozza" class="java.lang.Boolean"/>
	<parameter name="projectCode" class="java.lang.String"/>
	<parameter name="validazioni" class="java.lang.String"/>
	<parameter name="azioneChiave" class="java.lang.String"/>
	<parameter name="descrizioneItalianoSettore" class="java.lang.String"/>
	<parameter name="data" class="java.lang.String"/>
	<parameter name="numeroProtocolloRichiesta" class="java.lang.String"/>
	<parameter name="dataRichiesta" class="java.lang.String"/>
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
				<textFieldExpression><![CDATA["<b>Alla c.a. Rappresentante Legale</b>\n" + $P{organizzazione} + "\n" + $P{citta}]]></textFieldExpression>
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
				<textFieldExpression><![CDATA["Oggetto: Programma Erasmus+ KA"+ $P{azioneChiave} + " - " + $P{descrizioneItalianoSettore} + "\n<b>Convenzione nr.: " + $P{projectCode} + "</b>."]]></textFieldExpression>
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
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="4b7f3af9-91ea-4e34-9976-fa6aadcc6261">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textFieldExpression><![CDATA["A seguito della Vs. comunicazione, ricevuta con ns. prot. " + $P{numeroProtocolloRichiesta} + " del " + $P{dataRichiesta} + ", l’Agenzia Nazionale Erasmus+ INDIRE prende atto della variazione dei seguenti dati del Vs. istituto:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="5953a270-2dc8-406f-8f7f-1e5ecf3de1fe">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
				</reportElement>
				<textElement markup="html"/>
				<textFieldExpression><![CDATA[$P{validazioni}]]></textFieldExpression>
			</textField>
		</band>
		<band height="40">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="2bf417e8-9c15-4bc9-b32d-a2a4dc37ace4">
					<property name="com.jaspersoft.studio.unit.y" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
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
				<textElement textAlignment="Right" markup="styled"/>
				<textFieldExpression><![CDATA["<b>La Coordinatrice dell’Agenzia Nazionale Erasmus+ INDIRE</b>\nDr.ssa Sara Pagliai "]]></textFieldExpression>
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
</jasperReport>
', dt_inizio_validita='2023-10-27', dt_fine_validita='2444-12-31', id_tipo_documento='c45c7e49-98ca-4723-9d98-3f6ff49f6a10'::uuid
WHERE id='bfda0a11-05c1-4501-8ae2-3f9ef46b199d'::uuid;
UPDATE eplusop.apl_mtd_rpt_template
SET cd_code='EM_VAR', db_desc='Template richiesta variazione/emendamenti', xm_template='<!-- Created with Jaspersoft Studio version 6.18.1.final utlizzo versione della libreria JasperReports6.18.1-9d75d1969e774d4f179fb3be8401e98a0e6d1611  -->
<jasperReport xmlns="http://jasperreports.sourceforge.net/jasperreports" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports http://jasperreports.sourceforge.net/xsd/jasperreport.xsd" name="Richiesta_Variazione.docx" pageWidth="595" pageHeight="841" whenNoDataType="NoDataSection" columnWidth="595" leftMargin="0" rightMargin="0" topMargin="0" bottomMargin="0" uuid="dabb10f9-8dfe-45aa-a466-c991e5081733">
	<property name="com.jaspersoft.studio.unit." value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageHeight" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.pageWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.topMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.bottomMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.leftMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.rightMargin" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnWidth" value="pixel"/>
	<property name="com.jaspersoft.studio.unit.columnSpacing" value="pixel"/>
	<property name="net.sf.jasperreports.export.pdfa.conformance" value="PDF_A_1A"/>
	<property name="net.sf.jasperreports.export.pdf.tagged" value="true"/>
	<property name="net.sf.jasperreports.export.pdf.creationDate" value="true"/>
	<property name="net.sf.jasperreports.export.pdf.metadata.author" value="IlTuoNome"/>
	<property name="net.sf.jasperreports.export.pdf.metadata.title" value="TitoloDelDocumento"/>
	<property name="com.jaspersoft.studio.data.defaultdataadapter" value="One Empty Record"/>
	<property name="net.sf.jasperreports.print.create.bookmarks" value="true"/>
	<style name="Table_TH" mode="Opaque" backcolor="#DCDCDC">
		<box>
			<pen lineWidth="0.5" lineColor="#848484"/>
			<topPen lineWidth="0.5" lineColor="#848484"/>
			<leftPen lineWidth="0.5" lineColor="#848484"/>
			<bottomPen lineWidth="0.5" lineColor="#848484"/>
			<rightPen lineWidth="0.5" lineColor="#848484"/>
		</box>
	</style>
	<style name="Table_CH" mode="Opaque" backcolor="#DCDCDC">
		<box>
			<pen lineWidth="0.5" lineColor="#848484"/>
			<topPen lineWidth="0.5" lineColor="#848484"/>
			<leftPen lineWidth="0.5" lineColor="#848484"/>
			<bottomPen lineWidth="0.5" lineColor="#848484"/>
			<rightPen lineWidth="0.5" lineColor="#848484"/>
		</box>
	</style>
	<style name="Table_TD" mode="Opaque" backcolor="#FFFFFF">
		<box>
			<pen lineWidth="0.5" lineColor="#848484"/>
			<topPen lineWidth="0.5" lineColor="#848484"/>
			<leftPen lineWidth="0.5" lineColor="#848484"/>
			<bottomPen lineWidth="0.5" lineColor="#848484"/>
			<rightPen lineWidth="0.5" lineColor="#848484"/>
		</box>
	</style>
	<subDataset name="Dataset1" uuid="41d447a5-e4fd-4c31-b768-9292fda6615c">
		<queryString>
			<![CDATA[]]>
		</queryString>
		<field name="tipo" class="java.lang.String"/>
		<field name="variazioneHtml" class="java.lang.String"/>
		<field name="categoria" class="java.lang.String"/>
		<group name="grpCategoria">
			<groupExpression><![CDATA[$F{categoria}]]></groupExpression>
		</group>
	</subDataset>
	<parameter name="isBozza" class="java.lang.Boolean">
		<defaultValueExpression><![CDATA[true]]></defaultValueExpression>
	</parameter>
	<parameter name="projectCodes" class="java.lang.String"/>
	<parameter name="legalName" class="java.lang.String"/>
	<parameter name="dataInvio" class="java.lang.String"/>
	<parameter name="variazioniRows" class="net.sf.jasperreports.engine.data.JRBeanCollectionDataSource"/>
	<queryString>
		<![CDATA[]]>
	</queryString>
	<background>
		<band height="810">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<image>
				<reportElement mode="Transparent" x="100" y="0" width="400" height="400" uuid="96a6a5a9-5f59-487e-b10c-8a3170c7df66">
					<printWhenExpression><![CDATA[$P{isBozza}]]></printWhenExpression>
				</reportElement>
				<imageExpression><![CDATA["images/filigrana.png"]]></imageExpression>
			</image>
			<image>
				<reportElement mode="Transparent" x="100" y="400" width="400" height="400" uuid="0f985cdb-829e-4ff0-9c92-dd884bf96c29">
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
		<band height="21" splitType="Stretch">
			<textField>
				<reportElement x="53" y="0" width="107" height="13" uuid="9ac786f1-9e8b-4ba4-b64b-26305b1ee269">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{dataInvio}]]></textFieldExpression>
			</textField>
		</band>
		<band height="18">
			<textField>
				<reportElement x="58" y="1" width="495" height="13" uuid="a60725b2-642c-4fa5-93d5-be04a4acc3c7">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Center">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Richiesta Variazioni"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="45">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<printWhenExpression><![CDATA[$P{legalName}!=null && !$P{legalName}.isBlank()]]></printWhenExpression>
			<textField>
				<reportElement x="53" y="0" width="95" height="13" uuid="c46ddb1f-393f-4efd-9866-b3b8a1c032be">
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Organizzazione: "]]></textFieldExpression>
			</textField>
			<textField textAdjust="StretchHeight">
				<reportElement x="54" y="22" width="494" height="13" uuid="21c5a605-8692-4a37-a989-0c256d05ca3b">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{legalName}]]></textFieldExpression>
			</textField>
		</band>
		<band height="15" splitType="Stretch">
			<textField>
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left">
					<font fontName="Arial" size="11" isBold="true"/>
				</textElement>
				<textFieldExpression><![CDATA["Vengono richieste le seguenti variazioni ai progetti sotto elencati:"]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="15" splitType="Stretch">
			<printWhenExpression><![CDATA[$P{projectCodes} != null]]></printWhenExpression>
			<textField textAdjust="StretchHeight">
				<reportElement x="53" y="0" width="495" height="13" uuid="08e7cb5e-d59a-4111-aa79-f2aae571eb4a">
					<property name="com.jaspersoft.studio.unit.width" value="px"/>
					<property name="com.jaspersoft.studio.unit.height" value="px"/>
				</reportElement>
				<textElement textAlignment="Left" markup="html">
					<font fontName="Arial" size="11" isBold="false"/>
				</textElement>
				<textFieldExpression><![CDATA[$P{projectCodes}]]></textFieldExpression>
			</textField>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
		<band height="90">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
			<componentElement>
				<reportElement x="53" y="0" width="495" height="90" uuid="1e9d17d8-0c7c-47f1-a08f-aa0939d344c4">
					<property name="com.jaspersoft.studio.layout" value="com.jaspersoft.studio.editor.layout.VerticalRowLayout"/>
					<property name="com.jaspersoft.studio.table.style.table_header" value="Table_TH"/>
					<property name="com.jaspersoft.studio.table.style.column_header" value="Table_CH"/>
					<property name="com.jaspersoft.studio.table.style.detail" value="Table_TD"/>
				</reportElement>
				<jr:table xmlns:jr="http://jasperreports.sourceforge.net/jasperreports/components" xsi:schemaLocation="http://jasperreports.sourceforge.net/jasperreports/components http://jasperreports.sourceforge.net/xsd/components.xsd" whenNoDataType="NoDataCell">
					<datasetRun subDataset="Dataset1" uuid="a359cba4-6276-4d13-b97d-c765490efcf4">
						<dataSourceExpression><![CDATA[$P{variazioniRows}]]></dataSourceExpression>
					</datasetRun>
					<jr:column width="247" uuid="4890ea2d-427b-4e26-a4d9-e306d3b2c354">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna1"/>
						<jr:groupHeader groupName="grpCategoria">
							<jr:cell style="Table_CH" height="30" rowSpan="1">
								<box>
									<rightPen lineWidth="0.0"/>
								</box>
								<textField isBlankWhenNull="true">
									<reportElement positionType="Float" x="0" y="0" width="247" height="30" uuid="a05eb986-138c-4b69-8022-1aaeb8da193b">
										<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
									</reportElement>
									<box topPadding="3" bottomPadding="3"/>
									<textElement verticalAlignment="Middle" markup="none">
										<font isBold="true"/>
										<paragraph leftIndent="5"/>
									</textElement>
									<textFieldExpression><![CDATA[$F{categoria}]]></textFieldExpression>
								</textField>
							</jr:cell>
						</jr:groupHeader>
						<jr:columnHeader style="Table_CH" height="30" rowSpan="1">
							<staticText>
								<reportElement x="0" y="0" width="247" height="30" uuid="b042065e-b3bb-4572-8886-18a84650f2c8">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<textElement verticalAlignment="Middle">
									<font isBold="true"/>
									<paragraph leftIndent="5"/>
								</textElement>
								<text><![CDATA[TIPO]]></text>
							</staticText>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField>
								<reportElement x="0" y="0" width="247" height="30" uuid="af9f3fc7-120f-4905-b66c-7a6447c5c5bd">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<box topPadding="3" bottomPadding="3"/>
								<textElement verticalAlignment="Middle">
									<paragraph leftIndent="10"/>
								</textElement>
								<textFieldExpression><![CDATA[$F{tipo}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:column width="248" uuid="f44d2dd4-34bd-44d8-9dc7-a331a1bcf16e">
						<property name="com.jaspersoft.studio.components.table.model.column.name" value="Colonna2"/>
						<jr:groupHeader groupName="grpCategoria">
							<jr:cell style="Table_CH" height="30" rowSpan="1">
								<box>
									<pen lineWidth="0.5"/>
									<topPen lineWidth="0.5" lineStyle="Solid" lineColor="#848484"/>
									<leftPen lineWidth="0.0" lineStyle="Solid" lineColor="#000000"/>
									<bottomPen lineWidth="0.5" lineStyle="Solid" lineColor="#848484"/>
									<rightPen lineWidth="0.5" lineStyle="Solid" lineColor="#848484"/>
								</box>
							</jr:cell>
						</jr:groupHeader>
						<jr:columnHeader style="Table_CH" height="30" rowSpan="1">
							<staticText>
								<reportElement x="0" y="0" width="248" height="30" uuid="cf6fd509-daff-4aaf-b8d8-d252819aab13">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<textElement verticalAlignment="Middle">
									<font isBold="true"/>
									<paragraph leftIndent="5"/>
								</textElement>
								<text><![CDATA[VARIAZIONE]]></text>
							</staticText>
						</jr:columnHeader>
						<jr:detailCell style="Table_TD" height="30">
							<textField textAdjust="StretchHeight">
								<reportElement x="0" y="0" width="248" height="30" uuid="7c6edbb7-3825-479e-ba99-edd4b39360b3">
									<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
								</reportElement>
								<box topPadding="3" bottomPadding="3"/>
								<textElement verticalAlignment="Middle" markup="html">
									<paragraph leftIndent="10"/>
								</textElement>
								<textFieldExpression><![CDATA[$F{variazioneHtml}]]></textFieldExpression>
							</textField>
						</jr:detailCell>
					</jr:column>
					<jr:noData height="50">
						<textField>
							<reportElement x="0" y="0" width="495" height="30" uuid="8c4a6b7f-123f-45cc-ba2e-cc204060b5fd">
								<property name="com.jaspersoft.studio.unit.leftIndent" value="px"/>
							</reportElement>
							<textElement verticalAlignment="Middle">
								<paragraph leftIndent="5"/>
							</textElement>
							<textFieldExpression><![CDATA["Nessuna variazione"]]></textFieldExpression>
						</textField>
					</jr:noData>
				</jr:table>
			</componentElement>
		</band>
		<band height="13">
			<property name="com.jaspersoft.studio.unit.height" value="px"/>
		</band>
	</detail>
	<pageFooter>
		<band height="80" splitType="Stretch">
			<image>
				<reportElement x="0" y="0" width="595" height="80" uuid="57e90301-bbff-431d-b6ba-9b98ba3418b5"/>
				<imageExpression><![CDATA["images/footer.png"]]></imageExpression>
			</image>
			<textField>
				<reportElement x="462" y="0" width="100" height="20" forecolor="#006FFF" uuid="cba44747-8d27-4a69-bea4-ae63c0affa87"/>
				<textElement textAlignment="Right"/>
				<textFieldExpression><![CDATA[$V{PAGE_NUMBER}]]></textFieldExpression>
			</textField>
		</band>
	</pageFooter>
</jasperReport>
', dt_inizio_validita='2023-10-27', dt_fine_validita='2444-12-31', id_tipo_documento='c45c7e49-98ca-4723-9d98-3f6ff49f6a10'::uuid
WHERE id='ff4475ac-0b7d-4775-a6b9-045eb3bd26de'::uuid;
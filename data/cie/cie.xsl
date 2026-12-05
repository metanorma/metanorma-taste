<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:fo="http://www.w3.org/1999/XSL/Format"
	xmlns:mn="https://www.metanorma.org/ns/standoc"
	xmlns:mnx="https://www.metanorma.org/ns/xslt"
	xmlns:mathml="http://www.w3.org/1998/Math/MathML"
	xmlns:xalan="http://xml.apache.org/xalan"
	xmlns:fox="http://xmlgraphics.apache.org/fop/extensions"
	xmlns:pdf="http://xmlgraphics.apache.org/fop/extensions/pdf"
	xmlns:xlink="http://www.w3.org/1999/xlink"
	xmlns:java="http://xml.apache.org/xalan/java"
	exclude-result-prefixes="java"
	version="1.0">

	<!-- CIE taste: the cover page CIE prints on its Technical Notes and
	     Technical Reports. mn2pdf merges this stylesheet over the ISO
	     international-standard stylesheet by mn2pdf's xsl-file-override
	     option: the templates below replace the ISO cover page, and the
	     ISO body layout, running heads and footers are left untouched. -->

	<xsl:template name="layout-master-set">
		<fo:layout-master-set>
			<fo:simple-page-master master-name="cie-cover" page-width="210mm" page-height="297mm" margin="0mm">
				<fo:region-body margin="0mm"/>
			</fo:simple-page-master>
		</fo:layout-master-set>
	</xsl:template>

	<xsl:template name="cover-page">
		<xsl:param name="num"/>
		<xsl:variable name="contextNode" select="xalan:evaluate($bibdataContextNode)"/>
		<xsl:variable name="publisher" select="$contextNode/mn:contributor[mn:role/@type = 'publisher']/mn:organization"/>
		<xsl:variable name="doi" select="normalize-space($contextNode/mn:uri[@type = 'doi'])"/>
		<xsl:variable name="isbn" select="normalize-space($contextNode/mn:docidentifier[@type = 'ISBN'][1])"/>
		<xsl:variable name="primary_id" select="$contextNode/mn:docidentifier[@primary = 'true']"/>
		<xsl:variable name="doctype_label">
			<xsl:choose>
				<xsl:when test="$contextNode/mn:ext/mn:doctype[@language = $lang]">
					<xsl:value-of select="$contextNode/mn:ext/mn:doctype[@language = $lang]"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="$contextNode/mn:ext/mn:doctype[not(@language) or @language = '']"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>

		<fo:page-sequence master-reference="cie-cover" force-page-count="no-force" initial-page-number="1">
			<fo:flow flow-name="xsl-region-body">
				<xsl:call-template name="insert_firstpage_id">
					<xsl:with-param name="num" select="$num"/>
				</xsl:call-template>

				<!-- CIE logo, top left (25mm/23mm): the wordmark, with the
				     commission's name in the three working languages under it. -->
				<fo:block-container absolute-position="absolute" left="25mm" top="23mm" width="73mm">
					<fo:block font-size="0pt" role="SKIP">
						<xsl:choose>
							<xsl:when test="$publisher/mn:logo/mn:image/*[local-name() = 'svg']">
								<fo:instream-foreign-object content-width="42.7mm" fox:alt-text="International Commission on Illumination" fox:placement="Block">
									<xsl:copy-of select="$publisher/mn:logo/mn:image/*[local-name() = 'svg']"/>
								</fo:instream-foreign-object>
							</xsl:when>
							<xsl:when test="$publisher/mn:logo/mn:image/@src">
								<fo:external-graphic src="url({$publisher/mn:logo/mn:image/@src})" content-width="42.7mm" fox:alt-text="International Commission on Illumination" fox:placement="Block"/>
							</xsl:when>
							<xsl:otherwise>
								<fo:block font-family="Carlito, Calibri, Arial, sans-serif" font-size="26pt" font-weight="bold" color="#1857A8">cie</fo:block>
							</xsl:otherwise>
						</xsl:choose>
					</fo:block>
					<fo:block font-family="Carlito, Calibri, Arial, sans-serif" font-size="11pt" line-height="1.18" color="#666666" margin-top="13pt">
						<fo:block>International Commission on Illumination</fo:block>
						<fo:block>Commission Internationale de l'Eclairage</fo:block>
						<fo:block>Internationale Beleuchtungskommission</fo:block>
					</fo:block>
				</fo:block-container>

				<!-- ISBN and DOI, top right, right-aligned -->
				<fo:block-container absolute-position="absolute" left="91mm" top="25mm" width="94mm">
					<fo:block font-family="Carlito, Calibri, Arial, sans-serif" font-size="10.5pt" line-height="1.35" text-align="right">
						<xsl:if test="$isbn != ''">
							<fo:block>ISBN <xsl:value-of select="$isbn"/></fo:block>
						</xsl:if>
						<xsl:if test="$doi != ''">
							<fo:block>DOI: <xsl:value-of select="$doi"/></fo:block>
						</xsl:if>
					</fo:block>
				</fo:block-container>

				<!-- Document type, large grey two-line label -->
				<fo:block-container absolute-position="absolute" left="25mm" top="108mm" width="160mm">
					<fo:block font-family="Raleway, Carlito, Arial, sans-serif" font-weight="bold" font-size="84pt" line-height="1.03" color="#404040" text-transform="uppercase" letter-spacing="0.2pt">
						<xsl:value-of select="normalize-space($doctype_label)"/>
					</fo:block>
				</fo:block-container>

				<!-- Title -->
				<fo:block-container absolute-position="absolute" left="25mm" top="196mm" width="160mm">
					<fo:block font-family="Carlito, Calibri, Arial, sans-serif" font-size="26pt" font-weight="bold" line-height="1.15" color="#000000">
						<xsl:apply-templates select="$contextNode/mn:title[@language = $lang and @type = 'title-intro']"/>
						<xsl:apply-templates select="$contextNode/mn:title[@language = $lang and @type = 'title-main']"/>
						<xsl:apply-templates select="$contextNode/mn:title[@language = $lang and @type = 'title-part']"/>
						<xsl:apply-templates select="$contextNode/mn:title[@language = $lang and @type = 'title-complementary']"/>
					</fo:block>
				</fo:block-container>

				<!-- Identifier, at the foot, above a rule across the text column -->
				<fo:block-container absolute-position="absolute" left="25mm" top="262mm" width="160mm">
					<fo:block font-family="Carlito, Calibri, Arial, sans-serif" font-size="11pt" color="#000000">
						<xsl:choose>
							<xsl:when test="$primary_id">
								<xsl:value-of select="normalize-space($primary_id)"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="normalize-space($contextNode/mn:docidentifier[1])"/>
							</xsl:otherwise>
						</xsl:choose>
					</fo:block>
					<fo:block border-top="0.5pt solid #000000" margin-top="3.5mm" font-size="0pt" role="SKIP">&#160;</fo:block>
				</fo:block-container>

			</fo:flow>
		</fo:page-sequence>
	</xsl:template>


	<!-- The ISO inner cover page renders the copyright statement in a
	     fixed-height container aligned to the page foot, so a statement
	     longer than the box is clipped. CIE prints its organisation page
	     in full flow at the inside front cover: render the boilerplate
	     statement as an ordinary flowing page, keeping the ISO preface
	     page numbering, running head and footer. -->
	<xsl:template name="inner-cover-page">
		<xsl:param name="num"/>
		<xsl:if test="normalize-space(/mn:metanorma/mn:boilerplate/mn:copyright-statement) != ''">
			<fo:page-sequence force-page-count="no-force" xsl:use-attribute-sets="page-sequence-preface">
				<xsl:call-template name="refinePageSequenceCommon"/>
				<xsl:call-template name="refine_page-sequence-preface"/>
				<xsl:variable name="document-master-reference_addon" select="$variables/mnx:doc[@num = $num]/document-master-reference_addon"/>
				<xsl:attribute name="master-reference">
					<xsl:value-of select="concat('preface_first',$document-master-reference_addon)"/>
				</xsl:attribute>
				<xsl:call-template name="insertHeaderEven">
					<xsl:with-param name="num" select="$num"/>
					<xsl:with-param name="header_region_name"><xsl:value-of select="concat('header-preface-first',$document-master-reference_addon)"/></xsl:with-param>
				</xsl:call-template>
				<xsl:call-template name="insertHeaderFooter">
					<xsl:with-param name="num" select="$num"/>
					<xsl:with-param name="font-weight">normal</xsl:with-param>
					<xsl:with-param name="is_footer">true</xsl:with-param>
					<xsl:with-param name="insert_header_first">false</xsl:with-param>
				</xsl:call-template>
				<fo:flow flow-name="xsl-region-body" role="SKIP">
					<xsl:apply-templates select="/mn:metanorma/mn:boilerplate/mn:copyright-statement"/>
				</fo:flow>
			</fo:page-sequence>
		</xsl:if>
	</xsl:template>

	<!-- Denser boilerplate type, as CIE prints its organisation page. -->
	<xsl:attribute-set name="copyright-statement-style">
		<?extend?>
		<xsl:attribute name="font-size">8pt</xsl:attribute>
		<xsl:attribute name="line-height">1.15</xsl:attribute>
	</xsl:attribute-set>

</xsl:stylesheet>

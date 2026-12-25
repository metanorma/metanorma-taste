<?xml version="1.0" encoding="UTF-8"?><xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:fo="http://www.w3.org/1999/XSL/Format" xmlns:mn="https://www.metanorma.org/ns/standoc" xmlns:mnx="https://www.metanorma.org/ns/xslt" xmlns:mathml="http://www.w3.org/1998/Math/MathML" xmlns:xalan="http://xml.apache.org/xalan" xmlns:fox="http://xmlgraphics.apache.org/fop/extensions" xmlns:pdf="http://xmlgraphics.apache.org/fop/extensions/pdf" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:java="http://xml.apache.org/xalan/java" xmlns:barcode="http://barcode4j.krysalis.org/ns" xmlns:redirect="http://xml.apache.org/xalan/redirect" exclude-result-prefixes="java" extension-element-prefixes="redirect" version="1.0">

	<!-- Page margins. The base values serve every doctype; the published
	     resolutions and circular letters print their own geometry, so the
	     variables are computed per document class:
	     - legacy assembly resolutions (A12 era): the body starts at the
	       19mm flow top on page 1 and at 30.5mm on continuation pages,
	       with 25mm side margins and the footer block reserved below;
	     - A1x assembly resolutions (A13): the bilingual page opens near
	       the sheet top (11.9mm) on 14.6mm side margins;
	     - circular letters: the letterhead rides page 1 at 19mm and the
	       body continues at 28.5mm, with the printed footer zone kept
	       free at the bottom. -->
	<xsl:variable name="iala_rescirc_legacy" select="$iala_is_rescirc and number(substring($iala_docdate, 1, 4)) &lt; 2016"/>
	<xsl:variable name="iala_rescirc_a1x" select="$iala_is_resolution and not(starts-with($iala_docidentifier, 'GA')) and not($iala_rescirc_legacy)"/>
	<xsl:variable name="marginTop">
		<xsl:choose>
			<xsl:when test="$iala_is_resolution and number($iala_year) &lt; 2016 and not(starts-with($iala_docidentifier, 'GA')) and not($iala_is_letter)">30.5</xsl:when>
			<xsl:when test="$iala_is_resolution and starts-with($iala_docidentifier, 'GA')">35</xsl:when>
			<xsl:when test="$iala_rescirc_legacy">30.5</xsl:when>
			<xsl:when test="$iala_rescirc_a1x">11.9</xsl:when>
			<xsl:when test="$iala_is_letter">28.5</xsl:when>
			<xsl:when test="$iala_is_information_paper">26</xsl:when>
			<xsl:when test="$iala_is_standard">27.5</xsl:when>
			<xsl:when test="$iala_is_annex">29.5</xsl:when>
			<xsl:otherwise>19</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<!-- the flow top of page 1: circular letters open with the letterhead
	     block riding a tall first-page header zone; the A1x bilingual
	     resolutions open the whole page near the sheet top -->
	<xsl:variable name="marginTopFirst">
		<xsl:choose>
			<xsl:when test="$iala_is_resolution and number($iala_year) &lt; 2016 and not(starts-with($iala_docidentifier, 'GA')) and not($iala_is_letter)">24.5</xsl:when>
			<xsl:when test="$iala_is_resolution and starts-with($iala_docidentifier, 'GA')">13.5</xsl:when>
			<xsl:when test="$iala_is_letter">52</xsl:when>
			<xsl:when test="$iala_is_information_paper">31</xsl:when>
			<xsl:when test="$iala_rescirc_a1x">11.9</xsl:when>
			<xsl:when test="$iala_is_annex">29.5</xsl:when>
			<xsl:otherwise>19</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="marginBottom">
		<xsl:choose>
			<xsl:when test="$iala_is_resolution and number($iala_year) &lt; 2016 and not(starts-with($iala_docidentifier, 'GA')) and not($iala_is_letter)">36</xsl:when>
			<xsl:when test="$iala_is_resolution and starts-with($iala_docidentifier, 'GA')">36</xsl:when>
			<xsl:when test="$iala_rescirc_legacy">34.4</xsl:when>
			<xsl:when test="$iala_rescirc_a1x">27.5</xsl:when>
			<xsl:when test="$iala_is_information_paper">21</xsl:when>
			<xsl:when test="$iala_is_letter">31.75</xsl:when>
			<xsl:when test="$iala_is_standard">30</xsl:when>
			<xsl:when test="$iala_is_manual">27.5</xsl:when>
			<xsl:when test="$iala_is_annex">25</xsl:when>
			<xsl:otherwise>26</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="marginLeftRight1">
		<xsl:choose>
			<xsl:when test="$iala_is_resolution and number($iala_year) &lt; 2016 and not(starts-with($iala_docidentifier, 'GA')) and not($iala_is_letter)">25</xsl:when>
			<xsl:when test="$iala_is_resolution and starts-with($iala_docidentifier, 'GA')">25</xsl:when>
			<xsl:when test="$iala_is_information_paper">20</xsl:when>
			<xsl:when test="$iala_rescirc_legacy">25</xsl:when>
			<xsl:when test="$iala_rescirc_a1x">14.6</xsl:when>
			<xsl:when test="$iala_is_annex">24.5</xsl:when>
			<xsl:otherwise>16</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="marginLeftRight2">
		<xsl:choose>
			<xsl:when test="$iala_is_resolution and number($iala_year) &lt; 2016 and not(starts-with($iala_docidentifier, 'GA')) and not($iala_is_letter)">35</xsl:when>
			<xsl:when test="$iala_is_resolution and starts-with($iala_docidentifier, 'GA')">25</xsl:when>
			<xsl:when test="$iala_rescirc_legacy">25</xsl:when>
			<xsl:when test="$iala_rescirc_a1x">14.6</xsl:when>
			<xsl:when test="$iala_is_information_paper">20</xsl:when>
			<xsl:when test="$iala_is_letter">9.5</xsl:when>
			<xsl:when test="$iala_is_annex">24.5</xsl:when>
			<xsl:otherwise>13.2</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<!-- CORPORATE COLOURS -->
	<xsl:variable name="color_corporate_blue">rgb(0, 85, 140)</xsl:variable>
	<xsl:variable name="color_corporate_light_blue">rgb(103, 135, 196)</xsl:variable>
	<xsl:variable name="color_corporate_yellow">rgb(254, 219, 0)</xsl:variable>
	<xsl:variable name="color_corporate_gradient_blue_start">rgb(0, 109, 158)</xsl:variable>
	<xsl:variable name="color_corporate_gradient_blue_end">rgb(0, 169, 207)</xsl:variable>

	<!-- PRIMARY COLOURS -->
	<xsl:variable name="color_primary_recommendation">rgb(0, 159, 223)</xsl:variable>
	<xsl:variable name="color_primary_recommendation_50">rgb(131, 208, 245)</xsl:variable>
	<xsl:variable name="color_primary_recommendation_20">rgb(212, 237, 252)</xsl:variable>
	<xsl:variable name="color_primary_model_course">rgb(0, 175, 170)</xsl:variable>
	<xsl:variable name="color_primary_model_course_50">rgb(148, 217, 213)</xsl:variable>
	<xsl:variable name="color_primary_model_course_20">rgb(213, 240, 237)</xsl:variable>
	<xsl:variable name="color_primary">rgb(0, 181, 208)</xsl:variable>
	<xsl:variable name="color_primary_50">rgb(171, 219, 233)</xsl:variable>
	<xsl:variable name="color_primary_20">rgb(216, 238, 245)</xsl:variable>
	<xsl:variable name="color_primary_guideline">rgb(64, 126, 201)</xsl:variable>
	<xsl:variable name="color_primary_guideline_50">rgb(178, 193, 237)</xsl:variable>
	<xsl:variable name="color_primary_guideline_20">rgb(218, 223, 246)</xsl:variable>
	<xsl:variable name="color_primary_resolution">rgb(54, 95, 145)</xsl:variable>
	<xsl:variable name="color_primary_report">rgb(54, 95, 145)</xsl:variable>
	
	<!-- SECONDARY COLOURS -->
	<xsl:variable name="color_secondary_purple">rgb(153, 80, 159)</xsl:variable>
	<xsl:variable name="color_secondary_purple_50">rgb(201, 169, 208)</xsl:variable>
	<xsl:variable name="color_secondary_purple_20">rgb(232, 221, 233)</xsl:variable>
	<xsl:variable name="color_secondary_green">rgb(82, 174, 50)</xsl:variable>
	<xsl:variable name="color_secondary_green_50">rgb(183, 214, 155)</xsl:variable>
	<xsl:variable name="color_secondary_green_20">rgb(226, 238, 217)</xsl:variable>
	<xsl:variable name="color_secondary_red">rgb(230, 56, 17)</xsl:variable>
	<xsl:variable name="color_secondary_red_50">rgb(246, 174, 135)</xsl:variable>
	<xsl:variable name="color_secondary_red_20">rgb(253, 224, 208)</xsl:variable>
	<xsl:variable name="color_secondary_gray">rgb(87, 87, 86)</xsl:variable>
	<xsl:variable name="color_secondary_gray_50">rgb(157, 157, 156)</xsl:variable>
	<xsl:variable name="color_secondary_gray_20">rgb(218, 218, 218)</xsl:variable>
	<xsl:variable name="color_secondary_gray_10">rgb(237, 237, 237)</xsl:variable>

	<xsl:variable name="color_toc_title">rgb(0, 159, 227)</xsl:variable>

	<xsl:variable name="color_1_footer">rgb(70, 120, 134)</xsl:variable>
	<xsl:variable name="color_2_footer">rgb(21, 96, 130)</xsl:variable>

	<!-- ============================================================ -->
	<!-- Document kind switches                                       -->
	<!-- ============================================================ -->
	<xsl:variable name="iala_doctype_alias" select="normalize-space(/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:doctype-alias)"/>
	<xsl:variable name="iala_is_annex" select="$iala_doctype_alias = 'annex'"/>
	<xsl:variable name="iala_is_report" select="$iala_doctype_alias = 'report'"/>
	<xsl:variable name="iala_is_manual" select="$iala_doctype_alias = 'manual'"/>
	<!-- The information-paper leaflet family (the 2008 "Definitions
			relating to ..." form): routed per document through the
			presentation-metadata doctype alias; the registered base doctype
			stays whatever the catalogue carries. -->
	<xsl:variable name="iala_is_information_paper" select="$iala_doctype_alias = 'information-paper'"/>

	<!-- ============================================================ -->
	<!-- RESOLUTIONS + CIRCULAR LETTERS (published-PDF parity)        -->
	<!-- Resolutions (doctype general-assembly) and circular letters  -->
	<!-- (doctype letter) carry no standard-style cover: the published -->
	<!-- PDFs open with a letterhead block that shares page 1 with the -->
	<!-- body, and carry no Contents page and no Foreword.             -->
	<!-- ============================================================ -->
	<!-- The language-tagged ext/doctype carries the full name: resolutions
	     are "General Assembly Resolution" (base doctype "standard"),
	     letters are "Circular Letter" / "Letter" (base doctype "letter") -->
	<xsl:variable name="iala_doctype_full_lc" select="translate(normalize-space(/mn:metanorma/mn:bibdata/mn:ext/mn:doctype[normalize-space(@language) != '']), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz')"/>
	<!-- The model course doctype: the base doctype is "standard" for them,
			so key the model-course form on the language-tagged full name. -->
	<xsl:variable name="iala_is_model_course" select="$iala_doctype_full_lc = 'model course'"/>
	<xsl:variable name="iala_is_letter" select="contains($iala_doctype_full_lc, 'letter')"/>
	<xsl:variable name="iala_is_resolution" select="not($iala_is_letter) and (contains($iala_doctype_full_lc, 'assembly') or contains($iala_doctype_full_lc, 'resolution'))"/>
	<xsl:variable name="iala_is_rescirc" select="$iala_is_letter or $iala_is_resolution"/>
	<!-- the first-page header region carries the printed letterhead logo on
	     circular letters; every other document keeps the running header -->
	<xsl:variable name="iala_first_header_region">
		<xsl:choose>
			<xsl:when test="$iala_is_letter">header-first</xsl:when>
			<xsl:when test="$iala_is_resolution and starts-with($iala_docidentifier, 'GA')">header-first</xsl:when>
			<xsl:otherwise>header</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<!-- Example: GA01.01 - GA resolutions print the docidentifier in the
	     slash form GA01/Res.01; A1x assembly resolutions (A12-01) print
	     "Resolution " + docidentifier verbatim -->
	<xsl:variable name="iala_docidentifier" select="normalize-space(/mn:metanorma/mn:bibdata/mn:docidentifier[@primary = 'true'])"/>
	<xsl:variable name="iala_docid_slash">
		<xsl:choose>
			<xsl:when test="contains($iala_docidentifier, '.') and starts-with($iala_docidentifier, 'GA')">
				<xsl:value-of select="concat(substring-before($iala_docidentifier, '.'), '/Res.', substring-after($iala_docidentifier, '.'))"/>
			</xsl:when>
			<xsl:otherwise><xsl:value-of select="$iala_docidentifier"/></xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<!-- the GA series ordinal: GA01.01 - "1st General Assembly" (the
	     ordinal comes from the series part, before the dot) -->
	<xsl:variable name="iala_ga_series" select="substring-before(concat($iala_docidentifier, '.'), '.')"/>
	<xsl:variable name="iala_ga_ordinal" select="number(substring-after($iala_ga_series, 'GA'))"/>
	<xsl:variable name="iala_ga_ordinal_suffix">
		<xsl:call-template name="number-to-ordinal">
			<xsl:with-param name="number" select="$iala_ga_ordinal"/>
		</xsl:call-template>
		<!-- <xsl:choose>
			<xsl:when test="$iala_ga_ordinal = 1">st</xsl:when>
			<xsl:when test="$iala_ga_ordinal = 2">nd</xsl:when>
			<xsl:when test="$iala_ga_ordinal = 3">rd</xsl:when>
			<xsl:otherwise>th</xsl:otherwise>
		</xsl:choose> -->
	</xsl:variable>
	<xsl:variable name="iala_adopted_date" select="normalize-space(/mn:metanorma/mn:bibdata/mn:date[@type = 'adopted']/mn:on)"/>
	<xsl:variable name="iala_docdate_">
		<xsl:variable name="date" select="normalize-space(/mn:metanorma/mn:bibdata/mn:date[@type = 'published']/mn:on)"/>
		<xsl:value-of select="$date"/>
		<xsl:if test="$date = ''">
			<xsl:value-of select="$iala_adopted_date"/>
		</xsl:if>
	</xsl:variable>
	<xsl:variable name="iala_docdate" select="normalize-space($iala_docdate_)"/>
	
	<xsl:variable name="iala_lang" select="normalize-space(/mn:metanorma/mn:bibdata/mn:language[@current = 'true'])"/>
	<xsl:variable name="iala_title_en" select="normalize-space(/mn:metanorma/mn:bibdata/mn:title[@type = 'main' and (@language = 'en' or normalize-space(@language) = '')])"/>

	<!-- The standards family (guidelines, model courses, recommendations,
			standards) carries the published clause numbering model and the
			base-size landscape tables; the reports, manuals and rescirc
			doctypes were tuned without them. -->
	<xsl:variable name="iala_std_numbering" select="not($iala_is_report) and not($iala_is_manual) and not($iala_is_rescirc)"/>
	<!-- the guide sub-family (guidelines, model courses) carries the
			published numbering model and the standards-family landscape
			rules; the standards and recommendations were verified without
			them (their published form is the stdrec brand-era layout) -->
	<xsl:variable name="iala_guide_family" select="not($iala_is_report) and not($iala_is_manual) and not($iala_is_rescirc) and not($iala_is_standard) and not($iala_is_recommendation) and not($iala_is_information_paper)"/>

	<!-- ============================================================ -->
	<!-- BRAND ERA HELPERS (published-PDF parity)                     -->
	<!-- The published IALA corpus spans three brand eras, driven by  -->
	<!-- the publication year on bibdata/date[@type='published']:     -->
	<!--   legacy (<= 2023): "IALA ..." banner, iala-aism address     -->
	<!--   transitional (2024-2025): same banner, iala.int address    -->
	<!--   current (>= 2026): plain doctype banner, iala.int          -->
	<!-- Recommendations keep the light-blue banner in every era; the -->
	<!-- base doctype is 'standard' for them, so decisions key on the -->
	<!-- language-tagged ext/doctype (Standard / Recommendation).     -->
	<!-- ============================================================ -->
	<xsl:variable name="iala_doctype_full" select="normalize-space(/mn:metanorma/mn:bibdata/mn:ext/mn:doctype[normalize-space(@language) != ''])"/>
	<xsl:variable name="iala_year" select="substring($iala_docdate, 1, 4)"/>
	<!-- NaN comparisons are false, so unknown years stay out of every era -->
	<xsl:variable name="iala_era_legacy" select="number($iala_year) &lt; 2024"/>
	<xsl:variable name="iala_era_transitional" select="number($iala_year) &gt;= 2024 and number($iala_year) &lt; 2026"/>
	<xsl:variable name="iala_era_old" select="number($iala_year) &lt; 2026"/>
	<xsl:variable name="iala_is_standard" select="$iala_doctype_full = 'Standard'"/>
	<xsl:variable name="iala_is_recommendation" select="$iala_doctype_full = 'Recommendation'"/>
	<!-- Published documents dated before 2026 carry the "IALA" association
			prefix on the doctype banner and in the running footer (the
			December 2025 guidelines print "IALA GUIDELINE", the model
			courses "IALA MODEL COURSE"); the 2026 editions print the bare
			doctype. Reports, manuals, leaflets and rescirc documents are
			not keyed on it. -->
	<xsl:variable name="iala_iala_prefix" select="$iala_era_old and ($iala_is_standard or $iala_is_recommendation or $iala_guide_family)"/>

	<!-- Recital qualifier printed under the doctype banner on recommendation
			covers ("(NORMATIVE)" / "(INFORMATIVE)" / "(Normative)", as printed
			per document), carried by the typed normativity clause; the running
			footer prints it sentence-cased. -->
	<xsl:variable name="iala_normativity" select="normalize-space((//mn:clause[@type = 'normativity'])[1]/mn:p[1])"/>
	<!-- The running footer title as printed, carried by the typed
			running-title clause (R1026 "Marine AtoN", R1027 lower-case
			"payload"); absent, the footer prints the main title. -->
	<xsl:variable name="iala_running_title" select="normalize-space((//mn:clause[@type = 'running-title'])[1]/mn:p[1])"/>

	<xsl:variable name="iala_lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
	<xsl:variable name="iala_upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>

	<!-- "(NORMATIVE)" as encoded on the cover prints "(Normative)" in the
			running footer: sentence-case the string inside the parentheses. -->
	<xsl:template name="iala_sentence_case">
		<xsl:param name="str"/>
		<xsl:variable name="paren" select="normalize-space(substring-after($str, '('))"/>
		<xsl:variable name="word" select="normalize-space(substring-before($paren, ')'))"/>
		<xsl:choose>
			<xsl:when test="$word != ''">
				<xsl:text>(</xsl:text>
				<xsl:value-of select="translate(substring($word, 1, 1), $iala_lower, $iala_upper)"/>
				<xsl:value-of select="translate(substring($word, 2), $iala_upper, $iala_lower)"/>
				<xsl:text>)</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$str"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:attribute-set name="root-style">
		<xsl:attribute name="font-family">Calibri, Cambria Math, <xsl:value-of select="$font_noto_sans"/></xsl:attribute>
		<xsl:attribute name="font-family-generic">Sans</xsl:attribute>
		<xsl:attribute name="font-size">11pt</xsl:attribute>
	</xsl:attribute-set>
	
	
	<!-- The taste declares Source Code Pro as its monospace face, but
	     the base pre/tt styles hardcode Courier New first and never
	     consult the monospace-font attribute; lead with the declared
	     face so the provisioned font is actually used. -->
	<xsl:attribute-set name="pre-style"><?extend?>
		<xsl:attribute name="font-family">Source Code Pro, Courier New, <xsl:value-of select="$font_noto_sans_mono"/></xsl:attribute>
	</xsl:attribute-set>

	<xsl:attribute-set name="tt-style"><?extend?>
		<xsl:attribute name="font-family">Source Code Pro, Courier New, <xsl:value-of select="$font_noto_sans_mono"/></xsl:attribute>
	</xsl:attribute-set>

		<xsl:variable name="variables_">
		<xsl:for-each select="//mn:metanorma">
			<xsl:variable name="num"><xsl:number level="any" count="mn:metanorma"/></xsl:variable>

			<xsl:variable name="current_document">
				<xsl:copy-of select="."/>
			</xsl:variable>
			
			<xsl:for-each select="xalan:nodeset($current_document)">
				<mnx:doc num="{$num}">
					<!-- Example: guideline -->
					<doctype><xsl:value-of select="/mn:metanorma/mn:bibdata/mn:ext/mn:doctype[normalize-space(@language) = '']"/></doctype>
					<doctype_full><xsl:value-of select="/mn:metanorma/mn:bibdata/mn:ext/mn:doctype[@language != '']"/></doctype_full>
					
					<!-- Example: G1199 -->
					<docidentifier><xsl:value-of select="/mn:metanorma/mn:bibdata/mn:docidentifier[@primary = 'true']"/></docidentifier>

					<!-- Example: VTS DIGITAL COMMUNICATIONS -->
					<!-- The main title only: the recommendation recital
						qualifier and the running footer title ride their own
						typed clauses and print in their own slots. -->
					<title>
						<xsl:for-each select="/mn:metanorma/mn:bibdata/mn:title[@type = 'main']">
							<item>
								<xsl:apply-templates />
							</item>
						</xsl:for-each>
					</title>

					<!-- Example: Edition 1.0 -->
					<edition>
						<xsl:call-template name="capitalize">
							<xsl:with-param name="str" select="/mn:metanorma/mn:bibdata/mn:edition[@language != '']"/>
						</xsl:call-template>
					</edition>
					
					<!-- Example: June 2026 -->
					<date>
						<xsl:call-template name="convertDate">
							<xsl:with-param name="date" select="/mn:metanorma/mn:bibdata/mn:date[@type = 'published']/mn:on"/>
						</xsl:call-template>
					</date>

					<!-- Example: urn:mrn:iala:pub:g1199:ed1.0 -->
					<!-- IALA bibdata carries the URN in uri[@type='urn']; the
						docidentifier[@type='urn'] slot is the fallback and lacks
						the 'urn:' scheme prefix -->
					<urn>
						<xsl:choose>
							<xsl:when test="normalize-space(/mn:metanorma/mn:bibdata/mn:uri[@type = 'urn']) != ''">
								<xsl:value-of select="normalize-space(/mn:metanorma/mn:bibdata/mn:uri[@type = 'urn'])"/>
							</xsl:when>
							<xsl:otherwise>urn:<xsl:value-of select="normalize-space(/mn:metanorma/mn:bibdata/mn:docidentifier[@type = 'urn'])"/></xsl:otherwise>
						</xsl:choose>
					</urn>

				</mnx:doc>
			</xsl:for-each>
		</xsl:for-each>
	</xsl:variable>

	<xsl:template name="layout-master-set">
		<fo:layout-master-set>
				
			<!-- Cover page -->
			<fo:simple-page-master master-name="cover-page" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<xsl:variable name="cover-page-header-extent">
					<xsl:choose>
						<xsl:when test="$iala_is_annex">60</xsl:when>
						<xsl:otherwise>48</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:variable name="cover-page-footer-extent">
					<xsl:choose>
						<xsl:when test="$iala_is_standard or $iala_is_model_course">40</xsl:when>
						<xsl:when test="$iala_is_information_paper">105</xsl:when>
						<xsl:when test="$iala_is_report">44</xsl:when>
						<xsl:when test="$iala_is_manual">25</xsl:when>
						<xsl:otherwise>31</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:variable name="cover-page-start-extent">
					<xsl:choose>
						<xsl:when test="$iala_is_annex or $iala_is_information_paper">25</xsl:when>
						<xsl:otherwise>6</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:variable name="cover-page-end-extent">
					<xsl:choose>
						<xsl:when test="$iala_is_annex or $iala_is_information_paper">25</xsl:when>
						<xsl:otherwise>6</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<fo:region-body margin-top="{$cover-page-header-extent}mm" margin-bottom="{$cover-page-footer-extent}mm" margin-left="{$cover-page-start-extent}mm" margin-right="{$cover-page-end-extent}mm"/>
				<fo:region-before region-name="cover-page-header" extent="48mm" />
				<fo:region-after region-name="cover-page-footer" extent="{$cover-page-footer-extent}mm"/>
				<fo:region-start extent="{$cover-page-start-extent}mm"/>
				<fo:region-end extent="{$cover-page-end-extent}mm"/>
			</fo:simple-page-master>
		
			<fo:simple-page-master master-name="page" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header" extent="{$marginTop}mm"/> 
				<fo:region-after region-name="footer" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			
			<fo:simple-page-master master-name="page-landscape" page-width="{$pageHeight}mm" page-height="{$pageWidth}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>

			<!-- first body page of the resolutions and circular letters: the
			     letterhead zone differs from the continuation pages (circular
			     letters ride the printed letterhead logo in a tall header
			     region, named header-first so the running header stays off
			     page 1) -->
			<fo:simple-page-master master-name="page-first" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$marginTopFirst}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="{$iala_first_header_region}" extent="{$marginTopFirst}mm"/>
				<fo:region-after region-name="footer" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>

			<!-- Preface pages -->
			<fo:page-sequence-master master-name="preface">
				<fo:repeatable-page-master-alternatives>
					<xsl:if test="$iala_is_rescirc">
						<fo:conditional-page-master-reference page-position="first" master-reference="page-first"/>
					</xsl:if>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="page"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="page"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			<fo:page-sequence-master master-name="preface-landscape">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="page-landscape"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="page-landscape"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			<!-- Document pages -->
			<fo:page-sequence-master master-name="document">
				<fo:repeatable-page-master-alternatives>
					<xsl:if test="$iala_is_rescirc">
						<fo:conditional-page-master-reference page-position="first" master-reference="page-first"/>
					</xsl:if>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="page"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="page"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			
			<fo:page-sequence-master master-name="document_ga_annex">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="even"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="odd"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			
			<fo:page-sequence-master master-name="document-portrait">
				<fo:repeatable-page-master-alternatives>
					<xsl:if test="$iala_is_rescirc">
						<fo:conditional-page-master-reference page-position="first" master-reference="page-first"/>
					</xsl:if>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="page"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="page"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			<fo:page-sequence-master master-name="document-landscape">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="page-landscape"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="page-landscape"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			
			<fo:page-sequence-master master-name="index">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="page"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="page"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
		</fo:layout-master-set>
	</xsl:template><!-- END layout-master-set -->

	<xsl:template name="cover-page">
		<xsl:param name="num"/>
		<!-- The information-paper leaflet cover: the published form is a
				plain title page - the doctype line, the subtitle, the title,
				the date, the IALA-AISM logo over the pre-2014 address block;
				no docidentifier, no URN and no banner block. -->
		<xsl:if test="$iala_is_information_paper">
		<fo:page-sequence master-reference="cover-page" force-page-count="no-force" initial-page-number="1">
			<!--<fo:static-content flow-name="cover-page-header" id="__internal_layout__coverpage_image_{$num}_{generate-id()}" role="SKIP">
				<fo:block text-align="center" margin-left="0.5mm" margin-top="3mm" font-size="0pt">
					<fo:instream-foreign-object content-width="47mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
						<xsl:copy-of select="$IALA-Logo-full"/>
					</fo:instream-foreign-object>
				</fo:block>
			</fo:static-content> -->
			<fo:static-content flow-name="cover-page-footer" role="SKIP">
				<fo:block-container font-size="11pt" text-align="center" role="SKIP" margin-top="3mm" margin-left="1.5mm">
					<xsl:call-template name="insertFooterText_var5"/>
				</fo:block-container>
			</fo:static-content>
			<fo:flow flow-name="xsl-region-body">
				<xsl:call-template name="insert_firstpage_id"><xsl:with-param name="num" select="$num"/></xsl:call-template>
				<fo:block text-align="center" font-size="25pt" font-weight="bold" margin-top="8mm" text-transform="uppercase" role="H1">
					<xsl:text>Information Paper</xsl:text>
				</fo:block>
				
				<xsl:variable name="subtitle" select="(/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:cover-subtitle[1] | /mn:metanorma/mn:bibdata/mn:title[@type = 'subtitle'][normalize-space(@language) = '' or @language = 'en'][1])[1]"/>
				<xsl:if test="normalize-space($subtitle) != ''">
					<fo:block-container margin-left="26mm" margin-right="26mm" text-align="center" margin-top="8mm">
						<fo:block-container margin-left="0mm" margin-right="0mm">
							<fo:block text-align="center" font-weight="bold" font-size="20pt">
								<xsl:text>(</xsl:text><xsl:value-of select="normalize-space($subtitle)"/><xsl:text>)</xsl:text>
							</fo:block>
						</fo:block-container>
					</fo:block-container>
				</xsl:if>
				
				<fo:block text-align="center" font-size="21pt" font-weight="bold" margin-top="32mm" line-height="1.3" role="H2">
					<xsl:apply-templates select="/mn:metanorma/mn:bibdata/mn:title[@type = 'main' and (@language = 'en' or normalize-space(@language) = '')][1]/node()"/>
				</fo:block>
				<fo:block text-align="center" font-size="21pt" font-weight="bold" margin-top="16mm">
					<xsl:call-template name="convertDate">
						<xsl:with-param name="date" select="/mn:metanorma/mn:bibdata/mn:date[@type = 'published']/mn:on"/>
					</xsl:call-template>
				</fo:block>
				
			</fo:flow>
		</fo:page-sequence>
		</xsl:if>

		<!-- resolutions and circular letters carry no cover page: the
		     letterhead rides the first document page (see the rescirc
		     header templates below) -->
		<xsl:if test="not($iala_is_rescirc) and not($iala_is_information_paper)">
		<fo:page-sequence master-reference="cover-page" force-page-count="no-force" initial-page-number="1" color="{$color_corporate_blue}">
			<!-- Logo -->
			<fo:static-content flow-name="cover-page-header" id="__internal_layout__coverpage_image_{$num}_{generate-id()}" role="SKIP">
				<fo:block text-align="center" margin-left="0.5mm" margin-top="3mm" font-size="0pt">
					<xsl:if test="$iala_is_annex">
						<xsl:attribute name="margin-left">-5mm</xsl:attribute>
						<xsl:attribute name="margin-top">11mm</xsl:attribute>
					</xsl:if>
					<fo:instream-foreign-object content-width="47mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
						<xsl:if test="$iala_is_annex">
							<xsl:attribute name="content-width">23.5mm</xsl:attribute>
						</xsl:if>
						<xsl:copy-of select="$IALA-Logo-full"/>
					</fo:instream-foreign-object>
				</fo:block>
			</fo:static-content>
			
			<xsl:if test="not($iala_is_annex)">
			<fo:static-content flow-name="cover-page-footer" role="SKIP">
				<fo:block-container border-top="1pt solid {$color_corporate_blue}" font-size="0pt" margin-left="2.5mm" margin-right="-3.5mm" role="SKIP">
					<xsl:if test="$iala_is_manual">
						<xsl:attribute name="border-top">none</xsl:attribute>
					</xsl:if>
				
					<fo:block role="SKIP"><fo:wrapper role="artifact">&#xa0;</fo:wrapper></fo:block>
				</fo:block-container>
				<xsl:choose>
					<!-- Legacy brand (<= 2023): Saint Germain address block and the
						bilingual organization name of the former association -->
					<xsl:when test="$iala_is_model_course or (($iala_is_standard or $iala_is_recommendation) and $iala_era_legacy)">
						<fo:block-container margin-left="17mm" margin-top="6mm" font-size="8pt" line-height="1.21" role="SKIP">
							<xsl:if test="$iala_is_model_course">
								<xsl:attribute name="margin-top">11mm</xsl:attribute>
							</xsl:if>
							<fo:block-container margin-left="0mm" role="SKIP">
								<xsl:call-template name="insertFooterText_var2"/>
							</fo:block-container>
						</fo:block-container>
					</xsl:when>
					
					<!-- Report -->
					<xsl:when test="$iala_is_report or $iala_is_manual">
						<fo:block-container margin-left="2mm" margin-top="4mm" font-size="8pt" line-height="1.21" role="SKIP">
							<xsl:if test="$iala_is_manual">
								<xsl:attribute name="margin-top">1mm</xsl:attribute>
							</xsl:if>
							<fo:block-container margin-left="0mm" role="SKIP">
								<xsl:call-template name="insertFooterText_var3"/>
							</fo:block-container>
						</fo:block-container>
					</xsl:when>
					
					<!-- Transitional brand (2024-2025): legacy address block with the
						new organization name and iala.int -->
					<xsl:when test="($iala_is_standard or $iala_is_recommendation) and $iala_era_transitional">
						<fo:block-container margin-left="17mm" margin-top="6mm" line-height="1.21" role="SKIP">
							<fo:block-container margin-left="0mm" role="SKIP" color="black">
								<xsl:call-template name="insertFooterText_var1">
									<xsl:with-param name="font-size">8</xsl:with-param>
									<xsl:with-param name="link_text-decoration">underline</xsl:with-param>
								</xsl:call-template>
							</fo:block-container>
						</fo:block-container>
					</xsl:when>
					<xsl:otherwise>
						<!-- <fo:block text-align="center" font-size="10pt" role="SKIP">
							<fo:block margin-top="9mm" font-weight="bold">
								<xsl:value-of select="/mn:metanorma/mn:bibdata/mn:contributor[mn:role/@type = 'publisher']/mn:organization/mn:name"/>
							</fo:block>
							<fo:block>
								<fo:basic-link external-destination="http://www.iala.int" fox:alt-text="www.iala.int">www.iala.int</fo:basic-link>
							</fo:block>
						</fo:block> -->
						
						<!-- insert PDF with the text in 'Avenir Next LT Pro' font:
							International Organization for Marine Aids to Navigation
							www.iala.int -->
						<fo:block margin-top="9mm" margin-left="-2mm" text-align="center" font-size="0pt" role="SKIP">
							<fo:external-graphic src="{translate(normalize-space($image-cover-page-bottom-text),' ', '')}" fox:placement="Block">
								<xsl:call-template name="addAltText">
									<xsl:with-param name="name">www.iala.int</xsl:with-param>
								</xsl:call-template>
							</fo:external-graphic>
						</fo:block>
					</xsl:otherwise>
				</xsl:choose>
			</fo:static-content>
			</xsl:if>
			
			<fo:flow flow-name="xsl-region-body">
				<xsl:call-template name="insert_firstpage_id"><xsl:with-param name="num" select="$num"/></xsl:call-template>
				
				<xsl:if test="$iala_is_annex">
					<fo:block font-size="26pt" role="SKIP">
						<fo:block margin-bottom="14pt">
							<xsl:call-template name="getVariable"><xsl:with-param name="variable">docidentifier</xsl:with-param></xsl:call-template>
						</fo:block>
						<fo:block margin-bottom="48pt">
							<xsl:value-of select="normalize-space(/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:service)"/>
							<xsl:if test="$iala_title_en != ''">:</xsl:if>
						</fo:block>
						<fo:block border-bottom="0.5pt solid rgb(172, 218, 240)">
							<xsl:value-of select="$iala_title_en"/>
						</fo:block>
					</fo:block>
				</xsl:if>
				
				<xsl:if test="not($iala_is_annex)">
				<!-- yellow arc -->
				<fo:block font-size="0pt" margin-bottom="-0.8mm">
					<fo:instream-foreign-object content-width="197mm" content-height="2.75mm" scaling="non-uniform" fox:alt-text="Image Arc" fox:placement="Block">
						<svg xmlns="http://www.w3.org/2000/svg" x="0px" y="0px" viewBox="0 0 80 40" style="enable-background:new 0 0 80 40;">
							<path d="M0,40C0,17.9,17.9,0,40,0s40,17.9,40,40" fill="{$color_corporate_yellow}"/>
						</svg>
					</fo:instream-foreign-object>
				</fo:block>
				
				<!-- Example: GUIDELINE -->
				<fo:block-container height="52mm" color="white" display-align="center">
					<xsl:if test="$iala_is_manual">
						<xsl:attribute name="height">45mm</xsl:attribute>
					</xsl:if>
					<xsl:variable name="doctype"><xsl:call-template name="getVariable"><xsl:with-param name="variable">doctype</xsl:with-param></xsl:call-template></xsl:variable>
					<xsl:attribute name="background-color">
						<xsl:choose>
							<!-- Recommendations carry base doctype 'standard', so the
								light-blue branch keys on the IALA doctype, not the base one -->
							<xsl:when test="$iala_is_recommendation"><xsl:value-of select="$color_primary_recommendation_50"/></xsl:when>
							<xsl:when test="$iala_is_model_course"><xsl:value-of select="$color_primary_model_course"/></xsl:when>
							<xsl:when test="$iala_is_standard or $doctype = 'standard'"><xsl:value-of select="$color_corporate_blue"/></xsl:when>
							<xsl:when test="$iala_is_report"><xsl:value-of select="$color_primary"/></xsl:when>
							
							<!-- default, for doctype 'guideline' -->
							<xsl:otherwise><xsl:value-of select="$color_corporate_light_blue"/></xsl:otherwise>
						</xsl:choose>
					</xsl:attribute>


					<fo:block font-size="25pt" font-weight="bold" margin-left="17mm" margin-right="17mm" margin-top="4pt" text-transform="uppercase" line-height="1">
						<xsl:if test="$iala_is_manual">
							<xsl:attribute name="margin-left">15mm</xsl:attribute>
							<xsl:attribute name="margin-right">15mm</xsl:attribute>
							<xsl:attribute name="text-align">center</xsl:attribute>
							<xsl:attribute name="font-weight">normal</xsl:attribute>
							<xsl:attribute name="text-transform">none</xsl:attribute>
							<xsl:call-template name="recursiveSmallCaps">
								<xsl:with-param name="text" select="$iala_title_en"/>
								<xsl:with-param name="ratio">0.8</xsl:with-param>
							</xsl:call-template>
						</xsl:if>
					
						<!-- Publications dated before 2026 read "IALA STANDARD" /
							"IALA GUIDELINE" / "IALA MODEL COURSE" on the banner -->
						<xsl:if test="$iala_iala_prefix">
							<xsl:text>IALA </xsl:text>
						</xsl:if>
						<xsl:if test="not($iala_is_report or $iala_is_manual)">
							<xsl:call-template name="getVariable"><xsl:with-param name="variable">doctype_full</xsl:with-param></xsl:call-template>
						</xsl:if>
						<xsl:if test="$iala_is_report">
							<xsl:value-of select="$iala_title_en"/>
						</xsl:if>
						
						<xsl:if test="$iala_is_manual">
							<xsl:value-of select="$linebreak"/>
							<fo:inline font-size="14pt" font-weight="bold">
								<xsl:call-template name="getVariable"><xsl:with-param name="variable">date</xsl:with-param></xsl:call-template>
							</fo:inline>
						</xsl:if>
						
						<!-- Published recommendations print the recital qualifier as the
							second banner line, in the case the document prints -->
						<xsl:if test="$iala_is_recommendation and $iala_normativity != ''">
							<xsl:value-of select="$linebreak"/>
							<fo:inline text-transform="none"><xsl:value-of select="$iala_normativity"/></fo:inline>
						</xsl:if>
					</fo:block>
				</fo:block-container>
				
				<fo:block-container height="10mm" role="SKIP">
					<xsl:if test="$iala_is_manual">
						<xsl:attribute name="height">3mm</xsl:attribute>
					</xsl:if>
					<fo:block role="SKIP" font-size="1pt"><fo:wrapper role="artifact">&#xa0;</fo:wrapper></fo:block>
				</fo:block-container>
				</xsl:if>
				
				<xsl:if test="$iala_is_manual">
					<fo:block font-size="0pt">
						<xsl:variable name="image">
							<xsl:for-each select="/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:coverpage-image/mn:image[1]">
								<xsl:copy>
									<xsl:copy-of select="@*"/>
									<xsl:attribute name="width">198mm</xsl:attribute>
									<xsl:copy-of select="node()"/>
								</xsl:copy>
							</xsl:for-each>
						</xsl:variable>
						<!-- <xsl:apply-templates select="xalan:nodeset($image)/node()"/> -->
						<xsl:for-each select="/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:coverpage-image/mn:image[1]">
							<xsl:call-template name="insertPageImage">
								<xsl:with-param name="bitmap_width">198</xsl:with-param>
							</xsl:call-template>
						</xsl:for-each>
					</fo:block>
					
					<fo:block-container absolute-position="fixed" left="16mm" top="125mm" height="144mm" width="180mm" color="white" role="SKIP" display-align="center">
						<fo:block role="SKIP" font-size="12pt">
							<xsl:apply-templates select="/mn:metanorma/mn:preface/mn:clause[mn:fmt-title[normalize-space() = 'Abstract']]/node()[not(self::mn:fmt-title)]"/>
						</fo:block>
					</fo:block-container>
					
				</xsl:if>
				
				<xsl:if test="not($iala_is_manual)">
					<fo:block-container margin-left="17mm" margin-right="55mm">
						<xsl:if test="$iala_is_recommendation">
							<xsl:attribute name="margin-right">17mm</xsl:attribute>
						</xsl:if>
						<xsl:if test="$iala_is_model_course">
							<xsl:attribute name="margin-right">10mm</xsl:attribute>
						</xsl:if>
						<xsl:if test="$iala_is_report or $iala_is_annex">
							<xsl:attribute name="margin-left">0mm</xsl:attribute>
							<xsl:attribute name="margin-right">0mm</xsl:attribute>
						</xsl:if>
						<fo:block-container margin-left="0mm" margin-right="0mm">
							<fo:table table-layout="fixed" width="100%" role="SKIP">
								<fo:table-body role="SKIP">
									<fo:table-row role="SKIP" height="100mm">
										<xsl:if test="$iala_is_annex">
											<xsl:attribute name="height">93mm</xsl:attribute>
										</xsl:if>
										<fo:table-cell role="SKIP" font-size="25pt" text-transform="uppercase" line-height="1.07">
											<fo:block role="SKIP">
												<xsl:if test="not($iala_is_report or $iala_is_annex)">
													<fo:block>
														<xsl:if test="$iala_is_standard or $iala_is_model_course">
															<xsl:attribute name="margin-bottom">3mm</xsl:attribute>
														</xsl:if>
														<!-- Example: G1199 -->
														<xsl:call-template name="getVariable"><xsl:with-param name="variable">docidentifier</xsl:with-param></xsl:call-template>
													</fo:block>
													<!-- Example: VTS DIGITAL COMMUNICATIONS -->
													<xsl:call-template name="insert_title"/>
												</xsl:if>
												
												<xsl:if test="$iala_is_model_course">
													<xsl:variable name="subtitle" select="normalize-space((/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:cover-subtitle[1] | /mn:metanorma/mn:bibdata/mn:title[@type = 'subtitle'][normalize-space(@language) = '' or @language = 'en'][1])[1])"/>
													<xsl:if test="$subtitle != ''">
														<fo:block margin-top="3mm">
															<xsl:value-of select="$subtitle"/>
														</fo:block>
													</xsl:if>
												</xsl:if>
												
												<xsl:if test="$iala_is_report">
													<fo:block text-align="center">
														<xsl:apply-templates select="/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:coverpage-image/mn:image"/>
														<fo:block font-size="28pt" font-weight="bold" margin-top="12mm" margin-bottom="1mm">
															<xsl:apply-templates select="/mn:metanorma/mn:preface/mn:clause[@type = 'report-title']/mn:fmt-title/node()"/>
														</fo:block>
														<fo:block font-family="Times New Roman" font-size="22pt" font-weight="bold" line-height="1.43" text-transform="none">
															<xsl:apply-templates select="/mn:metanorma/mn:preface/mn:clause[@type = 'report-title']/mn:p/node()"/>
														</fo:block>
													</fo:block>
												</xsl:if>
											</fo:block>
										</fo:table-cell>
									</fo:table-row>
									<fo:table-row role="SKIP" height="41mm" display-align="after">
										<fo:table-cell role="SKIP" font-weight="bold" padding-left="1mm">
											<xsl:if test="not($iala_is_report)">
												<fo:block font-size="25pt" line-height="1.08">
													<!-- Example: Edition 1.0 -->
													<xsl:call-template name="getVariable"><xsl:with-param name="variable">edition</xsl:with-param></xsl:call-template>
												</fo:block>
												<fo:block font-size="14pt">
													<xsl:if test="$iala_is_annex">
														<xsl:attribute name="margin-top">6pt</xsl:attribute>
													</xsl:if>
													<xsl:call-template name="getVariable"><xsl:with-param name="variable">date</xsl:with-param></xsl:call-template>
												</fo:block>
												<fo:block font-size="14pt" margin-top="12pt" text-transform="lowercase">
													<xsl:if test="$iala_is_annex">
														<xsl:attribute name="margin-top">16pt</xsl:attribute>
														<xsl:attribute name="font-size">11pt</xsl:attribute>
													</xsl:if>
													<xsl:if test="$iala_is_standard">
														<xsl:attribute name="margin-bottom">10mm</xsl:attribute>
													</xsl:if>
													<xsl:call-template name="getVariable"><xsl:with-param name="variable">urn</xsl:with-param></xsl:call-template>
												</fo:block>
											</xsl:if>
											
											<xsl:if test="$iala_is_report">
												<fo:table table-layout="fixed" width="100%" role="SKIP" font-size="11pt" line-height="1.2">
													<fo:table-body role="SKIP">
														<fo:table-row role="SKIP">
															<fo:table-cell role="SKIP">
																<fo:block>
																	<xsl:for-each select="/mn:metanorma/mn:bibdata/mn:contributor[mn:role/@type = 'author']">
																		<fo:block margin-left="1mm"><xsl:value-of select="normalize-space(mn:person//mn:completename)"/></fo:block>
																		<fo:block margin-left="1mm" font-weight="normal"><xsl:value-of select="normalize-space(mn:role)"/></fo:block>
																	</xsl:for-each>
																</fo:block>
															</fo:table-cell>
															<fo:table-cell role="SKIP" text-align="right" display-align="before">
																<fo:block margin-right="10mm">
																	<xsl:call-template name="rescirc_date"/>
																</fo:block>
															</fo:table-cell>
														</fo:table-row>
													</fo:table-body>
												</fo:table>
											</xsl:if>
										</fo:table-cell>
									</fo:table-row>
								</fo:table-body>
							</fo:table>
						</fo:block-container>
					</fo:block-container>
				</xsl:if>
			</fo:flow>
		</fo:page-sequence>
		</xsl:if>

		<xsl:if test="$iala_is_report">
			<!-- Published IALA reports carry a blank verso after the cover;
					the page still carries the running header and footer. -->
			<fo:page-sequence master-reference="page" force-page-count="no-force">
				<xsl:call-template name="insertHeaderFooter"/>
				<fo:flow flow-name="xsl-region-body">
					<fo:block-container height="100%" display-align="center">
						<fo:block text-align="center">
							<fo:external-graphic src="{translate(normalize-space($Image-Blank-Page-Watermark),' ', '')}" content-width="102mm" fox:placement="Block" fox:alt-text="Blank page watermark"/>
						</fo:block>
					</fo:block-container>
				</fo:flow>
			</fo:page-sequence>
		</xsl:if>
	</xsl:template> <!-- END cover-page -->

	<xsl:template name="inner-cover-page">
		<!-- ============ THE GENERAL ASSEMBLY approval page ============ -->
		<!-- Legacy-era standards open with the General Assembly recitals,
			printed between the cover and the contents. When the source
			encodes the page as a real recitals clause it prints verbatim;
			the fallback renders the house boilerplate with only the APPROVES
			line document specific (docnumber + title from bibdata). The page
			carries no header or footer in the published PDF. -->
		<xsl:if test="$iala_is_standard and $iala_era_old">
			<fo:page-sequence master-reference="page" format="1" force-page-count="no-force">
				<fo:flow flow-name="xsl-region-body">
					<fo:block-container margin-left="7mm" margin-right="9.5mm">
						<fo:block-container margin-left="0mm" margin-right="0mm">
							<xsl:choose>
								<xsl:when test="/mn:metanorma/mn:preface/mn:clause[@type = 'recitals'] | /mn:metanorma/mn:sections/mn:clause[@type = 'recitals']">
									<xsl:apply-templates select="(/mn:metanorma/mn:preface/mn:clause[@type = 'recitals'] | /mn:metanorma/mn:sections/mn:clause[@type = 'recitals'])[1]/node()"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="clause_general_assembly_default">
										<mn:clause type="recitals">
											<mn:fmt-title depth="1" id="_clause_general_assembly_default_title">The General Assembly</mn:fmt-title>
											<mn:p><mn:strong>BEARING IN MIND</mn:strong> the provisions of the United Nations Convention on the Law of the Sea (UNCLOS) and the International Convention for the Safety of Life at Sea (SOLAS),</mn:p>
											<mn:p><mn:strong>RECOGNIZING</mn:strong> that the aim of IALA is to foster the safe, economic and efficient movement of vessels, through improvement and harmonization of Marine Aids to Navigation world-wide,</mn:p>
											<mn:p><mn:strong>RECALLING</mn:strong> article 7 of the IALA Constitution regarding the authority, duties and functions of the General Assembly,</mn:p>
											<mn:p><mn:strong>RECALLING ALSO</mn:strong> that a goal of the work of IALA is that Marine Aids to Navigation are developed and harmonized through international cooperation and the provision of standards as described in the Strategic Vision,</mn:p>
											<mn:p><mn:strong>HAVING CONSIDERED</mn:strong> the advice of the Council provided to General Assembly at its 13th Session,</mn:p>
											<mn:p><mn:strong>APPROVES</mn:strong> the IALA Standard <xsl:value-of select="normalize-space(/mn:metanorma/mn:bibdata/mn:docnumber)"/>&#160;<xsl:apply-templates select="/mn:metanorma/mn:bibdata/mn:title[@type = 'main']/node()"/>, and</mn:p>
											<mn:p><mn:strong>INVITES</mn:strong> members and Marine Aids to Navigation authorities world-wide to undertake to implement the provisions of the Standard.</mn:p>
										</mn:clause>
									</xsl:variable>
									<xsl:apply-templates select="xalan:nodeset($clause_general_assembly_default)/mn:clause/node()"/>
								</xsl:otherwise>
							</xsl:choose>
						</fo:block-container>
					</fo:block-container>
				</fo:flow>
			</fo:page-sequence>
		</xsl:if>

		<!-- ============ DOCUMENT REVISION page ============ -->
		<!-- Recommendations open with the DOCUMENT REVISION page (no contents
			page in the published PDF; the contents clause is dropped for them
			in update_xml_step1 below). When the source carries a real revision
			clause it renders from the sections flow (first clause, first page
			after the cover) through the revision-clause template below; this
			synthetic placeholder only fills the slot when no rows are
			encoded. -->
		<xsl:if test="$iala_is_recommendation and not(/mn:metanorma/mn:sections/mn:clause[@type = 'revision'] | /mn:metanorma/mn:preface/mn:clause[@type = 'revision'])">
			<fo:page-sequence master-reference="page" format="1" force-page-count="no-force">
				<xsl:call-template name="insertHeaderFooter"/>
				<fo:flow flow-name="xsl-region-body">
					<fo:block xsl:use-attribute-sets="toc-title-style" margin-top="13mm" margin-bottom="4.5mm">
						<xsl:call-template name="refine_toc-title-style"/>
						<xsl:call-template name="insertTitleWithLine">
							<xsl:with-param name="text">DOCUMENT REVISION</xsl:with-param>
						</xsl:call-template>
					</fo:block>
					<fo:block font-size="10pt" margin-bottom="5mm">
						<xsl:text>Revisions to this document are to be noted in the table prior to the issue of a revised document.</xsl:text>
						<xsl:if test="not($iala_era_old)">
							<xsl:text> The latest edition of the Recommendation is the only version in force unless the Recommendation is explicitly revoked by the Council.</xsl:text>
						</xsl:if>
					</fo:block>
					<fo:table table-layout="fixed" width="100%">
						<fo:table-column column-width="18%"/>
						<fo:table-column column-width="58%"/>
						<fo:table-column column-width="24%"/>
						<fo:table-header>
							<fo:table-row>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" padding-top="1.5mm" padding-bottom="1.5mm" display-align="center">
									<fo:block font-size="10pt" font-weight="bold" color="{$color_corporate_blue}">Date</fo:block>
								</fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" padding-top="1.5mm" padding-bottom="1.5mm" display-align="center">
									<fo:block font-size="10pt" font-weight="bold" color="{$color_corporate_blue}">
										<xsl:choose>
											<xsl:when test="$iala_era_old">Details</xsl:when>
											<xsl:otherwise>Revision details</xsl:otherwise>
										</xsl:choose>
									</fo:block>
								</fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" padding-top="1.5mm" padding-bottom="1.5mm" display-align="center">
									<fo:block font-size="10pt" font-weight="bold" color="{$color_corporate_blue}">Approval</fo:block>
								</fo:table-cell>
							</fo:table-row>
						</fo:table-header>
						<fo:table-body>
							<!-- six empty rows at the house revision-table height -->
							<fo:table-row min-height="12mm">
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
							</fo:table-row>
							<fo:table-row min-height="12mm">
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
							</fo:table-row>
							<fo:table-row min-height="12mm">
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
							</fo:table-row>
							<fo:table-row min-height="12mm">
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
							</fo:table-row>
							<fo:table-row min-height="12mm">
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
							</fo:table-row>
							<fo:table-row min-height="12mm">
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
								<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
							</fo:table-row>
						</fo:table-body>
					</fo:table>
				</fo:flow>
			</fo:page-sequence>
		</xsl:if>
	</xsl:template>

	<!-- (the list-item refinement lives with the rescirc list geometry
			below; it merges the published recital gap of the recommendations) -->

	<xsl:attribute-set name="page-sequence-preface"><?extend?>
		<xsl:attribute name="format">1</xsl:attribute>
		<xsl:attribute name="force-page-count">no-force</xsl:attribute>
	</xsl:attribute-set>

	<!-- Abstract renders on Manual cover page -->
	<xsl:template match="mn:clause[mn:fmt-title[normalize-space() = 'Abstract']][$iala_is_manual]" priority="3"/>
	<xsl:template match="mn:clause[mn:fmt-title[normalize-space() = 'Abstract']][$iala_is_manual]" mode="contents"/>

	<!-- ANNEX CONTENTS page (R1024): the published recommendation prints a
			contents page for its annex ahead of the annex itself. The source
			encodes the page as a typed clause; the entry list renders from the
			annex headings with dot leaders and live page references, in the
			case the printed entries carry (top-level clause titles upper
			case, sub-clause titles as typed). -->
	<xsl:template match="mn:clause[@type = 'annex-contents']" mode="contents"/>
	<xsl:template match="mn:clause[@type = 'annex-contents']" priority="3">
		<fo:block role="Sect" break-before="page">
			<xsl:apply-templates select="mn:fmt-title"/>
			<fo:block font-size="11pt" line-height="1.6" margin-top="3mm">
				<xsl:apply-templates select="//mn:annex" mode="iala_annex_contents"/>
			</fo:block>
		</fo:block>
	</xsl:template>
	<xsl:template match="mn:clause[@type = 'annex-contents']/mn:fmt-title" priority="3">
		<!-- the printed annex contents title is 20pt, one step below the
			section-title style -->
		<fo:block xsl:use-attribute-sets="toc-title-style" font-size="20pt"><!-- margin-top="13mm" margin-bottom="8mm" -->
			<xsl:call-template name="refine_toc-title-style"/>
			<xsl:call-template name="insertTitleWithLine"/>
		</fo:block>
	</xsl:template>
	<xsl:template match="mn:annex" mode="iala_annex_contents">
		<fo:block-container margin-right="11mm" role="SKIP">
			<fo:block-container margin-right="0mm" role="SKIP">
				<fo:block role="TOC" color="{$color_corporate_blue}">
					<xsl:apply-templates select="mn:clause" mode="iala_annex_contents"/>
				</fo:block>
			</fo:block-container>
		</fo:block-container>
	</xsl:template>
	<!-- Annex clause entry: the caption label as rewritten for print
			("1." / "2.1.") plus the clause title; depth-2 titles upper case,
			sub-clause titles as typed. -->
	<xsl:template match="mn:annex//mn:clause" mode="iala_annex_contents"><!-- | mn:annex/mn:clause/mn:clause-->
		<xsl:variable name="level">
			<xsl:call-template name="getLevel"/>
		</xsl:variable>
		<xsl:if test="mn:fmt-title[@depth &lt;= 3]">
			<fo:block role="TOCI">
				<fo:list-block provisional-distance-between-starts="10mm" role="SKIP" line-height="1.2" margin-top="4pt">
					<xsl:if test="mn:fmt-title[@depth = 2]">
						<xsl:attribute name="text-transform">uppercase</xsl:attribute>
						<xsl:attribute name="font-weight">bold</xsl:attribute>
					</xsl:if>
					<xsl:if test="mn:fmt-title[@depth = 3]">
						<xsl:attribute name="font-size">11pt</xsl:attribute>
						<xsl:attribute name="provisional-distance-between-starts">12.5mm</xsl:attribute>
					</xsl:if>
					<fo:list-item role="SKIP">
						<fo:list-item-label end-indent="label-end()">
							<fo:block role="SKIP">
								<xsl:apply-templates select="mn:fmt-title/mn:span[@class = 'fmt-caption-label']/node()"/>
							</fo:block>
						</fo:list-item-label>
						<fo:list-item-body role="SKIP" start-indent="body-start()">
							<fo:block role="Reference" text-align-last="justify" margin-left="0mm" text-indent="0mm">
								<xsl:variable name="alt_text" select="normalize-space(mn:fmt-title/node()[not(self::mn:span[@class = 'fmt-caption-label'] or self::mn:span[@class = 'fmt-caption-delim'] or self::mn:tab)])"/>
								<fo:basic-link fox:alt-text="{$alt_text}" internal-destination="{@id}">
									<xsl:apply-templates select="mn:fmt-title/node()[not(self::mn:span[@class = 'fmt-caption-label'] or self::mn:span[@class = 'fmt-caption-delim'] or self::mn:tab)]"/>
									<fo:inline role="SKIP" keep-together.within-line="always">
										<fo:leader leader-pattern="dots"/>
										<fo:page-number-citation role="SKIP" ref-id="{@id}"/>
									</fo:inline>
								</fo:basic-link>
							</fo:block>
						</fo:list-item-body>
					</fo:list-item>
				</fo:list-block>
			</fo:block>
		</xsl:if>
		<xsl:apply-templates select="mn:clause" mode="iala_annex_contents"/>
	</xsl:template>
	<!-- deeper annex nesting prints no contents entries -->
	<!-- <xsl:template match="mn:annex/mn:clause/mn:clause/mn:clause" mode="iala_annex_contents"/> -->
	
	
	<!-- render 'Annex' in black, normal for General Assembly -->
	<xsl:template match="mn:annex/mn:fmt-title/text()[$iala_is_resolution and starts-with($iala_docidentifier, 'GA')]" priority="3">
		<fo:inline font-weight="normal" text-transform="none" color="black">
			<xsl:value-of select="."/>
		</fo:inline>
		<xsl:value-of select="$linebreak"/>
	</xsl:template>
	
	<xsl:attribute-set name="page-sequence-main"><?extend?>
		<xsl:attribute name="force-page-count">no-force</xsl:attribute>
	</xsl:attribute-set>

	<xsl:template name="refine_page-sequence-main"><?extend?>
		<xsl:attribute name="initial-page-number">auto</xsl:attribute>
		<!-- Published standards end on an even page number: a short document
			history page is followed by a blank filler page carrying the
			running footer (see the trailing page of S1050/S1060) -->
		<xsl:if test="$iala_is_standard">
			<xsl:attribute name="force-page-count">end-on-even</xsl:attribute>
		</xsl:if>
		<xsl:if test="$iala_is_resolution and starts-with($iala_docidentifier, 'GA') and mn:annex">
			<xsl:attribute name="master-reference">document_ga_annex</xsl:attribute>
			<xsl:attribute name="initial-page-number">1</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<!-- DOCUMENT REVISION -->
	<xsl:template match="mn:clause[@type = 'revision']" mode="contents"/>
	<xsl:template match="mn:clause[@type = 'revision']" priority="3">
		<fo:block role="Sect" break-after="page">
			<xsl:choose>
				<xsl:when test="$iala_is_recommendation">
					<!-- Published recommendations print the revision page with
						the house table: the first encoded row sits under the
						header, the remaining rows pad to the house height. -->
					<xsl:apply-templates select="mn:fmt-title"/>
					<fo:block font-size="11pt" line-height="1.4" margin-bottom="5mm">
						<xsl:apply-templates select="mn:p[1]" mode="iala_revision_intro"/>
					</fo:block>
					<xsl:call-template name="iala_recommendation_revision_table"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates/>
				</xsl:otherwise>
			</xsl:choose>
		</fo:block>
	</xsl:template>
	<xsl:template match="mn:clause[@type = 'revision']/mn:p" mode="iala_revision_intro">
		<xsl:value-of select="."/>
	</xsl:template>

	<!-- The house revision table (18% / 58% / 24% columns, ruled cells,
			blue bold header): the source clause supplies the header labels
			and the first data row, exactly as printed; empty rows pad the
			table to the house height. -->
	<xsl:template name="iala_recommendation_revision_table">
		<fo:table table-layout="fixed" width="100%">
			<fo:table-column column-width="18%"/>
			<fo:table-column column-width="58%"/>
			<fo:table-column column-width="24%"/>
			<fo:table-header>
				<fo:table-row>
					<xsl:for-each select="mn:table/mn:thead/mn:tr[1]/*">
						<fo:table-cell border="0.5pt solid black" padding-left="2mm" padding-top="1.5mm" padding-bottom="1.5mm" display-align="center">
							<fo:block font-size="10pt" font-weight="bold" color="{$color_corporate_blue}"><xsl:value-of select="normalize-space(.)"/></fo:block>
						</fo:table-cell>
					</xsl:for-each>
				</fo:table-row>
			</fo:table-header>
			<fo:table-body>
				<fo:table-row min-height="12mm">
					<xsl:for-each select="mn:table/mn:tbody/mn:tr[1]/*">
						<fo:table-cell border="0.5pt solid black" padding-left="2mm" padding-top="1.5mm" display-align="center">
							<fo:block font-size="10pt"><xsl:value-of select="normalize-space(.)"/></fo:block>
						</fo:table-cell>
					</xsl:for-each>
				</fo:table-row>
				<fo:table-row min-height="12mm">
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
				</fo:table-row>
				<fo:table-row min-height="12mm">
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
				</fo:table-row>
				<fo:table-row min-height="12mm">
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
				</fo:table-row>
				<fo:table-row min-height="12mm">
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
				</fo:table-row>
				<fo:table-row min-height="12mm">
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border="0.5pt solid black" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
				</fo:table-row>
			</fo:table-body>
		</fo:table>
	</xsl:template>
	<xsl:template match="mn:clause[@type = 'revision']/mn:fmt-title" priority="3">
		<fo:block xsl:use-attribute-sets="toc-title-style"  margin-top="13mm" margin-bottom="5mm">
			<xsl:call-template name="refine_toc-title-style"/>
			<xsl:call-template name="insertTitleWithLine"/>
		</fo:block>
	</xsl:template>
	
	<xsl:template name="insertTitleWithLine">
		<xsl:param name="text"/>
		<fo:block-container width="100%" border-bottom="1.25pt solid {$color_corporate_blue}" role="SKIP">
			<fo:block margin-bottom="2.5mm" role="SKIP">
				<xsl:value-of select="$text"/>
				<xsl:if test="normalize-space($text) = ''">
					<xsl:apply-templates />
				</xsl:if>
			</fo:block>
		</fo:block-container>
	</xsl:template>
	
	<!-- The normativity qualifier and the running footer title print from
			their typed clauses on the cover and in the footer; the clauses
			themselves are suppressed from every flow and the contents. The
			update-stage rewrite leaves a whitespace-only paragraph so the
			preface page_sequence they sit in tests empty and is skipped
			outright - suppressing at render time alone would leave an empty
			fo:flow, which FOP rejects. -->
	<xsl:template match="mn:clause[@type = 'normativity'] | mn:clause[@type = 'running-title']" mode="update_xml_step1" priority="4">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<mn:p> </mn:p>
		</xsl:copy>
	</xsl:template>
	<xsl:template match="mn:clause[@type = 'normativity'] | mn:clause[@type = 'running-title']" mode="contents"/>
	<xsl:template match="mn:clause[@type = 'normativity'] | mn:clause[@type = 'running-title']" priority="3"/>

	<!-- THE GENERAL ASSEMBLY recitals page (legacy-era standards): when the
			source encodes it as a real recitals clause, the clause is printed
			on the furniture-less page after the cover (see inner-cover-page)
			and suppressed from every other flow, the contents included. -->
	<xsl:template match="mn:clause[@type = 'recitals']" mode="contents"/>
	<xsl:template match="mn:clause[@type = 'recitals']" priority="3"/>
	<!-- <xsl:template match="mn:clause[@type = 'recitals']/mn:fmt-title" mode="iala_recitals_title">
		<xsl:value-of select="."/>
	</xsl:template> -->

	<xsl:attribute-set name="toc-title-style"><?extend?>
		<xsl:attribute name="font-size">28pt</xsl:attribute>
		<xsl:attribute name="color"><xsl:value-of select="$color_toc_title"/></xsl:attribute>
		<xsl:attribute name="margin-bottom">0</xsl:attribute>
		<xsl:attribute name="text-transform">uppercase</xsl:attribute>
	</xsl:attribute-set>

	<xsl:attribute-set name="toc-style"><?extend?>
		<xsl:attribute name="color"><xsl:value-of select="$color_corporate_blue"/></xsl:attribute>
		<xsl:attribute name="margin-top">6mm</xsl:attribute>
		<!-- 
		<xsl:attribute name="border-right">1pt solid black</xsl:attribute> -->
	</xsl:attribute-set>

	<xsl:template name="refine_toc-style"><?extend?>
		<xsl:if test="$iala_is_information_paper">
			<xsl:attribute name="color">black</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<!-- the published leaflet contents join entry and page number with
			space, not dots -->
	<xsl:template name="refine_toc-leader-style"><?extend?>
		<xsl:if test="$iala_is_information_paper">
			<xsl:attribute name="leader-pattern">space</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<xsl:template name="refine_toc-item-block-style">
		<xsl:attribute name="text-transform">
			<xsl:choose>
				<!-- the guide-family ToCs print entries in caps; the manual and
					report ToCs keep the authored title case; the leaflet prints
					its deeper levels in source case -->
				<xsl:when test="$iala_is_information_paper and @level &gt; 1">none</xsl:when>
				<xsl:when test="$iala_is_model_course and @level &gt; 2">none</xsl:when>
				<xsl:when test="$iala_is_report or $iala_is_manual">none</xsl:when>
				<xsl:when test="@level &lt;= 2">uppercase</xsl:when>
				<xsl:otherwise>none</xsl:otherwise>
			</xsl:choose>
		</xsl:attribute>
		<xsl:attribute name="line-height">
			<xsl:choose>
				<!-- the published model-course contents run at generous
					leading with a margin per entry, spreading over two pages -->
				<xsl:when test="$iala_is_model_course">1.9</xsl:when>
				<xsl:otherwise>1.4</xsl:otherwise>
			</xsl:choose>
		</xsl:attribute>
		<xsl:if test="$iala_is_model_course">
			<xsl:attribute name="margin-top">12pt</xsl:attribute>
		</xsl:if>
		<!-- <xsl:attribute name="margin-right">8mm</xsl:attribute> -->
		<xsl:attribute name="provisional-distance-between-starts">
			<xsl:choose>
				<xsl:when test="@root = 'preface'">0mm</xsl:when>
				<xsl:when test="@root = 'annex' and @level = 1">0mm</xsl:when>
				<xsl:when test="@section = ''">0mm</xsl:when>
				<xsl:when test="@level = 1">7mm</xsl:when>
				<xsl:when test="@level = 2">12mm</xsl:when>
				<xsl:when test="@level = 3">13mm</xsl:when>
				<xsl:otherwise>15mm</xsl:otherwise>
			</xsl:choose>
		</xsl:attribute>
		
		<!-- <xsl:if test="@level = 2">-->
			<xsl:attribute name="margin-top">2pt</xsl:attribute>
		<!-- </xsl:if> -->
		
		<xsl:if test="@level = 1">
			<xsl:attribute name="font-weight">bold</xsl:attribute>
			<xsl:if test="$iala_is_model_course">
				<xsl:attribute name="font-size">9pt</xsl:attribute>
				<xsl:if test="starts-with(mnx:title, 'Part ')">
					<xsl:attribute name="font-size">16pt</xsl:attribute>
					<xsl:attribute name="color"><xsl:value-of select="$color_toc_title"/></xsl:attribute>
					<xsl:attribute name="margin-top">12pt</xsl:attribute>
					<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
					<xsl:attribute name="keep-with-next">always</xsl:attribute>
				</xsl:if>
			</xsl:if>
		</xsl:if>
		<xsl:if test="@level = 2">
			<xsl:if test="$iala_is_model_course">
				<xsl:attribute name="font-size">9pt</xsl:attribute>
				<xsl:attribute name="font-weight">bold</xsl:attribute>
			</xsl:if>
		</xsl:if>
		<xsl:if test="@level &gt;= 3">
			<xsl:attribute name="font-size">9pt</xsl:attribute>
		</xsl:if>
		
		<xsl:if test="@level &gt;= 3">
			<xsl:attribute name="margin-top">1.5pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="@level &gt;= 3 and not(preceding-sibling::mnx:item)">
			<xsl:attribute name="margin-top">0pt</xsl:attribute>
		</xsl:if>
		
		<xsl:if test="@level &gt;= 3">
			<xsl:attribute name="margin-left">7mm</xsl:attribute>
			
			<xsl:if test="$iala_is_model_course">
				<xsl:attribute name="margin-left">0mm</xsl:attribute>
				<xsl:if test="@level &gt;= 4">
					<xsl:attribute name="margin-left">7mm</xsl:attribute>
				</xsl:if>
			</xsl:if>
		</xsl:if>
		<xsl:if test="$iala_is_information_paper">
			<xsl:attribute name="space-after">12pt</xsl:attribute>
		</xsl:if>
	</xsl:template>
	
	<xsl:template name="refine_toc-item-style"><?extend?>
		<xsl:attribute name="margin-left">0mm</xsl:attribute>
		<xsl:attribute name="text-indent">0mm</xsl:attribute>
	</xsl:template>

	<xsl:template name="refine_toc-leader-style"><?extend?>
		<xsl:if test="@level = 1">
			<xsl:attribute name="font-weight">bold</xsl:attribute>
		</xsl:if>
		<xsl:if test="@level &lt;= 2">
			<xsl:attribute name="font-size">11pt</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<xsl:template name="refine_toc-listof-title-style"><?extend?>
		<xsl:attribute name="font-size">20pt</xsl:attribute>
		<xsl:attribute name="font-weight">bold</xsl:attribute>
		<xsl:attribute name="margin-top">9mm</xsl:attribute>
		<xsl:attribute name="margin-bottom">6mm</xsl:attribute>
		<xsl:attribute name="color"><xsl:value-of select="$color_toc_title"/></xsl:attribute>
		<!-- the manual's combined LIST OF TABLES AND FIGURES prints in the
				Contents tail at the heading size of the section lists; the
				report's page placement is handled by insertListsOf -->
		<xsl:if test="$iala_is_manual">
			<xsl:attribute name="font-size">14pt</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<xsl:template name="refine_toc-listof-item-style"><?extend?>
		<xsl:attribute name="margin-left">0mm</xsl:attribute>
		<xsl:attribute name="text-indent">0mm</xsl:attribute>
		<xsl:attribute name="line-height">1.4</xsl:attribute>
		<!-- <xsl:attribute name="margin-right">8mm</xsl:attribute> -->
		<xsl:attribute name="font-style">italic</xsl:attribute>
	</xsl:template>
	
	
	<xsl:template match="mn:preface//mn:clause[@type = 'toc']" name="toc" priority="4">
		<xsl:variable name="num" select="number(java:org.metanorma.fop.global.Variables.getVariable('num'))"/>
		
		<xsl:if test="$iala_is_report">
			<fo:block break-before="page" font-size="1pt" role="SKIP"/>
		</xsl:if>
		
		<!-- Table of Contents -->
		<fo:block xsl:use-attribute-sets="toc-container-style">
			<xsl:call-template name="refine_toc-container-style"/>
			<xsl:call-template name="addTagElementT"/>
		
			<fo:table role="SKIP" table-layout="fixed" width="100%">
				<fo:table-column column-width="100%"/>
				<!-- repeat CONTENTS on each page -->
				<fo:table-header role="SKIP">
					<fo:table-row role="SKIP" height="33mm" display-align="after">
						<fo:table-cell role="SKIP" text-align="left">
							<fo:block role="SKIP">
								<xsl:apply-templates select="mn:fmt-title"/>
							</fo:block>
						</fo:table-cell>
					</fo:table-row>
				</fo:table-header>
				<fo:table-body role="SKIP">
					<fo:table-row role="SKIP">
						<fo:table-cell role="SKIP" text-align="left">
							<xsl:apply-templates select="node()[not(self::mn:fmt-title)]"/>
							
							<xsl:if test="count(*) = 1 and mn:fmt-title"> <!-- if there isn't user ToC -->
								
								<fo:block-container margin-right="8mm" role="SKIP">
									<fo:block-container margin-right="0mm" role="SKIP">
										<fo:block role="SKIP" xsl:use-attribute-sets="toc-style">
											<xsl:call-template name="refine_toc-style"/>
										
											<fo:block role="TOC">
												<xsl:apply-templates select="$contents/mnx:doc[@num = $num]/mnx:contents/mnx:item[@display = 'true']">
													<xsl:with-param name="num" select="$num"/>
												</xsl:apply-templates>
											</fo:block>
											
											<xsl:call-template name="insertListsOf">
												<xsl:with-param name="num" select="$num"/>
											</xsl:call-template>
										</fo:block>
									</fo:block-container>
								</fo:block-container>
							</xsl:if>
						</fo:table-cell>
					</fo:table-row>
				</fo:table-body>
			</fo:table>
		</fo:block>
	</xsl:template>
	
	<xsl:template name="insertListOfTables">
		<xsl:param name="num"/>
		<!-- List of Tables -->
		<xsl:if test="$contents/mnx:doc[@num = $num]/mnx:contents//mnx:tables/mnx:table[not(@root = 'annex')]">
			<xsl:call-template name="insertListOf_Title">
				<xsl:with-param name="title" select="$toc_title_lists/mnx:doc[@num = $num]/mnx:title-list-tables"/>
			</xsl:call-template>
			<fo:block role="TOC">
				<xsl:for-each select="$contents/mnx:doc[@num = $num]/mnx:contents//mnx:tables/mnx:table[not(@root = 'annex')]">
					<xsl:call-template name="insertListOf_Item"/>
				</xsl:for-each>
			</fo:block>
		</xsl:if>
	</xsl:template>
	
	<xsl:template name="insertListOfFigures">
		<xsl:param name="num"/>
		<!-- List of Figures -->
		<xsl:if test="$contents/mnx:doc[@num = $num]/mnx:contents//mnx:figures/mnx:figure[not(@root = 'annex')]">
			<xsl:call-template name="insertListOf_Title">
				<xsl:with-param name="title" select="$toc_title_lists/mnx:doc[@num = $num]/mnx:title-list-figures"/>
			</xsl:call-template>
			<fo:block role="TOC">
				<xsl:for-each select="$contents/mnx:doc[@num = $num]/mnx:contents//mnx:figures/mnx:figure[not(@root = 'annex')]">
					<xsl:call-template name="insertListOf_Item"/>
				</xsl:for-each>
			</fo:block>
		</xsl:if>
	</xsl:template>
	
	<xsl:template name="insertListOfExamples">
		<xsl:param name="num"/>
		<!-- List of Examples -->
		<xsl:if test="$contents/mnx:doc[@num = $num]/mnx:contents//mnx:examples/mnx:example[not(@root = 'annex')]">
			<xsl:call-template name="insertListOf_Title">
				<xsl:with-param name="title" select="$toc_title_lists/mnx:doc[@num = $num]/mnx:title-list-examples"/>
			</xsl:call-template>
			<fo:block role="TOC">
				<xsl:for-each select="$contents/mnx:doc[@num = $num]/mnx:contents//mnx:examples/mnx:example[not(@root = 'annex')]">
					<xsl:call-template name="insertListOf_Item"/>
				</xsl:for-each>
			</fo:block>
		</xsl:if>
	</xsl:template>
	
	<xsl:template match="mn:preface//mn:clause[@type = 'toc']/mn:fmt-title" priority="3">
		<fo:block xsl:use-attribute-sets="toc-title-style">
			<xsl:call-template name="refine_toc-title-style"/>
			<xsl:call-template name="insertTitleWithLine"/>
		</fo:block>
	</xsl:template>

	<xsl:template name="refine_title-style"><?extend?>
		<!-- the standards/guideline/resolution families print headings in
				caps; the published manuals and reports keep the authored
				title case ("Scope and Objectives", "Session 1 - Opening of
				the Workshop") -->
		<xsl:if test="not($iala_is_report) and not($iala_is_manual) and not($iala_is_information_paper)">
			<xsl:attribute name="text-transform">uppercase</xsl:attribute>
		</xsl:if>
		<xsl:attribute name="color"><xsl:value-of select="$color_corporate_blue"/></xsl:attribute>
		
		<xsl:if test="$iala_is_annex">
			<xsl:attribute name="color"><xsl:value-of select="$color_toc_title"/></xsl:attribute>
		</xsl:if>
		
		<xsl:if test="$iala_is_information_paper">
			<xsl:attribute name="color">black</xsl:attribute>
			<xsl:attribute name="space-before">12pt</xsl:attribute>
		</xsl:if>
		
		<xsl:if test="$iala_is_model_course">
			<xsl:attribute name="color"><xsl:value-of select="$color_primary_model_course"/></xsl:attribute>
			<xsl:attribute name="space-after">4pt</xsl:attribute>
			<xsl:if test="$level &gt;= 3">
				<xsl:attribute name="text-transform">none</xsl:attribute>
			</xsl:if>
		</xsl:if>
		
		<xsl:if test="$level = 1">
			<xsl:attribute name="font-size">14pt</xsl:attribute>
			
			<xsl:if test="$iala_is_annex">
				<xsl:attribute name="space-after">6pt</xsl:attribute>
			</xsl:if>
			
			<xsl:if test="$iala_is_recommendation">
				<xsl:if test="not(ancestor::mn:annex)">
					<xsl:attribute name="font-size">24pt</xsl:attribute>
					<xsl:attribute name="color"><xsl:value-of select="$color_toc_title"/></xsl:attribute>
				</xsl:if>
				<xsl:attribute name="margin-bottom">20pt</xsl:attribute>
			</xsl:if>
			
			<xsl:if test="$iala_is_standard">
				<xsl:if test="not(../preceding-sibling::*)">
					<!-- space before Introduction, first page -->
					<xsl:attribute name="margin-top">8mm</xsl:attribute>
				</xsl:if>
				<!-- rule after title, no need big space -->
				<xsl:attribute name="space-after">4pt</xsl:attribute>
			</xsl:if>
			
			<xsl:if test="$iala_is_letter">
				<xsl:attribute name="font-size">11pt</xsl:attribute>
				<xsl:attribute name="font-weight">normal</xsl:attribute>
				<xsl:attribute name="color">black</xsl:attribute>
				<xsl:attribute name="text-decoration">underline</xsl:attribute>
				<xsl:attribute name="text-transform">none</xsl:attribute>
				<xsl:attribute name="space-before">12pt</xsl:attribute>
				<xsl:attribute name="space-after">12pt</xsl:attribute>
			</xsl:if>
			
			<xsl:if test="$iala_is_information_paper">
				<xsl:attribute name="text-transform">uppercase</xsl:attribute>
				<xsl:attribute name="margin-top">12pt</xsl:attribute>
				<xsl:if test="not(preceding-sibling::mn:clause)">
					<xsl:attribute name="margin-top">18pt</xsl:attribute>
				</xsl:if>
			</xsl:if>
			<xsl:if test="$iala_is_manual">
				<xsl:attribute name="font-size">20pt</xsl:attribute>
				<xsl:attribute name="font-weight">normal</xsl:attribute>
			</xsl:if>
			
			<xsl:if test="$iala_is_model_course">
				<xsl:attribute name="color"><xsl:value-of select="$color_primary_recommendation"/></xsl:attribute>
				<xsl:attribute name="font-size">16pt</xsl:attribute>
				<xsl:if test="starts-with(normalize-space(), 'Part ')">
					<xsl:attribute name="break-before">page</xsl:attribute>
				</xsl:if>
				<xsl:if test="ancestor::mn:foreword">
					<xsl:attribute name="text-align">center</xsl:attribute>
					<xsl:attribute name="space-after">18pt</xsl:attribute>
				</xsl:if>
			</xsl:if>
		</xsl:if>
		
		<xsl:if test="$level = 2">
			<xsl:attribute name="font-size">12pt</xsl:attribute>
			
			<xsl:if test="$iala_is_annex">
				<xsl:attribute name="space-before">12pt</xsl:attribute>
				<xsl:attribute name="space-after">6pt</xsl:attribute>
			</xsl:if>
			
			<xsl:if test="$iala_is_recommendation">
				<xsl:if test="ancestor::mn:annex">
					<xsl:attribute name="font-size">14pt</xsl:attribute>
				</xsl:if>
			</xsl:if>
			<xsl:if test="$iala_is_information_paper">
				<xsl:attribute name="space-before">6pt</xsl:attribute>
				<xsl:attribute name="space-after">6pt</xsl:attribute>
			</xsl:if>
			<xsl:if test="$iala_is_manual">
				<xsl:attribute name="font-size">14pt</xsl:attribute>
			</xsl:if>
			<xsl:if test="$iala_is_model_course">
				<xsl:attribute name="font-size">14pt</xsl:attribute>
				<xsl:if test="contains(normalize-space(), 'Module')">
					<xsl:attribute name="font-size">16pt</xsl:attribute>
					<xsl:attribute name="text-transform">uppercase</xsl:attribute>
					<xsl:attribute name="color"><xsl:value-of select="$color_primary_recommendation"/></xsl:attribute>
				</xsl:if>
			</xsl:if>
		</xsl:if>
		<xsl:if test="$level = 3">
			<xsl:attribute name="font-size">12pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$level = 4">
			<xsl:attribute name="font-size">11pt</xsl:attribute>
			<xsl:if test="$iala_is_manual">
				<xsl:attribute name="font-weight">normal</xsl:attribute>
			</xsl:if>
		</xsl:if>
		<xsl:if test="ancestor::mn:annex and $level = 2">
			<xsl:attribute name="space-before">20pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="../@type = 'recitals'">
			<xsl:attribute name="font-family">Arial</xsl:attribute>
			<xsl:attribute name="font-size">20pt</xsl:attribute>
			<xsl:attribute name="font-weight">normal</xsl:attribute>
			<xsl:attribute name="margin-top">6mm</xsl:attribute>
			<xsl:attribute name="margin-bottom">14.5mm</xsl:attribute>
			<xsl:attribute name="color">rgb(0, 32, 96)</xsl:attribute>
		</xsl:if>
		
		<xsl:if test="$iala_is_resolution and starts-with($iala_docidentifier, 'GA')">
			<xsl:attribute name="font-size">12pt</xsl:attribute>
			<xsl:attribute name="color"><xsl:value-of select="$color_primary_resolution"/></xsl:attribute>
		</xsl:if>
		
		<xsl:if test="$iala_is_report">
			<xsl:attribute name="color"><xsl:value-of select="$color_primary_resolution"/></xsl:attribute>
			<xsl:if test="ancestor::mn:executivesummary">
				<xsl:attribute name="font-size">16pt</xsl:attribute>
				<xsl:attribute name="text-align">center</xsl:attribute>
				<xsl:attribute name="space-before">12pt</xsl:attribute>
			</xsl:if>
		</xsl:if>
		
	</xsl:template>

	<!-- ============================================ -->
	<!-- Print Report of the ... before Executive summary and Introduction-->
	<!-- ============================================ -->
	<xsl:template match="mn:executivesummary/mn:fmt-title[$iala_is_report]" priority="4">
		<fo:block xsl:use-attribute-sets="title-style">
			<xsl:call-template name="refine_title-style"/>
			<xsl:attribute name="font-size">14pt</xsl:attribute>
			<xsl:call-template name="insert_title">
				<xsl:with-param name="prefix">Report of the </xsl:with-param>
			</xsl:call-template>
		</fo:block>
		<xsl:call-template name="title"/>
	</xsl:template>
	<xsl:template match="mn:sections/mn:page_sequence[1]/mn:clause[1][$iala_is_report]/mn:fmt-title" priority="4">
		<fo:block xsl:use-attribute-sets="title-style">
			<xsl:call-template name="refine_title-style"/>
			<xsl:attribute name="font-size">16pt</xsl:attribute>
			<xsl:attribute name="text-align">center</xsl:attribute>
			<xsl:call-template name="insert_title">
				<xsl:with-param name="prefix">Report of the </xsl:with-param>
			</xsl:call-template>
		</fo:block>
		<xsl:call-template name="title"/>
	</xsl:template>
	<!-- ============================================ -->
	<!-- ============================================ -->
	
	<xsl:template name="insert_title">
		<xsl:param name="prefix"/>
		<xsl:variable name="title">
			<xsl:call-template name="getVariableCopyOf"><xsl:with-param name="variable">title</xsl:with-param></xsl:call-template>
		</xsl:variable>
		<xsl:for-each select="xalan:nodeset($title)/item">
			<xsl:if test="position() = 1">
				<xsl:value-of select="$prefix"/>
			</xsl:if>
			<xsl:copy-of select="node()"/>
		</xsl:for-each>
	</xsl:template>
	

	<!-- the information-paper leaflet prints its definition entries as
			run-in lines: "TERM - definition", not as a two-column list -->
	<xsl:template match="mn:dl[$iala_is_information_paper]" priority="3">
		<fo:block>
			<xsl:for-each select="mn:dt">
				<fo:block margin-bottom="1.5mm">
					<fo:inline font-weight="bold"><xsl:apply-templates/></fo:inline>
					<xsl:text> - </xsl:text>
					<xsl:apply-templates select="following-sibling::mn:dd[1]/node()"/>
				</fo:block>
			</xsl:for-each>
		</fo:block>
	</xsl:template>
	<xsl:template match="mn:dd[$iala_is_information_paper]/mn:p[not(preceding-sibling::*)]" priority="3">
		<fo:inline><xsl:apply-templates /></fo:inline>
	</xsl:template>
	
	
	<xsl:template match="mn:dl[$iala_is_letter][count(mn:dt) = 2][mn:dt[1][normalize-space() = 'Subject:']][mn:dt[2][normalize-space() = 'To:']]" priority="3">
		<fo:list-block provisional-distance-between-starts="25mm" line-height="1.2" role="SKIP" margin-bottom="6mm">
			<xsl:for-each select="mn:dt">
				<fo:list-item role="P">
					<fo:list-item-label end-indent="label-end()" role="SKIP">
						<fo:block role="SKIP" >
							<xsl:apply-templates/>
						</fo:block>
					</fo:list-item-label>
					<fo:list-item-body start-indent="body-start()" role="SKIP">
						<fo:block role="SKIP" margin-bottom="14pt">
							<xsl:apply-templates select="following-sibling::mn:dd[1]/node()"/>
						</fo:block>
					</fo:list-item-body>
				</fo:list-item>
			</xsl:for-each>
		</fo:list-block>
	</xsl:template>
	

	<!-- the leaflet contents heading prints as "Table of Contents" -->
	<xsl:template match="mn:preface//mn:clause[@type = 'toc']/mn:fmt-title[$iala_is_information_paper]" priority="4">
		<fo:block xsl:use-attribute-sets="toc-title-style">
			<xsl:call-template name="refine_toc-title-style"/>
			<fo:block-container width="100%" role="SKIP">
				<fo:block role="SKIP">
					<xsl:attribute name="color">black</xsl:attribute>
					<xsl:attribute name="text-transform">none</xsl:attribute>
					<xsl:attribute name="font-size">17pt</xsl:attribute>
					<xsl:attribute name="font-weight">bold</xsl:attribute>
					<xsl:attribute name="text-align">center</xsl:attribute>
					<xsl:text>Table of Contents</xsl:text>
				</fo:block>
			</fo:block-container>
		</fo:block>
	</xsl:template>

	<!-- Tabulation processing -->
	<xsl:template match="mn:tab">
		<xsl:variable name="padding-right">8</xsl:variable>
		<xsl:choose>
			<xsl:when test="../../@inline-header = 'true'">
				<fo:inline font-size="90%" role="SKIP">
					<xsl:call-template name="insertNonBreakSpaces">
						<xsl:with-param name="count" select="$padding-right"/>
					</xsl:call-template>
				</fo:inline>
			</xsl:when>
			<xsl:otherwise>
				<fo:inline padding-right="{$padding-right}mm" role="SKIP"><xsl:value-of select="$zero_width_space"/></fo:inline>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template> <!-- tab -->

	<xsl:template match="mn:fmt-title[@depth = '3']/text()[1][following-sibling::*[1][self::mn:tab]][translate(substring(., 1, 1), '0123456789.', '') = '']">
		<fo:inline font-size="11pt"><xsl:value-of select="."/></fo:inline>
	</xsl:template>


	<!-- Add rule after Section title, for Standard -->
	<xsl:template match="mn:fmt-title[@depth = '1' or (@depth = '2' and $iala_is_annex)][ancestor::mn:sections][$iala_is_standard or $iala_is_annex]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<xsl:apply-templates mode="update_xml_step1"/>
		</xsl:copy>
		<mn:title-rule/>
	</xsl:template>
	
	<!-- Add rule after 2th and 3rd level clause Annex title, for Recommendation -->
	<xsl:template match="mn:fmt-title[@depth = '2' or @depth = '3'][ancestor::mn:annex and not(ancestor::mn:appendix)][$iala_is_recommendation]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<xsl:apply-templates mode="update_xml_step1"/>
		</xsl:copy>
		<mn:title-rule/>
	</xsl:template>
	
	<xsl:template match="mn:title-rule">
		<!-- small horizontal line -->
		<fo:block keep-with-next="always" space-after="2.5mm" margin-left="-0.5mm" font-size="1pt" role="SKIP">
			<xsl:if test="$iala_is_recommendation">
				<xsl:attribute name="space-before">5mm</xsl:attribute>
			</xsl:if>
			<xsl:if test="$iala_is_model_course">
				<xsl:attribute name="space-after">2mm</xsl:attribute>
			</xsl:if>
			<fo:leader leader-pattern="rule" leader-length="26mm" color="{$color_corporate_blue}" rule-thickness="1pt">
				<xsl:if test="$iala_is_annex">
					<xsl:attribute name="leader-length">5mm</xsl:attribute>
				</xsl:if>
				<xsl:if test="$iala_is_model_course">
					<xsl:attribute name="leader-length">26mm</xsl:attribute>
				</xsl:if>
				<xsl:if test="$iala_is_recommendation and preceding-sibling::*[1][self::mn:fmt-title][@depth = '3']">
					<xsl:attribute name="color">black</xsl:attribute>
					<xsl:attribute name="rule-thickness">0.75</xsl:attribute>
				</xsl:if>
			</fo:leader>
		</fo:block>
	</xsl:template>


	<!-- ============================================================ -->
	<!-- Published-PDF parity for clause numbering:                   -->
	<!--   standards print clause numbers with a trailing dot         -->
	<!--   ("1. INTRODUCTION") in headings and contents;              -->
	<!--   recommendations number only annex clauses (the Council      -->
	<!--   recital page heading prints unnumbered).                   -->
	<!-- ============================================================ -->
	<xsl:template match="mn:fmt-title[@depth = '1']/mn:span[@class = 'fmt-caption-label']" mode="update_xml_step1" priority="3">
		<xsl:choose>
			<xsl:when test="$iala_is_recommendation and not(ancestor::mn:annex)"/>
			<xsl:otherwise>
				<xsl:copy>
					<xsl:copy-of select="@*"/>
					<xsl:apply-templates mode="update_xml_step1"/>
					<xsl:if test="$iala_is_standard">
						<xsl:text>.</xsl:text>
					</xsl:if>
				</xsl:copy>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	
	<!-- Add trailing dot for clause numbers for Guideline and Standard -->
	<xsl:template match="mn:fmt-title[$iala_guide_family or $iala_is_standard]/mn:span[@class = 'fmt-caption-label']" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="update_xml_step1"/>
			<xsl:if test="not(../parent::mn:annex)"> <!-- ancestor::mn:annex/mn:fmt-title[@depth = '1'] -->
				<xsl:text>.</xsl:text>
			</xsl:if>
		</xsl:copy>
	</xsl:template>
	
	
	<!-- Published recommendations number their annex clauses without the
			annex letter and with a trailing dot ("1.", "2.", "2.1."): the
			"A." prefix computed by Metanorma is dropped here. -->
	<xsl:template match="mn:fmt-title[@depth &gt;= 2]/mn:span[@class = 'fmt-caption-label'][$iala_is_recommendation][ancestor::mn:annex]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:choose>
				<xsl:when test="ancestor::mn:appendix and ../@depth = 2">
					<xsl:apply-templates select="node()" mode="update_xml_step1"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:copy-of select="node()[position() &gt; 2]"/>
					<xsl:text>.</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:copy>
	</xsl:template>

	<!-- THE COUNCIL recital page: the published recommendations print the
			recitals indented off the left margin at 12pt under a 24pt
			heading (indent and body size are the printed deltas between
			the house eras; the lead-in words are bold in the source). -->
	<xsl:variable name="iala_council_clause" select="/mn:metanorma/mn:sections/mn:clause[mn:fmt-title[normalize-space(.) = 'The Council']][$iala_is_recommendation]"/>
	<xsl:variable name="iala_council_indent">
		<xsl:choose>
			<xsl:when test="number($iala_year) &gt;= 2026">0mm</xsl:when>
			<xsl:when test="number($iala_year) = 2024">17.6mm</xsl:when>
			<xsl:otherwise>10mm</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<xsl:template match="mn:sections//mn:clause[mn:fmt-title[@depth = 1][normalize-space(.) = 'The Council']][$iala_is_recommendation]" priority="3">
		<fo:block role="Sect">
			<xsl:copy-of select="@id"/>
			<fo:block font-size="24pt" font-weight="bold" color="{$color_toc_title}" text-transform="uppercase" margin-bottom="20pt" role="H1">
				<!-- <xsl:copy-of select="mn:fmt-title/node()[not(self::mn:span[@class = 'fmt-caption-label'] or self::mn:span[@class = 'fmt-caption-delim'])]"/> -->
				<xsl:apply-templates select="mn:fmt-title/node()[not(self::mn:span[@class = 'fmt-caption-label'] or self::mn:span[@class = 'fmt-caption-delim'] or self::mn:tab)]"/>
			</fo:block>
			<fo:block-container margin-left="{$iala_council_indent}">
				<fo:block-container margin-left="0">
					<fo:block font-size="12pt"><!-- margin-right="10mm" -->
						<xsl:apply-templates select="*[not(self::mn:fmt-title)]"/>
					</fo:block>
				</fo:block-container>
			</fo:block-container>
		</fo:block>
	</xsl:template>

	<!-- Council recital paragraphs and list items run at 12pt with the
			published line pitch (the base p style is tighter) -->
	<!-- <xsl:template match="mn:p[ancestor::mn:clause[mn:fmt-title[normalize-space(.) = 'The Council']][$iala_is_recommendation]]" priority="4">
		<fo:block line-height="1.275" text-align="justify" margin-bottom="5.5pt" role="P">
			<xsl:apply-templates/>
		</fo:block>
	</xsl:template> -->

	<!-- move References and Further Reading before Annexes -->
	<xsl:template name="processMainSectionsDefault_Contents">
		<xsl:variable name="nodes_sections_">
			<xsl:for-each select="/*/mn:sections/*">
				<node id="{@id}"/>
			</xsl:for-each>
		</xsl:variable>
		<xsl:variable name="nodes_sections" select="xalan:nodeset($nodes_sections_)"/>
		
		<xsl:for-each select="/*/mn:sections/* | /*/mn:bibliography/mn:references[@normative='true'] |
			/*/mn:bibliography/mn:clause[mn:references[@normative='true']]">
			<xsl:sort select="@displayorder" data-type="number"/>
			<!-- process Section's title -->
			<xsl:variable name="preceding-sibling_id" select="$nodes_sections/node[@id = current()/@id]/preceding-sibling::node[1]/@id"/>
			<xsl:if test="$preceding-sibling_id != ''">
				<xsl:apply-templates select="parent::*/*[@type = 'section-title' and @id = $preceding-sibling_id and not(@displayorder)]" mode="contents_no_displayorder"/>
			</xsl:if>
			<xsl:apply-templates select="." mode="contents"/>
		</xsl:for-each>
		
		<xsl:for-each select="/*/mn:bibliography/*[not(@normative='true') and not(mn:references[@normative='true'])][count(.//mn:bibitem[not(@hidden) = 'true']) &gt; 0] | 
								/*/mn:bibliography/mn:clause[mn:references[not(@normative='true')]][count(.//mn:bibitem[not(@hidden) = 'true']) &gt; 0]">
			<xsl:apply-templates select="." mode="contents"/>
		</xsl:for-each>
		
		<xsl:for-each select="/*/mn:annex">
			<xsl:sort select="@displayorder" data-type="number"/>
			<xsl:apply-templates select="." mode="contents"/>
		</xsl:for-each>
	</xsl:template><!-- END: processMainSectionsDefault_Contents -->

	<!-- ============================================================ -->
	<!-- Published standards carry no table captions (and therefore no -->
	<!-- List of Tables in the contents); recommendations keep them.   -->
	<!-- ============================================================ -->
	<!-- List of Tables/Figures in the contents: suppressed for standards -->
	<xsl:template name="processTablesFigures_Contents">
		<xsl:param name="always"/>
		<xsl:if test="not($iala_is_standard)">
			<xsl:if test="(//mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:toc[@type='table']/mn:title) or normalize-space($always) = 'true'">
				<xsl:call-template name="processTables_Contents"/>
			</xsl:if>
			<xsl:if test="(//mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:toc[@type='figure']/mn:title) or normalize-space($always) = 'true'">
				<xsl:call-template name="processFigures_Contents"/>
			</xsl:if>
			<xsl:if test="(//mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:toc[@type='example']/mn:title)">
				<xsl:call-template name="processExamples_Contents"/>
			</xsl:if>
		</xsl:if>
	</xsl:template>

	<xsl:attribute-set name="figure-name-style"><?extend?>
		<xsl:attribute name="font-weight">normal</xsl:attribute>
		<xsl:attribute name="font-style">italic</xsl:attribute>
		<xsl:attribute name="color"><xsl:value-of select="$color_secondary_gray"/></xsl:attribute>
	</xsl:attribute-set>

	<xsl:attribute-set name="table-name-style"><?extend?>
		<xsl:attribute name="font-size">11pt</xsl:attribute>
		<xsl:attribute name="font-weight">normal</xsl:attribute>
		<xsl:attribute name="font-style">italic</xsl:attribute>
		<xsl:attribute name="color"><xsl:value-of select="$color_secondary_gray"/></xsl:attribute>
		<xsl:attribute name="space-before">12pt</xsl:attribute>
		<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
	</xsl:attribute-set>

	<!-- ============================================================ -->
	<!-- ============================================================ -->
	<!-- mode="update_xml_step1" -->
	<!-- ============================================================ -->
	<!-- ============================================================ -->
	<!-- change the order ToC and DOCUMENT REVISION -->
	<xsl:template match="mn:preface/mn:clause[@type = 'toc']" mode="update_xml_step1" priority="4">
		<xsl:choose>
			<xsl:when test="$iala_is_report">
				<!-- Published IALA reports open with the Executive summary,
						then the Contents; they carry no Document Revision page
						and a blank verso follows the cover. -->
				<xsl:apply-templates select="../mn:executivesummary" mode="update_xml_step1">
					<xsl:with-param name="process">true</xsl:with-param>
				</xsl:apply-templates>
			</xsl:when>
			<xsl:when test="../mn:clause[@type = 'revision']">
				<xsl:apply-templates select="../mn:clause[@type = 'revision']" mode="update_xml_step1">
					<xsl:with-param name="process">true</xsl:with-param>
				</xsl:apply-templates>
			</xsl:when>
			<xsl:when test="$iala_is_manual">
				<!-- Published IALA manuals print a DOCUMENT HISTORY page
						before the contents; synthesise it from the bibdata
						edition when the source carries no revision clause. -->
				<xsl:variable name="synth_revision">
					<xsl:call-template name="make_document_history_clause"/>
				</xsl:variable>
				<xsl:apply-templates select="xalan:nodeset($synth_revision)/mn:clause" mode="update_xml_step1"/>
			</xsl:when>
			<xsl:when test="not($iala_is_annex) and not($iala_is_rescirc) and not($iala_is_recommendation) and not($iala_is_standard) and not($iala_is_information_paper)">
				<!-- The guide family (guidelines, model courses) prints a
						DOCUMENT REVISION page before the contents; synthesise
						it when the source carries no revision clause (the
						table is padded to the house height by the
						document_revision mode below). Recommendations render
						their DOCUMENT REVISION page from inner-cover-page
						instead; the standards carry no revision page at all. -->
				<xsl:variable name="synth_revision">
					<xsl:call-template name="make_document_revision_clause"/>
				</xsl:variable>
				<xsl:apply-templates select="xalan:nodeset($synth_revision)/mn:clause" mode="update_xml_step1"/>
			</xsl:when>
		</xsl:choose>
		<!-- resolutions, circular letters and recommendations carry no
				Contents clause here (the recommendation DOCUMENT REVISION
				page takes its slot), so the contents clause is dropped
				rather than blanked at render time, to keep the preface
				page_sequence away. The standards keep their Contents. -->
		<xsl:if test="not($iala_is_rescirc) and not($iala_is_recommendation)">
			<xsl:copy>
				<xsl:apply-templates select="@*|node()" mode="update_xml_step1"/>
			</xsl:copy>
		</xsl:if>
	</xsl:template>

	<!-- Reports: the Executive summary moves ahead of the Contents -->
	<xsl:template match="mn:preface/mn:executivesummary" mode="update_xml_step1" priority="4">
		<xsl:param name="process">false</xsl:param>
		<xsl:if test="$process = 'true'">
			<xsl:copy>
				<xsl:apply-templates select="@*" mode="update_xml_step1"/>
				<xsl:attribute name="displayorder">-1</xsl:attribute>
				<xsl:apply-templates select="node()" mode="update_xml_step1"/>
			</xsl:copy>
		</xsl:if>
	</xsl:template>

	<!-- Synthesised DOCUMENT HISTORY clause for manuals: the published
			manuals print the title above a Date / Details / Approval table. -->
	<xsl:template name="make_document_history_clause">
		<mn:clause type="revision" id="__iala_synth_document_revision" displayorder="-1">
			<mn:title>Document history</mn:title>
			<mn:fmt-title>Document history</mn:fmt-title>
			<mn:table id="__iala_synth_document_revision_table" unnumbered="true">
				<mn:thead>
					<mn:tr>
						<mn:td>Date</mn:td>
						<mn:td>Details</mn:td>
						<mn:td>Approval</mn:td>
					</mn:tr>
				</mn:thead>
				<mn:tbody>
					<mn:tr>
						<mn:td>
							<xsl:call-template name="convertDate">
								<xsl:with-param name="date" select="/mn:metanorma/mn:bibdata/mn:date[@type = 'published']/mn:on"/>
							</xsl:call-template>
						</mn:td>
						<mn:td>
							<xsl:text>Edition </xsl:text>
							<xsl:value-of select="/mn:metanorma/mn:bibdata/mn:edition[normalize-space(@language) != '' or not(@language)][1]"/>
						</mn:td>
						<mn:td>Council</mn:td>
					</mn:tr>
				</mn:tbody>
			</mn:table>
		</mn:clause>
	</xsl:template>

	<!-- Synthesised DOCUMENT REVISION clause: Date / Revision details / Approval
			with the current edition as the only populated row. -->
	<xsl:template name="make_document_revision_clause">
		<mn:clause type="revision" id="__iala_synth_document_revision" displayorder="-1">
			<mn:title>Document revision</mn:title>
			<mn:fmt-title>Document revision</mn:fmt-title>
			<mn:p>
				<xsl:choose>
					<xsl:when test="$iala_is_model_course">
						<xsl:text>Revisions to this IALA document are to be noted in the table prior to the issue of a revised document.</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:text>Revisions to this document are to be noted in the table prior to the issue of a revised document. The latest edition of the Guideline is the only version in force unless the Guideline is explicitly revoked by the Council.</xsl:text>
					</xsl:otherwise>
				</xsl:choose>
			</mn:p>
			<mn:table id="__iala_synth_document_revision_table" unnumbered="true">
				<mn:thead>
					<mn:tr>
						<mn:td>Date</mn:td>
						<mn:td>Revision details</mn:td>
						<mn:td>Approval</mn:td>
					</mn:tr>
				</mn:thead>
				<mn:tbody>
					<mn:tr>
						<mn:td>
							<xsl:call-template name="convertDate">
								<xsl:with-param name="date" select="/mn:metanorma/mn:bibdata/mn:date[@type = 'published']/mn:on"/>
							</xsl:call-template>
						</mn:td>
						<mn:td>
							<xsl:text>Edition </xsl:text>
							<xsl:value-of select="/mn:metanorma/mn:bibdata/mn:edition[normalize-space(@language) != '' or not(@language)][1]"/>
						</mn:td>
						<mn:td>Council</mn:td>
					</mn:tr>
				</mn:tbody>
			</mn:table>
		</mn:clause>
	</xsl:template>
	<xsl:template match="mn:preface/mn:clause[@type = 'revision']" mode="update_xml_step1" priority="4">
		<xsl:param name="process">false</xsl:param>
		<xsl:if test="$process = 'true'">
			<xsl:copy>
				<xsl:apply-templates select="@*" mode="update_xml_step1"/>
				<xsl:attribute name="displayorder">-1</xsl:attribute>
				
				<xsl:apply-templates select="node()" mode="update_xml_step1"/>
			</xsl:copy>
		</xsl:if>
	</xsl:template>

	<!-- Resolutions and circular letters carry no "Foreword" heading in
	     the published PDFs - and in the GA resolutions the resolution body
	     itself rides the generated foreword. Keep the content, drop the
	     heading. -->
	<!-- Resolutions and circular letters carry no "Foreword" heading in
	     the published PDFs. In the GA resolutions the resolution body
	     itself rides the generated foreword: the sections update below
	     hoists that content into the body flow, so the whole foreword is
	     dropped here. -->
	<xsl:template match="mn:preface/mn:foreword | mn:foreword" mode="update_xml_step1" priority="4">
		<xsl:if test="not($iala_is_rescirc)">
			<xsl:copy>
				<xsl:apply-templates select="@*|node()" mode="update_xml_step1"/>
			</xsl:copy>
		</xsl:if>
	</xsl:template>

	<!-- the published resolutions and standards print no table caption
			(standards therefore carry no List of Tables either); the other
			doctypes keep the base caption handling (including the named
			destination attribute for caption links) -->
	<xsl:template match="mn:table/mn:fmt-name" mode="update_xml_step1" priority="5">
		<xsl:choose>
			<xsl:when test="$iala_is_rescirc or $iala_is_standard"><!-- no caption, as published --></xsl:when>
			<xsl:when test="$iala_guide_family and not(mn:semx[@element = 'name' or @element = 'title'])">
				<!-- auto-numbered table: no caption, as published -->
			</xsl:when>
			<xsl:when test="$iala_guide_family">
				<xsl:copy>
					<xsl:copy-of select="@*"/>
					<xsl:call-template name="addNamedDestinationAttribute"/>
					<!-- flat caption number: position among the named tables -->
					<xsl:variable name="flat" select="count(preceding::mn:table[mn:fmt-name/mn:semx[@element = 'name' or @element = 'title']][not(ancestor::mn:metanorma-extension)]) + 1"/>
					<span class="fmt-caption-label">
						<span class="fmt-element-name">Table</span>
						<xsl:text> </xsl:text>
						<mn:semx element="autonum"><xsl:value-of select="$flat"/></mn:semx>
					</span>
					<xsl:apply-templates select="mn:span[@class = 'fmt-caption-delim']" mode="update_xml_step1"/>
					<xsl:apply-templates select="mn:semx[@element = 'name' or @element = 'title']" mode="update_xml_step1"/>
				</xsl:copy>
			</xsl:when>
			<xsl:otherwise>
				<xsl:copy>
					<xsl:copy-of select="@*"/>
					<xsl:call-template name="addNamedDestinationAttribute"/>
					<xsl:apply-templates mode="update_xml_step1"/>
				</xsl:copy>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- the published resolutions and circular letters print no figure
	     caption either: the Secretary-General signature graphic rides the
	     letter bare, without the generated "Figure N" line -->
	<xsl:template match="mn:figure/mn:fmt-name" mode="update_xml_step1" priority="5">
		<xsl:choose>
			<xsl:when test="$iala_is_rescirc"><!-- no caption, as published --></xsl:when>
			<xsl:otherwise>
				<xsl:copy>
					<xsl:copy-of select="@*"/>
					<xsl:apply-templates mode="update_xml_step1"/>
				</xsl:copy>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- the letter signature block prints flush left, not centred -->
	<xsl:template name="refine_image-style">
		<xsl:if test="$iala_is_letter and parent::mn:figure">
			<xsl:attribute name="text-align">left</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<xsl:template name="refine_figure-block-style">
		<xsl:if test="$iala_is_letter">
			<xsl:attribute name="margin-bottom">0pt</xsl:attribute>
			<xsl:attribute name="margin-top">0pt</xsl:attribute>
			<!-- the signature graphic rides the closing block on the last page -->
			<xsl:attribute name="keep-with-previous">always</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<!-- rescirc annexes set the leading the published resolutions print:
	     the declaration spreads over the page like the reference PDF.
	     The base paragraph refinement is preserved for every other
	     paragraph (justification, keeps, spacing rules). -->
	<xsl:template name="refine_p-style">
		<xsl:param name="element-name"/>
		<xsl:param name="margin"/>
		<xsl:if test="$iala_guide_family and $iala_era_old and not(ancestor::mn:clause[@type = 'revision']) and not(ancestor::mn:table)">
			<!-- the published legacy guidelines and model courses run looser
				body paragraphs than the generated ones (table content stays
				tight, as printed) -->
			<xsl:attribute name="line-height">1.32</xsl:attribute>
		</xsl:if>
		<xsl:if test="$iala_is_model_course and not(ancestor::mn:clause[@type = 'revision']) and not(ancestor::mn:table)">
			<!-- the published model courses run looser body paragraphs still -->
			<xsl:attribute name="line-height">1.5</xsl:attribute>
		</xsl:if>
		<xsl:if test="$iala_is_rescirc and ancestor::mn:annex">
			<xsl:attribute name="line-height">150%</xsl:attribute>
			<xsl:attribute name="space-after">10pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="($iala_is_report or $iala_is_manual) and not(ancestor::mn:table) and not(ancestor::mn:boilerplate)">
			<!-- the published manual and report print Word single spacing
					for Calibri 11 (13.4pt pitch); the FOP default packs 6%
					tighter and the body drifts ahead of the published
					pagination -->
			<xsl:attribute name="line-height">122%</xsl:attribute>
		</xsl:if>
		<xsl:attribute name="text-align">
			<xsl:choose>
				<xsl:when test="ancestor::mn:quote">justify</xsl:when>
				<xsl:when test="ancestor::mn:feedback-statement">right</xsl:when>
				<xsl:when test="ancestor::mn:boilerplate and not(@align)">justify</xsl:when>
				<xsl:when test="@align = 'justified'">justify</xsl:when>
				<xsl:when test="@align"><xsl:value-of select="@align"/></xsl:when>
				<xsl:when test="ancestor::mn:td/@align"><xsl:value-of select="ancestor::mn:td/@align"/></xsl:when>
				<xsl:when test="ancestor::mn:th/@align"><xsl:value-of select="ancestor::mn:th/@align"/></xsl:when>
				<xsl:otherwise>justify</xsl:otherwise>
			</xsl:choose>
		</xsl:attribute>
		<xsl:call-template name="setKeepAttributes"/>

		<xsl:if test="parent::mn:dd">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
			<xsl:if test="$iala_guide_family">
				<xsl:attribute name="margin-bottom">0pt</xsl:attribute>
				<xsl:attribute name="space-after">0pt</xsl:attribute>
			</xsl:if>
		</xsl:if>
		<xsl:if test="ancestor::*[2][self::mn:license-statement] and not(following-sibling::mn:p)">
			<xsl:attribute name="space-after">0pt</xsl:attribute>
		</xsl:if>

		<xsl:if test="ancestor::mn:boilerplate and not(ancestor::mn:feedback-statement)">
			<xsl:attribute name="line-height">125%</xsl:attribute>
			<xsl:attribute name="space-after">14pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="following-sibling::*[1][self::mn:ol or self::mn:ul or self::mn:note or self::mn:termnote or self::mn:example or self::mn:dl]">
			<xsl:attribute name="space-after">3pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="following-sibling::*[1][self::mn:dl]">
			<xsl:attribute name="space-after">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="ancestor::mn:quote">
			<xsl:attribute name="line-height">130%</xsl:attribute>
		</xsl:if>

		<xsl:if test="ancestor::*[self::mn:recommendation or self::mn:requirement or self::mn:permission] and    not(following-sibling::*)">
			<xsl:attribute name="space-after">0pt</xsl:attribute>
		</xsl:if>

		<xsl:if test="ancestor::mn:li and ancestor::mn:table">
			<xsl:attribute name="space-after">0pt</xsl:attribute>
		</xsl:if>

		<xsl:if test=".//mn:fn">
			<xsl:attribute name="line-height-shift-adjustment">disregard-shifts</xsl:attribute>
		</xsl:if>

		<!-- Resolutions and circular letters carry the printed paragraph
		     rhythm. Set after the base rules so the printed gaps survive
		     the generic pre-list tightening. -->
		<!-- legacy assembly resolutions (A12 era): the recital flow prints
		     at 122% leading with a full blank line between paragraphs; the
		     operative list items print looser, set solid inside the item -->
		<xsl:if test="$iala_rescirc_legacy">
			<xsl:choose>
				<xsl:when test="ancestor::mn:li">
					<xsl:attribute name="line-height">155%</xsl:attribute>
					<xsl:attribute name="space-after">0pt</xsl:attribute>
				</xsl:when>
				<xsl:otherwise>
					<xsl:attribute name="line-height">122%</xsl:attribute>
					<xsl:attribute name="space-after">13.4pt</xsl:attribute>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<!-- circular letters: the correspondence flow prints at 140% leading;
		     the bullet lists print set solid at 128%; the correspondence head
		     carries the printed extra spacing after the Subject line, after
		     the To line, and after the salutation (the base rules keep the
		     body paragraph gap) -->
		<xsl:if test="$iala_is_letter">
			<xsl:choose>
				<xsl:when test="ancestor::mn:li">
					<xsl:attribute name="line-height">128%</xsl:attribute>
					<xsl:attribute name="space-after">0pt</xsl:attribute>
				</xsl:when>
				<xsl:when test="not(ancestor::mn:td)">
					<!-- <xsl:attribute name="line-height">140%</xsl:attribute> -->
					<xsl:attribute name="line-height">1.22</xsl:attribute>
					<xsl:variable name="letter_p" select="normalize-space()"/>
					<!-- the correspondence body prints the paragraph gap a shade
					     looser than the base default (pre-list paragraphs keep
					     the base tightening) -->
					<xsl:if test="not(following-sibling::*[1][self::mn:ol or self::mn:ul or self::mn:note or self::mn:termnote or self::mn:example or self::mn:dl])">
						<!-- <xsl:attribute name="space-after">7.5pt</xsl:attribute> -->
						<xsl:attribute name="space-after">13.5pt</xsl:attribute>
					</xsl:if>
					<xsl:if test="starts-with($letter_p, 'Subject:')">
						<xsl:attribute name="space-after">11.5pt</xsl:attribute>
					</xsl:if>
					<xsl:if test="starts-with($letter_p, 'To:')">
						<xsl:attribute name="space-after">24.9pt</xsl:attribute>
					</xsl:if>
					<xsl:if test="starts-with($letter_p, 'Dear ')">
						<xsl:attribute name="space-after">12pt</xsl:attribute>
					</xsl:if>
					<!-- the printed page break falls inside the final membership
					     list, with the closing paragraph and the signature block
					     opening the last page: keep the letter tail bound so the
					     printed break reproduces wherever the list splits -->
					<xsl:if test="following-sibling::*[1][self::mn:figure]">
						<xsl:attribute name="keep-with-previous">always</xsl:attribute>
					</xsl:if>
					<xsl:if test="following-sibling::mn:p[1][starts-with(normalize-space(), 'Yours sincerely')]">
						<xsl:attribute name="keep-with-previous">always</xsl:attribute>
					</xsl:if>
					<xsl:if test="preceding-sibling::mn:figure">
						<xsl:attribute name="keep-with-previous">always</xsl:attribute>
					</xsl:if>
				</xsl:when>
			</xsl:choose>
		</xsl:if>
		<!-- A1x bilingual resolutions (A13): the table text prints at 120%
		     leading; the constitution-title cell drops its second line to
		     the printed 12pt, and the resolution body cells keep the
		     printed paragraph gap -->
		<xsl:if test="$iala_rescirc_a1x and ancestor::mn:td">
			<xsl:attribute name="line-height">120%</xsl:attribute>
			<xsl:variable name="a13_row" select="count(ancestor::mn:td[1]/parent::mn:tr[1]/preceding-sibling::mn:tr) + 1 + count(ancestor::mn:tbody[1]/preceding-sibling::mn:thead[1]/mn:tr)"/>
			<xsl:choose>
				<xsl:when test="$a13_row = 6 and count(preceding-sibling::mn:p) = 1">
					<xsl:attribute name="font-size">12pt</xsl:attribute>
					<xsl:attribute name="space-after">0pt</xsl:attribute>
				</xsl:when>
				<xsl:when test="$a13_row &gt;= 6">
					<xsl:attribute name="space-after">6pt</xsl:attribute>
				</xsl:when>
				<xsl:otherwise>
					<xsl:attribute name="space-after">0pt</xsl:attribute>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="ancestor::mn:clause[@type = 'recitals']">
			<xsl:attribute name="line-height">1.22</xsl:attribute>
			<xsl:attribute name="space-after">12pt</xsl:attribute>
			<xsl:attribute name="text-align">left</xsl:attribute>
		</xsl:if>
		
		<!-- Council recital paragraphs and list items run at 12pt with the
			published line pitch (the base p style is tighter) -->
		<xsl:if test="$iala_is_recommendation and
				ancestor::mn:clause[mn:fmt-title[normalize-space(.) = 'The Council']]">
			<xsl:if test="not(ancestor::mn:li)">
				<xsl:attribute name="line-height">1.23</xsl:attribute>
				<xsl:attribute name="text-align">justify</xsl:attribute>
				<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			</xsl:if>
			<xsl:if test="ancestor::mn:li">
				<xsl:attribute name="text-align">left</xsl:attribute>
			</xsl:if>
		</xsl:if>
		
		<xsl:if test="$iala_is_resolution and starts-with($iala_docidentifier, 'GA')">
			<xsl:attribute name="font-size">12pt</xsl:attribute>
			<xsl:attribute name="line-height">1.22</xsl:attribute>
			<xsl:attribute name="space-after">15pt</xsl:attribute>
			<xsl:if test="ancestor::mn:annex">
				<xsl:attribute name="font-size">11pt</xsl:attribute>
				<xsl:attribute name="space-after">6pt</xsl:attribute>
			</xsl:if>
			<xsl:if test="not(preceding-sibling::mn:p)"><!-- starts-with(normalize-space(), 'THE ASSEMBLY,') -->
				<xsl:attribute name="space-after">30pt</xsl:attribute>
			</xsl:if>
		</xsl:if>
		<xsl:if test="$iala_is_manual and ancestor::mn:clause/mn:fmt-title[normalize-space() = 'Abstract']">
			<xsl:attribute name="text-align">left</xsl:attribute>
		</xsl:if>
		
		<xsl:copy-of select="@id"/>
	</xsl:template>

	<xsl:template name="refine_dt-block-style"><?extend?>
		<xsl:if test="$iala_guide_family">
				<xsl:attribute name="margin-bottom">0pt</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<!-- rescirc: hoist the foreword content into sections. These documents
	     have no bibliography, so a plain copy of the section children plus
	     the hoisted foreword content matches the base update for them. -->
	<xsl:template match="mn:sections[$iala_is_rescirc]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates select="node()" mode="update_xml_step1"/>
			<xsl:apply-templates select="/mn:metanorma/mn:preface/mn:foreword/node()[not(self::mn:title or self::mn:fmt-title)] | /mn:metanorma/mn:preface/mn:foreword/mn:title/node() | /mn:metanorma/mn:preface/mn:foreword/mn:fmt-title/node()" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>

	<xsl:template match="mn:clause[@type = 'revision']/mn:table[@unnumbered = 'true']" mode="update_xml_step1" priority="3">
		<xsl:apply-templates select="." mode="document_revision"/>
	</xsl:template>
	
	<!-- ============================================================ -->
	<!-- ============================================================ -->
	<!-- pre-processing for DOCUMENT REVISION table -->
	<!-- ============================================================ -->
	<!-- ============================================================ -->
	<xsl:template match="@*|node()" mode="document_revision">
		<xsl:copy>
			<xsl:apply-templates select="@*|node()" mode="document_revision"/>
		</xsl:copy>
	</xsl:template>
	
	<xsl:template match="mn:table" mode="document_revision">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:copy-of select="ancestor::mn:clause[@type = 'revision']/@type"/>
			<xsl:if test="not(mn:colgroup) and count(mn:tbody/mn:tr[1]/*) = 3">
				<mn:colgroup>
					<mn:col width="18%"/>
					<mn:col width="58%"/>
					<mn:col width="24%"/>
				</mn:colgroup>
			</xsl:if>
			<xsl:apply-templates select="node()" mode="document_revision"/>
		</xsl:copy>
	</xsl:template>
	
	<!-- The published revision table height: guidelines pad to seven body
			rows (one data row over six spare rows), the model courses to six
			(two data rows over four spare rows). -->
	<xsl:variable name="iala_rev_pad_target" select="6 + number(not($iala_is_model_course))"/>

	<xsl:template match="mn:tbody[count(mn:tr) &lt; number($iala_rev_pad_target)]" mode="document_revision">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates select="node()" mode="document_revision"/>
			<xsl:variable name="tr_count" select="count(mn:tr)"/>
			<xsl:variable name="td_count" select="count(mn:tr[last()]/*)"/>
			<xsl:call-template name="addDocumentRevisionTableRow">
				<xsl:with-param name="tr_count" select="number($iala_rev_pad_target) - $tr_count"/>
				<xsl:with-param name="td_count" select="$td_count"/>
			</xsl:call-template>
		</xsl:copy>
	</xsl:template>
	
	<xsl:template name="addDocumentRevisionTableRow">
		<xsl:param name="tr_count"/>
		<xsl:param name="td_count"/>
		<xsl:if test="$tr_count &gt; 0">
			<mn:tr>
				<xsl:call-template name="addDocumentRevisionTableCell">
					<xsl:with-param name="td_count" select="$td_count"/>
				</xsl:call-template>
			</mn:tr>
			<xsl:call-template name="addDocumentRevisionTableRow">
				<xsl:with-param name="tr_count" select="$tr_count - 1"/>
				<xsl:with-param name="td_count" select="$td_count"/>
			</xsl:call-template>
		</xsl:if>
	</xsl:template>
	
	<xsl:template name="addDocumentRevisionTableCell">
		<xsl:param name="td_count"/>
		<xsl:if test="$td_count &gt; 0">
			<mn:td></mn:td>
			<xsl:call-template name="addDocumentRevisionTableCell">
				<xsl:with-param name="td_count" select="$td_count - 1"/>
			</xsl:call-template>
		</xsl:if>
	</xsl:template>

	<xsl:template match="mn:tbody//mn:td" mode="document_revision">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:attribute name="valign">middle</xsl:attribute>
			<xsl:apply-templates select="node()" mode="document_revision"/>
		</xsl:copy>
	</xsl:template>

	<!-- ============================================================ -->
	<!-- Published numbering model                                    -->
	<!-- ============================================================ -->
	<!-- The published IALA documents number the Introduction as clause 1
			and print the bibliography collected at the end as "References"
			(and "Further reading"), numbered after the last body clause.
			The reports, manuals and rescirc doctypes were tuned without
			this model; it applies to the standards family only. -->

	<!-- Introduction: receives number 1 -->
	<!-- <xsl:template match="mn:introduction/mn:fmt-title[not(mn:span[@class = 'fmt-caption-label'])][$iala_guide_family]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<mn:span class="fmt-caption-label"><mn:semx element="autonum">1</mn:semx></mn:span>
			<mn:span class="fmt-caption-delim"><mn:tab/></mn:span>
			<xsl:apply-templates select="node()" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template> -->

	<!-- Normative references: move to the end of the document, retitle
			"References", number after the last body clause -->
	<!-- <xsl:template match="mn:sections/mn:references[@normative = 'true'][$iala_guide_family]" mode="update_xml_step1" priority="3">
		<xsl:variable name="num" select="count(../*[not(self::mn:references)]) + 2"/>
		wrap as a clause so the heading renders through the normal
				clause path exactly once
		<mn:clause id="{@id}">
			<xsl:attribute name="displayorder">998</xsl:attribute>
			<mn:title>References</mn:title>
			<mn:fmt-title depth="1">
				<mn:span class="fmt-caption-label"><mn:semx element="autonum"><xsl:value-of select="$num"/></mn:semx></mn:span>
				<mn:span class="fmt-caption-delim"><mn:tab/></mn:span>
				<mn:semx element="title">References</mn:semx>
			</mn:fmt-title>
			<mn:fmt-xref-label><mn:span class="fmt-element-name">Clause</mn:span><xsl:text> </xsl:text><mn:semx element="autonum"><xsl:value-of select="$num"/></mn:semx></mn:fmt-xref-label>
			<xsl:apply-templates select="node()[not(self::mn:title or self::mn:fmt-title or self::mn:fmt-xref-label)]" mode="update_xml_step1"/>
		</mn:clause>
	</xsl:template> -->

	<!-- Further reading: follows References, numbered after it -->
	<!-- <xsl:template match="mn:sections/mn:references[not(@normative = 'true')][$iala_guide_family]" mode="update_xml_step1" priority="3">
		<xsl:variable name="num" select="count(../*[not(self::mn:references)]) + 3"/>
		<mn:clause id="{@id}">
			<xsl:attribute name="displayorder">999</xsl:attribute>
			<mn:title>Further reading</mn:title>
			<mn:fmt-title depth="1">
				<mn:span class="fmt-caption-label"><mn:semx element="autonum"><xsl:value-of select="$num"/></mn:semx></mn:span>
				<mn:span class="fmt-caption-delim"><mn:tab/></mn:span>
				<mn:semx element="title">Further reading</mn:semx>
			</mn:fmt-title>
			<mn:fmt-xref-label><mn:span class="fmt-element-name">Clause</mn:span><xsl:text> </xsl:text><mn:semx element="autonum"><xsl:value-of select="$num"/></mn:semx></mn:fmt-xref-label>
			<xsl:apply-templates select="node()[not(self::mn:title or self::mn:fmt-title or self::mn:fmt-xref-label)]" mode="update_xml_step1"/>
		</mn:clause>
	</xsl:template> -->

	<!-- replace bibitem number in Further Reading section to dash -->
	<xsl:template match="mn:references[contains(normalize-space(mn:fmt-title), 'Further reading')]/mn:bibitem/mn:biblio-tag/text()" mode="update_xml_step1" priority="3">
		<xsl:text>-</xsl:text>
	</xsl:template>

	<xsl:template match="mn:bibliography" mode="update_xml_step1">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<!-- copy all elements from bibliography except 'Normative references' (moved to 'sections') -->
			<xsl:for-each select="*[not(@normative='true') and not(*[@normative='true'])]">
				<!-- <xsl:sort select="@displayorder" data-type="number"/> --> <!-- no need sort, because 'Further reading' without displayorder -->
				<xsl:apply-templates select="." mode="update_xml_step1"/>
			</xsl:for-each>
		</xsl:copy>
	</xsl:template>

	<!-- Reference section: add number -->
	<xsl:template match="mn:references[@normative = 'false'][$iala_guide_family]/mn:fmt-title" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<mn:span class="fmt-caption-label">
				<xsl:for-each select="parent::mn:references"><!-- set context node -->
					<xsl:call-template name="getReferencesNumber"/>
				</xsl:for-each>
				<xsl:text>.</xsl:text>
			</mn:span>
			<mn:tab/>
			<xsl:apply-templates mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>

	<xsl:template name="processTables_Contents">
		<mnx:tables>
			<xsl:for-each select="//mn:table[not(ancestor::mn:metanorma-extension)][@id and mn:fmt-name and normalize-space(@id) != ''][not($iala_guide_family) or mn:fmt-name/mn:semx[@element = 'name' or @element = 'title']]">
				<xsl:variable name="root">
					<xsl:if test="ancestor-or-self::mn:preface">preface</xsl:if>
					<xsl:if test="ancestor-or-self::mn:annex">annex</xsl:if>
				</xsl:variable>
				<xsl:variable name="fmt_name">
					<xsl:apply-templates select="mn:fmt-name" mode="update_xml_step1"/>
				</xsl:variable>
				<xsl:variable name="alt_text_">
					<xsl:apply-templates select="xalan:nodeset($fmt_name)/node()" mode="bookmarks"/>
				</xsl:variable>
				<xsl:variable name="alt_text" select="normalize-space(translate(normalize-space($alt_text_), concat($nbsp,$zero_width_space,$hair_space), ' '))"/>
				<mnx:table id="{@id}" alt-text="{$alt_text}" root="{$root}">
					<xsl:copy-of select="$fmt_name"/>
				</mnx:table>
			</xsl:for-each>
		</mnx:tables>
	</xsl:template>

	<xsl:template name="processFigures_Contents">
		<mnx:figures>
			<xsl:for-each select="(//mn:figure[@id and mn:fmt-name and not(@unnumbered = 'true') and normalize-space(@id) != ''] | //*[@id and starts-with(mn:name, 'Figure ') and normalize-space(@id) != ''])[not($iala_guide_family) or mn:fmt-name/mn:semx[@element = 'name' or @element = 'title']]">
				<xsl:variable name="root">
					<xsl:if test="ancestor-or-self::mn:preface">preface</xsl:if>
					<xsl:if test="ancestor-or-self::mn:annex">annex</xsl:if>
				</xsl:variable>
				<xsl:variable name="fmt_name">
					<xsl:apply-templates select="mn:fmt-name" mode="update_xml_step1"/>
				</xsl:variable>
				<xsl:variable name="alt_text_">
					<xsl:apply-templates select="xalan:nodeset($fmt_name)/node()" mode="bookmarks"/>
				</xsl:variable>
				<xsl:variable name="alt_text" select="normalize-space(translate(normalize-space($alt_text_), concat($nbsp,$zero_width_space,$hair_space), ' '))"/>
				<mnx:figure id="{@id}" alt-text="{$alt_text}" root="{$root}">
					<xsl:copy-of select="$fmt_name"/>
				</mnx:figure>
			</xsl:for-each>
		</mnx:figures>
	</xsl:template>

	<!-- The published contents never list deeper than three levels. -->
	<xsl:variable name="toc_level">
		<xsl:variable name="pdftoclevels" select="normalize-space(//mn:metanorma-extension/mn:presentation-metadata/mn:pdf-toc-heading-levels)"/>
		<xsl:variable name="toclevels" select="normalize-space(//mn:metanorma-extension/mn:presentation-metadata/mn:toc-heading-levels)"/>
		<xsl:variable name="lvl">
			<xsl:choose>
				<xsl:when test="$pdftoclevels != ''"><xsl:value-of select="number($pdftoclevels)"/></xsl:when>
				<xsl:when test="$toclevels != ''"><xsl:value-of select="number($toclevels)"/></xsl:when>
				<xsl:otherwise>2</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:choose>
			<xsl:when test="$iala_is_model_course"><xsl:value-of select="$lvl"/></xsl:when>
			<xsl:when test="number($lvl) &gt; 3">3</xsl:when>
			<xsl:otherwise><xsl:value-of select="$lvl"/></xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<!-- ============================================================ -->
	<!-- getSection / getName overrides                               -->
	<!-- ============================================================ -->
	<!-- The contents listings are collected from the source tree, so
			the relocations done in update_xml_step1 do not reach them;
			teach the label resolution about the published numbering model. -->
	<xsl:template name="getSection">
		<xsl:choose>
			<xsl:when test="($iala_guide_family or $iala_is_standard) and self::mn:references[@normative = 'false']">
				<xsl:call-template name="getReferencesNumber"/>
				<xsl:text>.</xsl:text>
			</xsl:when>
			<!-- <xsl:when test="$iala_guide_family and self::mn:references[@normative = 'true']">
				<xsl:value-of select="count(parent::mn:sections/*[not(self::mn:references)]) + 2"/>
			</xsl:when>
			<xsl:when test="$iala_guide_family and self::mn:references[not(@normative = 'true')]">
				<xsl:value-of select="count(parent::mn:sections/*[not(self::mn:references)]) + 3"/>
			</xsl:when>
			<xsl:when test="$iala_guide_family and self::mn:introduction">
				the published guidelines number the Introduction as clause 1
				<xsl:text>1</xsl:text>
			</xsl:when> -->
			<xsl:when test="$iala_is_model_course and self::mn:clause[starts-with(normalize-space(mn:title), 'Part') or starts-with(normalize-space(mn:title), 'Module ')]">
				<!-- the published model courses print their part dividers unnumbered -->
			</xsl:when>
			<xsl:when test="$iala_is_model_course and self::*[self::mn:clause or self::mn:definitions][ancestor::mn:clause[starts-with(normalize-space(mn:title), 'Part')]]">
				<!-- descendants of a part divider drop the part segment of
						their number: "2.1" under PART 2 prints as "1" -->
				<xsl:variable name="label">
					<xsl:value-of select="normalize-space(mn:fmt-title//mn:span[@class = 'fmt-caption-delim'][mn:tab][1]/preceding-sibling::node()[not(self::mn:annotation)])"/>
				</xsl:variable>
				<xsl:value-of select="substring-after($label, '.')"/>
				<xsl:if test="mn:fmt-title[@depth &gt;= 2]">
					<xsl:text>.</xsl:text>
				</xsl:if>
			</xsl:when>
			<!-- <xsl:when test="$iala_guide_family and self::mn:clause[mn:fmt-title/@depth = 1][//mn:preface/mn:introduction]">
				the preface Introduction carries clause 1: shift the body
						clauses by one to the published numbering
				<xsl:variable name="label">
					<xsl:value-of select="normalize-space(mn:fmt-title//mn:span[@class = 'fmt-caption-delim'][mn:tab][1]/preceding-sibling::node()[not(self::mn:annotation)])"/>
				</xsl:variable>
				<xsl:choose>
					<xsl:when test="string(number($label)) != 'NaN' and number($label) &gt; 0">
						<xsl:value-of select="number($label) + 1"/>
					</xsl:when>
					<xsl:otherwise><xsl:value-of select="$label"/></xsl:otherwise>
				</xsl:choose>
			</xsl:when> -->
			<xsl:when test="$iala_is_recommendation and self::mn:clause[mn:fmt-title[normalize-space(mn:semx[@element = 'title']) = 'The Council']]">
				<!-- omit number 1 for The Council section -->
			</xsl:when>
			<xsl:when test="$iala_is_recommendation and ancestor::mn:annex and 
						self::mn:clause[mn:fmt-title[@depth &gt;= 2]/mn:span[@class = 'fmt-caption-label']]">
				<xsl:copy-of select="mn:fmt-title/mn:span[@class = 'fmt-caption-label']/node()[position() &gt; 2]"/>
				<xsl:text>.</xsl:text>
			</xsl:when>
			
			<xsl:when test="mn:fmt-title">
				<xsl:variable name="fmt_title_section">
					<xsl:choose>
						<xsl:when test="$iala_is_manual and ancestor-or-self::mn:annex">
							<xsl:apply-templates select="mn:fmt-title//mn:span[@class = 'fmt-caption-delim'][mn:tab][1]/preceding-sibling::node()[not(self::mn:annotation)]" mode="update_xml_step1"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:copy-of select="mn:fmt-title//mn:span[@class = 'fmt-caption-delim'][mn:tab][1]/preceding-sibling::node()[not(self::mn:annotation)]"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:variable name="title_value">
					<xsl:value-of select="normalize-space($fmt_title_section)"/>
					<xsl:if test="normalize-space($fmt_title_section) = ''">
						<xsl:value-of select="mn:fmt-title/mn:tab[1]/preceding-sibling::node()"/>
					</xsl:if>
				</xsl:variable>
				<xsl:value-of select="$title_value"/>
				<xsl:if test="($iala_guide_family or $iala_is_standard) and normalize-space($title_value) != ''">
					<xsl:text>.</xsl:text>
				</xsl:if>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="mn:title/mn:tab[1]/preceding-sibling::node()"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="getReferencesNumber">
		<xsl:value-of select="count(ancestor::mn:metanorma/mn:sections/*[not(self::mn:references)]) + 
						count(preceding-sibling::mn:references[@normative = 'false']) + 1"/>
	</xsl:template>

<!-- 	<xsl:template name="getName">
		<xsl:choose>
			<xsl:when test="$iala_guide_family and self::mn:references[@normative = 'true']">References</xsl:when>
			<xsl:when test="$iala_guide_family and self::mn:references[not(@normative = 'true')]">Further reading</xsl:when>
			<xsl:when test="mn:fmt-title//mn:span[@class = 'fmt-caption-delim'][mn:tab]">
				<xsl:copy-of select="mn:fmt-title//mn:span[@class = 'fmt-caption-delim'][mn:tab][1]/following-sibling::node()"/>
			</xsl:when>
			<xsl:when test="mn:fmt-title/mn:tab">
				<xsl:copy-of select="mn:fmt-title/mn:tab[1]/following-sibling::node()"/>
			</xsl:when>
			<xsl:when test="mn:fmt-title">
				<xsl:copy-of select="mn:fmt-title/node()"/>
			</xsl:when>
			<xsl:when test="mn:title/mn:tab">
				<xsl:copy-of select="mn:title/mn:tab[1]/following-sibling::node()"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:copy-of select="mn:title/node()"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template> -->

	<!-- Published documents print reference entries as
			"[n] <document identifier> <title>"; the formattedref built by the
			presentation step carries the title only, so prepend the identifier. -->
	<xsl:template match="mn:bibitem/mn:formattedref[parent::mn:bibitem/mn:docidentifier[not(@scope)]][$iala_guide_family]" mode="update_xml_step1" priority="2">
		<mn:formattedref>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<!-- <xsl:value-of select="../mn:docidentifier[not(@scope)][1]"/> -->
			<xsl:variable name="docidentifier_bibliotag" select="../mn:docidentifier[@scope = 'biblio-tag']"/>
			<xsl:if test="not(starts-with(normalize-space(), $docidentifier_bibliotag)) and
			not(ancestor::mn:references[contains(normalize-space(mn:fmt-title), 'Further reading')])">
				<xsl:value-of select="$docidentifier_bibliotag"/>
				<xsl:text> </xsl:text>
			</xsl:if>
			<xsl:apply-templates select="node()" mode="update_xml_step1"/>
		</mn:formattedref>
	</xsl:template>

	<!-- ============================================================ -->
	<!-- ============================================================ -->

	<!-- keep ' — ' -->
		<!-- ============================================================ -->
	<!-- Model course part numbering model                            -->
	<!-- ============================================================ -->
	<!-- The published model courses print their "PART n - ..." dividers
			unnumbered and number the clauses beneath them restarting at 1
			(Part 1: 1..8; Part 2 modules: 1..5 with module-scoped 1.x
			sub-clauses). The clause below each part therefore drops the
			part segment of its number: "2.1" prints "1", "2.1.3.1" prints
			"1.3.1". Each part also starts its own page. -->
	<xsl:template match="mn:sections/mn:clause[starts-with(normalize-space(mn:title), 'Part')][$iala_is_model_course]" mode="update_xml_step1" priority="4">
		<mn:pagebreak from_source_xml="true"/>
		<mn:clause>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<xsl:apply-templates select="node()[not(self::mn:title)]" mode="update_xml_step1">
				<xsl:with-param name="iala_part_divider">true</xsl:with-param>
			</xsl:apply-templates>
		</mn:clause>
	</xsl:template>

	<!-- the part divider heading prints unnumbered: the label and the
			number delimiter are dropped, the title text is kept -->
	<xsl:template match="mn:fmt-title[mn:span[@class = 'fmt-caption-label']][$iala_is_model_course][count(ancestor::mn:clause[starts-with(normalize-space(mn:title), 'Part')]) = 1]" mode="update_xml_step1" priority="4">
		<xsl:param name="iala_part_divider"/>
		<xsl:if test="normalize-space($iala_part_divider) = 'true' and mn:span[@class = 'fmt-caption-delim']">
			<mn:fmt-title>
				<xsl:copy-of select="@*"/>
				<xsl:apply-templates select="mn:span[@class = 'fmt-caption-delim'][1]/following-sibling::node()" mode="update_xml_step1"/>
			</mn:fmt-title>
		</xsl:if>
		<xsl:if test="not(normalize-space($iala_part_divider) = 'true' and mn:span[@class = 'fmt-caption-delim'])">
			<!-- titles outside the part-divider path keep their label -->
			<xsl:copy>
				<xsl:apply-templates select="@*" mode="update_xml_step1"/>
				<xsl:apply-templates mode="update_xml_step1"/>
			</xsl:copy>
		</xsl:if>
		<xsl:if test="@depth = '2' or @depth = '3'">
			<mn:title-rule/>
		</xsl:if>
	</xsl:template>

	<!-- omit number before Module ... -->
	<xsl:template match="mn:fmt-title[@depth = 2 and mn:span[@class = 'fmt-caption-label'] and starts-with(normalize-space(mn:semx[@element = 'title']), 'Module ')][$iala_is_model_course]" mode="update_xml_step1" priority="4">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates select="mn:span[@class = 'fmt-caption-delim'][1]/following-sibling::node()" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>

	<xsl:template match="mn:fmt-title[@depth and starts-with(normalize-space(), 'Module ')]/text()[$iala_is_model_course]" priority="4">
		<xsl:choose>
			<xsl:when test="contains(normalize-space(), ':')">
				<fo:inline text-decoration="underline"><xsl:value-of select="substring-before(., ':')"/></fo:inline>
				<fo:inline padding-right="7.2mm">&#xa0;</fo:inline>
				<fo:inline text-decoration="underline"><xsl:value-of select="substring-after(., ':')"/></fo:inline>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="."/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>


	<!-- descendants of a part divider: drop the first number segment;
			the number is rewritten from the label text (the autonum semx
			markers are resolved before this pass, and match-pattern
			predicates with nested steps do not resolve in this pipeline) -->
	<xsl:template match="mn:span[@class = 'fmt-caption-label'][$iala_is_model_course]" mode="update_xml_step1" priority="5">
		<xsl:variable name="under_part" select="count(ancestor::mn:clause[starts-with(normalize-space(mn:title), 'Part')]) = 1"/>
		<xsl:variable name="own_clause_is_part" select="count(ancestor::mn:clause[starts-with(normalize-space(mn:title), 'Part')]) = count(ancestor::mn:clause) + count(ancestor::mn:definitions)"/>
		<xsl:choose>
			<xsl:when test="ancestor::mn:fmt-title[@depth = 2] and $under_part and not($own_clause_is_part) and contains(normalize-space(.), '.') and starts-with(normalize-space(following-sibling::mn:semx[@element = 'title']), 'Module ')">
				<!-- skip number before Module ... -->
			</xsl:when>
			<xsl:when test="$under_part and not($own_clause_is_part) and contains(normalize-space(.), '.')">
				<xsl:copy>
					<xsl:copy-of select="@*"/>
					<xsl:value-of select="substring-after(normalize-space(.), '.')"/>
					<xsl:if test="ancestor::mn:fmt-title[1]/@depth[. &gt;= 2]">
						 <!-- Add trailing dot for clause numbers -->
						<xsl:text>.</xsl:text>
					</xsl:if>
				</xsl:copy>
			</xsl:when>
			<xsl:otherwise>
				<xsl:copy>
					<xsl:copy-of select="@*"/>
					<xsl:apply-templates mode="update_xml_step1"/>
				</xsl:copy>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- same for the cross-reference labels of part descendants -->
	<xsl:template match="mn:fmt-xref-label[$iala_is_model_course]" mode="update_xml_step1" priority="4">
		<xsl:variable name="under_part" select="count(ancestor::mn:clause[starts-with(normalize-space(mn:title), 'Part')]) = 1"/>
		<xsl:variable name="own_clause_is_part" select="count(ancestor::mn:clause[starts-with(normalize-space(mn:title), 'Part')]) = count(ancestor::mn:clause) + count(ancestor::mn:definitions)"/>
		<xsl:choose>
			<xsl:when test="$under_part and not($own_clause_is_part) and contains(normalize-space(.), '.')">
				<xsl:copy>
					<xsl:copy-of select="@*"/>
					<xsl:copy-of select="mn:span[@class = 'fmt-element-name']"/>
					<xsl:text> </xsl:text>
					<xsl:variable name="num" select="normalize-space(substring-after(normalize-space(.), normalize-space(mn:span[@class = 'fmt-element-name'])))"/>
					<xsl:value-of select="substring-after($num, '.')"/>
				</xsl:copy>
			</xsl:when>
			<xsl:otherwise>
				<xsl:copy>
					<xsl:copy-of select="@*"/>
					<xsl:apply-templates mode="update_xml_step1"/>
				</xsl:copy>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- no Contents in Recommendations, Circular Letters, General Assembly Resolutions -->
	<xsl:template match="mn:clause[@type = 'toc'][$iala_is_recommendation or $iala_is_letter or $iala_is_resolution]" mode="contents" priority="3"/>

	<!-- the published model-course contents carry no Foreword entry -->
	<xsl:template match="mn:foreword[$iala_is_model_course]" mode="contents" priority="3"/>
	<!-- the published guide-family contents list no annex entries -->
	<!--<xsl:template match="mn:annex[$iala_guide_family]" mode="contents" priority="3"/> -->
	
	<!-- Only level 1 headings (i.e. Annex title (Head 1) and Appendix title (Head 1) are included for an annex or appendix in the TOC. -->
	<xsl:template match="mn:annex/*[$iala_guide_family]" mode="contents" priority="3"/>

	<xsl:template match="mn:clause[@type = 'report-title'][$iala_is_report]" priority="3"/>
	<xsl:template match="mn:clause[@type = 'report-title'][$iala_is_report]" mode="contents" priority="3"/>

	<!-- Landscape pages for wide tables                              -->
	<!-- ============================================================ -->
	<!-- Published IALA documents print wide tables on landscape pages.
			Inject source-level pagebreaks so the page-sequence splitting
			machinery of the base stylesheet rotates those tables onto
			their own landscape sequences.
			Each doctype family is tuned against its own published form:
			reports and manuals rotate 10+ column matrices, named
			Taxonomy / Competence tables, and 4+ column tables carrying at
			least two long-text cells (>= 120 chars) - unless in an annex,
			where only 6+ column tables rotate; the standards family
			(guidelines, model courses) rotates every 5+ column table and
			the named Summary / Taxonomy tables; the rescirc documents
			print no rotated tables. -->
	<xsl:template name="is_iala_wide_table">
		<xsl:param name="table"/>
		<xsl:variable name="cols">
			<xsl:choose>
				<xsl:when test="$table/mn:colgroup">
					<xsl:value-of select="count($table/mn:colgroup/mn:col)"/>
				</xsl:when>
				<xsl:otherwise>
					<!-- widest of the header row and the body rows -->
					<xsl:variable name="row_counts_">
						<r><xsl:value-of select="count($table/mn:thead/mn:tr[1]/*)"/></r>
						<xsl:for-each select="$table/mn:tbody/mn:tr">
							<r><xsl:value-of select="count(mn:th | mn:td)"/></r>
						</xsl:for-each>
					</xsl:variable>
					<xsl:for-each select="xalan:nodeset($row_counts_)/r">
						<xsl:sort select="." data-type="number" order="descending"/>
						<xsl:if test="position() = 1">
							<xsl:value-of select="."/>
						</xsl:if>
					</xsl:for-each>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:variable name="long_cells" select="count($table/mn:tbody//mn:td[string-length(normalize-space()) &gt;= 120] | $table/mn:tbody//mn:th[string-length(normalize-space()) &gt;= 120])"/>
		<xsl:variable name="name" select="normalize-space($table/mn:fmt-name)"/>
		<xsl:choose>
			<!-- rescirc documents and standards print no rotated tables -->
			<xsl:when test="$iala_is_rescirc or $iala_is_standard"/>
			<!-- reports and manuals: the published report/manual form -->
			<xsl:when test="$iala_is_report or $iala_is_manual">
				<xsl:if test="$cols &gt;= 10
						or contains($name, 'Taxonomy') or contains($name, 'Competence Table')
						or ($cols &gt;= 4 and $long_cells &gt;= 2 and (not($table/ancestor::mn:annex) or $cols &gt;= 6))">
					<xsl:text>true</xsl:text>
				</xsl:if>
			</xsl:when>
			<!-- the guide family (guidelines, model courses): the published
					guideline/model-course form. Recommendations were verified
					without rotation (the stdrec brand-era layout keeps every
					table portrait), and every other doctype defaults to none. -->
			<xsl:when test="$iala_guide_family">
				<xsl:if test="$cols &gt;= 5 or contains($name, 'Summary of') or contains($name, 'Taxonomy')">
					<xsl:text>true</xsl:text>
				</xsl:if>
			</xsl:when>
		</xsl:choose>
	</xsl:template>

	<xsl:template match="mn:table[not(ancestor::mn:table)][not(ancestor::mn:clause[@type = 'revision'])]" mode="update_xml_step1" priority="1">
		<xsl:variable name="wide">
			<xsl:call-template name="is_iala_wide_table">
				<xsl:with-param name="table" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<!-- when the table opens its annex, the annex-level template
				below has already rotated the page before the title -->
		<xsl:variable name="skip_leading_break" select="parent::mn:annex and not(preceding-sibling::*[not(self::mn:fmt-title | self::mn:title | self::mn:fmt-xref-label | self::mn:variant-title)])"/>
		<xsl:if test="normalize-space($wide) = 'true' and not($skip_leading_break)">
			<mn:pagebreak from_source_xml="true" orientation="landscape"/>
		</xsl:if>
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<xsl:if test="normalize-space($wide) = 'true'">
				<xsl:attribute name="landscape">true</xsl:attribute>
			</xsl:if>
			<xsl:apply-templates select="node()" mode="update_xml_step1"/>
		</xsl:copy>
		<xsl:variable name="next_tbl" select="following-sibling::mn:table[1]"/>
		<xsl:variable name="next_wide">
			<xsl:if test="$next_tbl">
				<xsl:call-template name="is_iala_wide_table">
					<xsl:with-param name="table" select="$next_tbl"/>
				</xsl:call-template>
			</xsl:if>
		</xsl:variable>
		<!-- published layout keeps legend paragraphs and small companion
				tables of a table run on the same landscape spread -->
		<xsl:variable name="next_wide_id" select="generate-id($next_tbl)"/>
		<xsl:variable name="between" select="following-sibling::*[generate-id(following-sibling::mn:table[1]) = $next_wide_id]"/>
		<xsl:variable name="keep_landscape_run" select="normalize-space($next_wide) = 'true' and not($between[not(self::mn:p or self::mn:note)])"/>
		<xsl:if test="normalize-space($wide) = 'true' and not($keep_landscape_run)">
			<mn:pagebreak from_source_xml="true" orientation="portrait"/>
		</xsl:if>
	</xsl:template>
	<!-- Annexes that open with a wide table start on the landscape
			page itself (title and table share it, as published). -->
	<xsl:template match="mn:annex" mode="update_xml_step1" priority="1">
		<xsl:variable name="first_tbl" select="mn:table[not(preceding-sibling::*[not(self::mn:fmt-title | self::mn:title | self::mn:fmt-xref-label | self::mn:variant-title)])][1]"/>
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<xsl:if test="$first_tbl">
				<xsl:variable name="wide">
					<xsl:call-template name="is_iala_wide_table">
						<xsl:with-param name="table" select="$first_tbl"/>
					</xsl:call-template>
				</xsl:variable>
				<xsl:if test="normalize-space($wide) = 'true'">
					<!-- the break rides inside the annex: the annex title shares
						the first landscape page with the table, as published -->
					<mn:pagebreak from_source_xml="true" orientation="landscape"/>
				</xsl:if>
			</xsl:if>
			<xsl:apply-templates select="node()" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>


	<!-- the published guide-family documents caption the named figures
			only; the auto-numbered figures (Annex C reference images) print
			no caption -->
	<xsl:template match="mn:figure/mn:fmt-name[$iala_guide_family and not(mn:semx[@element = 'name' or @element = 'title'])]" mode="update_xml_step1" priority="5">
		<!-- no caption, as published -->
	</xsl:template>

	<xsl:template match="mn:figure/mn:fmt-name/mn:span[@class = 'fmt-caption-delim']" mode="update_xml_step1" priority="4">
		<padding value="5mm"/>
	</xsl:template>
	
	<xsl:template match="mn:table/mn:fmt-name/mn:span[@class = 'fmt-caption-delim']" mode="update_xml_step1" priority="4">
		<padding value="5mm"/>
	</xsl:template>
	
	<!-- omit tab after section number for Annex Contents -->
	<xsl:template match="mn:clause[@type = 'annex-contents']/mn:fmt-title/mn:span[@class = 'fmt-caption-delim'][$iala_is_recommendation]" mode="update_xml_step1" priority="4"/>
	
	
	
	<!-- li/fmt-name -->
	<xsl:template match="mn:ol/mn:li/mn:fmt-name" priority="2" mode="update_xml_step1">
		<!-- rescirc lists take the computed position label (see mn:ol/mn:li) -->
		<xsl:if test="not($iala_is_rescirc)">
		<xsl:variable name="label_" select="normalize-space()"/>
		<xsl:variable name="label_last_char" select="substring($label_, string-length($label_), 1)"/>
		<!-- label without . or ) at the end -->
		<xsl:variable name="label">
			<xsl:choose>
				<xsl:when test="$label_last_char = '.' or $label_last_char = ')'">
					<xsl:value-of select="substring($label_, 1, string-length($label_) - 1)"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="$label_"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:attribute name="label"><xsl:value-of select="$label"/></xsl:attribute>
		<xsl:attribute name="full">true</xsl:attribute>
			</xsl:if>
	</xsl:template>
	
	<!-- ============================================================ -->
	<!-- ============================================================ -->

	<!-- <xsl:template match="mn:figure/mn:fmt-name/mn:span[@class = 'fmt-caption-delim']" priority="4">
		<fo:inline padding-right="5mm" role="SKIP"><xsl:value-of select="$zero_width_space"/></fo:inline>
	</xsl:template> -->
	<xsl:template name="refine_table-container-style"><?extend?>
		<xsl:variable name="in_annex" select="boolean(ancestor::mn:annex)"/>
		<xsl:variable name="n_cols_">
			<xsl:choose>
				<xsl:when test="mn:colgroup"><xsl:value-of select="count(mn:colgroup/mn:col)"/></xsl:when>
				<xsl:otherwise><xsl:value-of select="count(mn:thead/mn:tr[1]/*)"/></xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:attribute name="font-size">
			<xsl:choose>
				<!-- the 2021 report prints its gap/measure matrices at the
						10pt body size -->
				<xsl:when test="@landscape = 'true' and $iala_is_report">10pt</xsl:when>
				<!-- the 2017 manual prints the many-column annex radio tables
						one step below the body size and the few-column annex
						matrices (the ITU recommendations table) a further step
						down, and the wide body matrices (Tables 1-2) in
						miniature -->
				<xsl:when test="@landscape = 'true' and $iala_is_manual and $in_annex and $n_cols_ &gt;= 8">9.5pt</xsl:when>
				<xsl:when test="@landscape = 'true' and $iala_is_manual and $in_annex">9pt</xsl:when>
				<xsl:when test="@landscape = 'true' and $iala_is_manual">6pt</xsl:when>
				<xsl:otherwise>10pt</xsl:otherwise>
			</xsl:choose>
		</xsl:attribute>
	</xsl:template>

	<!-- ============================================================ -->
	<!-- Top-level lists and tables in clause-less documents          -->
	<!-- (resolutions, circular letters)                              -->
	<!-- ============================================================ -->
	<!-- The base wildcards also hijack top-level mn:p elements: the
	     clause-less paragraphs render through sections_node without any
	     paragraph styling (no p-style attributes, no refine_p-style). The
	     legacy and A1x assembly resolutions print their recitals with the
	     published leading and paragraph gap, so route those paragraphs
	     through the real paragraph template inside the same Sect wrapper. -->
	<xsl:template match="/*/mn:sections/mn:p[$iala_rescirc_legacy or $iala_rescirc_a1x] |
			mn:sections/mn:page_sequence/mn:p[$iala_rescirc_legacy or $iala_rescirc_a1x]" priority="3">
		<fo:block role="Sect">
			<xsl:call-template name="addTagElementT"/>
			<xsl:call-template name="paragraph"/>
		</fo:block>
	</xsl:template>

	<!-- ============================================================ -->
	<!-- Top-level lists and tables in clause-less documents (lists)  -->
	<!-- ============================================================ -->
	<!-- The base XSL's top-level wildcards (sections_node
	     match="/*/mn:sections/*", and match="mn:sections/mn:page_sequence/*[not(@top-level)]",
	     both priority 2) hijack top-level mn:ol / mn:ul / mn:table elements in
	     documents that carry no clauses (the FO pre-processing wraps each
	     sections child in a mn:page_sequence). Their children (fo:list-item,
	     fo:table-header) end up bare inside a fo:block, which FOP rejects
	     as a fatal validation error and the whole compile dies. Give them
	     priority-3 templates that render through the proper list / table
	     templates, wrapped in the same Sect block the wildcard would give.
	     Gated to the rescirc doctypes: the other families were verified
	     with the base wildcard rendering. -->
	<xsl:template match="/*/mn:sections/mn:ol[$iala_is_rescirc] | /*/mn:sections/mn:ul[$iala_is_rescirc] |
			/*/mn:sections/mn:page_sequence/mn:ol[$iala_is_rescirc] | /*/mn:sections/mn:page_sequence/mn:ul[$iala_is_rescirc]" priority="3">
		<fo:block role="Sect">
			<xsl:call-template name="setId"/>
			<xsl:call-template name="addTagElementT"/>
			<fo:block role="SKIP">
				<xsl:apply-templates select="." mode="list"/>
			</fo:block>
		</fo:block>
	</xsl:template>

	<xsl:template match="/*/mn:sections/mn:table[$iala_is_rescirc] |
			/*/mn:sections/mn:page_sequence/mn:table[$iala_is_rescirc]" priority="3">
		<!-- no setId here: the rendered fo:table keeps the element's id,
		     and a duplicate on the wrapper breaks FOP -->
		<fo:block role="Sect">
			<xsl:call-template name="addTagElementT"/>
			<xsl:call-template name="table"/>
		</fo:block>
	</xsl:template>

	<!-- ============================================================ -->
	<!-- Resolutions + circular letters: letterhead on page 1         -->
	<!-- ============================================================ -->
	<!-- The published PDFs open the letterhead block at the top of the
	     FIRST body page and flow the document content right below it on
	     the same page (no cover page-sequence, no Contents, no Foreword).
	     The first sections element carries the letterhead ahead of its
	     normal rendering. -->
	<xsl:template match="/*/mn:sections/mn:page_sequence/*[1][$iala_is_rescirc]" priority="4">
		<xsl:call-template name="rescirc_letterhead"/>
		<xsl:choose>
			<xsl:when test="self::mn:ol or self::mn:ul">
				<fo:block role="Sect">
					<xsl:call-template name="setId"/>
					<xsl:call-template name="addTagElementT"/>
					<fo:block role="SKIP">
						<xsl:apply-templates select="." mode="list"/>
					</fo:block>
				</fo:block>
			</xsl:when>
			<xsl:when test="self::mn:table">
				<!-- no setId: the fo:table keeps the element's id -->
				<fo:block role="Sect">
					<xsl:call-template name="addTagElementT"/>
					<xsl:call-template name="table"/>
				</fo:block>
			</xsl:when>
			<xsl:otherwise>
				<xsl:call-template name="sections_node"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- date as printed: 08 January 2025 (or January 2025 when the
	     bibdata date carries no day) -->
	<xsl:template name="rescirc_date">
		<xsl:if test="$iala_docdate != ''">
			<xsl:if test="substring($iala_docdate, 9, 2) != ''">
				<xsl:value-of select="substring($iala_docdate, 9, 2)"/>
				<xsl:text> </xsl:text>
			</xsl:if>
			<xsl:call-template name="getMonthByNum">
				<xsl:with-param name="num" select="substring($iala_docdate, 6, 2)"/>
			</xsl:call-template>
			<xsl:text> </xsl:text>
			<xsl:value-of select="substring($iala_docdate, 1, 4)"/>
		</xsl:if>
	</xsl:template>
	
	<xsl:template name="rescirc_adopted_date">
		<xsl:if test="$iala_adopted_date != ''">
			<xsl:if test="substring($iala_adopted_date, 9, 2) != ''">
				<xsl:value-of select="substring($iala_adopted_date, 9, 2)"/>
				<xsl:text> </xsl:text>
			</xsl:if>
			<xsl:call-template name="getMonthByNum">
				<xsl:with-param name="num" select="substring($iala_adopted_date, 6, 2)"/>
			</xsl:call-template>
			<xsl:text> </xsl:text>
			<xsl:value-of select="substring($iala_adopted_date, 1, 4)"/>
		</xsl:if>
	</xsl:template>

	<!-- language as printed: Original: English -->
	<xsl:template name="rescirc_lang_name">
		<xsl:choose>
			<xsl:when test="$iala_lang = 'en'">English</xsl:when>
			<xsl:when test="$iala_lang = 'fr'">French</xsl:when>
			<xsl:when test="$iala_lang = 'es'">Spanish</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="concat(translate(substring($iala_lang, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring($iala_lang, 2))"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="rescirc_letterhead">
		<xsl:choose>
			<xsl:when test="$iala_is_letter">
				<!-- Circular letter: the letterhead logo rides the page-first
				     header region (see insertHeader); the flow opens with the
				     letter number (bold, right-aligned) and the date, as
				     printed -->
				<fo:block-container margin-left="114mm" role="SKIP">
					<fo:block-container margin-left="0mm" role="SKIP" text-align="center">
						<fo:block font-weight="bold" margin-top="6.5mm">
							<xsl:text>Circular Letter </xsl:text>
							<xsl:value-of select="$iala_docidentifier"/>
						</fo:block>
						<fo:block margin-top="4mm" margin-right="-2mm">
							<xsl:call-template name="rescirc_date"/>
						</fo:block>
					</fo:block-container>
				</fo:block-container>
				
				<fo:block font-size="0pt" margin-bottom="10mm">&#xa0;</fo:block>
			</xsl:when>
			<xsl:when test="starts-with($iala_docidentifier, 'GA')">
				<!-- GA resolutions: docidentifier top left, language top
				     right, centered logo, assembly / document block, rule,
				     centered resolution line and title -->

				<!-- Example: GA01/Res.12 -->
				<fo:block font-size="11pt"><xsl:value-of select="$iala_docid_slash"/></fo:block>
				<!-- Example: EN -->
				<fo:block text-align="right" font-size="14pt" color="{$color_primary_resolution}" text-transform="uppercase"><xsl:value-of select="$iala_lang"/></fo:block>
				
				<fo:block text-align="center" margin-top="0mm">
					<fo:instream-foreign-object content-width="28.5mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
						<xsl:copy-of select="$IALA-Logo-full"/>
					</fo:instream-foreign-object>
				</fo:block>
				<!-- horizontal rule -->
				<fo:block margin-top="2mm" margin-bottom="3mm">
					<fo:leader leader-pattern="rule" leader-length="100%" color="{$color_corporate_blue}" rule-thickness="0.75pt"/>
				</fo:block>
				<xsl:variable name="color_header">rgb(36, 64, 97)</xsl:variable>
				<fo:table table-layout="fixed" width="100%" role="SKIP" font-size="12pt" line-height="1.23" color="{$color_header}">
					<fo:table-column column-width="50%"/>
					<fo:table-column column-width="50%"/>
					<fo:table-body role="SKIP">
						<fo:table-row role="SKIP">
							<fo:table-cell role="SKIP" padding-left="1mm">
								<fo:block><xsl:value-of select="$iala_ga_ordinal"/><fo:inline vertical-align="top" font-size="67%"><xsl:value-of select="$iala_ga_ordinal_suffix"/></fo:inline> General Assembly</fo:block>
								<fo:block>International Organization</fo:block>
								<fo:block>for Marine Aids to Navigation</fo:block>
							</fo:table-cell>
							<fo:table-cell role="SKIP" text-align="right" padding-right="1mm">
								<fo:block><xsl:value-of select="$iala_docid_slash"/></fo:block>
								<fo:block><xsl:call-template name="rescirc_date"/></fo:block>
								<fo:block>Original: <xsl:call-template name="rescirc_lang_name"/></fo:block>
							</fo:table-cell>
						</fo:table-row>
					</fo:table-body>
				</fo:table>
				
				<fo:block text-align="center" font-weight="bold" font-size="12pt" margin-top="15mm" color="{$color_header}" role="SKIP">
					<fo:block margin-bottom="12pt">
						<xsl:text>Resolution </xsl:text>
						<xsl:value-of select="$iala_docidentifier"/>
					</fo:block>
					<!-- <fo:block role="SKIP"><fo:wrapper role="artifact">&#xa0;</fo:wrapper></fo:block> -->
					<fo:block>
						<xsl:text>Adopted on </xsl:text>
						<xsl:call-template name="rescirc_adopted_date"/>
						<xsl:variable name="adopted_comment" select="normalize-space(/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:adopted-comment)"/>
						<xsl:if test="$adopted_comment != ''">
							<xsl:value-of select="concat(' (', $adopted_comment, ')')"/>
						</xsl:if>
					</fo:block>
				</fo:block>
				<fo:block text-align="center" font-weight="bold" font-size="12pt" margin-top="12pt" margin-bottom="7mm" text-transform="uppercase" color="rgb(0, 112, 192)">
					<xsl:value-of select="$iala_title_en"/>
				</fo:block>
			</xsl:when>
			<xsl:otherwise>
				<xsl:choose>
					<xsl:when test="number($iala_year) &lt; 2016">
						<!-- Legacy assembly resolutions (A12 era): logo left,
						     association name block right, resolution and
						     adoption lines, then the title. FOP collapses a
						     leading table margin, so the printed offset rides
						     a spacer block -->
						<fo:block-container margin-right="-10mm">
							<fo:block-container margin-right="0mm">
								<fo:table table-layout="fixed" width="100%" role="SKIP">
									<fo:table-column column-width="proportional-column-width(72)"/>
									<fo:table-column column-width="proportional-column-width(90)"/>
									<fo:table-body role="SKIP">
										<fo:table-row role="SKIP">
											<fo:table-cell role="SKIP">
												<fo:block text-align="left">
													<fo:external-graphic src="{translate(normalize-space($IALA-AISM-Logo),' ', '')}" content-width="25mm" fox:placement="Block" fox:alt-text="IALA AISM Logo"/>
												</fo:block>
											</fo:table-cell>
											<fo:table-cell role="SKIP"  color="{$color_primary_resolution}" font-size="11pt">
												<fo:block text-align="justify" text-align-last="justify" font-family="Century Gothic" font-size="10pt" margin-top="1mm">
													<fo:inline font-weight="bold" font-size="11pt">IALA &#8212; AISM</fo:inline><xsl:text> (International Association of Marine</xsl:text>
													<xsl:value-of select="$linebreak"/>
													<xsl:text>Aids to Navigation and Lighthouse Authorities</xsl:text>
													<xsl:value-of select="$linebreak"/>
													<fo:inline font-style="italic">Association Internationale de Signalisation Maritime</fo:inline><xsl:text>)</xsl:text>
												</fo:block>
											</fo:table-cell>
										</fo:table-row>
									</fo:table-body>
								</fo:table>
							</fo:block-container>
						</fo:block-container>
						
						
						<fo:block text-align="right" margin-top="5.5mm" font-size="12pt" role="SKIP">
							<fo:block font-weight="bold">
								<xsl:text>IALA General Assembly </xsl:text>
								<fo:inline font-size="14pt">
									<xsl:text>Resolution </xsl:text>
								<!-- the A12-era print sets the session-less resolution
										 index: A12-01 prints as A.01 -->
									<xsl:value-of select="concat(substring($iala_docidentifier, 1, 1), '.', substring-after($iala_docidentifier, '-'))"/>
								</fo:inline>
							</fo:block>
							<fo:block>
								<xsl:text>Adopted on </xsl:text>
								<xsl:call-template name="rescirc_adopted_date"/>
							</fo:block>
						</fo:block>
						
						<fo:block font-weight="bold" font-size="12pt" text-transform="uppercase" color="black" margin-top="14mm" margin-bottom="5mm">
							<xsl:value-of select="$iala_title_en"/>
						</fo:block>
					</xsl:when>
					<xsl:otherwise>
						<!-- A1x assembly resolutions (A13): docidentifier
						     top right, centered logo, then the body -->
						<fo:block text-align="right" font-size="11pt" margin-right="-2mm">
							<xsl:text>Resolution </xsl:text>
							<xsl:value-of select="$iala_docidentifier"/>
						</fo:block>
						<fo:block text-align="center" margin-top="1mm">
							<fo:instream-foreign-object content-width="45mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
								<xsl:copy-of select="$IALA-Logo-full"/>
							</fo:instream-foreign-object>
						</fo:block>
						<fo:block font-size="0pt" margin-bottom="1mm">&#xa0;</fo:block>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="refine_table-header-row-style"><?extend?>
		<xsl:attribute name="background-color">transparent</xsl:attribute>
		<xsl:attribute name="color"><xsl:value-of select="$color_corporate_blue"/></xsl:attribute>
		<xsl:if test="$iala_is_model_course">
			<xsl:attribute name="color"><xsl:value-of select="$color_primary_model_course"/></xsl:attribute>
		</xsl:if>
	</xsl:template>
	
	<xsl:template name="refine_table-header-cell-style"><?extend?>
		<xsl:attribute name="padding-left">4mm</xsl:attribute>
		<xsl:if test="ancestor::mn:table[@landscape = 'true'] and ($iala_is_report or $iala_is_manual)">
			<xsl:attribute name="padding-left">2mm</xsl:attribute>
			<xsl:attribute name="padding-right">2mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$iala_rescirc_a1x">
			<xsl:attribute name="padding-left">0mm</xsl:attribute>
			<xsl:attribute name="padding-right">0mm</xsl:attribute>
			<xsl:attribute name="padding-top">3mm</xsl:attribute>
			<xsl:attribute name="padding-bottom">3mm</xsl:attribute>
			<xsl:attribute name="font-size">16pt</xsl:attribute>
			<!-- the printed French column wraps the resolution header after
					"de": under the substituted Carlito metrics the wrap
					reproduces with a small size lift on the French cell -->

		</xsl:if>
	</xsl:template>
	
	<xsl:template name="refine_table-body-row-style"><?extend?>
		<!-- @type added in <xsl:template match="mn:table" mode="document_revision"> -->
		<xsl:if test="ancestor::mn:table[@type = 'revision']">
			<!--not 15mm, because there are padding-top and padding-bottom -->
			<xsl:attribute name="min-height">12mm</xsl:attribute>
		</xsl:if>
		<!-- Published standards print roomy table rows (~13mm); the generated
			ones were text-height, squeezing sections 7-8 onto the previous page -->
		<xsl:if test="$iala_is_standard and not(ancestor::mn:table[@type = 'revision'])">
			<xsl:attribute name="min-height">12mm</xsl:attribute>
		</xsl:if>
		<!-- The published G1195 spreads its landscape Annex A descriptors over
			five pages at roughly half a page per element row; the generated
			rows were text-height and packed the table tighter -->
		<xsl:if test="$iala_guide_family and ancestor::mn:annex and ancestor::mn:table[@landscape = 'true'] and not(ancestor::mn:table[@type = 'revision'])">
			<xsl:attribute name="min-height">38mm</xsl:attribute>
		</xsl:if>
		<!-- The document history table never splits: it moves whole to the
			next page, leaving the clause heading at the bottom of the previous
			one (S1060 published layout) -->
		<xsl:if test="$iala_is_standard and ancestor::mn:table[ancestor::mn:clause[mn:fmt-title[contains(translate(normalize-space(.), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), 'document history')]]]">
			<xsl:attribute name="keep-with-next">always</xsl:attribute>
		</xsl:if>
		
		<xsl:if test="$iala_rescirc_a1x">
			<xsl:attribute name="min-height">0mm</xsl:attribute>
		</xsl:if>
		
	</xsl:template>
	
	<xsl:template name="refine_table-cell-style"><?extend?>
		<xsl:attribute name="padding-left">4mm</xsl:attribute>
		<xsl:attribute name="display-align">center</xsl:attribute>
		<xsl:if test="$iala_guide_family and not(ancestor::mn:table[@landscape = 'true'])">
			<!-- the published guide-family body tables set compact cells
				(the Annex D assessment matrix spreads over four pages) -->
			<xsl:if test="not(ancestor::mn:clause[@type = 'revision'])">
				<xsl:attribute name="padding-left">2.5mm</xsl:attribute>
				<xsl:attribute name="padding-right">1.5mm</xsl:attribute>
				<xsl:attribute name="padding-top">0.5mm</xsl:attribute>
				<xsl:attribute name="padding-bottom">0.5mm</xsl:attribute>
				<xsl:attribute name="font-size">9pt</xsl:attribute>
			</xsl:if>
			<xsl:attribute name="line-height">1.12</xsl:attribute>
		</xsl:if>
		<xsl:if test="ancestor::mn:table[@landscape = 'true'] and ($iala_is_report or $iala_is_manual)">
			<xsl:attribute name="padding-left">2mm</xsl:attribute>
			<xsl:attribute name="padding-right">2mm</xsl:attribute>
			<xsl:attribute name="padding-top">1.25mm</xsl:attribute>
			<xsl:attribute name="padding-bottom">1.25mm</xsl:attribute>
			<xsl:choose>
				<!-- the manual's dense radio matrices print tight leading;
						the report's gap/measure tables keep the house
						line-height of the published 2021 PDF -->
				<xsl:when test="$iala_is_manual"><xsl:attribute name="line-height">1.15</xsl:attribute></xsl:when>
				<xsl:otherwise><xsl:attribute name="line-height">1.2</xsl:attribute></xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<!-- Published standards print roomy rows (~13mm) with the cell content
			centred; padding (not row min-height, unsupported by FOP here)
			reproduces the height and pushes the late sections to their own page -->
		<xsl:if test="$iala_is_standard and not(ancestor::mn:table[@type = 'revision'])">
			<xsl:attribute name="padding-top">3.2mm</xsl:attribute>
			<xsl:attribute name="padding-bottom">3.2mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$iala_rescirc_a1x">
			<xsl:attribute name="padding-left">0mm</xsl:attribute>
			<xsl:attribute name="padding-right">0mm</xsl:attribute>
			<xsl:attribute name="padding-top">2.2mm</xsl:attribute>
			<xsl:attribute name="padding-bottom">2.2mm</xsl:attribute>
			<xsl:attribute name="border">none</xsl:attribute>
			<xsl:if test="following-sibling::mn:td">
				<xsl:attribute name="border-right">0.2pt solid black</xsl:attribute>
				<xsl:attribute name="padding-right">1mm</xsl:attribute>
			</xsl:if>
			<xsl:if test="preceding-sibling::mn:td">
				<xsl:attribute name="padding-left">2mm</xsl:attribute>
			</xsl:if>
			<xsl:variable name="a13_row" select="count(parent::mn:tr/preceding-sibling::mn:tr) + 1 + count(ancestor::mn:tbody[1]/preceding-sibling::mn:thead[1]/mn:tr)"/>
			<xsl:attribute name="font-size">
				<xsl:choose>
					<xsl:when test="$a13_row = 1 or $a13_row = 3">18pt</xsl:when>
					<xsl:when test="$a13_row = 2 or $a13_row = 4">16pt</xsl:when>
					<xsl:when test="$a13_row = 5 or $a13_row = 4">14pt</xsl:when>
					<xsl:otherwise>11pt</xsl:otherwise>
				</xsl:choose>
			</xsl:attribute>
			<xsl:if test="$a13_row &lt;= 3">
				<xsl:attribute name="color"><xsl:value-of select="$color_corporate_blue"/></xsl:attribute>
				<xsl:attribute name="padding-top">0mm</xsl:attribute>
				<xsl:attribute name="padding-bottom">0mm</xsl:attribute>
			</xsl:if>
			<xsl:if test="$a13_row = 4">
				<xsl:attribute name="padding-top">3mm</xsl:attribute>
				<xsl:attribute name="padding-bottom">0mm</xsl:attribute>
			</xsl:if>
			<xsl:if test="$a13_row = 5">
				<xsl:attribute name="padding-top">0mm</xsl:attribute>
			</xsl:if>
		</xsl:if>
		<!-- the letter membership tables print compact: tight rows on a
			trimmed table width -->
		<xsl:if test="$iala_is_letter">
			<xsl:attribute name="padding-top">0.2mm</xsl:attribute>
			<xsl:attribute name="padding-bottom">0.2mm</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<!-- Published table refinements: border arrays from the markup, plus
			the rescirc table widths -->
	<xsl:template name="refine_table-style">
		<xsl:param name="margin-side"/>
		<xsl:call-template name="setBordersTableArray"/>
		<xsl:call-template name="setNoBordersForTableList"/>
		<!-- the letter membership tables print trimmed, not full measure -->
		<xsl:if test="$iala_is_letter">
			<xsl:attribute name="width">66%</xsl:attribute>
		</xsl:if>
		<!-- the A1x bilingual resolutions print the facing columns without
			the grid -->
		<xsl:if test="$iala_rescirc_a1x">
			<xsl:attribute name="border">none</xsl:attribute>
		</xsl:if>
	</xsl:template>
	
	<xsl:template name="refine_table-cell-style"><?extend?>
		<xsl:if test="$iala_is_model_course">
			<xsl:if test="ancestor::mn:table[1]/@plain = 'true'">
				<xsl:attribute name="font-size">11pt</xsl:attribute>
				<xsl:attribute name="padding-left">0mm</xsl:attribute>
			</xsl:if>
		</xsl:if>
	</xsl:template>

	<!-- Column widths: the base derives proportional widths from the
			longest word in each column, which starves the leading text
			column of wide tables. On landscape tables give the first
			column double weight, as in the published documents. -->
	<xsl:template name="insertTableColumnWidth">
		<xsl:param name="colwidths"/>
		<xsl:variable name="is_landscape_table" select="boolean(self::mn:table[@landscape = 'true'] or ancestor-or-self::mn:table[@landscape = 'true'])"/>
		<xsl:variable name="n_cols" select="count(xalan:nodeset($colwidths)//column)"/>
		<xsl:for-each select="xalan:nodeset($colwidths)//column">
			<xsl:choose>
				<!-- the letter membership tables print the label column at
						double weight over three equal rate columns -->
				<xsl:when test="$iala_is_letter">
					<xsl:choose>
						<xsl:when test="position() = 1">
							<fo:table-column column-width="proportional-column-width(2.4)"/>
						</xsl:when>
						<xsl:otherwise>
							<fo:table-column column-width="proportional-column-width(1)"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:when>
				<!-- on the manuals' many-column landscape tables the precomputed
						portrait proportions starve the leading column; equal
						shares reproduce the published layout. Tables with fewer
						columns (the four-column ITU recommendations matrix) print
						pronounced unequal columns and keep the computed
						proportions -->
				<xsl:when test="$is_landscape_table and $iala_is_manual and $n_cols &gt;= 8">
					<fo:table-column column-width="proportional-column-width(20)"/>
				</xsl:when>
				<xsl:when test=". = 1 or . = 0">
					<fo:table-column column-width="proportional-column-width(2)"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:variable name="divider">
						<xsl:value-of select="@divider"/>
						<xsl:if test="not(@divider)">1</xsl:if>
					</xsl:variable>
					<xsl:variable name="w" select="round(. div $divider)"/>
					<fo:table-column column-width="proportional-column-width({$w})"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>

	<xsl:variable name="ul_labels_">
		<!-- only styles are using -->
		<!-- labes render from XML -->
		<label level="1" font-size="120%" line-height="100%">•</label><!-- font-size="150%"   line-height="80%"-->
		<label level="2" font-size="120%" line-height="100%">•</label><!-- font-size="150%" line-height="80%" -->
		<label level="3" font-size="80%" line-height="130%">&#x25CB;</label><!-- white circle -->
	</xsl:variable>

	<xsl:template name="refine_list-item-label-style"><?extend?>
		<xsl:if test="parent::mn:ul">
			<xsl:attribute name="color">
				<xsl:choose>
					<xsl:when test="@label = '&#x25CB;'">black</xsl:when>
					<xsl:when test="$iala_is_manual and ancestor::mn:clause/mn:fmt-title[normalize-space() = 'Abstract']">
						<xsl:value-of select="$color_primary_recommendation"/>
					</xsl:when>
					<xsl:when test="parent::mn:ul/parent::mn:li/@label = '&#x2022;'">
						<xsl:value-of select="$color_primary_guideline_50"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="$color_corporate_blue"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:attribute>
			<!-- the printed letter bullets sit on the text line: the 120%
			     bullet keeps its size but stops inflating the line pitch -->
			<xsl:if test="$iala_is_letter">
				<xsl:attribute name="line-height">100%</xsl:attribute>
			</xsl:if>
		</xsl:if>
		<xsl:if test="parent::mn:ol">
			<xsl:if test="$iala_is_model_course and not(ancestor::mn:clause[@type = 'revision']) and not(ancestor::mn:table)">
				<xsl:attribute name="line-height">1.5</xsl:attribute>
			</xsl:if>
		</xsl:if>
	</xsl:template>

	<!-- published resolutions and circular letters print the operative
	     lists with the period label ("1."), taken verbatim from the item
	     position (the base would append the parenthesis form) -->
	<xsl:template name="refine_list-style">
		<xsl:if test="$iala_rescirc_legacy and self::mn:ol">
			<xsl:attribute name="margin-left">6.35mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="($iala_guide_family or $iala_is_recommendation) and self::mn:ul">
			<xsl:attribute name="provisional-distance-between-starts">7mm</xsl:attribute>
			<xsl:if test="not(ancestor::mn:ol)">
				<xsl:attribute name="margin-left">6.35mm</xsl:attribute>
			</xsl:if>
		</xsl:if>
		<xsl:if test="$iala_is_recommendation and
				ancestor::mn:clause[mn:fmt-title[normalize-space(.) = 'The Council']]">
			<xsl:attribute name="provisional-distance-between-starts">9.5mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="following-sibling::*[1][self::mn:p]">
			<xsl:attribute name="space-after">12pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$iala_is_letter">
			<xsl:attribute name="margin-left">6mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$iala_is_manual and ancestor::mn:clause/mn:fmt-title[normalize-space() = 'Abstract']">
			<xsl:attribute name="margin-left">12mm</xsl:attribute>
			<xsl:attribute name="space-after">6pt</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<!-- Published recital lists run a slightly wider item gap (the base
			list-item style is tighter); table cells keep the base zero. The
			resolutions and letters carry their own item rhythm (the legacy
			operative list keeps a full blank line between items; the letter
			bullet lists print set solid), and the final membership list of a
			letter keeps its last two items bound so the printed page break
			inside the list reproduces. -->
	<xsl:template name="refine_list-item-style">
		<xsl:if test="$iala_guide_family and parent::mn:ol">
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="($iala_guide_family or $iala_is_recommendation) and parent::mn:ul">
			<xsl:if test="not(preceding-sibling::mn:li)">
				<xsl:attribute name="margin-top">7pt</xsl:attribute>
			</xsl:if>
			<xsl:attribute name="margin-bottom">7pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="ancestor::mn:table">
			<xsl:attribute name="margin-bottom">0pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="ancestor::mn:clause[mn:fmt-title[normalize-space(.) = 'The Council']][$iala_is_recommendation]">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$iala_rescirc_legacy and parent::mn:ol">
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$iala_is_letter and parent::mn:ul">
			<xsl:attribute name="margin-bottom">0pt</xsl:attribute>
			<!-- the printed page break falls inside the closing membership
					list: bind its last two items so the list splits after its
					first item, as printed -->
			<xsl:if test="count(following-sibling::mn:li) &lt;= 1">
				<xsl:attribute name="keep-with-previous">always</xsl:attribute>
			</xsl:if>
		</xsl:if>
	</xsl:template>

	<!-- rescirc operative items carry the computed period label on the li,
	     printed verbatim by the base getListItemFormat via @full -->
	<xsl:template match="mn:ol/mn:li" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:copy-of select="@*[not(name() = 'label' or name() = 'full')]"/>
			<xsl:if test="$iala_is_rescirc">
				<xsl:attribute name="label">
					<xsl:value-of select="concat(string(count(preceding-sibling::mn:li) + 1), '.')"/>
				</xsl:attribute>
				<xsl:attribute name="full">true</xsl:attribute>
			</xsl:if>
			<xsl:apply-templates select="node()" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>

	<xsl:attribute-set name="quote-container-style">
		<xsl:attribute name="margin-right">0mm</xsl:attribute>
	</xsl:attribute-set>
	
	<xsl:template name="refine_quote-container-style"><?extend?>
		<xsl:variable name="count_ancestor_lists" select="count(ancestor::mn:ul) + count(ancestor::mn:ol)"/>
		<xsl:variable name="provisional_distance_between_starts_">
			<attributes xsl:use-attribute-sets="list-style">
				<xsl:call-template name="refine_list-style_provisional-distance-between-starts"/>
			</attributes>
		</xsl:variable>
		<xsl:variable name="provisional_distance_between_starts__" select="substring-before(normalize-space(xalan:nodeset($provisional_distance_between_starts_)/attributes/@provisional-distance-between-starts), 'mm')"/>
		<xsl:variable name="provisional_distance_between_starts">
			<xsl:value-of select="$provisional_distance_between_starts__"/>
			<xsl:if test="$provisional_distance_between_starts__ = ''">0</xsl:if>
		</xsl:variable>
		<xsl:variable name="provisional_distance_between_starts_value" select="number(normalize-space($provisional_distance_between_starts))"/>
		<xsl:variable name="margin_left" select="$provisional_distance_between_starts_value + 6 * $count_ancestor_lists"/>
		<xsl:attribute name="margin-left"><xsl:value-of select="$margin_left"/>mm</xsl:attribute>
		<xsl:if test="$iala_is_letter">
			<xsl:attribute name="margin-left">0mm</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<xsl:template name="refine_bibliography-title-style"><?extend?>
		<xsl:attribute name="text-align">left</xsl:attribute>
		<xsl:attribute name="margin-bottom">10pt</xsl:attribute>
	</xsl:template>

	<xsl:template name="refine_bibitem-normative-list-style"><?extend?>
		<xsl:attribute name="provisional-distance-between-starts">
			<xsl:choose>
				<xsl:when test="ancestor::mn:references[contains(normalize-space(mn:fmt-title), 'Further reading')]">6mm</xsl:when>
				<xsl:when test="string-length($docidentifier) = 0">0mm</xsl:when>
				<xsl:when test="string-length($docidentifier) &gt; 19">46.5mm</xsl:when>
				<xsl:when test="string-length($docidentifier) &gt; 10">37mm</xsl:when>
				<xsl:otherwise>9.5mm</xsl:otherwise>
			</xsl:choose>
		</xsl:attribute>
	</xsl:template>

	<xsl:template name="insertHeaderFooter">
		<xsl:param name="orientation"/>
		
		<xsl:call-template name="insertHeader">
			<xsl:with-param name="orientation" select="$orientation"/>
		</xsl:call-template>
		
		<xsl:call-template name="insertFooter"/>
	</xsl:template>

	<xsl:template name="insertHeader">
		<xsl:choose>
			<xsl:when test="$iala_is_annex">
				<fo:static-content flow-name="header" role="artifact">
					<fo:block text-align="right" margin-top="11mm" margin-right="17mm" font-size="0pt">
						<fo:instream-foreign-object content-width="13mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
							<xsl:copy-of select="$IALA-Logo-full"/>
						</fo:instream-foreign-object>
					</fo:block>
				</fo:static-content>
			</xsl:when>
			<xsl:when test="$iala_is_letter">
				<!-- Circular letters: page 1 rides the printed letterhead logo
				     (big, centred, high on the sheet) in the header-first
				     region of the page-first master; the continuation pages
				     keep the small right-hand logo of the published template -->
				<fo:static-content flow-name="header-first" role="artifact">
					<fo:block text-align="center" margin-left="-6mm" margin-top="3mm" font-size="0pt">
						<fo:instream-foreign-object content-width="47mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
							<xsl:copy-of select="$IALA-Logo-full"/>
						</fo:instream-foreign-object>
					</fo:block>
				</fo:static-content>
				<fo:static-content flow-name="header" role="artifact">
					<fo:block text-align="right" margin-top="6mm" margin-right="-1.5mm" font-size="0pt">
						<xsl:if test="xalan:nodeset($IALA-Logo)/*">
							<fo:instream-foreign-object content-width="15mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
								<xsl:copy-of select="$IALA-Logo"/>
							</fo:instream-foreign-object>
						</xsl:if>
					</fo:block>
				</fo:static-content>
			</xsl:when>
			<xsl:when test="$iala_is_resolution and starts-with($iala_docidentifier, 'GA') and mn:annex">
				<fo:static-content flow-name="header-odd" role="artifact">
					<fo:block-container absolute-position="fixed" left="10mm" top="9mm">
						<fo:block>
							<xsl:if test="xalan:nodeset($IALA-Logo)/*">
								<fo:instream-foreign-object content-width="9.5mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
									<xsl:copy-of select="$IALA-Logo"/>
								</fo:instream-foreign-object>
							</xsl:if>
						</fo:block>
					</fo:block-container>
					<fo:block-container height="100%" font-size="11pt">
						<fo:block padding-top="12.5mm" text-align="right">
							<xsl:value-of select="$iala_docid_slash"/>
							<xsl:value-of select="$linebreak"/>
							<fo:inline>Annex, page <fo:page-number /></fo:inline>
						</fo:block>
					</fo:block-container>
				</fo:static-content>
				<fo:static-content flow-name="header-even" role="artifact">
					<fo:block-container absolute-position="fixed" left="195mm" top="3mm">
						<fo:block>
							<xsl:if test="xalan:nodeset($IALA-Logo)/*">
								<fo:instream-foreign-object content-width="9.5mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
									<xsl:copy-of select="$IALA-Logo"/>
								</fo:instream-foreign-object>
							</xsl:if>
						</fo:block>
					</fo:block-container>
					<fo:block-container height="100%" font-size="11pt">
						<fo:block padding-top="12.5mm" text-align="right">
							<xsl:value-of select="$iala_docid_slash"/>
							<xsl:value-of select="$linebreak"/>
							<fo:inline>Annex, page <fo:page-number /></fo:inline>
						</fo:block>
					</fo:block-container>
				</fo:static-content>
			</xsl:when>
			<xsl:when test="$iala_is_rescirc">
				<!-- the published resolutions carry no running header: the
				     letterhead logo rides the first body page in the flow -->
				<fo:static-content flow-name="header" role="artifact">
					<fo:block font-size="0pt" role="SKIP"><fo:wrapper role="artifact">&#xa0;</fo:wrapper></fo:block>
				</fo:static-content>
			</xsl:when>
			<xsl:when test="$iala_is_information_paper">
				<fo:static-content flow-name="header" role="artifact">
					<fo:block-container margin-left="5mm" margin-right="4mm">
						<fo:block-container margin-left="0mm" margin-right="0mm">
							<fo:block-container font-size="12pt" border-bottom="0.2pt solid black" margin-top="13mm">
								<fo:block text-align="center" line-height="1.14">
									<xsl:text>Information Paper</xsl:text>
									<xsl:text> &#8211; </xsl:text>
									<xsl:value-of select="normalize-space(/mn:metanorma/mn:bibdata/mn:title[@type = 'main' and (@language = 'en' or normalize-space(@language) = '')][1])"/>
									<xsl:value-of select="$linebreak"/>
									<xsl:call-template name="convertDate">
										<xsl:with-param name="date" select="/mn:metanorma/mn:bibdata/mn:date[@type = 'published']/mn:on"/>
									</xsl:call-template>
								</fo:block>
							</fo:block-container>
						</fo:block-container>
					</fo:block-container>
				</fo:static-content>
			</xsl:when>
			<xsl:when test="$iala_is_report"><!-- no header --></xsl:when>
			<xsl:otherwise>
				<fo:static-content flow-name="header" role="artifact">
					<fo:block text-align="right" margin-top="7.5mm" margin-right="-4.5mm" font-size="0pt">
						<xsl:if test="$iala_is_standard">
							<xsl:attribute name="margin-right">-1mm</xsl:attribute>
						</xsl:if>
						<xsl:if test="xalan:nodeset($IALA-Logo)/*">
							<fo:instream-foreign-object content-width="7.25mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
								<xsl:if test="$iala_is_manual">
									<xsl:attribute name="content-width">10mm</xsl:attribute>
								</xsl:if>
								<xsl:copy-of select="$IALA-Logo"/>
							</fo:instream-foreign-object>
						</xsl:if>
					</fo:block>
				</fo:static-content>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="insertFooter">
		<xsl:choose>
			<xsl:when test="$iala_is_annex">
				<fo:static-content flow-name="footer" role="artifact">
					<fo:block text-align="center" font-size="10pt" color="rgb(8, 55, 75)" margin-top="5mm">
						<xsl:text>Page </xsl:text>
						<fo:inline font-weight="bold"><fo:page-number /></fo:inline>
						<xsl:text> of </xsl:text>
						<xsl:variable name="num" select="number(java:org.metanorma.fop.global.Variables.getVariable('num'))"/>
						<fo:inline font-weight="bold"><fo:page-number-citation ref-id="lastBlock{$num}"/></fo:inline>
					</fo:block>
				</fo:static-content>
			</xsl:when>
			
			<xsl:when test="$iala_is_letter">
				<fo:static-content flow-name="footer" role="artifact">
					<fo:block-container margin-top="7mm" margin-left="3mm">
						<fo:block-container margin-left="0mm">
							<fo:block margin-top="4mm">
								<xsl:call-template name="insertFooterText_var1"/>
							</fo:block>
						</fo:block-container>
					</fo:block-container>
				</fo:static-content>
			</xsl:when>
			<xsl:when test="$iala_is_rescirc and number($iala_year) &lt; 2016">
				<fo:static-content flow-name="footer" role="artifact">
					<!-- the legacy (A12-era) print sets the association address
					     block in 10pt Century Gothic: right-aligned first line,
					     centred address lines, no rule above -->
					<fo:block-container font-family="Century Gothic" font-size="10pt" margin-top="6mm" line-height="1.25" text-align="right" color="{$color_primary_resolution}" margin-right="-10mm">
						<fo:block-container margin-right="0mm">
							<xsl:call-template name="insertFooterText_var4"/>
						</fo:block-container>
					</fo:block-container>
				</fo:static-content>
			</xsl:when>
			
			<xsl:when test="$iala_is_resolution and starts-with($iala_docidentifier, 'GA')">
				<fo:static-content flow-name="footer" role="artifact">
					<fo:block-container margin-top="5mm" margin-left="-15mm" margin-right="-20mm" border-top="1pt solid {$color_corporate_blue}">
						<fo:block-container margin-left="0mm" margin-right="0mm">
							<fo:block-container margin-left="108mm">
								<fo:block-container margin-left="0mm">
									<fo:table table-layout="fixed" width="100%" role="SKIP" margin-top="3mm">
										<fo:table-column column-width="proportional-column-width(15)"/>
										<fo:table-column column-width="proportional-column-width(60)"/>
										<fo:table-body role="SKIP">
											<fo:table-row role="SKIP">
												<fo:table-cell role="SKIP" display-align="center" padding-top="1mm">
													<fo:block>
														<fo:instream-foreign-object content-width="16.5mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
															<xsl:copy-of select="$IALA-Logo-full"/>
														</fo:instream-foreign-object>
													</fo:block>
												</fo:table-cell>
												<fo:table-cell role="SKIP" display-align="center" padding-left="1mm">
													<fo:block>
														<xsl:call-template name="insertFooterText_var1">
															<xsl:with-param name="font-size">6.7</xsl:with-param>
														</xsl:call-template>
													</fo:block>
												</fo:table-cell>
											</fo:table-row>
										</fo:table-body>
									</fo:table>
								</fo:block-container>
							</fo:block-container>
						</fo:block-container>
					</fo:block-container>
				</fo:static-content>
			</xsl:when>
			
			<xsl:when test="$iala_rescirc_a1x">
				<fo:static-content flow-name="footer" role="artifact">
					<fo:block-container font-size="8pt" role="SKIP">
						<xsl:call-template name="insertFooterText_var3"/>
					</fo:block-container>
				</fo:static-content>
			</xsl:when>
			
			<xsl:when test="$iala_is_rescirc">
				<!-- the published PDFs carry no footer text for resolutions
				     and circular letters: the address block is a graphic -->
				<fo:static-content flow-name="footer" role="artifact">
					<fo:block-container border-top="0.2pt solid black" font-size="0pt" margin-top="4.5mm" role="SKIP">
						<fo:block role="SKIP"><fo:wrapper role="artifact">&#xa0;</fo:wrapper></fo:block>
					</fo:block-container>
				</fo:static-content>
			</xsl:when>

			<xsl:when test="$iala_is_manual">
				<!-- Published manual footer: gold rule over the association
						name and title, then the publication date left and the
						"____ P N" page stamp right, as printed in the 2017
						MRCP -->
				<fo:static-content flow-name="footer" role="artifact">
					<fo:block-container font-size="9pt" font-weight="normal" margin-top="3mm" color="{$color_corporate_blue}" border-top="0.75pt solid {$color_corporate_yellow}" line-height="1.43">
						<fo:block margin-top="2mm">
							<xsl:text>IALA </xsl:text>
							<xsl:call-template name="insert_title"/>
						</fo:block>
						<fo:block>
							<xsl:call-template name="getVariable"><xsl:with-param name="variable">date</xsl:with-param></xsl:call-template>
						</fo:block>
						<fo:block text-align="right">
							<fo:inline color="{$color_corporate_yellow}">_____</fo:inline>
							<xsl:text> P&#xa0;</xsl:text><fo:page-number />
						</fo:block>
					</fo:block-container>
				</fo:static-content>
			</xsl:when>
			
			<xsl:when test="$iala_is_report">
				<!-- Published 2021-report footer: plain title line, then the
						centred "Page N" Word stamp -->
				<fo:static-content flow-name="footer" role="artifact">
					<fo:block-container font-size="9pt" color="{$color_primary_report}" line-height="1.43">
						<fo:block margin-left="3mm" margin-top="7mm">
							<xsl:call-template name="insert_title">
								<xsl:with-param name="prefix">Report of the </xsl:with-param>
							</xsl:call-template>
						</fo:block>
						<fo:block text-align="center">
							<xsl:text>Page </xsl:text>
							<fo:page-number />
							<xsl:text> of </xsl:text>
							<xsl:variable name="num" select="number(java:org.metanorma.fop.global.Variables.getVariable('num'))"/>
							<fo:page-number-citation ref-id="lastBlock{$num}"/>
						</fo:block>
					</fo:block-container>
				</fo:static-content>
			</xsl:when>
			
			<xsl:when test="$iala_is_information_paper">
				<!-- the published leaflet footer: "Information Paper – <title> /
						<date>" left, "Page n" right -->
				<fo:static-content flow-name="footer" role="artifact">
					<fo:block text-align="center" font-size="13pt" margin-top="5mm">
						<xsl:text>Page </xsl:text>
						<fo:page-number/>
						<xsl:text> of </xsl:text>
						<xsl:variable name="num" select="number(java:org.metanorma.fop.global.Variables.getVariable('num'))"/>
							<fo:page-number-citation ref-id="lastBlock{$num}"/>
					</fo:block>
				</fo:static-content>
			</xsl:when>
		<xsl:otherwise>

		<fo:static-content flow-name="footer" role="artifact">
			<fo:block-container font-size="7.56pt" font-weight="bold" color="{$color_corporate_blue}" border-top="0.2pt solid black" line-height="1.43">
				<fo:block margin-top="4.2mm">
					<!-- Publications dated before 2026 open with the
						"IALA" association prefix -->
					<xsl:if test="$iala_iala_prefix">
						<xsl:text>IALA </xsl:text>
					</xsl:if>
					<xsl:call-template name="getVariable"><xsl:with-param name="variable">doctype_full</xsl:with-param></xsl:call-template>
					<!-- Recommendations carry the recital qualifier in the running
							title, sentence-cased as printed -->
					<xsl:if test="$iala_is_recommendation and $iala_normativity != ''">
						<xsl:text> </xsl:text>
						<xsl:call-template name="iala_sentence_case">
							<xsl:with-param name="str" select="$iala_normativity"/>
						</xsl:call-template>
					</xsl:if>
					<xsl:text> </xsl:text>
					<xsl:call-template name="getVariable"><xsl:with-param name="variable">docidentifier</xsl:with-param></xsl:call-template>
					<xsl:choose>
						<xsl:when test="$iala_is_standard"><xsl:text> – </xsl:text></xsl:when>
						<xsl:otherwise><xsl:text> </xsl:text></xsl:otherwise>
					</xsl:choose>
					<xsl:choose>
						<!-- the published model courses join the docidentifier with
							the course subtitle: "IALA Model Course C2007-1 – Radar
							Beacons (Racon) Maintenance" -->
						<xsl:when test="$iala_is_model_course and normalize-space(/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:cover-subtitle | /mn:metanorma/mn:bibdata/mn:title[@type = 'subtitle']) != ''">
							<xsl:text> &#8211; </xsl:text>
							<xsl:value-of select="normalize-space(/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:cover-subtitle | /mn:metanorma/mn:bibdata/mn:title[@type = 'subtitle'])"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:variable name="title">
								<xsl:choose>
									<xsl:when test="$iala_running_title != ''">
										<item><xsl:value-of select="$iala_running_title"/></item>
									</xsl:when>
									<xsl:otherwise>
										<xsl:call-template name="getVariableCopyOf"><xsl:with-param name="variable">title</xsl:with-param></xsl:call-template>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:for-each select="xalan:nodeset($title)/item">
								<xsl:text> </xsl:text>
								<xsl:copy-of select="node()"/>
							</xsl:for-each>
						</xsl:otherwise>
					</xsl:choose>
				</fo:block>
				<fo:block>
					<xsl:if test="not($iala_is_standard and $iala_era_old)">
						<xsl:attribute name="text-align-last">justify</xsl:attribute>
					</xsl:if>
					<xsl:call-template name="getVariable"><xsl:with-param name="variable">edition</xsl:with-param></xsl:call-template>
					<xsl:text> </xsl:text>
					<fo:inline text-transform="lowercase"><xsl:call-template name="getVariable"><xsl:with-param name="variable">urn</xsl:with-param></xsl:call-template></fo:inline>
					<!-- Legacy standards carry the page number on a third,
						publication-date line -->
					<xsl:if test="not($iala_is_standard and $iala_era_old)">
						<fo:leader leader-pattern="space"/>
						<xsl:text>P&#xa0;</xsl:text><fo:page-number /><fo:wrapper role="artifact">&#xa0;</fo:wrapper>
					</xsl:if>
				</fo:block>
				<xsl:if test="$iala_is_standard and $iala_era_old">
					<fo:block text-align-last="justify">
						<xsl:call-template name="getVariable"><xsl:with-param name="variable">date</xsl:with-param></xsl:call-template>
						<fo:leader leader-pattern="space"/>
						<xsl:text>P&#xa0;</xsl:text><fo:page-number /><fo:wrapper role="artifact">&#xa0;</fo:wrapper>
					</fo:block>
				</xsl:if>
			</fo:block-container>
		</fo:static-content>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="insertFooterText_var1">
		<xsl:param name="font-size">9</xsl:param>
		<xsl:param name="link_text-decoration">none</xsl:param>
		<fo:block font-family="Times New Roman" text-align="left" font-size="{$font-size}pt" role="SKIP">
			<fo:block>10, rue des Gaudines – 78100 Saint Germain en Laye, France</fo:block>
			<fo:block>Tél. +33 (0)1 34 51 70 01 – <fo:inline color="{$color_1_footer}" text-decoration="{$link_text-decoration}"><fo:basic-link external-destination="mailto:contact@iala.int" fox:alt-text="contact@iala.int">contact@iala.int</fo:basic-link></fo:inline></fo:block>
			<fo:block color="{$color_1_footer}" text-decoration="{$link_text-decoration}"><fo:basic-link external-destination="http://www.iala.int" fox:alt-text="www.iala.int">www.iala.int</fo:basic-link></fo:block>
			<fo:block font-size="{$font-size + 0.5}pt" color="{$color_2_footer}" margin-top="2mm">
				<xsl:value-of select="/mn:metanorma/mn:bibdata/mn:contributor[mn:role/@type = 'publisher']/mn:organization/mn:name"/>
			</fo:block>
		</fo:block>
	</xsl:template>
	
	<xsl:template name="insertFooterText_var2">
		<fo:block color="rgb(128, 128, 128)" role="SKIP">
			<fo:block>10, rue des Gaudines – 78100 Saint Germain en Laye, France</fo:block>
			<fo:block>Tél. +33 (0)1 34 51 70 01 – <fo:basic-link external-destination="mailto:contact@iala-aism.org" fox:alt-text="contact@iala-aism.org">contact@iala-aism.org</fo:basic-link></fo:block>
		</fo:block>
		<fo:block font-size="9pt" font-weight="bold" color="{$color_corporate_blue}" margin-top="1mm" margin-bottom="1mm">www.iala-aism.org</fo:block>
		<fo:block color="{$color_corporate_blue}" role="SKIP">
			<fo:block>International Association of Marine Aids to Navigation and Lighthouse Authorities</fo:block>
			<fo:block color="{$color_corporate_blue}">Association Internationale de Signalisation Maritime</fo:block>
		</fo:block>
	</xsl:template>
	
	<xsl:template name="insertFooterText_var3">
		<fo:block color="rgb(128, 128, 128)" role="SKIP">
			<fo:block>10, rue des Gaudines – 78100 Saint Germain en Laye, France</fo:block>
			<fo:block>Tél. +33 (0)1 34 51 70 01 – Fax: +33 (0)1 34 51 82 05 – <fo:basic-link external-destination="mailto:contact@iala-aism.org" fox:alt-text="contact@iala-aism.org">contact@iala-aism.org</fo:basic-link></fo:block>
		</fo:block>
		<fo:block font-size="11pt" font-weight="bold" color="{$color_corporate_blue}" margin-top="1mm" margin-bottom="1mm">www.iala-aism.org</fo:block>
		<fo:block font-family="Arial Narrow" color="{$color_corporate_blue}" role="SKIP">
			<fo:block>International Association of Marine Aids to Navigation and Lighthouse Authorities</fo:block>
			<fo:block>Association Internationale de Signalisation Maritime</fo:block>
		</fo:block>
	</xsl:template>
	
	<xsl:template name="insertFooterText_var4">
		<fo:block>IALA-AISM</fo:block>
		<fo:block>10, rue des Gaudines &#8211; 78100 Saint-Germain-en-Laye &#8211; France</fo:block>
		<fo:block>Tel.: +33 1 34 51 70 01 &#8211; Fax: +33 1 34 51 82 05</fo:block>
		<fo:block>e-mail: contact@iala-aism.org &#8211; web: www.iala-aism.org</fo:block>
	</xsl:template>
	
	<xsl:template name="insertFooterText_var5">
		<fo:block font-size="0pt" margin-bottom="22mm">
			<fo:external-graphic src="{translate(normalize-space($IALA-AISM-Logo),' ', '')}" content-width="25mm" fox:placement="Block" fox:alt-text="IALA AISM Logo"/>
		</fo:block>
		<fo:block>20ter, rue Schnapper, 78100</fo:block>
		<fo:block>Saint Germain en Laye, France</fo:block>
		<fo:block>Telephone +33 1 34 51 70 01 Telefax +33 1 34 51 82 05</fo:block>
		<fo:block>E-mail - <fo:basic-link color="blue" text-decoration="underline" external-destination="mailto:iala-aism@wanadoo.fr" fox:alt-text="iala-aism@wanadoo.fr">iala-aism@wanadoo.fr</fo:basic-link>&#160;&#160;&#160;&#160;&#160;Internet -&#160;&#160;<fo:basic-link color="blue" text-decoration="underline" external-destination="http://iala-aism.org" fox:alt-text="http://iala-aism.org">http://iala-aism.org</fo:basic-link></fo:block>
	</xsl:template>
	
	<!-- Reports and manuals carry the printed caption numbers inside the
			titles themselves ("Table 3 – Gap Analysis...", "Table 6 – System
			Description Table"); the generated autonum label and its dash
			delimiter are dropped so the captions print verbatim. The manual's
			annex subsection headings do the same (the printed "E3 AIS Today"
			carries its number in the title; the body clauses keep theirs). -->
	<xsl:template match="
			mn:table/mn:fmt-name/mn:span[@class = 'fmt-caption-delim'][$iala_is_report or $iala_is_manual] |
			mn:figure/mn:fmt-name/mn:span[@class = 'fmt-caption-delim'][$iala_is_report or $iala_is_manual] |
			mn:annex//mn:clause/mn:fmt-title//mn:span[@class = 'fmt-autonum-delim'][1][$iala_is_manual]" mode="update_xml_step1" priority="3"/>

	<!-- mn:table/mn:fmt-name/mn:span[@class = 'fmt-caption-label'][$iala_compact_landscape] | -->
	<!-- mn:figure/mn:fmt-name/mn:span[@class = 'fmt-caption-label'][$iala_compact_landscape] | -->
	<!-- mn:annex//mn:clause/mn:fmt-title/mn:span[@class = 'fmt-caption-delim'][$iala_is_manual] | -->
	<!-- mn:annex//mn:clause/mn:fmt-title/mn:span[@class = 'fmt-caption-label'][$iala_is_manual] | -->

	<!-- Manuals print annex headings on one line, "ANNEX A – System
			Description" (the caption-delim break becomes an en dash and
			the Annex label uppercases), and the printed Contents carries
			no annex entries at all. -->
	<xsl:template match="mn:annex/mn:fmt-title/mn:span[@class = 'fmt-caption-delim'][mn:br][$iala_is_manual]" mode="update_xml_step1" priority="4">
		<span class="fmt-caption-delim"> &#8211; </span>
	</xsl:template>
	<xsl:template match="mn:annex/mn:fmt-title/mn:span[@class = 'fmt-caption-label']//mn:span[@class = 'fmt-element-name'][normalize-space() = 'Annex'][$iala_is_manual]" mode="update_xml_step1" priority="4">
		<span class="fmt-element-name">ANNEX</span>
	</xsl:template>
	<!-- <xsl:template match="mn:annex[$iala_is_manual]" mode="contents" priority="3">
		<xsl:apply-templates mode="contents"/>
	</xsl:template> -->

	<!-- omit line break for Annex title -->
	<xsl:template match="mn:annex/mn:fmt-title/mn:span[@class = 'fmt-caption-delim']/mn:br[$iala_guide_family or $iala_is_recommendation]" mode="update_xml_step1" priority="4">
		<mn:tab/>
	</xsl:template>
	
	<!-- add page break before Appendix -->
	<xsl:template match="mn:appendix" mode="update_xml_step1" priority="4">
		<mn:pagebreak from_source_xml="true" />
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<xsl:apply-templates select="node()" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>
	
	<!-- omit A after Annex for General Assembly Resolution -->
	<xsl:template match="mn:annex/mn:fmt-title/mn:span[@class = 'fmt-caption-label'][$iala_is_resolution and starts-with($iala_docidentifier, 'GA')]" mode="update_xml_step1" priority="5">
		<xsl:value-of select=".//mn:span[@class = 'fmt-element-name']"/>
	</xsl:template>
	
	<!-- omit strong for Annex -->
	<!-- <xsl:template match="mn:annex/mn:fmt-title/mn:span[@class = 'fmt-caption-label']/mn:strong[$iala_is_resolution and starts-with($iala_docidentifier, 'GA')]" mode="update_xml_step1" priority="4">
		<xsl:apply-templates mode="update_xml_step1"/>
	</xsl:template> -->
	
	
	<xsl:template name="refine_annex-title-style"><?extend?>
		<xsl:attribute name="text-align">left</xsl:attribute>
		<xsl:if test="$iala_is_resolution and starts-with($iala_docidentifier, 'GA')">
			<xsl:attribute name="text-align">center</xsl:attribute>
			<xsl:attribute name="line-height">2</xsl:attribute>
		</xsl:if>
		<xsl:if test="$iala_is_manual">
			<xsl:attribute name="font-size">20pt</xsl:attribute>
			<xsl:attribute name="font-weight">normal</xsl:attribute>
		</xsl:if>
	</xsl:template>
	
	<xsl:template name="refine_appendix-title-style"><?extend?>
		<xsl:attribute name="text-align">left</xsl:attribute>
		<xsl:call-template name="refine_annex-title-style"/>
		<xsl:call-template name="refine_title-style"/>
	</xsl:template>

	<xsl:template name="refine_link-style"><?extend?>
		<xsl:attribute name="color"><xsl:value-of select="$color_corporate_blue"/></xsl:attribute>
		<xsl:if test="$iala_is_letter">
			<xsl:attribute name="color">black</xsl:attribute>
			<xsl:attribute name="font-weight">bold</xsl:attribute>
		</xsl:if>
	</xsl:template>
	
	<xsl:template name="refine_sup-style"><?extend?>
		<xsl:attribute name="font-size">64%</xsl:attribute>
		<xsl:attribute name="vertical-align">top</xsl:attribute>
	</xsl:template>
	
	<!-- the printed MRCP Contents carries no level-1 entries (the Word ToC
			was built from the level 2-4 headings only) and no ANNEX A-E
			entries themselves, but keeps the annex subsection entries
			(E.1, E.6.1, ...): the level-1 items are skipped and their
			children render in their place -->
	<!-- <xsl:template match="mnx:item[$iala_is_manual][@level = '1' or @type = 'annex']" priority="3">
		<xsl:if test="mnx:item[@display = 'true']">
			<fo:block role="TOC">
				<xsl:apply-templates select="mnx:item[@display = 'true']"/>
			</fo:block>
		</xsl:if>
	</xsl:template> -->

	<!-- List-of sequences per published form:
			- the 2017 manual closes the Contents with a single combined
			  LIST OF TABLES AND FIGURES (tables first, then figures);
			- the 2021 report opens the List of Figures on its own page
			  with the List of Tables continuing below it;
			- every other family keeps the base order (tables, figures). -->
	<xsl:template name="insertListsOf">
		<xsl:param name="num"/>
		<xsl:variable name="tables" select="$contents/mnx:doc[@num = $num]/mnx:contents//mnx:tables/mnx:table[normalize-space(mn:fmt-name) != '']"/>
		<xsl:variable name="figures" select="$contents/mnx:doc[@num = $num]/mnx:contents//mnx:figures/mnx:figure[normalize-space(mn:fmt-name) != '']"/>
		<xsl:choose>
			<xsl:when test="$iala_is_manual">
				<xsl:if test="$tables or $figures">
					<fo:block xsl:use-attribute-sets="toc-listof-title-style">
						<xsl:call-template name="refine_toc-listof-title-style"/>
						<xsl:text>LIST OF TABLES AND FIGURES</xsl:text>
					</fo:block>
					<fo:block role="TOC">
						<xsl:for-each select="$tables">
							<xsl:call-template name="insertListOf_Item"/>
							<xsl:if test="position() = last()">
								<fo:block role="SKIP"><fo:wrapper role="artifact">&#xa0;</fo:wrapper></fo:block>
							</xsl:if>
						</xsl:for-each>
						<xsl:for-each select="$figures">
							<xsl:call-template name="insertListOf_Item"/>
						</xsl:for-each>
					</fo:block>
				</xsl:if>
			</xsl:when>
			<xsl:when test="$iala_is_report">
				<xsl:if test="$figures">
					<fo:block break-before="page" font-size="1pt" role="SKIP"/>
					<xsl:call-template name="insertListOfFigures">
						<xsl:with-param name="num" select="$num"/>
					</xsl:call-template>
				</xsl:if>
				<xsl:if test="$tables">
					<xsl:call-template name="insertListOfTables">
						<xsl:with-param name="num" select="$num"/>
					</xsl:call-template>
				</xsl:if>
			</xsl:when>
			<xsl:otherwise>
				<xsl:call-template name="insertListOfTables">
					<xsl:with-param name="num" select="$num"/>
				</xsl:call-template>
				<xsl:call-template name="insertListOfFigures">
					<xsl:with-param name="num" select="$num"/>
				</xsl:call-template>
				<xsl:call-template name="insertListOfExamples">
					<xsl:with-param name="num" select="$num"/>
				</xsl:call-template>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	
	<!-- ====================================================================== -->
	<!-- include 'References' / 'Further reading' section into main sections sequence, before Annexes, without new page -->
	<!-- ====================================================================== -->
	<xsl:template name="insertSectionsInPageSequence">
		<xsl:element name="sections" namespace="{$namespace_full}"> <!-- save context element -->
			<xsl:element name="page_sequence" namespace="{$namespace_full}">
				<xsl:for-each select="/*/mn:sections/* | /*/mn:bibliography/mn:references[@normative='true']">
					<xsl:sort select="@displayorder" data-type="number"/>
					<xsl:apply-templates select="." mode="update_xml_step_move_pagebreak"/>
				</xsl:for-each>
				<xsl:for-each select="/*/mn:bibliography/*[not(@normative='true')] | 
									/*/mn:bibliography/mn:clause[mn:references[not(@normative='true')]]">
					<!-- note: mn:reference with 'Further reading; doesn't contain @displayorder, therefore xsl:sort omitted -->
					<xsl:apply-templates select="." mode="update_xml_step_move_pagebreak"/>
				</xsl:for-each>
			</xsl:element>
		</xsl:element>
	</xsl:template>
	<xsl:template name="insertBibliographyInSeparatePageSequences"/>
	<!-- ====================================================================== -->
	<!-- ====================================================================== -->

	<xsl:variable name="IALA-Logo">
		<xsl:copy-of select="//mn:metanorma/mn:bibdata/mn:contributor[mn:role/@type = 'publisher']/mn:organization/mn:logo/mn:image/*[local-name() = 'svg']"/>
	</xsl:variable>

	<xsl:variable name="IALA-Logo-full">
		<svg xmlns="http://www.w3.org/2000/svg" width="1556" height="1520" viewBox="0 0 1556 1520">
			<path d="m838.09,607.21c5.44.52,10.89,1.04,16.33,1.57,9.09.88,18.17,2.04,27.29,2.61,15.93.99,31.88,1.85,47.83,2.35,15.14.47,30.3.86,45.43.45,15.78-.43,31.56-1.48,47.28-2.96,20.51-1.92,40.94-4.62,61.21-8.43,8-1.5,16.02-2.86,24.03-4.25.78-.13,1.6-.02,2.4-.02-.36,85.65-41.27,200.04-151.92,271.81-106.28,68.93-243.29,71.22-351.78,5.74-112.73-68.03-164.26-185.59-161.32-291.44,1.8-.33,3.69-.83,5.61-1,9.6-.83,19.2-1.68,28.82-2.31,14.26-.94,28.52-2.12,42.8-2.46,20.31-.48,40.64-.42,60.97-.33,9.97.04,19.96.44,29.92,1.1,15.25,1.02,30.48,2.33,45.7,3.67,10.6.94,21.19,2.01,31.75,3.28,11.21,1.35,22.39,3.01,33.58,4.54,6.74.92,13.48,1.83,21.12,2.87-1.48,1.06-2.25,1.75-3.14,2.22-9.45,4.97-18.41,10.6-26.19,18.06-10.02,9.61-17.11,21.17-23.1,33.5-9.15,18.82-18.11,37.72-27.35,56.49-4.56,9.27-9.79,18.13-17.29,25.47-5.59,5.47-12.02,7.49-19.6,5.69-1.93-.46-3.79-1.2-5.67-1.85-7.69-2.64-15.32-5.47-23.08-7.9-8.59-2.69-17.37-2.07-26.15-.84-12.71,1.78-24.91,5.61-37.19,9.14-3.03.87-6.1,1.61-9.13,2.47-1.27.36-2.58.74-3.7,1.4-1.61.96-1.75,2.92-.43,4.27.46.47,1.07.78,1.63,1.14,10.25,6.5,20.5,13,30.77,19.48,7.62,4.8,15.52,8.93,24.45,10.88,8.24,1.8,16.48,1.74,24.71.35,5.51-.93,10.95-2.34,17.13-3.7-.92,1.86-1.55,3.28-2.29,4.63-7.22,13.26-11.28,27.25-10.14,42.52.5,6.7,2.21,13.08,4.71,19.27.68,1.69,1.47,3.34,2.2,5.01,3.5,8.04,7.96,15.7,9.39,24.59,2.68-.06,3.95-1.7,5.35-3,8.97-8.3,15.19-18.42,19.57-29.74,4.53-11.71,6.84-23.88,8.14-36.34,1.04-9.98.9-19.96.61-29.94-.49-17,5.18-31.98,14.67-45.7,10.57-15.28,24.38-27.15,39.8-37.33,14.07-9.29,29.2-16.45,44.79-22.74,15.11-6.1,29.85-12.94,43.64-21.74,12.47-7.96,23.26-17.75,32.76-29.02.96-1.14,1.95-2.24,3.12-3.58Z" style="fill:#00558c; stroke-width:0px;"/>
			<path d="m948.07,304.56c6.82-18.64,17.22-80.01,15.33-96.36-12.01-2.94-24.2-5.93-36.55-8.96v-13.77h41.05c-3.61-2.02-4.36-4.88-4.4-8.74-.1-11.38-10.27-20.87-22.33-21.27-8.01-.26-15.32,2.42-22.59,5.39-4.9,2.01-9.85,4-14.93,5.47-11.63,3.38-23.02,1.98-34.09-2.56-6.3-2.58-12.64-5.09-18.78-8-8.2-3.89-16.77-5.19-25.73-4.65-17.01,1.02-33.91-.14-50.75-2.51-6.42-.9-12.85-1.65-19.56-2.51,2-2.41,4.8-1.88,7.04-2.28,9.01-1.59,18.09-2.61,27.29-2.54,17.86.14,35.47-1.85,52.81-6.31,12.58-3.23,25.42-4.98,38.44-5.17,7.87-.11,15.49,1.8,23.2,3,4.43.69,8.88,1.22,13.34,1.65,4.13.4,8.29.9,12.43.78,7.3-.21,14.59-1.04,21.89-1.27,13.24-.41,25.83,1.93,36.72,10.11,5.93,4.45,8.89,10.45,7.45,17.86-1.42,7.3-6.3,11.88-13.16,14.41-1.68.62-3.43,1.03-5.29,1.58.33,4.06,3.79,5.06,6.09,7.49h35.92v13.8c-11.8,2.99-23.81,6.03-36.13,9.15-9.83,34.4-14.39,69.83-20.47,105.23,55.66,37.88,96.91,87.68,122.86,149.85,15.57,37.29,23.75,76.26,24.97,117.23-83.23,9.46-166.01,7.49-249.09-4.43.92-1.44,1.58-2.53,2.3-3.58,6.5-9.46,12.98-18.93,19.53-28.36,7.96-11.44,17.87-21,28.54-29.89,5.99-4.99,11.37-10.71,16.98-16.15.94-.92,1.66-2.07,2.44-3.15,4.27-5.91,5.01-12.22,1.81-18.81-1.81-3.72-3.71-7.43-5.93-10.93-3.56-5.62-7.41-11.05-11.15-16.56-.28-.41-.58-.82-.88-1.21-3.41-4.36-3.34-8.56-.16-13.2,8.01-11.65,15.14-23.84,21.93-36.25,11.11-20.3,18.94-41.66,22.21-64.64.91-6.41,2.14-12.77,3.29-19.58-4.36-2.8-8.65-5.56-13.23-8.5-1.84,5.76-3.55,11.29-5.38,16.78-5.6,16.76-12.14,33.11-22.66,47.49-5.7,7.79-11.93,15.18-17.83,22.81-8.96,11.58-18.08,23.05-26.7,34.88-11.23,15.41-16.5,32.76-15.88,51.92.32,9.98-.4,19.94-1.83,29.83-2.31,15.9-8.07,30.13-20.28,41.16-6.22,5.62-13.32,9.93-20.79,13.66-10.04,5.01-10.02,4.87-20.88,3.2-13.63-2.1-27.29-4-40.95-5.84-12.35-1.67-24.71-3.25-37.09-4.65-8.59-.97-17.21-1.65-25.83-2.32-12.59-.99-25.19-1.95-37.8-2.73-6.31-.39-12.65-.44-18.98-.53-14.64-.21-29.3-.75-43.93-.42-16.11.37-32.22,1.39-48.3,2.49-11.27.77-22.53,1.93-33.74,3.34-12.36,1.55-24.67,3.52-36.97,5.45-8.37,1.32-16.69,2.91-25.03,4.36-.62.11-1.26.09-1.91.13,3.29-77.35,44.26-183.38,144.94-251.68,102.97-69.85,241.66-78.38,357.15-10.24Zm-65.71,90.32c-2.16-9.19-7.99-14.58-16.39-17.49-8.45-2.92-16.99-2.66-25.55-.44-8.88,2.3-16.94,6.19-22.81,13.43-9.88,12.19-10.69,25.7-4.79,39.84,1.27,3.04,3.2,5.8,4.91,8.84-22.31,12.35-33.37,30.8-28.92,56.72,2.68,15.58,16.83,29.32,29.24,32.95-1.17-8.8-.93-17.52,1.13-26.2,4.71-19.79,14.9-36.52,28.8-51.06,5.03-5.26,10.75-9.86,16.22-14.82-5.78-8.85-12.25-17.71-14.71-29.16,4.98.39,9.52.74,14.12,1.1.44-1.26.83-2.01.95-2.8.66-4.28,3.07-6.65,7.33-7.62,3.51-.8,6.9-2.15,10.46-3.3Z" style="fill:#00558c; stroke-width:0px;"/>
			<path d="m514.63,1002.37h66.58c46.76,85.85,93.61,171.87,140.52,257.99-3.94.91-61.56,1.07-66.94.24-4.69-8.73-9.49-17.63-14.28-26.55-4.71-8.76-9.4-17.54-14.1-26.31h-156.99c-9.47,17.63-18.96,35.31-28.36,52.82-5.26.88-62.92.71-66.94-.26,46.85-86,93.63-171.89,140.5-257.93Zm33.56,57.86c-18.22,32-48.67,89.22-49.53,93.1h99.45c-16.71-31.16-33.17-61.86-49.92-93.1Z" style="fill:#00558c; stroke-width:0px;"/>
			<path d="m1268.26,1207.75h-156.96c-9.5,17.68-19,35.35-28.55,53.12h-65.92c-.14-.26-.23-.4-.28-.54-.05-.15-.13-.34-.08-.47.24-.62.47-1.24.79-1.82,46.38-85.17,92.76-170.34,139.16-255.55h66.72c46.68,85.7,93.52,171.7,140.38,257.74-3.85,1.16-51.1,1.58-66.73.63-4.67-8.69-9.46-17.59-14.24-26.49-4.78-8.9-9.56-17.81-14.3-26.62Zm-28.29-54.45c-16.74-31.2-33.24-61.95-49.98-93.16-16.93,31.33-33.66,62.08-50.31,93.16h100.29Z" style="fill:#00558c; stroke-width:0px;"/>
			<path d="m833.62,1206.79h167.58c-10.12,18.63-20.27,36.27-30.21,54.12h-197.19c-.31-.31-.45-.42-.54-.55-.09-.13-.2-.28-.22-.43-.08-.99-.18-1.98-.18-2.97,0-84.47.03-168.93.06-253.4,0-.29.29-.58.54-1.05h60.17v204.29Z" style="fill:#00558c; stroke-width:0px;"/>
			<path d="m318.27,1260.84h-60.35v-257.88c3.73-.81,53.48-1.01,60.35-.23v258.11Z" style="fill:#00558c; stroke-width:0px;"/>
		</svg>
	</xsl:variable>
	
	<xsl:variable name="image-cover-page-bottom-text">
		<xsl:text>data:application/pdf;base64,JVBERi0xLjcNJeLjz9MNCjUyIDAgb2JqDTw8L0xpbmVhcml6ZWQgMS9MIDI1ODk4L08gNTQv
			RSAxNzY2MC9OIDEvVCAyNDczOC9IIFsgNjE2IDE3NV0+Pg1lbmRvYmoNICAgICAgICAgICAg
			ICAgICAgDQp4cmVmDQo1MiAxNg0KMDAwMDAwMDAxNiAwMDAwMCBuDQowMDAwMDAwNzkxIDAw
			MDAwIG4NCjAwMDAwMDA5NTcgMDAwMDAgbg0KMDAwMDAwMTI4MiAwMDAwMCBuDQowMDAwMDAx
			NDYzIDAwMDAwIG4NCjAwMDAwMDIwOTQgMDAwMDAgbg0KMDAwMDAwMjI3MCAwMDAwMCBuDQow
			MDAwMDAyNDIyIDAwMDAwIG4NCjAwMDAwMTAxMjkgMDAwMDAgbg0KMDAwMDAxMDM4NiAwMDAw
			MCBuDQowMDAwMDEwNjI2IDAwMDAwIG4NCjAwMDAwMTY1NTYgMDAwMDAgbg0KMDAwMDAxNjgw
			NyAwMDAwMCBuDQowMDAwMDE2OTg3IDAwMDAwIG4NCjAwMDAwMTcxOTggMDAwMDAgbg0KMDAw
			MDAwMDYxNiAwMDAwMCBuDQp0cmFpbGVyDQo8PC9TaXplIDY4L1Jvb3QgNTMgMCBSL0luZm8g
			NTEgMCBSL0lEWzxENjU2OTA3REFDNTUyMjQ2QUM2Q0U1NTUwQTAxQUE1OT48QUYyMTI2OTVF
			MzVFRUQ0MTk2NDU3NTg0Mjc2QkJEODI+XS9QcmV2IDI0NzI3Pj4NCnN0YXJ0eHJlZg0KMA0K
			JSVFT0YNCiAgICAgICAgICAgICANCjY3IDAgb2JqDTw8L0MgODcvRmlsdGVyL0ZsYXRlRGVj
			b2RlL0kgMTA5L0xlbmd0aCA5MC9TIDM5Pj5zdHJlYW0NCmjeYmBg4GVgYOZjAAJHewZUwATE
			LAwcBxgVkAR5oZiBYQYDL2sGu/M+xgaGMh5ehYgtEyQOWDBvmA1Rx8jA4OILpA0YGHhy4LqN
			GRjiZSGyDKcBAgwAQrILoQ0KZW5kc3RyZWFtDWVuZG9iag01MyAwIG9iag08PC9FeHRlbnNp
			b25zPDwvQURCRTw8L0Jhc2VWZXJzaW9uLzEuNy9FeHRlbnNpb25MZXZlbCA4Pj4+Pi9NYXJr
			SW5mbzw8L01hcmtlZCB0cnVlPj4vTWV0YWRhdGEgNTAgMCBSL1BhZ2VzIDQ5IDAgUi9TdHJ1
			Y3RUcmVlUm9vdCAxIDAgUi9UeXBlL0NhdGFsb2c+Pg1lbmRvYmoNNTQgMCBvYmoNPDwvQ29u
			dGVudHMgNTYgMCBSL0Nyb3BCb3hbMTQ5LjE2MSAzNi4xNjQ3IDQzMy4zNDcgNjIuMTk3XS9H
			cm91cDw8L0NTL0RldmljZVJHQi9TL1RyYW5zcGFyZW5jeS9UeXBlL0dyb3VwPj4vTWVkaWFC
			b3hbMCAwIDU5NS4zMiA4NDEuOTJdL1BhcmVudCA0OSAwIFIvUmVzb3VyY2VzPDwvRm9udDw8
			L1RUMCA1NSAwIFIvVFQxIDU3IDAgUi9UVDIgNTggMCBSPj4vUHJvY1NldFsvUERGL1RleHRd
			Pj4vUm90YXRlIDAvU3RydWN0UGFyZW50cyAwL1RhYnMvUy9UcmltQm94WzE0OS4xNjEgMzYu
			MTY0NyA0MzMuMzQ3IDYyLjE5N10vVHlwZS9QYWdlPj4NZW5kb2JqDTU1IDAgb2JqDTw8L0Jh
			c2VGb250L0JDREZFRStBdmVuaXIjMjBOZXh0IzIwTFQjMjBQcm8sQm9sZC9FbmNvZGluZy9X
			aW5BbnNpRW5jb2RpbmcvRmlyc3RDaGFyIDMyL0ZvbnREZXNjcmlwdG9yIDYwIDAgUi9MYXN0
			Q2hhciAxMjIvU3VidHlwZS9UcnVlVHlwZS9UeXBlL0ZvbnQvV2lkdGhzIDYxIDAgUj4+DWVu
			ZG9iag01NiAwIG9iag08PC9GaWx0ZXIvRmxhdGVEZWNvZGUvTGVuZ3RoIDU2MT4+c3RyZWFt
			DQpIiaSUb2/TMBDGv8q9TJDixGfnj6VpUrsNKKLAtEi8QHth1rQEDacLhgo+PZesTRqJVidQ
			JSd1nnvuzj/b8az19do+eLi4iGfe24cv1Qo+xWWzhfv47sdn/2tbQfy6squqhbjs/32wm9pZ
			XzcOLi/n11cAN0sa4hNe88b75tux3cum8efsniChX2pSoRAKLYVBaCv4+AIczMvuo1BK0Zhq
			A+2GjMoEjDAZlGuQKQoDNCitoaQCgkWYQuB8FUb0bLtUYZSJJNEQNDQnjKE3Zx8hjDRNZxC8
			DyMyoaxBu+mjrKMYRR9p6vfzzN9dYN2EGb0XFEp+cq9Yhvtg245hruo8DZUddNLnqFnvXg+l
			rAbNd/DNwWbUvxuU9mc9aDfjbFfnvrqmX4jwvnwDNyXc/t86a8xFnh4tNBVVfv1nYzkYY54I
			NKCTkeButxPdsvUd10PvNty3+2jF2Lvz7A4pLw55FaYikUd5h4b67d2ZyaLTptRzktPDCI0g
			dS7SwTS+21rXHYC31m0gqFz0ah7Gy6vFNdUxOS2nhZIrxInw9ugEzpeMcMXNo7nClCvMuMKc
			Kyy4QsPGwAfGJiaRrWTTkWw8ks1HsgFJNiHJRiTZjJDNCPmnis0I2YyQzQjZjJDNCNmMkM0I
			2YzUlNETZEoUmaZ9q0RegM5yQQuJRXdFM65RxQapOPfjWA5mIsNDOTIXdAZOlFP7aFEekpzd
			AxPl2T0wUZ7dAxNlxmjxjwADAGgDcTcNCmVuZHN0cmVhbQ1lbmRvYmoNNTcgMCBvYmoNPDwv
			QmFzZUZvbnQvQkNER0VFK0F2ZW5pciMyME5leHQjMjBMVCMyMFByby9FbmNvZGluZy9XaW5B
			bnNpRW5jb2RpbmcvRmlyc3RDaGFyIDQ2L0ZvbnREZXNjcmlwdG9yIDYzIDAgUi9MYXN0Q2hh
			ciAxMTkvU3VidHlwZS9UcnVlVHlwZS9UeXBlL0ZvbnQvV2lkdGhzIDY0IDAgUj4+DWVuZG9i
			ag01OCAwIG9iag08PC9CYXNlRm9udC9DYWxpYnJpL0VuY29kaW5nL1dpbkFuc2lFbmNvZGlu
			Zy9GaXJzdENoYXIgMzIvRm9udERlc2NyaXB0b3IgNjUgMCBSL0xhc3RDaGFyIDE4MC9TdWJ0
			eXBlL1RydWVUeXBlL1R5cGUvRm9udC9XaWR0aHMgNjYgMCBSPj4NZW5kb2JqDTU5IDAgb2Jq
			DTw8L0ZpbHRlci9GbGF0ZURlY29kZS9MZW5ndGggNzYyMi9MZW5ndGgxIDE1MTc2Pj5zdHJl
			YW0NCnic7XsLUFtHlmj3/UjiL/5ggbniAjIjCwwCY/wBAQILjLGMZUpgmyCQANmAsCRMSMYv
			dnm9jnEcNj9nx55N8rJ+Xi+TZeTESRxXdj67+Yw340mlvK68VF42yTipbDLJjDc1Sc3YcHmn
			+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
			oRTCmGR8DN7dFHon3j0UEgR8ue9TpCE670Yj1KcB+tPMHhiRrRoAGR2AJdukl8KInAFqhyAa
			pdJ55qwW1m+YWnhY4Th2B7vdLi5W0jl++jlEMWUKXiXmXIo1BuCRLUg0le3opY+H4q0Aaj4a
			tR5FL+LrAeC/cgl5CiMsG+Y0QmObWJjoMQbYI3P6Etr7Iiw9QufKNg3bQvbEIMWXdSCxNaB4
			ckihTmxAqBCPy1qQ6GhXuPXD+D7FCt1zPpR5Bu/KPx6qT9jfbhrrskUGqF691GODS/rIp+jj
			Axk9EVRGFZpL8XMrUUiiqht0CHuoW4mGSJ+GLbXQJp4Iiy2WqYiukbDet4tGYud99Ie9I/DZ
			TWOAQAOUfvCO1LcDZIDKEIjw+rwfZB8tXGNBulO5qETD1LpeZcXejb8FCnEpESyvhjBfshe4
			lbgmsrpu2YVXzmH7I2J23r53thSRbpDSj/TS7SM4POKiETSiyHM3Ov4plpyPr6U8FF4b4R1Q
			HpfX5LASZeFYXxyJd7JJEd2FepeUlXiHUN4LcA+lGt4nZb5Dyi47tMiDfrQ4Z4ZpBwBCWgNU
			d8J/H927Rm+7Lu5sV3lVe5R9zr3AimF6S2kctmYP1VGgse+imhAL+5RoIavIR2241D7Rr3hx
			LeVKahGdu9BzPXSfqQHZ/HTvJhwaoD1CrdlHaZBoroGs56UrQkCb6L5H/OyiFvNSOwaB4lpU
			DPXf4wa3MlpmSdJYumDlTf5XAeMeGOpT2lxAbq8k7WZXcIg8yv+MCP/Oj8XbsAMxTAwTg1gm
			iUkK8yPl/wIdtdDADQplbmRzdHJlYW0NZW5kb2JqDTYwIDAgb2JqDTw8L0FzY2VudCA5NjMv
			QXZnV2lkdGggNTc0L0NhcEhlaWdodCA3NTgvRGVzY2VudCAtMjQyL0ZsYWdzIDMyL0ZvbnRC
			Qm94Wy0yNzcgLTI0MiAxMjEwIDc1OF0vRm9udEZpbGUyIDU5IDAgUi9Gb250TmFtZS9CQ0RG
			RUUrQXZlbmlyIzIwTmV4dCMyMExUIzIwUHJvLEJvbGQvRm9udFdlaWdodCA3MDAvSXRhbGlj
			QW5nbGUgMC9NYXhXaWR0aCAxNDg3L1N0ZW1WIDU3L1R5cGUvRm9udERlc2NyaXB0b3IvWEhl
			aWdodCAyNTA+Pg1lbmRvYmoNNjEgMCBvYmoNWzI1MCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAg
			MCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgNzI5IDAgMCAwIDAg
			MCAwIDAgMzE4IDAgMCAwIDk1NSA3OTAgODUxIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAg
			MCAwIDAgMCA1NjYgMCAwIDY1OCA1OTYgMzY0IDY1OCAwIDI5NiAwIDAgMjk4IDAgNjE2IDYz
			MiAwIDAgMzk2IDQ3MiAzNzIgMCA1NjcgMCAwIDAgNTEyXQ1lbmRvYmoNNjIgMCBvYmoNPDwv
			RmlsdGVyL0ZsYXRlRGVjb2RlL0xlbmd0aCA1ODQ1L0xlbmd0aDEgMTMwNTI+PnN0cmVhbQ0K
			eJztW3t0E9eZv/OSZFu2JD8BYRh5/MD1C1sGBxuw/ARjYoRfKxM30cgaWwJZMpJs4tI0UA5r
			aqDQkL5omqZZTk7KZrvjlCWmm82GU9puT0PTnDSnJ5uzJbRNabfJabpx2BZsab97Z2TLxiZO
			kz27f3SuR/Pde7/n7/vunStjEIUQSoEPFtl2dZRVfDn4mWaEKA+MOvsGxSFtTcEVhBKmof/T
			vpEwn1lmOIhQ6hPQP9E/NDCYOfP91QglvoSQNn/AN9pf2fvECEJpxQglve2RRHfWqz1vAy++
			N3pgIPlNTQ/oz4V+rmcw/OAjkdQ+6P8bQrpKX6BP/PTXH76O0NoV4JBzUHxwiP53rQvmtwM/
			PyiFxaGv/aAcoQpsf71fHJS6K96fQEh4ECGDZigQCke9qB/mD2H+oaA09O4//OQbCJmmoP8M
			wrEyiVtWXjna/IBh8/soSYfw9bp51S/Jc/A/6yO9EaS9qj0FXS2ikXKBnPZCBAgdgvlB7VWi
			Ke6ifo9H6DJUhZiYBCDaC5+t2nwywrKV1GnEIR1nZQEt9FXlSb+E+pkqeCZxLI0vFlz/gx3x
			O2K6793VtouyQTj5GmPESJ3VXqARj9AZPMe8wJ3HkYL2s+gcHqHnnELcWZSOlnlpUtDl5fDR
			6UvzsTCnzUKXNdnL0zVP9sdzMuwptHIpPu0PUfaSOprR/uXa41ai0HL4AM/Hl5xj0fPE7lNI
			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
			i9XEKm6lRHZ+5vrIPlMHvgXJ3o0tNAM9TNAcIDpwNdfBW89LVgSPWsm+h/MsEsS8BMcwaKxG
			ZdA+yBpS/78EiuK3xuIXpT7xXwLSbp9/QKXZkEIXY3qnGPbjW/1rxti/1zNUB9WJaDqJTkIM
			nUqnxuzh638A/YNbxA0KZW5kc3RyZWFtDWVuZG9iag02MyAwIG9iag08PC9Bc2NlbnQgOTYz
			L0F2Z1dpZHRoIDUyNS9DYXBIZWlnaHQgNzU4L0Rlc2NlbnQgLTI0Mi9GbGFncyAzMi9Gb250
			QkJveFstMjA1IC0yNDIgOTc1IDc1OF0vRm9udEZpbGUyIDYyIDAgUi9Gb250TmFtZS9CQ0RH
			RUUrQXZlbmlyIzIwTmV4dCMyMExUIzIwUHJvL0ZvbnRXZWlnaHQgNDAwL0l0YWxpY0FuZ2xl
			IDAvTWF4V2lkdGggMTE4MC9TdGVtViA1Mi9UeXBlL0ZvbnREZXNjcmlwdG9yL1hIZWlnaHQg
			MjUwPj4NZW5kb2JqDTY0IDAgb2JqDVsyNjAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAw
			IDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAw
			IDAgMCAwIDAgMCAwIDAgMCAwIDUzNCAwIDAgMCAwIDAgMCAwIDI1MCAwIDAgMjUyIDAgNTgx
			IDAgMCAwIDAgMCAzMTcgMCAwIDc0Nl0NZW5kb2JqDTY1IDAgb2JqDTw8L0FzY2VudCA3NTAv
			QXZnV2lkdGggNTIxL0NhcEhlaWdodCA3NTAvRGVzY2VudCAtMjUwL0ZsYWdzIDMyL0ZvbnRC
			Qm94Wy01MDMgLTI1MCAxMjQwIDc1MF0vRm9udE5hbWUvQ2FsaWJyaS9Gb250V2VpZ2h0IDQw
			MC9JdGFsaWNBbmdsZSAwL01heFdpZHRoIDE3NDMvU3RlbVYgNTIvVHlwZS9Gb250RGVzY3Jp
			cHRvci9YSGVpZ2h0IDI1MD4+DWVuZG9iag02NiAwIG9iag1bMjI2IDAgMCAwIDAgMCAwIDIy
			MSAzMDMgMzAzIDAgMCAyNTAgMzA2IDI1MiAzODYgNTA3IDUwNyA1MDcgNTA3IDUwNyA1MDcg
			NTA3IDUwNyA1MDcgNTA3IDI2OCAyNjggMCAwIDAgMCAwIDU3OSA1NDQgNTMzIDYxNSA0ODgg
			NDU5IDYzMSA2MjMgMjUyIDMxOSA1MjAgNDIwIDg1NSA2NDYgNjYyIDUxNyAwIDU0MyA0NTkg
			NDg3IDY0MiA1NjcgODkwIDUxOSA0ODcgMCAzMDcgMCAzMDcgMCAwIDAgNDc5IDUyNSA0MjMg
			NTI1IDQ5OCAzMDUgNDcxIDUyNSAyMzAgMjM5IDQ1NSAyMzAgNzk5IDUyNSA1MjcgNTI1IDUy
			NSAzNDkgMzkxIDMzNSA1MjUgNDUyIDcxNSA0MzMgNDUzIDM5NSAwIDAgMCAwIDAgMCAwIDAg
			MCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAg
			MCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAwIDAgMCAyOTJdDWVuZG9i
			ag0xIDAgb2JqDTw8L0sgMiAwIFIvUGFyZW50VHJlZSAzIDAgUi9QYXJlbnRUcmVlTmV4dEtl
			eSAxL1JvbGVNYXAgNCAwIFIvVHlwZS9TdHJ1Y3RUcmVlUm9vdD4+DWVuZG9iag0yIDAgb2Jq
			DTw8L0tbNDggMCBSIDQ3IDAgUiA0NiAwIFIgNDUgMCBSIDQ0IDAgUiA0MyAwIFIgNDIgMCBS
			IDQxIDAgUiA0MCAwIFIgMzkgMCBSIDM4IDAgUiAzNyAwIFIgMzYgMCBSIDM1IDAgUiAzNCAw
			IFIgMzMgMCBSIDMyIDAgUiAzMSAwIFIgMzAgMCBSIDI5IDAgUiAyOCAwIFIgMjcgMCBSXS9Q
			IDEgMCBSL1MvRG9jdW1lbnQ+Pg1lbmRvYmoNMyAwIG9iag08PC9OdW1zWzBbNSAwIFIgNSAw
			IFIgNSAwIFIgNiAwIFIgNyAwIFIgOCAwIFIgOCAwIFIgOCAwIFIgOCAwIFIgOSAwIFIgOSAw
			IFIgMTAgMCBSIDExIDAgUiAxMiAwIFIgMTMgMCBSIDE0IDAgUiAxNSAwIFIgMTYgMCBSIDE3
			IDAgUiAxOCAwIFIgMTkgMCBSIDIwIDAgUiAyMSAwIFIgMjIgMCBSIDIzIDAgUiAyNCAwIFIg
			MjQgMCBSIDI0IDAgUiAyNCAwIFIgMjQgMCBSIDI0IDAgUiAyNSAwIFIgMjUgMCBSIDI2IDAg
			UiAyNiAwIFIgMjYgMCBSIDI2IDAgUl1dPj4NZW5kb2JqDTQgMCBvYmoNPDwvQW5ub3RhdGlv
			bi9TZWN0L0FydGlmYWN0L1NlY3QvQ2hhcnQvU2VjdC9DaGFydHNoZWV0L1BhcnQvQ29tbWVu
			dEFuY2hvci9TcGFuL0RpYWdyYW0vRmlndXJlL0RpYWxvZ3NoZWV0L1BhcnQvRW5kbm90ZS9O
			b3RlL0Zvb3Rlci9TZWN0L0Zvb3Rub3RlL05vdGUvSGVhZGVyL1NlY3QvSW5saW5lU2hhcGUv
			U2VjdC9NYWNyb3NoZWV0L1BhcnQvTm90ZXMvU2VjdC9TbGlkZS9TZWN0L1RleHRib3gvU2Vj
			dC9UaXRsZS9IMS9Xb3JrYm9vay9Eb2N1bWVudC9Xb3Jrc2hlZXQvUGFydD4+DWVuZG9iag01
			IDAgb2JqDTw8L0tbMCAxIDJdL1AgNDggMCBSL1BnIDU0IDAgUi9TL1NwYW4+Pg1lbmRvYmoN
			NiAwIG9iag08PC9LIDMvUCA0NyAwIFIvUGcgNTQgMCBSL1MvU3Bhbj4+DWVuZG9iag03IDAg
			b2JqDTw8L0sgNC9QIDQ2IDAgUi9QZyA1NCAwIFIvUy9TcGFuPj4NZW5kb2JqDTggMCBvYmoN
			PDwvS1s1IDYgNyA4XS9QIDQ1IDAgUi9QZyA1NCAwIFIvUy9TcGFuPj4NZW5kb2JqDTkgMCBv
			YmoNPDwvS1s5IDEwXS9QIDQ0IDAgUi9QZyA1NCAwIFIvUy9TcGFuPj4NZW5kb2JqDTEwIDAg
			b2JqDTw8L0sgMTEvUCA0MyAwIFIvUGcgNTQgMCBSL1MvU3Bhbj4+DWVuZG9iag0xMSAwIG9i
			ag08PC9LIDEyL1AgNDIgMCBSL1BnIDU0IDAgUi9TL1NwYW4+Pg1lbmRvYmoNMTIgMCBvYmoN
			PDwvSyAxMy9QIDQxIDAgUi9QZyA1NCAwIFIvUy9TcGFuPj4NZW5kb2JqDTEzIDAgb2JqDTw8
			L0sgMTQvUCA0MCAwIFIvUGcgNTQgMCBSL1MvU3Bhbj4+DWVuZG9iag0xNCAwIG9iag08PC9L
			IDE1L1AgMzkgMCBSL1BnIDU0IDAgUi9TL1NwYW4+Pg1lbmRvYmoNMTUgMCBvYmoNPDwvSyAx
			Ni9QIDM4IDAgUi9QZyA1NCAwIFIvUy9TcGFuPj4NZW5kb2JqDTE2IDAgb2JqDTw8L0sgMTcv
			UCAzNyAwIFIvUGcgNTQgMCBSL1MvU3Bhbj4+DWVuZG9iag0xNyAwIG9iag08PC9LIDE4L1Ag
			MzYgMCBSL1BnIDU0IDAgUi9TL1NwYW4+Pg1lbmRvYmoNMTggMCBvYmoNPDwvSyAxOS9QIDM1
			IDAgUi9QZyA1NCAwIFIvUy9TcGFuPj4NZW5kb2JqDTE5IDAgb2JqDTw8L0sgMjAvUCAzNCAw
			IFIvUGcgNTQgMCBSL1MvU3Bhbj4+DWVuZG9iag0yMCAwIG9iag08PC9LIDIxL1AgMzMgMCBS
			L1BnIDU0IDAgUi9TL1NwYW4+Pg1lbmRvYmoNMjEgMCBvYmoNPDwvSyAyMi9QIDMyIDAgUi9Q
			ZyA1NCAwIFIvUy9TcGFuPj4NZW5kb2JqDTIyIDAgb2JqDTw8L0sgMjMvUCAzMSAwIFIvUGcg
			NTQgMCBSL1MvU3Bhbj4+DWVuZG9iag0yMyAwIG9iag08PC9LIDI0L1AgMzAgMCBSL1BnIDU0
			IDAgUi9TL1NwYW4+Pg1lbmRvYmoNMjQgMCBvYmoNPDwvS1syNSAyNiAyNyAyOCAyOSAzMF0v
			UCAyOSAwIFIvUGcgNTQgMCBSL1MvU3Bhbj4+DWVuZG9iag0yNSAwIG9iag08PC9LWzMxIDMy
			XS9QIDI4IDAgUi9QZyA1NCAwIFIvUy9TcGFuPj4NZW5kb2JqDTI2IDAgb2JqDTw8L0tbMzMg
			MzQgMzUgMzZdL1AgMjcgMCBSL1BnIDU0IDAgUi9TL1NwYW4+Pg1lbmRvYmoNMjcgMCBvYmoN
			PDwvSyAyNiAwIFIvUCAyIDAgUi9QZyA1NCAwIFIvUy9QPj4NZW5kb2JqDTI4IDAgb2JqDTw8
			L0sgMjUgMCBSL1AgMiAwIFIvUGcgNTQgMCBSL1MvUD4+DWVuZG9iag0yOSAwIG9iag08PC9L
			IDI0IDAgUi9QIDIgMCBSL1BnIDU0IDAgUi9TL1A+Pg1lbmRvYmoNMzAgMCBvYmoNPDwvSyAy
			MyAwIFIvUCAyIDAgUi9QZyA1NCAwIFIvUy9QPj4NZW5kb2JqDTMxIDAgb2JqDTw8L0sgMjIg
			MCBSL1AgMiAwIFIvUGcgNTQgMCBSL1MvUD4+DWVuZG9iag0zMiAwIG9iag08PC9LIDIxIDAg
			Ui9QIDIgMCBSL1BnIDU0IDAgUi9TL1A+Pg1lbmRvYmoNMzMgMCBvYmoNPDwvSyAyMCAwIFIv
			UCAyIDAgUi9QZyA1NCAwIFIvUy9QPj4NZW5kb2JqDTM0IDAgb2JqDTw8L0sgMTkgMCBSL1Ag
			MiAwIFIvUGcgNTQgMCBSL1MvUD4+DWVuZG9iag0zNSAwIG9iag08PC9LIDE4IDAgUi9QIDIg
			MCBSL1BnIDU0IDAgUi9TL1A+Pg1lbmRvYmoNMzYgMCBvYmoNPDwvSyAxNyAwIFIvUCAyIDAg
			Ui9QZyA1NCAwIFIvUy9QPj4NZW5kb2JqDTM3IDAgb2JqDTw8L0sgMTYgMCBSL1AgMiAwIFIv
			UGcgNTQgMCBSL1MvUD4+DWVuZG9iag0zOCAwIG9iag08PC9LIDE1IDAgUi9QIDIgMCBSL1Bn
			IDU0IDAgUi9TL1A+Pg1lbmRvYmoNMzkgMCBvYmoNPDwvSyAxNCAwIFIvUCAyIDAgUi9QZyA1
			NCAwIFIvUy9QPj4NZW5kb2JqDTQwIDAgb2JqDTw8L0sgMTMgMCBSL1AgMiAwIFIvUGcgNTQg
			MCBSL1MvUD4+DWVuZG9iag00MSAwIG9iag08PC9LIDEyIDAgUi9QIDIgMCBSL1BnIDU0IDAg
			Ui9TL1A+Pg1lbmRvYmoNNDIgMCBvYmoNPDwvSyAxMSAwIFIvUCAyIDAgUi9QZyA1NCAwIFIv
			Uy9QPj4NZW5kb2JqDTQzIDAgb2JqDTw8L0sgMTAgMCBSL1AgMiAwIFIvUGcgNTQgMCBSL1Mv
			UD4+DWVuZG9iag00NCAwIG9iag08PC9LIDkgMCBSL1AgMiAwIFIvUGcgNTQgMCBSL1MvUD4+
			DWVuZG9iag00NSAwIG9iag08PC9LIDggMCBSL1AgMiAwIFIvUGcgNTQgMCBSL1MvUD4+DWVu
			ZG9iag00NiAwIG9iag08PC9LIDcgMCBSL1AgMiAwIFIvUGcgNTQgMCBSL1MvUD4+DWVuZG9i
			ag00NyAwIG9iag08PC9LIDYgMCBSL1AgMiAwIFIvUGcgNTQgMCBSL1MvUD4+DWVuZG9iag00
			OCAwIG9iag08PC9LIDUgMCBSL1AgMiAwIFIvUGcgNTQgMCBSL1MvUD4+DWVuZG9iag00OSAw
			IG9iag08PC9Db3VudCAxL0tpZHNbNTQgMCBSXS9UeXBlL1BhZ2VzPj4NZW5kb2JqDTUwIDAg
			b2JqDTw8L0xlbmd0aCAzNTUzL1N1YnR5cGUvWE1ML1R5cGUvTWV0YWRhdGE+PnN0cmVhbQ0K
			PD94cGFja2V0IGJlZ2luPSLvu78iIGlkPSJXNU0wTXBDZWhpSHpyZVN6TlRjemtjOWQiPz4K
			PHg6eG1wbWV0YSB4bWxuczp4PSJhZG9iZTpuczptZXRhLyIgeDp4bXB0az0iQWRvYmUgWE1Q
			IENvcmUgNS42LWMwMTcgOTEuMTY0NDY0LCAyMDIwLzA2LzE1LTEwOjIwOjA1ICAgICAgICAi
			PgogICA8cmRmOlJERiB4bWxuczpyZGY9Imh0dHA6Ly93d3cudzMub3JnLzE5OTkvMDIvMjIt
			cmRmLXN5bnRheC1ucyMiPgogICAgICA8cmRmOkRlc2NyaXB0aW9uIHJkZjphYm91dD0iIgog
			ICAgICAgICAgICB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iCiAg
			ICAgICAgICAgIHhtbG5zOmRjPSJodHRwOi8vcHVybC5vcmcvZGMvZWxlbWVudHMvMS4xLyIK
			ICAgICAgICAgICAgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9t
			bS8iCiAgICAgICAgICAgIHhtbG5zOnBkZj0iaHR0cDovL25zLmFkb2JlLmNvbS9wZGYvMS4z
			LyI+CiAgICAgICAgIDx4bXA6TW9kaWZ5RGF0ZT4yMDI2LTEyLTA4VDE3OjMxOjQxKzAzOjAw
			PC94bXA6TW9kaWZ5RGF0ZT4KICAgICAgICAgPHhtcDpDcmVhdGVEYXRlPjIwMjYtMTItMDhU
			MTU6NDQ6MzUrMDM6MDA8L3htcDpDcmVhdGVEYXRlPgogICAgICAgICA8eG1wOk1ldGFkYXRh
			RGF0ZT4yMDI2LTEyLTA4VDE3OjMxOjQxKzAzOjAwPC94bXA6TWV0YWRhdGFEYXRlPgogICAg
			ICAgICA8eG1wOkNyZWF0b3JUb29sPk1pY3Jvc29mdMKuIFdvcmQgcG91ciBNaWNyb3NvZnTC
			oDM2NTwveG1wOkNyZWF0b3JUb29sPgogICAgICAgICA8ZGM6Zm9ybWF0PmFwcGxpY2F0aW9u
			L3BkZjwvZGM6Zm9ybWF0PgogICAgICAgICA8ZGM6dGl0bGU+CiAgICAgICAgICAgIDxyZGY6
			QWx0PgogICAgICAgICAgICAgICA8cmRmOmxpIHhtbDpsYW5nPSJ4LWRlZmF1bHQiLz4KICAg
			ICAgICAgICAgPC9yZGY6QWx0PgogICAgICAgICA8L2RjOnRpdGxlPgogICAgICAgICA8ZGM6
			ZGVzY3JpcHRpb24+CiAgICAgICAgICAgIDxyZGY6QWx0PgogICAgICAgICAgICAgICA8cmRm
			OmxpIHhtbDpsYW5nPSJ4LWRlZmF1bHQiPklBTEE8L3JkZjpsaT4KICAgICAgICAgICAgPC9y
			ZGY6QWx0PgogICAgICAgICA8L2RjOmRlc2NyaXB0aW9uPgogICAgICAgICA8ZGM6Y3JlYXRv
			cj4KICAgICAgICAgICAgPHJkZjpTZXEvPgogICAgICAgICA8L2RjOmNyZWF0b3I+CiAgICAg
			ICAgIDx4bXBNTTpEb2N1bWVudElEPnV1aWQ6MDU4NTE4OTEtY2FjYi00MWJhLTkzZmYtNTVk
			ZDFhYjZlOTlhPC94bXBNTTpEb2N1bWVudElEPgogICAgICAgICA8eG1wTU06SW5zdGFuY2VJ
			RD51dWlkOjA5YWJmMWRmLTZiNGUtNDY1MC1hNWI3LTFlYTljMjE1N2I2NjwveG1wTU06SW5z
			dGFuY2VJRD4KICAgICAgICAgPHBkZjpQcm9kdWNlcj5NaWNyb3NvZnTCriBXb3JkIHBvdXIg
			TWljcm9zb2Z0wqAzNjU8L3BkZjpQcm9kdWNlcj4KICAgICAgPC9yZGY6RGVzY3JpcHRpb24+
			CiAgIDwvcmRmOlJERj4KPC94OnhtcG1ldGE+CiAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgIAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAK
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIAogICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgCiAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAKICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgIAogICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgIAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgCiAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAKICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIAogICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgCiAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgIAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
			ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIAogICAg
			ICAgICAgICAgICAgICAgICAgICAgICAKPD94cGFja2V0IGVuZD0idyI/Pg0KZW5kc3RyZWFt
			DWVuZG9iag01MSAwIG9iag08PC9DcmVhdGlvbkRhdGUoRDoyMDI2MTIwODE1NDQzNSswMycw
			MCcpL0NyZWF0b3IoTWljcm9zb2Z0riBXb3JkIHBvdXIgTWljcm9zb2Z0IDM2NSkvTW9kRGF0
			ZShEOjIwMjYxMjA4MTczMTQxKzAzJzAwJykvUHJvZHVjZXIoTWljcm9zb2Z0riBXb3JkIHBv
			dXIgTWljcm9zb2Z0IDM2NSkvU3ViamVjdChJQUxBKS9UaXRsZSgpPj4NZW5kb2JqDXhyZWYN
			CjAgNTINCjAwMDAwMDAwMDAgNjU1MzUgZg0KMDAwMDAxNzY2MCAwMDAwMCBuDQowMDAwMDE3
			NzU5IDAwMDAwIG4NCjAwMDAwMTc5NTUgMDAwMDAgbg0KMDAwMDAxODIzMiAwMDAwMCBuDQow
			MDAwMDE4NTIxIDAwMDAwIG4NCjAwMDAwMTg1NzYgMDAwMDAgbg0KMDAwMDAxODYyNiAwMDAw
			MCBuDQowMDAwMDE4Njc2IDAwMDAwIG4NCjAwMDAwMTg3MzMgMDAwMDAgbg0KMDAwMDAxODc4
			NyAwMDAwMCBuDQowMDAwMDE4ODM5IDAwMDAwIG4NCjAwMDAwMTg4OTEgMDAwMDAgbg0KMDAw
			MDAxODk0MyAwMDAwMCBuDQowMDAwMDE4OTk1IDAwMDAwIG4NCjAwMDAwMTkwNDcgMDAwMDAg
			bg0KMDAwMDAxOTA5OSAwMDAwMCBuDQowMDAwMDE5MTUxIDAwMDAwIG4NCjAwMDAwMTkyMDMg
			MDAwMDAgbg0KMDAwMDAxOTI1NSAwMDAwMCBuDQowMDAwMDE5MzA3IDAwMDAwIG4NCjAwMDAw
			MTkzNTkgMDAwMDAgbg0KMDAwMDAxOTQxMSAwMDAwMCBuDQowMDAwMDE5NDYzIDAwMDAwIG4N
			CjAwMDAwMTk1MTUgMDAwMDAgbg0KMDAwMDAxOTU4MyAwMDAwMCBuDQowMDAwMDE5NjM5IDAw
			MDAwIG4NCjAwMDAwMTk3MDEgMDAwMDAgbg0KMDAwMDAxOTc1MyAwMDAwMCBuDQowMDAwMDE5
			ODA1IDAwMDAwIG4NCjAwMDAwMTk4NTcgMDAwMDAgbg0KMDAwMDAxOTkwOSAwMDAwMCBuDQow
			MDAwMDE5OTYxIDAwMDAwIG4NCjAwMDAwMjAwMTMgMDAwMDAgbg0KMDAwMDAyMDA2NSAwMDAw
			MCBuDQowMDAwMDIwMTE3IDAwMDAwIG4NCjAwMDAwMjAxNjkgMDAwMDAgbg0KMDAwMDAyMDIy
			MSAwMDAwMCBuDQowMDAwMDIwMjczIDAwMDAwIG4NCjAwMDAwMjAzMjUgMDAwMDAgbg0KMDAw
			MDAyMDM3NyAwMDAwMCBuDQowMDAwMDIwNDI5IDAwMDAwIG4NCjAwMDAwMjA0ODEgMDAwMDAg
			bg0KMDAwMDAyMDUzMyAwMDAwMCBuDQowMDAwMDIwNTg1IDAwMDAwIG4NCjAwMDAwMjA2MzYg
			MDAwMDAgbg0KMDAwMDAyMDY4NyAwMDAwMCBuDQowMDAwMDIwNzM4IDAwMDAwIG4NCjAwMDAw
			MjA3ODkgMDAwMDAgbg0KMDAwMDAyMDg0MCAwMDAwMCBuDQowMDAwMDIwODkzIDAwMDAwIG4N
			CjAwMDAwMjQ1MjQgMDAwMDAgbg0KdHJhaWxlcg0KPDwvU2l6ZSA1Mi9JRFs8RDY1NjkwN0RB
			QzU1MjI0NkFDNkNFNTU1MEEwMUFBNTk+PEFGMjEyNjk1RTM1RUVENDE5NjQ1NzU4NDI3NkJC
			RDgyPl0+Pg0Kc3RhcnR4cmVmDQoxMTYNCiUlRU9GDQo=</xsl:text>
	</xsl:variable>
	
	<xsl:variable name="IALA-AISM-Logo">
		<xsl:text>data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAJQAAADLCAIAAAAHhi2hAAAAAXNSR0IArs4c6QAAAARnQU1B
			AACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAFpGSURBVHhe7Z0FnJTV9/+HkC5FQEkB
			AUFEDFAxMDAAFRVUFLH9KooKgoqiYIGEimIgKhiUotKxPd2z3d1Nd+//PXPWy+MQu4srLL+/
			h/N6Xve5z83zuaeemR10PR6aXyW++JGv/1X2m65C9uteIft1r5D9ulc793i4aqztqxv9SUSV
			+NHP3P8q+01XIft1r5D9ulfIft2rnUd/6qoSa/vq9J6tVeKw8E3/KvtNVyH7da+Q/bpXyH7d
			q531ni1VYm1fXZh7S5U41FP6r7LfdBWyX/cK2a97hezXvdo5zL25Sqztq7M4MqvEVkf6v8p+
			01XIft0rZL/uFbJf92pniyO7SqztqzNa06rEJmvKv8p+01XIft0rZL/uFbJf92pnozWjSqzt
			qwt25laJw+w5/yr7TVch+3WvkP26V8h+3audgx0FVWJtX12IM69KrHfk/qvsN12F7Ne9Qvbr
			XiH7da92DnEWVom1fXVhzszjcrAtLdCSYonM32hMDLKmWiLypN5orx62uHKs7jwf58ImR5Ye
			s2DPXBMaa48pCnNmhNjTWQAzsoZAc7LMfixrx6wMhzky2FqAKckcnmuOyNtgSDB5ckJsaabw
			HIMrS+/M1HOVgq/s173a2cARsWUZ3cg5Ve/MdURvohBiyw5z5ByXtX1PCJ4rvpTVG9zZbFXv
			ymSroY4Mo+dvnf8hg1+oJS3YmEzZ7MwxObO5AhjS5LgwtXdSe7oI0W95irUDVoatkfmAxGlg
			TFN4LkfEGpUPM50XPC8zneJ/HTyTuyDUzrnJM4cXUgg0p4faWEmeH2aKtX1PCN5GU3KIPUPv
			zAqxpW80JXENtWcYXNl6R/VwiCXD5M4PNKYGGFKMzlwDzMqcaEN+mDNro9E7oz26iDUAp9Gd
			47c8xX7DVsgB7MuWzhRGTy7DUl4XFh/M7hxAlQ2EbNk7rBdFb9mve7VzGDFkRKHRnWfy5Oud
			ORsMLC+TGuqPy9q+JzGb6Z7ELY6YYntMcbA1zbsNV3YQhb/3P2UOsWZYPAWh1kyzp8AeWQyW
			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
			</xsl:text>
	</xsl:variable>
	
	<xsl:variable name="Image-Blank-Page-Watermark">
		<xsl:text>data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAyYAAABECAYAAAB04yH+AAAACXBIWXMAAB78AAAe/AERZQie
			AAAIEWlUWHRYTUw6Y29tLmFkb2JlLnhtcAAAAAAAPD94cGFja2V0IGJlZ2luPSLvu78iIGlk
			PSJXNU0wTXBDZWhpSHpyZVN6TlRjemtjOWQiPz4gPHg6eG1wbWV0YSB4bWxuczp4PSJhZG9i
			ZTpuczptZXRhLyIgeDp4bXB0az0iQWRvYmUgWE1QIENvcmUgNi4wLWMwMDIgNzkuMTY0MzYw
			LCAyMDIwLzAyLzEzLTAxOjA3OjIyICAgICAgICAiPiA8cmRmOlJERiB4bWxuczpyZGY9Imh0
			dHA6Ly93d3cudzMub3JnLzE5OTkvMDIvMjItcmRmLXN5bnRheC1ucyMiPiA8cmRmOkRlc2Ny
			aXB0aW9uIHJkZjphYm91dD0iIiB4bWxuczpwZGY9Imh0dHA6Ly9ucy5hZG9iZS5jb20vcGRm
			LzEuMy8iIHhtbG5zOnhtcD0iaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wLyIgeG1sbnM6
			eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9tbS8iIHhtbG5zOnN0RXZ0PSJo
			dHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVzb3VyY2VFdmVudCMiIHhtbG5z
			OnN0UmVmPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVzb3VyY2VSZWYj
			IiB4bWxuczpkYz0iaHR0cDovL3B1cmwub3JnL2RjL2VsZW1lbnRzLzEuMS8iIHhtbG5zOnBo
			b3Rvc2hvcD0iaHR0cDovL25zLmFkb2JlLmNvbS9waG90b3Nob3AvMS4wLyIgcGRmOlByb2R1
			Y2VyPSJNaWNyb3NvZnTCriBXb3JkIHBvdXIgTWljcm9zb2Z0wqAzNjUiIHhtcDpDcmVhdG9y
			VG9vbD0iTWljcm9zb2Z0wq4gV29yZCBwb3VyIE1pY3Jvc29mdMKgMzY1IiB4bXA6Q3JlYXRl
			RGF0ZT0iMjAyMS0xMS0yNFQxNTo1MzozNSswMTowMCIgeG1wOk1vZGlmeURhdGU9IjIwMjYt
			MTItMThUMTA6MTA6MzQrMDM6MDAiIHhtcDpNZXRhZGF0YURhdGU9IjIwMjYtMTItMThUMTA6
			MTA6MzQrMDM6MDAiIHhtcE1NOkRvY3VtZW50SUQ9ImFkb2JlOmRvY2lkOnBob3Rvc2hvcDph
			YzViMmU1Yy1hMGU1LTgzNGQtYTVhMy03ODgwY2EzMTI3OGIiIHhtcE1NOkluc3RhbmNlSUQ9
			InhtcC5paWQ6ZmIyMjI1NzYtODc1MC0yMTQwLWEzOTktN2IzMThkMWJmMDUyIiB4bXBNTTpP
			cmlnaW5hbERvY3VtZW50SUQ9InV1aWQ6NjQ3QzQ0OUUtNTNFNC00RDFFLTlDNDctNzBEOUIw
			Mzk1MzUzIiBkYzpmb3JtYXQ9ImltYWdlL3BuZyIgcGhvdG9zaG9wOkNvbG9yTW9kZT0iMyI+
			IDx4bXBNTTpIaXN0b3J5PiA8cmRmOlNlcT4gPHJkZjpsaSBzdEV2dDphY3Rpb249InNhdmVk
			IiBzdEV2dDppbnN0YW5jZUlEPSJ4bXAuaWlkOmI0ZmY3YmYwLTM1ZjAtMDk0ZS05NzhmLTc2
			MjgyMTE5ZDU4MyIgc3RFdnQ6d2hlbj0iMjAyNi0xMi0xOFQxMDoxMDozNCswMzowMCIgc3RF
			dnQ6c29mdHdhcmVBZ2VudD0iQWRvYmUgUGhvdG9zaG9wIDIxLjEgKFdpbmRvd3MpIiBzdEV2
			dDpjaGFuZ2VkPSIvIi8+IDxyZGY6bGkgc3RFdnQ6YWN0aW9uPSJkZXJpdmVkIiBzdEV2dDpw
			YXJhbWV0ZXJzPSJjb252ZXJ0ZWQgZnJvbSBhcHBsaWNhdGlvbi92bmQuYWRvYmUucGhvdG9z
			aG9wIHRvIGltYWdlL3BuZyIvPiA8cmRmOmxpIHN0RXZ0OmFjdGlvbj0ic2F2ZWQiIHN0RXZ0
			Omluc3RhbmNlSUQ9InhtcC5paWQ6ZmIyMjI1NzYtODc1MC0yMTQwLWEzOTktN2IzMThkMWJm
			MDUyIiBzdEV2dDp3aGVuPSIyMDI2LTEyLTE4VDEwOjEwOjM0KzAzOjAwIiBzdEV2dDpzb2Z0
			d2FyZUFnZW50PSJBZG9iZSBQaG90b3Nob3AgMjEuMSAoV2luZG93cykiIHN0RXZ0OmNoYW5n
			ZWQ9Ii8iLz4gPC9yZGY6U2VxPiA8L3htcE1NOkhpc3Rvcnk+IDx4bXBNTTpEZXJpdmVkRnJv
			bSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOmI0ZmY3YmYwLTM1ZjAtMDk0ZS05NzhmLTc2
			MjgyMTE5ZDU4MyIgc3RSZWY6ZG9jdW1lbnRJRD0idXVpZDo2NDdDNDQ5RS01M0U0LTREMUUt
			OUM0Ny03MEQ5QjAzOTUzNTMiIHN0UmVmOm9yaWdpbmFsRG9jdW1lbnRJRD0idXVpZDo2NDdD
			NDQ5RS01M0U0LTREMUUtOUM0Ny03MEQ5QjAzOTUzNTMiLz4gPGRjOmNyZWF0b3I+IDxyZGY6
			U2VxPiA8cmRmOmxpPldpbSB2YW4gZGVyIEhlaWpkZW48L3JkZjpsaT4gPC9yZGY6U2VxPiA8
			L2RjOmNyZWF0b3I+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRh
			PiA8P3hwYWNrZXQgZW5kPSJyIj8+a4h9UAAAQ45JREFUeNrtnel248iOhMFFm1097/+c02Vr
			JTk/Whh9DCFJylos2Znn+FT1vWWJzExsASBQdF1neeWVV1555ZVXXnnllVde37lqM7OiKF7p
			maOHzdFVXnnllVdeeeX1KF/iN/siKaexe9GzzOtJ9rTruv8CkxfZIP8pg43Sn7zyyiuvvPLK
			K69b+hJF8MPV/mBfpMCfZfDu3fH97UHv/5vP4kfvaf0im1Qdn7U6/pQiCI2ZHY5/Ng8UCP69
			k4gyC0NeeV0uOypHeeX1XYbZEvcz383XXCV8iHrAl3B/ooWjTYe8lt8v4LQ14o/8lPviMlGL
			L1bI/h3w7u0d371InKWehfqFWXbH97TGn6UEJQ/Z01cITGozW5jZ6vhnLVGcb9TGzNZmtrtj
			cEKkpQqEQZWbKra88vrtDt+Q7DQiO9mI5PXI+1nC8SwTRjk7Oa8dlNCXmIkv0ZrZ3sy28CX8
			nP1+zI+/vzz+fhXcEf/97dE3+SmByfz43svj36tAf+/hi+3vpMfdgdazKH/JWdwzKHmKPa0n
			IkaPWoqWuiL4Y2b/HP9eBr/XHDeqQDBwr8CkhoBGwnk4KrTN8U/LwUleefVAhkUgOy1kZwuA
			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
			AElFTkSuQmCC
			</xsl:text>
	</xsl:variable>
	
</xsl:stylesheet>

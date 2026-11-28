<?xml version="1.0" encoding="UTF-8"?><xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:fo="http://www.w3.org/1999/XSL/Format" xmlns:mn="https://www.metanorma.org/ns/standoc" xmlns:mnx="https://www.metanorma.org/ns/xslt" xmlns:mathml="http://www.w3.org/1998/Math/MathML" xmlns:xalan="http://xml.apache.org/xalan" xmlns:fox="http://xmlgraphics.apache.org/fop/extensions" xmlns:pdf="http://xmlgraphics.apache.org/fop/extensions/pdf" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:java="http://xml.apache.org/xalan/java" xmlns:barcode="http://barcode4j.krysalis.org/ns" xmlns:redirect="http://xml.apache.org/xalan/redirect" exclude-result-prefixes="java" extension-element-prefixes="redirect" version="1.0">
	<!-- WMO taste PDF stylesheet. Fork of data/iala/iala.xsl, reskinned
	     to the WMO corporate visual identity (June 2016) with IHO
	     conjunction hints. Applied to the base iho XSL via the
	     pdf stylesheet override flag. NEVER modify iho.standard.xsl
	     nor iho.specification.xsl. -->

	<xsl:variable name="marginTop">24</xsl:variable>
	<xsl:variable name="marginBottom">20</xsl:variable>
	<xsl:variable name="marginLeftRight1">28</xsl:variable>
	<xsl:variable name="marginLeftRight2">28</xsl:variable>

	<!-- CORPORATE COLOURS -->
	<xsl:variable name="color_corporate_blue">rgb(32, 86, 174)</xsl:variable>
	<xsl:variable name="color_corporate_light_blue">rgb(38, 184, 215)</xsl:variable>
	<xsl:variable name="color_corporate_yellow">rgb(248, 156, 14)</xsl:variable>
	<xsl:variable name="color_corporate_gradient_blue_start">rgb(34, 154, 59)</xsl:variable>
	<xsl:variable name="color_corporate_gradient_blue_end">rgb(45, 167, 73)</xsl:variable>

	<!-- PRIMARY COLOURS -->
	<xsl:variable name="color_primary_recommendation">rgb(32, 86, 174)</xsl:variable>
	<xsl:variable name="color_primary_recommendation_50">rgb(143, 170, 214)</xsl:variable>
	<xsl:variable name="color_primary_recommendation_20">rgb(226, 235, 247)</xsl:variable>
	<xsl:variable name="color_primary_model_course">rgb(102, 197, 68)</xsl:variable>
	<xsl:variable name="color_primary_model_course_50">rgb(198, 231, 181)</xsl:variable>
	<xsl:variable name="color_primary_model_course_20">rgb(238, 248, 233)</xsl:variable>
	<xsl:variable name="color_primary_">rgb(38, 184, 215)</xsl:variable>
	<xsl:variable name="color_primary_50">rgb(144, 219, 235)</xsl:variable>
	<xsl:variable name="color_primary_20">rgb(224, 243, 249)</xsl:variable>
	<xsl:variable name="color_primary_guideline">rgb(32, 86, 174)</xsl:variable>
	<xsl:variable name="color_primary_guideline_50">rgb(143, 170, 214)</xsl:variable>
	<xsl:variable name="color_primary_guideline_20">rgb(226, 235, 247)</xsl:variable>
	
	<!-- SECONDARY COLOURS -->
	<xsl:variable name="color_secondary_purple">rgb(248, 156, 14)</xsl:variable>
	<xsl:variable name="color_secondary_purple_50">rgb(251, 205, 134)</xsl:variable>
	<xsl:variable name="color_secondary_purple_20">rgb(253, 233, 205)</xsl:variable>
	<xsl:variable name="color_secondary_green">rgb(102, 197, 68)</xsl:variable>
	<xsl:variable name="color_secondary_green_50">rgb(198, 231, 181)</xsl:variable>
	<xsl:variable name="color_secondary_green_20">rgb(238, 248, 233)</xsl:variable>
	<xsl:variable name="color_secondary_red">rgb(230, 56, 17)</xsl:variable>
	<xsl:variable name="color_secondary_red_50">rgb(246, 174, 135)</xsl:variable>
	<xsl:variable name="color_secondary_red_20">rgb(253, 224, 208)</xsl:variable>
	<xsl:variable name="color_secondary_gray">rgb(87, 87, 86)</xsl:variable>
	<xsl:variable name="color_secondary_gray_50">rgb(157, 157, 156)</xsl:variable>
	<xsl:variable name="color_secondary_gray_20">rgb(218, 218, 218)</xsl:variable>
	<xsl:variable name="color_secondary_gray_10">rgb(237, 237, 237)</xsl:variable>

	<xsl:variable name="color_toc_title">rgb(47, 84, 150)</xsl:variable>
	<!-- Heading blue measured off WMO-No. 1364: rgb(47, 84, 150). -->
	<xsl:variable name="color_heading_blue">rgb(47, 84, 150)</xsl:variable>

	<!-- ============================================================ -->
	<!-- Document kind switches                                       -->
	<!-- ============================================================ -->
	<xsl:variable name="iala_doctype_alias" select="normalize-space(/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:doctype-alias)"/>
	<xsl:variable name="iala_is_report" select="$iala_doctype_alias = 'report'"/>
	<xsl:variable name="iala_is_manual" select="$iala_doctype_alias = 'manual'"/>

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
	<xsl:variable name="iala_is_letter" select="contains($iala_doctype_full_lc, 'letter')"/>
	<xsl:variable name="iala_is_resolution" select="not($iala_is_letter) and (contains($iala_doctype_full_lc, 'assembly') or contains($iala_doctype_full_lc, 'resolution'))"/>
	<xsl:variable name="iala_is_rescirc" select="$iala_is_letter or $iala_is_resolution"/>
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
		<xsl:choose>
			<xsl:when test="$iala_ga_ordinal = 1">st</xsl:when>
			<xsl:when test="$iala_ga_ordinal = 2">nd</xsl:when>
			<xsl:when test="$iala_ga_ordinal = 3">rd</xsl:when>
			<xsl:otherwise>th</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="iala_docdate" select="normalize-space(/mn:metanorma/mn:bibdata/mn:date[@type = 'published']/mn:on)"/>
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
	<xsl:variable name="iala_guide_family" select="not($iala_is_report) and not($iala_is_manual) and not($iala_is_rescirc) and not($iala_is_standard) and not($iala_is_recommendation)"/>
	<!-- the compact landscape rendering (7.5pt, tight paddings, equal
			column shares) is the reports/manuals published form -->
	<xsl:variable name="iala_compact_landscape" select="$iala_is_report or $iala_is_manual"/>

	<!-- the model courses print unnumbered PART banners and restart the
			clause numbering beneath each banner (flat overview, module-
			scoped M.x teaching modules); the model-course doctype sits in
			the language-tagged ext/doctype and the doctype alias, while
			the bare ext/doctype slot reads "standard" -->
	<xsl:variable name="iala_is_model_course" select="$iala_doctype_alias = 'model-course' or /mn:metanorma/mn:bibdata/mn:ext/mn:doctype[normalize-space(@language) = ''] = 'model-course'"/>
	<!-- the C0103-1 era prints the module rows as unnumbered "MODULE N"
			banners ("Module 1: Communication ..."); the C2007-1 era numbers
			them as ordinary clauses ("Module 1 - Introduction ...") -->
	<xsl:variable name="iala_mc_module_banner" select="$iala_is_model_course and /mn:metanorma/mn:sections//mn:clause[mn:title][starts-with(normalize-space(mn:title), 'Module ')][contains(mn:title, ':')]"/>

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
	<xsl:variable name="iala_year" select="substring(normalize-space(/mn:metanorma/mn:bibdata/mn:date[@type = 'published']/mn:on), 1, 4)"/>
	<!-- NaN comparisons are false, so unknown years stay out of every era -->
	<xsl:variable name="iala_era_legacy" select="number($iala_year) &lt; 2024"/>
	<xsl:variable name="iala_era_transitional" select="number($iala_year) &gt;= 2024 and number($iala_year) &lt; 2026"/>
	<xsl:variable name="iala_era_old" select="number($iala_year) &lt; 2026"/>
	<xsl:variable name="iala_is_standard" select="$iala_doctype_full = 'Standard'"/>
	<xsl:variable name="iala_is_recommendation" select="$iala_doctype_full = 'Recommendation'"/>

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
		<xsl:attribute name="font-family">Stone Sans ITC TT, Arial, Calibri, Cambria Math, <xsl:value-of select="$font_noto_sans"/></xsl:attribute>
		<xsl:attribute name="font-family-generic">Sans</xsl:attribute>
		<xsl:attribute name="font-size">10pt</xsl:attribute>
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
					
					<!-- WMO running header: the main title, as printed centred
					     in the page head (WMO-No. 1364). -->
					<title_header><xsl:value-of select="normalize-space(/mn:metanorma/mn:bibdata/mn:title[@type = 'main' and (@language = 'en' or normalize-space(@language) = '')])"/></title_header>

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

<!-- END layout-master-set -->

	<!-- Shadow of the base layout-master-set: identical masters except
	     the cover page, which is full-bleed with the WMO green field as
	     the region background. -->
<xsl:template name="layout-master-set">
		<fo:layout-master-set>
			<!-- cover page -->
			<fo:simple-page-master master-name="back-page" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="0mm" margin-bottom="0mm" margin-left="0mm" margin-right="0mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="cover-page" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="0mm" margin-bottom="0mm" margin-left="0mm" margin-right="0mm" background-color="{$wmo_cover_region_color}">
					<xsl:if test="normalize-space($wmo_cover_bg_image) != ''">
						<xsl:attribute name="background-image"><xsl:value-of select="normalize-space($wmo_cover_bg_image)"/></xsl:attribute>
						<xsl:attribute name="background-repeat">no-repeat</xsl:attribute>
					</xsl:if>
				</fo:region-body>
			</fo:simple-page-master>

			<fo:simple-page-master master-name="first" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="odd" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header-odd" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="odd-landscape" page-width="{$pageHeight}mm" page-height="{$pageWidth}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header-odd" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="even" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight2}mm" margin-right="{$marginLeftRight1}mm"/>
				<fo:region-before region-name="header-even" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight2}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight1}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="even-landscape" page-width="{$pageHeight}mm" page-height="{$pageWidth}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight2}mm" margin-right="{$marginLeftRight1}mm"/>
				<fo:region-before region-name="header-even" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight2}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight1}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="blankpage" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight2}mm" margin-right="{$marginLeftRight1}mm"/>
				<fo:region-before region-name="header-blank" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight2}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight1}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="blankpage-landscape" page-width="{$pageHeight}mm" page-height="{$pageWidth}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight2}mm" margin-right="{$marginLeftRight1}mm"/>
				<fo:region-before region-name="header-blank" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight2}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight1}mm"/>
			</fo:simple-page-master>
			<!-- Preface pages -->
			<fo:page-sequence-master master-name="preface">
				<fo:repeatable-page-master-alternatives>
					<!-- <fo:conditional-page-master-reference master-reference="first" page-position="first"/> -->
					<fo:conditional-page-master-reference master-reference="blankpage" blank-or-not-blank="blank"/>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="even"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="odd"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			<fo:page-sequence-master master-name="preface-landscape">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference master-reference="blankpage-landscape" blank-or-not-blank="blank"/>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="even-landscape"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="odd-landscape"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			<!-- Document pages -->
			<fo:page-sequence-master master-name="document">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference master-reference="blankpage" blank-or-not-blank="blank"/>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="even"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="odd"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			<fo:page-sequence-master master-name="document-portrait">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference master-reference="blankpage" blank-or-not-blank="blank"/>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="even"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="odd"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			<fo:page-sequence-master master-name="document-landscape">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference master-reference="blankpage-landscape" blank-or-not-blank="blank"/>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="even-landscape"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="odd-landscape"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>

			<!-- Index pages (two columns) -->
			<fo:simple-page-master master-name="index-odd" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm" xsl:use-attribute-sets="indexsect-region-body-style"/>
				<fo:region-before region-name="header-odd" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="index-even" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight2}mm" margin-right="{$marginLeftRight1}mm" xsl:use-attribute-sets="indexsect-region-body-style"/>
				<fo:region-before region-name="header-even" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight2}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight1}mm"/>
			</fo:simple-page-master>
			<fo:page-sequence-master master-name="index">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="index-even"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="index-odd"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
		</fo:layout-master-set>
	</xsl:template>

	<!-- Shared report-cover body (WMO-No. 1403): title block,
	     chip strip, tagline, blue logotype and WMO-No. label - the
	     outer cover and the title page print the identical body and
	     differ only in the Pantone background, so the inner cover
	     calls this with the first-master content-box shift
	     dx=-28 / dy=-24. Block tops carry the half-leading
	     correction ((line-height - font box)/2) so glyph tops land on
	     the measured positions: title 25pt at 119.0mm, subtitle 18pt
	     at 135.7mm, city and dates 16pt at 148.5 / 160.2mm, chips at
	     183.8mm, emblem 230mm, wordmark 261mm, WMO-No. 285.5mm. -->
	<xsl:template name="wmo_report_cover_body">
		<xsl:param name="dx" select="0"/>
		<xsl:param name="dy" select="0"/>
		<!-- Title block -->
		<fo:block-container absolute-position="absolute" left="{$dx + 30}mm" top="{$dy + 118.8}mm" width="150mm" height="70mm">
			<fo:block color="{$wmo_cover_text_ink}" font-family="PF Bague Sans Pro" font-size="25pt" line-height="30pt" font-weight="normal">
				<xsl:variable name="title">
					<xsl:call-template name="getVariableCopyOf"><xsl:with-param name="variable">title</xsl:with-param></xsl:call-template>
				</xsl:variable>
				<xsl:for-each select="xalan:nodeset($title)/item">
					<fo:block>
						<xsl:copy-of select="node()"/>
					</fo:block>
				</xsl:for-each>
			</fo:block>
		</fo:block-container>
		<xsl:if test="$wmo_report_subtitle != ''">
			<fo:block-container absolute-position="absolute" left="{$dx + 30}mm" top="{$dy + 135.2}mm" width="150mm" height="30mm">
				<fo:block color="{$wmo_cover_text_ink}" font-family="PF Bague Sans Pro" font-size="18pt" line-height="24pt" font-weight="normal">
					<xsl:value-of select="$wmo_report_subtitle"/>
				</fo:block>
			</fo:block-container>
		</xsl:if>
		<xsl:if test="$wmo_report_city != ''">
			<fo:block-container absolute-position="absolute" left="{$dx + 30}mm" top="{$dy + 148.3}mm" width="150mm">
				<fo:block color="{$wmo_cover_text_ink}" font-family="PF Bague Sans Pro" font-size="16pt" line-height="20pt" font-weight="normal">
					<xsl:value-of select="$wmo_report_city"/>
				</fo:block>
			</fo:block-container>
		</xsl:if>
		<xsl:variable name="wmo_report_dates">
			<xsl:choose>
				<xsl:when test="$wmo_report_date_from != '' and $wmo_report_date_to != ''">
					<xsl:choose>
						<xsl:when test="substring($wmo_report_date_from, 1, 7) = substring($wmo_report_date_to, 1, 7)">
							<xsl:variable name="merged">
								<xsl:call-template name="wmo_report_date_long">
									<xsl:with-param name="iso" select="concat(substring($wmo_report_date_from, 1, 8), substring($wmo_report_date_to, 9))"/>
								</xsl:call-template>
							</xsl:variable>
							<xsl:value-of select="concat(number(substring($wmo_report_date_from, 9, 2)), '&#8211;', $merged)"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:call-template name="wmo_report_date_long"><xsl:with-param name="iso" select="$wmo_report_date_from"/></xsl:call-template>
							<xsl:text>&#8211; </xsl:text>
							<xsl:call-template name="wmo_report_date_long"><xsl:with-param name="iso" select="$wmo_report_date_to"/></xsl:call-template>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:when>
				<xsl:when test="$wmo_report_date_on != ''">
					<xsl:call-template name="wmo_report_date_long"><xsl:with-param name="iso" select="$wmo_report_date_on"/></xsl:call-template>
				</xsl:when>
			</xsl:choose>
		</xsl:variable>
		<xsl:if test="normalize-space($wmo_report_dates) != ''">
			<fo:block-container absolute-position="absolute" left="{$dx + 30}mm" top="{$dy + 160}mm" width="150mm">
				<fo:block color="{$wmo_cover_text_ink}" font-family="PF Bague Sans Pro" font-size="16pt" line-height="20pt" font-weight="normal">
					<xsl:value-of select="normalize-space($wmo_report_dates)"/>
				</fo:block>
			</fo:block-container>
		</xsl:if>
		<!-- Colour band chips, left edge (template vectors) -->
		<fo:block-container absolute-position="absolute" left="{$dx}mm" top="{$dy + 183.8}mm" width="6mm" height="16mm" background-color="#00B5D5" font-size="0pt" role="SKIP">
			<fo:block font-size="0pt" role="SKIP"><fo:wrapper role="artifact">&#160;</fo:wrapper></fo:block>
		</fo:block-container>
		<fo:block-container absolute-position="absolute" left="{$dx}mm" top="{$dy + 199.8}mm" width="6mm" height="16mm" background-color="#70BF54" font-size="0pt" role="SKIP">
			<fo:block font-size="0pt" role="SKIP"><fo:wrapper role="artifact">&#160;</fo:wrapper></fo:block>
		</fo:block-container>
		<fo:block-container absolute-position="absolute" left="{$dx}mm" top="{$dy + 215.8}mm" width="6mm" height="16mm" background-color="#FAA61A" font-size="0pt" role="SKIP">
			<fo:block font-size="0pt" role="SKIP"><fo:wrapper role="artifact">&#160;</fo:wrapper></fo:block>
		</fo:block-container>
		<fo:block-container absolute-position="absolute" left="{$dx}mm" top="{$dy + 231.8}mm" width="6mm" height="65.2mm" background-color="#005BAA" font-size="0pt" role="SKIP">
			<fo:block font-size="0pt" role="SKIP"><fo:wrapper role="artifact">&#160;</fo:wrapper></fo:block>
		</fo:block-container>
		<!-- WEATHER CLIMATE WATER, reading upward beside the chips.
		     FOP rotates the content about the container origin and
		     swaps the width/height page footprint for oriented
		     containers: the 48x7 box below yields the 7mm-wide
		     vertical strip the template puts the tagline in. -->
		<fo:block-container absolute-position="absolute" left="{$dx + 6}mm" top="{$dy + 183.8}mm" width="48mm" height="7mm" reference-orientation="270" font-size="0pt" role="SKIP">
			<fo:block color="{$wmo_cover_text_ink}" font-family="PF Bague Sans Pro" font-size="11.3pt" wrap-option="no-wrap" text-align="start">WEATHER CLIMATE WATER</fo:block>
		</fo:block-container>

		<!-- WMO logotype: emblem above the full name -->
		<fo:block-container absolute-position="absolute" left="{$dx + 21}mm" top="{$dy + 230}mm" width="80mm">
			<fo:block font-size="0pt" role="SKIP">
				<fo:instream-foreign-object content-width="23mm" fox:alt-text="World Meteorological Organization emblem" fox:placement="Block">
					<xsl:copy-of select="$wmo_cover_emblem"/>
				</fo:instream-foreign-object>
			</fo:block>
		</fo:block-container>
		<fo:block-container absolute-position="absolute" left="{$dx + 30}mm" top="{$dy + 261}mm" width="80mm">
			<fo:block color="{$wmo_cover_ink}" font-family="PF Bague Sans Pro" font-size="10.5pt" letter-spacing="1.2pt" line-height="1.3">
				<fo:block>WORLD</fo:block>
				<fo:block>METEOROLOGICAL</fo:block>
				<fo:block>ORGANIZATION</fo:block>
			</fo:block>
		</fo:block-container>
		<!-- WMO-No. label -->
		<fo:block-container absolute-position="absolute" left="{$dx + 30}mm" top="{$dy + 285.5}mm" width="80mm">
			<fo:block color="{$wmo_cover_text_ink}" font-family="PF Bague Sans Pro" font-size="10pt" font-weight="normal">
				<xsl:call-template name="getVariable"><xsl:with-param name="variable">docidentifier</xsl:with-param></xsl:call-template>
			</fo:block>
		</fo:block-container>
	</xsl:template>

	<xsl:template name="cover-page">
		<xsl:param name="num"/>
		<fo:page-sequence master-reference="cover-page" force-page-count="no-force" initial-page-number="1">
			<fo:flow flow-name="xsl-region-body">
				<xsl:call-template name="insert_firstpage_id"><xsl:with-param name="num" select="$num"/></xsl:call-template>

				<!-- WMO signature cover: green field with sweeping arcs -->

				<!-- Cover image modes (presentation-metadata
				     wmo-cover-image-mode). "circle" (the B5 technical
				     template, guide p. 14): the publication supplies
				     cover-image.png, a rectangular PNG whose transparent
				     areas leave the photo visible inside the circle; it
				     overlays the abstract background, centred on the page.
				     "full-page": the publication supplies cover-image.jpg
				     and it becomes the page background itself. -->
				<xsl:if test="$wmo_cover_class = 'technical'">
					<xsl:choose>
						<xsl:when test="$wmo_cover_image_mode = 'full-page'"/>
						<xsl:otherwise>
							<fo:block-container absolute-position="absolute" left="49mm" top="112mm" width="112mm" height="112mm" font-size="0pt" role="SKIP">
								<fo:block font-size="0pt" role="SKIP">
									<fo:external-graphic src="url({concat($baseassetpath, '/cover-image.png')})" content-width="112mm" content-height="112mm" fox:alt-text="Cover image" fox:placement="Block"/>
								</fo:block>
							</fo:block-container>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:if>

				<!-- Cover furniture per wmo-coverpage.pdf (June 2016
				     template): title 30mm/57.5mm, edition 30mm/147.3mm,
				     emblem 21mm/230mm, wordmark 30mm/261mm, WMO-No.
				     30mm/285.5mm — all PF Bague Sans Pro, white. -->
				<!-- Cover body per class: the constituent-body report
				     covers (WMO-No. 1403) draw the whole cover body - the
				     mid-page title block, the chip strip, the tagline, the
				     blue logotype and the WMO-No. label - through the
				     shared report-cover template at the measured 1403
				     positions; the other classes keep the June 2016
				     template form: top title slot, edition line, verbatim
				     furniture overlay, white WMO-No. -->
				<xsl:choose>
					<xsl:when test="$wmo_is_report_cover">
						<xsl:call-template name="wmo_report_cover_body"/>
					</xsl:when>
					<xsl:otherwise>
						<!-- Title: Level 1 (25 pts), left-aligned -->
						<fo:block-container absolute-position="absolute" left="30mm" top="57.5mm" width="150mm" height="70mm">
							<fo:block color="{$wmo_cover_ink}" font-family="PF Bague Sans Pro" font-size="25pt" line-height="30pt" font-weight="normal">
								<xsl:variable name="title">
									<xsl:call-template name="getVariableCopyOf"><xsl:with-param name="variable">title</xsl:with-param></xsl:call-template>
								</xsl:variable>
								<xsl:for-each select="xalan:nodeset($title)/item">
									<fo:block>
										<xsl:copy-of select="node()"/>
									</fo:block>
								</xsl:for-each>
							</fo:block>
						</fo:block-container>

						<!-- Edition line, mid page as in the printed series -->
						<fo:block-container absolute-position="absolute" left="30mm" top="147.3mm" width="120mm">
							<fo:block color="{$wmo_cover_ink}" font-family="PF Bague Sans Pro" font-size="10pt" font-weight="normal">
								<xsl:value-of select="substring(normalize-space(/mn:metanorma/mn:bibdata/mn:date[@type = 'published']/mn:on), 1, 4)"/><xsl:text> edition</xsl:text>
							</fo:block>
						</fo:block-container>

						<!-- Cover furniture: chips, WEATHER CLIMATE WATER
						     tagline, emblem and wordmark lifted verbatim from
						     the June 2016 coverpage template PDF (vector paths
						     at the real dimensions). -->
					<fo:block-container absolute-position="absolute" left="0mm" top="0mm" width="210mm" height="297mm" font-size="0pt" role="SKIP">
							<fo:block font-size="0pt" role="SKIP">
								<fo:instream-foreign-object content-width="210mm" content-height="297mm" fox:alt-text="WMO cover furniture" fox:placement="Block">
									<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="210mm" height="297mm" viewBox="0 0 595.28 841.89"> <defs> <g> <g id="glyph-2-0"> <path d="M 0.06 -7.11 L -5.45 -5.11 L -5.45 -5.08 L 0.06 -3.06 L 0.06 -2.91 L -7.44 -0.09 L -7.44 -1.02 L -2.08 -3.02 L -2.08 -3.05 L -7.5 -5.02 L -7.5 -5.17 L -2.08 -7.17 L -2.08 -7.2 L -7.44 -9.19 L -7.44 -10.08 L 0.06 -7.28 Z M 0.06 -7.11 "/> </g> <g id="glyph-2-1"> <path d="M -0.77 -1.81 L -0.77 -5.94 L 0 -5.94 L 0 -0.91 L -7.45 -0.91 L -7.45 -5.66 L -6.7 -5.66 L -6.7 -1.81 L -4.3 -1.81 L -4.3 -5.38 L -3.55 -5.38 L -3.55 -1.81 Z M -0.77 -1.81 "/> </g> <g id="glyph-2-2"> <path d="M 0 -6.89 L 0 -5.97 L -1.69 -5.25 L -1.69 -1.75 L 0 -1.05 L 0 -0.16 L -7.53 -3.45 L -7.53 -3.62 Z M -5.75 -3.53 L -5.75 -3.48 L -2.34 -2.03 L -2.34 -4.98 Z M -5.75 -3.53 "/> </g> <g id="glyph-2-3"> <path d="M -7.47 -5.83 L -6.7 -5.83 L -6.7 -3.47 L 0 -3.47 L 0 -2.55 L -6.7 -2.55 L -6.7 -0.16 L -7.47 -0.16 Z M -7.47 -5.83 "/> </g> <g id="glyph-2-4"> <path d="M -7.45 -6.69 L 0 -6.69 L 0 -5.8 L -3.55 -5.8 L -3.55 -1.81 L 0 -1.81 L 0 -0.91 L -7.45 -0.91 L -7.45 -1.81 L -4.31 -1.81 L -4.31 -5.8 L -7.45 -5.8 Z M -7.45 -6.69 "/> </g> <g id="glyph-2-5"> <path d="M -7.45 -0.89 L -7.45 -3.55 C -7.45 -4.25 -7.24 -4.86 -6.83 -5.36 C -6.42 -5.88 -5.85 -6.14 -5.12 -6.14 C -4.59 -6.14 -4.11 -5.96 -3.67 -5.59 C -3.24 -5.24 -2.95 -4.74 -2.78 -4.11 L 0 -6.55 L 0 -5.42 L -3.12 -2.78 L -3.27 -2.78 C -3.3 -3.54 -3.48 -4.13 -3.81 -4.56 C -4.14 -5 -4.55 -5.22 -5.05 -5.22 C -5.57 -5.22 -5.97 -5.05 -6.27 -4.72 C -6.57 -4.39 -6.72 -3.96 -6.72 -3.42 L -6.72 -1.81 L 0 -1.81 L 0 -0.89 Z M -7.45 -0.89 "/> </g> <g id="glyph-2-6"> </g> <g id="glyph-2-7"> <path d="M -1.23 -6.62 L -0.41 -6.62 C -0.06 -6.05 0.11 -5.32 0.11 -4.44 C 0.11 -3.23 -0.24 -2.29 -0.95 -1.61 C -1.66 -0.93 -2.57 -0.59 -3.69 -0.59 C -4.79 -0.59 -5.72 -0.96 -6.47 -1.7 C -7.22 -2.43 -7.59 -3.36 -7.59 -4.48 C -7.59 -5.29 -7.48 -5.91 -7.25 -6.34 L -6.42 -6.34 C -6.68 -5.8 -6.81 -5.21 -6.81 -4.58 C -6.81 -3.71 -6.53 -2.99 -5.97 -2.41 C -5.41 -1.82 -4.64 -1.53 -3.69 -1.53 C -2.77 -1.53 -2.04 -1.79 -1.48 -2.31 C -0.94 -2.84 -0.67 -3.58 -0.67 -4.53 C -0.67 -5.24 -0.86 -5.94 -1.23 -6.62 Z M -1.23 -6.62 "/> </g> <g id="glyph-2-8"> <path d="M 0 -0.91 L -7.45 -0.91 L -7.45 -1.81 L -0.77 -1.81 L -0.77 -5.7 L 0 -5.7 Z M 0 -0.91 "/> </g> <g id="glyph-2-9"> <path d="M -7.45 -1.91 L 0 -1.91 L 0 -1 L -7.45 -1 Z M -7.45 -1.91 "/> </g> <g id="glyph-2-10"> <path d="M -5.31 -7.39 L -1.61 -4.69 L -1.61 -4.5 L -5.22 -1.8 L -5.2 -1.77 L 0 -1.77 L 0 -0.91 L -7.52 -0.91 L -7.52 -1.09 L -2.78 -4.61 L -7.52 -8.09 L -7.52 -8.28 L 0 -8.28 L 0 -7.41 L -2.64 -7.41 C -3.41 -7.41 -4.3 -7.42 -5.3 -7.42 Z M -5.31 -7.39 "/> </g> </g> <clipPath id="clip-0"> <path clip-rule="nonzero" d="M 0 0.46 L 594.55 0.46 L 594.55 841.32 L 0 841.32 Z M 0 0.46 "/> </clipPath>  <clipPath id="clip-1"> <path clip-rule="nonzero" d="M 0 651 L 17 651 L 17 841.32 L 0 841.32 Z M 0 651 "/> </clipPath> <clipPath id="clip-2"> <path clip-rule="nonzero" d="M 55.21 691 L 64 691 L 64 707 L 55.21 707 Z M 55.21 691 "/> </clipPath> <clipPath id="clip-3"> <path clip-rule="nonzero" d="M 84 775 L 96 775 L 96 785.98 L 84 785.98 Z M 84 775 "/> </clipPath> <clipPath id="clip-4"> <path clip-rule="nonzero" d="M 97 775 L 106 775 L 106 785.98 L 97 785.98 Z M 97 775 "/> </clipPath> <clipPath id="clip-5"> <path clip-rule="nonzero" d="M 106 775 L 115 775 L 115 785.98 L 106 785.98 Z M 106 775 "/> </clipPath> <clipPath id="clip-6"> <path clip-rule="nonzero" d="M 170 775 L 182 775 L 182 785.98 L 170 785.98 Z M 170 775 "/> </clipPath> <clipPath id="clip-7"> <path clip-rule="nonzero" d="M 72 656.63 L 109 656.63 L 109 693 L 72 693 Z M 72 656.63 "/> </clipPath> </defs> <g clip-path="url(#clip-0)"> </g> <g clip-path="url(#clip-1)"> <path fill-rule="nonzero" fill="rgb(0%, 35.7%, 66.7%)" fill-opacity="1" d="M 0 841.32 L 16.99 841.32 L 16.99 651.63 L 0 651.63 Z M 0 841.32 "/> </g> <path fill-rule="nonzero" fill="rgb(0%, 71%, 83.5%)" fill-opacity="1" d="M 0 566.03 L 16.99 566.03 L 16.99 520.73 L 0 520.73 Z M 0 566.03 "/> <path fill-rule="nonzero" fill="rgb(43.9%, 74.9%, 32.9%)" fill-opacity="1" d="M 0 611.33 L 16.99 611.33 L 16.99 566.03 L 0 566.03 Z M 0 611.33 "/> <path fill-rule="nonzero" fill="rgb(98%, 65.1%, 10.2%)" fill-opacity="1" d="M 0 656.63 L 16.99 656.63 L 16.99 611.33 L 0 611.33 Z M 0 656.63 "/> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> </g> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 74.59 700.48 L 74.29 701.08 L 73.83 701.11 L 73.52 701.9 L 73.12 702.72 L 73.11 703.91 L 71.36 703.92 L 71.08 704.09 L 70.29 704.06 L 69.8 703.57 L 69.2 703.64 L 68.68 703.85 L 68.04 703.77 L 67.84 704.09 L 67.67 704.89 L 67.63 705.93 L 68.03 706.27 L 67.99 707.31 L 68.79 708.05 L 68.89 706.88 L 69.7 707.29 L 69.77 706.73 L 70.26 707.08 L 70.29 707.6 L 70.79 707.67 L 71.5 708.32 L 71.85 709.04 L 72.76 709.36 L 72.88 709.79 L 74.54 711 L 76.79 711.29 L 77.4 712.02 L 78.52 711.79 L 79.22 711.63 L 80.38 711.54 L 80.59 710.89 L 79.87 709.3 L 78.73 707.79 L 78.68 706.65 L 78.66 706.09 L 78.09 705.45 L 78.12 704.69 L 78.41 704.19 L 78.26 703.52 L 77.74 703.64 L 77.8 702.37 L 77.02 700.96 L 77.09 700.54 L 76.78 700.06 L 77.03 699.64 L 77.59 699.57 L 77.75 698.83 L 78.41 698.62 L 78.44 697.92 L 78.22 697.58 L 78.48 696.93 L 79.04 696.62 L 79.5 696.69 L 79.55 697.73 L 79.78 697.88 L 79.54 698.11 L 79.71 698.49 L 79.68 699.06 L 79.39 699.42 L 79.76 700.71 L 80.11 700.07 L 80.38 700.17 L 80.78 700.57 L 82.02 700.67 L 82 701.09 L 82.47 700.97 L 82.68 701.45 L 83.09 701.71 L 83.41 701.77 L 83.34 702.28 L 83.68 701.78 L 83.74 702.63 L 84.19 702.98 L 84.22 702.28 L 84.55 702.15 L 84.57 701.49 L 85.19 701.05 L 85.21 700.53 L 85.9 700.7 L 86.12 699.81 L 86.66 699.08 L 86.91 698.43 L 87.41 698.64 L 87.39 699.16 L 87.11 699.39 L 87.42 699.68 L 86.95 699.9 L 86.57 700.07 L 86.6 700.4 L 86.46 700.63 L 86.12 700.9 L 85.96 701.46 L 85.58 701.82 C 85.58 701.82 86.12 702.12 86.26 702.09 C 86.4 702.04 87.41 702 87.41 702 L 87.52 701.57 L 87.9 701.4 L 88.5 701.34 L 88.69 700.3 L 89.13 699.62 L 88.55 698.98 L 88.37 699.02 L 88.22 699.29 L 88.25 698.45 L 87.85 698.1 L 87.88 697.53 L 87.43 697.23 L 87.36 697.66 L 87.17 697.83 L 86.95 697.63 L 87.25 697.04 L 87.21 696.75 L 86.89 696.83 L 86.42 697 L 86.39 696.62 L 86.62 696.68 L 87.04 696.51 L 86.93 695.89 L 87.99 695.79 L 88.52 695.3 L 88.5 694.59 L 88.83 694.51 L 88.84 694.23 L 88.57 694.17 L 88.54 693.79 L 88.87 693.57 L 89.52 693.31 L 89.54 693.03 L 88.23 693.3 L 87.86 693.24 L 87.93 692.68 L 87.7 692.76 L 87.31 693.26 L 87.15 693.78 L 86.39 694.21 L 85.75 694.14 L 85.54 693.61 L 85.17 693.59 L 84.97 694.06 L 84.32 694.07 L 83.28 693.46 L 82.23 693.23 L 81.57 693.53 L 80.45 693.76 L 79.6 694.29 L 79.41 694.47 L 79.73 694.57 L 80.34 694.37 L 80.94 694.2 L 81.22 694.31 L 81.11 694.54 L 80.56 694.57 L 79.3 694.84 L 78.61 694.9 L 78.26 695.46 L 78.15 695.82 L 77.82 696.19 L 77.93 696.9 L 77.72 697.41 L 77.47 697.77 L 77.41 698.15 L 77.17 698.38 L 77.15 698.85 L 76.74 698.69 L 76.75 699.63 L 76.5 700.24 L 76.62 700.66 L 76.33 700.93 L 75.69 700.86 L 75.1 700.5 Z M 74.59 700.48 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 78.45 699.8 L 78.66 700.28 L 78.24 700.55 L 78.21 701.3 L 78.51 701.93 L 78.79 702.93 L 78.88 701.99 L 79.18 701.34 L 78.71 701.51 L 78.73 700.95 L 78.99 700.3 L 78.73 699.72 L 78.88 699.39 L 78.52 699.19 Z M 78.45 699.8 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 79.01 700.91 L 79.37 701.16 L 79.25 700.83 L 79.12 700.54 Z M 79.01 700.91 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 69.82 710.03 L 70.13 710.28 L 70.12 710.57 L 70.49 710.63 L 70.46 710.15 L 70.21 709.58 L 69.75 709.41 Z M 69.82 710.03 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 74.79 717.19 L 75.27 717.92 L 75.66 717.46 L 75.3 717.12 L 75.27 716.88 L 74.81 716.81 Z M 74.79 717.19 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 101.4 710.07 L 101.55 709.84 L 101.82 709.9 L 102.36 710.54 L 102.29 710.96 L 102.52 711.06 L 102.52 712.34 L 102.18 712.55 L 101.66 712.86 L 101.29 712.89 L 101.32 712 L 101.11 711.75 L 101.13 711.14 L 101.56 710.83 L 101.54 710.27 L 101.27 710.06 Z M 101.4 710.07 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 95.79 707.42 L 94.45 707.36 L 95.45 707.82 L 96.71 708.54 L 98.43 708.24 L 98.6 707.45 L 99.03 707.23 L 99.27 708.04 L 99.27 709.08 L 99.38 709.93 L 98.93 710.62 L 98.91 711.18 L 99.63 711.64 L 99.98 712.27 L 99.95 713.03 L 99.42 713.52 L 99.32 714.79 L 99.07 715.16 L 98.9 716.04 L 97.84 717.09 L 97.09 717.43 L 96.66 717.88 L 95.96 717.85 L 95.53 718.39 L 94.66 718.02 L 93.9 717.43 L 93.74 716.81 L 93.19 716.78 L 92.5 715.66 L 92.75 715.02 L 92.28 714.05 L 91.33 713.58 L 90.49 712.7 L 88.79 712.53 L 88.48 712.18 L 87 712.21 L 86.28 711.75 L 86.34 711.33 L 85.55 710.4 L 85.85 709.94 L 86.12 708.96 L 87.2 708.5 L 87.59 707.9 L 88.06 707.82 L 88.39 707.65 L 89.12 707.78 L 89.45 707.51 L 90.71 707.38 L 91.07 707.63 L 92.61 707.23 L 92.84 707.05 L 93.39 707.21 L 93.92 706.77 L 94.44 706.55 L 94.91 706.2 L 94.73 706 L 94.09 706.02 L 93.47 706.51 L 93.01 706.49 L 92.84 705.92 L 93.75 705.29 L 94.54 705.23 L 94.69 704.77 L 93.87 704.55 L 93.46 704.43 L 93.17 704.71 L 93.35 704.9 L 93.16 705.04 L 92.66 704.82 L 92.64 705.25 L 92.57 705.71 L 92.66 705.95 L 92.51 706.14 L 92.69 706.38 L 92.36 706.6 L 92.32 706.41 L 92.37 706.18 L 91.97 705.93 L 91.52 705.62 C 91.52 705.62 90.88 705.5 90.87 705.64 C 90.87 705.78 90.99 706.07 90.99 706.07 L 91.53 706.42 L 91.89 706.54 L 91.93 706.77 L 91.75 706.62 L 91.61 706.8 L 91.46 707.13 L 91.32 706.93 L 91.3 706.55 L 90.89 706.39 L 90.33 706.37 L 89.64 706.34 L 89.61 707.07 L 89.35 707.32 L 88.7 707.43 L 88.46 707.49 L 88.22 707.27 L 88 707.05 L 88.13 706.62 L 88.25 706.46 L 88.56 706.34 L 89.09 706.32 L 89.31 705.97 L 88.82 705.64 L 89.2 705.28 L 89.78 705.14 L 89.9 704.54 L 90.18 704.43 L 90.18 704.62 L 90.03 704.68 L 90.07 704.8 L 90.84 704.65 L 91.24 704.5 L 91.3 703.96 L 92.09 703.62 L 92.03 703.33 L 91.59 703.24 L 91.41 702.69 L 91.12 702.7 L 90.89 702.98 L 90.93 703.56 L 90.54 704.23 L 90.21 704.22 L 90.2 703.84 L 89.73 704.27 L 89.75 703.73 L 89.84 703.24 L 90.43 702.77 L 90.69 701.64 L 91.07 701.38 L 91.73 701.38 L 92.02 701.19 L 91.9 700.71 L 91.94 700.24 L 92.11 700.06 L 92.18 699.7 L 91.8 699.62 L 91.82 699.34 L 92.04 699.11 L 91.85 698.56 L 91.05 698.43 L 91.11 698.2 L 91.37 698.02 L 91.83 697.88 L 91.58 697.3 L 91.58 696.66 L 91.17 696.62 L 90.86 696.34 L 91.03 696.12 L 91.17 695.48 L 90.38 695.43 L 90.14 695.56 L 89.3 694.91 L 89.04 694.45 L 89.28 694.11 L 89.89 693.97 L 90.07 693.64 L 89.61 693.37 L 89.71 693.11 L 90.05 693.31 L 90.95 693.43 L 91.29 692.97 L 91.24 692.52 L 92.19 692.4 C 92.19 692.4 92.23 692.68 92.3 692.62 C 92.37 692.55 92.12 692.98 92.12 692.98 L 91.64 693.46 L 91.93 693.73 L 92.02 693.9 L 92.38 694.01 L 92.42 694.27 L 92.93 694.12 L 93.25 694.05 C 93.25 694.05 93.16 693.07 93.32 693.09 C 93.48 693.09 94.13 692.95 94.13 692.95 L 94.82 693.03 L 95.1 693.49 L 95.98 693.54 L 95.87 692.75 L 96.5 692.59 L 97.33 692.72 L 96.62 693.18 L 96.17 693.99 L 96.5 694.24 L 96.54 694.55 L 96.8 693.8 L 96.74 693.55 L 97.07 693.44 L 97.23 694.08 L 97.57 693.55 L 97.4 693.29 L 97.73 693.09 L 98.13 693.39 L 98.61 693.53 L 99.24 693.49 L 99.71 694.2 L 99.71 694.38 L 100.26 694.55 L 100.32 695.14 L 100.63 694.94 L 101.09 694.54 L 101.5 694.65 L 102.02 695.33 L 101.89 696.41 L 102.54 696.34 L 102.59 695.79 L 102.84 695.72 L 102.94 695.49 L 103.16 695.36 L 103.31 695.02 L 103.41 695.84 L 103.18 696.05 L 103.03 696.27 L 102.9 696.62 L 102.43 696.75 L 101.58 696.77 L 101.34 697.41 L 101.39 697.83 L 100.96 698.3 L 100.88 698.61 L 100.33 699.06 L 100.38 699.37 L 100.75 699.52 L 100.91 700 L 101.12 700.04 L 101.27 700.37 L 101.35 701.16 L 101.62 701.24 L 101.68 701.52 L 102.05 701.66 L 102.26 702.16 L 102.04 702.37 L 101.55 702.39 L 100.64 702.82 L 100.34 702.64 L 99.89 702.57 L 99.87 702.95 L 99.15 702.96 L 98.5 703.76 L 98.05 704.61 L 97.59 704.57 L 97.36 705.03 L 96.61 705.21 L 96.62 705.54 L 96.94 705.74 L 97.4 705.71 L 97.8 704.96 L 98.71 704.74 L 98.95 705.62 L 98.41 706.42 L 98.41 707.13 L 98.14 707.85 L 98.05 708.04 L 97.91 707.91 L 97.38 708.07 L 96.79 707.79 L 96.6 707.97 Z M 95.79 707.42 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 99.43 706.26 L 99.46 706.73 L 99.66 706.93 L 99.85 706.77 L 99.8 706.25 L 99.88 706.14 L 99.66 705.98 Z M 99.43 706.26 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 102.13 701.28 L 102.33 700.89 L 102.84 700.91 L 102.88 701.13 C 102.88 701.13 103.25 701.07 103.22 701.14 C 103.2 701.21 103.17 701.36 103.17 701.36 L 102.97 701.67 L 102.77 701.62 Z M 102.13 701.28 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 103.23 698.03 L 103.27 696.66 L 103.71 696.59 L 103.86 695.77 L 103.65 695.12 L 104.09 694.62 L 103.84 693.93 L 103.3 693.64 L 102.51 693.71 L 102.43 692.92 L 101.77 692.52 L 101.81 692.16 L 102.18 692.23 L 101.68 691.9 L 102.17 691.8 L 102.24 691.14 L 101.59 690.81 L 101.43 690.02 L 100.71 690.13 L 100.65 689.92 L 100.82 689.83 L 100.91 689.32 L 100.37 688.96 L 100.32 688.25 L 99.5 687.7 L 99.39 687.01 L 99.12 686.79 L 98.82 686.7 L 98.5 686.12 L 98.67 685.82 L 98.5 685.48 L 97.82 685.29 L 98.18 684.76 L 97.59 684.17 L 97.59 684 L 98.58 684.12 L 98.68 684.36 L 98.7 685.14 L 99.14 685.44 L 99.79 685.66 L 100.51 686.64 L 100.12 686.64 L 99.88 686.65 L 100.38 687.41 L 100.53 687.77 L 100.96 687.86 L 101.04 688.27 L 101 688.73 L 101.34 688.82 L 101.71 689.38 L 102.11 689.75 L 102.47 690.61 L 102.68 690.5 L 103.52 692.59 L 103.97 692.26 C 103.97 692.26 103.71 691.95 103.74 691.8 C 103.77 691.66 103.44 691.2 103.51 691.2 C 103.58 691.21 103.79 691.12 103.79 691.12 C 103.79 691.12 104.12 691.49 104.09 691.58 C 104.07 691.67 104.28 692.09 104.28 692.09 L 104.36 693.18 L 104.54 693.75 L 104.45 694.71 L 104.21 695.01 L 104.33 695.34 L 104.26 696.59 L 103.91 696.83 L 103.45 697.88 Z M 103.23 698.03 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 102.38 688.93 L 102.74 689 L 102.96 689.38 L 102.94 689.86 C 102.94 689.86 102.75 689.89 102.71 689.8 C 102.67 689.7 102.56 689.48 102.56 689.48 C 102.56 689.48 102.31 689.41 102.34 689.31 C 102.36 689.22 102.38 688.93 102.38 688.93 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 102.95 690.33 L 103.14 690.5 L 103.18 690.86 L 103.38 690.91 L 103.52 690.26 L 103.37 690.04 L 103.14 689.91 Z M 102.95 690.33 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 92.93 692.36 L 93.39 692.43 L 93.58 692.36 L 93.88 692.42 L 94 692.83 L 94.84 692.16 L 95.56 691.93 C 95.56 691.93 96.19 692.39 96.26 692.39 C 96.33 692.39 96.7 692.41 96.7 692.41 L 97.85 692.39 L 97 691.71 L 96.47 691.69 L 96.3 691.8 L 96.31 691.54 L 95.54 691.34 L 95.09 691.46 L 94.99 691.77 L 94.49 692.08 L 93.87 692 L 93.74 691.8 L 93.56 691.77 L 93.5 692.01 L 93.25 691.97 L 93.21 692.21 L 92.94 692.27 Z M 92.93 692.36 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 98.25 692.83 L 98.47 693 L 98.51 693.15 L 98.79 693.14 L 99.05 692.87 L 98.93 692.65 L 98.46 692.63 Z M 98.25 692.83 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 99.25 692.99 L 99.41 692.53 L 99.67 692.4 L 99.67 691.95 L 99.86 691.77 L 99.88 691.46 L 99.69 691.38 L 100.19 691.1 L 99.99 690.86 L 100.46 690.59 L 100.67 690.65 L 100.75 691.41 L 100.31 691.41 L 100.41 691.8 L 100.2 691.84 L 100.16 692.33 L 100.45 692.11 L 100.77 692.12 L 101.18 692.23 L 101.05 692.65 L 100.18 692.54 L 100.19 692.78 L 99.91 692.93 Z M 99.25 692.99 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 94.51 682.01 C 94.48 682.07 94.46 682.5 94.46 682.5 L 95.23 683.64 L 95.78 683.69 L 95.93 683.84 L 96.42 683.84 L 96.03 683.28 L 95.62 683.14 L 95.23 682.44 L 94.68 682.2 L 94.67 682.01 Z M 94.51 682.01 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 96.63 684.27 L 96.62 684.67 L 96.88 684.87 L 97.67 684.86 L 97.43 684.52 L 97.04 684.43 L 96.98 684.24 Z M 96.63 684.27 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 102.11 681.59 L 101.6 681.54 L 101.36 681.27 L 100.83 681.43 L 100.2 681.52 L 100.11 681.79 L 99.38 682.2 L 99.39 682.46 L 99.8 682.81 L 100.33 683.21 L 100.42 683.89 L 100.76 684.5 L 100.38 684.94 L 100.91 685.29 L 100.96 685.82 L 101.49 685.65 L 102.3 686.02 L 102.22 686.43 L 102 686.9 L 102.8 687.99 L 103.13 687.89 L 103.34 688.11 L 103.56 687.98 L 103.63 688.48 C 103.63 688.48 103.68 688.82 103.81 688.85 C 103.95 688.88 104.39 688.88 104.39 688.88 L 104.39 689.04 L 105 689.24 C 105 689.24 105.04 689.44 105.05 689.54 C 105.07 689.64 105.3 689.67 105.3 689.67 L 105.71 690.03 L 105.94 690.64 C 105.94 690.64 106.26 690.85 106.36 690.85 C 106.46 690.86 106.8 690.85 106.8 690.85 L 107.02 690.38 L 107.67 690.06 L 107.64 689.54 L 107.14 688.46 L 105.52 686.17 L 105.21 685.6 L 104.13 684.45 L 104.36 684.01 L 104.19 683.8 L 103.88 683.79 C 103.88 683.79 103.75 683.25 103.75 683.19 C 103.75 683.13 103.18 682.37 103.18 682.37 L 103.1 681.95 L 102.93 682 L 102.75 682.15 L 102.57 682.06 L 102.26 681.99 Z M 102.11 681.59 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 100.67 679.8 L 101.38 680.07 L 101.63 680.53 L 102.05 680.57 L 101.85 680.4 L 101.87 679.76 L 101.7 679.54 L 100.79 679.6 Z M 100.67 679.8 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 112.37 701.62 C 112.37 701.62 111.99 701.93 111.98 702.01 C 111.98 702.07 111.97 702.36 111.97 702.36 L 112.27 702.32 L 112.44 702.16 Z M 112.37 701.62 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 109.8 704 L 109.48 704.02 L 109.47 704.79 L 109.82 704.57 L 109.95 704.34 L 110.12 704.28 L 110.15 704 L 109.96 704.06 L 109.88 703.82 Z M 109.8 704 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 110.14 707.51 L 109.91 707.5 L 109.83 707.78 L 109.64 707.89 L 109.7 708.2 L 110.07 708.17 L 110.48 707.71 L 110.52 707.3 L 110.25 707.26 Z M 110.14 707.51 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 110.83 707.14 L 111.05 707.34 L 111.21 706.78 L 110.94 706.65 Z M 110.83 707.14 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 111.23 706.36 L 111.3 706.46 L 111.59 706.19 L 111.38 706.11 Z M 111.23 706.36 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 89 704.3 L 88.91 704.35 L 88.86 704.58 L 88.98 704.62 L 88.85 704.79 L 88.81 705.11 L 88.7 705.31 L 88.91 705.26 L 89.13 705.18 L 89.22 705.13 L 89.11 705.02 L 89.16 704.74 L 89.11 704.57 L 89.12 704.29 Z M 89 704.3 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 88.6 704.86 L 88.59 705.03 L 88.7 705.11 L 88.76 704.92 L 88.76 704.78 Z M 88.6 704.86 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 95.17 703.78 C 95.17 703.78 94.96 704 95.05 704.01 C 95.14 704.01 95.27 704.18 95.27 704.18 L 95.62 704.2 L 95.65 704.58 L 95.98 704.45 L 96.21 704.41 L 96.46 703.93 L 96.21 703.68 L 95.61 703.73 L 95.2 703.71 Z M 95.17 703.78 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 94.54 703.33 L 94.63 703.56 L 95.11 703.61 L 95.21 703.36 L 94.76 703.15 L 94.39 703.13 Z M 94.54 703.33 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 84.53 697.36 L 84.78 697.47 L 84.93 697.9 L 84.87 698.13 L 85.07 698.23 L 85.09 699.18 L 84.66 699.25 L 84.52 698.96 L 84.71 698.71 L 84.69 698.14 L 84.41 698.56 L 83.75 698.88 L 83.89 698.44 L 84.24 698.27 L 84.6 697.95 L 84.45 697.59 L 83.9 697.47 L 84.01 697.17 Z M 84.53 697.36 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 89.98 728.45 C 95.95 731 98.29 733.07 98.22 734.49 C 98.18 735.4 95.75 732.55 94.3 731.55 C 92.62 730.28 90.88 729.15 89.1 728.8 C 87.38 728.48 74.65 733.55 68.52 729.14 C 74.98 728.72 83.27 725.59 89.98 728.45 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 63.38 685.53 C 63.36 685.75 62.72 686.72 62.77 686.64 C 65.2 682.89 66.42 683.6 69.07 681.32 C 68.64 685.51 63.85 688.14 61.54 689.92 C 60.43 683.7 61.77 678.28 65 673.56 C 64.12 678.23 63.88 678.53 63.38 685.53 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 64.32 683.73 C 64.59 679.43 67.44 676.7 70.77 674.92 C 69.81 677.75 68.3 681.47 64.32 683.73 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 60.5 694.12 C 61.35 691.86 63.58 689.18 65.94 687.92 C 65.61 692.33 61.74 695.37 59.69 699.25 C 57.33 693.69 56.25 686.14 59.64 680.74 C 59.68 684.97 60.94 690.61 60.5 694.12 "/> <g clip-path="url(#clip-2)"> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 60.03 701.97 C 60.78 699.55 61.41 697.36 63.35 695.48 C 64.64 699.04 62.31 703.09 60.79 706.38 C 57.04 702.17 54.55 697.71 55.66 691.01 C 57.09 694.77 58.1 698.52 60.03 701.97 "/> </g> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 62.11 710.95 C 62.06 706.54 62.49 704.81 63.78 702.19 C 65.83 706.49 64.61 711.36 64.29 715.97 C 58.51 712.02 55.87 707.75 55.21 701.06 C 57.64 704.81 60.64 707.24 62.11 710.95 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 70.56 723.16 C 66.47 722.43 61.85 721.07 59.91 716.87 L 57.86 711.52 C 60.13 714.96 62.57 715.41 66.37 719.27 C 65 714.2 66.04 713.09 65.61 709.74 C 69.16 713.2 69.27 718.55 70.56 723.16 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 78.31 726.94 C 74.87 726.73 71.32 728.72 68.2 726.94 C 66.37 725.89 64.64 724 63.35 722.33 C 65.72 723.9 70.57 723.21 73.47 725.11 C 70.7 722.8 72.01 719.54 70.04 716.2 C 70.02 716.13 70.03 716.14 70.03 716.14 C 74.69 718.04 74.74 725.55 78.31 726.94 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 91.56 728.45 C 85.59 731 83.25 733.07 83.32 734.49 C 83.36 735.4 85.79 732.55 87.24 731.55 C 88.92 730.28 90.66 729.15 92.45 728.8 C 94.17 728.48 106.89 733.55 113.03 729.14 C 106.57 728.72 98.28 725.59 91.56 728.45 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 118.17 685.53 C 118.18 685.75 118.83 686.72 118.78 686.64 C 116.34 682.89 115.12 683.6 112.48 681.32 C 112.91 685.51 117.69 688.14 120.01 689.92 C 121.11 683.7 119.77 678.28 116.55 673.56 C 117.42 678.23 117.66 678.53 118.17 685.53 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 117.23 683.73 C 116.95 679.43 114.11 676.7 110.77 674.92 C 111.74 677.75 113.24 681.47 117.23 683.73 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 121.05 694.12 C 120.2 691.86 117.96 689.18 115.61 687.92 C 115.93 692.33 119.81 695.37 121.85 699.25 C 124.22 693.69 125.29 686.14 121.91 680.74 C 121.87 684.97 120.6 690.61 121.05 694.12 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 121.52 701.97 C 120.76 699.55 120.13 697.36 118.19 695.48 C 116.9 699.04 119.23 703.09 120.75 706.38 C 124.51 702.17 127 697.71 125.88 691.01 C 124.46 694.77 123.45 698.52 121.52 701.97 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 119.44 710.95 C 119.48 706.54 119.05 704.81 117.76 702.19 C 115.72 706.49 116.93 711.36 117.25 715.97 C 123.04 712.02 125.68 707.75 126.34 701.06 C 123.9 704.81 120.91 707.24 119.44 710.95 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 110.98 723.16 C 115.07 722.43 119.7 721.07 121.64 716.87 L 123.68 711.52 C 121.41 714.96 118.98 715.41 115.18 719.27 C 116.55 714.2 115.5 713.09 115.93 709.74 C 112.38 713.2 112.27 718.55 110.98 723.16 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 103.23 726.94 C 106.68 726.73 110.23 728.72 113.35 726.94 C 115.18 725.89 116.9 724 118.19 722.33 C 115.82 723.9 110.98 723.21 108.07 725.11 C 110.85 722.8 109.53 719.54 111.51 716.2 C 111.52 716.13 111.52 716.14 111.52 716.14 C 106.85 718.04 106.8 725.55 103.23 726.94 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 110.86 699.16 C 110.8 693.79 108.62 688.91 105.12 685.33 L 108.21 682.24 C 112.51 686.61 115.18 692.57 115.23 699.16 Z M 105.12 713.43 C 108.62 709.85 110.8 704.98 110.86 699.6 L 115.23 699.6 C 115.18 706.18 112.51 712.15 108.21 716.52 Z M 90.98 719.48 C 96.36 719.42 101.23 717.24 104.8 713.75 L 107.9 716.84 C 103.53 721.13 97.56 723.8 90.98 723.86 Z M 76.71 713.75 C 80.29 717.24 85.16 719.42 90.54 719.48 L 90.54 723.86 C 83.95 723.8 77.98 721.13 73.62 716.84 Z M 70.66 699.6 C 70.72 704.98 72.89 709.85 76.39 713.43 L 73.3 716.52 C 69.01 712.15 66.34 706.18 66.28 699.6 Z M 76.39 685.33 C 72.89 688.91 70.72 693.79 70.66 699.16 L 66.28 699.16 C 66.34 692.57 69.01 686.61 73.3 682.24 Z M 90.54 679.28 C 85.16 679.34 80.29 681.52 76.71 685.02 L 73.62 681.92 C 77.98 677.63 83.95 674.96 90.54 674.9 Z M 104.8 685.02 C 101.23 681.52 96.36 679.34 90.98 679.28 L 90.98 674.9 C 97.56 674.96 103.53 677.63 107.9 681.92 Z M 106.03 699.16 C 105.97 695.11 104.34 691.45 101.71 688.74 L 104.8 685.65 C 108.22 689.14 110.35 693.91 110.41 699.16 Z M 101.71 710.02 C 104.34 707.31 105.97 703.65 106.03 699.6 L 110.41 699.6 C 110.35 704.86 108.22 709.62 104.8 713.11 Z M 90.98 714.65 C 95.02 714.59 98.69 712.96 101.39 710.33 L 104.49 713.43 C 100.99 716.85 96.23 718.97 90.98 719.03 Z M 80.12 710.33 C 82.82 712.96 86.49 714.59 90.54 714.65 L 90.54 719.03 C 85.29 718.98 80.52 716.85 77.02 713.43 Z M 75.48 699.6 C 75.54 703.65 77.18 707.31 79.8 710.02 L 76.71 713.11 C 73.29 709.62 71.16 704.86 71.11 699.6 Z M 79.8 688.74 C 77.18 691.45 75.54 695.11 75.48 699.16 L 71.11 699.16 C 71.16 693.91 73.29 689.14 76.71 685.65 Z M 90.54 684.11 C 86.49 684.17 82.82 685.8 80.12 688.43 L 77.02 685.33 C 80.52 681.91 85.29 679.79 90.54 679.73 Z M 101.39 688.43 C 98.69 685.8 95.02 684.17 90.98 684.11 L 90.98 679.73 C 96.23 679.79 100.99 681.91 104.49 685.33 Z M 101.2 699.16 C 101.15 696.44 100.05 693.98 98.3 692.15 L 101.39 689.06 C 103.94 691.68 105.52 695.24 105.58 699.16 Z M 98.3 706.61 C 100.05 704.78 101.15 702.32 101.2 699.6 L 105.58 699.6 C 105.52 703.52 103.94 707.08 101.39 709.7 Z M 90.98 709.83 C 93.7 709.77 96.16 708.68 97.98 706.92 L 101.08 710.02 C 98.46 712.56 94.9 714.15 90.98 714.21 Z M 83.53 706.92 C 85.36 708.68 87.82 709.77 90.54 709.83 L 90.54 714.21 C 86.61 714.15 83.06 712.56 80.44 710.02 Z M 80.31 699.6 C 80.37 702.32 81.46 704.78 83.21 706.61 L 80.12 709.7 C 77.57 707.08 75.99 703.52 75.93 699.6 Z M 83.21 692.15 C 81.46 693.98 80.37 696.44 80.31 699.16 L 75.93 699.16 C 75.99 695.24 77.57 691.68 80.12 689.06 Z M 90.54 688.93 C 87.82 688.99 85.36 690.09 83.53 691.84 L 80.44 688.74 C 83.06 686.2 86.61 684.61 90.54 684.55 Z M 97.98 691.84 C 96.16 690.09 93.7 688.99 90.98 688.93 L 90.98 684.55 C 94.9 684.61 98.46 686.2 101.08 688.74 Z M 96.38 699.16 C 96.32 697.77 95.77 696.52 94.89 695.56 L 97.98 692.47 C 99.66 694.22 100.7 696.57 100.76 699.16 Z M 94.89 703.2 C 95.77 702.25 96.32 700.99 96.38 699.6 L 100.76 699.6 C 100.7 702.2 99.66 704.54 97.98 706.29 Z M 90.98 705 C 92.36 704.95 93.62 704.39 94.57 703.51 L 97.67 706.61 C 95.92 708.28 93.57 709.32 90.98 709.38 Z M 86.94 703.51 C 87.89 704.39 89.15 704.95 90.54 705 L 90.54 709.38 C 87.95 709.32 85.59 708.28 83.85 706.61 Z M 85.13 699.6 C 85.19 700.99 85.75 702.25 86.62 703.2 L 83.53 706.29 C 81.86 704.54 80.81 702.2 80.76 699.6 Z M 86.62 695.56 C 85.75 696.52 85.19 697.77 85.13 699.16 L 80.76 699.16 C 80.81 696.57 81.86 694.22 83.53 692.47 Z M 90.54 693.76 C 89.15 693.81 87.89 694.37 86.94 695.25 L 83.85 692.15 C 85.59 690.48 87.95 689.44 90.54 689.38 Z M 94.57 695.25 C 93.62 694.37 92.36 693.81 90.98 693.76 L 90.98 689.38 C 93.57 689.44 95.92 690.48 97.67 692.15 Z M 90.76 704.56 C 87.9 704.56 85.57 702.24 85.57 699.38 C 85.57 696.52 87.9 694.2 90.76 694.2 C 93.61 694.2 95.94 696.52 95.94 699.38 C 95.94 702.24 93.61 704.56 90.76 704.56 M 90.76 674.45 C 77.01 674.45 65.83 685.64 65.83 699.38 C 65.83 713.12 77.01 724.31 90.76 724.31 C 104.5 724.31 115.68 713.12 115.68 699.38 C 115.68 685.64 104.5 674.45 90.76 674.45 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 90.91 744.49 L 90.86 744.49 L 88.09 752.1 L 87.85 752.1 L 83.99 741.75 L 85.25 741.75 L 88.02 749.15 L 88.05 749.15 L 90.77 741.66 L 91 741.66 L 93.76 749.15 L 93.79 749.15 L 96.53 741.75 L 97.78 741.75 L 93.9 752.1 L 93.66 752.1 Z M 90.91 744.49 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 100.83 749.91 C 101.56 750.71 102.56 751.1 103.79 751.1 C 104.99 751.1 105.97 750.7 106.72 749.88 C 107.48 749.06 107.86 748.06 107.86 746.88 C 107.86 745.68 107.47 744.68 106.7 743.87 C 105.94 743.04 104.98 742.64 103.79 742.64 C 102.61 742.64 101.62 743.04 100.86 743.86 C 100.1 744.66 99.72 745.68 99.72 746.88 C 99.72 748.11 100.1 749.12 100.83 749.91 M 99.86 750.68 C 98.91 749.68 98.43 748.42 98.43 746.88 C 98.43 745.39 98.95 744.14 99.99 743.11 C 101.04 742.06 102.31 741.55 103.79 741.55 C 105.32 741.55 106.58 742.06 107.59 743.09 C 108.61 744.11 109.11 745.37 109.11 746.88 C 109.11 748.39 108.61 749.65 107.59 750.66 C 106.6 751.68 105.33 752.18 103.79 752.18 C 102.14 752.18 100.83 751.68 99.86 750.68 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 114.84 741.73 C 115.79 741.73 116.63 742.02 117.33 742.59 C 118.05 743.15 118.41 743.93 118.41 744.95 C 118.41 745.68 118.16 746.35 117.66 746.96 C 117.16 747.55 116.47 747.95 115.6 748.19 L 118.96 752.02 L 117.41 752.02 L 113.76 747.7 L 113.76 747.5 C 115.96 747.42 117.14 746.35 117.14 745.04 C 117.14 743.61 116.14 742.75 114.65 742.75 L 112.42 742.75 L 112.42 752.02 L 111.16 752.02 L 111.16 741.73 Z M 114.84 741.73 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 120.52 741.72 L 121.79 741.72 L 121.79 750.96 L 127.16 750.96 L 127.16 752.02 L 120.52 752.02 Z M 120.52 741.72 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 134.97 743.9 C 134.33 743.14 133.39 742.76 132.13 742.76 L 129.83 742.76 L 129.83 750.96 L 132.27 750.96 C 133.47 750.95 134.39 750.57 135 749.82 C 135.62 749.07 135.93 748.08 135.93 746.85 C 135.93 745.64 135.61 744.66 134.97 743.9 M 128.58 752.02 L 128.58 741.72 L 132.1 741.72 C 133.66 741.72 134.89 742.19 135.79 743.12 C 136.71 744.06 137.16 745.29 137.16 746.83 C 137.16 748.38 136.73 749.64 135.86 750.59 C 134.98 751.54 133.79 752.02 132.27 752.02 Z M 128.58 752.02 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 90.31 766.57 L 90.06 766.57 L 86.32 761.59 L 86.29 761.62 L 86.29 768.8 L 85.09 768.8 L 85.09 758.42 L 85.36 758.42 L 90.2 764.96 L 95.02 758.42 L 95.29 758.42 L 95.29 768.8 L 94.09 768.8 L 94.09 765.15 C 94.1 763.55 94.1 762.33 94.1 761.49 L 94.05 761.46 Z M 90.31 766.57 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 104.76 767.74 L 104.76 768.8 L 97.79 768.8 L 97.79 758.5 L 104.37 758.5 L 104.37 759.54 L 99.05 759.54 L 99.05 762.86 L 103.96 762.86 L 103.96 763.89 L 99.05 763.89 L 99.05 767.74 Z M 104.76 767.74 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 113.31 759.54 L 110.04 759.54 L 110.04 768.8 L 108.78 768.8 L 108.78 759.54 L 105.47 759.54 L 105.47 758.48 L 113.31 758.48 Z M 113.31 759.54 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 121.75 767.74 L 121.75 768.8 L 114.79 768.8 L 114.79 758.5 L 121.37 758.5 L 121.37 759.54 L 116.05 759.54 L 116.05 762.86 L 120.96 762.86 L 120.96 763.89 L 116.05 763.89 L 116.05 767.74 Z M 121.75 767.74 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 125.46 766.7 C 126.2 767.49 127.19 767.88 128.43 767.88 C 129.62 767.88 130.61 767.48 131.35 766.66 C 132.12 765.84 132.49 764.84 132.49 763.66 C 132.49 762.46 132.1 761.46 131.34 760.65 C 130.57 759.82 129.61 759.42 128.43 759.42 C 127.24 759.42 126.26 759.82 125.5 760.63 C 124.73 761.45 124.36 762.46 124.36 763.66 C 124.36 764.89 124.73 765.9 125.46 766.7 M 124.5 767.46 C 123.55 766.46 123.06 765.2 123.06 763.66 C 123.06 762.18 123.58 760.91 124.62 759.89 C 125.67 758.84 126.95 758.33 128.43 758.33 C 129.95 758.33 131.21 758.84 132.23 759.87 C 133.24 760.88 133.74 762.14 133.74 763.66 C 133.74 765.17 133.24 766.43 132.23 767.45 C 131.23 768.46 129.96 768.95 128.43 768.95 C 126.77 768.95 125.46 768.46 124.5 767.46 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 139.47 758.52 C 140.42 758.52 141.26 758.8 141.96 759.37 C 142.68 759.93 143.04 760.71 143.04 761.73 C 143.04 762.46 142.79 763.13 142.29 763.73 C 141.79 764.33 141.11 764.73 140.23 764.96 L 143.6 768.8 L 142.04 768.8 L 138.39 764.48 L 138.39 764.28 C 140.59 764.2 141.78 763.13 141.78 761.82 C 141.78 760.39 140.78 759.53 139.29 759.53 L 137.05 759.53 L 137.05 768.8 L 135.79 768.8 L 135.79 758.52 Z M 139.47 758.52 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 147.12 766.7 C 147.85 767.49 148.85 767.88 150.08 767.88 C 151.28 767.88 152.26 767.48 153.01 766.66 C 153.77 765.84 154.15 764.84 154.15 763.66 C 154.15 762.46 153.76 761.46 153 760.65 C 152.23 759.82 151.27 759.42 150.08 759.42 C 148.9 759.42 147.91 759.82 147.15 760.63 C 146.39 761.45 146.02 762.46 146.02 763.66 C 146.02 764.89 146.39 765.9 147.12 766.7 M 146.16 767.46 C 145.2 766.46 144.72 765.2 144.72 763.66 C 144.72 762.18 145.23 760.91 146.28 759.89 C 147.32 758.84 148.6 758.33 150.08 758.33 C 151.61 758.33 152.87 758.84 153.88 759.87 C 154.9 760.88 155.39 762.14 155.39 763.66 C 155.39 765.17 154.9 766.43 153.88 767.45 C 152.89 768.46 151.62 768.95 150.08 768.95 C 148.43 768.95 147.12 768.46 146.16 767.46 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 157.46 758.5 L 158.73 758.5 L 158.73 767.74 L 164.11 767.74 L 164.11 768.8 L 157.46 768.8 Z M 157.46 758.5 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 166.86 766.7 C 167.59 767.49 168.59 767.88 169.82 767.88 C 171.02 767.88 172 767.48 172.75 766.66 C 173.52 765.84 173.89 764.84 173.89 763.66 C 173.89 762.46 173.5 761.46 172.73 760.65 C 171.97 759.82 171.01 759.42 169.82 759.42 C 168.64 759.42 167.66 759.82 166.89 760.63 C 166.13 761.45 165.75 762.46 165.75 763.66 C 165.75 764.89 166.13 765.9 166.86 766.7 M 165.9 767.46 C 164.95 766.46 164.46 765.2 164.46 763.66 C 164.46 762.18 164.98 760.91 166.02 759.89 C 167.07 758.84 168.34 758.33 169.82 758.33 C 171.35 758.33 172.61 758.84 173.62 759.87 C 174.64 760.88 175.14 762.14 175.14 763.66 C 175.14 765.17 174.64 766.43 173.62 767.45 C 172.63 768.46 171.36 768.95 169.82 768.95 C 168.17 768.95 166.86 768.46 165.9 767.46 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 178.31 759.86 C 179.34 758.81 180.64 758.3 182.2 758.3 C 183.36 758.3 184.28 758.48 184.97 758.86 L 184.97 760.04 C 184.14 759.61 183.24 759.39 182.26 759.39 C 181.06 759.39 180.06 759.78 179.27 760.57 C 178.47 761.35 178.07 762.39 178.07 763.72 C 178.07 764.95 178.42 765.96 179.12 766.74 C 179.82 767.5 180.84 767.89 182.15 767.89 C 182.88 767.89 183.58 767.75 184.22 767.49 L 184.22 763.67 L 185.39 763.67 L 185.39 768.32 C 184.52 768.73 183.36 768.94 181.95 768.94 C 180.31 768.94 179.05 768.44 178.13 767.46 C 177.22 766.48 176.77 765.23 176.77 763.72 C 176.77 762.18 177.29 760.88 178.31 759.86 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 189.02 768.8 L 187.77 768.8 L 187.77 758.5 L 189.02 758.5 Z M 189.02 768.8 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 199.58 768.24 C 198.79 768.72 197.79 768.95 196.56 768.95 C 194.89 768.95 193.6 768.47 192.66 767.49 C 191.73 766.51 191.26 765.25 191.26 763.7 C 191.26 762.16 191.78 760.88 192.79 759.86 C 193.8 758.83 195.08 758.31 196.62 758.31 C 197.73 758.31 198.59 758.47 199.19 758.78 L 199.19 759.93 C 198.46 759.57 197.65 759.39 196.76 759.39 C 195.56 759.39 194.57 759.78 193.75 760.55 C 192.96 761.34 192.55 762.38 192.55 763.7 C 192.55 764.96 192.91 765.98 193.64 766.74 C 194.38 767.5 195.39 767.88 196.68 767.88 C 197.66 767.88 198.63 767.62 199.58 767.09 Z M 199.58 768.24 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 204.82 760.85 L 202.8 765.56 L 206.89 765.56 L 204.88 760.85 Z M 208.25 768.8 L 207.27 766.48 L 202.42 766.48 L 201.45 768.8 L 200.22 768.8 L 204.77 758.41 L 205 758.41 L 209.52 768.8 Z M 208.25 768.8 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 210.97 758.5 L 212.23 758.5 L 212.23 767.74 L 217.61 767.74 L 217.61 768.8 L 210.97 768.8 Z M 210.97 758.5 "/> <g clip-path="url(#clip-3)"> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 87.06 783.48 C 87.79 784.27 88.79 784.66 90.02 784.66 C 91.22 784.66 92.2 784.25 92.95 783.45 C 93.71 782.62 94.09 781.62 94.09 780.44 C 94.09 779.24 93.7 778.24 92.93 777.43 C 92.17 776.6 91.2 776.2 90.02 776.2 C 88.83 776.2 87.85 776.6 87.09 777.41 C 86.32 778.22 85.95 779.24 85.95 780.44 C 85.95 781.67 86.32 782.68 87.06 783.48 M 86.09 784.24 C 85.14 783.24 84.66 781.98 84.66 780.44 C 84.66 778.96 85.17 777.7 86.21 776.67 C 87.26 775.62 88.54 775.11 90.02 775.11 C 91.54 775.11 92.8 775.62 93.82 776.65 C 94.83 777.66 95.33 778.93 95.33 780.44 C 95.33 781.95 94.83 783.21 93.82 784.22 C 92.82 785.23 91.56 785.73 90.02 785.73 C 88.37 785.73 87.06 785.23 86.09 784.24 "/> </g> <g clip-path="url(#clip-4)"> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 101.06 775.29 C 102.02 775.29 102.86 775.57 103.56 776.15 C 104.27 776.71 104.63 777.49 104.63 778.5 C 104.63 779.24 104.38 779.91 103.89 780.52 C 103.39 781.11 102.7 781.51 101.83 781.75 L 105.19 785.58 L 103.64 785.58 L 99.99 781.26 L 99.99 781.06 C 102.19 780.98 103.37 779.91 103.37 778.6 C 103.37 777.16 102.37 776.31 100.88 776.31 L 98.65 776.31 L 98.65 785.58 L 97.39 785.58 L 97.39 775.29 Z M 101.06 775.29 "/> </g> <g clip-path="url(#clip-5)"> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 107.86 776.63 C 108.89 775.59 110.18 775.08 111.74 775.08 C 112.91 775.08 113.82 775.26 114.51 775.64 L 114.51 776.82 C 113.68 776.39 112.78 776.17 111.8 776.17 C 110.6 776.17 109.6 776.56 108.81 777.35 C 108.01 778.13 107.61 779.18 107.61 780.5 C 107.61 781.73 107.97 782.74 108.67 783.52 C 109.37 784.29 110.38 784.68 111.69 784.68 C 112.42 784.68 113.12 784.54 113.76 784.27 L 113.76 780.45 L 114.93 780.45 L 114.93 785.09 C 114.06 785.52 112.91 785.72 111.49 785.72 C 109.85 785.72 108.59 785.22 107.67 784.24 C 106.77 783.26 106.32 782.01 106.32 780.5 C 106.32 778.96 106.83 777.66 107.86 776.63 "/> </g> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 120.7 775.18 L 116.14 785.58 L 117.38 785.58 L 118.34 783.26 L 123.19 783.26 L 124.17 785.58 L 125.45 785.58 L 120.93 775.18 Z M 120.74 777.63 L 120.8 777.63 L 122.82 782.34 L 118.73 782.34 Z M 120.74 777.63 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 126.74 775.15 L 126.74 785.58 L 127.97 785.58 L 127.97 777.79 L 128.02 777.79 L 135.19 785.66 L 135.46 785.66 L 135.46 775.28 L 134.23 775.28 L 134.23 782.99 L 134.17 782.99 L 127.02 775.15 Z M 126.74 775.15 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 138.12 785.58 L 139.36 785.58 L 139.36 775.28 L 138.12 775.28 Z M 138.12 785.58 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 141.7 775.28 L 141.7 776.32 L 146.61 776.32 L 141.07 785.42 L 141.07 785.58 L 148.51 785.58 L 148.51 784.54 L 143.02 784.54 L 148.51 775.45 L 148.51 775.28 Z M 141.7 775.28 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 153.63 775.18 L 149.09 785.58 L 150.32 785.58 L 151.28 783.26 L 156.12 783.26 L 157.11 785.58 L 158.39 785.58 L 153.87 775.18 Z M 153.68 777.63 L 153.74 777.63 L 155.75 782.34 L 151.67 782.34 Z M 153.68 777.63 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 157.71 775.26 L 157.71 776.32 L 161.02 776.32 L 161.02 785.58 L 162.28 785.58 L 162.28 776.32 L 165.55 776.32 L 165.55 775.26 Z M 157.71 775.26 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 167.17 785.58 L 168.42 785.58 L 168.42 775.28 L 167.17 775.28 Z M 167.17 785.58 "/> <g clip-path="url(#clip-6)"> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 173.05 783.48 C 173.78 784.27 174.78 784.66 176.01 784.66 C 177.21 784.66 178.19 784.25 178.94 783.45 C 179.7 782.62 180.07 781.62 180.07 780.44 C 180.07 779.24 179.68 778.24 178.92 777.43 C 178.16 776.6 177.19 776.2 176.01 776.2 C 174.82 776.2 173.84 776.6 173.08 777.41 C 172.32 778.22 171.94 779.24 171.94 780.44 C 171.94 781.67 172.32 782.68 173.05 783.48 M 172.08 784.24 C 171.13 783.24 170.65 781.98 170.65 780.44 C 170.65 778.96 171.16 777.7 172.21 776.67 C 173.25 775.62 174.53 775.11 176.01 775.11 C 177.54 775.11 178.8 775.62 179.81 776.65 C 180.82 777.66 181.32 778.93 181.32 780.44 C 181.32 781.95 180.82 783.21 179.81 784.22 C 178.81 785.23 177.55 785.73 176.01 785.73 C 174.36 785.73 173.05 785.23 172.08 784.24 "/> </g> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 183.39 775.15 L 183.39 785.58 L 184.62 785.58 L 184.62 777.79 L 184.67 777.79 L 191.84 785.66 L 192.12 785.66 L 192.12 775.28 L 190.89 775.28 L 190.89 782.99 L 190.82 782.99 L 183.67 775.15 Z M 183.39 775.15 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 107.95 674.31 L 95.97 671.31 L 98.28 667.27 C 98.33 667.18 98.31 667.08 98.25 667.01 C 98.18 666.94 98.07 666.93 97.98 666.97 L 93.94 669.29 L 90.95 657.3 C 90.92 657.2 90.83 657.14 90.73 657.14 C 90.64 657.14 90.55 657.2 90.52 657.3 L 87.53 669.29 L 83.48 666.97 C 83.4 666.93 83.29 666.94 83.23 667.01 C 83.16 667.08 83.14 667.18 83.19 667.27 L 85.5 671.31 L 73.52 674.31 C 73.42 674.33 73.35 674.42 73.35 674.52 C 73.35 674.62 73.42 674.7 73.52 674.73 L 85.5 677.72 L 83.19 681.77 C 83.14 681.85 83.16 681.96 83.23 682.03 C 83.29 682.1 83.4 682.11 83.48 682.06 L 87.53 679.75 L 90.52 691.73 C 90.55 691.83 90.64 691.9 90.73 691.9 C 90.83 691.9 90.92 691.83 90.95 691.73 L 93.94 679.75 L 97.98 682.06 C 98.07 682.11 98.18 682.1 98.25 682.03 C 98.31 681.96 98.33 681.85 98.28 681.77 L 95.97 677.72 L 107.95 674.73 C 108.05 674.7 108.12 674.62 108.12 674.52 C 108.12 674.42 108.05 674.33 107.95 674.31 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 108.3 674.3 L 96.38 671.14 L 98.43 667.12 C 98.48 667.04 98.46 666.93 98.39 666.86 C 98.32 666.79 98.21 666.77 98.13 666.82 L 94.11 668.88 L 90.95 656.95 C 90.93 656.86 90.84 656.79 90.73 656.79 C 90.63 656.79 90.54 656.86 90.52 656.95 L 87.36 668.88 L 83.34 666.82 C 83.25 666.77 83.14 666.79 83.07 666.86 C 83 666.93 82.99 667.04 83.04 667.12 L 85.09 671.14 L 73.17 674.3 C 73.07 674.33 73 674.42 73 674.52 C 73 674.62 73.07 674.71 73.17 674.73 L 85.09 677.9 L 83.04 681.91 C 82.99 682 83 682.11 83.07 682.18 C 83.14 682.25 83.25 682.26 83.34 682.21 L 87.36 680.16 L 90.52 692.08 C 90.54 692.18 90.63 692.25 90.73 692.25 C 90.84 692.25 90.93 692.18 90.95 692.08 L 94.11 680.16 L 98.13 682.21 C 98.21 682.26 98.32 682.25 98.39 682.18 C 98.46 682.11 98.48 682 98.43 681.91 L 96.38 677.9 L 108.3 674.73 C 108.39 674.71 108.46 674.62 108.46 674.52 C 108.46 674.42 108.39 674.33 108.3 674.3 "/> <g clip-path="url(#clip-7)"> <path fill="none" stroke-width="0.36" stroke-linecap="round" stroke-linejoin="round" stroke="rgb(100%, 100%, 100%)" stroke-opacity="1" stroke-miterlimit="10" d="M -0 -0 C -0.22 -0 -0.42 0.15 -0.47 0.37 L -3.38 12.02 L -7.13 9.89 C -7.31 9.78 -7.56 9.81 -7.71 9.96 C -7.86 10.12 -7.9 10.36 -7.79 10.55 L -5.65 14.29 L -17.3 17.2 C -17.52 17.25 -17.67 17.45 -17.67 17.67 C -17.67 17.9 -17.52 18.09 -17.3 18.14 L -5.65 21.06 L -7.79 24.8 C -7.9 24.99 -7.86 25.23 -7.71 25.38 C -7.56 25.53 -7.31 25.57 -7.13 25.46 L -3.38 23.32 L -0.47 34.98 C -0.42 35.19 -0.22 35.34 -0 35.34 C 0.22 35.34 0.42 35.19 0.47 34.98 L 3.38 23.32 L 7.13 25.46 C 7.31 25.57 7.56 25.53 7.71 25.38 C 7.86 25.23 7.9 24.99 7.79 24.8 L 5.65 21.06 L 17.31 18.14 C 17.52 18.09 17.67 17.9 17.67 17.67 C 17.67 17.45 17.52 17.25 17.31 17.2 L 5.65 14.29 L 7.79 10.55 C 7.9 10.36 7.86 10.12 7.71 9.96 C 7.56 9.81 7.31 9.78 7.13 9.89 L 3.38 12.02 L 0.47 0.37 C 0.42 0.15 0.22 -0 -0 -0 Z M -0 -0 " transform="matrix(1, 0, 0, -1, 90.73, 692.17)"/> <path fill="none" stroke-width="0.48" stroke-linecap="round" stroke-linejoin="round" stroke="rgb(100%, 100%, 100%)" stroke-opacity="1" stroke-miterlimit="4" d="M -0 -0 C -0.22 -0 -0.42 0.15 -0.47 0.37 L -3.38 12.02 L -7.13 9.89 C -7.31 9.78 -7.56 9.81 -7.71 9.96 C -7.86 10.12 -7.9 10.36 -7.79 10.55 L -5.65 14.29 L -17.3 17.2 C -17.52 17.25 -17.67 17.45 -17.67 17.67 C -17.67 17.9 -17.52 18.09 -17.3 18.14 L -5.65 21.06 L -7.79 24.8 C -7.9 24.99 -7.86 25.23 -7.71 25.38 C -7.56 25.53 -7.31 25.57 -7.13 25.46 L -3.38 23.32 L -0.47 34.98 C -0.42 35.19 -0.22 35.34 -0 35.34 C 0.22 35.34 0.42 35.19 0.47 34.98 L 3.38 23.32 L 7.13 25.46 C 7.31 25.57 7.56 25.53 7.71 25.38 C 7.86 25.23 7.9 24.99 7.79 24.8 L 5.65 21.06 L 17.31 18.14 C 17.52 18.09 17.67 17.9 17.67 17.67 C 17.67 17.45 17.52 17.25 17.31 17.2 L 5.65 14.29 L 7.79 10.55 C 7.9 10.36 7.86 10.12 7.71 9.96 C 7.56 9.81 7.31 9.78 7.13 9.89 L 3.38 12.02 L 0.47 0.37 C 0.42 0.15 0.22 -0 -0 -0 Z M -0 -0 " transform="matrix(1, 0, 0, -1, 90.73, 692.17)"/> </g> <path fill-rule="nonzero" fill="rgb(98%, 65.1%, 10.2%)" fill-opacity="1" d="M 74.18 674.52 L 85.83 671.61 L 90.73 674.52 Z M 74.18 674.52 "/> <path fill-rule="nonzero" fill="rgb(98%, 65.1%, 10.2%)" fill-opacity="1" d="M 107.29 674.52 L 95.64 677.43 L 90.73 674.52 Z M 107.29 674.52 "/> <path fill-rule="nonzero" fill="rgb(98%, 65.1%, 10.2%)" fill-opacity="1" d="M 90.73 691.07 L 87.83 679.42 L 90.73 674.52 Z M 90.73 691.07 "/> <path fill-rule="nonzero" fill="rgb(98%, 65.1%, 10.2%)" fill-opacity="1" d="M 90.73 657.96 L 93.64 669.61 L 90.73 674.52 Z M 90.73 657.96 "/> <path fill-rule="nonzero" fill="rgb(98%, 65.1%, 10.2%)" fill-opacity="1" d="M 83.84 667.61 L 88.28 670.18 L 90.73 674.52 Z M 83.84 667.61 "/> <path fill-rule="nonzero" fill="rgb(98%, 65.1%, 10.2%)" fill-opacity="1" d="M 97.71 681.48 L 93.27 678.91 L 90.73 674.52 Z M 97.71 681.48 "/> <path fill-rule="nonzero" fill="rgb(98%, 65.1%, 10.2%)" fill-opacity="1" d="M 83.84 681.48 L 86.41 677.04 L 90.73 674.52 Z M 83.84 681.48 "/> <path fill-rule="nonzero" fill="rgb(98%, 65.1%, 10.2%)" fill-opacity="1" d="M 97.71 667.61 L 95.14 672.05 L 90.73 674.52 Z M 97.71 667.61 "/> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-0" x="30.94" y="656.53"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-1" x="30.94" y="646.21"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-2" x="30.94" y="639.55"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-3" x="30.94" y="633.22"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-4" x="30.94" y="627.14"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-1" x="30.94" y="619.37"/> <use xlink:href="#glyph-2-5" x="30.94" y="613.07"/> <use xlink:href="#glyph-2-6" x="30.94" y="606.3"/> <use xlink:href="#glyph-2-7" x="30.94" y="603.59"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-8" x="30.94" y="596.64"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-9" x="30.94" y="590.75"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-10" x="30.94" y="587.71"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-2" x="30.94" y="578.43"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-3" x="30.94" y="572.11"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-1" x="30.94" y="566.02"/> <use xlink:href="#glyph-2-6" x="30.94" y="559.72"/> <use xlink:href="#glyph-2-0" x="30.94" y="557.01"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-2" x="30.94" y="547.34"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-3" x="30.94" y="541.01"/> </g> <g fill="rgb(100%, 100%, 100%)" fill-opacity="1"> <use xlink:href="#glyph-2-1" x="30.94" y="534.93"/> <use xlink:href="#glyph-2-5" x="30.94" y="528.62"/> </g> </svg>
								</fo:instream-foreign-object>
							</fo:block>
						</fo:block-container>
						<!-- WMO-No. label -->
						<fo:block-container absolute-position="absolute" left="30mm" top="285.5mm" width="80mm">
							<fo:block color="{$wmo_cover_ink}" font-family="PF Bague Sans Pro" font-size="10pt" font-weight="normal">
								<xsl:call-template name="getVariable"><xsl:with-param name="variable">docidentifier</xsl:with-param></xsl:call-template>
							</fo:block>
						</fo:block-container>
					</xsl:otherwise>
				</xsl:choose>

				<!-- Co-publisher conjunction (B9: partner logos on one line,
				     WMO first). Optional element: renders only when the source
				     marks a publisher beyond the WMO (:publisher_2: /
				     :publisher_abbr_2: / :publisher_logo_2:). The partner's
				     logo and name arrive through bibdata, the same
				     adoc -> bibdata -> stylesheet chain as the IHO and ISO
				     covers; no partner art is hard-coded here. -->
				<xsl:variable name="copubs" select="//mn:metanorma/mn:bibdata/mn:contributor[mn:role/@type = 'publisher']/mn:organization[not(mn:abbreviation = 'WMO')]"/>
					<xsl:if test="string($copubs/mn:name)">
				<fo:block-container absolute-position="absolute" left="148mm" top="240mm" width="52mm">
						<fo:block font-size="0pt" role="SKIP">
							<xsl:for-each select="$copubs[mn:logo/mn:image/*[local-name() = 'svg']]">
								<fo:instream-foreign-object content-width="40mm" fox:alt-text="Co-publisher logo" fox:placement="Block">
									<xsl:copy-of select="(mn:logo[not(@type)]/mn:image/*[local-name() = 'svg'] | mn:logo[@type = 'full']/mn:image/*[local-name() = 'svg'])[1]"/>
								</fo:instream-foreign-object>
							</xsl:for-each>
						</fo:block>
						<fo:block color="{$wmo_cover_ink}" font-family="PF Bague Sans Pro" font-size="6.5pt" line-height="1.4" margin-top="1.5mm">
							<fo:block>In conjunction with the</fo:block>
							<xsl:for-each select="$copubs">
								<fo:block><xsl:value-of select="mn:name"/></fo:block>
							</xsl:for-each>
						</fo:block>
				</fo:block-container>
					</xsl:if>
			</fo:flow>
		</fo:page-sequence>
	</xsl:template> <!-- END cover-page -->


	<xsl:template name="inner-cover-page">
		<fo:page-sequence master-reference="first" force-page-count="no-force" initial-page-number="1">
			<fo:static-content flow-name="header" role="SKIP"><fo:block font-size="0pt" role="SKIP"><fo:wrapper role="artifact">&#160;</fo:wrapper></fo:block></fo:static-content>
			<fo:static-content flow-name="footer" role="SKIP"><fo:block font-size="0pt" role="SKIP"><fo:wrapper role="artifact">&#160;</fo:wrapper></fo:block></fo:static-content>
			<fo:flow flow-name="xsl-region-body">

				<xsl:choose>
					<xsl:when test="$wmo_is_report_cover">
						<!-- Title page per the WMO-No. 1403 convention: the
						     cover body identical to the outer cover - chip
						     strip, tagline, title block, blue logotype,
						     WMO-No. - on white, shifted into the first
						     master's content-box coordinates. -->
						<xsl:call-template name="wmo_report_cover_body">
							<xsl:with-param name="dx" select="-28"/>
							<xsl:with-param name="dy" select="-24"/>
						</xsl:call-template>
					</xsl:when>
					<xsl:otherwise>
				<!-- Title page per the WMO-No. 574 (2024) convention: the
				     cover furniture in the dark ink on white — title
				     30/57.5, edition 30/145.6, emblem + wordmark from the
				     574 title page's own vector lockup, WMO-No. 30/283.8,
				     all PF Bague Sans Pro. -->
				<fo:block-container absolute-position="absolute" left="-28mm" top="-24mm" width="210mm" height="297mm" font-size="0pt" role="SKIP">
					<fo:block font-size="0pt" role="SKIP">
						<fo:instream-foreign-object content-width="210mm" content-height="297mm" fox:alt-text="WMO emblem and wordmark" fox:placement="Block">
							<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="210mm" height="297mm" viewBox="0 0 595.28 841.89"> <defs> <g> </g> <clipPath id="clip-0"> <path clip-rule="nonzero" d="M 54.34 686 L 64 686 L 64 703 L 54.34 703 Z M 54.34 686 "/> </clipPath> <clipPath id="clip-1"> <path clip-rule="nonzero" d="M 72 650.96 L 110 650.96 L 110 689 L 72 689 Z M 72 650.96 "/> </clipPath> </defs> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 74.52 696.6 L 74.2 697.22 L 73.72 697.25 L 73.4 698.07 L 72.98 698.93 L 72.98 700.16 L 71.15 700.18 L 70.86 700.36 L 70.04 700.32 L 69.53 699.81 L 68.9 699.88 L 68.37 700.11 L 67.7 700.02 L 67.49 700.36 L 67.31 701.19 L 67.27 702.27 L 67.68 702.62 L 67.64 703.7 L 68.48 704.48 L 68.57 703.26 L 69.42 703.68 L 69.49 703.1 L 70 703.47 L 70.04 704 L 70.56 704.08 L 71.3 704.75 L 71.66 705.5 L 72.6 705.84 L 72.73 706.29 L 74.45 707.54 L 76.8 707.84 L 77.44 708.61 L 78.6 708.36 L 79.33 708.2 L 80.54 708.11 L 80.75 707.43 L 80.01 705.78 L 78.82 704.2 L 78.77 703.02 L 78.75 702.43 L 78.15 701.77 L 78.18 700.98 L 78.49 700.46 L 78.33 699.76 L 77.79 699.89 L 77.85 698.56 L 77.04 697.1 L 77.11 696.66 L 76.79 696.16 L 77.05 695.73 L 77.63 695.66 L 77.8 694.88 L 78.48 694.66 L 78.52 693.93 L 78.29 693.58 L 78.56 692.9 L 79.14 692.59 L 79.62 692.65 L 79.68 693.73 L 79.91 693.89 L 79.66 694.13 L 79.84 694.53 L 79.81 695.12 L 79.51 695.5 L 79.89 696.84 L 80.25 696.17 L 80.54 696.28 L 80.95 696.69 L 82.24 696.79 L 82.23 697.24 L 82.71 697.11 L 82.93 697.61 L 83.36 697.88 L 83.69 697.94 L 83.62 698.47 L 83.97 697.95 L 84.04 698.84 L 84.5 699.2 L 84.53 698.47 L 84.87 698.34 L 84.9 697.65 L 85.54 697.19 L 85.57 696.65 L 86.28 696.83 L 86.51 695.91 L 87.07 695.14 L 87.34 694.47 L 87.86 694.69 L 87.83 695.23 L 87.54 695.46 L 87.86 695.77 L 87.37 695.99 L 86.98 696.17 L 87.01 696.52 L 86.86 696.76 L 86.51 697.04 L 86.34 697.61 L 85.94 697.99 C 85.94 697.99 86.51 698.31 86.65 698.27 C 86.8 698.22 87.86 698.18 87.86 698.18 L 87.97 697.74 L 88.36 697.56 L 88.99 697.49 L 89.18 696.41 L 89.64 695.7 L 89.04 695.04 L 88.85 695.08 L 88.7 695.36 L 88.73 694.48 L 88.31 694.12 L 88.33 693.53 L 87.87 693.22 L 87.8 693.66 L 87.6 693.84 L 87.37 693.64 L 87.68 693.01 L 87.65 692.71 L 87.31 692.8 L 86.82 692.98 L 86.79 692.58 L 87.03 692.64 L 87.46 692.46 L 87.35 691.82 L 88.46 691.72 L 89 691.21 L 88.99 690.47 L 89.33 690.39 L 89.34 690.09 L 89.05 690.03 L 89.02 689.64 L 89.37 689.41 L 90.05 689.14 L 90.06 688.85 L 88.7 689.13 L 88.32 689.07 L 88.39 688.48 L 88.15 688.57 L 87.75 689.09 L 87.58 689.62 L 86.8 690.08 L 86.12 690 L 85.91 689.45 L 85.52 689.43 L 85.31 689.91 L 84.64 689.93 L 83.55 689.3 L 82.46 689.05 L 81.77 689.36 L 80.61 689.61 L 79.73 690.16 L 79.52 690.34 L 79.86 690.45 L 80.49 690.23 L 81.12 690.07 L 81.41 690.18 L 81.3 690.42 L 80.72 690.45 L 79.41 690.73 L 78.69 690.79 L 78.33 691.37 L 78.22 691.75 L 77.87 692.13 L 77.98 692.88 L 77.77 693.41 L 77.51 693.79 L 77.45 694.18 L 77.2 694.41 L 77.18 694.9 L 76.75 694.73 L 76.76 695.71 L 76.5 696.35 L 76.62 696.79 L 76.32 697.07 L 75.65 696.99 L 75.04 696.62 Z M 74.52 696.6 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 78.98 695.47 L 78.61 695.26 L 78.53 695.89 L 78.75 696.39 L 78.31 696.67 L 78.28 697.45 L 78.59 698.11 L 78.88 699.15 L 78.97 698.17 L 79.29 697.5 L 78.8 697.67 L 78.82 697.08 L 79.09 696.41 L 78.82 695.81 Z M 78.98 695.47 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 79.22 696.66 L 79.11 697.05 L 79.48 697.31 L 79.36 696.96 Z M 79.22 696.66 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 69.48 705.89 L 69.55 706.54 L 69.88 706.8 L 69.86 707.09 L 70.24 707.16 L 70.21 706.66 L 69.95 706.07 Z M 69.48 705.89 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 74.74 713.59 L 75.22 713.66 L 75.25 713.91 L 75.62 714.27 L 75.22 714.74 L 74.72 713.98 Z M 74.74 713.59 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 102.41 706.58 L 102.57 706.34 L 102.85 706.4 L 103.41 707.06 L 103.34 707.5 L 103.57 707.61 L 103.57 708.94 L 103.22 709.16 L 102.68 709.48 L 102.29 709.52 L 102.33 708.59 L 102.1 708.33 L 102.13 707.7 L 102.57 707.37 L 102.55 706.78 L 102.27 706.57 Z M 102.41 706.58 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 96.57 703.82 L 95.18 703.75 L 96.21 704.24 L 97.53 704.99 L 99.32 704.67 L 99.5 703.85 L 99.94 703.62 L 100.19 704.47 L 100.2 705.55 L 100.31 706.43 L 99.84 707.15 L 99.82 707.74 L 100.57 708.21 L 100.93 708.87 L 100.89 709.65 L 100.35 710.17 L 100.25 711.49 L 99.99 711.87 L 99.8 712.8 L 98.7 713.88 L 97.92 714.23 L 97.47 714.7 L 96.75 714.67 L 96.3 715.24 L 95.4 714.86 L 94.61 714.23 L 94.44 713.59 L 93.87 713.56 L 93.14 712.4 L 93.41 711.73 L 92.92 710.72 L 91.93 710.23 L 91.06 709.31 L 89.29 709.14 L 88.96 708.78 L 87.43 708.81 L 86.68 708.33 L 86.74 707.89 L 85.92 706.92 L 86.22 706.45 L 86.51 705.43 L 87.63 704.94 L 88.04 704.32 L 88.52 704.24 L 88.87 704.06 L 89.63 704.2 L 89.98 703.91 L 91.29 703.78 L 91.66 704.04 L 93.26 703.62 L 93.51 703.43 L 94.08 703.61 L 94.62 703.14 L 95.16 702.92 L 95.66 702.55 L 95.47 702.34 L 94.8 702.36 L 94.16 702.87 L 93.68 702.86 L 93.51 702.25 L 94.45 701.61 L 95.27 701.55 L 95.43 701.06 L 94.57 700.83 L 94.14 700.71 L 93.85 701 L 94.03 701.2 L 93.83 701.34 L 93.31 701.12 L 93.3 701.56 L 93.23 702.05 L 93.32 702.29 L 93.16 702.48 L 93.34 702.74 L 93 702.96 L 92.96 702.77 L 93.02 702.53 L 92.59 702.27 L 92.12 701.95 C 92.12 701.95 91.46 701.82 91.45 701.97 C 91.45 702.12 91.58 702.41 91.58 702.41 L 92.14 702.78 L 92.52 702.9 L 92.56 703.14 L 92.37 702.99 L 92.22 703.18 L 92.06 703.52 L 91.93 703.31 L 91.89 702.92 L 91.47 702.75 L 90.89 702.73 L 90.18 702.7 L 90.14 703.46 L 89.87 703.71 L 89.19 703.83 L 88.95 703.89 L 88.7 703.66 L 88.46 703.43 L 88.6 702.99 L 88.73 702.83 L 89.04 702.7 L 89.6 702.67 L 89.83 702.31 L 89.31 701.97 L 89.71 701.59 L 90.32 701.45 L 90.44 700.82 L 90.73 700.71 L 90.73 700.9 L 90.58 700.97 L 90.62 701.09 L 91.42 700.94 L 91.84 700.78 L 91.91 700.22 L 92.71 699.87 L 92.66 699.57 L 92.2 699.47 L 92.01 698.9 L 91.72 698.91 L 91.47 699.2 L 91.52 699.81 L 91.11 700.5 L 90.77 700.49 L 90.76 700.1 L 90.26 700.54 L 90.29 699.98 L 90.38 699.47 L 91 698.98 L 91.26 697.81 L 91.66 697.54 L 92.36 697.54 L 92.65 697.34 L 92.53 696.84 L 92.57 696.35 L 92.75 696.16 L 92.81 695.79 L 92.43 695.7 L 92.44 695.41 L 92.66 695.18 L 92.47 694.6 L 91.64 694.46 L 91.7 694.22 L 91.97 694.04 L 92.45 693.89 L 92.19 693.29 L 92.19 692.62 L 91.76 692.58 L 91.44 692.3 L 91.61 692.06 L 91.76 691.4 L 90.95 691.34 L 90.7 691.48 L 89.82 690.8 L 89.55 690.32 L 89.8 689.96 L 90.43 689.82 L 90.61 689.49 L 90.14 689.2 L 90.25 688.93 L 90.61 689.14 L 91.54 689.26 L 91.89 688.78 L 91.84 688.31 L 92.83 688.19 C 92.83 688.19 92.87 688.48 92.94 688.41 C 93.02 688.34 92.75 688.8 92.75 688.8 L 92.25 689.29 L 92.55 689.57 L 92.64 689.75 L 93.02 689.86 L 93.06 690.14 L 93.6 689.99 L 93.93 689.91 C 93.93 689.91 93.83 688.89 94 688.9 C 94.17 688.91 94.85 688.77 94.85 688.77 L 95.56 688.85 L 95.86 689.33 L 96.77 689.37 L 96.66 688.55 L 97.31 688.39 L 98.17 688.52 L 97.43 689 L 96.96 689.84 L 97.32 690.11 L 97.35 690.43 L 97.62 689.65 L 97.56 689.38 L 97.9 689.27 L 98.07 689.94 L 98.43 689.39 L 98.25 689.12 L 98.59 688.91 L 99.01 689.22 L 99.51 689.37 L 100.16 689.32 L 100.66 690.06 L 100.65 690.25 L 101.22 690.43 L 101.29 691.04 L 101.61 690.84 L 102.09 690.41 L 102.51 690.53 L 103.06 691.24 L 102.92 692.36 L 103.59 692.3 L 103.64 691.71 L 103.91 691.65 L 104.02 691.41 L 104.23 691.27 L 104.39 690.91 L 104.5 691.77 L 104.26 691.98 L 104.1 692.22 L 103.97 692.59 L 103.48 692.71 L 102.59 692.74 L 102.35 693.4 L 102.41 693.84 L 101.95 694.34 L 101.86 694.65 L 101.29 695.12 L 101.35 695.44 L 101.73 695.61 L 101.9 696.1 L 102.12 696.13 L 102.27 696.48 L 102.36 697.3 L 102.64 697.39 L 102.7 697.68 L 103.08 697.82 L 103.3 698.35 L 103.08 698.56 L 102.57 698.58 L 101.62 699.04 L 101.31 698.84 L 100.83 698.78 L 100.82 699.17 L 100.07 699.18 L 99.39 700.02 L 98.92 700.9 L 98.44 700.85 L 98.21 701.34 L 97.43 701.52 L 97.44 701.87 L 97.77 702.07 L 98.25 702.05 L 98.67 701.26 L 99.61 701.03 L 99.86 701.95 L 99.3 702.78 L 99.29 703.52 L 99.02 704.27 L 98.92 704.46 L 98.78 704.33 L 98.22 704.5 L 97.61 704.2 L 97.41 704.39 Z M 96.57 703.82 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 100.59 702.32 L 100.36 702.61 L 100.39 703.1 L 100.6 703.3 L 100.8 703.14 L 100.75 702.61 L 100.83 702.48 Z M 100.59 702.32 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 103.17 697.43 L 103.38 697.02 L 103.91 697.05 L 103.94 697.27 C 103.94 697.27 104.33 697.21 104.3 697.29 C 104.28 697.36 104.25 697.51 104.25 697.51 L 104.04 697.84 L 103.83 697.79 Z M 103.17 697.43 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 104.32 694.05 L 104.35 692.63 L 104.81 692.55 L 104.96 691.7 L 104.75 691.02 L 105.21 690.5 L 104.95 689.78 L 104.38 689.49 L 103.56 689.55 L 103.48 688.73 L 102.8 688.31 L 102.84 687.95 L 103.21 688.01 L 102.7 687.67 L 103.21 687.57 L 103.28 686.88 L 102.6 686.54 L 102.44 685.72 L 101.69 685.83 L 101.63 685.61 L 101.8 685.52 L 101.9 684.98 L 101.34 684.61 L 101.29 683.88 L 100.43 683.3 L 100.31 682.58 L 100.04 682.35 L 99.72 682.26 L 99.39 681.66 L 99.57 681.34 L 99.39 681 L 98.68 680.79 L 99.06 680.24 L 98.44 679.62 L 98.45 679.45 L 99.47 679.57 L 99.58 679.82 L 99.6 680.64 L 100.06 680.95 L 100.73 681.18 L 101.48 682.19 L 101.07 682.2 L 100.83 682.21 L 101.35 683 L 101.5 683.37 L 101.96 683.46 L 102.04 683.89 L 101.99 684.38 L 102.35 684.46 L 102.73 685.04 L 103.15 685.43 L 103.52 686.33 L 103.75 686.22 L 104.62 688.39 L 105.09 688.05 C 105.09 688.05 104.81 687.72 104.84 687.57 C 104.88 687.43 104.53 686.94 104.61 686.95 C 104.68 686.95 104.89 686.86 104.89 686.86 C 104.89 686.86 105.24 687.24 105.21 687.34 C 105.18 687.43 105.41 687.86 105.41 687.86 L 105.48 689 L 105.67 689.59 L 105.58 690.6 L 105.33 690.9 L 105.46 691.25 L 105.39 692.55 L 105.02 692.8 L 104.54 693.89 Z M 104.32 694.05 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 103.43 684.59 L 103.81 684.65 L 104.03 685.05 L 104.01 685.54 C 104.01 685.54 103.82 685.58 103.77 685.48 C 103.73 685.38 103.62 685.16 103.62 685.16 C 103.62 685.16 103.36 685.07 103.39 684.98 C 103.41 684.88 103.43 684.59 103.43 684.59 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 104.23 685.6 L 104.46 685.73 L 104.62 685.96 L 104.47 686.64 L 104.25 686.59 L 104.23 686.21 L 104.02 686.04 Z M 104.23 685.6 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 93.6 688.15 L 94.08 688.22 L 94.27 688.15 L 94.58 688.21 L 94.71 688.64 L 95.58 687.94 L 96.33 687.7 C 96.33 687.7 96.98 688.18 97.06 688.18 C 97.13 688.18 97.52 688.2 97.52 688.2 L 98.71 688.18 L 97.83 687.48 L 97.28 687.45 L 97.11 687.57 L 97.12 687.3 L 96.31 687.09 L 95.85 687.21 L 95.74 687.53 L 95.22 687.85 L 94.57 687.77 L 94.44 687.57 L 94.25 687.54 L 94.19 687.78 L 93.93 687.75 L 93.89 687.99 L 93.6 688.05 Z M 93.6 688.15 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 99.13 688.64 L 99.36 688.43 L 99.83 688.45 L 99.97 688.68 L 99.7 688.96 L 99.4 688.97 L 99.36 688.82 Z M 99.13 688.64 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 100.18 688.81 L 100.34 688.32 L 100.61 688.19 L 100.61 687.72 L 100.8 687.54 L 100.82 687.21 L 100.63 687.13 L 101.15 686.84 L 100.94 686.58 L 101.43 686.31 L 101.65 686.37 L 101.74 687.16 L 101.28 687.16 L 101.38 687.56 L 101.16 687.6 L 101.12 688.11 L 101.42 687.88 L 101.75 687.9 L 102.18 688.01 L 102.05 688.45 L 101.13 688.34 L 101.15 688.58 L 100.86 688.74 Z M 100.18 688.81 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 95.23 677.38 C 95.21 677.45 95.19 677.89 95.19 677.89 L 95.98 679.08 L 96.56 679.12 L 96.72 679.28 L 97.23 679.28 L 96.82 678.7 L 96.39 678.55 L 95.99 677.82 L 95.42 677.58 L 95.41 677.38 Z M 95.23 677.38 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 97.45 679.73 L 97.43 680.14 L 97.71 680.36 L 98.53 680.34 L 98.28 679.99 L 97.88 679.89 L 97.81 679.7 Z M 97.45 679.73 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 103.14 676.93 L 102.62 676.89 L 102.37 676.61 L 101.81 676.77 L 101.16 676.87 L 101.07 677.15 L 100.3 677.57 L 100.32 677.84 L 100.74 678.21 L 101.3 678.63 L 101.39 679.34 L 101.75 679.98 L 101.34 680.43 L 101.89 680.79 L 101.95 681.35 L 102.51 681.16 L 103.34 681.55 L 103.26 681.98 L 103.04 682.47 L 103.87 683.6 L 104.21 683.49 L 104.43 683.73 L 104.66 683.6 L 104.73 684.11 C 104.73 684.11 104.78 684.47 104.92 684.5 C 105.06 684.52 105.53 684.52 105.53 684.52 L 105.52 684.69 L 106.16 684.9 C 106.16 684.9 106.19 685.11 106.21 685.22 C 106.22 685.32 106.46 685.35 106.46 685.35 L 106.89 685.72 L 107.13 686.36 C 107.13 686.36 107.47 686.57 107.57 686.58 C 107.67 686.59 108.04 686.58 108.04 686.58 L 108.25 686.09 L 108.94 685.75 L 108.9 685.21 L 108.38 684.09 L 106.7 681.7 L 106.38 681.11 L 105.25 679.92 L 105.49 679.46 L 105.32 679.24 L 105 679.23 C 105 679.23 104.86 678.66 104.86 678.61 C 104.86 678.54 104.27 677.75 104.27 677.75 L 104.18 677.31 L 104 677.37 L 103.81 677.52 L 103.63 677.43 L 103.31 677.36 Z M 103.14 676.93 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 101.65 675.08 L 102.38 675.36 L 102.65 675.84 L 103.09 675.88 L 102.88 675.7 L 102.9 675.04 L 102.72 674.81 L 101.78 674.87 Z M 101.65 675.08 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 113.82 697.79 C 113.82 697.79 113.43 698.11 113.42 698.19 C 113.42 698.26 113.41 698.55 113.41 698.55 L 113.72 698.52 L 113.89 698.35 Z M 113.82 697.79 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 111.23 700.07 L 111.15 700.27 L 110.82 700.28 L 110.81 701.09 L 111.18 700.86 L 111.3 700.62 L 111.48 700.55 L 111.52 700.26 L 111.32 700.32 Z M 111.23 700.07 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 111.9 703.69 L 111.62 703.65 L 111.51 703.92 L 111.27 703.91 L 111.18 704.2 L 110.99 704.31 L 111.05 704.63 L 111.43 704.6 L 111.86 704.12 Z M 111.9 703.69 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 112.62 703.16 L 112.34 703.02 L 112.22 703.53 L 112.45 703.74 Z M 112.62 703.16 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 112.79 702.45 L 113.01 702.54 L 112.71 702.82 L 112.64 702.71 Z M 112.79 702.45 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 89.51 700.57 L 89.42 700.62 L 89.36 700.87 L 89.48 700.91 L 89.35 701.08 L 89.31 701.41 L 89.19 701.62 L 89.41 701.57 L 89.64 701.49 L 89.73 701.44 L 89.62 701.32 L 89.68 701.04 L 89.62 700.86 L 89.63 700.56 Z M 89.51 700.57 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 89.26 701.07 L 89.26 701.22 L 89.2 701.41 L 89.08 701.33 L 89.09 701.16 Z M 89.26 701.07 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 95.93 700.04 C 95.93 700.04 95.7 700.27 95.8 700.27 C 95.89 700.27 96.03 700.45 96.03 700.45 L 96.39 700.47 L 96.42 700.86 L 96.77 700.73 L 97.01 700.7 L 97.27 700.19 L 97.02 699.93 L 96.39 699.98 L 95.96 699.96 Z M 95.93 700.04 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 95.11 699.36 L 95.5 699.38 L 95.97 699.59 L 95.86 699.86 L 95.36 699.81 L 95.28 699.56 Z M 95.11 699.36 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 84.86 693.35 L 85.12 693.46 L 85.27 693.91 L 85.21 694.16 L 85.42 694.26 L 85.43 695.24 L 84.99 695.32 L 84.84 695.02 L 85.04 694.76 L 85.02 694.17 L 84.73 694.6 L 84.05 694.93 L 84.19 694.48 L 84.55 694.3 L 84.93 693.97 L 84.77 693.59 L 84.2 693.47 L 84.31 693.16 Z M 84.86 693.35 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 90.53 725.71 C 96.74 728.36 99.18 730.51 99.11 731.99 C 99.06 732.94 96.53 729.97 95.02 728.93 C 93.28 727.61 91.46 726.43 89.61 726.07 C 87.81 725.73 74.58 731.01 68.19 726.42 C 74.91 725.99 83.54 722.72 90.53 725.71 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 62.84 681.04 C 62.82 681.28 62.16 682.28 62.21 682.19 C 64.74 678.3 66.01 679.04 68.77 676.66 C 68.32 681.02 63.34 683.75 60.93 685.61 C 59.78 679.14 61.17 673.5 64.53 668.58 C 63.62 673.44 63.37 673.76 62.84 681.04 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 63.82 679.16 C 64.1 674.69 67.07 671.85 70.54 670 C 69.54 672.95 67.97 676.82 63.82 679.16 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 59.84 689.98 C 60.73 687.62 63.05 684.84 65.5 683.53 C 65.17 688.11 61.14 691.28 59.01 695.32 C 56.55 689.54 55.43 681.68 58.95 676.06 C 58.99 680.46 60.31 686.32 59.84 689.98 "/> <g clip-path="url(#clip-0)"> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 59.36 698.15 C 60.14 695.64 60.8 693.36 62.82 691.39 C 64.16 695.1 61.73 699.31 60.15 702.74 C 56.24 698.36 53.66 693.71 54.82 686.74 C 56.3 690.65 57.35 694.56 59.36 698.15 "/> </g> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 61.52 707.49 C 61.47 702.9 61.92 701.11 63.26 698.38 C 65.39 702.85 64.13 707.92 63.79 712.72 C 57.77 708.6 55.03 704.17 54.34 697.2 C 56.87 701.11 59.99 703.64 61.52 707.49 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 70.32 720.2 C 66.06 719.44 61.25 718.02 59.23 713.65 L 57.11 708.09 C 59.46 711.66 62 712.14 65.96 716.15 C 64.53 710.87 65.62 709.73 65.17 706.23 C 68.86 709.84 68.98 715.4 70.32 720.2 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 78.38 724.13 C 74.8 723.92 71.11 725.99 67.86 724.13 C 65.95 723.04 64.16 721.08 62.82 719.33 C 65.28 720.97 70.32 720.26 73.35 722.22 C 70.46 719.82 71.83 716.43 69.77 712.96 C 69.76 712.88 69.76 712.89 69.76 712.89 C 74.62 714.87 74.67 722.69 78.38 724.13 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 92.17 725.71 C 85.96 728.36 83.52 730.51 83.59 731.99 C 83.64 732.94 86.17 729.97 87.68 728.93 C 89.42 727.61 91.23 726.43 93.09 726.07 C 94.89 725.73 108.12 731.01 114.51 726.42 C 107.79 725.99 99.16 722.72 92.17 725.71 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 119.86 681.04 C 119.88 681.28 120.55 682.28 120.49 682.19 C 117.96 678.3 116.69 679.04 113.93 676.66 C 114.38 681.02 119.36 683.75 121.78 685.61 C 122.92 679.14 121.53 673.5 118.17 668.58 C 119.08 673.44 119.33 673.76 119.86 681.04 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 118.88 679.16 C 118.59 674.69 115.63 671.85 112.16 670 C 113.17 672.95 114.73 676.82 118.88 679.16 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 122.86 689.98 C 121.97 687.62 119.65 684.84 117.19 683.53 C 117.53 688.11 121.56 691.28 123.69 695.32 C 126.15 689.54 127.27 681.68 123.75 676.06 C 123.71 680.46 122.39 686.32 122.86 689.98 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 123.34 698.15 C 122.56 695.64 121.9 693.36 119.88 691.39 C 118.54 695.1 120.97 699.31 122.55 702.74 C 126.46 698.36 129.04 693.71 127.88 686.74 C 126.4 690.65 125.35 694.56 123.34 698.15 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 121.18 707.49 C 121.23 702.9 120.78 701.11 119.44 698.38 C 117.31 702.85 118.57 707.92 118.91 712.72 C 124.93 708.6 127.67 704.17 128.36 697.2 C 125.82 701.11 122.71 703.64 121.18 707.49 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 112.38 720.2 C 116.63 719.44 121.45 718.02 123.46 713.65 L 125.59 708.09 C 123.24 711.66 120.7 712.14 116.75 716.15 C 118.17 710.87 117.08 709.73 117.53 706.23 C 113.84 709.84 113.72 715.4 112.38 720.2 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 104.32 724.13 C 107.9 723.92 111.59 725.99 114.84 724.13 C 116.75 723.04 118.54 721.08 119.88 719.33 C 117.42 720.97 112.38 720.26 109.35 722.22 C 112.24 719.82 110.87 716.43 112.93 712.96 C 112.95 712.88 112.94 712.89 112.94 712.89 C 108.08 714.87 108.04 722.69 104.32 724.13 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 112.25 695.22 C 112.19 689.63 109.92 684.56 106.28 680.84 L 109.5 677.62 C 113.97 682.16 116.74 688.38 116.8 695.22 Z M 106.28 710.07 C 109.92 706.35 112.19 701.28 112.25 695.69 L 116.8 695.69 C 116.74 702.54 113.97 708.75 109.5 713.29 Z M 91.57 716.37 C 97.16 716.31 102.23 714.04 105.95 710.4 L 109.17 713.62 C 104.62 718.09 98.41 720.86 91.57 720.93 Z M 76.71 710.4 C 80.44 714.04 85.51 716.31 91.1 716.37 L 91.1 720.93 C 84.25 720.86 78.04 718.09 73.5 713.62 Z M 70.42 695.69 C 70.48 701.28 72.75 706.35 76.39 710.07 L 73.17 713.29 C 68.7 708.75 65.93 702.54 65.86 695.69 Z M 76.39 680.84 C 72.75 684.56 70.48 689.63 70.42 695.22 L 65.86 695.22 C 65.93 688.38 68.7 682.16 73.17 677.62 Z M 91.1 674.54 C 85.51 674.6 80.44 676.86 76.71 680.51 L 73.5 677.29 C 78.04 672.82 84.25 670.04 91.1 669.98 Z M 105.95 680.51 C 102.23 676.86 97.16 674.6 91.57 674.54 L 91.57 669.98 C 98.41 670.04 104.62 672.82 109.17 677.29 Z M 107.23 695.22 C 107.16 691.02 105.46 687.2 102.73 684.39 L 105.95 681.16 C 109.51 684.8 111.72 689.76 111.79 695.22 Z M 102.73 706.52 C 105.46 703.71 107.16 699.89 107.23 695.69 L 111.79 695.69 C 111.72 701.15 109.51 706.11 105.95 709.75 Z M 91.57 711.35 C 95.77 711.29 99.59 709.58 102.4 706.85 L 105.62 710.07 C 101.98 713.63 97.03 715.84 91.57 715.91 Z M 80.27 706.85 C 83.08 709.58 86.89 711.29 91.1 711.35 L 91.1 715.91 C 85.64 715.84 80.68 713.63 77.04 710.07 Z M 75.44 695.69 C 75.5 699.89 77.21 703.71 79.94 706.52 L 76.71 709.75 C 73.16 706.11 70.95 701.15 70.88 695.69 Z M 79.94 684.39 C 77.21 687.2 75.5 691.02 75.44 695.22 L 70.88 695.22 C 70.95 689.76 73.16 684.8 76.71 681.16 Z M 91.1 679.56 C 86.89 679.62 83.08 681.32 80.27 684.06 L 77.04 680.84 C 80.68 677.28 85.64 675.06 91.1 675 Z M 102.4 684.06 C 99.59 681.32 95.77 679.62 91.57 679.56 L 91.57 675 C 97.03 675.06 101.98 677.28 105.62 680.84 Z M 102.21 695.22 C 102.15 692.4 101.01 689.84 99.18 687.93 L 102.4 684.71 C 105.05 687.44 106.7 691.14 106.76 695.22 Z M 99.18 702.97 C 101.01 701.07 102.15 698.51 102.21 695.69 L 106.76 695.69 C 106.7 699.77 105.05 703.46 102.4 706.2 Z M 91.57 706.33 C 94.39 706.27 96.95 705.12 98.86 703.3 L 102.07 706.52 C 99.35 709.17 95.65 710.82 91.57 710.88 Z M 83.82 703.3 C 85.72 705.12 88.28 706.27 91.1 706.33 L 91.1 710.88 C 87.02 710.82 83.32 709.17 80.59 706.52 Z M 80.46 695.69 C 80.52 698.51 81.66 701.07 83.49 702.97 L 80.27 706.2 C 77.62 703.46 75.97 699.77 75.91 695.69 Z M 83.49 687.93 C 81.66 689.84 80.52 692.4 80.46 695.22 L 75.91 695.22 C 75.97 691.14 77.62 687.44 80.27 684.71 Z M 91.1 684.58 C 88.28 684.64 85.72 685.78 83.82 687.61 L 80.59 684.39 C 83.32 681.74 87.02 680.09 91.1 680.03 Z M 98.86 687.61 C 96.95 685.78 94.39 684.64 91.57 684.58 L 91.57 680.03 C 95.65 680.09 99.35 681.74 102.07 684.39 Z M 97.19 695.22 C 97.13 693.78 96.55 692.47 95.63 691.48 L 98.86 688.26 C 100.59 690.08 101.68 692.53 101.74 695.22 Z M 95.63 699.43 C 96.55 698.43 97.13 697.12 97.19 695.69 L 101.74 695.69 C 101.68 698.38 100.59 700.83 98.86 702.64 Z M 91.57 701.3 C 93.01 701.25 94.31 700.67 95.3 699.75 L 98.53 702.97 C 96.71 704.71 94.26 705.8 91.57 705.86 Z M 87.36 699.75 C 88.36 700.67 89.66 701.25 91.1 701.3 L 91.1 705.86 C 88.41 705.8 85.96 704.71 84.14 702.97 Z M 85.48 695.69 C 85.54 697.12 86.12 698.43 87.04 699.43 L 83.82 702.64 C 82.07 700.83 80.99 698.38 80.93 695.69 Z M 87.04 691.48 C 86.12 692.47 85.54 693.78 85.48 695.22 L 80.93 695.22 C 80.99 692.53 82.07 690.08 83.82 688.26 Z M 91.1 689.6 C 89.66 689.66 88.36 690.24 87.36 691.15 L 84.14 687.93 C 85.96 686.2 88.41 685.11 91.1 685.05 Z M 95.3 691.15 C 94.31 690.24 93.01 689.66 91.57 689.6 L 91.57 685.05 C 94.26 685.11 96.71 686.2 98.53 687.93 Z M 91.34 700.85 C 88.36 700.85 85.94 698.43 85.94 695.45 C 85.94 692.48 88.36 690.06 91.34 690.06 C 94.31 690.06 96.73 692.48 96.73 695.45 C 96.73 698.43 94.31 700.85 91.34 700.85 M 91.33 669.52 C 77.03 669.52 65.39 681.15 65.39 695.45 C 65.39 709.76 77.03 721.39 91.33 721.39 C 105.64 721.39 117.27 709.76 117.27 695.45 C 117.27 681.15 105.64 669.52 91.33 669.52 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 91.49 742.4 L 91.44 742.4 L 88.55 750.31 L 88.31 750.31 L 84.29 739.55 L 85.6 739.55 L 88.49 747.25 L 88.52 747.25 L 91.34 739.45 L 91.59 739.45 L 94.46 747.25 L 94.49 747.25 L 97.34 739.55 L 98.64 739.55 L 94.6 750.31 L 94.36 750.31 Z M 91.49 742.4 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 101.82 748.04 C 102.58 748.87 103.62 749.27 104.9 749.27 C 106.14 749.27 107.17 748.85 107.95 748.01 C 108.74 747.15 109.13 746.11 109.13 744.88 C 109.13 743.63 108.72 742.59 107.93 741.75 C 107.14 740.89 106.13 740.47 104.9 740.47 C 103.66 740.47 102.64 740.89 101.85 741.73 C 101.05 742.58 100.66 743.63 100.66 744.88 C 100.66 746.16 101.05 747.21 101.82 748.04 M 100.81 748.84 C 99.82 747.8 99.32 746.48 99.32 744.88 C 99.32 743.34 99.86 742.03 100.94 740.96 C 102.03 739.87 103.36 739.34 104.9 739.34 C 106.49 739.34 107.8 739.87 108.85 740.94 C 109.91 741.99 110.43 743.3 110.43 744.88 C 110.43 746.45 109.91 747.77 108.85 748.82 C 107.82 749.88 106.5 750.39 104.9 750.39 C 103.18 750.39 101.82 749.88 100.81 748.84 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 116.39 739.53 C 117.38 739.53 118.26 739.82 118.99 740.42 C 119.73 741 120.11 741.82 120.11 742.87 C 120.11 743.63 119.85 744.33 119.33 744.96 C 118.81 745.58 118.09 746 117.19 746.24 L 120.69 750.23 L 119.07 750.23 L 115.27 745.74 L 115.27 745.53 C 117.56 745.45 118.79 744.33 118.79 742.96 C 118.79 741.48 117.75 740.58 116.2 740.58 L 113.88 740.58 L 113.88 750.23 L 112.57 750.23 L 112.57 739.53 Z M 116.39 739.53 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 122.31 739.51 L 123.62 739.51 L 123.62 749.13 L 129.22 749.13 L 129.22 750.23 L 122.31 750.23 Z M 122.31 739.51 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 137.34 741.78 C 136.68 740.99 135.7 740.6 134.39 740.6 L 131.99 740.6 L 131.99 749.13 L 134.54 749.13 C 135.79 749.11 136.74 748.72 137.37 747.95 C 138.02 747.17 138.35 746.13 138.35 744.85 C 138.35 743.6 138 742.58 137.34 741.78 M 130.69 750.23 L 130.69 739.51 L 134.36 739.51 C 135.98 739.51 137.26 740 138.2 740.97 C 139.16 741.95 139.62 743.23 139.62 744.83 C 139.62 746.44 139.17 747.75 138.27 748.74 C 137.36 749.73 136.11 750.23 134.54 750.23 Z M 130.69 750.23 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 90.87 765.37 L 90.61 765.37 L 86.72 760.18 L 86.69 760.21 L 86.69 767.69 L 85.44 767.69 L 85.44 756.89 L 85.71 756.89 L 90.76 763.7 L 95.77 756.89 L 96.05 756.89 L 96.05 767.69 L 94.8 767.69 L 94.8 763.9 C 94.81 762.23 94.81 760.96 94.81 760.09 L 94.76 760.05 Z M 90.87 765.37 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 105.9 766.59 L 105.9 767.69 L 98.66 767.69 L 98.66 756.97 L 105.5 756.97 L 105.5 758.06 L 99.97 758.06 L 99.97 761.52 L 105.07 761.52 L 105.07 762.58 L 99.97 762.58 L 99.97 766.59 Z M 105.9 766.59 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 114.8 758.06 L 111.4 758.06 L 111.4 767.69 L 110.09 767.69 L 110.09 758.06 L 106.65 758.06 L 106.65 756.96 L 114.8 756.96 Z M 114.8 758.06 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 123.59 766.59 L 123.59 767.69 L 116.34 767.69 L 116.34 756.97 L 123.19 756.97 L 123.19 758.06 L 117.66 758.06 L 117.66 761.52 L 122.77 761.52 L 122.77 762.58 L 117.66 762.58 L 117.66 766.59 Z M 123.59 766.59 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 127.45 765.5 C 128.21 766.33 129.25 766.73 130.53 766.73 C 131.78 766.73 132.8 766.31 133.58 765.47 C 134.38 764.61 134.76 763.57 134.76 762.34 C 134.76 761.09 134.36 760.05 133.56 759.21 C 132.77 758.35 131.76 757.93 130.53 757.93 C 129.3 757.93 128.28 758.35 127.48 759.2 C 126.69 760.04 126.3 761.09 126.3 762.34 C 126.3 763.62 126.69 764.68 127.45 765.5 M 126.45 766.3 C 125.46 765.26 124.95 763.95 124.95 762.34 C 124.95 760.8 125.49 759.49 126.57 758.42 C 127.66 757.33 128.99 756.8 130.53 756.8 C 132.12 756.8 133.43 757.33 134.49 758.4 C 135.54 759.45 136.06 760.77 136.06 762.34 C 136.06 763.91 135.54 765.23 134.49 766.28 C 133.45 767.34 132.14 767.86 130.53 767.86 C 128.81 767.86 127.45 767.34 126.45 766.3 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 142.03 756.99 C 143.02 756.99 143.89 757.28 144.62 757.88 C 145.37 758.46 145.74 759.28 145.74 760.33 C 145.74 761.09 145.48 761.79 144.96 762.42 C 144.44 763.04 143.73 763.46 142.82 763.7 L 146.32 767.69 L 144.7 767.69 L 140.91 763.2 L 140.91 762.99 C 143.2 762.91 144.43 761.79 144.43 760.43 C 144.43 758.94 143.39 758.04 141.83 758.04 L 139.51 758.04 L 139.51 767.69 L 138.2 767.69 L 138.2 756.99 Z M 142.03 756.99 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 149.99 765.5 C 150.75 766.33 151.79 766.73 153.07 766.73 C 154.32 766.73 155.34 766.31 156.12 765.47 C 156.91 764.61 157.3 763.57 157.3 762.34 C 157.3 761.09 156.89 760.05 156.1 759.21 C 155.3 758.35 154.3 757.93 153.07 757.93 C 151.84 757.93 150.81 758.35 150.02 759.2 C 149.23 760.04 148.84 761.09 148.84 762.34 C 148.84 763.62 149.23 764.68 149.99 765.5 M 148.98 766.3 C 147.99 765.26 147.49 763.95 147.49 762.34 C 147.49 760.8 148.02 759.49 149.11 758.42 C 150.2 757.33 151.53 756.8 153.07 756.8 C 154.66 756.8 155.97 757.33 157.02 758.4 C 158.08 759.45 158.6 760.77 158.6 762.34 C 158.6 763.91 158.08 765.23 157.02 766.28 C 155.99 767.34 154.67 767.86 153.07 767.86 C 151.35 767.86 149.99 767.34 148.98 766.3 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 160.75 756.97 L 162.07 756.97 L 162.07 766.59 L 167.66 766.59 L 167.66 767.69 L 160.75 767.69 Z M 160.75 756.97 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 170.53 765.5 C 171.29 766.33 172.33 766.73 173.61 766.73 C 174.86 766.73 175.88 766.31 176.66 765.47 C 177.45 764.61 177.84 763.57 177.84 762.34 C 177.84 761.09 177.44 760.05 176.64 759.21 C 175.85 758.35 174.84 757.93 173.61 757.93 C 172.38 757.93 171.36 758.35 170.56 759.2 C 169.77 760.04 169.38 761.09 169.38 762.34 C 169.38 763.62 169.77 764.68 170.53 765.5 M 169.52 766.3 C 168.54 765.26 168.03 763.95 168.03 762.34 C 168.03 760.8 168.57 759.49 169.65 758.42 C 170.74 757.33 172.07 756.8 173.61 756.8 C 175.2 756.8 176.51 757.33 177.57 758.4 C 178.62 759.45 179.14 760.77 179.14 762.34 C 179.14 763.91 178.62 765.23 177.57 766.28 C 176.53 767.34 175.21 767.86 173.61 767.86 C 171.89 767.86 170.53 767.34 169.52 766.3 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 182.45 758.38 C 183.52 757.3 184.86 756.76 186.48 756.76 C 187.7 756.76 188.66 756.96 189.37 757.35 L 189.37 758.58 C 188.51 758.12 187.57 757.9 186.55 757.9 C 185.3 757.9 184.26 758.3 183.43 759.13 C 182.61 759.94 182.19 761.03 182.19 762.41 C 182.19 763.69 182.56 764.74 183.29 765.55 C 184.02 766.34 185.07 766.75 186.43 766.75 C 187.2 766.75 187.93 766.61 188.59 766.33 L 188.59 762.36 L 189.81 762.36 L 189.81 767.19 C 188.9 767.62 187.7 767.84 186.22 767.84 C 184.52 767.84 183.21 767.32 182.25 766.3 C 181.31 765.28 180.84 763.98 180.84 762.41 C 180.84 760.8 181.38 759.45 182.45 758.38 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 193.59 767.69 L 192.29 767.69 L 192.29 756.97 L 193.59 756.97 Z M 193.59 767.69 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 204.58 767.11 C 203.75 767.61 202.71 767.85 201.43 767.85 C 199.7 767.85 198.35 767.35 197.38 766.33 C 196.41 765.31 195.92 764 195.92 762.39 C 195.92 760.79 196.46 759.45 197.51 758.38 C 198.56 757.31 199.89 756.78 201.5 756.78 C 202.65 756.78 203.54 756.94 204.17 757.27 L 204.17 758.46 C 203.41 758.09 202.57 757.9 201.64 757.9 C 200.39 757.9 199.36 758.3 198.52 759.11 C 197.69 759.93 197.27 761.01 197.27 762.39 C 197.27 763.7 197.64 764.76 198.4 765.55 C 199.16 766.34 200.21 766.73 201.56 766.73 C 202.58 766.73 203.59 766.46 204.58 765.91 Z M 204.58 767.11 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 210.03 759.42 L 207.93 764.32 L 212.18 764.32 L 210.09 759.42 Z M 213.59 767.69 L 212.57 765.28 L 207.53 765.28 L 206.52 767.69 L 205.24 767.69 L 209.98 756.88 L 210.22 756.88 L 214.92 767.69 Z M 213.59 767.69 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 216.43 756.97 L 217.74 756.97 L 217.74 766.59 L 223.34 766.59 L 223.34 767.69 L 216.43 767.69 Z M 216.43 756.97 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 87.48 782.96 C 88.25 783.79 89.29 784.2 90.57 784.2 C 91.81 784.2 92.84 783.77 93.61 782.93 C 94.41 782.07 94.8 781.04 94.8 779.8 C 94.8 778.55 94.39 777.52 93.6 776.67 C 92.8 775.81 91.8 775.39 90.57 775.39 C 89.33 775.39 88.31 775.81 87.52 776.66 C 86.72 777.5 86.33 778.55 86.33 779.8 C 86.33 781.08 86.72 782.14 87.48 782.96 M 86.48 783.76 C 85.49 782.72 84.98 781.41 84.98 779.8 C 84.98 778.26 85.52 776.95 86.61 775.88 C 87.7 774.79 89.02 774.26 90.57 774.26 C 92.15 774.26 93.46 774.79 94.52 775.86 C 95.57 776.91 96.09 778.23 96.09 779.8 C 96.09 781.38 95.57 782.69 94.52 783.74 C 93.48 784.8 92.17 785.31 90.57 785.31 C 88.84 785.31 87.48 784.8 86.48 783.76 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 102.06 774.45 C 103.05 774.45 103.93 774.74 104.65 775.34 C 105.4 775.93 105.77 776.74 105.77 777.79 C 105.77 778.55 105.52 779.25 105 779.88 C 104.48 780.5 103.76 780.92 102.86 781.16 L 106.36 785.15 L 104.73 785.15 L 100.94 780.66 L 100.94 780.45 C 103.23 780.37 104.46 779.25 104.46 777.89 C 104.46 776.4 103.42 775.5 101.87 775.5 L 99.55 775.5 L 99.55 785.15 L 98.23 785.15 L 98.23 774.45 Z M 102.06 774.45 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 109.13 775.84 C 110.2 774.76 111.54 774.22 113.16 774.22 C 114.38 774.22 115.34 774.42 116.05 774.81 L 116.05 776.04 C 115.19 775.59 114.25 775.36 113.23 775.36 C 111.98 775.36 110.95 775.77 110.12 776.59 C 109.29 777.4 108.87 778.49 108.87 779.87 C 108.87 781.15 109.24 782.2 109.97 783.01 C 110.7 783.81 111.75 784.21 113.12 784.21 C 113.88 784.21 114.61 784.07 115.27 783.79 L 115.27 779.82 L 116.49 779.82 L 116.49 784.65 C 115.58 785.09 114.38 785.3 112.91 785.3 C 111.2 785.3 109.89 784.78 108.93 783.76 C 107.99 782.73 107.52 781.44 107.52 779.87 C 107.52 778.26 108.06 776.91 109.13 775.84 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 122.54 776.88 L 120.45 781.78 L 124.7 781.78 L 122.6 776.88 Z M 126.11 785.15 L 125.08 782.73 L 120.04 782.73 L 119.04 785.15 L 117.75 785.15 L 122.49 774.34 L 122.73 774.34 L 127.43 785.15 Z M 126.11 785.15 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 130.06 785.15 L 128.78 785.15 L 128.78 774.3 L 129.07 774.3 L 136.51 782.46 L 136.58 782.46 L 136.58 774.43 L 137.86 774.43 L 137.86 785.23 L 137.57 785.23 L 130.11 777.05 L 130.06 777.05 Z M 130.06 785.15 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 141.91 785.15 L 140.61 785.15 L 140.61 774.43 L 141.91 774.43 Z M 141.91 785.15 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 151.43 774.43 L 151.43 774.61 L 145.72 784.07 L 151.43 784.07 L 151.43 785.15 L 143.7 785.15 L 143.7 784.99 L 149.45 775.52 L 144.34 775.52 L 144.34 774.43 Z M 151.43 774.43 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 156.81 776.88 L 154.72 781.78 L 158.97 781.78 L 156.88 776.88 Z M 160.38 785.15 L 159.36 782.73 L 154.32 782.73 L 153.31 785.15 L 152.03 785.15 L 156.77 774.34 L 157.01 774.34 L 161.71 785.15 Z M 160.38 785.15 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 169.17 775.52 L 165.76 775.52 L 165.76 785.15 L 164.45 785.15 L 164.45 775.52 L 161.01 775.52 L 161.01 774.42 L 169.17 774.42 Z M 169.17 775.52 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 172.15 785.15 L 170.85 785.15 L 170.85 774.43 L 172.15 774.43 Z M 172.15 785.15 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 176.97 782.96 C 177.73 783.79 178.77 784.2 180.05 784.2 C 181.3 784.2 182.32 783.77 183.09 782.93 C 183.89 782.07 184.28 781.04 184.28 779.8 C 184.28 778.55 183.88 777.52 183.08 776.67 C 182.29 775.81 181.28 775.39 180.05 775.39 C 178.82 775.39 177.79 775.81 177 776.66 C 176.2 777.5 175.82 778.55 175.82 779.8 C 175.82 781.08 176.2 782.14 176.97 782.96 M 175.96 783.76 C 174.97 782.72 174.47 781.41 174.47 779.8 C 174.47 778.26 175 776.95 176.09 775.88 C 177.18 774.79 178.51 774.26 180.05 774.26 C 181.64 774.26 182.95 774.79 184 775.86 C 185.06 776.91 185.58 778.23 185.58 779.8 C 185.58 781.38 185.06 782.69 184 783.74 C 182.96 784.8 181.65 785.31 180.05 785.31 C 178.33 785.31 176.97 784.8 175.96 783.76 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 189.01 785.15 L 187.73 785.15 L 187.73 774.3 L 188.02 774.3 L 195.46 782.46 L 195.53 782.46 L 195.53 774.43 L 196.81 774.43 L 196.81 785.23 L 196.52 785.23 L 189.06 777.05 L 189.01 777.05 Z M 189.01 785.15 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 109.23 669.36 L 96.76 666.25 L 99.16 662.04 C 99.21 661.95 99.2 661.84 99.12 661.77 C 99.05 661.7 98.94 661.68 98.86 661.73 L 94.65 664.14 L 91.53 651.66 C 91.5 651.56 91.41 651.49 91.31 651.49 C 91.21 651.49 91.12 651.56 91.09 651.66 L 87.98 664.14 L 83.77 661.73 C 83.68 661.68 83.57 661.7 83.5 661.77 C 83.43 661.84 83.41 661.95 83.46 662.04 L 85.86 666.25 L 73.39 669.36 C 73.29 669.39 73.22 669.48 73.22 669.58 C 73.22 669.68 73.29 669.77 73.39 669.8 L 85.86 672.92 L 83.46 677.12 C 83.41 677.21 83.43 677.32 83.5 677.4 C 83.57 677.47 83.68 677.48 83.77 677.43 L 87.98 675.03 L 91.09 687.5 C 91.12 687.6 91.21 687.67 91.31 687.67 C 91.41 687.67 91.5 687.6 91.53 687.5 L 94.65 675.03 L 98.86 677.43 C 98.94 677.48 99.05 677.47 99.12 677.4 C 99.2 677.32 99.21 677.21 99.16 677.12 L 96.76 672.92 L 109.23 669.8 C 109.33 669.77 109.4 669.68 109.4 669.58 C 109.4 669.48 109.33 669.39 109.23 669.36 "/> <path fill-rule="nonzero" fill="rgb(100%, 100%, 100%)" fill-opacity="1" d="M 109.59 669.36 L 97.18 666.06 L 99.32 661.89 C 99.37 661.8 99.36 661.68 99.28 661.61 C 99.21 661.54 99.09 661.52 99 661.57 L 94.83 663.71 L 91.54 651.3 C 91.51 651.2 91.42 651.13 91.31 651.13 C 91.21 651.13 91.11 651.2 91.09 651.3 L 87.79 663.71 L 83.62 661.57 C 83.53 661.52 83.41 661.54 83.34 661.61 C 83.27 661.68 83.25 661.8 83.3 661.89 L 85.44 666.06 L 73.04 669.36 C 72.93 669.38 72.86 669.48 72.86 669.58 C 72.86 669.69 72.93 669.78 73.04 669.8 L 85.44 673.1 L 83.3 677.28 C 83.25 677.37 83.27 677.48 83.34 677.55 C 83.41 677.62 83.53 677.64 83.62 677.59 L 87.79 675.45 L 91.09 687.86 C 91.11 687.96 91.21 688.03 91.31 688.03 C 91.42 688.03 91.51 687.96 91.54 687.86 L 94.83 675.45 L 99 677.59 C 99.09 677.64 99.21 677.62 99.28 677.55 C 99.36 677.48 99.37 677.37 99.32 677.28 L 97.18 673.1 L 109.59 669.8 C 109.69 669.78 109.76 669.69 109.76 669.58 C 109.76 669.48 109.69 669.38 109.59 669.36 "/> <path fill="none" stroke-width="0.38" stroke-linecap="round" stroke-linejoin="round" stroke="rgb(13.73%, 12.16%, 12.55%)" stroke-opacity="1" stroke-miterlimit="10" d="M 0 -0 C -0.23 -0 -0.43 0.16 -0.49 0.38 L -3.52 12.51 L -7.41 10.29 C -7.61 10.18 -7.86 10.21 -8.02 10.37 C -8.18 10.53 -8.22 10.78 -8.1 10.97 L -5.88 14.87 L -18.01 17.9 C -18.23 17.95 -18.39 18.16 -18.39 18.39 C -18.39 18.62 -18.23 18.82 -18 18.88 L -5.88 21.91 L -8.1 25.8 C -8.22 26 -8.18 26.25 -8.02 26.41 C -7.86 26.57 -7.61 26.6 -7.41 26.49 L -3.52 24.27 L -0.49 36.4 C -0.43 36.62 -0.23 36.78 0 36.78 C 0.23 36.78 0.44 36.62 0.49 36.4 L 3.52 24.27 L 7.42 26.49 C 7.6 26.6 7.86 26.57 8.02 26.41 C 8.18 26.25 8.21 26 8.1 25.8 L 5.88 21.91 L 18.01 18.88 C 18.23 18.82 18.39 18.62 18.39 18.39 C 18.39 18.16 18.23 17.95 18.01 17.9 L 5.88 14.87 L 8.1 10.97 C 8.21 10.77 8.18 10.53 8.02 10.37 C 7.86 10.21 7.61 10.18 7.42 10.29 L 3.52 12.51 L 0.49 0.38 C 0.44 0.16 0.23 -0 0 -0 Z M 0 -0 " transform="matrix(1, 0, 0, -1, 91.31, 687.95)"/> <g clip-path="url(#clip-1)"> <path fill="none" stroke-width="0.5" stroke-linecap="round" stroke-linejoin="round" stroke="rgb(13.73%, 12.16%, 12.55%)" stroke-opacity="1" stroke-miterlimit="4" d="M 0 -0 C -0.23 -0 -0.43 0.16 -0.49 0.38 L -3.52 12.51 L -7.41 10.29 C -7.61 10.18 -7.86 10.21 -8.02 10.37 C -8.18 10.53 -8.22 10.78 -8.1 10.97 L -5.88 14.87 L -18.01 17.9 C -18.23 17.95 -18.39 18.16 -18.39 18.39 C -18.39 18.62 -18.23 18.82 -18 18.88 L -5.88 21.91 L -8.1 25.8 C -8.22 26 -8.18 26.25 -8.02 26.41 C -7.86 26.57 -7.61 26.6 -7.41 26.49 L -3.52 24.27 L -0.49 36.4 C -0.43 36.62 -0.23 36.78 0 36.78 C 0.23 36.78 0.44 36.62 0.49 36.4 L 3.52 24.27 L 7.42 26.49 C 7.6 26.6 7.86 26.57 8.02 26.41 C 8.18 26.25 8.21 26 8.1 25.8 L 5.88 21.91 L 18.01 18.88 C 18.23 18.82 18.39 18.62 18.39 18.39 C 18.39 18.16 18.23 17.95 18.01 17.9 L 5.88 14.87 L 8.1 10.97 C 8.21 10.77 8.18 10.53 8.02 10.37 C 7.86 10.21 7.61 10.18 7.42 10.29 L 3.52 12.51 L 0.49 0.38 C 0.44 0.16 0.23 -0 0 -0 Z M 0 -0 " transform="matrix(1, 0, 0, -1, 91.31, 687.95)"/> </g> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 74.09 669.58 L 86.21 666.55 L 91.31 669.58 Z M 74.09 669.58 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 108.54 669.58 L 96.41 672.61 L 91.31 669.58 Z M 108.54 669.58 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 91.31 686.8 L 88.29 674.68 L 91.31 669.58 Z M 91.31 686.8 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 91.31 652.36 L 94.34 664.48 L 91.31 669.58 Z M 91.31 652.36 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 84.13 662.39 L 88.76 665.07 L 91.31 669.58 Z M 84.13 662.39 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 98.57 676.82 L 93.94 674.15 L 91.31 669.58 Z M 98.57 676.82 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 84.13 676.82 L 86.81 672.2 L 91.31 669.58 Z M 84.13 676.82 "/> <path fill-rule="nonzero" fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1" d="M 98.57 662.39 L 95.89 667.02 L 91.31 669.58 Z M 98.57 662.39 "/> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> <g fill="rgb(13.73%, 12.16%, 12.55%)" fill-opacity="1"> </g> </svg>
						</fo:instream-foreign-object>
					</fo:block>
				</fo:block-container>

				<fo:block-container absolute-position="absolute" left="2mm" top="33.5mm" width="150mm" height="70mm">
					<fo:block color="#231f20" font-family="PF Bague Sans Pro" font-size="25pt" line-height="30pt" font-weight="normal">
						<xsl:variable name="title">
							<xsl:call-template name="getVariableCopyOf"><xsl:with-param name="variable">title</xsl:with-param></xsl:call-template>
						</xsl:variable>
						<xsl:for-each select="xalan:nodeset($title)/item">
							<fo:block>
								<xsl:copy-of select="node()"/>
							</fo:block>
						</xsl:for-each>
					</fo:block>
				</fo:block-container>

				<fo:block-container absolute-position="absolute" left="2mm" top="123.3mm" width="120mm">
					<fo:block color="#231f20" font-family="PF Bague Sans Pro" font-size="10pt" font-weight="normal">
						<xsl:value-of select="substring(normalize-space(/mn:metanorma/mn:bibdata/mn:date[@type = 'published']/mn:on), 1, 4)"/><xsl:text> edition</xsl:text>
					</fo:block>
				</fo:block-container>

				<fo:block-container absolute-position="absolute" left="2mm" top="261.5mm" width="80mm">
					<fo:block color="#231f20" font-family="PF Bague Sans Pro" font-size="10pt" font-weight="normal">
						<xsl:call-template name="getVariable"><xsl:with-param name="variable">docidentifier</xsl:with-param></xsl:call-template>
					</fo:block>
				</fo:block-container>

					</xsl:otherwise>
				</xsl:choose>

				<!-- left carries the first-master's 28mm region margin: the
				     block lands at the same page position as on the cover. -->
				<xsl:variable name="copubs" select="//mn:metanorma/mn:bibdata/mn:contributor[mn:role/@type = 'publisher']/mn:organization[not(mn:abbreviation = 'WMO')]"/>
					<xsl:if test="string($copubs/mn:name)">
				<fo:block-container absolute-position="absolute" left="120mm" top="240mm" width="52mm">
						<fo:block font-size="0pt" role="SKIP">
							<xsl:for-each select="$copubs[mn:logo/mn:image/*[local-name() = 'svg']]">
								<fo:instream-foreign-object content-width="40mm" fox:alt-text="Co-publisher logo" fox:placement="Block">
									<xsl:copy-of select="(mn:logo[not(@type)]/mn:image/*[local-name() = 'svg'] | mn:logo[@type = 'full']/mn:image/*[local-name() = 'svg'])[1]"/>
								</fo:instream-foreign-object>
							</xsl:for-each>
						</fo:block>
						<fo:block color="#231f20" font-family="PF Bague Sans Pro" font-size="6.5pt" line-height="1.4" margin-top="1.5mm">
							<fo:block>In conjunction with the</fo:block>
							<xsl:for-each select="$copubs">
								<fo:block><xsl:value-of select="mn:name"/></fo:block>
							</xsl:for-each>
						</fo:block>
				</fo:block-container>
					</xsl:if>
			</fo:flow>
		</fo:page-sequence>

		<!-- Copyright page: the boilerplate copyright-statement on its own
		     page after the title page, lower half, margin-aligned (the
		     references: WMO-1332 p4 - block at x 28mm, y 173-278mm). The
		     absolute origin on the first master is the content box, so
		     left=0mm lands at the 28mm page margin. -->
		<fo:page-sequence master-reference="first" force-page-count="no-force">
			<fo:static-content flow-name="header" role="SKIP"><fo:block font-size="0pt" role="SKIP"><fo:wrapper role="artifact">&#160;</fo:wrapper></fo:block></fo:static-content>
			<fo:static-content flow-name="footer" role="SKIP"><fo:block font-size="0pt" role="SKIP"><fo:wrapper role="artifact">&#160;</fo:wrapper></fo:block></fo:static-content>
			<fo:flow flow-name="xsl-region-body">
				<fo:block-container absolute-position="absolute" left="0mm" top="149mm" width="155mm">
					<fo:block color="#231f20" font-size="9.5pt" line-height="1.35">
						<xsl:apply-templates select="/mn:metanorma/mn:boilerplate/mn:copyright-statement"/>
					</fo:block>
				</fo:block-container>
			</fo:flow>
		</fo:page-sequence>
	</xsl:template> <!-- END inner-cover-page -->


<xsl:template name="refine_list-item-style">
		<xsl:if test="ancestor::mn:table">
			<xsl:attribute name="margin-bottom">0pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="ancestor::mn:clause[mn:fmt-title[normalize-space(.) = 'The Council']][$iala_is_recommendation]">
			<xsl:attribute name="margin-bottom">5pt</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<xsl:attribute-set name="page-sequence-preface"><?extend?>
		<xsl:attribute name="format">1</xsl:attribute>
		<xsl:attribute name="force-page-count">no-force</xsl:attribute>
	</xsl:attribute-set>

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
			<fo:block font-size="11pt" line-height="1.6" margin-top="8mm" margin-bottom="4mm">
				<xsl:apply-templates select="//mn:annex" mode="iala_annex_contents"/>
			</fo:block>
		</fo:block>
	</xsl:template>
	<xsl:template match="mn:clause[@type = 'annex-contents']/mn:fmt-title" priority="3">
		<!-- the printed annex contents title is 20pt, one step below the
			section-title style -->
		<fo:block xsl:use-attribute-sets="toc-title-style" margin-top="13mm" margin-bottom="8mm">
			<xsl:call-template name="refine_toc-title-style"/>
			<fo:block role="SKIP">
				<xsl:apply-templates />
			</fo:block>
		</fo:block>
	</xsl:template>
	<xsl:template match="mn:annex" mode="iala_annex_contents">
		<xsl:apply-templates select="mn:clause" mode="iala_annex_contents"/>
	</xsl:template>
	<!-- Annex clause entry: the caption label as rewritten for print
			("1." / "2.1.") plus the clause title; depth-2 titles upper case,
			sub-clause titles as typed. -->
	<xsl:template match="mn:annex/mn:clause | mn:annex/mn:clause/mn:clause" mode="iala_annex_contents">
		<fo:block text-align-last="justify" margin-bottom="1.5mm">
			<xsl:choose>
				<xsl:when test="mn:fmt-title[@depth = '3']">
					<!-- sub-clause entries: 11pt regular, titles as typed -->
					<fo:inline font-size="11pt" color="black">
						<xsl:copy-of select="mn:fmt-title/mn:span[@class = 'fmt-caption-label']/node()"/>
						<xsl:text>&#160;</xsl:text>
						<xsl:copy-of select="mn:fmt-title/node()[not(self::mn:span[@class = 'fmt-caption-label'] or self::mn:span[@class = 'fmt-caption-delim'])]"/>
					</fo:inline>
				</xsl:when>
				<xsl:otherwise>
					<!-- top-level annex clause entries: 12pt bold, titles upper case -->
					<fo:inline font-size="12pt" font-weight="bold" color="black">
						<xsl:copy-of select="mn:fmt-title/mn:span[@class = 'fmt-caption-label']/node()"/>
						<xsl:text>&#160;&#160;</xsl:text>
						<fo:inline text-transform="uppercase">
							<xsl:copy-of select="mn:fmt-title/node()[not(self::mn:span[@class = 'fmt-caption-label'] or self::mn:span[@class = 'fmt-caption-delim'])]"/>
						</fo:inline>
					</fo:inline>
				</xsl:otherwise>
			</xsl:choose>
			<fo:leader leader-pattern="dots" font-size="11pt" color="black"/>
			<fo:page-number-citation ref-id="{@id}"/>
		</fo:block>
		<xsl:apply-templates select="mn:clause" mode="iala_annex_contents"/>
	</xsl:template>
	<!-- deeper annex nesting prints no contents entries -->
	<xsl:template match="mn:annex/mn:clause/mn:clause/mn:clause" mode="iala_annex_contents"/>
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
						<fo:table-cell border-left="none" border-right="none" padding-left="2mm" padding-top="1.5mm" padding-bottom="1.5mm" display-align="center">
							<fo:block font-size="10pt" font-style="italic" color="black"><xsl:value-of select="normalize-space(.)"/></fo:block>
						</fo:table-cell>
					</xsl:for-each>
				</fo:table-row>
			</fo:table-header>
			<fo:table-body>
				<fo:table-row min-height="12mm">
					<xsl:for-each select="mn:table/mn:tbody/mn:tr[1]/*">
						<fo:table-cell border-left="none" border-right="none" padding-left="2mm" padding-top="1.5mm" display-align="center">
							<fo:block font-size="10pt"><xsl:value-of select="normalize-space(.)"/></fo:block>
						</fo:table-cell>
					</xsl:for-each>
				</fo:table-row>
				<fo:table-row min-height="12mm">
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
				</fo:table-row>
				<fo:table-row min-height="12mm">
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
				</fo:table-row>
				<fo:table-row min-height="12mm">
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
				</fo:table-row>
				<fo:table-row min-height="12mm">
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
				</fo:table-row>
				<fo:table-row min-height="12mm">
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
					<fo:table-cell border-left="none" border-right="none" padding-left="2mm" display-align="center"><fo:block font-size="10pt">&#xa0;</fo:block></fo:table-cell>
				</fo:table-row>
			</fo:table-body>
		</fo:table>
	</xsl:template>
	<xsl:template match="mn:clause[@type = 'revision']/mn:fmt-title" priority="3">
		<fo:block xsl:use-attribute-sets="toc-title-style" margin-top="13mm" margin-bottom="4.5mm">
			<xsl:call-template name="refine_toc-title-style"/>
			<fo:block role="SKIP">
				<xsl:apply-templates />
			</fo:block>
		</fo:block>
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
	<xsl:template match="mn:clause[@type = 'recitals']/mn:fmt-title" mode="iala_recitals_title">
		<xsl:value-of select="."/>
	</xsl:template>

	<xsl:attribute-set name="toc-title-style"><?extend?>
		<!-- WMO contents heading: blue capitals at regular heading
			 weight (WMO-No. 1364), no rule beneath. -->
		<xsl:attribute name="font-size">14pt</xsl:attribute>
		<xsl:attribute name="font-weight">normal</xsl:attribute>
		<xsl:attribute name="color"><xsl:value-of select="$color_heading_blue"/></xsl:attribute>
		<xsl:attribute name="margin-bottom">8mm</xsl:attribute>
		<xsl:attribute name="text-transform">uppercase</xsl:attribute>
	</xsl:attribute-set>

	<xsl:attribute-set name="toc-style"><?extend?>
		<xsl:attribute name="color">black</xsl:attribute>
		<xsl:attribute name="margin-top">6mm</xsl:attribute>
	</xsl:attribute-set>

	<xsl:template name="refine_toc-item-block-style">
		<!-- WMO contents entries print black in the authored case with
			 dot leaders (WMO-No. 1364); no bold, no capitalisation. -->
		<xsl:attribute name="line-height">1.4</xsl:attribute>
		<xsl:attribute name="margin-right">8mm</xsl:attribute>
		<xsl:attribute name="provisional-distance-between-starts">
			<xsl:choose>
				<xsl:when test="@root = 'preface'">0mm</xsl:when>
				<xsl:when test="@root = 'annex'">0mm</xsl:when>
				<xsl:when test="@level = 1">7mm</xsl:when>
				<xsl:when test="@level = 2">12mm</xsl:when>
				<xsl:when test="@level = 3">13mm</xsl:when>
				<xsl:otherwise>15mm</xsl:otherwise>
			</xsl:choose>
		</xsl:attribute>
		
		<xsl:if test="@level &gt;= 3">
			<xsl:attribute name="font-size">9pt</xsl:attribute>
		</xsl:if>
		
		<xsl:if test="@level &lt;= 2">
			<xsl:attribute name="margin-top">2pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="@level &gt;= 3">
			<xsl:attribute name="margin-top">2pt</xsl:attribute>
		</xsl:if>
		
		<xsl:if test="@level &gt;= 3">
			<xsl:attribute name="margin-left">7mm</xsl:attribute>
		</xsl:if>
	</xsl:template>
	
	
	<xsl:template name="refine_toc-item-style"><?extend?>
		<xsl:attribute name="margin-left">0mm</xsl:attribute>
		<xsl:attribute name="text-indent">0mm</xsl:attribute>
	</xsl:template>

	<xsl:template name="refine_toc-listof-title-style"><?extend?>
		<!-- WMO: the list headings match the section-heading voice. -->
		<xsl:attribute name="font-size">14pt</xsl:attribute>
		<xsl:attribute name="font-weight">normal</xsl:attribute>
		<xsl:attribute name="margin-top">9mm</xsl:attribute>
		<xsl:attribute name="margin-bottom">6mm</xsl:attribute>
		<xsl:attribute name="color"><xsl:value-of select="$color_heading_blue"/></xsl:attribute>
	</xsl:template>

	<xsl:template name="refine_toc-listof-item-style"><?extend?>
		<xsl:attribute name="margin-left">0mm</xsl:attribute>
		<xsl:attribute name="text-indent">0mm</xsl:attribute>
		<xsl:attribute name="line-height">1.4</xsl:attribute>
		<xsl:attribute name="margin-right">8mm</xsl:attribute>
		<xsl:attribute name="font-style">italic</xsl:attribute>
	</xsl:template>
	
	
	<xsl:template match="mn:preface//mn:clause[@type = 'toc']" name="toc" priority="4">
		<xsl:variable name="num" select="number(java:org.metanorma.fop.global.Variables.getVariable('num'))"/>
		<!-- Table of Contents -->
		<fo:block xsl:use-attribute-sets="toc-container-style">
			<xsl:call-template name="refine_toc-container-style"/>
			<xsl:call-template name="addTagElementT"/>
			
			<xsl:copy-of select="@id"/>
		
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
			
								<fo:block role="SKIP" xsl:use-attribute-sets="toc-style">
								
									<fo:block role="TOC">
										<xsl:apply-templates select="$contents/mnx:doc[@num = $num]/mnx:contents/mnx:item[@display = 'true']">
											<xsl:with-param name="num" select="$num"/>
										</xsl:apply-templates>
									</fo:block>
									
									<xsl:call-template name="insertListsOf">
										<xsl:with-param name="num" select="$num"/>
									</xsl:call-template>
								</fo:block>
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
			<fo:block role="SKIP">
				<xsl:apply-templates />
			</fo:block>
		</fo:block>
	</xsl:template>

	<xsl:template name="refine_title-style"><?extend?>
		<!-- WMO headings (WMO-No. 1364 body pages): level 1 prints in the
			 WMO blue in capitals at regular weight; deeper levels are
			 black bold in the authored case. -->
		<xsl:if test="$level = 1">
			<xsl:attribute name="text-transform">uppercase</xsl:attribute>
			<xsl:attribute name="color"><xsl:value-of select="$color_heading_blue"/></xsl:attribute>
			<xsl:attribute name="font-weight">normal</xsl:attribute>
			<xsl:attribute name="font-size">14pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$level = 2">
			<xsl:attribute name="color">black</xsl:attribute>
			<xsl:attribute name="font-weight">normal</xsl:attribute>
			<xsl:attribute name="font-size">12pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$level &gt;= 3">
			<xsl:attribute name="color">black</xsl:attribute>
			<xsl:attribute name="font-size">10pt</xsl:attribute>
		</xsl:if>
	</xsl:template>

	<!-- WMO running header (named-template shadows of the base, which
	     prints 8pt): 8pt with the title in capitals, per the compliant
	     Stone Sans interior (WMO-No. 1332 — 8pt header, 10pt page
	     number). The 1364 9pt header rode its Verdana interior. -->
	<xsl:template name="insertHeader">
		<xsl:param name="orientation"/>
		<xsl:variable name="title_header">
			<xsl:call-template name="getVariableCopyOf"><xsl:with-param name="variable">title_header</xsl:with-param></xsl:call-template>
		</xsl:variable>
		<fo:static-content flow-name="header-odd" role="artifact">
			<fo:block-container height="100%" font-size="8pt">
				<fo:block padding-top="12.5mm">
					<fo:table table-layout="fixed" width="100%">
						<fo:table-column column-width="proportional-column-width(1)"/>
						<fo:table-column column-width="proportional-column-width(10)"/>
						<fo:table-column column-width="proportional-column-width(1)"/>
						<fo:table-body>
							<fo:table-row>
								<fo:table-cell><fo:block> </fo:block></fo:table-cell>
								<fo:table-cell text-align="center"><fo:block text-transform="uppercase"><xsl:copy-of select="$title_header"/></fo:block></fo:table-cell>
								<fo:table-cell text-align="right"><fo:block font-size="10pt"><fo:page-number/></fo:block></fo:table-cell>
							</fo:table-row>
						</fo:table-body>
					</fo:table>
				</fo:block>
			</fo:block-container>
		</fo:static-content>
		<fo:static-content flow-name="header-even" role="artifact">
			<fo:block-container height="100%" font-size="8pt">
				<fo:block padding-top="12.5mm">
					<fo:table table-layout="fixed" width="100%">
						<fo:table-column column-width="proportional-column-width(1)"/>
						<fo:table-column column-width="proportional-column-width(10)"/>
						<fo:table-column column-width="proportional-column-width(1)"/>
						<fo:table-body>
							<fo:table-row>
								<fo:table-cell><fo:block font-size="10pt"><fo:page-number/></fo:block></fo:table-cell>
								<fo:table-cell text-align="center"><fo:block text-transform="uppercase"><xsl:copy-of select="$title_header"/></fo:block></fo:table-cell>
								<fo:table-cell><fo:block> </fo:block></fo:table-cell>
							</fo:table-row>
						</fo:table-body>
					</fo:table>
				</fo:block>
			</fo:block-container>
		</fo:static-content>
		<xsl:call-template name="insertHeaderBlank">
			<xsl:with-param name="orientation" select="$orientation"/>
		</xsl:call-template>
	</xsl:template>

	<xsl:template name="insertHeaderBlank">
		<xsl:param name="orientation"/>
		<xsl:variable name="title_header">
			<xsl:call-template name="getVariableCopyOf"><xsl:with-param name="variable">title_header</xsl:with-param></xsl:call-template>
		</xsl:variable>
		<fo:static-content flow-name="header-blank" role="artifact">
			<fo:block-container height="100%" font-size="8pt">
				<fo:block padding-top="12.5mm">
					<fo:table table-layout="fixed" width="100%">
						<fo:table-column column-width="proportional-column-width(1)"/>
						<fo:table-column column-width="proportional-column-width(10)"/>
						<fo:table-column column-width="proportional-column-width(1)"/>
						<fo:table-body>
							<fo:table-row>
								<fo:table-cell><fo:block font-size="10pt"><fo:page-number/></fo:block></fo:table-cell>
								<fo:table-cell text-align="center"><fo:block text-transform="uppercase"><xsl:copy-of select="$title_header"/></fo:block></fo:table-cell>
								<fo:table-cell><fo:block> </fo:block></fo:table-cell>
							</fo:table-row>
						</fo:table-body>
					</fo:table>
				</fo:block>
			</fo:block-container>
			<fo:block-container position="absolute" left="40.5mm" top="130mm" height="4mm" width="79mm" border="0.75pt solid black" text-align="center" display-align="center" line-height="100%">
				<xsl:if test="$orientation = '-landscape'">
					<xsl:attribute name="left">84mm</xsl:attribute>
					<xsl:attribute name="top">87mm</xsl:attribute>
				</xsl:if>
				<fo:block>Page intentionally left blank</fo:block>
			</fo:block-container>
		</fo:static-content>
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

	<!-- WMO chapter voice: top-level section headings print in capitals
	     (visual identity B6 example; WMO-No. 1332/1364 chapters), the
	     TOC entry carrying the same casing. The number label is digits
	     and is unaffected. -->
	<xsl:template match="mn:fmt-title[@depth = '1']//text()[not(ancestor::mn:span[@class = 'fmt-caption-label'])]" mode="update_xml_step1" priority="2">
		<xsl:value-of select="translate(., 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
	</xsl:template>

	<!-- the TOC and the PDF bookmarks carry the chapter voice too -->
	<!-- WMO chapter voice in the TOC and the PDF bookmarks: the
	     entries whose section number carries a single dot are the
	     chapters, and print in capitals. -->
	<xsl:template match="mnx:title[string-length(translate(../@section, '.', '')) = string-length(../@section) - 1]">
		<xsl:apply-templates select="node()" mode="wmo_upcase"/>
	</xsl:template>
	<!-- the bookmark assembly applies mnx:title's children directly
	     (the mnx:title element itself is never traversed), and carries
	     the section number without the trailing dot -->
	<xsl:template match="mnx:title/text()[string-length(translate(parent::mnx:title/parent::mnx:item/@section, '.', '')) = string-length(parent::mnx:title/parent::mnx:item/@section)]" mode="bookmarks">
		<xsl:value-of select="translate(., 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
	</xsl:template>
	<xsl:template match="text()" mode="wmo_upcase">
		<xsl:value-of select="translate(., 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
	</xsl:template>
	<xsl:template match="* | @* | comment() | processing-instruction()" mode="wmo_upcase">
		<xsl:copy><xsl:apply-templates select="@* | node()" mode="wmo_upcase"/></xsl:copy>
	</xsl:template>

	<xsl:template match="mn:fmt-title[@depth = '3']/text()[1][following-sibling::*[1][self::mn:tab]][translate(substring(., 1, 1), '0123456789.', '') = '']">
		<!-- the WMO interior scale sets every heading voice at 10pt;
		     the IHO-parity 11pt number mismatched its 10pt title -->
		<fo:inline font-size="10pt"><xsl:value-of select="."/></fo:inline>
	</xsl:template>

	<!-- ============================================================ -->
	<!-- Published-PDF parity for clause numbering:                   -->
	<!--   standards print clause numbers with a trailing dot         -->
	<!--   ("1. INTRODUCTION") in headings and contents;              -->
	<!--   recommendations number only annex clauses (the Council      -->
	<!--   recital page heading prints unnumbered).                   -->
	<!-- ============================================================ -->
	<xsl:template match="mn:fmt-title[@depth = '1']/mn:span[@class = 'fmt-caption-label']" mode="update_xml_step1" priority="3">		<xsl:choose>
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

	<!-- Published recommendations number their annex clauses without the
			annex letter and with a trailing dot ("1.", "2.", "2.1."): the
			"A." prefix computed by Metanorma is dropped here. -->
	<xsl:template match="mn:fmt-title[@depth = '2' or @depth = '3']/mn:span[@class = 'fmt-caption-label'][$iala_is_recommendation][ancestor::mn:annex]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:copy-of select="node()[position() &gt; 2]"/>
			<xsl:text>.</xsl:text>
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

	<xsl:template match="mn:sections/mn:clause[mn:fmt-title[normalize-space(.) = 'The Council']][$iala_is_recommendation]" priority="3">
		<fo:block role="Sect">
			<fo:block font-size="24pt" font-weight="bold" color="{$color_toc_title}" text-transform="uppercase" margin-bottom="20pt" role="H1">
				<xsl:copy-of select="mn:fmt-title/node()[not(self::mn:span[@class = 'fmt-caption-label'] or self::mn:span[@class = 'fmt-caption-delim'])]"/>
			</fo:block>
			<fo:block font-size="12pt" margin-left="{$iala_council_indent}" margin-right="10mm">
				<xsl:apply-templates select="*[not(self::mn:fmt-title)]"/>
			</fo:block>
		</fo:block>
	</xsl:template>

	<!-- Council recital paragraphs and list items run at 12pt with the
			published line pitch (the base p style is tighter) -->
	<xsl:template match="mn:p[ancestor::mn:clause[mn:fmt-title[normalize-space(.) = 'The Council']][$iala_is_recommendation]]" priority="4">
		<fo:block line-height="1.275" text-align="justify" margin-bottom="5.5pt" role="P">
			<xsl:apply-templates/>
		</fo:block>
	</xsl:template>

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
		<!-- WMO figure captions: bold black, centred (WMO-No. 1364). -->
		<xsl:attribute name="font-weight">bold</xsl:attribute>
		<xsl:attribute name="font-style">normal</xsl:attribute>
		<xsl:attribute name="color">black</xsl:attribute>
		<xsl:attribute name="text-align">center</xsl:attribute>
	</xsl:attribute-set>

	<!-- WMO links: plain hyperlink blue as published (1364 URLs). -->
	<xsl:attribute-set name="link-style"><?extend?>
		<xsl:attribute name="color">rgb(0, 0, 255)</xsl:attribute>
		<xsl:attribute name="text-decoration">underline</xsl:attribute>
	</xsl:attribute-set>

	<!-- WMO monospace: Source Code Pro leads (the taste monospace
	     face); the base sets lead Courier New and ignores the
	     monospace-font attribute. -->
	<xsl:attribute-set name="pre-style"><?extend?>
		<xsl:attribute name="font-family">Source Code Pro, Courier New, <xsl:value-of select="$font_noto_sans_mono"/></xsl:attribute>
	</xsl:attribute-set>

	<xsl:attribute-set name="tt-style"><?extend?>
		<xsl:attribute name="font-family">Source Code Pro, Courier New, <xsl:value-of select="$font_noto_sans_mono"/></xsl:attribute>
	</xsl:attribute-set>

	<!-- Sourcecode blocks carry their own set: the base styles them
	     "Fira Code, NotoSansMono", neither provisioned for WMO, and the
	     code fell back to the proportional Noto Sans. -->
	<xsl:attribute-set name="sourcecode-style"><?extend?>
		<xsl:attribute name="font-family">Source Code Pro, Courier New, <xsl:value-of select="$font_noto_sans_mono"/></xsl:attribute>
	</xsl:attribute-set>

	<!-- WMO admonitions: the box line and the label take the corporate
	     blue; the body text stays black on white (no tint fill). -->
	<xsl:attribute-set name="admonition-style"><?extend?>
		<xsl:attribute name="border">0.5pt solid {$color_heading_blue}</xsl:attribute>
		<xsl:attribute name="color">black</xsl:attribute>
		<xsl:attribute name="margin-left">16mm</xsl:attribute>
		<xsl:attribute name="margin-right">16mm</xsl:attribute>
		<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
	</xsl:attribute-set>

	<xsl:attribute-set name="admonition-name-style"><?extend?>
		<xsl:attribute name="color"><xsl:value-of select="$color_heading_blue"/></xsl:attribute>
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
			<xsl:when test="../mn:clause[@type = 'revision'] or /mn:metanorma/mn:sections/mn:clause[@type = 'revision'][$iala_guide_family]">
				<!-- The printed DOCUMENT REVISION page carries the real
						revision rows; the source may encode them as a
						preface sibling of the Contents or as the first
						body clause (metanorma has no preface route for
						it) — either way it renders in this slot, ahead
						of the Contents. -->
				<xsl:apply-templates select="(../mn:clause[@type = 'revision'] | /mn:metanorma/mn:sections/mn:clause[@type = 'revision'][$iala_guide_family])[1]" mode="update_xml_step1">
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
			<xsl:when test="not($iala_is_rescirc) and not($iala_is_recommendation) and not($iala_is_standard)">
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
	<xsl:template match="mn:preface/mn:clause[@type = 'revision'] | mn:sections/mn:clause[@type = 'revision'][$iala_guide_family]" mode="update_xml_step1" priority="4">
		<xsl:param name="process">false</xsl:param>
		<!-- without the process flag (the body flow pass) the clause is
				swallowed: it renders in the Contents slot instead -->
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
			<xsl:otherwise>
				<xsl:copy>
					<xsl:copy-of select="@*"/>
					<xsl:call-template name="addNamedDestinationAttribute"/>
					<xsl:apply-templates mode="update_xml_step1"/>
				</xsl:copy>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- rescirc annexes set the leading the published resolutions print:
	     the declaration spreads over the page like the reference PDF.
	     The base paragraph refinement is preserved for every other
	     paragraph (justification, keeps, spacing rules). -->
	<xsl:template name="refine_p-style">
		<xsl:param name="element-name"/>
		<xsl:param name="margin"/>
		<xsl:if test="$iala_is_rescirc and ancestor::mn:annex">
			<xsl:attribute name="line-height">150%</xsl:attribute>
			<xsl:attribute name="space-after">10pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$iala_guide_family and not(ancestor::mn:table) and not(ancestor::mn:figure)">
			<!-- the published guide family sets body text on the 1.4 leading
					with a 10pt paragraph step; the landscape competence
					tables keep their tuned compact leading -->
			<xsl:attribute name="line-height">140%</xsl:attribute>
			<xsl:attribute name="space-after">10pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="($iala_is_report or $iala_is_manual) and not(ancestor::mn:table) and not(ancestor::mn:boilerplate)">
			<!-- the published manual and report print Word single spacing
					for Calibri 11 (13.4pt pitch); the FOP default packs 6%
					tighter and the body drifts ahead of the published
					pagination -->
			<xsl:attribute name="line-height">122%</xsl:attribute>
		</xsl:if>
		<xsl:if test="not(ancestor::mn:table) and not(ancestor::mn:boilerplate) and not(ancestor::mn:feedback-statement) and not(ancestor::mn:note) and not(ancestor::mn:termnote) and not(ancestor::mn:admonition) and not(ancestor::mn:li)">
			<!-- WMO body: Stone Sans Medium at the pitch measured in the
				 WMO-No. 1364/574 element analysis (taste#273): 121%
				 (12.1pt on 10pt) with a full paragraph step -->
			<xsl:attribute name="line-height">121%</xsl:attribute>
			<xsl:attribute name="space-after">10pt</xsl:attribute>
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

		<xsl:copy-of select="@id"/>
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
			<xsl:if test="not(mn:colgroup) and count(mn:tbody/mn:tr/*) = 3">
				<mn:colgroup>
					<mn:col width="18%"/>
					<mn:col width="58%"/>
					<mn:col width="24%"/>
				</mn:colgroup>
			</xsl:if>
			<xsl:apply-templates select="node()" mode="document_revision"/>
		</xsl:copy>
	</xsl:template>
	
	<xsl:template match="mn:tbody[count(mn:tr) &lt; 7]" mode="document_revision">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates select="node()" mode="document_revision"/>
			<xsl:variable name="tr_count" select="count(mn:tr)"/>
			<xsl:variable name="td_count" select="count(mn:tr[last()]/*)"/>
			<xsl:call-template name="addDocumentRevisionTableRow">
				<xsl:with-param name="tr_count" select="7 - $tr_count"/>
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
	<xsl:template match="mn:introduction/mn:fmt-title[not(mn:span[@class = 'fmt-caption-label'])][$iala_guide_family]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<mn:span class="fmt-caption-label"><mn:semx element="autonum">1</mn:semx></mn:span>
			<mn:span class="fmt-caption-delim"><mn:tab/></mn:span>
			<xsl:apply-templates select="node()" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>

	<!-- Normative references: move to the end of the document, retitle
			"References", number after the last body clause. The published
			"Further reading" section comes through the converter marked
			normative like its References sibling, so it is told apart by
			title, not by the normative flag. -->
	<xsl:template match="mn:sections/mn:references[@normative = 'true'][mn:title != 'Further reading'][$iala_guide_family]" mode="update_xml_step1" priority="3">
		<xsl:variable name="num" select="count(../*[not(self::mn:references or self::mn:clause[@type = 'revision' or mn:title = 'Appended publications'])]) + 2 - (count(../mn:introduction | ../mn:clause[mn:title = 'Introduction']) &gt; 0)"/>
		<!-- wrap as a clause so the heading renders through the normal
				clause path exactly once -->
		<mn:clause id="{@id}">
			<xsl:attribute name="displayorder">998</xsl:attribute>
			<mn:title>References</mn:title>
			<mn:fmt-title depth="1">
				<mn:span class="fmt-caption-label"><mn:semx element="autonum"><xsl:value-of select="$num"/></mn:semx></mn:span>
				<mn:span class="fmt-caption-delim"><mn:tab/></mn:span>
				<mn:semx element="title">References</mn:semx>
			</mn:fmt-title>
			<mn:fmt-xref-label><mn:span class="fmt-element-name">Clause</mn:span><xsl:text> </xsl:text><mn:semx element="autonum"><xsl:value-of select="$num"/></mn:semx></mn:fmt-xref-label>
			<!-- the published references print the heading straight into the
					citations; the standard normative-preamble paragraph is
					not carried over -->
			<xsl:apply-templates select="node()[not(self::mn:title or self::mn:fmt-title or self::mn:fmt-xref-label or self::mn:p)]" mode="update_xml_step1"/>
		</mn:clause>
	</xsl:template>

	<!-- Further reading: follows References, numbered after it -->
	<xsl:template match="mn:sections/mn:references[mn:title = 'Further reading' or not(@normative = 'true')][$iala_guide_family]" mode="update_xml_step1" priority="3">
		<xsl:variable name="num" select="count(../*[not(self::mn:references or self::mn:clause[@type = 'revision'])]) + 3 - (count(../mn:introduction | ../mn:clause[mn:title = 'Introduction']) &gt; 0)"/>
		<mn:clause id="{@id}">
			<xsl:attribute name="displayorder">999</xsl:attribute>
			<mn:title>Further reading</mn:title>
			<mn:fmt-title depth="1">
				<mn:span class="fmt-caption-label"><mn:semx element="autonum"><xsl:value-of select="$num"/></mn:semx></mn:span>
				<mn:span class="fmt-caption-delim"><mn:tab/></mn:span>
				<mn:semx element="title">Further reading</mn:semx>
			</mn:fmt-title>
			<mn:fmt-xref-label><mn:span class="fmt-element-name">Clause</mn:span><xsl:text> </xsl:text><mn:semx element="autonum"><xsl:value-of select="$num"/></mn:semx></mn:fmt-xref-label>
			<xsl:apply-templates select="node()[not(self::mn:title or self::mn:fmt-title or self::mn:fmt-xref-label or self::mn:p)]" mode="update_xml_step1"/>
		</mn:clause>
	</xsl:template>

	<!-- ============================================================ -->
	<!-- GUIDE FAMILY round 2: published flow and numbering           -->
	<!-- ============================================================ -->

	<!-- The published guidelines flow the Introduction (clause 1) straight
			into the clause that follows it on the same page; metanorma parks
			the introduction in the preface, whose page sequence forces a
			page break after it. Relocate it to the head of sections so the
			main flow renders it as the first body clause. -->
	<xsl:template match="mn:preface/mn:introduction[$iala_guide_family][/mn:metanorma/mn:sections]" mode="update_xml_step1" priority="3"/>

	<xsl:template match="mn:sections[$iala_guide_family][/mn:metanorma/mn:preface/mn:introduction]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:copy-of select="@*"/>

			<xsl:variable name="nodes_sections_">
				<xsl:for-each select="*">
					<node id="{@id}"/>
				</xsl:for-each>
			</xsl:variable>
			<xsl:variable name="nodes_sections" select="xalan:nodeset($nodes_sections_)"/>

			<!-- the preface Introduction joins the body (its displayorder
					seats it ahead of the first body clause); normative
					references move inside 'sections' as in the base -->
			<xsl:for-each select="/mn:metanorma/mn:preface/mn:introduction | * | ancestor::mn:metanorma/mn:bibliography/mn:references[@normative='true'] | ancestor::mn:metanorma/mn:bibliography/mn:clause[mn:references[@normative='true']]">
				<xsl:sort select="@displayorder" data-type="number"/>

				<xsl:variable name="preceding-sibling_id" select="$nodes_sections/node[@id = current()/@id]/preceding-sibling::node[1]/@id"/>
				<xsl:if test="$preceding-sibling_id != ''">
					<xsl:apply-templates select="parent::*/*[@type = 'section-title' and @id = $preceding-sibling_id and not(@displayorder)]" mode="update_xml_step1"/>
				</xsl:if>

				<xsl:choose>
					<xsl:when test="@type = 'section-title' and not(@displayorder)"><!-- skip, don't copy --></xsl:when>
					<xsl:otherwise>
						<xsl:apply-templates select="." mode="update_xml_step1"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		</xsl:copy>
	</xsl:template>

	<!-- The introduction subclauses carry the printed 1.x / 1.x.y numbers;
			metanorma numbers only the body clauses, so synthesize the chain
			here from the position inside the introduction -->
	<xsl:template match="mn:introduction/mn:clause/mn:fmt-title[not(mn:span[@class = 'fmt-caption-label'])][$iala_guide_family]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<mn:span class="fmt-caption-label">
				<xsl:call-template name="iala_intro_clause_number">
					<xsl:with-param name="clause" select=".."/>
				</xsl:call-template>
			</mn:span>
			<mn:span class="fmt-caption-delim"><mn:tab/></mn:span>
			<xsl:apply-templates select="node()" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>

	<xsl:template name="iala_intro_clause_number">
		<xsl:param name="clause"/>
		<!-- the introduction itself is clause 1 -->
		<xsl:text>1.</xsl:text>
		<xsl:variable name="chain" select="$clause/ancestor-or-self::mn:clause[parent::mn:introduction or parent::mn:clause[ancestor::mn:introduction]]"/>
		<xsl:variable name="chain_nums_">
			<xsl:for-each select="$chain">
				<xsl:sort select="count(ancestor::mn:clause[ancestor::mn:introduction])" data-type="number" order="ascending"/>
				<n v="{count(preceding-sibling::mn:clause) + 1}"/>
			</xsl:for-each>
		</xsl:variable>
		<xsl:for-each select="xalan:nodeset($chain_nums_)/*">
			<xsl:if test="position() &gt; 1"><xsl:text>.</xsl:text></xsl:if>
			<xsl:value-of select="@v"/>
		</xsl:for-each>
	</xsl:template>

	<!-- The published guide family numbers tables and figures sequentially
			across the whole document ("Table 1"), not per clause -->
	<xsl:template match="mn:table/mn:fmt-name[$iala_guide_family][not(../@unnumbered = 'true')]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<mn:span class="fmt-caption-label">
				<mn:span class="fmt-element-name"><xsl:text>Table </xsl:text></mn:span>
				<mn:semx element="autonum"><xsl:value-of select="count(../preceding::mn:table[not(@unnumbered = 'true')][mn:fmt-name]) + 1"/></mn:semx>
			</mn:span>
			<mn:span class="fmt-caption-delim"><xsl:text> </xsl:text></mn:span>
			<xsl:apply-templates select="node()[not(self::mn:span[@class = 'fmt-caption-label' or @class = 'fmt-caption-delim'])]" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>

	<xsl:template match="mn:figure/mn:fmt-name[$iala_guide_family]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<mn:span class="fmt-caption-label">
				<mn:span class="fmt-element-name"><xsl:text>Figure </xsl:text></mn:span>
				<mn:semx element="autonum"><xsl:value-of select="count(../preceding::mn:figure[mn:fmt-name]) + 1"/></mn:semx>
			</mn:span>
			<mn:span class="fmt-caption-delim"><xsl:text> </xsl:text></mn:span>
			<xsl:apply-templates select="node()[not(self::mn:span[@class = 'fmt-caption-label' or @class = 'fmt-caption-delim'])]" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>

	<!-- The published guide family titles its standalone definitions
			section "Definitions"; the converter renames it to the i18n
			"Terms and definitions" -->
	<xsl:template match="mn:sections/mn:terms/mn:title[. = 'Terms and definitions'][$iala_guide_family]" mode="update_xml_step1" priority="3">
		<xsl:copy>Definitions</xsl:copy>
	</xsl:template>
	<xsl:template match="mn:sections/mn:terms/mn:fmt-title[mn:title = 'Terms and definitions' or normalize-space() = 'Terms and definitions'][$iala_guide_family]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<xsl:apply-templates select="node()[not(self::mn:semx[@element = 'title'])][not(self::text()[normalize-space() = 'Terms and definitions'])]" mode="update_xml_step1"/>
			<mn:semx element="title">Definitions</mn:semx>
		</xsl:copy>
	</xsl:template>

	<!-- G1200 prints "Further reading"; the source clause carries an inert
			title because the converter strips trailing informative sections
			by their printed title. It numbers after References and rides
			the very end of the body flow. -->
	<xsl:template match="mn:sections/mn:clause[mn:title = 'Appended publications'][$iala_guide_family]" mode="update_xml_step1" priority="3">
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<xsl:attribute name="displayorder">1000</xsl:attribute>
			<xsl:apply-templates select="node()" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>
	<xsl:template match="mn:sections/mn:clause[mn:title = 'Appended publications'][$iala_guide_family]/mn:title" mode="update_xml_step1" priority="3">
		<xsl:copy>Further reading</xsl:copy>
	</xsl:template>
	<xsl:template match="mn:sections/mn:clause[mn:title = 'Appended publications'][$iala_guide_family]/mn:fmt-title" mode="update_xml_step1" priority="4">
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<xsl:apply-templates select="node()[not(self::mn:semx[@element = 'title'])][not(self::text()[normalize-space() = 'Appended publications'])]" mode="update_xml_step1"/>
			<mn:semx element="title">Further reading</mn:semx>
		</xsl:copy>
	</xsl:template>

	<!-- The presentation step numbers the body clauses against its own
			canonical model (normative references first); the published
			guide family numbers the Introduction 1 and the body clauses
			after it. Renumber the baked caption labels to the published
			model; deeper captions keep their tail under the new prefix. -->
	<xsl:template match="mn:sections/*[not(self::mn:clause[@type = 'revision'] or self::mn:references)]/mn:fmt-title/mn:span[@class = 'fmt-caption-label'][$iala_guide_family]" mode="update_xml_step1" priority="4">
		<xsl:variable name="el" select="parent::mn:fmt-title/parent::*"/>
		<xsl:variable name="n">
			<xsl:choose>
				<xsl:when test="$el[mn:title = 'Appended publications']">
					<!-- Further reading numbers after References -->
					<xsl:value-of select="1 + count($el/preceding-sibling::*[not(self::mn:references or self::mn:clause[@type = 'revision' or mn:title = 'Appended publications'])][number(@displayorder) &lt; number($el/@displayorder)]) + count(/mn:metanorma/mn:preface/mn:introduction) + 1"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="1 + count($el/preceding-sibling::*[not(self::mn:references or self::mn:clause[@type = 'revision' or mn:title = 'Appended publications'])][number(@displayorder) &lt; number($el/@displayorder)]) + count(/mn:metanorma/mn:preface/mn:introduction)"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<mn:semx element="autonum"><xsl:value-of select="$n"/></mn:semx>
		</xsl:copy>
	</xsl:template>

	<xsl:template match="mn:sections/*[not(self::mn:clause[@type = 'revision'] or self::mn:references)]/mn:clause//mn:span[@class = 'fmt-caption-label'][$iala_guide_family]" mode="update_xml_step1" priority="3">
		<xsl:variable name="top_parent" select="(ancestor::*[parent::mn:sections])[1]"/>
		<xsl:variable name="n" select="1 + count($top_parent/preceding-sibling::*[not(self::mn:references or self::mn:clause[@type = 'revision'])][number(@displayorder) &lt; number($top_parent/@displayorder)]) + count(/mn:metanorma/mn:preface/mn:introduction)"/>
		<xsl:variable name="old" select="normalize-space(.)"/>
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<mn:semx element="autonum">
				<xsl:value-of select="$n"/>
				<xsl:if test="contains($old, '.')"><xsl:value-of select="concat('.', substring-after($old, '.'))"/></xsl:if>
			</mn:semx>
		</xsl:copy>
	</xsl:template>

	<!-- the revision clause renders unnumbered -->
	<xsl:template match="mn:clause[@type = 'revision']/mn:fmt-title" mode="update_xml_step1" priority="5">
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<xsl:apply-templates select="node()[not(self::mn:span[@class = 'fmt-caption-label' or @class = 'fmt-autonum-delim' or @class = 'fmt-caption-delim'])]" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>

	<!-- ============ MODEL COURSE: published PART/MODULE numbering ======= -->
	<!-- The published model courses print unnumbered "PART A / PART B"
			banners and restart the clause numbering beneath each banner:
			the overview clauses number flat (1..13, 10.1), the teaching
			modules number per module (M.x, M.x.y). The C0103-1 era prints
			the module rows themselves as unnumbered "MODULE N" banners. -->
	<xsl:variable name="iala_upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>
	<xsl:variable name="iala_lower" select="'abcdefghijklmnopqrstuvwxyz'"/>

	<!-- the printed label of a clause in the model-course numbering
			model (shared by the update pass and the contents resolution) -->
	<xsl:template name="iala_mc_label">
		<xsl:param name="clause" select="."/>
		<xsl:variable name="t" select="normalize-space($clause/mn:title)"/>
		<xsl:choose>
			<xsl:when test="$clause[parent::mn:sections][starts-with($t, 'Part ')]">
				<xsl:value-of select="concat('PART ', substring-before(substring-after($t, 'Part '), ' '))"/>
			</xsl:when>
			<xsl:when test="count($clause/ancestor::mn:clause[starts-with(normalize-space(mn:title), 'Part ')]) = 0"/>
			<xsl:otherwise>
				<xsl:variable name="part" select="$clause/ancestor::mn:clause[starts-with(normalize-space(mn:title), 'Part ')][1]"/>
				<xsl:variable name="pid" select="generate-id($part)"/>
				<xsl:variable name="chain" select="$clause/ancestor-or-self::mn:clause[ancestor::mn:clause[generate-id() = $pid]]"/>
				<xsl:variable name="chain_nums_">
					<xsl:for-each select="$chain">
						<xsl:sort select="count(ancestor::mn:clause)" data-type="number" order="ascending"/>
						<n v="{count(preceding-sibling::mn:clause) + 1}"/>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="depth" select="count(xalan:nodeset($chain_nums_)/*)"/>
				<xsl:choose>
					<xsl:when test="$depth = 1 and starts-with($t, 'Module ') and $iala_mc_module_banner">
						<xsl:value-of select="concat('MODULE ', xalan:nodeset($chain_nums_)/*/@v)"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:for-each select="xalan:nodeset($chain_nums_)/*">
							<xsl:if test="position() &gt; 1"><xsl:text>.</xsl:text></xsl:if>
							<xsl:value-of select="@v"/>
						</xsl:for-each>
						<xsl:if test="$depth &lt;= 2"><xsl:text>.</xsl:text></xsl:if>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- PART banner: unnumbered, "PART A" + tab + capitalised remainder -->
	<xsl:template match="mn:sections/mn:clause[mn:title][starts-with(normalize-space(mn:title), 'Part ')][$iala_is_model_course]/mn:fmt-title" mode="update_xml_step1" priority="4">
		<xsl:variable name="t" select="normalize-space(../mn:title)"/>
		<xsl:variable name="rest">
			<xsl:choose>
				<xsl:when test="contains($t, '&#8211;')"><xsl:value-of select="normalize-space(substring-after($t, '&#8211;'))"/></xsl:when>
				<xsl:otherwise><xsl:value-of select="normalize-space(substring-after($t, '- '))"/></xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<mn:span class="fmt-caption-label">
				<xsl:call-template name="iala_mc_label">
					<xsl:with-param name="clause" select=".."/>
				</xsl:call-template>
			</mn:span>
			<mn:span class="fmt-caption-delim"><mn:tab/></mn:span>
			<mn:semx element="title"><xsl:value-of select="translate($rest, $iala_lower, $iala_upper)"/></mn:semx>
		</xsl:copy>
	</xsl:template>

	<!-- Flat numbering restarts beneath the PART banner; the C0103-1
			module rows become "MODULE N" banners, the C2007-1 module rows
			stay numbered clauses -->
	<xsl:template match="mn:sections/mn:clause[mn:title][starts-with(normalize-space(mn:title), 'Part ')][$iala_is_model_course]/mn:clause/mn:fmt-title" mode="update_xml_step1" priority="4">
		<xsl:variable name="t" select="normalize-space(../mn:title)"/>
		<xsl:choose>
			<xsl:when test="$iala_mc_module_banner and starts-with($t, 'Module ')">
				<xsl:copy>
					<xsl:apply-templates select="@*" mode="update_xml_step1"/>
					<mn:span class="fmt-caption-label">
						<xsl:call-template name="iala_mc_label">
							<xsl:with-param name="clause" select=".."/>
						</xsl:call-template>
					</mn:span>
					<mn:span class="fmt-caption-delim"><mn:tab/></mn:span>
					<mn:semx element="title"><xsl:value-of select="translate(normalize-space(substring-after($t, ':')), $iala_lower, $iala_upper)"/></mn:semx>
				</xsl:copy>
			</xsl:when>
			<xsl:otherwise>
				<xsl:variable name="title" select="translate($t, $iala_lower, $iala_upper)"/>
				<xsl:copy>
					<xsl:apply-templates select="@*" mode="update_xml_step1"/>
					<mn:span class="fmt-caption-label">
						<xsl:call-template name="iala_mc_label">
							<xsl:with-param name="clause" select=".."/>
						</xsl:call-template>
					</mn:span>
					<mn:span class="fmt-caption-delim"><mn:tab/></mn:span>
					<mn:semx element="title"><xsl:value-of select="$title"/></mn:semx>
				</xsl:copy>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- Deeper clauses beneath a PART banner number through the clause
			chain (M.x, M.x.y); the two top chain levels carry the printed
			trailing dot -->
	<xsl:template match="mn:sections/mn:clause[mn:title][starts-with(normalize-space(mn:title), 'Part ')][$iala_is_model_course]/mn:clause/mn:clause/mn:fmt-title | mn:sections/mn:clause[mn:title][starts-with(normalize-space(mn:title), 'Part ')][$iala_is_model_course]/mn:clause/mn:clause/mn:clause/mn:fmt-title" mode="update_xml_step1" priority="4">
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<mn:span class="fmt-caption-label">
				<xsl:call-template name="iala_mc_label">
					<xsl:with-param name="clause" select=".."/>
				</xsl:call-template>
			</mn:span>
			<mn:span class="fmt-caption-delim"><mn:tab/></mn:span>
			<xsl:apply-templates select="node()[not(self::mn:span[@class = 'fmt-caption-label' or @class = 'fmt-autonum-delim' or @class = 'fmt-caption-delim'])]" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>

	<!-- Published model courses carry no List of Tables / Figures in
			their contents; the other doctypes keep them (rendered through
			the base collection logic, alt-texts included). -->
	<xsl:template name="processTables_Contents">
		<xsl:choose>
			<xsl:when test="$iala_is_model_course">
				<!-- published model courses carry no List of Tables -->
			</xsl:when>
			<xsl:otherwise>
				<mnx:tables>
					<xsl:for-each select="//mn:table[not(ancestor::mn:metanorma-extension)][@id and mn:fmt-name and normalize-space(@id) != '']">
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
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="processFigures_Contents">
		<xsl:choose>
			<xsl:when test="$iala_is_model_course">
				<!-- published model courses carry no List of Figures -->
			</xsl:when>
			<xsl:otherwise>
				<mnx:figures>
					<xsl:for-each select="//mn:figure[@id and mn:fmt-name and not(@unnumbered = 'true') and normalize-space(@id) != ''] | //*[@id and starts-with(mn:name, 'Figure ') and normalize-space(@id) != '']">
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
			</xsl:otherwise>
		</xsl:choose>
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
			<xsl:when test="number($lvl) &gt; 3">3</xsl:when>
			<xsl:otherwise><xsl:value-of select="$lvl"/></xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<!-- The published guide-family contents list References and Further
			reading last (after the numbered body clauses); the source tree
			seats them first, so the guide family sorts them behind. -->
	<xsl:template name="processMainSectionsDefault_Contents">
		<xsl:variable name="nodes_sections_">
			<xsl:for-each select="/*/mn:sections/*">
				<node id="{@id}"/>
			</xsl:for-each>
		</xsl:variable>
		<xsl:variable name="nodes_sections" select="xalan:nodeset($nodes_sections_)"/>

		<xsl:for-each select="/*/mn:sections/* | /*/mn:bibliography/mn:references[@normative='true'] |    /*/mn:bibliography/mn:clause[mn:references[@normative='true']]">
			<xsl:sort select="($iala_guide_family and (self::mn:references or mn:title = 'Appended publications'))" data-type="number"/>
			<xsl:sort select="($iala_guide_family and mn:title = 'Appended publications')" data-type="number"/>
			<xsl:sort select="@displayorder" data-type="number"/>

			<xsl:variable name="preceding-sibling_id" select="$nodes_sections/node[@id = current()/@id]/preceding-sibling::node[1]/@id"/>
			<xsl:if test="$preceding-sibling_id != ''">
				<xsl:apply-templates select="parent::*/*[@type = 'section-title' and @id = $preceding-sibling_id and not(@displayorder)]" mode="contents_no_displayorder"/>
			</xsl:if>

			<xsl:apply-templates select="." mode="contents"/>
		</xsl:for-each>

		<xsl:for-each select="/*/mn:annex | /*/mn:bibliography/*[not(@normative='true') and not(mn:references[@normative='true'])][count(.//mn:bibitem[not(@hidden) = 'true']) &gt; 0] |          /*/mn:bibliography/mn:clause[mn:references[not(@normative='true')]][count(.//mn:bibitem[not(@hidden) = 'true']) &gt; 0]">
			<xsl:sort select="@displayorder" data-type="number"/>
			<xsl:apply-templates select="." mode="contents"/>
		</xsl:for-each>
	</xsl:template>

	<!-- ============================================================ -->
	<!-- getSection / getName overrides                               -->
	<!-- ============================================================ -->
	<!-- The contents listings are collected from the source tree, so
			the relocations done in update_xml_step1 do not reach them;
			teach the label resolution about the published numbering model. -->
	<xsl:template name="getSection">
		<xsl:choose>
			<xsl:when test="$iala_is_model_course and self::mn:clause[mn:title]">
				<xsl:call-template name="iala_mc_label">
					<xsl:with-param name="clause" select="."/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$iala_guide_family and self::mn:introduction">
				<xsl:text>1</xsl:text>
			</xsl:when>
			<xsl:when test="$iala_guide_family and parent::mn:sections and mn:title = 'Appended publications'">
				<xsl:value-of select="2 + count(preceding-sibling::*[not(self::mn:references or self::mn:clause[@type = 'revision' or mn:title = 'Appended publications'])][number(@displayorder) &lt; number(current()/@displayorder)]) + count(/mn:metanorma/mn:preface/mn:introduction)"/>
			</xsl:when>
			<xsl:when test="$iala_guide_family and parent::mn:sections and not(self::mn:references or self::mn:clause[@type = 'revision'])">
				<xsl:value-of select="1 + count(preceding-sibling::*[not(self::mn:references or self::mn:clause[@type = 'revision' or mn:title = 'Appended publications'])][number(@displayorder) &lt; number(current()/@displayorder)]) + count(/mn:metanorma/mn:preface/mn:introduction)"/>
			</xsl:when>
			<xsl:when test="$iala_guide_family and ancestor::mn:sections and not(parent::mn:sections) and (self::mn:clause or self::mn:terms or self::mn:definitions)">
				<!-- deeper clauses: the published number is the parent's new
						number plus the baked tail -->
				<xsl:variable name="top" select="(ancestor::*[parent::mn:sections])[1]"/>
				<xsl:variable name="pn" select="1 + count($top/preceding-sibling::*[not(self::mn:references or self::mn:clause[@type = 'revision' or mn:title = 'Appended publications'])][number(@displayorder) &lt; number($top/@displayorder)]) + count(/mn:metanorma/mn:preface/mn:introduction)"/>
				<xsl:variable name="old" select="normalize-space(mn:fmt-title//mn:span[@class = 'fmt-caption-label'])"/>
				<xsl:value-of select="$pn"/>
				<xsl:if test="contains($old, '.')"><xsl:value-of select="concat('.', substring-after($old, '.'))"/></xsl:if>
			</xsl:when>
			<xsl:when test="$iala_guide_family and self::mn:references[mn:title = 'Further reading']">
				<xsl:value-of select="count(parent::mn:sections/*[not(self::mn:references or self::mn:clause[@type = 'revision'])]) + 3 - count(parent::mn:sections/mn:introduction | parent::mn:sections/mn:clause[mn:title = 'Introduction'])"/>
			</xsl:when>
			<xsl:when test="$iala_guide_family and self::mn:references[not(mn:title = 'Further reading')]">
				<xsl:value-of select="count(parent::mn:sections/*[not(self::mn:references or self::mn:clause[@type = 'revision' or mn:title = 'Appended publications'])]) + 2 - count(parent::mn:sections/mn:introduction | parent::mn:sections/mn:clause[mn:title = 'Introduction'])"/>
			</xsl:when>
			<xsl:when test="mn:fmt-title">
				<xsl:variable name="fmt_title_section">
					<xsl:copy-of select="mn:fmt-title//mn:span[@class = 'fmt-caption-delim'][mn:tab][1]/preceding-sibling::node()[not(self::mn:annotation)]"/>
				</xsl:variable>
				<xsl:value-of select="normalize-space($fmt_title_section)"/>
				<xsl:if test="normalize-space($fmt_title_section) = ''">
					<xsl:value-of select="mn:fmt-title/mn:tab[1]/preceding-sibling::node()"/>
				</xsl:if>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="mn:title/mn:tab[1]/preceding-sibling::node()"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="getName">
		<xsl:choose>
			<xsl:when test="$iala_is_model_course and self::mn:clause[mn:title][starts-with(normalize-space(mn:title), 'Part ')][parent::mn:sections]">
				<!-- the PART banner: the contents print the capitalised
						remainder (the PART letter is the number column) -->
				<xsl:variable name="t" select="normalize-space(mn:title)"/>
				<xsl:choose>
					<xsl:when test="contains($t, '&#8211;')"><xsl:value-of select="translate(normalize-space(substring-after($t, '&#8211;')), $iala_lower, $iala_upper)"/></xsl:when>
					<xsl:otherwise><xsl:value-of select="translate(normalize-space(substring-after($t, '- ')), $iala_lower, $iala_upper)"/></xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			<xsl:when test="$iala_is_model_course and self::mn:clause[mn:title][starts-with(normalize-space(mn:title), 'Module ')][parent::mn:clause[parent::mn:sections]]">
				<!-- the module row: the printed title, in capitals -->
				<xsl:choose>
					<xsl:when test="$iala_mc_module_banner"><xsl:value-of select="translate(normalize-space(substring-after(mn:title, ':')), $iala_lower, $iala_upper)"/></xsl:when>
					<xsl:otherwise><xsl:value-of select="translate(normalize-space(mn:title), $iala_lower, $iala_upper)"/></xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			<xsl:when test="$iala_guide_family and self::mn:terms[mn:title = 'Terms and definitions'][parent::mn:sections]">Definitions</xsl:when>
			<xsl:when test="$iala_guide_family and self::mn:clause[mn:title = 'Appended publications'][parent::mn:sections]">Further reading</xsl:when>
			<xsl:when test="$iala_guide_family and self::mn:references[mn:title = 'Further reading']">Further reading</xsl:when>
			<xsl:when test="$iala_guide_family and self::mn:references">References</xsl:when>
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
	</xsl:template>

	<!-- Published documents print reference entries as
			"[n] <document identifier> <title>"; the formattedref built by the
			presentation step carries the title only, so prepend the identifier. -->
	<xsl:template match="mn:bibitem/mn:formattedref[parent::mn:bibitem/mn:docidentifier[not(@scope)]][$iala_guide_family]" mode="update_xml_step1" priority="2">
		<mn:formattedref>
			<xsl:apply-templates select="@*" mode="update_xml_step1"/>
			<xsl:value-of select="../mn:docidentifier[not(@scope)][1]"/>
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="node()" mode="update_xml_step1"/>
		</mn:formattedref>
	</xsl:template>

	<!-- ============================================================ -->
	<!-- ============================================================ -->

	<!-- keep ' — ' -->
		<!-- ============================================================ -->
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
			<xsl:when test="$iala_compact_landscape">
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
		<xsl:variable name="skip_leading_break" select="parent::mn:annex and not(preceding-sibling::*[not(self::mn:fmt-title)])"/>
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
		<xsl:variable name="first_tbl" select="mn:table[not(preceding-sibling::*[not(self::mn:fmt-title)])][1]"/>
		<xsl:if test="$first_tbl">
			<xsl:variable name="wide">
				<xsl:call-template name="is_iala_wide_table">
					<xsl:with-param name="table" select="$first_tbl"/>
				</xsl:call-template>
			</xsl:variable>
			<xsl:if test="normalize-space($wide) = 'true'">
				<mn:pagebreak from_source_xml="true" orientation="landscape"/>
			</xsl:if>
		</xsl:if>
		<xsl:copy>
			<xsl:apply-templates select="@*|node()" mode="update_xml_step1"/>
		</xsl:copy>
	</xsl:template>


	<xsl:template match="mn:figure/mn:fmt-name/mn:span[@class = 'fmt-caption-delim']" mode="update_xml_step1" priority="4">
		<padding value="5mm"/>
	</xsl:template>
	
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
				<!-- Circular letter: centered logo, then the letter number
				     and the date right-aligned, as printed -->
				<fo:block text-align="center" margin-top="6mm">
					<fo:instream-foreign-object content-width="34mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
						<xsl:copy-of select="$IALA-Logo-full"/>
					</fo:instream-foreign-object>
				</fo:block>
				<fo:block text-align="right" margin-top="14mm" margin-right="2mm">
					<xsl:text>Circular Letter </xsl:text>
					<xsl:value-of select="$iala_docidentifier"/>
				</fo:block>
				<fo:block text-align="right" margin-top="6mm" margin-right="2mm">
					<xsl:call-template name="rescirc_date"/>
				</fo:block>
				<fo:block font-size="0pt" margin-bottom="26mm">&#xa0;</fo:block>
			</xsl:when>
			<xsl:when test="starts-with($iala_docidentifier, 'GA')">
				<!-- GA resolutions: docidentifier top left, language top
				     right, centered logo, assembly / document block, rule,
				     centered resolution line and title -->
				<fo:block-container width="100%" role="SKIP">
					<fo:block text-align="left" font-weight="bold" font-size="10pt">
						<xsl:value-of select="$iala_docid_slash"/>
					</fo:block>
				</fo:block-container>
				<fo:block text-align="right" font-size="10pt" margin-top="-4mm" margin-right="2mm">
					<xsl:value-of select="translate($iala_lang, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
				</fo:block>
				<fo:block text-align="center" margin-top="6mm">
					<fo:instream-foreign-object content-width="26mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
						<xsl:copy-of select="$IALA-Logo-full"/>
					</fo:instream-foreign-object>
				</fo:block>
				<fo:table table-layout="fixed" width="100%" role="SKIP" margin-top="8mm">
					<fo:table-column column-width="50%"/>
					<fo:table-column column-width="50%"/>
					<fo:table-body role="SKIP">
						<fo:table-row role="SKIP">
							<fo:table-cell role="SKIP" font-size="10pt" line-height="1.3">
								<fo:block><xsl:value-of select="$iala_ga_ordinal"/><xsl:value-of select="$iala_ga_ordinal_suffix"/> General Assembly</fo:block>
								<fo:block>International Organization</fo:block>
								<fo:block>for Marine Aids to Navigation</fo:block>
							</fo:table-cell>
							<fo:table-cell role="SKIP" font-size="10pt" line-height="1.3" text-align="right">
								<fo:block><xsl:value-of select="$iala_docid_slash"/></fo:block>
								<fo:block><xsl:call-template name="rescirc_date"/></fo:block>
								<fo:block>Original: <xsl:call-template name="rescirc_lang_name"/></fo:block>
							</fo:table-cell>
						</fo:table-row>
					</fo:table-body>
				</fo:table>
				<!-- the printed rule: a run of underscores in the published PDF -->
				<fo:block font-size="10pt" margin-top="4mm" margin-right="2mm" role="SKIP">___________________________________________________________________</fo:block>
				<fo:block text-align="center" font-weight="bold" font-size="11pt" margin-top="9mm">
					<xsl:text>Resolution </xsl:text>
					<xsl:value-of select="$iala_docidentifier"/>
				</fo:block>
				<fo:block text-align="center" font-weight="bold" font-size="11pt" margin-top="8pt">
					<xsl:text>Adopted on </xsl:text>
					<xsl:call-template name="rescirc_date"/>
				</fo:block>
				<fo:block text-align="center" font-weight="bold" font-size="11pt" margin-top="8pt" text-transform="uppercase" color="{$color_primary_recommendation}">
					<xsl:value-of select="$iala_title_en"/>
				</fo:block>
				<fo:block font-size="0pt" margin-bottom="7mm">&#xa0;</fo:block>
			</xsl:when>
			<xsl:otherwise>
				<xsl:choose>
					<xsl:when test="number(substring(normalize-space(/mn:metanorma/mn:bibdata/mn:date[@type = 'published']/mn:on), 1, 4)) &lt; 2016">
						<!-- Legacy assembly resolutions (A12 era): logo left,
						     association name block right, resolution and
						     adoption lines, then the title -->
						<fo:table table-layout="fixed" width="100%" role="SKIP">
							<fo:table-column column-width="30%"/>
							<fo:table-column column-width="70%"/>
							<fo:table-body role="SKIP">
								<fo:table-row role="SKIP">
									<fo:table-cell role="SKIP">
										<fo:block text-align="left" margin-top="4mm">
											<fo:instream-foreign-object content-width="30mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
												<xsl:copy-of select="$IALA-Logo-full"/>
											</fo:instream-foreign-object>
										</fo:block>
									</fo:table-cell>
									<fo:table-cell role="SKIP" text-align="justify" font-style="italic" font-weight="bold" color="{$color_primary_recommendation}" font-size="10pt">
										<fo:block>IALA &#8212; AISM <fo:inline font-weight="normal">(International Association of Marine</fo:inline></fo:block>
										<fo:block><fo:inline font-weight="normal">Aids to Navigation and Lighthouse Authorities</fo:inline></fo:block>
										<fo:block><fo:inline font-weight="normal">Association Internationale de Signalisation Maritime)</fo:inline></fo:block>
									</fo:table-cell>
								</fo:table-row>
							</fo:table-body>
						</fo:table>
						<fo:block text-align="right" font-weight="bold" margin-top="16mm" margin-right="2mm">
							<xsl:text>IALA General Assembly Resolution </xsl:text>
							<xsl:value-of select="$iala_docidentifier"/>
						</fo:block>
						<fo:block text-align="right" margin-top="6pt" margin-right="2mm">
							<xsl:text>Adopted on </xsl:text>
							<xsl:call-template name="rescirc_date"/>
						</fo:block>
						<fo:block font-weight="bold" font-size="11pt" text-transform="uppercase" color="{$color_primary_recommendation}" margin-top="16mm">
							<xsl:value-of select="$iala_title_en"/>
						</fo:block>
						<fo:block font-size="0pt" margin-bottom="10mm">&#xa0;</fo:block>
					</xsl:when>
					<xsl:otherwise>
						<!-- A1x assembly resolutions (A13): docidentifier
						     top right, centered logo, then the body -->
						<fo:block text-align="right" font-size="10pt" margin-right="2mm">
							<xsl:text>Resolution </xsl:text>
							<xsl:value-of select="$iala_docidentifier"/>
						</fo:block>
						<fo:block text-align="center" margin-top="6mm">
							<fo:instream-foreign-object content-width="26mm" fox:alt-text="Image Logo IALA" fox:placement="Block">
								<xsl:copy-of select="$IALA-Logo-full"/>
							</fo:instream-foreign-object>
						</fo:block>
						<fo:block font-size="0pt" margin-bottom="9mm">&#xa0;</fo:block>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="refine_table-header-row-style"><?extend?>
		<xsl:attribute name="background-color">transparent</xsl:attribute>
		<!-- WMO: bold black header row (WMO-No. 1364), no fill. -->
		<xsl:attribute name="color">black</xsl:attribute>
	</xsl:template>

	<xsl:attribute-set name="table-style"><?extend?>
		<!-- WMO tables rule like booktabs: the table frame keeps the top
			 and bottom rules; the side frame drops (FOP resolves the
			 internal verticals against the table-level border too). -->
		<xsl:attribute name="border-left">none</xsl:attribute>
		<xsl:attribute name="border-right">none</xsl:attribute>
	</xsl:attribute-set>

	<xsl:template name="refine_table-header-cell-style"><?extend?>
		<xsl:attribute name="padding-left">4mm</xsl:attribute>
		<!-- WMO tables rule like booktabs (WMO-No. 1364): horizontal
			 rules only, no verticals and no outer side frame; header
			 cells print italic, not bold. -->
		<xsl:attribute name="border-left">none</xsl:attribute>
		<xsl:attribute name="border-right">none</xsl:attribute>
		<xsl:attribute name="font-weight">normal</xsl:attribute>
		<xsl:attribute name="font-style">italic</xsl:attribute>
		<xsl:if test="ancestor::mn:table[@landscape = 'true'] and $iala_compact_landscape">
			<xsl:attribute name="padding-left">2mm</xsl:attribute>
			<xsl:attribute name="padding-right">2mm</xsl:attribute>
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
		<!-- The document history table never splits: it moves whole to the
			next page, leaving the clause heading at the bottom of the previous
			one (S1060 published layout) -->
		<xsl:if test="$iala_is_standard and ancestor::mn:table[ancestor::mn:clause[mn:fmt-title[contains(translate(normalize-space(.), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), 'document history')]]]">
			<xsl:attribute name="keep-with-next">always</xsl:attribute>
		</xsl:if>
	</xsl:template>
	
	<xsl:template name="refine_table-cell-style"><?extend?>
		<xsl:attribute name="padding-left">4mm</xsl:attribute>
		<xsl:attribute name="display-align">center</xsl:attribute>
		<!-- WMO tables rule like booktabs: horizontal rules only. -->
		<xsl:attribute name="border-left">none</xsl:attribute>
		<xsl:attribute name="border-right">none</xsl:attribute>
		<xsl:if test="ancestor::mn:table[@landscape = 'true'] and $iala_compact_landscape">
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
			<!-- WMO lists print black markers (WMO-No. 1364) -->
			<xsl:attribute name="color">black</xsl:attribute>
		</xsl:if>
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
	</xsl:template>

	<xsl:template name="refine_bibitem-normative-list-style"><?extend?>
		<xsl:attribute name="provisional-distance-between-starts">
			<xsl:choose>
				<xsl:when test="string-length($docidentifier) = 0">0mm</xsl:when>
				<xsl:when test="string-length($docidentifier) &gt; 19">46.5mm</xsl:when>
				<xsl:when test="string-length($docidentifier) &gt; 10">37mm</xsl:when>
				<xsl:otherwise>9.5mm</xsl:otherwise>
			</xsl:choose>
		</xsl:attribute>
	</xsl:template>

	<xsl:template name="insertFooter">
		<fo:static-content flow-name="footer" role="artifact">
			<fo:block font-size="0pt" role="SKIP"><fo:wrapper role="artifact">&#160;</fo:wrapper></fo:block>
		</fo:static-content>
	</xsl:template>

	<!-- Reports and manuals carry the printed caption numbers inside the
			titles themselves ("Table 3 – Gap Analysis...", "Table 6 – System
			Description Table"); the generated autonum label and its dash
			delimiter are dropped so the captions print verbatim. The manual's
			annex subsection headings do the same (the printed "E3 AIS Today"
			carries its number in the title; the body clauses keep theirs). -->
	<xsl:template match="mn:table/mn:fmt-name/mn:span[@class = 'fmt-caption-label'][$iala_compact_landscape] |
			mn:table/mn:fmt-name/mn:span[@class = 'fmt-caption-delim'][$iala_compact_landscape] |
			mn:figure/mn:fmt-name/mn:span[@class = 'fmt-caption-label'][$iala_compact_landscape] |
			mn:figure/mn:fmt-name/mn:span[@class = 'fmt-caption-delim'][$iala_compact_landscape] |
			mn:annex//mn:clause/mn:fmt-title/mn:span[@class = 'fmt-caption-label'][$iala_is_manual] |
			mn:annex//mn:clause/mn:fmt-title/mn:span[@class = 'fmt-caption-delim'][$iala_is_manual] |
			mn:annex//mn:clause/mn:fmt-title/mn:span[@class = 'fmt-autonum-delim'][$iala_is_manual]" mode="update_xml_step1" priority="3"/>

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
	<xsl:template match="mn:annex[$iala_is_manual]" mode="contents" priority="3">
		<xsl:apply-templates mode="contents"/>
	</xsl:template>

	<!-- the printed MRCP Contents carries no level-1 entries (the Word ToC
			was built from the level 2-4 headings only) and no ANNEX A-E
			entries themselves, but keeps the annex subsection entries
			(E.1, E.6.1, ...): the level-1 items are skipped and their
			children render in their place -->
	<xsl:template match="mnx:item[$iala_is_manual][@level = '1' or @type = 'annex']" priority="3">
		<xsl:if test="mnx:item[@display = 'true']">
			<fo:block role="TOC">
				<xsl:apply-templates select="mnx:item[@display = 'true']"/>
			</fo:block>
		</xsl:if>
	</xsl:template>

	<!-- List-of sequences per published form:
			- the 2017 manual closes the Contents with a single combined
			  LIST OF TABLES AND FIGURES (tables first, then figures);
			- the 2021 report opens the List of Figures on its own page
			  with the List of Tables continuing below it;
			- every other family keeps the base order (tables, figures). -->
	<xsl:template name="insertListsOf">
		<xsl:param name="num"/>
		<xsl:variable name="tables" select="$contents/mnx:doc[@num = $num]/mnx:contents//mnx:tables/mnx:table"/>
		<xsl:variable name="figures" select="$contents/mnx:doc[@num = $num]/mnx:contents//mnx:figures/mnx:figure"/>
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

	<!-- ==================== WMO corporate identity ==================== -->
	<!-- Palette sampled from the printed WMO-No. 574 (2024) and
	     WMO-No. 1364 (2025) covers; band colours per B2 of the
	     corporate visual identity guidelines (June 2016). -->
	<xsl:variable name="wmo_blue">rgb(32, 86, 174)</xsl:variable>
	<xsl:variable name="wmo_turquoise">rgb(38, 184, 215)</xsl:variable>
	<xsl:variable name="wmo_green">rgb(102, 197, 68)</xsl:variable>
	<xsl:variable name="wmo_gold">rgb(248, 156, 14)</xsl:variable>
	<xsl:variable name="wmo_cover_green">rgb(34, 154, 59)</xsl:variable>
	<xsl:variable name="wmo_cover_green_mid">rgb(37, 158, 64)</xsl:variable>
	<xsl:variable name="wmo_cover_green_light">rgb(45, 167, 73)</xsl:variable>
	<xsl:variable name="wmo_cover_green_dark">rgb(30, 143, 52)</xsl:variable>

	<!-- WMO publication-class colours (Pantone Coated approximations,
	     B5 of the corporate visual identity guidelines). -->
	<xsl:variable name="wmo_back_blue">rgb(0, 91, 170)</xsl:variable>
	<xsl:variable name="wmo_pantone_187">rgb(200, 16, 46)</xsl:variable>
	<xsl:variable name="wmo_pantone_341">rgb(0, 118, 114)</xsl:variable>
	<xsl:variable name="wmo_pantone_108">rgb(254, 209, 65)</xsl:variable>
	<xsl:variable name="wmo_pantone_196">rgb(244, 181, 200)</xsl:variable>
	<xsl:variable name="wmo_pantone_368">rgb(162, 214, 45)</xsl:variable>

	<!-- Document-class detection: the bibdata doctype, refined by the
	     wmo-cover-class presentation metadata, which carries the WMO
	     publication class injected per doctype by the taste config
	     (the presentation stage overwrites doctype-alias, so this
	     dedicated carrier key is used instead). -->
	<xsl:variable name="wmo_doctype" select="normalize-space(/mn:metanorma/mn:bibdata/mn:ext/mn:doctype[normalize-space(@language) = ''])"/>
	<xsl:variable name="wmo_presentation_md" select="//mn:metanorma/mn:metanorma-extension/mn:presentation-metadata"/>
	<xsl:variable name="wmo_doctype_alias" select="normalize-space($wmo_presentation_md/mn:wmo-cover-class)"/>

	<xsl:variable name="wmo_cover_class">
		<xsl:choose>
			<xsl:when test="$wmo_doctype = 'manual' or $wmo_doctype_alias = 'manual'">manual</xsl:when>
			<xsl:when test="$wmo_doctype = 'guide' or $wmo_doctype_alias = 'guide'">guide</xsl:when>
			<xsl:when test="$wmo_doctype_alias = 'ec-report' or $wmo_doctype_alias = 'congress-report'">report-yellow</xsl:when>
			<xsl:when test="$wmo_doctype_alias = 'ra-report'">report-pink</xsl:when>
			<xsl:when test="$wmo_doctype_alias = 'tc-report'">report-light-green</xsl:when>
			<xsl:when test="$wmo_doctype = 'guideline' or $wmo_doctype_alias = 'guideline'">guideline</xsl:when>
			<xsl:otherwise>technical</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<!-- Solid cover background: empty for the arc covers. -->
	<xsl:variable name="wmo_cover_solid">
		<xsl:choose>
			<xsl:when test="$wmo_cover_class = 'manual'"><xsl:value-of select="$wmo_pantone_187"/></xsl:when>
			<xsl:when test="$wmo_cover_class = 'guide'"><xsl:value-of select="$wmo_pantone_341"/></xsl:when>
			<xsl:when test="$wmo_cover_class = 'report-yellow'"><xsl:value-of select="$wmo_pantone_108"/></xsl:when>
			<xsl:when test="$wmo_cover_class = 'report-pink'"><xsl:value-of select="$wmo_pantone_196"/></xsl:when>
			<xsl:when test="$wmo_cover_class = 'report-light-green'"><xsl:value-of select="$wmo_pantone_368"/></xsl:when>
			<xsl:otherwise/>
		</xsl:choose>
	</xsl:variable>

	<!-- Cover background layer: the green arcs bitmap for the guideline
	     and technical classes only; all other classes are plain Pantone
	     solids with no raster image. Resolves against the baseassetpath
	     mn2pdf passes. In the technical class the presentation-metadata
	     wmo-cover-image-mode switches the background itself to the
	     publication's cover-image.jpg (mode "full-page"); the default
	     "circle" keeps the arcs and overlays the circular cover image. -->
	<xsl:variable name="wmo_cover_image_mode" select="normalize-space($wmo_presentation_md/mn:wmo-cover-image-mode)"/>
	<xsl:variable name="wmo_cover_art_file">
		<xsl:choose>
			<xsl:when test="$wmo_cover_class = 'technical' and $wmo_cover_image_mode = 'full-page'"/>
			<xsl:when test="$wmo_cover_class = 'guideline' or $wmo_cover_class = 'technical'">wmo-cover-art.png</xsl:when>
			<xsl:otherwise/>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="wmo_cover_bg_image">
		<xsl:choose>
			<xsl:when test="$wmo_cover_class = 'technical' and $wmo_cover_image_mode = 'full-page'">
				<xsl:choose>
					<xsl:when test="normalize-space($baseassetpath) != ''">
						url(<xsl:value-of select="concat($baseassetpath, '/cover-image.jpg')"/>)
					</xsl:when>
					<xsl:otherwise>url(cover-image.jpg)</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			<xsl:when test="normalize-space($wmo_cover_art_file) = ''"/>
			<xsl:when test="normalize-space($baseassetpath) != ''">
				url(<xsl:value-of select="concat($baseassetpath, '/', $wmo_cover_art_file)"/>)
			</xsl:when>
			<xsl:otherwise>url(<xsl:value-of select="$wmo_cover_art_file"/>)</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<!-- Region paint: the class Pantone on the plain covers, the green
	     field under the arcs bitmap on the arc covers. -->
	<xsl:variable name="wmo_cover_region_color">
		<xsl:choose>
			<xsl:when test="normalize-space($wmo_cover_solid) != ''"><xsl:value-of select="$wmo_cover_solid"/></xsl:when>
			<xsl:otherwise><xsl:value-of select="$wmo_cover_green"/></xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<xsl:variable name="wmo_cover_ink">
		<xsl:choose>
			<xsl:when test="$wmo_cover_class = 'report-yellow' or $wmo_cover_class = 'report-pink' or $wmo_cover_class = 'report-light-green'"><xsl:value-of select="$wmo_blue"/></xsl:when>
			<xsl:otherwise>white</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<!-- The constituent-body report covers (WMO-No. 1403) print the
	     title block, the tagline and the WMO-No. label in the dark
	     body ink; only the wordmark and the emblem stay in the WMO
	     blue ($wmo_cover_ink above). The dark arc covers keep white
	     for every text voice. -->
	<xsl:variable name="wmo_is_report_cover" select="$wmo_cover_class = 'report-yellow' or $wmo_cover_class = 'report-pink' or $wmo_cover_class = 'report-light-green'"/>
	<xsl:variable name="wmo_cover_text_ink">
		<xsl:choose>
			<xsl:when test="$wmo_is_report_cover">#231f20</xsl:when>
			<xsl:otherwise>white</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<!-- Report title block (WMO-No. 1403, measured against the printed
	     outer and inner covers, which are identical): title 25pt at
	     y 119.0mm, subtitle 18pt at 135.7mm, city 16pt at 148.5mm,
	     dates 16pt at 160.2mm — no edition line (the technical covers
	     keep the edition slot at 147.3mm). The subtitle, city and
	     session dates arrive through the presentation-metadata carrier
	     keys (the same chain as wmo-cover-class): wmo-report-subtitle,
	     wmo-report-city, wmo-report-date-from / wmo-report-date-to /
	     wmo-report-date; the subtitle also reads the bibdata subtitle
	     title, and the single date falls back to the published date. -->
	<xsl:variable name="wmo_report_subtitle">
		<xsl:choose>
			<xsl:when test="normalize-space(($wmo_presentation_md/mn:wmo-report-subtitle)[1])">
				<xsl:value-of select="normalize-space(($wmo_presentation_md/mn:wmo-report-subtitle)[1])"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="normalize-space(/mn:metanorma/mn:bibdata/mn:title[@type = 'subtitle' and (@language = 'en' or normalize-space(@language) = '')])"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="wmo_report_city" select="normalize-space(($wmo_presentation_md/mn:wmo-report-city)[1])"/>
	<xsl:variable name="wmo_report_date_from" select="normalize-space(($wmo_presentation_md/mn:wmo-report-date-from)[1])"/>
	<xsl:variable name="wmo_report_date_to" select="normalize-space(($wmo_presentation_md/mn:wmo-report-date-to)[1])"/>
	<xsl:variable name="wmo_report_date_on">
		<xsl:choose>
			<xsl:when test="normalize-space(($wmo_presentation_md/mn:wmo-report-date)[1])">
				<xsl:value-of select="normalize-space(($wmo_presentation_md/mn:wmo-report-date)[1])"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="normalize-space(/mn:metanorma/mn:bibdata/mn:date[@type = 'published']/mn:on)"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<!-- ISO yyyy-mm-dd -> "D Month YYYY" for the report cover date
	     lines; Xalan has no date functions, so the month names are
	     spelled out. -->
	<xsl:template name="wmo_report_date_long">
		<xsl:param name="iso"/>
		<xsl:variable name="y" select="substring($iso, 1, 4)"/>
		<xsl:variable name="m" select="substring($iso, 6, 2)"/>
		<xsl:variable name="d" select="number(substring($iso, 9, 2))"/>
		<xsl:variable name="month">
			<xsl:choose>
				<xsl:when test="$m = '01'">January</xsl:when>
				<xsl:when test="$m = '02'">February</xsl:when>
				<xsl:when test="$m = '03'">March</xsl:when>
				<xsl:when test="$m = '04'">April</xsl:when>
				<xsl:when test="$m = '05'">May</xsl:when>
				<xsl:when test="$m = '06'">June</xsl:when>
				<xsl:when test="$m = '07'">July</xsl:when>
				<xsl:when test="$m = '08'">August</xsl:when>
				<xsl:when test="$m = '09'">September</xsl:when>
				<xsl:when test="$m = '10'">October</xsl:when>
				<xsl:when test="$m = '11'">November</xsl:when>
				<xsl:when test="$m = '12'">December</xsl:when>
			</xsl:choose>
		</xsl:variable>
		<xsl:value-of select="concat($d, ' ', $month, ' ', $y)"/>
	</xsl:template>

	<!-- Emblem variant: reverse (white, gold rose) on the dark classes,
	     blue-and-gold on the light Pantone solids. -->
	<xsl:variable name="wmo_cover_emblem">
		<xsl:choose>
			<xsl:when test="$wmo_cover_class = 'report-yellow' or $wmo_cover_class = 'report-pink' or $wmo_cover_class = 'report-light-green'">
				<xsl:copy-of select="$WMO-Emblem-Blue"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:copy-of select="$WMO-Emblem-Reverse"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<!-- Base asset path supplied by mn2pdf as the baseassetpath
	     stylesheet parameter; declared here because the base
	     stylesheet does not declare it. -->
	<xsl:param name="baseassetpath"/>
	<!-- Technical publications carry a cover image over the arcs
	     (B14); the file resolves against the baseassetpath passed by
	     mn2pdf, falling back to the working directory. -->
	<xsl:variable name="wmo_cover_image">
		<xsl:choose>
			<xsl:when test="normalize-space($baseassetpath) != ''">
				<xsl:value-of select="concat($baseassetpath, '/cover-image.jpg')"/>
			</xsl:when>
			<xsl:otherwise>cover-image.jpg</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<!-- WMO emblem, reverse (white emblem, gold wind rose) and
	     black-and-white interior variant per A1/A5. -->
	<xsl:variable name="WMO-Emblem-Blue">
<svg viewBox="0 0 248 272" xmlns="http://www.w3.org/2000/svg" xml:space="preserve" style="fill-rule:evenodd;clip-rule:evenodd;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:2"><path d="m16.174 37.477-.251.5-.387.023-.257.659-.338.691-.002.985-1.464.014-.235.145-.655-.028-.41-.413-.501.058-.43.178-.538-.064-.166.269-.141.663-.035.864.334.288-.034.866.667.618.08-.978.678.343.059-.468.41.295.023.431.422.06.593.538.285.602.76.268.1.361 1.384 1.006 1.879.241.514.614.932-.197.585-.129.966-.076.176-.543-.6-1.323-.952-1.265-.038-.946-.021-.473-.478-.534.025-.629.248-.421-.131-.556-.429.1.045-1.061-.646-1.172.052-.353-.255-.403.208-.343.464-.061.142-.623.546-.171.024-.589-.183-.282.217-.545.471-.253.383.056.043.866.187.126-.2.191.142.322-.02.471-.242.303.303 1.075.29-.537.228.088.334.33 1.036.085-.014.355.391-.099.175.398.339.212.268.052-.057.429.287-.421.046.712.376.293.024-.588.273-.107.024-.549.514-.371.018-.432.57.142.186-.738.448-.611.215-.542.417.176-.017.433-.239.187.259.247-.393.179-.315.143.029.278-.122.192-.28.223-.134.465-.321.302s.453.256.568.222c.119-.035.967-.075.967-.075l.09-.349.314-.146.505-.054.151-.861.369-.572-.478-.534-.158.032-.122.23.028-.707-.337-.288.019-.474-.375-.252-.052.354-.16.149-.186-.166.253-.5-.03-.238-.272.066-.391.141-.027-.318.192.048.352-.14-.095-.516.891-.078.438-.415-.014-.589.274-.068.01-.234-.23-.051-.026-.315.276-.185.547-.213.012-.234-1.09.225-.304-.05.057-.473-.195.071-.324.419-.135.428-.63.365-.537-.065-.174-.44-.31-.013-.167.388-.542.012-.867-.509-.877-.198-.55.252-.932.194-.711.44-.161.152.266.088.507-.174.507-.135.229.089-.086.192-.463.022-1.049.227-.579.053-.291.461-.088.309-.282.303.091.596-.17.424-.207.303-.049.314-.202.188-.016.394-.341-.132.007.786-.213.505.102.357-.241.225-.537-.062-.489-.297-.423-.021Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m19.753 36.573-.3-.17-.059.511.178.397-.356.224-.026.625.248.525.237.836.07-.782.253-.542-.391.141.019-.472.213-.54-.211-.482.125-.271Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m19.948 37.526-.088.311.298.212-.103-.28-.107-.243ZM12.134 44.931l.057.514.262.209-.012.237.306.053-.02-.395-.214-.48-.379-.138ZM16.353 51.104l.385.056.028.197.295.287-.323.381-.398-.609.013-.312ZM38.542 45.481l.124-.193.228.049.443.531-.054.352.191.087-.004 1.063-.277.183-.436.257-.31.026.03-.746-.183-.206.019-.51.358-.259-.02-.473-.223-.169.114.008ZM33.856 43.264l-1.117-.051.832.391 1.055.601 1.435-.255.144-.659.354-.18.202.676.005.867.087.708-.371.576-.019.47.601.384.287.524-.025.628-.44.415-.081 1.059-.206.304-.147.742-.883.867-.627.285-.361.378-.576-.026-.366.455-.719-.308-.635-.499-.135-.517-.459-.019-.58-.933.214-.542-.392-.806-.792-.389-.704-.738-1.419-.142-.257-.289-1.236.025-.6-.382.053-.352-.662-.777.245-.383.229-.816.901-.391.327-.498.389-.063.275-.145.613.108.278-.223 1.047-.11.298.207 1.287-.334.197-.15.456.139.439-.375.433-.177.395-.298-.148-.163-.538.015-.518.409-.385-.014-.134-.481.752-.518.657-.049.131-.388-.685-.185-.343-.095-.24.226.146.163-.158.111-.417-.177-.012.355-.056.391.07.197-.123.154.145.205-.276.181-.033-.157.047-.195-.338-.21-.376-.255s-.534-.104-.539.017c-.004.118.101.358.101.358l.451.293.303.094.032.199-.149-.125-.123.152-.126.271-.109-.164-.025-.317-.342-.132-.462-.019-.576-.027-.025.61-.221.205-.544.093-.193.049-.203-.184-.188-.182.111-.354.102-.131.256-.106.443-.02.185-.289-.412-.274.32-.299.486-.116.099-.508.235-.086-.007.154-.119.055.035.099.641-.128.333-.124.055-.447.649-.286-.049-.241-.363-.075-.154-.46-.233.013-.201.225.038.491-.329.558-.271-.011-.007-.314-.4.354.019-.45.075-.41.496-.393.214-.935.316-.222.559.005.238-.165-.1-.399.034-.39.142-.153.051-.295-.307-.071.011-.235.181-.189-.154-.46-.672-.108.049-.195.217-.147.39-.121-.21-.483v-.529l-.345-.036-.26-.229.142-.19.118-.527-.653-.048-.2.109-.707-.543-.215-.384.203-.285.506-.114.146-.27-.377-.231.085-.216.284.17.746.093.286-.381-.043-.375.793-.102s.031.236.09.182c.061-.056-.148.305-.148.305l-.401.398.241.227.071.14.306.092.03.219.429-.121.27-.065s-.082-.813.053-.803c.133.005.678-.109.678-.109l.576.066.234.383.734.035-.091-.655.525-.136.691.111-.595.387-.375.674.281.207.028.257.217-.622-.048-.214.274-.088.132.535.286-.439-.143-.219.277-.168.334.251.402.117.521-.036.399.589-.007.156.459.138.057.495.257-.165.38-.338.341.093.439.57-.111.9.541-.055.038-.468.212-.05.087-.192.176-.112.128-.288.087.693-.198.167-.124.191-.106.292-.392.1-.712.026-.197.525.046.354-.364.398-.069.253-.457.374.045.258.303.131.14.4.172.025.123.283.071.653.227.069.048.238.304.111.177.421-.18.171-.407.019-.765.361-.244-.152-.384-.054-.012.315-.599.011-.547.666-.375.709-.384-.037-.189.387-.624.149.01.277.262.167.387-.022.335-.632.758-.184.201.739-.451.665-.007.593-.215.601-.083.154-.113-.103-.448.135-.491-.239-.158.153-.676-.464Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m37.083 42.068-.183.231.022.393.167.164.159-.129-.04-.435.062-.097-.187-.127ZM39.149 38.146l.169-.328.422.019.029.18s.312-.046.29.011c-.022.062-.046.178-.046.178l-.165.266-.169-.045-.53-.281ZM40.067 35.431l.029-1.137.367-.066.125-.679-.171-.542.365-.415-.209-.581-.452-.236-.657.05-.07-.653-.545-.34.032-.295.305.055-.412-.274.406-.081.06-.549-.546-.28-.13-.655-.599.091-.05-.179.139-.071.074-.429-.451-.297-.034-.592-.692-.464-.093-.574-.222-.187-.251-.071-.268-.484.148-.251-.146-.279-.571-.165.306-.437-.499-.497.006-.135.823.096.088.2.014.65.373.253.533.18.602.814-.325.005-.196.011.417.629.123.299.363.077.063.339-.033.391.285.072.31.465.333.309.298.723.178-.092.701 1.744.375-.276s-.219-.265-.196-.384c.025-.116-.249-.503-.19-.5.057.002.232-.069.232-.069s.278.306.255.385c-.023.076.157.421.157.421l.06.908.152.479-.072.804-.2.245.103.28-.06 1.042-.297.202-.384.87-.179.127Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m39.355 27.844.306.054.179.32-.016.395s-.154.033-.192-.048c-.033-.08-.123-.262-.123-.262s-.208-.067-.186-.144c.022-.078.032-.315.032-.315ZM39.995 28.659l.189.108.128.184-.119.544-.173-.047-.025-.295-.167-.146.167-.348ZM31.476 30.7l.382.057.157-.051.247.049.103.341.697-.561.606-.189s.522.378.58.38c.059.004.367.017.367.017l.962-.017-.708-.563-.443-.018-.139.092.008-.217-.646-.166-.37.1-.089.253-.414.258-.519-.064-.108-.164-.153-.024-.045.195-.213-.027-.028.194-.232.048-.002.077ZM35.91 31.096l.18-.169.384.016.107.183-.219.226-.233.009-.034-.121-.185-.144ZM36.749 31.231l.132-.387.218-.109-.003-.374.158-.151.012-.256-.152-.066.413-.236-.165-.204.395-.22.172.05.07.631-.367.004.085.32-.176.03-.035.412.24-.186.268.012.343.092-.109.35-.731-.09.013.196-.237.128-.544.054ZM32.788 22.064a3.967 3.967 0 0 0-.036.409l.636.955.461.038.129.124h.406l-.328-.467-.342-.115-.322-.585-.456-.197-.012-.157-.136-.005ZM34.561 23.953l-.012.333.222.167.658-.01-.202-.283-.323-.076-.051-.159-.292.028ZM39.128 21.711l-.421-.034-.202-.225-.443.129-.522.076-.075.229-.613.337.008.216.344.297.442.335.073.567.288.51-.323.366.443.285.047.45.443-.146.671.311-.065.345-.179.39.663.908.279-.088.172.19.182-.107.063.415s.039.286.151.307c.112.022.485.022.485.022l-.005.132.511.171s.026.168.041.253c.011.081.205.109.205.109l.346.295.19.507s.269.177.349.179c.082.005.373 0 .373 0l.178-.39.547-.271-.031-.434-.417-.896-1.35-1.916-.256-.476-.904-.953.194-.372-.14-.173-.258-.011s-.113-.452-.111-.5c.004-.051-.473-.686-.473-.686l-.068-.349-.147.042-.151.126-.144-.072-.259-.063-.131-.337ZM37.931 20.226l.586.222.217.383.347.036-.169-.147.021-.528-.147-.183-.751.044-.104.173ZM47.692 38.428s-.319.26-.324.323c0 .057-.011.293-.011.293l.252-.029.139-.132-.056-.455ZM45.613 40.265l-.065.154-.269.009-.007.648.295-.185.106-.192.138-.052.028-.234-.157.053-.069-.201ZM46.15 43.165l-.229-.032-.086.211-.193-.007-.066.23-.159.094.048.259.308-.027.344-.381.033-.347ZM46.726 42.736l-.227-.109-.094.408.187.168.134-.467ZM46.865 42.172l.172.066-.241.226-.056-.084.125-.208ZM28.197 40.665l-.075.041-.045.194.098.037-.105.132-.036.271-.092.166.173-.04.188-.069.075-.04-.094-.097.046-.226-.043-.14.01-.242-.1.013ZM27.994 41.065v.119l-.047.153-.094-.066.005-.137.136-.069ZM33.342 40.231s-.179.188-.103.192c.076.001.186.144.186.144l.289.013.026.317.274-.106.194-.031.207-.404-.2-.205-.504.036-.346-.017-.023.061ZM32.689 39.691l.311.014.377.172-.087.215-.401-.042-.069-.197-.131-.162ZM24.467 34.875l.207.088.12.361-.046.194.171.085.007.787-.35.064-.125-.241.162-.211-.019-.473-.227.346-.55.268.112-.368.296-.144.3-.262-.125-.299-.458-.102.087-.25.438.157ZM29.016 60.816c4.975 2.123 6.931 3.848 6.873 5.037-.036.759-2.064-1.616-3.276-2.45-1.397-1.066-2.85-2.003-4.338-2.293-1.439-.274-12.052 3.956-17.17.279 5.388-.348 12.303-2.967 17.911-.573ZM6.813 25.003c-.011.189-.549.992-.505.922 2.03-3.123 3.046-2.529 5.256-4.436-.36 3.499-4.355 5.69-6.286 7.176-.919-5.187.197-9.712 2.892-13.651-.732 3.896-.933 4.149-1.357 9.989Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M7.6 23.499c.226-3.589 2.605-5.863 5.387-7.349-.807 2.361-2.061 5.467-5.387 7.349ZM4.412 32.17c.711-1.886 2.571-4.12 4.538-5.169-.271 3.674-3.502 6.213-5.209 9.451-1.974-4.639-2.873-10.94-.046-15.444.031 3.53 1.088 8.229.717 11.162Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M4.021 38.721c.628-2.016 1.156-3.843 2.773-5.42 1.077 2.977-.867 6.349-2.139 9.101C1.524 38.887-.55 35.164.379 29.574c1.187 3.134 2.032 6.267 3.642 9.147Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M5.756 46.212c-.043-3.684.321-5.123 1.396-7.31 1.707 3.587.695 7.651.424 11.502C2.751 47.101.55 43.548 0 37.959c2.029 3.13 4.53 5.162 5.756 8.253Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M12.811 56.403c-3.414-.611-7.274-1.75-8.89-5.251l-1.706-4.461c1.891 2.866 3.923 3.245 7.096 6.463-1.141-4.233-.272-5.152-.632-7.951 2.965 2.888 3.055 7.349 4.132 11.2Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M19.276 59.555c-2.874-.174-5.837 1.486-8.44 0-1.527-.877-2.965-2.449-4.042-3.85 1.975 1.312 6.02.742 8.445 2.317-2.314-1.924-1.22-4.645-2.869-7.43-.012-.058-.007-.051-.007-.051 3.893 1.585 3.932 7.852 6.913 9.014ZM30.329 60.816c-4.977 2.123-6.934 3.848-6.875 5.037.037.759 2.063-1.616 3.274-2.45 1.399-1.066 2.852-2.003 4.341-2.293 1.439-.274 12.051 3.956 17.17.279-5.387-.348-12.303-2.967-17.91-.573ZM52.529 25.003c.014.189.552.992.508.922-2.031-3.123-3.047-2.529-5.256-4.436.358 3.499 4.353 5.69 6.287 7.176.916-5.187-.198-9.712-2.892-13.651.727 3.896.929 4.149 1.353 9.989Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M51.746 23.499c-.23-3.589-2.606-5.863-5.388-7.349.807 2.361 2.059 5.467 5.388 7.349ZM54.934 32.17c-.713-1.886-2.573-4.12-4.541-5.169.272 3.674 3.504 6.213 5.209 9.451 1.975-4.639 2.873-10.94.046-15.444-.028 3.53-1.087 8.229-.714 11.162Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M55.324 38.721c-.63-2.016-1.158-3.843-2.776-5.42-1.077 2.977.87 6.349 2.139 9.101 3.135-3.515 5.208-7.238 4.278-12.828-1.187 3.134-2.034 6.267-3.641 9.147Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M53.588 46.212c.041-3.684-.319-5.123-1.397-7.31-1.705 3.587-.691 7.651-.423 11.502 4.826-3.303 7.026-6.856 7.577-12.445-2.034 3.13-4.529 5.162-5.757 8.253Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M46.534 56.403c3.41-.611 7.273-1.75 8.889-5.251l1.706-4.461c-1.89 2.866-3.923 3.245-7.095 6.463 1.142-4.233.27-5.152.631-7.951-2.964 2.888-3.054 7.349-4.131 11.2Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M40.067 59.555c2.873-.174 5.837 1.486 8.443 0 1.526-.877 2.961-2.449 4.038-3.85-1.975 1.312-6.018.742-8.445 2.317 2.318-1.924 1.221-4.645 2.872-7.43l.008-.051c-3.896 1.585-3.935 7.852-6.916 9.014Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M46.43 36.373a16.712 16.712 0 0 0-4.786-11.534l2.582-2.582a20.352 20.352 0 0 1 5.856 14.116H46.43ZM41.644 48.28a16.71 16.71 0 0 0 4.786-11.534h3.652a20.354 20.354 0 0 1-5.856 14.116l-2.582-2.582Zm-11.798 5.05a16.719 16.719 0 0 0 11.535-4.786l2.581 2.582c-3.646 3.58-8.625 5.807-14.116 5.856V53.33Zm-11.907-4.786a16.716 16.716 0 0 0 11.534 4.786v3.652a20.354 20.354 0 0 1-14.116-5.856l2.582-2.582ZM12.89 36.746a16.71 16.71 0 0 0 4.785 11.534l-2.581 2.582a20.359 20.359 0 0 1-5.857-14.116h3.653Zm4.785-11.907a16.711 16.711 0 0 0-4.785 11.534H9.237a20.357 20.357 0 0 1 5.857-14.116l2.581 2.582Zm11.798-5.05a16.72 16.72 0 0 0-11.535 4.786l-2.581-2.582a20.354 20.354 0 0 1 14.116-5.856v3.652Zm11.908 4.786a16.719 16.719 0 0 0-11.535-4.786v-3.652c5.491.049 10.47 2.276 14.116 5.856l-2.581 2.582Zm1.021 11.798a12.707 12.707 0 0 0-3.604-8.688l2.583-2.583a16.343 16.343 0 0 1 4.676 11.271h-3.655Zm-3.604 9.061a12.705 12.705 0 0 0 3.604-8.688h3.655a16.343 16.343 0 0 1-4.676 11.271l-2.583-2.583Zm-8.952 3.868a12.7 12.7 0 0 0 8.688-3.605l2.583 2.583a16.348 16.348 0 0 1-11.271 4.677v-3.655Zm-9.061-3.605a12.701 12.701 0 0 0 8.688 3.605v3.655a16.35 16.35 0 0 1-11.271-4.676l2.583-2.584Zm-3.868-8.951a12.7 12.7 0 0 0 3.605 8.688l-2.584 2.583a16.343 16.343 0 0 1-4.676-11.271h3.655Zm3.605-9.061a12.701 12.701 0 0 0-3.605 8.688h-3.655a16.343 16.343 0 0 1 4.676-11.271l2.584 2.583Zm8.951-3.868a12.701 12.701 0 0 0-8.688 3.605l-2.583-2.583a16.341 16.341 0 0 1 11.271-4.677v3.655Zm9.061 3.605a12.7 12.7 0 0 0-8.688-3.605v-3.655a16.344 16.344 0 0 1 11.271 4.677l-2.583 2.583Zm-.157 8.951a8.691 8.691 0 0 0-2.424-5.843l2.581-2.581a12.328 12.328 0 0 1 3.495 8.424h-3.652Zm-2.424 6.216a8.691 8.691 0 0 0 2.424-5.843h3.652a12.332 12.332 0 0 1-3.495 8.425l-2.581-2.582Zm-6.107 2.688a8.689 8.689 0 0 0 5.843-2.424l2.581 2.581a12.324 12.324 0 0 1-8.424 3.495v-3.652Zm-6.216-2.424a8.691 8.691 0 0 0 5.843 2.424v3.652a12.325 12.325 0 0 1-8.424-3.495l2.581-2.581Zm-2.687-6.107a8.686 8.686 0 0 0 2.424 5.843l-2.582 2.582a12.332 12.332 0 0 1-3.495-8.425h3.653Zm2.424-6.216a8.686 8.686 0 0 0-2.424 5.843H17.29a12.328 12.328 0 0 1 3.495-8.424l2.582 2.581Zm6.106-2.688a8.687 8.687 0 0 0-5.843 2.425l-2.581-2.582a12.33 12.33 0 0 1 8.424-3.495v3.652Zm6.216 2.425a8.685 8.685 0 0 0-5.843-2.425V24.19a12.328 12.328 0 0 1 8.424 3.495l-2.581 2.582Zm-1.337 6.106a4.687 4.687 0 0 0-1.244-2.998l2.581-2.581a8.317 8.317 0 0 1 2.315 5.579h-3.652Zm-1.244 3.371a4.685 4.685 0 0 0 1.244-2.998h3.652a8.317 8.317 0 0 1-2.315 5.579l-2.581-2.581Zm-3.262 1.507a4.676 4.676 0 0 0 2.998-1.244l2.582 2.582a8.32 8.32 0 0 1-5.58 2.315v-3.653Zm-3.37-1.244a4.671 4.671 0 0 0 2.997 1.244v3.653a8.317 8.317 0 0 1-5.579-2.315l2.582-2.582Zm-1.508-3.261a4.68 4.68 0 0 0 1.244 2.998l-2.582 2.581a8.311 8.311 0 0 1-2.314-5.579h3.652Zm1.244-3.371a4.681 4.681 0 0 0-1.244 2.998h-3.652a8.311 8.311 0 0 1 2.314-5.579l2.582 2.581Zm3.261-1.507a4.676 4.676 0 0 0-2.997 1.243l-2.582-2.581a8.317 8.317 0 0 1 5.579-2.315v3.653Zm3.371 1.243a4.68 4.68 0 0 0-2.998-1.243v-3.653a8.321 8.321 0 0 1 5.58 2.315l-2.582 2.581Zm-3.184 7.772a4.328 4.328 0 0 1-4.324-4.323 4.329 4.329 0 0 1 4.324-4.324 4.328 4.328 0 0 1 4.323 4.324 4.328 4.328 0 0 1-4.323 4.323Zm0-25.121c-11.468 0-20.798 9.329-20.798 20.798 0 11.468 9.33 20.798 20.798 20.798 11.467 0 20.797-9.33 20.797-20.798 0-11.469-9.33-20.798-20.797-20.798Z" style="fill:#005aaa;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m44.313 15.637-9.945-2.642 1.713-3.349a.185.185 0 0 0-.03-.222.182.182 0 0 0-.221-.029l-3.35 1.713-2.642-9.946a.183.183 0 0 0-.178-.14.186.186 0 0 0-.179.14l-2.642 9.946-3.349-1.713a.182.182 0 0 0-.221.029.185.185 0 0 0-.03.222l1.713 3.349-9.946 2.642a.183.183 0 0 0 0 .356l9.946 2.642-1.713 3.35a.183.183 0 0 0 .251.25l3.349-1.712 2.642 9.945c.021.082.095.14.179.14a.183.183 0 0 0 .178-.14l2.642-9.945 3.35 1.712a.183.183 0 0 0 .251-.25l-1.713-3.35 9.945-2.642a.183.183 0 0 0 0-.356Z" style="fill:#fff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M29.641 30.542a.404.404 0 0 1-.393-.307l-2.428-9.712-3.117 1.781a.403.403 0 0 1-.551-.551l1.781-3.118-9.713-2.428a.403.403 0 0 1 .001-.784l9.712-2.428-1.781-3.117a.404.404 0 0 1 .551-.552l3.117 1.782 2.429-9.713a.403.403 0 0 1 .784.001l2.428 9.712 3.118-1.782a.404.404 0 0 1 .551.551l-1.781 3.118 9.712 2.428a.403.403 0 0 1-.001.784l-9.711 2.428 1.781 3.118a.404.404 0 0 1-.066.487.413.413 0 0 1-.485.064l-3.118-1.781-2.428 9.712a.404.404 0 0 1-.392.307Z" style="fill:none;stroke:#005aaa;stroke-width:.3px" transform="translate(0 -3.704) scale(4.16667)"/><path d="M29.641 30.542a.404.404 0 0 1-.393-.307l-2.428-9.712-3.117 1.781a.403.403 0 0 1-.551-.551l1.781-3.118-9.713-2.428a.403.403 0 0 1 .001-.784l9.712-2.428-1.781-3.117a.404.404 0 0 1 .551-.552l3.117 1.782 2.429-9.713a.403.403 0 0 1 .784.001l2.428 9.712 3.118-1.782a.404.404 0 0 1 .551.551l-1.781 3.118 9.712 2.428a.403.403 0 0 1-.001.784l-9.711 2.428 1.781 3.118a.404.404 0 0 1-.066.487.413.413 0 0 1-.485.064l-3.118-1.781-2.428 9.712a.404.404 0 0 1-.392.307Z" style="fill:none;stroke:#005aaa;stroke-width:.4px" transform="translate(0 -3.704) scale(4.16667)"/><path d="m15.831 15.815 9.718-2.426 4.092 2.426h-13.81ZM43.451 15.815l-9.718 2.426-4.092-2.426h13.81ZM29.641 29.625l-2.426-9.718 2.426-4.092v13.81Z" style="fill:#faa619;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m29.641 2.005 2.425 9.718-2.425 4.092V2.005Z" style="fill:#faa619;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m23.886 10.05 3.709 2.145 2.046 3.62-5.755-5.765ZM35.459 21.622l-3.709-2.144-2.109-3.663 5.818 5.807ZM23.887 21.623l2.145-3.709 3.609-2.099-5.754 5.808ZM35.459 10.05l-2.145 3.708-3.673 2.057 5.818-5.765Z" style="fill:#faa619;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/></svg>
	</xsl:variable>

	<xsl:variable name="WMO-Emblem-Reverse">
<svg viewBox="0 0 248 272" xmlns="http://www.w3.org/2000/svg" xml:space="preserve" style="fill-rule:evenodd;clip-rule:evenodd;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:2"><path d="m16.174 37.477-.251.5-.387.023-.257.659-.338.691-.002.985-1.464.014-.235.145-.655-.028-.41-.413-.501.058-.43.178-.538-.064-.166.269-.141.663-.035.864.334.288-.034.866.667.618.08-.978.678.343.059-.468.41.295.023.431.422.06.593.538.285.602.76.268.1.361 1.384 1.006 1.879.241.514.614.932-.197.585-.129.966-.076.176-.543-.6-1.323-.952-1.265-.038-.946-.021-.473-.478-.534.025-.629.248-.421-.131-.556-.429.1.045-1.061-.646-1.172.052-.353-.255-.403.208-.343.464-.061.142-.623.546-.171.024-.589-.183-.282.217-.545.471-.253.383.056.043.866.187.126-.2.191.142.322-.02.471-.242.303.303 1.075.29-.537.228.088.334.33 1.036.085-.014.355.391-.099.175.398.339.212.268.052-.057.429.287-.421.046.712.376.293.024-.588.273-.107.024-.549.514-.371.018-.432.57.142.186-.738.448-.611.215-.542.417.176-.017.433-.239.187.259.247-.393.179-.315.143.029.278-.122.192-.28.223-.134.465-.321.302s.453.256.568.222c.119-.035.967-.075.967-.075l.09-.349.314-.146.505-.054.151-.861.369-.572-.478-.534-.158.032-.122.23.028-.707-.337-.288.019-.474-.375-.252-.052.354-.16.149-.186-.166.253-.5-.03-.238-.272.066-.391.141-.027-.318.192.048.352-.14-.095-.516.891-.078.438-.415-.014-.589.274-.068.01-.234-.23-.051-.026-.315.276-.185.547-.213.012-.234-1.09.225-.304-.05.057-.473-.195.071-.324.419-.135.428-.63.365-.537-.065-.174-.44-.31-.013-.167.388-.542.012-.867-.509-.877-.198-.55.252-.932.194-.711.44-.161.152.266.088.507-.174.507-.135.229.089-.086.192-.463.022-1.049.227-.579.053-.291.461-.088.309-.282.303.091.596-.17.424-.207.303-.049.314-.202.188-.016.394-.341-.132.007.786-.213.505.102.357-.241.225-.537-.062-.489-.297-.423-.021Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m19.753 36.573-.3-.17-.059.511.178.397-.356.224-.026.625.248.525.237.836.07-.782.253-.542-.391.141.019-.472.213-.54-.211-.482.125-.271Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m19.948 37.526-.088.311.298.212-.103-.28-.107-.243ZM12.134 44.931l.057.514.262.209-.012.237.306.053-.02-.395-.214-.48-.379-.138ZM16.353 51.104l.385.056.028.197.295.287-.323.381-.398-.609.013-.312ZM38.542 45.481l.124-.193.228.049.443.531-.054.352.191.087-.004 1.063-.277.183-.436.257-.31.026.03-.746-.183-.206.019-.51.358-.259-.02-.473-.223-.169.114.008ZM33.856 43.264l-1.117-.051.832.391 1.055.601 1.435-.255.144-.659.354-.18.202.676.005.867.087.708-.371.576-.019.47.601.384.287.524-.025.628-.44.415-.081 1.059-.206.304-.147.742-.883.867-.627.285-.361.378-.576-.026-.366.455-.719-.308-.635-.499-.135-.517-.459-.019-.58-.933.214-.542-.392-.806-.792-.389-.704-.738-1.419-.142-.257-.289-1.236.025-.6-.382.053-.352-.662-.777.245-.383.229-.816.901-.391.327-.498.389-.063.275-.145.613.108.278-.223 1.047-.11.298.207 1.287-.334.197-.15.456.139.439-.375.433-.177.395-.298-.148-.163-.538.015-.518.409-.385-.014-.134-.481.752-.518.657-.049.131-.388-.685-.185-.343-.095-.24.226.146.163-.158.111-.417-.177-.012.355-.056.391.07.197-.123.154.145.205-.276.181-.033-.157.047-.195-.338-.21-.376-.255s-.534-.104-.539.017c-.004.118.101.358.101.358l.451.293.303.094.032.199-.149-.125-.123.152-.126.271-.109-.164-.025-.317-.342-.132-.462-.019-.576-.027-.025.61-.221.205-.544.093-.193.049-.203-.184-.188-.182.111-.354.102-.131.256-.106.443-.02.185-.289-.412-.274.32-.299.486-.116.099-.508.235-.086-.007.154-.119.055.035.099.641-.128.333-.124.055-.447.649-.286-.049-.241-.363-.075-.154-.46-.233.013-.201.225.038.491-.329.558-.271-.011-.007-.314-.4.354.019-.45.075-.41.496-.393.214-.935.316-.222.559.005.238-.165-.1-.399.034-.39.142-.153.051-.295-.307-.071.011-.235.181-.189-.154-.46-.672-.108.049-.195.217-.147.39-.121-.21-.483v-.529l-.345-.036-.26-.229.142-.19.118-.527-.653-.048-.2.109-.707-.543-.215-.384.203-.285.506-.114.146-.27-.377-.231.085-.216.284.17.746.093.286-.381-.043-.375.793-.102s.031.236.09.182c.061-.056-.148.305-.148.305l-.401.398.241.227.071.14.306.092.03.219.429-.121.27-.065s-.082-.813.053-.803c.133.005.678-.109.678-.109l.576.066.234.383.734.035-.091-.655.525-.136.691.111-.595.387-.375.674.281.207.028.257.217-.622-.048-.214.274-.088.132.535.286-.439-.143-.219.277-.168.334.251.402.117.521-.036.399.589-.007.156.459.138.057.495.257-.165.38-.338.341.093.439.57-.111.9.541-.055.038-.468.212-.05.087-.192.176-.112.128-.288.087.693-.198.167-.124.191-.106.292-.392.1-.712.026-.197.525.046.354-.364.398-.069.253-.457.374.045.258.303.131.14.4.172.025.123.283.071.653.227.069.048.238.304.111.177.421-.18.171-.407.019-.765.361-.244-.152-.384-.054-.012.315-.599.011-.547.666-.375.709-.384-.037-.189.387-.624.149.01.277.262.167.387-.022.335-.632.758-.184.201.739-.451.665-.007.593-.215.601-.083.154-.113-.103-.448.135-.491-.239-.158.153-.676-.464Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m37.083 42.068-.183.231.022.393.167.164.159-.129-.04-.435.062-.097-.187-.127ZM39.149 38.146l.169-.328.422.019.029.18s.312-.046.29.011c-.022.062-.046.178-.046.178l-.165.266-.169-.045-.53-.281ZM40.067 35.431l.029-1.137.367-.066.125-.679-.171-.542.365-.415-.209-.581-.452-.236-.657.05-.07-.653-.545-.34.032-.295.305.055-.412-.274.406-.081.06-.549-.546-.28-.13-.655-.599.091-.05-.179.139-.071.074-.429-.451-.297-.034-.592-.692-.464-.093-.574-.222-.187-.251-.071-.268-.484.148-.251-.146-.279-.571-.165.306-.437-.499-.497.006-.135.823.096.088.2.014.65.373.253.533.18.602.814-.325.005-.196.011.417.629.123.299.363.077.063.339-.033.391.285.072.31.465.333.309.298.723.178-.092.701 1.744.375-.276s-.219-.265-.196-.384c.025-.116-.249-.503-.19-.5.057.002.232-.069.232-.069s.278.306.255.385c-.023.076.157.421.157.421l.06.908.152.479-.072.804-.2.245.103.28-.06 1.042-.297.202-.384.87-.179.127Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m39.355 27.844.306.054.179.32-.016.395s-.154.033-.192-.048c-.033-.08-.123-.262-.123-.262s-.208-.067-.186-.144c.022-.078.032-.315.032-.315ZM39.995 28.659l.189.108.128.184-.119.544-.173-.047-.025-.295-.167-.146.167-.348ZM31.476 30.7l.382.057.157-.051.247.049.103.341.697-.561.606-.189s.522.378.58.38c.059.004.367.017.367.017l.962-.017-.708-.563-.443-.018-.139.092.008-.217-.646-.166-.37.1-.089.253-.414.258-.519-.064-.108-.164-.153-.024-.045.195-.213-.027-.028.194-.232.048-.002.077ZM35.91 31.096l.18-.169.384.016.107.183-.219.226-.233.009-.034-.121-.185-.144ZM36.749 31.231l.132-.387.218-.109-.003-.374.158-.151.012-.256-.152-.066.413-.236-.165-.204.395-.22.172.05.07.631-.367.004.085.32-.176.03-.035.412.24-.186.268.012.343.092-.109.35-.731-.09.013.196-.237.128-.544.054ZM32.788 22.064a3.967 3.967 0 0 0-.036.409l.636.955.461.038.129.124h.406l-.328-.467-.342-.115-.322-.585-.456-.197-.012-.157-.136-.005ZM34.561 23.953l-.012.333.222.167.658-.01-.202-.283-.323-.076-.051-.159-.292.028ZM39.128 21.711l-.421-.034-.202-.225-.443.129-.522.076-.075.229-.613.337.008.216.344.297.442.335.073.567.288.51-.323.366.443.285.047.45.443-.146.671.311-.065.345-.179.39.663.908.279-.088.172.19.182-.107.063.415s.039.286.151.307c.112.022.485.022.485.022l-.005.132.511.171s.026.168.041.253c.011.081.205.109.205.109l.346.295.19.507s.269.177.349.179c.082.005.373 0 .373 0l.178-.39.547-.271-.031-.434-.417-.896-1.35-1.916-.256-.476-.904-.953.194-.372-.14-.173-.258-.011s-.113-.452-.111-.5c.004-.051-.473-.686-.473-.686l-.068-.349-.147.042-.151.126-.144-.072-.259-.063-.131-.337ZM37.931 20.226l.586.222.217.383.347.036-.169-.147.021-.528-.147-.183-.751.044-.104.173ZM47.692 38.428s-.319.26-.324.323c0 .057-.011.293-.011.293l.252-.029.139-.132-.056-.455ZM45.613 40.265l-.065.154-.269.009-.007.648.295-.185.106-.192.138-.052.028-.234-.157.053-.069-.201ZM46.15 43.165l-.229-.032-.086.211-.193-.007-.066.23-.159.094.048.259.308-.027.344-.381.033-.347ZM46.726 42.736l-.227-.109-.094.408.187.168.134-.467ZM46.865 42.172l.172.066-.241.226-.056-.084.125-.208ZM28.197 40.665l-.075.041-.045.194.098.037-.105.132-.036.271-.092.166.173-.04.188-.069.075-.04-.094-.097.046-.226-.043-.14.01-.242-.1.013ZM27.994 41.065v.119l-.047.153-.094-.066.005-.137.136-.069ZM33.342 40.231s-.179.188-.103.192c.076.001.186.144.186.144l.289.013.026.317.274-.106.194-.031.207-.404-.2-.205-.504.036-.346-.017-.023.061ZM32.689 39.691l.311.014.377.172-.087.215-.401-.042-.069-.197-.131-.162ZM24.467 34.875l.207.088.12.361-.046.194.171.085.007.787-.35.064-.125-.241.162-.211-.019-.473-.227.346-.55.268.112-.368.296-.144.3-.262-.125-.299-.458-.102.087-.25.438.157ZM29.016 60.816c4.975 2.123 6.931 3.848 6.873 5.037-.036.759-2.064-1.616-3.276-2.45-1.397-1.066-2.85-2.003-4.338-2.293-1.439-.274-12.052 3.956-17.17.279 5.388-.348 12.303-2.967 17.911-.573ZM6.813 25.003c-.011.189-.549.992-.505.922 2.03-3.123 3.046-2.529 5.256-4.436-.36 3.499-4.355 5.69-6.286 7.176-.919-5.187.197-9.712 2.892-13.651-.732 3.896-.933 4.149-1.357 9.989Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M7.6 23.499c.226-3.589 2.605-5.863 5.387-7.349-.807 2.361-2.061 5.467-5.387 7.349ZM4.412 32.17c.711-1.886 2.571-4.12 4.538-5.169-.271 3.674-3.502 6.213-5.209 9.451-1.974-4.639-2.873-10.94-.046-15.444.031 3.53 1.088 8.229.717 11.162Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M4.021 38.721c.628-2.016 1.156-3.843 2.773-5.42 1.077 2.977-.867 6.349-2.139 9.101C1.524 38.887-.55 35.164.379 29.574c1.187 3.134 2.032 6.267 3.642 9.147Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M5.756 46.212c-.043-3.684.321-5.123 1.396-7.31 1.707 3.587.695 7.651.424 11.502C2.751 47.101.55 43.548 0 37.959c2.029 3.13 4.53 5.162 5.756 8.253Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M12.811 56.403c-3.414-.611-7.274-1.75-8.89-5.251l-1.706-4.461c1.891 2.866 3.923 3.245 7.096 6.463-1.141-4.233-.272-5.152-.632-7.951 2.965 2.888 3.055 7.349 4.132 11.2Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M19.276 59.555c-2.874-.174-5.837 1.486-8.44 0-1.527-.877-2.965-2.449-4.042-3.85 1.975 1.312 6.02.742 8.445 2.317-2.314-1.924-1.22-4.645-2.869-7.43-.012-.058-.007-.051-.007-.051 3.893 1.585 3.932 7.852 6.913 9.014ZM30.329 60.816c-4.977 2.123-6.934 3.848-6.875 5.037.037.759 2.063-1.616 3.274-2.45 1.399-1.066 2.852-2.003 4.341-2.293 1.439-.274 12.051 3.956 17.17.279-5.387-.348-12.303-2.967-17.91-.573ZM52.529 25.003c.014.189.552.992.508.922-2.031-3.123-3.047-2.529-5.256-4.436.358 3.499 4.353 5.69 6.287 7.176.916-5.187-.198-9.712-2.892-13.651.727 3.896.929 4.149 1.353 9.989Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M51.746 23.499c-.23-3.589-2.606-5.863-5.388-7.349.807 2.361 2.059 5.467 5.388 7.349ZM54.934 32.17c-.713-1.886-2.573-4.12-4.541-5.169.272 3.674 3.504 6.213 5.209 9.451 1.975-4.639 2.873-10.94.046-15.444-.028 3.53-1.087 8.229-.714 11.162Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M55.324 38.721c-.63-2.016-1.158-3.843-2.776-5.42-1.077 2.977.87 6.349 2.139 9.101 3.135-3.515 5.208-7.238 4.278-12.828-1.187 3.134-2.034 6.267-3.641 9.147Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M53.588 46.212c.041-3.684-.319-5.123-1.397-7.31-1.705 3.587-.691 7.651-.423 11.502 4.826-3.303 7.026-6.856 7.577-12.445-2.034 3.13-4.529 5.162-5.757 8.253Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M46.534 56.403c3.41-.611 7.273-1.75 8.889-5.251l1.706-4.461c-1.89 2.866-3.923 3.245-7.095 6.463 1.142-4.233.27-5.152.631-7.951-2.964 2.888-3.054 7.349-4.131 11.2Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M40.067 59.555c2.873-.174 5.837 1.486 8.443 0 1.526-.877 2.961-2.449 4.038-3.85-1.975 1.312-6.018.742-8.445 2.317 2.318-1.924 1.221-4.645 2.872-7.43l.008-.051c-3.896 1.585-3.935 7.852-6.916 9.014Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M46.43 36.373a16.712 16.712 0 0 0-4.786-11.534l2.582-2.582a20.352 20.352 0 0 1 5.856 14.116H46.43ZM41.644 48.28a16.71 16.71 0 0 0 4.786-11.534h3.652a20.354 20.354 0 0 1-5.856 14.116l-2.582-2.582Zm-11.798 5.05a16.719 16.719 0 0 0 11.535-4.786l2.581 2.582c-3.646 3.58-8.625 5.807-14.116 5.856V53.33Zm-11.907-4.786a16.716 16.716 0 0 0 11.534 4.786v3.652a20.354 20.354 0 0 1-14.116-5.856l2.582-2.582ZM12.89 36.746a16.71 16.71 0 0 0 4.785 11.534l-2.581 2.582a20.359 20.359 0 0 1-5.857-14.116h3.653Zm4.785-11.907a16.711 16.711 0 0 0-4.785 11.534H9.237a20.357 20.357 0 0 1 5.857-14.116l2.581 2.582Zm11.798-5.05a16.72 16.72 0 0 0-11.535 4.786l-2.581-2.582a20.354 20.354 0 0 1 14.116-5.856v3.652Zm11.908 4.786a16.719 16.719 0 0 0-11.535-4.786v-3.652c5.491.049 10.47 2.276 14.116 5.856l-2.581 2.582Zm1.021 11.798a12.707 12.707 0 0 0-3.604-8.688l2.583-2.583a16.343 16.343 0 0 1 4.676 11.271h-3.655Zm-3.604 9.061a12.705 12.705 0 0 0 3.604-8.688h3.655a16.343 16.343 0 0 1-4.676 11.271l-2.583-2.583Zm-8.952 3.868a12.7 12.7 0 0 0 8.688-3.605l2.583 2.583a16.348 16.348 0 0 1-11.271 4.677v-3.655Zm-9.061-3.605a12.701 12.701 0 0 0 8.688 3.605v3.655a16.35 16.35 0 0 1-11.271-4.676l2.583-2.584Zm-3.868-8.951a12.7 12.7 0 0 0 3.605 8.688l-2.584 2.583a16.343 16.343 0 0 1-4.676-11.271h3.655Zm3.605-9.061a12.701 12.701 0 0 0-3.605 8.688h-3.655a16.343 16.343 0 0 1 4.676-11.271l2.584 2.583Zm8.951-3.868a12.701 12.701 0 0 0-8.688 3.605l-2.583-2.583a16.341 16.341 0 0 1 11.271-4.677v3.655Zm9.061 3.605a12.7 12.7 0 0 0-8.688-3.605v-3.655a16.344 16.344 0 0 1 11.271 4.677l-2.583 2.583Zm-.157 8.951a8.691 8.691 0 0 0-2.424-5.843l2.581-2.581a12.328 12.328 0 0 1 3.495 8.424h-3.652Zm-2.424 6.216a8.691 8.691 0 0 0 2.424-5.843h3.652a12.332 12.332 0 0 1-3.495 8.425l-2.581-2.582Zm-6.107 2.688a8.689 8.689 0 0 0 5.843-2.424l2.581 2.581a12.324 12.324 0 0 1-8.424 3.495v-3.652Zm-6.216-2.424a8.691 8.691 0 0 0 5.843 2.424v3.652a12.325 12.325 0 0 1-8.424-3.495l2.581-2.581Zm-2.687-6.107a8.686 8.686 0 0 0 2.424 5.843l-2.582 2.582a12.332 12.332 0 0 1-3.495-8.425h3.653Zm2.424-6.216a8.686 8.686 0 0 0-2.424 5.843H17.29a12.328 12.328 0 0 1 3.495-8.424l2.582 2.581Zm6.106-2.688a8.687 8.687 0 0 0-5.843 2.425l-2.581-2.582a12.33 12.33 0 0 1 8.424-3.495v3.652Zm6.216 2.425a8.685 8.685 0 0 0-5.843-2.425V24.19a12.328 12.328 0 0 1 8.424 3.495l-2.581 2.582Zm-1.337 6.106a4.687 4.687 0 0 0-1.244-2.998l2.581-2.581a8.317 8.317 0 0 1 2.315 5.579h-3.652Zm-1.244 3.371a4.685 4.685 0 0 0 1.244-2.998h3.652a8.317 8.317 0 0 1-2.315 5.579l-2.581-2.581Zm-3.262 1.507a4.676 4.676 0 0 0 2.998-1.244l2.582 2.582a8.32 8.32 0 0 1-5.58 2.315v-3.653Zm-3.37-1.244a4.671 4.671 0 0 0 2.997 1.244v3.653a8.317 8.317 0 0 1-5.579-2.315l2.582-2.582Zm-1.508-3.261a4.68 4.68 0 0 0 1.244 2.998l-2.582 2.581a8.311 8.311 0 0 1-2.314-5.579h3.652Zm1.244-3.371a4.681 4.681 0 0 0-1.244 2.998h-3.652a8.311 8.311 0 0 1 2.314-5.579l2.582 2.581Zm3.261-1.507a4.676 4.676 0 0 0-2.997 1.243l-2.582-2.581a8.317 8.317 0 0 1 5.579-2.315v3.653Zm3.371 1.243a4.68 4.68 0 0 0-2.998-1.243v-3.653a8.321 8.321 0 0 1 5.58 2.315l-2.582 2.581Zm-3.184 7.772a4.328 4.328 0 0 1-4.324-4.323 4.329 4.329 0 0 1 4.324-4.324 4.328 4.328 0 0 1 4.323 4.324 4.328 4.328 0 0 1-4.323 4.323Zm0-25.121c-11.468 0-20.798 9.329-20.798 20.798 0 11.468 9.33 20.798 20.798 20.798 11.467 0 20.797-9.33 20.797-20.798 0-11.469-9.33-20.798-20.797-20.798Z" style="fill:#ffffff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m44.313 15.637-9.945-2.642 1.713-3.349a.185.185 0 0 0-.03-.222.182.182 0 0 0-.221-.029l-3.35 1.713-2.642-9.946a.183.183 0 0 0-.178-.14.186.186 0 0 0-.179.14l-2.642 9.946-3.349-1.713a.182.182 0 0 0-.221.029.185.185 0 0 0-.03.222l1.713 3.349-9.946 2.642a.183.183 0 0 0 0 .356l9.946 2.642-1.713 3.35a.183.183 0 0 0 .251.25l3.349-1.712 2.642 9.945c.021.082.095.14.179.14a.183.183 0 0 0 .178-.14l2.642-9.945 3.35 1.712a.183.183 0 0 0 .251-.25l-1.713-3.35 9.945-2.642a.183.183 0 0 0 0-.356Z" style="fill:#fff;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M29.641 30.542a.404.404 0 0 1-.393-.307l-2.428-9.712-3.117 1.781a.403.403 0 0 1-.551-.551l1.781-3.118-9.713-2.428a.403.403 0 0 1 .001-.784l9.712-2.428-1.781-3.117a.404.404 0 0 1 .551-.552l3.117 1.782 2.429-9.713a.403.403 0 0 1 .784.001l2.428 9.712 3.118-1.782a.404.404 0 0 1 .551.551l-1.781 3.118 9.712 2.428a.403.403 0 0 1-.001.784l-9.711 2.428 1.781 3.118a.404.404 0 0 1-.066.487.413.413 0 0 1-.485.064l-3.118-1.781-2.428 9.712a.404.404 0 0 1-.392.307Z" style="fill:none;stroke:#ffffff;stroke-width:.3px" transform="translate(0 -3.704) scale(4.16667)"/><path d="M29.641 30.542a.404.404 0 0 1-.393-.307l-2.428-9.712-3.117 1.781a.403.403 0 0 1-.551-.551l1.781-3.118-9.713-2.428a.403.403 0 0 1 .001-.784l9.712-2.428-1.781-3.117a.404.404 0 0 1 .551-.552l3.117 1.782 2.429-9.713a.403.403 0 0 1 .784.001l2.428 9.712 3.118-1.782a.404.404 0 0 1 .551.551l-1.781 3.118 9.712 2.428a.403.403 0 0 1-.001.784l-9.711 2.428 1.781 3.118a.404.404 0 0 1-.066.487.413.413 0 0 1-.485.064l-3.118-1.781-2.428 9.712a.404.404 0 0 1-.392.307Z" style="fill:none;stroke:#ffffff;stroke-width:.4px" transform="translate(0 -3.704) scale(4.16667)"/><path d="m15.831 15.815 9.718-2.426 4.092 2.426h-13.81ZM43.451 15.815l-9.718 2.426-4.092-2.426h13.81ZM29.641 29.625l-2.426-9.718 2.426-4.092v13.81Z" style="fill:#faa619;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m29.641 2.005 2.425 9.718-2.425 4.092V2.005Z" style="fill:#faa619;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m23.886 10.05 3.709 2.145 2.046 3.62-5.755-5.765ZM35.459 21.622l-3.709-2.144-2.109-3.663 5.818 5.807ZM23.887 21.623l2.145-3.709 3.609-2.099-5.754 5.808ZM35.459 10.05l-2.145 3.708-3.673 2.057 5.818-5.765Z" style="fill:#faa619;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/></svg>
	</xsl:variable>

	<xsl:variable name="WMO-Emblem-BW">
<svg viewBox="0 0 248 272" xmlns="http://www.w3.org/2000/svg" xml:space="preserve" style="fill-rule:evenodd;clip-rule:evenodd;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:2"><path d="m16.174 37.477-.251.5-.387.023-.257.659-.338.691-.002.985-1.464.014-.235.145-.655-.028-.41-.413-.501.058-.43.178-.538-.064-.166.269-.141.663-.035.864.334.288-.034.866.667.618.08-.978.678.343.059-.468.41.295.023.431.422.06.593.538.285.602.76.268.1.361 1.384 1.006 1.879.241.514.614.932-.197.585-.129.966-.076.176-.543-.6-1.323-.952-1.265-.038-.946-.021-.473-.478-.534.025-.629.248-.421-.131-.556-.429.1.045-1.061-.646-1.172.052-.353-.255-.403.208-.343.464-.061.142-.623.546-.171.024-.589-.183-.282.217-.545.471-.253.383.056.043.866.187.126-.2.191.142.322-.02.471-.242.303.303 1.075.29-.537.228.088.334.33 1.036.085-.014.355.391-.099.175.398.339.212.268.052-.057.429.287-.421.046.712.376.293.024-.588.273-.107.024-.549.514-.371.018-.432.57.142.186-.738.448-.611.215-.542.417.176-.017.433-.239.187.259.247-.393.179-.315.143.029.278-.122.192-.28.223-.134.465-.321.302s.453.256.568.222c.119-.035.967-.075.967-.075l.09-.349.314-.146.505-.054.151-.861.369-.572-.478-.534-.158.032-.122.23.028-.707-.337-.288.019-.474-.375-.252-.052.354-.16.149-.186-.166.253-.5-.03-.238-.272.066-.391.141-.027-.318.192.048.352-.14-.095-.516.891-.078.438-.415-.014-.589.274-.068.01-.234-.23-.051-.026-.315.276-.185.547-.213.012-.234-1.09.225-.304-.05.057-.473-.195.071-.324.419-.135.428-.63.365-.537-.065-.174-.44-.31-.013-.167.388-.542.012-.867-.509-.877-.198-.55.252-.932.194-.711.44-.161.152.266.088.507-.174.507-.135.229.089-.086.192-.463.022-1.049.227-.579.053-.291.461-.088.309-.282.303.091.596-.17.424-.207.303-.049.314-.202.188-.016.394-.341-.132.007.786-.213.505.102.357-.241.225-.537-.062-.489-.297-.423-.021Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m19.753 36.573-.3-.17-.059.511.178.397-.356.224-.026.625.248.525.237.836.07-.782.253-.542-.391.141.019-.472.213-.54-.211-.482.125-.271Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m19.948 37.526-.088.311.298.212-.103-.28-.107-.243ZM12.134 44.931l.057.514.262.209-.012.237.306.053-.02-.395-.214-.48-.379-.138ZM16.353 51.104l.385.056.028.197.295.287-.323.381-.398-.609.013-.312ZM38.542 45.481l.124-.193.228.049.443.531-.054.352.191.087-.004 1.063-.277.183-.436.257-.31.026.03-.746-.183-.206.019-.51.358-.259-.02-.473-.223-.169.114.008ZM33.856 43.264l-1.117-.051.832.391 1.055.601 1.435-.255.144-.659.354-.18.202.676.005.867.087.708-.371.576-.019.47.601.384.287.524-.025.628-.44.415-.081 1.059-.206.304-.147.742-.883.867-.627.285-.361.378-.576-.026-.366.455-.719-.308-.635-.499-.135-.517-.459-.019-.58-.933.214-.542-.392-.806-.792-.389-.704-.738-1.419-.142-.257-.289-1.236.025-.6-.382.053-.352-.662-.777.245-.383.229-.816.901-.391.327-.498.389-.063.275-.145.613.108.278-.223 1.047-.11.298.207 1.287-.334.197-.15.456.139.439-.375.433-.177.395-.298-.148-.163-.538.015-.518.409-.385-.014-.134-.481.752-.518.657-.049.131-.388-.685-.185-.343-.095-.24.226.146.163-.158.111-.417-.177-.012.355-.056.391.07.197-.123.154.145.205-.276.181-.033-.157.047-.195-.338-.21-.376-.255s-.534-.104-.539.017c-.004.118.101.358.101.358l.451.293.303.094.032.199-.149-.125-.123.152-.126.271-.109-.164-.025-.317-.342-.132-.462-.019-.576-.027-.025.61-.221.205-.544.093-.193.049-.203-.184-.188-.182.111-.354.102-.131.256-.106.443-.02.185-.289-.412-.274.32-.299.486-.116.099-.508.235-.086-.007.154-.119.055.035.099.641-.128.333-.124.055-.447.649-.286-.049-.241-.363-.075-.154-.46-.233.013-.201.225.038.491-.329.558-.271-.011-.007-.314-.4.354.019-.45.075-.41.496-.393.214-.935.316-.222.559.005.238-.165-.1-.399.034-.39.142-.153.051-.295-.307-.071.011-.235.181-.189-.154-.46-.672-.108.049-.195.217-.147.39-.121-.21-.483v-.529l-.345-.036-.26-.229.142-.19.118-.527-.653-.048-.2.109-.707-.543-.215-.384.203-.285.506-.114.146-.27-.377-.231.085-.216.284.17.746.093.286-.381-.043-.375.793-.102s.031.236.09.182c.061-.056-.148.305-.148.305l-.401.398.241.227.071.14.306.092.03.219.429-.121.27-.065s-.082-.813.053-.803c.133.005.678-.109.678-.109l.576.066.234.383.734.035-.091-.655.525-.136.691.111-.595.387-.375.674.281.207.028.257.217-.622-.048-.214.274-.088.132.535.286-.439-.143-.219.277-.168.334.251.402.117.521-.036.399.589-.007.156.459.138.057.495.257-.165.38-.338.341.093.439.57-.111.9.541-.055.038-.468.212-.05.087-.192.176-.112.128-.288.087.693-.198.167-.124.191-.106.292-.392.1-.712.026-.197.525.046.354-.364.398-.069.253-.457.374.045.258.303.131.14.4.172.025.123.283.071.653.227.069.048.238.304.111.177.421-.18.171-.407.019-.765.361-.244-.152-.384-.054-.012.315-.599.011-.547.666-.375.709-.384-.037-.189.387-.624.149.01.277.262.167.387-.022.335-.632.758-.184.201.739-.451.665-.007.593-.215.601-.083.154-.113-.103-.448.135-.491-.239-.158.153-.676-.464Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m37.083 42.068-.183.231.022.393.167.164.159-.129-.04-.435.062-.097-.187-.127ZM39.149 38.146l.169-.328.422.019.029.18s.312-.046.29.011c-.022.062-.046.178-.046.178l-.165.266-.169-.045-.53-.281ZM40.067 35.431l.029-1.137.367-.066.125-.679-.171-.542.365-.415-.209-.581-.452-.236-.657.05-.07-.653-.545-.34.032-.295.305.055-.412-.274.406-.081.06-.549-.546-.28-.13-.655-.599.091-.05-.179.139-.071.074-.429-.451-.297-.034-.592-.692-.464-.093-.574-.222-.187-.251-.071-.268-.484.148-.251-.146-.279-.571-.165.306-.437-.499-.497.006-.135.823.096.088.2.014.65.373.253.533.18.602.814-.325.005-.196.011.417.629.123.299.363.077.063.339-.033.391.285.072.31.465.333.309.298.723.178-.092.701 1.744.375-.276s-.219-.265-.196-.384c.025-.116-.249-.503-.19-.5.057.002.232-.069.232-.069s.278.306.255.385c-.023.076.157.421.157.421l.06.908.152.479-.072.804-.2.245.103.28-.06 1.042-.297.202-.384.87-.179.127Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m39.355 27.844.306.054.179.32-.016.395s-.154.033-.192-.048c-.033-.08-.123-.262-.123-.262s-.208-.067-.186-.144c.022-.078.032-.315.032-.315ZM39.995 28.659l.189.108.128.184-.119.544-.173-.047-.025-.295-.167-.146.167-.348ZM31.476 30.7l.382.057.157-.051.247.049.103.341.697-.561.606-.189s.522.378.58.38c.059.004.367.017.367.017l.962-.017-.708-.563-.443-.018-.139.092.008-.217-.646-.166-.37.1-.089.253-.414.258-.519-.064-.108-.164-.153-.024-.045.195-.213-.027-.028.194-.232.048-.002.077ZM35.91 31.096l.18-.169.384.016.107.183-.219.226-.233.009-.034-.121-.185-.144ZM36.749 31.231l.132-.387.218-.109-.003-.374.158-.151.012-.256-.152-.066.413-.236-.165-.204.395-.22.172.05.07.631-.367.004.085.32-.176.03-.035.412.24-.186.268.012.343.092-.109.35-.731-.09.013.196-.237.128-.544.054ZM32.788 22.064a3.967 3.967 0 0 0-.036.409l.636.955.461.038.129.124h.406l-.328-.467-.342-.115-.322-.585-.456-.197-.012-.157-.136-.005ZM34.561 23.953l-.012.333.222.167.658-.01-.202-.283-.323-.076-.051-.159-.292.028ZM39.128 21.711l-.421-.034-.202-.225-.443.129-.522.076-.075.229-.613.337.008.216.344.297.442.335.073.567.288.51-.323.366.443.285.047.45.443-.146.671.311-.065.345-.179.39.663.908.279-.088.172.19.182-.107.063.415s.039.286.151.307c.112.022.485.022.485.022l-.005.132.511.171s.026.168.041.253c.011.081.205.109.205.109l.346.295.19.507s.269.177.349.179c.082.005.373 0 .373 0l.178-.39.547-.271-.031-.434-.417-.896-1.35-1.916-.256-.476-.904-.953.194-.372-.14-.173-.258-.011s-.113-.452-.111-.5c.004-.051-.473-.686-.473-.686l-.068-.349-.147.042-.151.126-.144-.072-.259-.063-.131-.337ZM37.931 20.226l.586.222.217.383.347.036-.169-.147.021-.528-.147-.183-.751.044-.104.173ZM47.692 38.428s-.319.26-.324.323c0 .057-.011.293-.011.293l.252-.029.139-.132-.056-.455ZM45.613 40.265l-.065.154-.269.009-.007.648.295-.185.106-.192.138-.052.028-.234-.157.053-.069-.201ZM46.15 43.165l-.229-.032-.086.211-.193-.007-.066.23-.159.094.048.259.308-.027.344-.381.033-.347ZM46.726 42.736l-.227-.109-.094.408.187.168.134-.467ZM46.865 42.172l.172.066-.241.226-.056-.084.125-.208ZM28.197 40.665l-.075.041-.045.194.098.037-.105.132-.036.271-.092.166.173-.04.188-.069.075-.04-.094-.097.046-.226-.043-.14.01-.242-.1.013ZM27.994 41.065v.119l-.047.153-.094-.066.005-.137.136-.069ZM33.342 40.231s-.179.188-.103.192c.076.001.186.144.186.144l.289.013.026.317.274-.106.194-.031.207-.404-.2-.205-.504.036-.346-.017-.023.061ZM32.689 39.691l.311.014.377.172-.087.215-.401-.042-.069-.197-.131-.162ZM24.467 34.875l.207.088.12.361-.046.194.171.085.007.787-.35.064-.125-.241.162-.211-.019-.473-.227.346-.55.268.112-.368.296-.144.3-.262-.125-.299-.458-.102.087-.25.438.157ZM29.016 60.816c4.975 2.123 6.931 3.848 6.873 5.037-.036.759-2.064-1.616-3.276-2.45-1.397-1.066-2.85-2.003-4.338-2.293-1.439-.274-12.052 3.956-17.17.279 5.388-.348 12.303-2.967 17.911-.573ZM6.813 25.003c-.011.189-.549.992-.505.922 2.03-3.123 3.046-2.529 5.256-4.436-.36 3.499-4.355 5.69-6.286 7.176-.919-5.187.197-9.712 2.892-13.651-.732 3.896-.933 4.149-1.357 9.989Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M7.6 23.499c.226-3.589 2.605-5.863 5.387-7.349-.807 2.361-2.061 5.467-5.387 7.349ZM4.412 32.17c.711-1.886 2.571-4.12 4.538-5.169-.271 3.674-3.502 6.213-5.209 9.451-1.974-4.639-2.873-10.94-.046-15.444.031 3.53 1.088 8.229.717 11.162Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M4.021 38.721c.628-2.016 1.156-3.843 2.773-5.42 1.077 2.977-.867 6.349-2.139 9.101C1.524 38.887-.55 35.164.379 29.574c1.187 3.134 2.032 6.267 3.642 9.147Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M5.756 46.212c-.043-3.684.321-5.123 1.396-7.31 1.707 3.587.695 7.651.424 11.502C2.751 47.101.55 43.548 0 37.959c2.029 3.13 4.53 5.162 5.756 8.253Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M12.811 56.403c-3.414-.611-7.274-1.75-8.89-5.251l-1.706-4.461c1.891 2.866 3.923 3.245 7.096 6.463-1.141-4.233-.272-5.152-.632-7.951 2.965 2.888 3.055 7.349 4.132 11.2Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M19.276 59.555c-2.874-.174-5.837 1.486-8.44 0-1.527-.877-2.965-2.449-4.042-3.85 1.975 1.312 6.02.742 8.445 2.317-2.314-1.924-1.22-4.645-2.869-7.43-.012-.058-.007-.051-.007-.051 3.893 1.585 3.932 7.852 6.913 9.014ZM30.329 60.816c-4.977 2.123-6.934 3.848-6.875 5.037.037.759 2.063-1.616 3.274-2.45 1.399-1.066 2.852-2.003 4.341-2.293 1.439-.274 12.051 3.956 17.17.279-5.387-.348-12.303-2.967-17.91-.573ZM52.529 25.003c.014.189.552.992.508.922-2.031-3.123-3.047-2.529-5.256-4.436.358 3.499 4.353 5.69 6.287 7.176.916-5.187-.198-9.712-2.892-13.651.727 3.896.929 4.149 1.353 9.989Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M51.746 23.499c-.23-3.589-2.606-5.863-5.388-7.349.807 2.361 2.059 5.467 5.388 7.349ZM54.934 32.17c-.713-1.886-2.573-4.12-4.541-5.169.272 3.674 3.504 6.213 5.209 9.451 1.975-4.639 2.873-10.94.046-15.444-.028 3.53-1.087 8.229-.714 11.162Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M55.324 38.721c-.63-2.016-1.158-3.843-2.776-5.42-1.077 2.977.87 6.349 2.139 9.101 3.135-3.515 5.208-7.238 4.278-12.828-1.187 3.134-2.034 6.267-3.641 9.147Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M53.588 46.212c.041-3.684-.319-5.123-1.397-7.31-1.705 3.587-.691 7.651-.423 11.502 4.826-3.303 7.026-6.856 7.577-12.445-2.034 3.13-4.529 5.162-5.757 8.253Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M46.534 56.403c3.41-.611 7.273-1.75 8.889-5.251l1.706-4.461c-1.89 2.866-3.923 3.245-7.095 6.463 1.142-4.233.27-5.152.631-7.951-2.964 2.888-3.054 7.349-4.131 11.2Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M40.067 59.555c2.873-.174 5.837 1.486 8.443 0 1.526-.877 2.961-2.449 4.038-3.85-1.975 1.312-6.018.742-8.445 2.317 2.318-1.924 1.221-4.645 2.872-7.43l.008-.051c-3.896 1.585-3.935 7.852-6.916 9.014Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M46.43 36.373a16.712 16.712 0 0 0-4.786-11.534l2.582-2.582a20.352 20.352 0 0 1 5.856 14.116H46.43ZM41.644 48.28a16.71 16.71 0 0 0 4.786-11.534h3.652a20.354 20.354 0 0 1-5.856 14.116l-2.582-2.582Zm-11.798 5.05a16.719 16.719 0 0 0 11.535-4.786l2.581 2.582c-3.646 3.58-8.625 5.807-14.116 5.856V53.33Zm-11.907-4.786a16.716 16.716 0 0 0 11.534 4.786v3.652a20.354 20.354 0 0 1-14.116-5.856l2.582-2.582ZM12.89 36.746a16.71 16.71 0 0 0 4.785 11.534l-2.581 2.582a20.359 20.359 0 0 1-5.857-14.116h3.653Zm4.785-11.907a16.711 16.711 0 0 0-4.785 11.534H9.237a20.357 20.357 0 0 1 5.857-14.116l2.581 2.582Zm11.798-5.05a16.72 16.72 0 0 0-11.535 4.786l-2.581-2.582a20.354 20.354 0 0 1 14.116-5.856v3.652Zm11.908 4.786a16.719 16.719 0 0 0-11.535-4.786v-3.652c5.491.049 10.47 2.276 14.116 5.856l-2.581 2.582Zm1.021 11.798a12.707 12.707 0 0 0-3.604-8.688l2.583-2.583a16.343 16.343 0 0 1 4.676 11.271h-3.655Zm-3.604 9.061a12.705 12.705 0 0 0 3.604-8.688h3.655a16.343 16.343 0 0 1-4.676 11.271l-2.583-2.583Zm-8.952 3.868a12.7 12.7 0 0 0 8.688-3.605l2.583 2.583a16.348 16.348 0 0 1-11.271 4.677v-3.655Zm-9.061-3.605a12.701 12.701 0 0 0 8.688 3.605v3.655a16.35 16.35 0 0 1-11.271-4.676l2.583-2.584Zm-3.868-8.951a12.7 12.7 0 0 0 3.605 8.688l-2.584 2.583a16.343 16.343 0 0 1-4.676-11.271h3.655Zm3.605-9.061a12.701 12.701 0 0 0-3.605 8.688h-3.655a16.343 16.343 0 0 1 4.676-11.271l2.584 2.583Zm8.951-3.868a12.701 12.701 0 0 0-8.688 3.605l-2.583-2.583a16.341 16.341 0 0 1 11.271-4.677v3.655Zm9.061 3.605a12.7 12.7 0 0 0-8.688-3.605v-3.655a16.344 16.344 0 0 1 11.271 4.677l-2.583 2.583Zm-.157 8.951a8.691 8.691 0 0 0-2.424-5.843l2.581-2.581a12.328 12.328 0 0 1 3.495 8.424h-3.652Zm-2.424 6.216a8.691 8.691 0 0 0 2.424-5.843h3.652a12.332 12.332 0 0 1-3.495 8.425l-2.581-2.582Zm-6.107 2.688a8.689 8.689 0 0 0 5.843-2.424l2.581 2.581a12.324 12.324 0 0 1-8.424 3.495v-3.652Zm-6.216-2.424a8.691 8.691 0 0 0 5.843 2.424v3.652a12.325 12.325 0 0 1-8.424-3.495l2.581-2.581Zm-2.687-6.107a8.686 8.686 0 0 0 2.424 5.843l-2.582 2.582a12.332 12.332 0 0 1-3.495-8.425h3.653Zm2.424-6.216a8.686 8.686 0 0 0-2.424 5.843H17.29a12.328 12.328 0 0 1 3.495-8.424l2.582 2.581Zm6.106-2.688a8.687 8.687 0 0 0-5.843 2.425l-2.581-2.582a12.33 12.33 0 0 1 8.424-3.495v3.652Zm6.216 2.425a8.685 8.685 0 0 0-5.843-2.425V24.19a12.328 12.328 0 0 1 8.424 3.495l-2.581 2.582Zm-1.337 6.106a4.687 4.687 0 0 0-1.244-2.998l2.581-2.581a8.317 8.317 0 0 1 2.315 5.579h-3.652Zm-1.244 3.371a4.685 4.685 0 0 0 1.244-2.998h3.652a8.317 8.317 0 0 1-2.315 5.579l-2.581-2.581Zm-3.262 1.507a4.676 4.676 0 0 0 2.998-1.244l2.582 2.582a8.32 8.32 0 0 1-5.58 2.315v-3.653Zm-3.37-1.244a4.671 4.671 0 0 0 2.997 1.244v3.653a8.317 8.317 0 0 1-5.579-2.315l2.582-2.582Zm-1.508-3.261a4.68 4.68 0 0 0 1.244 2.998l-2.582 2.581a8.311 8.311 0 0 1-2.314-5.579h3.652Zm1.244-3.371a4.681 4.681 0 0 0-1.244 2.998h-3.652a8.311 8.311 0 0 1 2.314-5.579l2.582 2.581Zm3.261-1.507a4.676 4.676 0 0 0-2.997 1.243l-2.582-2.581a8.317 8.317 0 0 1 5.579-2.315v3.653Zm3.371 1.243a4.68 4.68 0 0 0-2.998-1.243v-3.653a8.321 8.321 0 0 1 5.58 2.315l-2.582 2.581Zm-3.184 7.772a4.328 4.328 0 0 1-4.324-4.323 4.329 4.329 0 0 1 4.324-4.324 4.328 4.328 0 0 1 4.323 4.324 4.328 4.328 0 0 1-4.323 4.323Zm0-25.121c-11.468 0-20.798 9.329-20.798 20.798 0 11.468 9.33 20.798 20.798 20.798 11.467 0 20.797-9.33 20.797-20.798 0-11.469-9.33-20.798-20.797-20.798Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m44.313 15.637-9.945-2.642 1.713-3.349a.185.185 0 0 0-.03-.222.182.182 0 0 0-.221-.029l-3.35 1.713-2.642-9.946a.183.183 0 0 0-.178-.14.186.186 0 0 0-.179.14l-2.642 9.946-3.349-1.713a.182.182 0 0 0-.221.029.185.185 0 0 0-.03.222l1.713 3.349-9.946 2.642a.183.183 0 0 0 0 .356l9.946 2.642-1.713 3.35a.183.183 0 0 0 .251.25l3.349-1.712 2.642 9.945c.021.082.095.14.179.14a.183.183 0 0 0 .178-.14l2.642-9.945 3.35 1.712a.183.183 0 0 0 .251-.25l-1.713-3.35 9.945-2.642a.183.183 0 0 0 0-.356Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="M29.641 30.542a.404.404 0 0 1-.393-.307l-2.428-9.712-3.117 1.781a.403.403 0 0 1-.551-.551l1.781-3.118-9.713-2.428a.403.403 0 0 1 .001-.784l9.712-2.428-1.781-3.117a.404.404 0 0 1 .551-.552l3.117 1.782 2.429-9.713a.403.403 0 0 1 .784.001l2.428 9.712 3.118-1.782a.404.404 0 0 1 .551.551l-1.781 3.118 9.712 2.428a.403.403 0 0 1-.001.784l-9.711 2.428 1.781 3.118a.404.404 0 0 1-.066.487.413.413 0 0 1-.485.064l-3.118-1.781-2.428 9.712a.404.404 0 0 1-.392.307Z" style="fill:none;stroke:#005aaa;stroke-width:.3px" transform="translate(0 -3.704) scale(4.16667)"/><path d="M29.641 30.542a.404.404 0 0 1-.393-.307l-2.428-9.712-3.117 1.781a.403.403 0 0 1-.551-.551l1.781-3.118-9.713-2.428a.403.403 0 0 1 .001-.784l9.712-2.428-1.781-3.117a.404.404 0 0 1 .551-.552l3.117 1.782 2.429-9.713a.403.403 0 0 1 .784.001l2.428 9.712 3.118-1.782a.404.404 0 0 1 .551.551l-1.781 3.118 9.712 2.428a.403.403 0 0 1-.001.784l-9.711 2.428 1.781 3.118a.404.404 0 0 1-.066.487.413.413 0 0 1-.485.064l-3.118-1.781-2.428 9.712a.404.404 0 0 1-.392.307Z" style="fill:none;stroke:#005aaa;stroke-width:.4px" transform="translate(0 -3.704) scale(4.16667)"/><path d="m15.831 15.815 9.718-2.426 4.092 2.426h-13.81ZM43.451 15.815l-9.718 2.426-4.092-2.426h13.81ZM29.641 29.625l-2.426-9.718 2.426-4.092v13.81Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m29.641 2.005 2.425 9.718-2.425 4.092V2.005Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/><path d="m23.886 10.05 3.709 2.145 2.046 3.62-5.755-5.765ZM35.459 21.622l-3.709-2.144-2.109-3.663 5.818 5.807ZM23.887 21.623l2.145-3.709 3.609-2.099-5.754 5.808ZM35.459 10.05l-2.145 3.708-3.673 2.057 5.818-5.765Z" style="fill:#000000;fill-rule:nonzero" transform="translate(0 -3.704) scale(4.16667)"/></svg>
	</xsl:variable>

	<!-- WMO "CONTENTS": bold caps, no rule (WMO-No. 574 style) -->
	<xsl:attribute-set name="toc-title-style">
		<xsl:attribute name="font-weight">bold</xsl:attribute>
		<xsl:attribute name="font-size">16pt</xsl:attribute>
		<xsl:attribute name="color">black</xsl:attribute>
		<xsl:attribute name="margin-top">4pt</xsl:attribute>
		<xsl:attribute name="margin-bottom">7.5pt</xsl:attribute>
		<xsl:attribute name="role">H1</xsl:attribute>
	</xsl:attribute-set>
	<xsl:template name="back-page">
		<fo:page-sequence master-reference="back-page" force-page-count="no-force">
			<fo:flow flow-name="xsl-region-body">
				<fo:block-container absolute-position="absolute" left="0mm" top="0mm" width="210mm" height="297mm" background-color="{$wmo_back_blue}" font-size="0pt" role="SKIP">
					<fo:block font-size="0pt" role="SKIP"><fo:wrapper role="artifact">&#160;</fo:wrapper></fo:block>
				</fo:block-container>
				<!-- Contact block per wmo-backpage.pdf: Univers LT Std,
				     right edge 187mm, first line 223mm; the true Bold
				     face rides the "Univers LT Std 45 Light" fontist
				     family (the 55 family's Bold slot maps to Black). -->
				<fo:block-container absolute-position="absolute" left="60mm" top="221.5mm" width="127mm">
					<fo:block color="white" font-family="Univers LT Std 55" font-size="9.5pt" text-align="right">For more information, please contact:</fo:block>
					<fo:block color="white" font-family="Univers LT Std 45 Light" font-weight="bold" font-size="13pt" text-align="right" margin-top="2.6mm">World Meteorological Organization</fo:block>
					<fo:block color="white" font-family="Univers LT Std 55" font-size="9.5pt" text-align="right" margin-top="2.2mm">7 bis, avenue de la Paix &#8211; P.O. Box 2300 &#8211; CH 1211 Geneva 2 &#8211; Switzerland</fo:block>
					<fo:block color="white" font-family="Univers LT Std 45 Light" font-weight="bold" font-size="9.5pt" text-align="right" margin-top="5mm">Strategic Communications Office</fo:block>
					<fo:block color="white" font-family="Univers LT Std 55" font-size="9.5pt" text-align="right" margin-top="1.6mm">Tel.: +41 (0) 22 730 83 14</fo:block>
					<fo:block color="white" font-family="Univers LT Std 55" font-size="9.5pt" text-align="right">Email: cpa@wmo.int</fo:block>
					<fo:block color="white" font-family="Univers LT Std 45 Light" font-weight="bold" font-size="13pt" text-align="right" margin-top="4.5mm">wmo.int</fo:block>
				</fo:block-container>
				<!-- WWW.WMO.INT reading upward at the right edge -->
				<fo:block-container absolute-position="absolute" left="194mm" top="273mm" width="20mm" height="6mm" reference-orientation="270" font-size="0pt" role="SKIP">
					<fo:block color="white" font-family="Univers LT Std 45 Light" font-weight="bold" font-size="7pt" wrap-option="no-wrap" text-align="end">WWW.WMO.INT</fo:block>
				</fo:block-container>
			</fo:flow>
		</fo:page-sequence>
	</xsl:template>


	<!-- WMO interior heading scale (visual identity B6 + WMO-No. 1332
	     ground truth): all headings Stone Sans 10pt — level 2 bold
	     (chapter voice), level 3 bold, level 4+ bold italic; body
	     Stone Sans Medium 10pt. Replaces the base level sizing. -->
	<!-- the merge appends this body after the base template's content;
	     the base has already computed $level, so nothing is declared here -->
	<xsl:template name="refine_title-style">
		<xsl:choose>
			<xsl:when test="@type = 'floating-title' or @type = 'section-title'">
				<xsl:copy-of select="@id"/>
			</xsl:when>
			<xsl:otherwise>
			</xsl:otherwise>
		</xsl:choose>

		<xsl:attribute name="font-size">10pt</xsl:attribute>
		<xsl:attribute name="font-weight">bold</xsl:attribute>
		<xsl:attribute name="font-family">Stone Sans ITC TT</xsl:attribute>
		<xsl:attribute name="space-before">18pt</xsl:attribute>
		<xsl:attribute name="space-after">6pt</xsl:attribute>
		<!-- the fmt-title depth attributes are unreliable for this
		     document; the structural ancestor count is the truth -->
		<xsl:variable name="wmo_level" select="count(ancestor::mn:clause[not(@type = 'toc')]) + 1"/>
		<xsl:if test="$wmo_level = 2">
			<xsl:attribute name="space-before">24pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$wmo_level &gt;= 4">
			<xsl:attribute name="font-style">italic</xsl:attribute>
		</xsl:if>

		<xsl:if test="../@id = '_document_history' or . = 'Document History'">
			<xsl:attribute name="text-align">center</xsl:attribute>
		</xsl:if>

		<xsl:if test="parent::mn:annex">
			<xsl:variable name="annex_title_styles">
				<styles xsl:use-attribute-sets="annex-title-style"><xsl:call-template name="refine_annex-title-style"/></styles>
			</xsl:variable>
			<xsl:copy-of select="xalan:nodeset($annex_title_styles)/styles/@*"/>
		</xsl:if>

		<xsl:if test="parent::mn:references[not(@normative='true')] and ancestor::mn:bibliography">
			<xsl:variable name="bibliography_title_styles">
				<styles xsl:use-attribute-sets="bibliography-title-style"><xsl:call-template name="refine_bibliography-title-style"/></styles>
			</xsl:variable>
			<xsl:copy-of select="xalan:nodeset($bibliography_title_styles)/styles/@*"/>
		</xsl:if>
		<xsl:attribute name="role">H<xsl:value-of select="$level"/></xsl:attribute>
	</xsl:template> <!-- refine_title-style: WMO interior scale -->

</xsl:stylesheet>

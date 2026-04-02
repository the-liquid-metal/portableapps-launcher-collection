<xsl:if test="breadCrumbs">
	<div id="breadcrumbs">				
		<xsl:variable name="num-breadcrumbs" select="count(breadCrumbs/breadCrumb)"/>
		<xsl:for-each select="breadCrumbs/breadCrumb">
			<xsl:choose>
				<xsl:when test="position()=last() and $num-breadcrumbs&gt;1">
					<xsl:value-of select="@title"/>
				</xsl:when>
				<xsl:otherwise>
					<a href="{.}"><xsl:value-of select="@title"/></a>
					<xsl:if test="$num-breadcrumbs&gt;1"> \ </xsl:if>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</div>
</xsl:if>

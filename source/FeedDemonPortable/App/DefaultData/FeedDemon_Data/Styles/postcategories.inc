<xsl:if test="category and ($NWSP-SHOW-CATEGORIES$!=0)">
	<div class="categories">
		<!-- <strong>$LANG_CONST(S_NewsLblCategories)$: </strong> -->
		<xsl:for-each select="category">
			<xsl:if test="position() &gt; 1">, </xsl:if>
			<a title="$LANG_CONST(S_NewsHintShowCategory)$" href="fdaction:?action=showcategory&amp;category={@catUrlEncode}&amp;feedid={$feedId}"><xsl:value-of select="."/></a>
		</xsl:for-each>
	</div>
</xsl:if>

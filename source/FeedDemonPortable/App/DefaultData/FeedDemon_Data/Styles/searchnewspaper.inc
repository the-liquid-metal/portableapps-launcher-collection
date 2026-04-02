<!-- search newspaper -->
<xsl:if test="($newspaper-type!='search') and ($item-count!=0)">
	<form id="searchform" method="get" action="fdaction:">
		<input type="text" id="searchinput" maxlength="16" name="keyword" value=""  title="$LANG_CONST(S_NewsHintSearchNewspaper)$"/>
		<input type="hidden" name="action" value="searchnewspaper"/>
	</form>
</xsl:if>

<!-- image to display next to newspaper title -->
<xsl:choose>
	<xsl:when test="$newspaper-type='search'">
		<a href="fdaction:?action=searchsubscriptions&amp;showdialog=1" title="$LANG_CONST(S_SearchAgain)$">
			<img id="headerimg" src="$IMAGEDIR$search-lg.png" align="middle" />
		</a>
	</xsl:when>
	<!-- if unread items exist, enable marking newspaper as read -->
	<xsl:when test="$unread-count != 0">
		<a href="fdaction:?action=markallpagesread" title="$LANG_CONST(S_NewsLblMarkAllPagesRead)$">
			<img id="headerimg" src="$IMAGEDIR$newspaper-unread-lg.png" align="middle" />
		</a>
	</xsl:when>
	<!-- no unread items -->
	<xsl:otherwise>
		<img id="headerimg" src="$IMAGEDIR$newspaper-lg.png" align="middle" />
	</xsl:otherwise>
</xsl:choose>


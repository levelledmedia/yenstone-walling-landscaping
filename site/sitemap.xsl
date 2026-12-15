<?xml version="1.0" encoding="UTF-8"?>
<!-- Makes the XML sitemap readable in a browser. Search engines ignore this file. -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:s="http://www.sitemaps.org/schemas/sitemap/0.9">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html><head><meta charset="utf-8"/><title>Sitemap</title>
      <style>body{font:16px/1.6 system-ui,sans-serif;max-width:860px;margin:40px auto;padding:0 20px;color:#0b0c2e}h1{font-size:1.6rem}a{color:#000080}ul{list-style:none;padding-left:22px;border-left:2px solid #d4d8ee}li{margin:6px 0}small{color:#585d80;margin-left:8px}</style></head>
      <body>
        <h1>Yenstone Walling &amp; Landscaping sitemap</h1>
        <xsl:apply-templates select="s:urlset"/>
      </body></html>
  </xsl:template>
  <xsl:template match="s:urlset">
    <p>Every page on the site:</p>
    <ul><xsl:for-each select="s:url"><li><a href="{s:loc}"><xsl:value-of select="s:loc"/></a><small>priority <xsl:value-of select="s:priority"/></small></li></xsl:for-each></ul>
  </xsl:template>
</xsl:stylesheet>

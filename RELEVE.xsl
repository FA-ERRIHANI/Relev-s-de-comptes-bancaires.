<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    
    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8"/>
                <title>Relevé bancaire</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 30px; }
                    table { border-collapse: collapse; }
                    th, td { border: 1px solid #999; padding: 6px 12px; }
                    th { background: #eee; }
                    .montant { text-align: right; }
                </style>
            </head>
            <body>
                <xsl:apply-templates select="releve"/>
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="releve">
        <h2>Relevé de compte</h2>
        <p>RIB : <xsl:value-of select="@RIB"/></p>
        <p>Date du relevé : <xsl:value-of select="dateReleve"/></p>
        <p>Solde : <xsl:value-of select="solde"/></p>
        <xsl:apply-templates select="operations"/>
    </xsl:template>
    
    <xsl:template match="operations">
        <h3>Opérations du <xsl:value-of select="@dateDebut"/> au <xsl:value-of select="@dateFin"/></h3>
        <table>
            <tr><th>Type</th><th>Date</th><th>Description</th><th>Montant</th></tr>
            <xsl:apply-templates select="operation"/>
            <tr>
                <th colspan="3">Total des débits</th>
                <td class="montant"><xsl:value-of select="sum(operation[@type='DEBIT']/@montant)"/></td>
            </tr>
            <tr>
                <th colspan="3">Total des crédits</th>
                <td class="montant"><xsl:value-of select="sum(operation[@type='CREDIT']/@montant)"/></td>
            </tr>
        </table>
    </xsl:template>
    
    <xsl:template match="operation">
        <tr>
            <td><xsl:value-of select="@type"/></td>
            <td><xsl:value-of select="@date"/></td>
            <td><xsl:value-of select="@description"/></td>
            <td class="montant"><xsl:value-of select="@montant"/></td>
        </tr>
    </xsl:template>
</xsl:stylesheet>
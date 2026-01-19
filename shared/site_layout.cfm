<cfinclude template="/shared/site_layout_helper.cfm">

<cfoutput>

<!DOCTYPE html>
<html>
<head>
  <title>#getSiteName()# - Test Site Bindings</title>
  <style>
    a, a:visited {
      color: blue;
    }
  </style>
</head>
<body>
  <h1><span style="color:#getSiteColor()#">#getSiteName()#</span>, on port: <cfoutput>#cgi.SERVER_PORT#</cfoutput>.</h1>

  <div>HTTP Sites:</div>
  <ul>
    <li><a href="http://localhost:#getSetting('SITE_A_PORT', '8080')#">Site A (http://localhost:#getSetting('SITE_A_PORT', '8080')#)</a></li>
    <li><a href="http://localhost:#getSetting('SITE_B_PORT', '8081')#">Site B (http://localhost:#getSetting('SITE_B_PORT', '8081')#)</a></li>
    <li><a href="http://localhost:#getSetting('SITE_C_PORT', '8082')#">Site C (http://localhost:#getSetting('SITE_C_PORT', '8082')#)</a></li>
  </ul>

  <div>HTTPS Sites:</div>
  <ul>
    <li><a href="https://localhost:#getSetting('SITE_A_SSL_PORT', '8443')#">Site A (https://localhost:#getSetting('SITE_A_SSL_PORT', '8443')#)</a></li>
    <li><a href="https://localhost:#getSetting('SITE_B_SSL_PORT', '8444')#">Site B (https://localhost:#getSetting('SITE_B_SSL_PORT', '8444')#)</a></li>
    <li><a href="https://localhost:#getSetting('SITE_C_SSL_PORT', '8445')#">Site C (https://localhost:#getSetting('SITE_C_SSL_PORT', '8445')#)</a></li>
  </ul>
</body>
</html>

</cfoutput>
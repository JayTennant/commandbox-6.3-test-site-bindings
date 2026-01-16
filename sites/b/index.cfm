<html>
<head>
  <title>Site B - Test Site Bindings</title>
  <style>
    a, a:visited {
      color: blue;
    }
  </style>
</head>
<body>
  <h1><span style="color:green">Site B</span>'s index.cfm file, on port: <cfoutput>#cgi.SERVER_PORT#</cfoutput>.</h1>
  <div>HTTP Sites:</div>
  <ul>
    <li><a href="http://localhost:8080">Site A (http://localhost:8080)</a></li>
    <li><a href="http://localhost:8081">Site B (http://localhost:8081)</a></li>
    <li><a href="http://localhost:8082">Site C (http://localhost:8082)</a></li>
  </ul>
  <div>HTTPS Sites:</div>
  <ul>
    <li><a href="https://localhost:8443">Site A (https://localhost:8443)</a></li>
    <li><a href="https://localhost:8444">Site B (https://localhost:8444)</a></li>
    <li><a href="https://localhost:8445">Site C (https://localhost:8445)</a></li>
  </ul>
</body>
</html>
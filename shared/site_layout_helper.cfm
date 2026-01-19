<cfscript>
  string function getSetting( required string envVar, required string defaultValue ) {
    var value = trim( server.system.environment.keyExists( envVar ) ? server.system.environment[ envVar ] : "" );
    if ( len( value ) EQ 0 ) {
      value = defaultValue;
    }
    return value;
  }

  void function setSite( required string siteName, required string color ) {
    request.currentSiteName = siteName;
    request.currentSiteColor = color;
  }

  string function getSiteName() {
    return structKeyExists( request, "currentSiteName" ) ? request.currentSiteName : "Unknown Site";
  }

  string function getSiteColor() {
    return structKeyExists( request, "currentSiteColor" ) ? request.currentSiteColor : "black";
  }
</cfscript>
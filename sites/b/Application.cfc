component {
  this.name = "Application for Site B";
  this.mappings["/shared"] = getDirectoryFromPath( getCurrentTemplatePath() ) & "../../shared/";

  boolean function onRequestStart( string targetPage ) {
    cfinclude( template="/shared/site_layout_helper.cfm" );
    // Set the current site info for Site B
    setSite( "Site B", "green" );
    return true;
  }

  void function onRequest( string targetPage ) {
    cfinclude( template="/shared/site_layout.cfm" );
  }
}
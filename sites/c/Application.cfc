component {
  this.name = "Application for Site C";
  this.mappings["/shared"] = getDirectoryFromPath( getCurrentTemplatePath() ) & "../../shared/";

  boolean function onRequestStart( string targetPage ) {
    cfinclude( template="/shared/site_layout_helper.cfm" );
    // Set the current site info for Site C
    setSite( "Site C", "blue" );
    return true;
  }

  void function onRequest( string targetPage ) {
    cfinclude( template="/shared/site_layout.cfm" );
  }
}
/*	
	Embed Sample SWF.
	Allows the embedding of Flex SWFs into the tutorials with a tiny shell SWF (3kb). 
	
	Version 1.1: 
		* Replaced numeric DIV ids with naming convention based on
		  the name of the SWF.
		* Expects SWFs to be in \swfs folder
		* Expects apploader to be in \swfs folder under parent folder
		  of all samples
	
	Copyright (c) 2006 Aral Balkan. All Rights Reserved.
*/	
function embedSample ( exampleName, width, height, requireVersion )
{
	// DIV name (eg. swfEmbeddingImages)
	var divName = "swf" + exampleName;

	// Create a new SWFObject
	var so = new SWFObject("../swfs/AppLoader.swf", "result" + exampleName, width, height, requireVersion);
	so.addParam("quality", "high");
	so.addVariable("app", "swfs/"+exampleName+".swf");		// SWFs are kept in \swfs folder
		
	// Try and write out the SWFObject
	var success = so.write(divName);

	// If there's a problem in writing the tag, try to give the user more 
	// information (they've probably got the wrong version of the player)
	if ( !success )
	{
		var version = deconcept.SWFObjectUtil.getPlayerVersion();
		if (document.getElementById && (version['major'] > 0)) 
		{
			document.getElementById(sampleName).innerHTML = "<p>This sample requires Flash Player version " + requireVersion + ". You have Flash player "+ version['major'] +"."+ version['minor'] +"."+ version['rev'] +" installed. <a href='http://www.macromedia.com/shockwave/download/index.cgi?P1_Prod_Version=ShockwaveFlash'>Download the latest Flash Player</a> to run the sample.</p>";
		}
	}
}

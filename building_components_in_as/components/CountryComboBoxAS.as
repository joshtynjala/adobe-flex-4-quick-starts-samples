// components/CountryComboBoxAS.as
package components
{
	import flash.events.Event;
	import mx.collections.ArrayList;
	import spark.components.ComboBox;
	
	public class CountryComboBoxAS extends ComboBox
	{
	    private var countryArrayShort:ArrayList = new ArrayList(["US", "UK"]);
	    private var countryArrayLong:ArrayList = new ArrayList(["United States", "United Kingdom"]);
	
	    // Determines display state. The inspectable metadata tag
	    // is used by Flash Builder. 
	    [Inspectable(defaultValue=true)]
	    private var _useShortNames:Boolean = true;
	
		// Implicit setter
	    public function set useShortNames (state:Boolean):void  {
	        // Call method to set the dataProvider based on the name length.
	        _useShortNames = state;
	
	        if (state) 
	        {
	            this.dataProvider = countryArrayShort; 
	        }
	        else 
	        {
	            this.dataProvider = countryArrayLong;
	        }
	        
	        // Dispatch an event when the value changes
	        // (used in data binding.)
	        dispatchEvent(new Event("changeUseShortNames"));
	    }
	    
	    // Allow other components to bind to this property
		[Bindable(event="changeUseShortNames")]
	    public function get useShortNames():Boolean {
	        return _useShortNames;
	    }                
	}
}
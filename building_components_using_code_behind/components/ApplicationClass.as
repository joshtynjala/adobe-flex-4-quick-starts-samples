// components/ApplicationClass.as
package components
{
	import components.AddressForm;
    import components.AddressFormEvent;
	import components.AddressVO;	
	import flash.utils.describeType;
	import mx.controls.Alert;
	import mx.events.FlexEvent;
	import spark.components.Application;
	
	public class ApplicationClass extends Application
	{
		// Components in MXML
		public var addressForm:AddressForm;
		
		public function ApplicationClass() {
			super();
            
			addEventListener (FlexEvent.CREATION_COMPLETE, creationCompleteHandler);
		}
		
		//
		// Event handlers
		//
		private function creationCompleteHandler(event:FlexEvent):void {
			// The custom AddressForm component dispatches a "submit" 
			// event the form is submitted. Listen for this. 
			addressForm.addEventListener(AddressFormEvent.SUBMIT, submitHandler);
		}
		
		private function submitHandler(event:AddressFormEvent):void {
			// Get the value object (data) from the event object
			var data:AddressVO = event.data as AddressVO;
									
			// Compose a string to display the contents of the value object to the user.
			var msg:String = "You submitted the following information: \r";
			
			// Use the new introspection API and E4X to get a list of the properties
			// in the data object and enumerate over them to compose the string.
			var dataProperties:XMLList = describeType(data)..variable;
			
			for each (var i:XML in dataProperties) 
			{
				var propertyName:String = i.@name;
            	msg += i.@name + ": " + data[i.@name] + "\r";
            }

			// Display the contents of the address form to the user.
			Alert.show(msg, "Thank you for submitting the form!");
		}
	}
}
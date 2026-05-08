// components/AddressFormClass.as
package components
{
	import components.CountryComboBoxSimpleMXML;
	import flash.events.MouseEvent;
	import mx.containers.Form;
	import mx.controls.Button;
	import mx.controls.TextInput;
	import mx.events.FlexEvent;
	
	public class AddressFormClass extends Form
	{
		// Components in the MXML must be 
		// declared public. This is a limitation in 
		// the current version of Flex and may change
		// in the future. 
		public var submitButton:Button = new Button();
		public var nameInput:TextInput = new TextInput();
		public var street:TextInput = new TextInput();
		public var city:TextInput = new TextInput();
		public var state:TextInput = new TextInput();
		public var country:CountryComboBoxSimpleMXML = new CountryComboBoxSimpleMXML();
		
		// Constructor
		public function AddressFormClass():void {
            super();
            
			addEventListener(FlexEvent.CREATION_COMPLETE, creationCompleteHandler);
		}
		
		// Creation complete is a good time to add event listeners and 
		// interact with child components.
		private function creationCompleteHandler(event:FlexEvent):void {
			submitButton.addEventListener(MouseEvent.CLICK, submitHandler);
		}
		
		// Gets called when the Submit button is clicked
		private function submitHandler(event:MouseEvent):void {
			// Gather the data for this form
			var addressVO:AddressVO = new AddressVO();
			addressVO.name = nameInput.text;
			addressVO.street = street.text;
			addressVO.city = city.text;
			addressVO.state = state.text;
			addressVO.country = country.selectedItem as String;
						
			var submitEvent:AddressFormEvent = new AddressFormEvent(AddressFormEvent.SUBMIT);
			submitEvent.data = addressVO;
						
			// Dispatch an event to signal that the form has been submitted 
			dispatchEvent(submitEvent);
		}
	}
}
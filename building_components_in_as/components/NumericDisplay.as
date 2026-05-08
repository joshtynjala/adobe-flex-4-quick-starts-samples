// components/NumericDisplay.as
package components
{
	import flash.events.Event;
	import flash.events.MouseEvent;
	import mx.events.FlexEvent;
	import spark.components.Button;
	import spark.components.TextInput;
	import spark.components.TileGroup;
	import spark.components.VGroup;

	public class NumericDisplay extends VGroup
	{
		private var display:TextInput;
        private var buttonsTile:TileGroup = new TileGroup();

		// Expose the _numButtons property to the
		// visual design view in Flex Builder 2. 
		[Inspectable(defaultValue=10)]
		private var _numButtons:uint = 10;

		public function NumericDisplay() {
            super();
			addEventListener(FlexEvent.INITIALIZE, initializeHandler);
		}
		
		// numButtons is a public property that determines the
		// number of buttons that is displayed
		[Bindable(event="numButtonsChange")]
		public function get numButtons ():uint {
			return _numButtons;
		}

		public function set numButtons( value:uint ):void {
			_numButtons = value;
			dispatchEvent(new Event("numButtonsChange"));
		}
		
		// Gets called when the component has been initialized
		private function initializeHandler(event:FlexEvent):void {
			// Display the component
			paint();
		}

		// Add the label of the clicked button to the display
		private function buttonClickHandler(event:MouseEvent):void {
			display.text += (event.target as Button).label;
		}
		
		// Display the component
		private function paint():void {
			// Create the number display
			display = new TextInput();
			display.width=185;
			addElement(display);
            
            buttonsTile.requestedColumnCount = 3;
            addElement(buttonsTile);
		
			// Create the buttons and add them to
			// the container.
			for (var i:uint = 0; i < _numButtons; i++ )
			{
				var currentButton:Button = new Button();
				currentButton.label = i.toString();
				currentButton.addEventListener(MouseEvent.CLICK, buttonClickHandler);
                buttonsTile.addElement(currentButton);
			}
            
		}
	}
}
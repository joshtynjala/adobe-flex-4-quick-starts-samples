// components/AddressFormEvent.as
package components
{
	import flash.events.Event;
	import components.AddressVO;

	public class AddressFormEvent extends Event
	{
		public static const SUBMIT:String = "submit";

		private var _data:AddressVO;

		public function AddressFormEvent( eventName:String ) {
			super ( eventName );
		}
		
		public function set data(value:AddressVO):void {
			_data = value;
		}
		
		public function get data():AddressVO {
			return _data;
		}
	}
}
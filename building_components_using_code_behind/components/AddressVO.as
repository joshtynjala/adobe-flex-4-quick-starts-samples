// components/AddressVO.as
package components
{
	public class AddressVO
	{
		// We are using public properties for the
		// value object to keep this example short. In a
		// real-world application, make these properties
		// private and use implicit accessors to expose them
		// so you can do validation, etc. if necessary. 
		public var name:String;
		public var street:String;
		public var city:String;
		public var state:String;
		public var country:String;
	}
}
package
{
	public class EmployeeModel
	{
		private var _firstName:String = "";
		private var _lastName:String = "";
		private var _department:uint = 0;
		private var _email:String = "";
		
		[Bindable]
		public var modelValid:Boolean = false;
		
		[Bindable]
		public var departments:Array;
		
		public function EmployeeModel()
		{
			departments = 
			[
				"Administration",
				"CEO's Office",
				"Development",
				"Finance",
				"IT",
				"Support"
			];
		}
				
		public function set name(employeeFullName:String):void
		{
			// Split the employee's full name string into 
			// first name and last name strings and store them separately.			
			var nameSpaceIndex:uint = employeeFullName.indexOf(" ");
			
			_firstName = employeeFullName.substring(0, nameSpaceIndex);
			_lastName = employeeFullName.substring(nameSpaceIndex+1);
			
			// Do some simple validation on the model.
			validateModel();
		}
		
		[Bindable]
		public function get department():uint
		{
			return _department;
		}

		public function set department(department:uint):void
		{
			_department = department;
			validateModel();
		}
		
		public function set email(email:String):void
		{
			_email = email;
			validateModel();
		}

		public function get name():String
		{
			return firstName + " " + lastName;
		}
		
		public function get firstName():String
		{
			return _firstName;
		}
		
		public function get lastName():String
		{
			return _lastName;
		}
		

		public function get departmentName():String
		{
			return departments[_department];
		}

		public function get email():String
		{
			return _email;
		}
		
		// Returns a Transfer Object (also known as a Value Object). 
		public function get transferObject():EmployeeTO
		{
			var employeeTO:EmployeeTO = new EmployeeTO();
			employeeTO.firstName = firstName;
			employeeTO.lastName = lastName;
			employeeTO.department = department;
			employeeTO.email = email;
			
			return employeeTO;
		}
				
		// A very simple custom validation method.
		private function validateModel():void
		{
			modelValid =  
				firstName != "" && 
				lastName != "" &&
				email != "" && email.indexOf("@") < email.indexOf(".");
		}
	}
}
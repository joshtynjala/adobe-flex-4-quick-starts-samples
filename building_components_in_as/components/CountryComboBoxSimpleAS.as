// components/CountryComboBoxSimpleAS.as
package components
{
    import mx.collections.ArrayList;
    import spark.components.ComboBox;
    
    public class CountryComboBoxSimpleAS extends ComboBox {
        
        // Constructor
        public function CountryComboBoxSimpleAS():void {
            // Call the constructor of the superclass.
            super();
            
            var myData:ArrayList = new ArrayList(["United States", "United Kingdom"]);
            dataProvider = myData;
        }
    }
}
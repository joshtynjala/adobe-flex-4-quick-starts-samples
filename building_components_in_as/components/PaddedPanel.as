// components/PaddedPanel.as
package components
{
	import spark.components.Panel;

	public class PaddedPanel extends Panel
	{
		public function PaddedPanel()
		{
			// Call the constructor of the superclass.
			super();
			
			// Set the border styles.
			setStyle("borderColor", "blue");
			setStyle("dropShadowVisible", false);
			setStyle("cornerRadius", 20);
		}
	}
}
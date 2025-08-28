on(construct){
   var _SafeStr_6 = 565;
   var _SafeStr_7 = 1;
   backgroundRenderer = "UI_InventoryContainerBackground";
   borderRenderer = "";
   dragAndDrop = true;
   enabled = true;
   highlightFront = true;
   if(dofus.Constants.DOUBLEFRAMERATE)
   {
      highlightRenderer = "UI_InventoryContainerHighlight_DoubleFramerate";
   }
   else
   {
      highlightRenderer = "UI_InventoryContainerHighlight";
   }
   margin = 2;
   showLabel = false;
   styleName = "default";
}

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

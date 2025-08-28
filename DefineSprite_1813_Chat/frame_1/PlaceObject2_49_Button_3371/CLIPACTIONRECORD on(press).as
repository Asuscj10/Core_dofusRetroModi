on(press){
   var _SafeStr_6 = 980;
   var _SafeStr_7 = 1;
   if(_parent.api.ui.getUIComponent("Prestigio") != undefined)
   {
      _parent.api.ui.unloadUIComponent("Prestigio");
   }
   else
   {
      _parent.api.network.send("wv");
   }
}

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

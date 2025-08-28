on(press){
   var _SafeStr_6 = 416;
   var _SafeStr_7 = 1;
   _parent.api.sounds.events.onBannerChatButtonClick();
   if(_parent.api.datacenter.Basics.aks_exchange_echangeType != null)
   {
      _parent.api.network.Exchange.leave();
   }
   else
   {
      _parent.gapi.unloadLastUIAutoHideComponent();
      _parent.api.network.Exchange.request(11,0);
   }
}

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

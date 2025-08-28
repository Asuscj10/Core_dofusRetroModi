var _SafeStr_6 = 167;
var _SafeStr_7 = 1;
var _loc1 = dofus["\r\x14"].gapi.controls.Chat.prototype;
_loc1.useReplacementPanel = function(nReplacementPanel, aArgs)
{
   var _loc4_ = nReplacementPanel == dofus["\r\x14"].gapi.ui.ChatReplacementPanelsManager.NO_REPLACEMENT_PANEL;
   _global.API.kernel.debugConsole2("IS " + _loc4_);
   this._chatFilters._visible = _loc4_;
   this._txtChat._visible = _loc4_;
   var _loc3_ = 0;
   while(_loc3_ < 14)
   {
      this["_btnFilter" + _loc3_]._visible = _loc4_;
      _loc3_ += 1;
   }
   this._mcReplacementPanel._visible = !_loc4_;
   this._mcMiniMapReplacementPanel._visible = nReplacementPanel == dofus["\r\x14"].gapi.ui.ChatReplacementPanelsManager.MINIMAP && (!_loc4_ && !this._replacementPanelsManager.isCurrentReplacementPanelTemporary);
   this._mcReplacementPanelMask._visible = !_loc4_;
   this.addToQueue({object:this._replacementPanelsManager,method:this._replacementPanelsManager.changeReplacementPanel,params:[nReplacementPanel,undefined,aArgs]});
};
_loc1.addListeners = function()
{
   this._btnFilter0.addEventListener("click",this);
   this._btnFilter1.addEventListener("click",this);
   this._btnFilter2.addEventListener("click",this);
   this._btnFilter3.addEventListener("click",this);
   this._btnFilter4.addEventListener("click",this);
   this._btnFilter5.addEventListener("click",this);
   this._btnFilter6.addEventListener("click",this);
   this._btnFilter7.addEventListener("click",this);
   this._btnFilter8.addEventListener("click",this);
   this._btnFilter0.addEventListener("out",this);
   this._btnFilter1.addEventListener("out",this);
   this._btnFilter2.addEventListener("out",this);
   this._btnFilter3.addEventListener("out",this);
   this._btnFilter4.addEventListener("out",this);
   this._btnFilter5.addEventListener("out",this);
   this._btnFilter6.addEventListener("out",this);
   this._btnFilter7.addEventListener("out",this);
   this._btnFilter8.addEventListener("out",this);
   this._btnFilter0.addEventListener("over",this);
   this._btnFilter1.addEventListener("over",this);
   this._btnFilter2.addEventListener("over",this);
   this._btnFilter11.addEventListener("over",this);
   this._btnFilter12.addEventListener("over",this);
   this._btnFilter3.addEventListener("over",this);
   this._btnFilter4.addEventListener("over",this);
   this._btnFilter5.addEventListener("over",this);
   this._btnFilter6.addEventListener("over",this);
   this._btnFilter7.addEventListener("over",this);
   this._btnFilter8.addEventListener("over",this);
   this._btnFilter11.addEventListener("click",this);
   this._btnFilter11.addEventListener("out",this);
   this._btnFilter12.addEventListener("out",this);
   this._btnFilter12.addEventListener("click",this);
   this._btnOpenClose.addEventListener("click",this);
   this._btnSmileys.addEventListener("click",this);
   this._btnSitDown.addEventListener("click",this);
   this._btnOpenClose.addEventListener("over",this);
   this._btnSmileys.addEventListener("over",this);
   this._btnSitDown.addEventListener("over",this);
   this._btnOpenClose.addEventListener("out",this);
   this._btnSmileys.addEventListener("out",this);
   this._btnSitDown.addEventListener("out",this);
   this._sSmileys.addEventListener("selectSmiley",this);
   this._sSmileys.addEventListener("selectEmote",this);
   this._txtChat.addEventListener("href",this);
   this._chatFilters.addEventListener("filterChanged",this);
   var chat = this;
   this._mcReplacementPanelMask.onRelease = function()
   {
      var _loc2_ = {};
      _loc2_.target = this;
      chat.replacementPanelsManager.click(_loc2_);
   };
   var _loc3_ = this._btnFilter0;
   var _loc2_ = 0;
   while(_loc3_ != undefined)
   {
      _loc3_.selected = this.api.datacenter.Basics.chat_type_visible[_loc2_] == true;
      this.api.kernel.ChatManager.setTypeVisible(_loc2_,_loc3_.selected);
      _loc2_ += 1;
      _loc3_ = this["_btnFilter" + _loc2_];
   }
   this.api.kernel.ChatManager.setTypeVisible(1,true);
   this.api.kernel.ChatManager.refresh();
};

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

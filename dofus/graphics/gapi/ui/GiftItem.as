var _SafeStr_6 = 523;
var _SafeStr_7 = 1;
if(!dofus)
{
   _global.dofus = new Object();
}
if(!dofus["\r\x14"])
{
   _global.dofus["\r\x14"] = new Object();
}
if(!dofus["\r\x14"].gapi)
{
   _global.dofus["\r\x14"].gapi = new Object();
}
if(!dofus["\r\x14"].gapi.ui)
{
   _global.dofus["\r\x14"].gapi.ui = new Object();
}
if(!dofus["\r\x14"].gapi.ui.gifts)
{
   _global.dofus["\r\x14"].gapi.ui.gifts = new Object();
}
_global.dofus["\r\x14"].gapi.ui.gifts.GiftItem = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.gifts.GiftItem.prototype = new ank.gapi.core["\x1e\n\f"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.gifts.GiftItem.prototype;
_loc1.__set__list = function(mcList)
{
   this._mcList = mcList;
};
_loc1.setValue = function(bUsed, sSuggested, oItem)
{
   var _loc3_;
   if(bUsed)
   {
      this._oItem = oItem;
      _loc3_ = this._mcList._parent._parent.api;
      this._lblNameGift.text = oItem.items[0].name;
      this._cgLocal.dataProvider = oItem.items;
      this._cgLocal._visible = true;
      this._btnAttribution.enabled = !oItem.forbidPlayerChoice;
      this._btnAttribution.selected = oItem.playerWantsAttribution;
      this._btnAttribution._visible = true;
      this._TxtInfosGift.text = oItem.items[0].basicDescription;
   }
   else if(this._lblNameGift.text != "")
   {
      this._cgLocal._visible = false;
      this._btnAttribution._visible = false;
   }
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.addListener});
};
_loc1.addListener = function()
{
   this._btnAttribution.addEventListener("click",this);
   this._btnAttribution.addEventListener("over",this);
   this._btnAttribution.addEventListener("out",this);
   this._cgLocal.addEventListener("overItem",this);
   this._cgLocal.addEventListener("outItem",this);
   this._cgLocal.addEventListener("selectItem",this);
};
_loc1.selectItem = function(_loc2_)
{
   var _loc2_ = _loc2_.target.contentData;
   this._lblNameGift.text = _loc2_.name;
   this._TxtInfosGift.text = _loc2_.basicDescription;
};
_loc1.init = function()
{
   super.init(false);
   this._btnAttribution._visible = false;
};
_loc1.click = function(_loc2_)
{
   var _loc2_ = this._mcList._parent._parent.api;
   if(_loc2_.target == this._btnAttribution)
   {
      this._oItem.playerWantsAttribution = this._btnAttribution.selected;
      this._oItem.onAttributionStateChanged();
   }
};
_loc1.over = function(_loc2_)
{
   if(_loc2_.target == this._btnAttribution)
   {
      _global.API.ui.showTooltip(_global.API.lang.getText("GIFT_UI_CHECK_TO_ATTRIBUTE"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
   }
};
_loc1.out = function(_loc2_)
{
   if(_loc2_.target == this._btnAttribution)
   {
      _global.API.ui.hideTooltip();
   }
};
_loc1.overItem = function(_loc2_)
{
   var _loc2_ = _loc2_.target;
   var _loc1_ = _loc2_.contentData;
   _loc1_.showStatsTooltip(_loc2_,_loc1_.style);
};
_loc1.outItem = function(_loc2_)
{
   this.gapi.hideTooltip();
};
loc1.addProperty("list",function()
{
}
,_loc1.__set__list);
ASSetPropFlags(_loc1,null,1);

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

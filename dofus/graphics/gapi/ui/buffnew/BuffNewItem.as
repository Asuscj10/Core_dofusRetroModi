var _SafeStr_6 = 894;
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
if(!dofus["\r\x14"].gapi.ui.buffnew)
{
   _global.dofus["\r\x14"].gapi.ui.buffnew = new Object();
}
_global.dofus["\r\x14"].gapi.ui.buffnew.BuffNewItem = function()
{
   super();
};
_global.dofus["\r\x14"].gapi.ui.buffnew.BuffNewItem.prototype = new ank.gapi.core["\x1e\n\f"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.buffnew.BuffNewItem.prototype;
_loc1.__set__list = function(mcList)
{
   this._mcList = mcList;
};
_loc1.setValue = function(bUsed, sSuggested, oItem)
{
   if(bUsed)
   {
      this._oItem = oItem;
      this._lblName.text = oItem.name;
      this._lblTurnos.text = oItem.turnos;
      this._ldritem.contentPath = oItem.item.iconFile;
      this._txtDescription.text = oItem.item.basicDescription;
   }
   else if(this._lblName.text != "")
   {
      this._ldr.contentPath = "";
      this._lblLevel.text = "";
      this._mcSombra._visible = false;
      this._mcF._visible = false;
   }
};
_loc1.descriItem = function(oEvent)
{
   var _loc4_ = oEvent;
   var _loc2_ = -20;
   var _loc1_ = _loc4_.name;
   var _loc5_ = true;
   var _loc3_;
   for(var _loc6_ in _loc4_.effects)
   {
      _loc3_ = _loc4_.effects[_loc6_];
      if(_loc3_.description.length > 0)
      {
         if(_loc5_)
         {
            _loc1_ += "\n";
            _loc2_ -= 10;
            _loc5_ = false;
         }
         _loc1_ = _loc1_ + "\n" + _loc3_.description;
         _loc2_ -= 12;
      }
   }
   return _loc1_;
};
_loc1.addListeners = function()
{
   var ref = this;
   this._bgOver.onRollOver = function()
   {
      ref.over({target:this});
   };
   this._bgOver.onRollOut = function()
   {
      ref.out({target:this});
   };
};
_loc1.over = function()
{
   _global.API.ui.showTooltip(this.descriItem(this._oItem.item),this._bgOver,-20);
};
_loc1.out = function()
{
   _global.API.ui.hideTooltip();
};
_loc1.init = function()
{
   super.init(false);
   this._mcSombra._visible = false;
   this._mcF._visible = false;
   this.addToQueue({object:this,method:this.addListeners});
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

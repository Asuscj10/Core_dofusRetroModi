var _SafeStr_6 = 930;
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
if(!dofus["\r\x14"].gapi.ui.shopfull)
{
   _global.dofus["\r\x14"].gapi.ui.shopfull = new Object();
}
_global.dofus["\r\x14"].gapi.ui.shopfull.ShopItem = function()
{
   super();
};
_global.dofus["\r\x14"].gapi.ui.shopfull.ShopItem.prototype = new dofus["\r\x14"].gapi.core["\x10\x19"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.shopfull.ShopItem.prototype;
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
      if(oItem.logros)
      {
         this._ldr.contentPath = "clips/logros/categories/" + oItem.icon + ".png";
      }
      else if(oItem.buff)
      {
         this._ldr.contentPath = "clips/buff/" + oItem.icon + ".png";
      }
      else
      {
         this._ldr.contentPath = "clips/shop/" + oItem.icon + ".png";
      }
      this._mcF._visible = true;
   }
   else if(this._lblName.text != "")
   {
      this._lblName.text = "";
      this._mcF._visible = false;
      this._ldr.contentPath = "";
      this._mcF._visible = true;
   }
};
_loc1.init = function()
{
   super.init(false);
   this._ldr._visible = false;
   this._mcF._visible = false;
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

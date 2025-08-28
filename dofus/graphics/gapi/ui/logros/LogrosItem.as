var _SafeStr_6 = 118;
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
if(!dofus["\r\x14"].gapi.ui.logros)
{
   _global.dofus["\r\x14"].gapi.ui.logros = new Object();
}
_global.dofus["\r\x14"].gapi.ui.logros.LogrosItem = function()
{
   super();
};
_global.dofus["\r\x14"].gapi.ui.logros.LogrosItem.prototype = new dofus["\r\x14"].gapi.core["\x10\x19"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.logros.LogrosItem.prototype;
_loc1.__set__list = function(mcList)
{
   this._mcList = mcList;
};
_loc1.setValue = function(bUsed, sSuggested, oItem)
{
   var _loc4_;
   if(bUsed)
   {
      _loc4_ = _global.API.lang.getLogroUnico(oItem.id);
      this._oItem = oItem;
      this._ldr.contentPath = dofus.Constants.LOGROS_GFX + oItem.ldr + ".png";
      this._lblName.text = _loc4_.n;
      this._lblDescription.text = _loc4_.d;
      this._lblLevel.text = oItem.level;
      this._ldr._visible = true;
      this._mcBg._visible = true;
      this._mcF._visible = true;
      this._lblLevel._visible = true;
      this._lblName._visible = true;
      this._lblDescription._visible = true;
      this._mcSombra._visible = oItem.completo == true;
   }
   else
   {
      this._ldr._visible = false;
      this._lblLevel._visible = false;
      this._lblName._visible = false;
      this._lblDescription._visible = false;
      this._mcF._visible = false;
      this._mcBg._visible = false;
      this._mcSombra._visible = false;
   }
};
_loc1.init = function()
{
   super.init(false);
   this._mcSombra._visible = false;
   this._mcF._visible = false;
   this._mcBg._visible = false;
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

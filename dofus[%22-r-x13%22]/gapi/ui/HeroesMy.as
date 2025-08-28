var _SafeStr_6 = 900;
var _SafeStr_7 = 1;
_global.dofus["\r\x14"].gapi.ui.HeroesMy = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.HeroesMy.prototype = new dofus["\r\x14"].gapi.core["\x10\x19"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.HeroesMy.prototype;
_loc1.init = function()
{
   super.init(false,"HeroesMy");
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.addListeners});
};
_loc1.addListeners = function()
{
   ank["\x1e\n\x07"]["\t\x17"].addListener(this);
};
ASSetPropFlags(_loc1,null,1);
_global.dofus["\r\x14"].gapi.ui.HeroesMy.CLASS_NAME = "HeroesMy";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

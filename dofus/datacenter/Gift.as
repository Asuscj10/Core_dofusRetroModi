var _SafeStr_6 = 744;
var _SafeStr_7 = 1;
if(!dofus)
{
   _global.dofus = new Object();
}
if(!dofus.datacenter)
{
   _global.dofus.datacenter = new Object();
}
_global.dofus.datacenter.Gift = function(_loc2_, _loc3_)
{
   super();
   this.api = _global.API;
   this._bPlayerWantsAttribution = false;
   eval("\t\x04").events["\x0f\x03"].initialize(this);
};
var _loc1 = _global.dofus.datacenter.Gift.prototype;
_loc1.__get__id = function()
{
   return this["\x18\x05\x1d"];
};
_loc1.__set__id = function(_loc2_)
{
   this["\x18\x05\x1d"] = _loc2_;
};
_loc1.__get__title = function()
{
   return this["\x17\x0f\x15"];
};
_loc1.__set__title = function(_loc2_)
{
   this["\x17\x0f\x15"] = _loc2_;
};
_loc1.__get__items = function()
{
   return this["\x19\r\n"];
};
_loc1.__set__items = function(eaItems)
{
   this["\x19\r\n"] = eaItems;
};
_loc1.__get__type = function()
{
   return this["\x17\x1c\x05"];
};
_loc1.__set__type = function(_loc2_)
{
   this["\x17\x1c\x05"] = _loc2_;
};
_loc1.__get__gfxUrl = function()
{
   return this._sGfxURL;
};
_loc1.__set__gfxUrl = function(sGfxURL)
{
   this._sGfxURL = sGfxURL;
};
_loc1.__get__desc = function()
{
   return this["\x17\x13\x18"];
};
_loc1.__set__desc = function(_loc2_)
{
   this["\x17\x13\x18"] = _loc2_;
};
_loc1.__get__playerWantsAttribution = function()
{
   return this._bPlayerWantsAttribution;
};
_loc1.__set__playerWantsAttribution = function(bPlayerWantsAttribution)
{
   this._bPlayerWantsAttribution = bPlayerWantsAttribution;
};
_loc1.__get__forbidPlayerChoice = function()
{
   return this._bForbidPlayerChoice;
};
_loc1.__set__forbidPlayerChoice = function(bForbidPlayerChoice)
{
   this._bForbidPlayerChoice = bForbidPlayerChoice;
};
_loc1.__get__indexOnGiftsStack = function()
{
   return this._nIndexOnGiftsStack;
};
_loc1.__set__indexOnGiftsStack = function(nIndexOnGiftsStack)
{
   this._nIndexOnGiftsStack = nIndexOnGiftsStack;
};
_loc1.onAttributionStateChanged = function()
{
   _global.API.kernel.debugConsole("giftAttributionStateChanged");
   this.dispatchEvent({type:"giftAttributionStateChanged",currentValue:this._bPlayerWantsAttribution});
};
_loc1.addProperty("forbidPlayerChoice",_loc1.__get__forbidPlayerChoice,_loc1.__set__forbidPlayerChoice);
_loc1.addProperty("playerWantsAttribution",_loc1.__get__playerWantsAttribution,_loc1.__set__playerWantsAttribution);
_loc1.addProperty("title",_loc1.__get__title,_loc1.__set__title);
_loc1.addProperty("indexOnGiftsStack",_loc1.__get__indexOnGiftsStack,_loc1.__set__indexOnGiftsStack);
_loc1.addProperty("gfxUrl",_loc1.__get__gfxUrl,_loc1.__set__gfxUrl);
_loc1.addProperty("items",_loc1.__get__items,_loc1.__set__items);
_loc1.addProperty("type",_loc1.__get__type,_loc1.__set__type);
_loc1.addProperty("id",_loc1.__get__id,_loc1.__set__id);
_loc1.addProperty("desc",_loc1.__get__desc,_loc1.__set__desc);
ASSetPropFlags(_loc1,null,1);

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

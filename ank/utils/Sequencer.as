var _SafeStr_6 = 653;
var _SafeStr_7 = 1;
var _loc1 = ank["\x1e\n\x07"]["\x1e\x12\x14"].prototype;
_loc1.addAction = function(_loc2_, bWaitEnd, mRefObject, fFunction, aParams, nDuration)
{
   var _loc2_ = new Object();
   _loc7.debugId = _loc2_;
   _loc2_.id = this.getActionIndex();
   _loc2_.waitEnd = bWaitEnd;
   _loc2_.object = mRefObject;
   _loc2_.fn = fFunction;
   _loc2_.parameters = aParams;
   _loc2_.duration = nDuration;
   this._aActions.push(_loc2_);
};

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

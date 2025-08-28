var _SafeStr_6 = 163;
var _SafeStr_7 = 1;
this.colorear = function(color)
{
   var _loc2_ = [39168,16776960,16724736,255];
   var _loc3_ = new Color(this._borde);
   _loc3_.setRGB(_loc2_[color]);
   var _loc4_ = new Color(this._contenido);
   _loc4_.setRGB(_loc2_[color]);
   this._contenido._alpha = 40;
};

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

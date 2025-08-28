var _SafeStr_6 = 244;
var _SafeStr_7 = 1;
if(!dofus)
{
   _global.dofus = new Object();
}
if(!dofus.datacenter)
{
   _global.dofus.datacenter = new Object();
}
_global.dofus.datacenter["\x1e\x0b\r"] = function(sID, clipClass, _loc5_, _loc6_, _loc7_, gfxID, isMine)
{
   super();
   this.initialize(sID,clipClass,_loc5_,_loc6_,_loc7_,gfxID,isMine);
};
dofus.datacenter["\x1e\x0b\r"].prototype = new dofus.datacenter["\x1e\x16\x13"]();
var _loc1 = dofus.datacenter["\x1e\x0b\r"].prototype;
_loc1.__set__mine = function(aResistances)
{
   this._bIsMine = bIsMine;
};
_loc1.__get__mine = function()
{
   _global.API.kernel(this._bIsMine + " aca Get");
   return this._bIsMine;
};
_loc1.addProperty("isMine",_loc1.__get__mine,_loc1.__set__mine);
ASSetPropFlags(_loc1,null,1);
_loc1._bIsMine = false;

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

var _SafeStr_6 = 101;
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
if(!dofus["\r\x14"].gapi.ui.dungeonInterface)
{
   _global.dofus["\r\x14"].gapi.ui.dungeonInterface = new Object();
}
_global.dofus["\r\x14"].gapi.ui.dungeonInterface.DungeonLadderItem = function()
{
   super();
};
_global.dofus["\r\x14"].gapi.ui.dungeonInterface.DungeonLadderItem.prototype = new dofus["\r\x14"].gapi.core["\x10\x19"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.dungeonInterface.DungeonLadderItem.prototype;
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
      this._lblTime.text = oItem.time;
      this._lblPos.text = oItem.id;
      this._mcF._visible = true;
   }
   else if(this._lblName.text == "")
   {
      this._lblName.text = "";
      this._lblPos.text = "";
      this._lblTime.text = "";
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

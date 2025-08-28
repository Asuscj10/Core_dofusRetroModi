var _SafeStr_6 = 149;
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
if(!dofus["\r\x14"].gapi.ui.dungeon)
{
   _global.dofus["\r\x14"].gapi.ui.dungeon = new Object();
}
_global.dofus["\r\x14"].gapi.ui.dungeon.DungeonItem = function()
{
   super();
};
_global.dofus["\r\x14"].gapi.ui.dungeon.DungeonItem.prototype = new dofus["\r\x14"].gapi.core["\x10\x19"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.dungeon.DungeonItem.prototype;
_loc1.__set__list = function(mcList)
{
   this._mcList = mcList;
};
_loc1.setValue = function(bUsed, sSuggested, oItem)
{
   if(bUsed)
   {
      this._oItem = oItem;
      this._lblTag.text = "[" + oItem.tag + "]";
      this._lblSize.text = oItem.size + "/8";
      this._lblNivel.text = oItem.nivel;
      this._lblLider.text = oItem.lider;
      this._lblDung.text = oItem.dung;
      this._btnBuy._visible = true;
      this._btnInfo._visible = true;
   }
   else if(this._lblTag.text != "")
   {
      this._lblTag.text = "";
      this._lblSize.text = "";
      this._lblNivel.text = "";
      this._lblLider.text = "";
      this._lblDung.text = "";
      this._btnBuy._visible = false;
      this._btnInfo._visible = false;
   }
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initTexts});
};
_loc1.addListeners = function()
{
   this._btnBuy.addEventListener("click",this);
   this._btnApply.addEventListener("click",this);
   this._btnInfo.addEventListener("over",this);
   this._btnInfo.addEventListener("out",this);
};
_loc1.init = function()
{
   super.init(false);
   this._lblTag.text = "";
   this._lblSize.text = "";
   this._lblNivel.text = "";
   this._lblLider.text = "";
   this._btnInfo._visible = false;
   this._btnBuy._visible = false;
   this._lblDung.text = "";
};
_loc1.click = function(oEvent)
{
   switch(oEvent.target)
   {
      case this._btnBuy:
         api = _global.API;
         api.kernel.GameManager.askPrivateMessage(this._lblLider.text);
         break;
      case this._btnApply:
         api = _global.API;
         api.network.send("wO" + this._lblLider.text + "|" + this._oItem.tag);
      default:
         return;
   }
};
_loc1.over = function(oEvent)
{
   if(oEvent.target._name === "_btnInfo")
   {
      api = _global.API;
      api.ui.showTooltip(this._oItem.info,oEvent.target,-20,{bXLimit:true,bYLimit:false});
   }
};
_loc1.out = function(oEvent)
{
   api = _global.API;
   api.ui.hideTooltip();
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

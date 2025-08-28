var _SafeStr_6 = 768;
var _SafeStr_7 = 1;
_global.dofus["\r\x14"].gapi.ui.ShopCardInventory = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.ShopCardInventory.prototype = new ank.gapi.core["\x1e\n\f"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.ShopCardInventory.prototype;
_loc1.init = function()
{
   super.init(false,"ShopCardInventory");
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initTexts});
   this.addToQueue({object:this,method:this.initData});
};
_loc1.initData = function()
{
   this._ivInventoryViewer.showKamas = false;
   this._ivInventoryViewer.hideNonCardsFilters();
   this._ivInventoryViewer.dataProvider = this.api.datacenter.Player.Inventory;
};
_loc1.addListeners = function()
{
   this._btnCloseInv.addEventListener("click",this);
   this._bgHidder.addEventListener("click",this);
};
_loc1.initTexts = function()
{
   this._winInventory.title = this.api.datacenter.Player.data.name;
};
_loc1.click = function(oEvent)
{
   switch(oEvent.target)
   {
      case this._btnCloseInv:
      case this._bgHidder:
         this.gapi.unloadUIComponent("ShopCardInventory");
      default:
         return;
   }
};
ASSetPropFlags(_loc1,null,1);
_global.dofus["\r\x14"].gapi.ui.ShopCardInventory.CLASS_NAME = "ShopCardInventory";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

var _SafeStr_6 = 597;
var _SafeStr_7 = 1;
_global.dofus["\r\x14"].gapi.ui.BigStoreHistory = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.BigStoreHistory.prototype = new dofus["\r\x14"].gapi.core["\x10\x19"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.BigStoreHistory.prototype;
_loc1.callClose = function()
{
   this.unloadThis();
   return true;
};
_loc1.init = function()
{
   super.init(false,"BigStoreHistory");
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.initListeners});
   this.addToQueue({object:this,method:this.initTexts});
   this.addToQueue({object:this,method:this.initData});
};
_loc1.initListeners = function()
{
   this._btnCancel.addEventListener("click",this);
   this._btnClear.addEventListener("click",this);
};
_loc1.initTexts = function()
{
   this._lblNoResult.text = this.api.lang.getText("NO_SELL_RESULT");
   this._win.title = this.api.lang.getText("SELL_HISTORY_TITLE");
   this._btnClear.label = this.api.lang.getText("CLEAR_HISTORY");
};
_loc1.initData = function()
{
   this._lblNoResult._visible = this._sData == "NADA";
   this._dgList._visible = this._sData !== "NADA";
   var _loc5_ = 0;
   var _loc4_ = this._sData.split("|");
   var _loc6_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc7_ = 0;
   var _loc3_;
   if(_loc4_ != "NADA")
   {
      for(_loc5_ in _loc4_)
      {
         _loc3_ = new Object();
         _loc3_.idItem = _loc4_[_loc5_].split(";")[0];
         _loc3_.price = Number(_loc4_[_loc5_].split(";")[1]);
         _loc7_ += Number(_loc4_[_loc5_].split(";")[1]);
         _loc3_.date = _loc4_[_loc5_].split(";")[2];
         _loc3_.cant = _loc4_[_loc5_].split(";")[3];
         _loc6_.push(_loc3_);
      }
   }
   var _loc8_ = this.getSellTotal(_loc7_);
   if(_global.isNaN(_loc8_))
   {
      _loc8_ = 0;
   }
   this._lblTitle.text = this.api.lang.getText("SELL_TOTAL") + " " + _loc8_ + " kamas";
   this.api.kernel.debug(_loc6_.length);
   this._dgList.dataProvider = _loc6_;
};
_loc1.getSellTotal = function(sData)
{
   return new ank["\x1e\n\x07"]["\x0e\x1c"](sData).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
};
_loc1.click = function(oEvent)
{
   switch(oEvent.target._name)
   {
      case "_btnClear":
         if(this._sTipo == "1")
         {
            this.api.network.send("xV");
         }
         else
         {
            this.api.network.send("xv");
         }
         break;
      case "_btnCancel":
         this.callClose();
      default:
         return;
   }
};
_loc1.__get__data = function()
{
   return this._sData;
};
_loc1.__set__data = function(sData)
{
   this._sData = sData;
};
_loc1.__get__tipo = function()
{
   return this._sTipo;
};
_loc1.__set__tipo = function(sData)
{
   this._sTipo = sData;
};
_loc1.addProperty("data",_loc1.__get__data,_loc1.__set__data);
_loc1.addProperty("tipo",_loc1.__get__tipo,_loc1.__set__tipo);

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

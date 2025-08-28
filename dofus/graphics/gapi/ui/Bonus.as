var _SafeStr_6 = 587;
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
_global.dofus["\r\x14"].gapi.ui.Bonus = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.Bonus.prototype = new ank.gapi.core["\x1e\n\f"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.Bonus.prototype;
_loc1.__set__data = function(sData)
{
   this._sData = sData;
};
_loc1.init = function()
{
   super.init(false,dofus["\r\x14"].gapi.ui.Bonus.CLASS_NAME);
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.initTexts});
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.tipoBonus});
};
_loc1.addListeners = function()
{
   this._btnClose.addEventListener("click",this);
};
_loc1.initTexts = function()
{
   this._dgBonus1.columnsNames = ["",this.api.lang.getText("BONUS_GREMIO")];
   this._dgBonus2.columnsNames = ["",this.api.lang.getText("BONUS_POCIMAS")];
   this._dgBonus3.columnsNames = ["",this.api.lang.getText("BONUS_ABONO")];
   this._btnClose.label = this.api.lang.getText("CLOSE");
   this._winBg.title = this.api.lang.getText("BONUS");
};
_loc1.tipoBonus = function()
{
   var _loc8_ = this._sData.split("|");
   var _loc5_ = 0;
   var _loc7_;
   var _loc6_;
   var _loc3_;
   var _loc4_;
   var _loc2_;
   while(_loc5_ < _loc8_.length)
   {
      if(_loc8_[_loc5_] != "NADA")
      {
         _loc7_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
         _loc6_ = _loc8_[_loc5_].split(";");
         _loc3_ = 0;
         while(_loc3_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc3_].split(",");
            _loc2_ = new Object();
            _loc2_.idBonus = _loc4_[0];
            _loc2_.cantidad = _loc4_[1];
            _loc2_.caracteristica = _loc4_[2];
            _loc7_.push(_loc2_);
            _loc3_ = _loc3_ + 1;
         }
         this["_dgBonus" + (_loc5_ + 1)].dataProvider = _loc7_;
      }
      _loc5_ = _loc5_ + 1;
   }
};
_loc1.click = function(oEvent)
{
   var _loc0_;
   if((_loc0_ = oEvent.target) === this._btnClose)
   {
      this.api.ui.unloadUIComponent("Bonus");
   }
};
_loc1._aBonus = new Array();
_loc1.addProperty("data",function()
{
}
,_loc1.__set__data);
ASSetPropFlags(_loc1,null,1);
_global.dofus["\r\x14"].gapi.ui.Bonus.CLASS_NAME = "Bonus";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

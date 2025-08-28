var _SafeStr_6 = 468;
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
_global.dofus["\r\x14"].gapi.ui.Dungeon = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.Dungeon.prototype = new ank.gapi.core["\x1e\n\f"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.Dungeon.prototype;
_loc1.init = function()
{
   super.init(false,dofus["\r\x14"].gapi.ui.Dungeon.CLASS_NAME);
};
_loc1.__set__Dungeons = function(sData)
{
   this.sDungs = sData;
};
_loc1.callClose = function()
{
   this.api.ui.unloadUIComponent("Dungeon");
   return true;
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initData});
   this.addToQueue({object:this,method:this.initTexts});
};
_loc1.addListeners = function()
{
   this._cbDungeons.addEventListener("itemSelected",this);
   this._btnRegistrar.addEventListener("click",this);
   this._btnClose.addEventListener("click",this);
};
_loc1.initData = function()
{
   var _loc5_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc3_ = 0;
   var _loc4_ = this.sDungs.split(";");
   var _loc2_;
   for(_loc3_ in _loc4_)
   {
      _loc2_ = _loc4_[_loc3_].split(",");
      _loc5_.push({id:_loc2_[0],label:_loc2_[1]});
   }
   _loc5_.push({id:-1,label:"(" + this.api.lang.getText("PLEASE_SELECT") + ")"});
   _loc5_.reverse();
   this._cbDungeons.dataProvider = _loc5_;
   this._cbDungeons.selectedIndex = 0;
   this._cbDungeons1.dataProvider = _loc5_;
   this._cbDungeons1.selectedIndex = 0;
};
_loc1.initTexts = function()
{
   this._winBackground.title = this.api.lang.getText("DUNG_FINDER");
   this._btnRegistrar.label = this.api.lang.getText("REGISTER_GR");
   this._dgGrupos.columnsNames = ["",this.api.lang.getText("TAG"),this.api.lang.getText("SIZE"),this.api.lang.getText("LEVEL"),this.api.lang.getText("LIDER"),this.api.lang.getText("DUNG")];
   this._lblTagName.text = this.api.lang.getText("TAG_NAME");
   this._lblInfo.text = this.api.lang.getText("INFO_TITLE");
   this._txtInfos.text = this.api.lang.getText("INFO_DUNGEON");
};
_loc1.itemSelected = function(oEvent)
{
   this._oTipos = new Object();
   var _loc3_;
   var _loc2_;
   if(oEvent.target.selectedIndex > 0)
   {
      _loc3_ = this._cbDungeons.selectedItem.id;
      this.api.network.send("wo" + _loc3_);
      _loc2_ = new Array();
      _loc2_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
      this._dgGrupos.dataProvider = _loc2_;
   }
};
_loc1.updateList = function(_loc2_)
{
   var _loc6_ = new Array();
   _loc6_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   this.api.kernel.showMessage(undefined,_loc2_,"INFO_CHAT");
   var _loc4_ = _loc2_.split("#");
   var _loc8_ = true;
   var _loc5_ = 0;
   var _loc3_;
   var _loc2_;
   if(_loc2_ !== "")
   {
      for(_loc5_ in _loc4_)
      {
         _loc3_ = _loc4_[_loc5_];
         _loc2_ = new Object();
         _loc2_.tag = _loc3_.split("|")[0];
         _loc2_.size = _loc3_.split("|")[1];
         _loc2_.nivel = _loc3_.split("|")[2];
         _loc2_.lider = _loc3_.split("|")[3];
         _loc2_.dung = _loc3_.split("|")[4];
         _loc2_.info = _loc3_.split("|")[5];
         _loc6_.push(_loc2_);
      }
      this._dgGrupos.dataProvider = _loc6_;
   }
};
_loc1.click = function(_loc2_)
{
   var _loc2_;
   switch(_loc2_.target)
   {
      case this._btnRegistrar:
         _loc2_ = this._cbDungeons1.selectedItem.id;
         this.api.network.send("wN" + this._tiText.text + "|" + _loc2_);
         break;
      case this._btnClose:
         this.callClose();
      default:
         return;
   }
};
_loc1.out = function(_loc2_)
{
   this.gapi.hideTooltip();
};
_loc1.addProperty("dungeons",function()
{
}
,_loc1.__set__Dungeons);
ASSetPropFlags(_loc1,null,1);

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

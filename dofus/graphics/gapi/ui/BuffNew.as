var _SafeStr_6 = 950;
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
_global.dofus["\r\x14"].gapi.ui.BuffNew = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.BuffNew.prototype = new ank.gapi.core["\x1e\n\f"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.BuffNew.prototype;
_loc1.__set__data = function(sData)
{
   this._sData = sData;
};
_loc1.init = function()
{
   super.init(false,dofus["\r\x14"].gapi.ui.BuffNew.CLASS_NAME);
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.initTexts});
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initData});
};
_loc1.addListeners = function()
{
   this._dgBuffs.addEventListener("itemSelected",this);
   this._lstCategories.addEventListener("itemSelected",this);
   this._btnClose.addEventListener("click",this);
};
_loc1.initTexts = function()
{
   this._winBackground.title = this.api.lang.getText("BUFFS_INTERFACE");
   this._lstCategories.columnsNames = ["",this.api.lang.getText("CATEGORIES_BONUS")];
   this._dgBuffs.columnsNames = ["",this.api.lang.getText("OBJETOS_BOOST_OBTENIDOS"),""];
};
_loc1.initData = function()
{
   var _loc6_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   _loc6_.push({id:1,name:this.api.lang.getText("BUFF_AYUDANTE"),buff:true,icon:1});
   _loc6_.push({id:2,name:this.api.lang.getText("BUFF_CANDY"),buff:true,icon:1});
   _loc6_.push({id:3,name:this.api.lang.getText("BUFF_MALDICION"),buff:true,icon:1});
   _loc6_.push({id:4,name:this.api.lang.getText("BUFF_BENCION"),buff:true,icon:1});
   _loc6_.push({id:5,name:this.api.lang.getText("BUFF_SEGUIDOR"),buff:true,icon:1});
   _loc6_.push({id:6,name:this.api.lang.getText("BUFF_GREMIO"),buff:true,icon:1});
   this._lstCategories.dataProvider = _loc6_;
   this._dgBuffs._visible = false;
   var _loc5_ = this._sData.split("|");
   var _loc4_ = 0;
   this._aBuffs = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc3_;
   var _loc2_;
   for(_loc4_ in _loc5_)
   {
      _loc3_ = _loc5_[_loc4_];
      _loc2_ = new Object();
      _loc2_.id = _loc3_.split(",")[0];
      _loc2_.item = new dofus.datacenter["\f\f"](0,Number(_loc3_.split(",")[1]),1,-1,_loc3_.split(",")[3].split("^").join(","));
      _loc2_.turnos = _loc3_.split(",")[2];
      _loc2_.name = _loc2_.item.name;
      this._aBuffs.push(_loc2_);
      _loc4_ = _loc4_ + 1;
   }
};
_loc1.updateData = function()
{
   var _loc4_ = this._lstCategories.selectedItem.id;
   this._dgBuffs.columnsNames = ["",this._lstCategories.selectedItem.name,""];
   var _loc3_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc2_;
   for(var _loc5_ in this._aBuffs)
   {
      _loc2_ = this._aBuffs[_loc5_];
      if(_loc2_.id == _loc4_)
      {
         _loc3_.push(_loc2_);
      }
   }
   if(_loc3_.length > 0)
   {
      this._dgBuffs.dataProvider = _loc3_;
   }
   else
   {
      this._dgBuffs._visible = false;
   }
};
_loc1.itemSelected = function(oEvent)
{
   var _loc2_ = oEvent.target._name;
   var _loc0_;
   if((_loc0_ = _loc2_) === "_lstCategories")
   {
      _loc0_ = _loc0_ = this._lstCategories.selectedItem.id;
      if(_loc0_ !== 0)
      {
         this._dgBuffs._visible = true;
         this.updateData();
      }
      else
      {
         this._dgBuffs._visible = false;
      }
   }
};
_loc1.click = function(oEvent)
{
   if(oEvent.target !== this._btnClose)
   {
   }
   this.api.ui.unloadUIComponent("BuffNew");
   return undefined;
};
_loc1.addProperty("data",function()
{
}
,_loc1.__set__data);
_loc1._aBuffs = new Array();
ASSetPropFlags(_loc1,null,1);
_global.dofus["\r\x14"].gapi.ui.BuffNew.CLASS_NAME = "BuffNew";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

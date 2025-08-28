var _SafeStr_6 = 920;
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
_global.dofus["\r\x14"].gapi.ui.DungeonInterface = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.DungeonInterface.prototype = new ank.gapi.core["\x1e\n\f"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.DungeonInterface.prototype;
_loc1.__set__data = function(sData)
{
   this._sData = sData;
};
_loc1.__set__infoDungeon = function(sData)
{
   this._sInfoDungeon = sData;
};
_loc1.init = function()
{
   super.init(false,dofus["\r\x14"].gapi.ui.DungeonInterface.CLASS_NAME);
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.initTexts});
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initData});
};
_loc1.addListeners = function()
{
   this._btnClose.addEventListener("click",this);
   this._btnJoinKey.addEventListener("click",this);
   this._btnJoinKeyChain.addEventListener("click",this);
   this._btnResetKeyChain.addEventListener("click",this);
   this._btnBack.addEventListener("click",this);
   this._cgLocal.addEventListener("overItem",this);
   this._cgLocal.addEventListener("outItem",this);
   this._cgLocal.dataProvider = new ank["\x1e\n\x07"]["\x0f\x01"]();
};
_loc1.initTexts = function()
{
   this._winBackground.title = this.api.lang.getText("DUNGEONS_INFOS");
   this._btnJoinKey.label = this.api.lang.getText("JOIN_KEY");
   this._btnJoinKeyChain.label = this.api.lang.getText("JOIN_KEY_CHAIN");
   this._btnBack.label = this.api.lang.getText("BACK_DUNGEON");
   this._lblRewards.text = this.api.lang.getText("REWARDS");
   this._lblRanking.text = this.api.lang.getText("LADDER_TIME");
   this._lblInfoDungeon.text = this.api.lang.getText("DUNG_JOIN");
   this._lstRanking.columnsNames = ["",""];
   this._btnResetKeyChain.label = this.api.lang.getText("RESUME_DUNG");
   this._lblKey.text = this.api.lang.getText("KEYS");
   this._lblKeyChain.text = this.api.lang.getText("KEYS_CHAIN");
   this._lblRewardsInfo.text = this.api.lang.getText("REWARDS_INFO");
};
_loc1.initData = function()
{
   this._lblName.text = this._sInfoDungeon.split("@")[0];
   this._lblLevel.text = this.api.lang.getText("LEVEL") + " " + this._sInfoDungeon.split("@")[1];
   this._ldr.contentPath = dofus.Constants.DUNGEON_GFX + this._sData.split("|")[0] + ".png";
   this._lblKeyCant.text = this.api.lang.getText("KEYS") + this._sData.split("|")[3] + "/" + this._sData.split("|")[2];
   this._lblKeyChainCant.text = this.api.lang.getText("KEY_CHAIN") + this._sData.split("|")[4] + "/" + this._sData.split("|")[2];
   var _loc10_ = new _global.palmad.dofus.datacenter.Items(0,this._sData.split("|")[3].split(",")[0],1,-1,-1);
   this._ctr0.contentData = _loc10_;
   var _loc9_ = new _global.palmad.dofus.datacenter.Items(0,this._sData.split("|")[4].split(",")[0],1,-1,-1);
   this._ctr1.contentData = _loc9_;
   var _loc7_ = 0;
   var _loc6_ = this._sData.split("|")[1].split(",");
   var _loc8_;
   var _loc3_;
   var _loc4_;
   var _loc5_;
   if(_loc6_.length > 0)
   {
      _loc8_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
      for(_loc7_ in _loc6_)
      {
         _loc3_ = _loc6_[_loc7_];
         _loc4_ = this.api.lang.getItemStats(_loc3_);
         _loc5_ = new _global.palmad.dofus.datacenter.Items(0,_loc3_,1,-1,_loc4_.split("^").join(","));
         _loc8_.push(_loc5_);
      }
      this._cgLocal.dataProvider = _loc8_;
   }
   if(this._sData.split("|")[5] != "")
   {
      this.prepareRanking(this._sData.split("|")[5]);
   }
};
_loc1.prepareRanking = function(oEvent)
{
   var _loc7_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc6_ = 0;
   var _loc5_ = oEvent.split("#");
   var _loc4_ = 1;
   var _loc3_;
   var _loc2_;
   for(_loc6_ in _loc5_)
   {
      _loc3_ = _loc5_[_loc6_];
      _loc2_ = new Object();
      _loc2_.id = _loc4_;
      _loc2_.name = _loc3_.split(";")[2];
      _loc2_.time = _loc3_.split(";")[5];
      this.api.kernel.debugConsole(_loc2_.name + " " + _loc2_.tiempo);
      _loc7_.push(_loc2_);
      _loc4_ = _loc4_ + 1;
   }
   this._lstRanking.dataProvider = _loc7_;
};
_loc1.descriItem = function(oEvent)
{
   var _loc4_ = oEvent;
   var _loc2_ = -20;
   var _loc1_ = _loc4_.name;
   var _loc5_ = true;
   var _loc3_;
   for(var _loc6_ in _loc4_.effects)
   {
      _loc3_ = _loc4_.effects[_loc6_];
      if(_loc3_.description.length > 0)
      {
         if(_loc5_)
         {
            _loc1_ += "\n";
            _loc2_ -= 10;
            _loc5_ = false;
         }
         _loc1_ = _loc1_ + "\n" + _loc3_.description;
         _loc2_ -= 12;
      }
   }
   return _loc1_;
};
_loc1.outItem = function()
{
   this.api.ui.hideTooltip();
};
_loc1.overItem = function(_loc2_)
{
   var _loc1_ = _loc2_.target.contentData;
   _loc1_.showStatsTooltip(_loc2_.target,_loc2_.target.contentData.style);
};
_loc1.click = function(oEvent)
{
   switch(oEvent.target._name)
   {
      case "_btnBack":
         this.api.network.send("xA");
         break;
      case "_btnClose":
         this.api.ui.unloadUIComponent("DungeonInterface");
         break;
      case "_btnJoinKey":
         this.api.network.send("xC" + this._sData.split("|")[0]);
         break;
      case "_btnJoinKeyChain":
         this.api.network.send("xD" + this._sData.split("|")[0]);
      default:
         return;
   }
};
_loc1.addProperty("data",function()
{
}
,_loc1.__set__data);
_loc1.addProperty("infoDungeon",function()
{
}
,_loc1.__set__infoDungeon);
_loc1._aDungs = new Array();
ASSetPropFlags(_loc1,null,1);
_global.dofus["\r\x14"].gapi.ui.DungeonInterface.CLASS_NAME = "DungeonInterface";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

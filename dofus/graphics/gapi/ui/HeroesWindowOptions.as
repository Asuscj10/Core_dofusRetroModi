var _SafeStr_6 = 411;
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
if(!dofus["\r\x14"].gapi.controls)
{
   _global.dofus["\r\x14"].gapi.controls = new Object();
}
_global.dofus["\r\x14"].gapi.controls.HeroesWindowOptions = function()
{
   super();
};
dofus["\r\x14"].gapi.controls.HeroesWindowOptions.prototype = new dofus["\r\x14"].gapi.core["\x10\x19"]();
var _loc1 = _global.dofus["\r\x14"].gapi.controls.HeroesWindowOptions.prototype;
_loc1.init = function()
{
   super.init(false,dofus["\r\x14"].gapi.controls.HeroesWindowOptions.CLASS_NAME);
};
_loc1.__set__ipDrop = function(sData)
{
   this._sIpdropId = sData;
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initTexts});
   this.addToQueue({object:this,method:this.initData});
};
_loc1.initData = function()
{
   this._eaHeros = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc4_ = this.api.datacenter.Player.getHeroes();
   var _loc3_ = 0;
   this._eaHeros.push({label:this.api.lang.getText("NINGUNO"),id:-1});
   var _loc2_;
   for(_loc3_ in _loc4_)
   {
      _loc2_ = _loc4_[_loc3_];
      if(_loc2_.selected)
      {
         this._eaHeros.push({label:_loc2_.Name,id:_loc2_.ID});
         _loc3_ = _loc3_ + 1;
      }
   }
   this._cbHero.dataProvider = this._eaHeros;
   this.selectHeroIpDrop(heroIdIpDrop);
   if(this.api.kernel.TutorialManager.isTutorialMode)
   {
      this.api.kernel.TutorialManager.onWaitingCase({code:"UI_OPEN",params:["HeroesWindowOption"]});
   }
};
_loc1.selectHeroIpDrop = function(_loc2_)
{
   var _loc3_ = 0;
   var _loc2_ = 0;
   while(_loc2_ < this._eaHeros.length)
   {
      if(_loc2_ == undefined)
      {
         if(this._eaHeros[_loc2_].ipDrop)
         {
            _loc3_ = _loc2_;
            break;
         }
      }
      else if(this._eaHeros[_loc2_].id == _loc2_)
      {
         _loc3_ = _loc2_;
         break;
      }
      _loc2_ += 1;
   }
   this._cbHero.selectedIndex = _loc3_;
};
_loc1.addListeners = function()
{
   this._btnPartyReset.addEventListener("click",this);
   this._btnHeroRestat.addEventListener("click",this);
   this._btnPartyReset.addEventListener("over",this);
   this._btnHeroRestat.addEventListener("over",this);
   this._btnPartyReset.addEventListener("out",this);
   this._btnHeroRestat.addEventListener("out",this);
   this._cbHero.addEventListener("itemSelected",this);
};
_loc1.initTexts = function()
{
   this._lblIpdrop.text = this.api.lang.getText("IP_DROP_HERO");
   this._lblTitle.text = this.api.lang.getText("QUICK_ACTIONS");
   this._lblCopyright.text = this.api.lang.getText("COPYRIGHT");
   this._btnHeroRestat.label = this.api.lang.getText("HEROES_RESTAT");
   this._btnPartyReset.label = this.api.lang.getText("HEROES_PARTY_RESET");
};
_loc1.itemSelected = function(_loc2_)
{
   var _loc2_ = _loc2_.target.selectedItem;
   this.selectHeroIpDrop(_loc2_.id);
   if(_loc2_.id == -1)
   {
      this.api.network.send("AEp");
   }
   else
   {
      this.api.network.send("AEp" + _loc2_.id);
   }
};
_loc1.click = function(oEvent)
{
   switch(oEvent.target._name)
   {
      case "_btnHeroRestat":
         this.api.network.send("AEd");
         break;
      case "_btnPartyReset":
         this.api.network.send("AEd");
      default:
         return;
   }
};
_loc1.over = function(oEvent)
{
};
_loc1.out = function(oEvent)
{
};
_loc1.addProperty("ipDrop",function()
{
}
,_loc1.__set__ipDrop);
_loc1._sIpdropId = -1;
_global.dofus["\r\x14"].gapi.controls.HeroesWindowOptions.CLASS_NAME = "HeroesWindowOptions";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

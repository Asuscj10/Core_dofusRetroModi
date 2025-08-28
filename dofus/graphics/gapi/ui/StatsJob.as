var _SafeStr_6 = 350;
var _SafeStr_7 = 1;
var _loc1 = dofus["\r\x14"].gapi.ui.StatsJob.prototype;
_loc1.__set__heroe = function(eHeroe)
{
   this._eHeroe = eHeroe;
};
_loc1.__get__heroe = function()
{
   return this._eHeroe;
};
_loc1.updateHero = function(_loc2_)
{
   if(this.getCurrentSpriteView().ID == _loc2_.ID)
   {
      return undefined;
   }
   this._eHeroe = _loc2_;
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initData});
   this.addToQueue({object:this,method:this.initTexts});
   this._mcViewersPlacer._visible = false;
   this._btnClosePanel._visible = false;
   this._mcViewersJobs._visible = false;
   this.Oficioback._visible = false;
   this._ctrSpe1._visible = false;
   this._ctrSpe2._visible = false;
   this._ctrSpe0._visible = false;
   this._ctrJob2._visible = false;
   this._ctrJob1._visible = false;
   this._ctrJob0._visible = false;
   this._ctrJob2._visible = false;
   this._ctrJob1._visible = false;
   this._ctrJob0._visible = false;
   this.getCurrentSpriteView().data.addListener(this);
   this.getCurrentSpriteView().addEventListener("levelChanged",this);
   this.getCurrentSpriteView().addEventListener("xpChanged",this);
   this.getCurrentSpriteView().addEventListener("lpChanged",this);
   this.getCurrentSpriteView().addEventListener("lpMaxChanged",this);
   this.getCurrentSpriteView().addEventListener("apChanged",this);
   this.getCurrentSpriteView().addEventListener("mpChanged",this);
   this.getCurrentSpriteView().addEventListener("initiativeChanged",this);
   this.getCurrentSpriteView().addEventListener("discernmentChanged",this);
   this.getCurrentSpriteView().addEventListener("forceXtraChanged",this);
   this.getCurrentSpriteView().addEventListener("vitalityXtraChanged",this);
   this.getCurrentSpriteView().addEventListener("wisdomXtraChanged",this);
   this.getCurrentSpriteView().addEventListener("chanceXtraChanged",this);
   this.getCurrentSpriteView().addEventListener("agilityXtraChanged",this);
   this.getCurrentSpriteView().addEventListener("intelligenceXtraChanged",this);
   this.getCurrentSpriteView().addEventListener("bonusPointsChanged",this);
   this.getCurrentSpriteView().addEventListener("energyChanged",this);
   this.getCurrentSpriteView().addEventListener("energyMaxChanged",this);
   this.getCurrentSpriteView().addEventListener("alignmentChanged",this);
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initData});
   this.addToQueue({object:this,method:this.initTexts});
   this._mcViewersPlacer._visible = false;
   this._btnClosePanel._visible = false;
   this._mcViewersJobs._visible = false;
   this.Oficioback._visible = false;
   this._ctrSpe1._visible = false;
   this._ctrSpe2._visible = false;
   this._ctrSpe0._visible = false;
   this._ctrJob2._visible = false;
   this._ctrJob1._visible = false;
   this._ctrJob0._visible = false;
   this._ctrJob2._visible = false;
   this._ctrJob1._visible = false;
   this._ctrJob0._visible = false;
   this.getCurrentSpriteView().data.addListener(this);
   this.getCurrentSpriteView().addEventListener("levelChanged",this);
   this.getCurrentSpriteView().addEventListener("xpChanged",this);
   this.getCurrentSpriteView().addEventListener("lpChanged",this);
   this.getCurrentSpriteView().addEventListener("lpMaxChanged",this);
   this.getCurrentSpriteView().addEventListener("apChanged",this);
   this.getCurrentSpriteView().addEventListener("mpChanged",this);
   this.getCurrentSpriteView().addEventListener("initiativeChanged",this);
   this.getCurrentSpriteView().addEventListener("discernmentChanged",this);
   this.getCurrentSpriteView().addEventListener("forceXtraChanged",this);
   this.getCurrentSpriteView().addEventListener("vitalityXtraChanged",this);
   this.getCurrentSpriteView().addEventListener("wisdomXtraChanged",this);
   this.getCurrentSpriteView().addEventListener("chanceXtraChanged",this);
   this.getCurrentSpriteView().addEventListener("agilityXtraChanged",this);
   this.getCurrentSpriteView().addEventListener("intelligenceXtraChanged",this);
   this.getCurrentSpriteView().addEventListener("bonusPointsChanged",this);
   this.getCurrentSpriteView().addEventListener("energyChanged",this);
   this.getCurrentSpriteView().addEventListener("energyMaxChanged",this);
   this.getCurrentSpriteView().addEventListener("alignmentChanged",this);
};
_loc1.inicioPanel = function()
{
   panel = false;
   this.Oficioback._visible = false;
   var _loc2_ = 0;
   var _loc3_ = 0;
   var _loc5_;
   while(_loc2_ < 23)
   {
      _loc5_ = this["_ctrJob" + _loc2_];
      _loc5_._visible = false;
      _loc2_ += 1;
   }
   var _loc4_;
   while(_loc3_ < 11)
   {
      _loc4_ = this["_ctrSpe" + _loc3_];
      _loc4_._visible = false;
      _loc3_ += 1;
   }
};
_loc1.addListeners = function()
{
   this._ctrAlignment.addEventListener("click",this);
   this._ctrAlignment.addEventListener("over",this);
   this._ctrAlignment.addEventListener("out",this);
   this._btn10.addEventListener("click",this);
   this._btn10.addEventListener("over",this);
   this._btn10.addEventListener("out",this);
   this._btn11.addEventListener("click",this);
   this._resetar.addEventListener("click",this);
   this._btn11.addEventListener("over",this);
   this._btn11.addEventListener("out",this);
   this._btn12.addEventListener("click",this);
   this._btn12.addEventListener("over",this);
   this._btn12.addEventListener("out",this);
   this._btn13.addEventListener("click",this);
   this._btn13.addEventListener("over",this);
   this._btn13.addEventListener("out",this);
   this._btn14.addEventListener("click",this);
   this._btn14.addEventListener("over",this);
   this._titlesOrnaments.addEventListener("click",this);
   this._btnLockExperience.addEventListener("click",this);
   this._btnLockExperience.addEventListener("over",this);
   this._btnLockExperience.addEventListener("out",this);
   this._btn14.addEventListener("out",this);
   this._btn15.addEventListener("click",this);
   this._btn15.addEventListener("over",this);
   this._btn15.addEventListener("out",this);
   this.api.datacenter.Game.addEventListener("stateChanged",this);
   this._btnClose.addEventListener("click",this);
   this._btnClosePanel.addEventListener("click",this);
   this._oficiosSh.addEventListener("click",this);
   this._oficiosSh.label = this.api.lang.getText("MY_JOBS");
   this._titlesOrnaments.label = this.api.lang.getText("TITLES_ORNAMENTS");
   this._resetar.label = "Resetear";
   this.Oficioback._lblOficiosPrincipales.text = this.api.lang.getText("O_NORMAL");
   this.Oficioback._lblOficiosMagia.text = this.api.lang.getText("O_MAGIA");
   this._mcRandomName.onRelease = function()
   {
      this._parent.click({target:this});
   };
   this._mcRandomName.onRollOver = function()
   {
      this._parent.gapi.showTooltip("Reset Carac",_root._xmouse,_root._ymouse - 20);
   };
   this._mcRandomName.onRollOut = function()
   {
      this._parent.gapi.hideTooltip();
   };
   this._mcMoreStats.onRelease = function()
   {
      this._parent.click({target:this});
   };
   this._mcResetStats.onRelease = function()
   {
      this._parent.click({target:{_name:"_mcResetStats"}});
   };
};
_loc1.over = function(oEvent)
{
   var _loc4_;
   var _loc3_;
   switch(oEvent.target._name)
   {
      case "_btn10":
      case "_btn11":
      case "_btn12":
      case "_btn13":
      case "_btn14":
      case "_btn15":
         _loc4_ = Number(oEvent.target._name.substr(4));
         _loc3_ = this.getBoostCostAndCountForCharacteristic(_loc4_);
         this.gapi.showTooltip(this.api.lang.getText("COST") + " : " + _loc3_.cost + " " + this.api.lang.getText("POUR") + " " + _loc3_.count,oEvent.target,-20);
         return;
      case "_ctrAlignment":
         this.gapi.showTooltip(this.getCurrentSpriteView().alignment.name,oEvent.target,oEvent.target.height + 5);
         return;
      case "_btnLockExperience":
         this.gapi.showTooltip(this.api.lang.getText("LOCK_XP_TOOLTIP"),oEvent.target,20);
         return;
      default:
         this.gapi.showTooltip(oEvent.target.contentData.name,oEvent.target,-20);
         return;
   }
};
_loc1.getCurrentSpriteView = function()
{
   if(this._eHeroe == null)
   {
      return this.api.datacenter.Player;
   }
   return this._eHeroe;
};
_loc1.xpChanged = function(oEvent)
{
   this._pbXP.minimum = this.getCurrentSpriteView().XPlow;
   this._pbXP.maximum = this.getCurrentSpriteView().XPhigh;
   this._pbXP.value = oEvent.value;
   this._mcXP.onRollOver = function()
   {
      this._parent.gapi.showTooltip(new ank["\x1e\n\x07"]["\x0e\x1c"](oEvent.value).addMiddleChar(this._parent.api.lang.getConfigText("THOUSAND_SEPARATOR"),3) + " / " + new ank["\x1e\n\x07"]["\x0e\x1c"](this._parent._pbXP.maximum).addMiddleChar(this._parent.api.lang.getConfigText("THOUSAND_SEPARATOR"),3),this,-10);
   };
   this._mcXP.onRollOut = function()
   {
      this._parent.gapi.hideTooltip();
   };
};
_loc1.forceXtraChanged = function(_loc2_)
{
   this._lblForceValue.text = this.getCurrentSpriteView().Force + (_loc2_.value != 0 ? (_loc2_.value > 0 ? " (+" : " (") + String(_loc2_.value) + ")" : "");
   this.updateCharacteristicButton(10);
};
_loc1.vitalityXtraChanged = function(_loc2_)
{
   this._lblVitalityValue.text = this.getCurrentSpriteView().Vitality + (_loc2_.value != 0 ? (_loc2_.value > 0 ? " (+" : " (") + String(_loc2_.value) + ")" : "");
   this.updateCharacteristicButton(11);
};
_loc1.wisdomXtraChanged = function(_loc2_)
{
   this._lblWisdomValue.text = this.getCurrentSpriteView().Wisdom + (_loc2_.value != 0 ? (_loc2_.value > 0 ? " (+" : " (") + String(_loc2_.value) + ")" : "");
   this.updateCharacteristicButton(12);
};
_loc1.chanceXtraChanged = function(_loc2_)
{
   this._lblChanceValue.text = this.getCurrentSpriteView().Chance + (_loc2_.value != 0 ? (_loc2_.value > 0 ? " (+" : " (") + String(_loc2_.value) + ")" : "");
   this.updateCharacteristicButton(13);
};
_loc1.agilityXtraChanged = function(_loc2_)
{
   this._lblAgilityValue.text = this.getCurrentSpriteView().Agility + (_loc2_.value != 0 ? (_loc2_.value > 0 ? " (+" : " (") + String(_loc2_.value) + ")" : "");
   this.updateCharacteristicButton(14);
};
_loc1.intelligenceXtraChanged = function(_loc2_)
{
   this._lblIntelligenceValue.text = this.getCurrentSpriteView().Intelligence + (_loc2_.value != 0 ? (_loc2_.value > 0 ? " (+" : " (") + String(_loc2_.value) + ")" : "");
   this.updateCharacteristicButton(15);
};
_loc1.updateCharacteristicButton = function(nCharacteristicID)
{
   var _loc3_ = this.getBoostCostAndCountForCharacteristic(nCharacteristicID).cost;
   var _loc2_ = this["_btn" + nCharacteristicID];
   if(_loc3_ <= this.getCurrentSpriteView().BonusPoints)
   {
      _loc2_._visible = true;
   }
   else
   {
      _loc2_._visible = false;
   }
};
_loc1.energyChanged = function(oEvent)
{
   this._mcEnergy.onRollOver = function()
   {
      this._parent.gapi.showTooltip(new ank["\x1e\n\x07"]["\x0e\x1c"](oEvent.value).addMiddleChar(this._parent.api.lang.getConfigText("THOUSAND_SEPARATOR"),3) + " / " + new ank["\x1e\n\x07"]["\x0e\x1c"](Math.max(10000,this._parent._pbEnergy.maximum)).addMiddleChar(this._parent.api.lang.getConfigText("THOUSAND_SEPARATOR"),3),this,-10);
   };
   this._mcEnergy.onRollOut = function()
   {
      this._parent.gapi.hideTooltip();
   };
   this._pbEnergy.maximum = this.getCurrentSpriteView().EnergyMax;
   this._pbEnergy.value = oEvent.value;
};
_loc1.initData = function()
{
   var _loc2_ = this.getCurrentSpriteView();
   this.levelChanged({value:_loc2_.Level});
   this.omega({value:_loc2_.Omega});
   this.xpChanged({value:_loc2_.XP});
   this.lpChanged({value:_loc2_.LP});
   this.lpMaxChanged({value:_loc2_.LPmax});
   this.apChanged({value:_loc2_.AP});
   this.mpChanged({value:_loc2_.MP});
   this.initiativeChanged({value:_loc2_.Initiative});
   this.discernmentChanged({value:_loc2_.Discernment});
   this.forceXtraChanged({value:_loc2_.ForceXtra});
   this.vitalityXtraChanged({value:_loc2_.VitalityXtra});
   this.wisdomXtraChanged({value:_loc2_.WisdomXtra});
   this.chanceXtraChanged({value:_loc2_.ChanceXtra});
   this.agilityXtraChanged({value:_loc2_.AgilityXtra});
   this.intelligenceXtraChanged({value:_loc2_.IntelligenceXtra});
   this.bonusPointsChanged({value:_loc2_.BonusPoints});
   this.energyChanged({value:_loc2_.Energy});
   this.alignmentChanged({alignment:_loc2_.alignment});
   this._lblName.text = this._eHeroe == null ? this.api.datacenter.Player.data.name : this.getCurrentSpriteView().Name;
   this.activateBoostButtons(!this.api.datacenter.Game.isFight);
};
_loc1.showJobs = function()
{
   this.api.kernel.debug("showJobs");
   this.hideAlignment();
   this.hideStats();
   this.hideJob();
   if(this._svJobs == undefined)
   {
      this.api.kernel.debug("attachMovie StatsJobViewer");
      this.attachMovie("StatsJobViewer","_svJobs",this.getNextHighestDepth(),{_x:this._mcViewersJobs._x,_y:this._mcViewersJobs._y,heroe:this.getCurrentSpriteView()});
   }
   else
   {
      this.hideJobs();
   }
};
_loc1.showJob = function(oJob)
{
   this.api.kernel.debug("showJob");
   this.hideAlignment();
   this.hideStats();
   if(oJob == undefined)
   {
      this.hideJob();
      return undefined;
   }
   if(this._jvJob == undefined)
   {
      this.attachMovie("JobViewer","_jvJob",this.getNextHighestDepth(),{_x:this._mcViewersPlacer._x,_y:this._mcViewersPlacer._y});
      this._btnClosePanel._visible = true;
      this._btnClosePanel.swapDepths(this.getNextHighestDepth());
   }
   else if(this._svJobs.currentJob.id == oJob.id)
   {
      this.hideJob();
      return undefined;
   }
   if(!oJob.isLoad)
   {
      oJob.load();
   }
   this._jvJob.job = oJob;
};
_loc1.hideJob = function()
{
   this.api.kernel.debug("hideJob");
   this._jvJob.removeMovieClip();
   this._btnClosePanel._visible = false;
};
_loc1.hideJobs = function()
{
   this.api.kernel.debug("hideJobs");
   this._svJobs.removeMovieClip();
   this.hideJob();
};
_loc1.omega = function(oEvent)
{
   this._lblOmega.text = String(oEvent.value);
};
_loc1.click = function(_loc2_)
{
   var _loc2_;
   var _loc5_;
   var _loc6_;
   var _loc4_;
   switch(_loc2_.target._name)
   {
      case "_mcResetStats":
         this.api.network.send("Apc" + (this._eHeroe == null ? this.api.datacenter.Player.ID : this._eHeroe.ID));
         return;
      case "_titlesOrnaments":
         this.api.network.send("bt");
         return;
      case "_oficiosSh":
         if(!panel)
         {
            panel = true;
            this.showJobs();
            this._oficiosSh.label = this.api.lang.getText("CHARACTERISTICS");
            return;
         }
         panel = false;
         this._oficiosSh.label = this.api.lang.getText("MY_JOBS");
         this.hideJobs();
         return;
         break;
      case "_btnClosePanel":
         this.hideJob();
         this.hideAlignment();
         this.hideStats();
         return;
      case "_ctrAlignment":
         if(this.api.datacenter.Player.data.alignment.index == 0)
         {
            this.api.kernel.showMessage(undefined,this.api.lang.getText("NEED_ALIGNMENT"),"ERROR_BOX");
            return;
         }
         this.showAlignment();
         return;
         break;
      case "_btnClose":
         this.callClose();
         return;
      case "_mcMoreStats":
         this.showStats();
         return;
      case "_btnLockExperience":
         this.api.network.send("Xv" + this._btnLockExperience.selected);
         return;
      case "_btn10":
      case "_btn11":
      case "_btn12":
      case "_btn13":
      case "_btn14":
      case "_btn15":
         this.api.sounds.events.onStatsJobBoostButtonClick();
         _loc2_ = Number(_loc2_.target._name.substr(4));
         if(this.canBoost(_loc2_))
         {
            _loc5_ = this.getBoostCostAndCountForCharacteristic(_loc2_);
            _loc6_ = _loc5_.cost;
            if(Key.isDown(17) || Key.isDown(16))
            {
               this.api.network.send("AB" + (this._eHeroe == null ? this.api.datacenter.Player.ID : this._eHeroe.ID) + ";" + _loc2_ + ";" + 1 * _loc6_);
               return;
            }
            this.api.sounds.events.onStatsJobBoostButtonClick();
            _loc4_ = _loc2_.target._name.substr(4);
            if(this.canBoost(_loc4_))
            {
               this.api.ui.loadUIComponent("BonusStats","BonusStats",{stat:_loc4_,idPlayer:this.getCurrentSpriteView()});
               return;
            }
            return;
         }
         return;
         break;
      default:
         this.showJob(_loc2_.target.contentData);
         return;
   }
};
_loc1.getMaxCapByStats = function(statsID)
{
   var _loc3_ = this.getActualStats(statsID);
   var _loc2_ = 0;
   if(_loc3_ < 50)
   {
      _loc2_ = 50;
   }
   else if(_loc3_ < 100)
   {
      _loc2_ = 100;
   }
   else if(_loc3_ < 150)
   {
      _loc2_ = 150;
   }
   else
   {
      _loc2_ = 250;
   }
   return _loc2_;
};
_loc1.getActualStats = function(statsID)
{
   switch(statsID)
   {
      case 10:
         return this._lblForceValue.text;
      case 11:
         return this._lblVitalityValue.text;
      case 12:
         return this._lblWisdomValue.text;
      case 13:
         return this._lblChanceValue.text;
      case 14:
         return this._lblAgilityValue.text;
      case 15:
         return this._lblIntelligenceValue.text;
      default:
         return 0;
   }
};
_loc1.getStatsCostString = function(oBoost)
{
   return this.api.lang.getText("COST") + " : " + oBoost.cost + " " + this.api.lang.getText("POUR") + " " + oBoost.count;
};
_loc1.canBoost = function(_loc2_)
{
   if(this._eHeroe == null)
   {
      return this.api.datacenter.Player.canBoost(_loc2_);
   }
   var _loc2_ = this.getBoostCostAndCountForCharacteristic(_loc2_).cost;
   if(this._nBonusPoints >= _loc2_)
   {
      return true;
   }
   return false;
};
_loc1.getBoostCostAndCountForCharacteristic = function(_loc2_)
{
   if(this._eHeroe == null)
   {
      return this.api.datacenter.Player.getBoostCostAndCountForCharacteristic(_loc2_);
   }
   var _loc3_ = this.api.lang.getClassText(this._eHeroe.Guild)["b" + _loc2_];
   var _loc7_ = 1;
   var _loc6_ = 1;
   var _loc5_ = 0;
   switch(_loc2_)
   {
      case 10:
         _loc5_ = this._eHeroe.Force;
         break;
      case 11:
         _loc5_ = this._eHeroe.Vitality;
         break;
      case 12:
         _loc5_ = this._eHeroe.Wisdom;
         break;
      case 13:
         _loc5_ = this._eHeroe.Chance;
         break;
      case 14:
         _loc5_ = this._eHeroe.agility;
         break;
      case 15:
         _loc5_ = this._eHeroe.intelligence;
   }
   var _loc2_ = 0;
   var _loc4_;
   while(_loc2_ < _loc3_.length)
   {
      _loc4_ = _loc3_[_loc2_][0];
      if(_loc5_ < _loc4_)
      {
         break;
      }
      _loc7_ = _loc3_[_loc2_][1];
      _loc6_ = _loc3_[_loc2_][2] == undefined ? 1 : _loc3_[_loc2_][2];
      _loc2_ += 1;
   }
   return {cost:_loc7_,count:_loc6_};
};
_loc1.addProperty("heroe",_loc1.__get__heroe,_loc1.__set__heroe);

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

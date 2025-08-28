var _SafeStr_6 = 255;
var _SafeStr_7 = 1;
var _loc1 = dofus["\r\x14"].gapi.ui.Spells.prototype;
_loc1.__set__heroe = function(eHeroe)
{
   this._eHeroe = eHeroe;
};
_loc1.__get__heroe = function()
{
   return this._eHeroe;
};
_loc1.updateHero = function(eHeroe)
{
   if(this._eHeroe == eHeroe)
   {
      return undefined;
   }
   this._eHeroe = eHeroe;
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initData});
   this.addToQueue({object:this,method:this.initTexts});
   this.hideSpellBoostViewer(true);
};
_loc1.initTexts = function()
{
   this._winBackground.title = this.api.lang.getText("YOUR_SPELLS") + " - " + (this._eHeroe == null ? this.api.datacenter.Player.data.name : this.heroe.Name);
   this._dgSpells.columnsNames = [this.api.lang.getText("NAME_BIG"),this.api.lang.getText("LEVEL")];
   this._lblBonusTitle.text = this.api.lang.getText("SPELL_BOOST_POINT");
   this._lblSpellType.text = this.api.lang.getText("SPELL_TYPE");
   var _loc2_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   _loc2_.push({label:this.api.lang.getText("WITHOUT_TYPE_FILTER"),type:-2});
   _loc2_.push({label:this.api.lang.getText("SPELL_TAB_GUILD"),type:0});
   _loc2_.push({label:this.api.lang.getText("SPELL_TAB_WATER"),type:1});
   _loc2_.push({label:this.api.lang.getText("SPELL_TAB_FIRE"),type:2});
   _loc2_.push({label:this.api.lang.getText("SPELL_TAB_EARTH"),type:3});
   _loc2_.push({label:this.api.lang.getText("SPELL_TAB_AIR"),type:4});
   this._cbType.dataProvider = _loc2_;
   this._cbType.selectedIndex = 1;
};
_loc1.addListeners = function()
{
   this._btnClose.addEventListener("click",this);
   this._dgSpells.addEventListener("itemRollOver",this);
   this._dgSpells.addEventListener("itemRollOut",this);
   this._dgSpells.addEventListener("itemDrag",this);
   this._dgSpells.addEventListener("itemSelected",this);
   this._cbType.addEventListener("itemSelected",this);
   this._tiSearch.addEventListener("change",this);
   this._btnSearch.addEventListener("click",this);
   this.getCurrentSpriteView().addEventListener("bonusSpellsChanged",this);
   this.getCurrentSpriteView().Spells.addEventListener("modelChanged",this);
};
_loc1.updateSpells = function()
{
   var _loc9_ = this.getCurrentSpriteView().Spells;
   var _loc4_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc7_;
   for(var _loc11_ in _loc9_)
   {
      _loc7_ = _loc9_[_loc11_];
      if(_loc7_.classID != -1 && (_loc7_.classID == this._nSelectedSpellType || this._nSelectedSpellType == -2))
      {
         _loc4_.push(_loc7_);
      }
   }
   var _loc10_;
   var _loc5_;
   var _loc6_;
   var _loc3_;
   var _loc2_;
   var _loc8_;
   if(this.api.kernel.OptionsManager.getOption("SeeAllSpell") && this.api.datacenter.Basics.canUseSeeAllSpell)
   {
      _loc10_ = this.api.lang.getClassText(this.getCurrentSpriteView().Guild).s;
      _loc5_ = 0;
      while(_loc5_ < _loc10_.length)
      {
         _loc6_ = _loc10_[_loc5_];
         _loc3_ = false;
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length && !_loc3_)
         {
            _loc3_ = _loc4_[_loc2_].ID == _loc6_;
            _loc2_ += 1;
         }
         _loc8_ = new dofus.datacenter["\x1e\x0e\x1c"](_loc6_,1);
         if(!_loc3_ && (_loc8_.classID == this._nSelectedSpellType || this._nSelectedSpellType == -2))
         {
            _loc4_.push(_loc8_);
         }
         _loc5_ += 1;
      }
   }
   _loc4_.sortOn("_minPlayerLevel",Array.NUMERIC);
   this._dataProviderCopy = _loc4_;
   if(this._btnSearch.icon == "UI_MainMenuCross")
   {
      this.searchItem(this._tiSearch.text.toUpperCase(),this._tiSearch);
   }
   else
   {
      this._dgSpells.dataProvider = _loc4_;
   }
};
_loc1.updateBonus = function(_loc2_)
{
   this._lblBonus.text = _loc2_ == undefined ? String(this.getCurrentSpriteView().BonusPointsSpell) : String(_loc2_);
   this.updateSpells();
};
_loc1.click = function(_loc2_)
{
   var _loc3_ = _loc2_.target._name;
   if(_loc3_ == "_btnClose")
   {
      this.callClose();
   }
   else if(_loc3_ == "_btnSearch")
   {
      if(_loc2_.target.icon == "UI_MainMenuCross")
      {
         _loc2_.target.icon = "Loupe";
         this._tiSearch._visible = false;
         this._cbTypes._visible = true;
         if(this._tiSearchFont._visible)
         {
            this._tiSearch.text = "";
            this._tiSearch.setFocus();
         }
         this._tiSearchFont._visible = false;
         this.updateSpells();
      }
      else
      {
         _loc2_.target.icon = "UI_MainMenuCross";
         this._tiSearch._visible = true;
         this._cbTypes._visible = false;
         this._tiSearchFont._visible = true;
      }
   }
};
_loc1.change = function(oEvent)
{
   if(oEvent.target.text.length >= 3)
   {
      this.searchItem(oEvent.target.text.toUpperCase(),oEvent);
   }
   else
   {
      this._dataProviderCopy = null;
      this.updateSpells(true);
   }
};
_loc1.searchItem = function(sText, oEvent)
{
   if(this._dataProviderCopy == null)
   {
      this._dataProviderCopy = this._dgSpells.dataProvider;
   }
   var _loc9_ = sText.split(" ");
   var _loc8_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc5_ = new Object();
   var _loc7_ = 0;
   var _loc2_ = 0;
   var _loc6_;
   var _loc4_;
   var _loc3_;
   while(_loc2_ < this._dataProviderCopy.length)
   {
      _loc6_ = this._dataProviderCopy[_loc2_];
      _loc4_ = this.searchWordsInName(_loc9_,_loc6_.name.toUpperCase(),_loc7_);
      if(_loc4_ != 0)
      {
         _loc3_ = new Object();
         _loc3_.oWords = _loc4_;
         _loc3_.oItem = _loc6_;
         _loc5_[_loc2_] = _loc3_;
         _loc7_ = _loc4_;
      }
      _loc2_ += 1;
   }
   for(var _loc10_ in _loc5_)
   {
      if(_loc5_[_loc10_].oWords >= _loc7_)
      {
         _loc8_.push(_loc5_[_loc10_].oItem);
      }
   }
   this._dgSpells.dataProvider = _loc8_;
   this._lblSearchCount.text = _loc8_.length == 0 ? this.api.lang.getText("NO_BIGSTORE_SEARCH_RESULT") : _loc8_.length + " " + ank["\x1e\n\t"]["\x1e\x16\x1a"].combine(this.api.lang.getText("OBJECTS"),"m",_loc8_ < 2);
   this._btnView.enabled = false;
};
_loc1.searchWordsInName = function(aWords, sName, nMaxWordsCount)
{
   var _loc2_ = 0;
   var _loc1_ = aWords.length;
   var _loc3_;
   while(_loc1_ >= 0)
   {
      _loc3_ = aWords[_loc1_];
      if(sName.indexOf(_loc3_) != -1)
      {
         _loc2_ += 1;
      }
      else if(_loc2_ + _loc1_ < nMaxWordsCount)
      {
         return 0;
      }
      _loc1_ -= 1;
   }
   return _loc2_;
};
_loc1.boostSpell = function(_loc2_)
{
   this.api.sounds.events.onSpellsBoostButtonClick();
   var _loc2_;
   if(this.canBoost(_loc2_) != undefined)
   {
      _loc2_ = new dofus.datacenter["\x1e\x0e\x1c"](_loc2_.ID,_loc2_.level + 1);
      if(this.getCurrentSpriteView().Level < _loc2_.minPlayerLevel)
      {
         this.api.kernel.showMessage(undefined,this.api.lang.getText("LEVEL_NEED_TO_BOOST",[_loc2_.minPlayerLevel]),"ERROR_BOX");
         return false;
      }
      this.hideSpellBoostViewer(true);
      this.api.network.Spells.boost(this.getCurrentSpriteView().ID,_loc2_.ID);
      this._sfivSpellFullInfosViewer.spell = _loc2_;
      return true;
   }
   return false;
};
_loc1.canBoost = function(_loc2_)
{
   if(_loc2_ != undefined)
   {
      if(this.getCostForBoost(_loc2_) > this.getCurrentSpriteView().BonusPointsSpell)
      {
         return false;
      }
      if(_loc2_.level < _loc2_.maxLevel)
      {
         return true;
      }
   }
   return false;
};
_loc1.getCurrentSpriteView = function()
{
   if(this._eHeroe == null)
   {
      return this.api.datacenter.Player;
   }
   return this._eHeroe;
};
_loc1.addProperty("heroe",_loc1.__get__heroe,_loc1.__set__heroe);

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

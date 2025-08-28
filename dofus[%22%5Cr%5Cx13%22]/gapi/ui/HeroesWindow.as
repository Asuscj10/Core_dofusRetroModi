var _SafeStr_6 = 271;
var _SafeStr_7 = 1;
_global.dofus["\r\x14"].gapi.ui.HeroesWindow = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.HeroesWindow.prototype = new dofus["\r\x14"].gapi.core["\x10\x19"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.HeroesWindow.prototype;
_loc1.tabViewer = new ank["\x1e\n\x07"]["\x0f\x01"]();
_loc1.setOptionsValue = function(bOptions)
{
   this._bOptions = bOptions;
   this.resetOptions(true);
   this.decompressOptions();
};
_loc1.init = function()
{
   super.init(false,"HeroesWindow");
};
_loc1.callClose = function()
{
   this.unloadThis();
   return true;
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initTexts});
   this.addToQueue({object:this,method:this.setCurrentTab,params:[dofus["\r\x14"].gapi.ui.HeroesWindow._lastTab]});
};
_loc1.addListeners = function()
{
   this._btnValidate.addEventListener("click",this);
   this._btnCancel.addEventListener("click",this);
   this._btnSave.addEventListener("click",this);
   this._btnSynchro.addEventListener("click",this);
   this._btnSynchro.addEventListener("over",this);
   this._sbOptions.addEventListener("scroll",this);
   this._btnTabTransfer.addEventListener("click",this);
   this._btnTabPreset.addEventListener("click",this);
   this._btnTabHeroes.addEventListener("click",this);
   this._btnTabCreation.addEventListener("click",this);
   this._btnTabOptions.addEventListener("click",this);
   this._btnClose.addEventListener("click",this);
   this._btnCofre.addEventListener("click",this);
   this._btnCofre.addEventListener("over",this);
   this._btnCofre.addEventListener("out",this);
   this._btnAdd.addEventListener("click",this);
   this._btnAdd.addEventListener("over",this);
   this._btnAdd.addEventListener("out",this);
   this._btnClear.addEventListener("click",this);
   this._btnClear.addEventListener("over",this);
   this._btnClear.addEventListener("out",this);
   this.api.datacenter.Player.getHeroes().addEventListener("infoHero",this);
   ank["\x1e\n\x07"]["\t\x17"].addListener(this);
};
_loc1.initTexts = function()
{
   this._window.title = this.api.lang.getText("HEROE_TITLE") + " - " + this.api.datacenter.Player.data.name;
   this._btnSave.label = this.api.lang.getText("SAVE");
   this._winBackground.title = this.api.lang.getText("GESTION_HEROES");
   this._btnTabHeroes.label = this.api.lang.getText("TAB_MY_HEROES");
   this._btnTabCreation.label = this.api.lang.getText("TAB_CREATION_HEROES");
   this._btnTabOptions.label = this.api.lang.getText("TAB_OPTIONS_HEROES");
   this._btnTabTransfer.label = this.api.lang.getText("TAB_TRANSFER_CHARACTER");
   this._btnTabPreset.label = this.api.lang.getText("TAB_PRESET");
   this._taGuildInformations.text = this.api.lang.getText("HEROES_GUIA");
   this._lblTitle.text = this.api.lang.getText("INFO_HERO_LABEL");
   this._btnAdd.label = this.api.lang.getText("CREATE_HEROES");
};
_loc1.initData = function()
{
   this.spriteData = this.api.datacenter.Player.getHeroes();
   var _loc5_ = Number(0);
   var _loc4_ = Number(0);
   var _loc6_ = this.api.datacenter.Player.getHeroes();
   var _loc2_;
   for(var _loc7_ in _loc6_)
   {
      _loc2_ = _loc6_[_loc7_];
      if(_loc2_.ID != this.api.datacenter.Player.ID)
      {
         if(_loc2_.selected)
         {
            _loc5_ += Number(_loc2_.Discernment);
            _loc4_ += Number(_loc2_.Level);
         }
      }
   }
   if(_loc6_.length > 0)
   {
      _loc5_ += Number(this.api.datacenter.Player.Discernment);
      _loc4_ += Number(this.api.datacenter.Player.Level);
   }
   this._txtNivel.text = _loc4_;
   this._txtPP.text = _loc5_;
   if(this.api.kernel.TutorialManager.isTutorialMode)
   {
      this.api.kernel.TutorialManager.onWaitingCase({code:"UI_OPEN",params:["HeroesWindow"]});
   }
   var _loc3_ = 0;
   while(_loc3_ < 32)
   {
      this._mcTabViewer["_itvCharacter" + _loc3_]._visible = false;
      _loc3_ = _loc3_ + 1;
   }
};
_loc1.setCurrentTab = function(sNewTab)
{
   this._mcComboBoxPopup.removeMovieClip();
   this.api.kernel.debug(sNewTab);
   if(sNewTab == undefined || sNewTab == "")
   {
      sNewTab = "Heroes";
   }
   var _loc3_ = this["_btnTab" + this._sCurrentTab];
   var _loc4_ = this["_btnTab" + sNewTab];
   _loc3_.selected = true;
   _loc3_.enabled = true;
   _loc4_.selected = false;
   _loc4_.enabled = false;
   this._sCurrentTab = sNewTab;
   this._sbOptions.scrollPosition = 0;
   this.updateCurrentTabInformations();
};
_loc1.updateCurrentTabInformations = function()
{
   this._mcTabViewer.removeMovieClip();
   var _loc2_ = "";
   switch(this._sCurrentTab)
   {
      case "Heroes":
         _loc2_ = "UI_HeroesMy";
         break;
      case "Creation":
         _loc2_ = "HeroesWindowCreate";
         break;
      case "Options":
         _loc2_ = "HeroesWindowOptions";
         break;
      case "Transfer":
         _loc2_ = "HeroesWindowTransfer";
         break;
      case "Preset":
         _loc2_ = "HeroesWindowPreset";
   }
   this.attachMovie(_loc2_,"_mcTabViewer",this.getNextHighestDepth(),{_x:this._mcPlacer._x,_y:this._mcPlacer._y,ipDrop:2});
   this._mcTabViewer.setMask(this._mcMask);
   this._sbOptions._visible = false;
   var _loc6_;
   var _loc4_;
   var _loc3_;
   var _loc7_;
   var _loc8_;
   var _loc5_;
   if(this._sCurrentTab == "Heroes")
   {
      if(this._mcTabViewer._height > this._mcPlacer._height)
      {
         _loc6_ = 150;
         _loc4_ = 7;
         _loc3_ = 5;
         _loc7_ = this.api.datacenter.Player.getHeroes().length;
         _loc8_ = Math.ceil(_loc7_ / _loc3_);
         _loc5_ = _loc8_ * (_loc6_ + _loc4_);
         this._sbOptions._visible = true;
         this._sbOptions.min = 0;
         this._sbOptions.max = _loc5_ - this._mcPlacer._height;
         this._sbOptions.page = this._sbOptions.max / 2;
      }
      else
      {
         this._sbOptions._visible = false;
      }
      this.addToQueue({object:this,method:this.initData});
      this.addToQueue({object:this,method:this.setHeroesList,params:[this.api.datacenter.Player.getHeroes()]});
      this.addToQueue({object:this,method:this.initTabTexts});
      this.addToQueue({object:this,method:this.addTabListeners});
   }
};
_loc1.updatePresetList = function(sData)
{
   this._mcTabViewer.updateData(sData);
};
_loc1.addTabListeners = function()
{
};
_loc1.setUpTabViewerItvCharacter = function(_loc1_, _loc2_, sLevel)
{
   var _loc5_;
   var _loc4_;
   if(_loc2_ != undefined)
   {
      this._mcTabViewer["_itvCharacter" + _loc1_]._visible = true;
      this._mcTabViewer["_itvCharacter" + _loc1_].data = _loc2_;
      this._mcTabViewer["_itvCharacter" + _loc1_]._svCharacterViewer._visible = true;
      this._mcTabViewer["_itvCharacter" + _loc1_]._lblName._visible = true;
      if(_loc2_.name == this.api.datacenter.Player.data.name)
      {
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnStats._visible = false;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnSpell._visible = false;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnMount._visible = false;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnAutoPass._visible = false;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnInventory._visible = false;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnLogros._visible = false;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnBank._visible = false;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnDelete._visible = false;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnPass._visible = false;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnIpDrop._x = 6.65;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnAutoMount._x = 24.9;
         this._mcTabViewer["_itvCharacter" + _loc1_].chief = true;
         this._mcTabViewer["_itvCharacter" + _loc1_].esvip._x = 115;
         _loc5_ = new Color(this._mcTabViewer["_itvCharacter" + _loc1_]._mcBoundBox);
         _loc5_.setRGB(15969598);
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnAutoMount.onRelease = function()
         {
            ref.click({target:this});
         };
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnIpDrop.onRelease = function()
         {
            ref.click({target:this});
         };
         if(_loc2_.ipDrop)
         {
            this._mcTabViewer["_itvCharacter" + _loc1_]._btnIpDrop._ok._visible = true;
         }
         else
         {
            this._mcTabViewer["_itvCharacter" + _loc1_]._btnIpDrop._ok._visible = false;
         }
         if(_loc2_.autoMount)
         {
            this._mcTabViewer["_itvCharacter" + _loc1_]._btnAutoMount._ok._visible = true;
         }
         else
         {
            this._mcTabViewer["_itvCharacter" + _loc1_]._btnAutoMount._ok._visible = false;
         }
      }
      else
      {
         if(_loc2_.autoPass)
         {
            this._mcTabViewer["_itvCharacter" + _loc1_]._btnPass._ok._visible = true;
         }
         else
         {
            this._mcTabViewer["_itvCharacter" + _loc1_]._btnPass._ok._visible = false;
         }
         if(_loc2_.ipDrop)
         {
            this._mcTabViewer["_itvCharacter" + _loc1_]._btnIpDrop._ok._visible = true;
         }
         else
         {
            this._mcTabViewer["_itvCharacter" + _loc1_]._btnIpDrop._ok._visible = false;
         }
         if(_loc2_.autoMount)
         {
            this._mcTabViewer["_itvCharacter" + _loc1_]._btnAutoMount._ok._visible = true;
         }
         else
         {
            this._mcTabViewer["_itvCharacter" + _loc1_]._btnAutoMount._ok._visible = false;
         }
         this._mcTabViewer["_itvCharacter" + _loc1_].chief = false;
         _loc5_ = new Color(this._mcTabViewer["_itvCharacter" + _loc1_]._mcBoundBox);
         _loc5_.setRGB(5327420);
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnRemove._visible = true;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnRemove.selected = _loc2_.selected;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnRemove.addEventListener("click",this);
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnRemove.addEventListener("over",this);
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnRemove.addEventListener("out",this);
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnDelete.addEventListener("click",this);
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnDelete.addEventListener("over",this);
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnDelete.addEventListener("out",this);
         var ref = this;
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnStats.onRelease = function()
         {
            ref.click({target:this});
         };
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnSpell.onRelease = function()
         {
            ref.click({target:this});
         };
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnMount.onRelease = function()
         {
            ref.click({target:this});
         };
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnInventory.onRelease = function()
         {
            ref.click({target:this});
         };
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnBank.onRelease = function()
         {
            ref.click({target:this});
         };
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnLogros.onRelease = function()
         {
            ref.click({target:this});
         };
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnAutoPass.onRelease = function()
         {
            ref.click({target:this});
         };
         this._mcTabViewer["_itvCharacter" + _loc1_].esvip.onRelease = function()
         {
            ref.click({target:this});
         };
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnPass.onRelease = function()
         {
            ref.click({target:this});
         };
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnIpDrop.onRelease = function()
         {
            ref.click({target:this});
         };
         this._mcTabViewer["_itvCharacter" + _loc1_]._btnAutoMount.onRelease = function()
         {
            ref.click({target:this});
         };
      }
      if(_loc1_ == 0)
      {
         this._mcTabViewer["_itvCharacter" + _loc1_]._lblName.text = _loc2_.name + " - Lv." + sLevel;
         _loc4_ = new ank.battlefield.datacenter["\x1e\x0e\x10"]("viewer",ank.battlefield.mc["\x1e\x0e\x10"],_loc2_.gfxFile,undefined,5);
      }
      else
      {
         _loc4_ = new ank.battlefield.datacenter["\x1e\x0e\x10"]("viewer",ank.battlefield.mc["\x1e\x0e\x10"],dofus.Constants.CLIPS_PERSOS_PATH + (_loc2_.Guild + "" + _loc2_.Sex) + ".swf",undefined,5);
         this._mcTabViewer["_itvCharacter" + _loc1_]._lblName.text = _loc2_.Name + " - Lv." + sLevel;
      }
      _loc4_.color1 = _loc2_.color1;
      _loc4_.color2 = _loc2_.color2;
      _loc4_.color3 = _loc2_.color3;
      _loc4_.accessories = _loc2_.accessories;
      this._mcTabViewer["_itvCharacter" + _loc1_]._svCharacterViewer.spriteData = _loc4_;
   }
   else
   {
      this._mcTabViewer["_itvCharacter" + _loc1_].chief = undefined;
      this._mcTabViewer["_itvCharacter" + _loc1_].data = undefined;
      this._mcTabViewer["_itvCharacter" + _loc1_]._lblName._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnRemove._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnChief._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnInventory._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnBank._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnLogros._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnSpell._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnMount._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnPass._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnStats._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnAutoPass._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnIpDrop._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnAutoMount._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnMount._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnSuccess._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._btnDelete._visible = false;
      this._mcTabViewer["_itvCharacter" + _loc1_]._svCharacterViewer._ldrSpriteA.contentPath = undefined;
      this._mcTabViewer["_itvCharacter" + _loc1_]._svCharacterViewer._ldrSpriteB.contentPath = undefined;
   }
};
_loc1.infoHero = function()
{
   this.setHeroesList();
};
_loc1.setHeroesList = function(_loc0_)
{
   this._sSpriteData = _loc0_;
   var _loc4_ = 1;
   if(this._sSpriteData.length > 0 && this._mcTabViewer._itvCharacter0.data == undefined)
   {
      this.setUpTabViewerItvCharacter(0,this.api.datacenter.Player.data,this.api.datacenter.Player.Level);
   }
   var _loc3_ = 0;
   var _loc2_;
   while(_loc3_ < 31)
   {
      _loc2_ = this._sSpriteData[_loc3_];
      _loc3_ += 1;
      if(_loc2_.ID != this.api.datacenter.Player.ID)
      {
         if(_loc2_ != undefined)
         {
            this.setUpTabViewerItvCharacter(_loc4_,_loc2_,_loc2_.Level);
            _loc4_ += 1;
         }
      }
   }
};
_loc1.sortHeroes = function(sField)
{
   this._sSpriteData.bubbleSortOn(sField,Array.DESCENDING | Array.NUMERIC);
   this.api.datacenter.Player.getHeroes().bubbleSortOn(sField,Array.DESCENDING | Array.NUMERIC);
   this.setHeroesList(this._sSpriteData);
   this.api.kernel.OptionsManager.setOption("HeroesSortField",sField);
};
_loc1.over = function(oEvent)
{
   switch(oEvent.target._name)
   {
      case "_btnCofre":
         this.gapi.showTooltip(this.api.lang.getText("COFRE_HERO"),oEvent.target,20);
         break;
      case "_btnAdd":
         this.gapi.showTooltip(this.api.lang.getText("CREATE_HERO"),oEvent.target,20);
         break;
      case "_btnClear":
         this.gapi.showTooltip(this.api.lang.getText("CLEAR_HERO"),oEvent.target,20);
         break;
      case "_btnRemove":
         this.gapi.showTooltip(this.api.lang.getText("ADD_REMOVE_HERO"),oEvent.target,20);
         break;
      case "_btnDelete":
         this.gapi.showTooltip(this.api.lang.getText("OPTION_DELETE_HERO"),oEvent.target,20);
      default:
         return;
   }
};
_loc1.out = function(oEvent)
{
   this.gapi.hideTooltip();
};
_loc1.click = function(oEvent)
{
   var _loc4_;
   switch(oEvent.target._name)
   {
      case "_btnFilter":
         _loc4_ = this.api.ui.createPopupMenu();
         _loc4_.addItem(this.api.lang.getText("HEROES_SORT_BY_DISCERNMENT"),this,this.sortHeroes,["Discernment"]);
         _loc4_.addItem(this.api.lang.getText("HEROES_SORT_BY_NIVEL"),this,this.sortHeroes,["Level"]);
         _loc4_.addItem(this.api.lang.getText("HEROES_SORT_BY_INITIATIVE"),this,this.sortHeroes,["Initiative"]);
         _loc4_.addItem(this.api.lang.getText("HEROES_SORT_BY_PODS"),this,this.sortHeroes,["currentWeight"]);
         _loc4_.show(_root._xmouse,_root._ymouse);
         break;
      case "_btnClose":
         this.api.ui.unloadUIComponent("HeroesWindow");
         break;
      case "_btnRemove":
         this.api.network.send("AEb" + oEvent.target._parent.data.ID + "|" + oEvent.target.selected);
         oEvent.target._parent.data.selected = oEvent.target.selected;
         break;
      case "_btnStats":
         this.api.network.send("AEs" + oEvent.target._parent.data.ID);
         break;
      case "_btnIpDrop":
         this.api.network.send("AEd" + oEvent.target._parent.data.ID);
         break;
      case "_btnCofre":
         this.api.network.send("AEt" + this.api.datacenter.Player.ID);
         break;
      case "_btnMount":
         this.api.network.send("AEm" + oEvent.target._parent.data.ID);
         break;
      case "_btnSpell":
         this.api.network.send("AEh" + oEvent.target._parent.data.ID);
         break;
      case "_btnAutoPass":
         this.api.network.send("AEP" + oEvent.target._parent.data.ID);
         break;
      case "_btnDelete":
         this.api.kernel.showMessage(this.api.lang.getText("DELETE_WORD"),this.api.lang.getText("DO_U_DELETE_A",[oEvent.target._parent.data.name]),"CAUTION_YESNO",{name:"Delete",listener:this,params:{index:oEvent.target._parent.data.ID}});
         break;
      case "esvip":
         this.api.network.Account.setCurrentHeroOverView(oEvent.target._parent.data.ID);
         break;
      case "_btnInventory":
         this.api.kernel.debugAstra(oEvent.target._parent.data.ID);
         this.api.network.send("AEI" + oEvent.target._parent.data.ID);
         break;
      case "_btnLogros":
         this.api.kernel.debugAstra(oEvent.target._parent.data.ID);
         this.api.network.send("wCN;" + oEvent.target._parent.data.ID);
         break;
      case "_btnBank":
         this.api.kernel.debugAstra(oEvent.target._parent.data.ID);
         this.api.network.send("AEt" + oEvent.target._parent.data.ID);
         break;
      case "_btnTabCreation":
         if(this.api.kernel.TutorialManager.isTutorialMode)
         {
            this.api.kernel.TutorialManager.onWaitingCase({code:"UI_CONTAINER_SELECT",params:[oEvent.target._name]});
         }
         this.setCurrentTab("Creation");
         break;
      case "_btnClear":
         this.api.network.send("AEd");
         break;
      case "_btnAdd":
         this.api.ui.loadUIComponent("CreateCharacter","CreateCharacter",{isHeroCreation:true},{bUltimateOnTop:true});
         break;
      case "_btnTabOptions":
         this.setCurrentTab("Options");
         break;
      case "_btnTabTransfer":
         this.setCurrentTab("Transfer");
         break;
      case "_btnTabPreset":
         this.setCurrentTab("Preset");
         break;
      case "_btnTabHeroes":
         this.setCurrentTab("Heroes");
      default:
         return;
   }
};
_loc1.yes = function(_loc2_)
{
   var _loc0_;
   if((_loc0_ = _loc2_.target._name) === "AskYesNoDelete")
   {
      this.api.network.send("AED" + _loc2_.params.index);
   }
};
_loc1.scroll = function(oEvent)
{
   this._mcTabViewer._y = this._mcPlacer._y - this._sbOptions.scrollPosition;
};
_loc1.onMouseWheel = function(nDelta, mc)
{
   if(String(mc._target).indexOf(this._target) != -1 && this._sbOptions._visible)
   {
      this._sbOptions.scrollPosition -= nDelta > 0 ? dofus["\r\x14"].gapi.ui.HeroesWindow.SCROLL_BY : - dofus["\r\x14"].gapi.ui.HeroesWindow.SCROLL_BY;
   }
};
_loc1.modelChanged = function(oEvent)
{
   this.spriteData = this.api.datacenter.Player.getHeroes();
};
ASSetPropFlags(_loc1,null,1);
dofus["\r\x14"].gapi.ui.HeroesWindow.SCROLL_BY = 20;
dofus["\r\x14"].gapi.ui.HeroesWindow._lastTab = "Heroes";
dofus["\r\x14"].gapi.ui.HeroesWindow.heroesList = [null,null,null,null,null,null,null,null];
_global.dofus["\r\x14"].gapi.ui.HeroesWindow.CLASS_NAME = "HeroesWindow";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

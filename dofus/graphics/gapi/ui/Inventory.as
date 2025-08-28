var _SafeStr_6 = 265;
var _SafeStr_7 = 1;
var _loc1 = _global.dofus["\r\x14"].gapi.ui.Inventory.prototype;
_loc1.__set__heroe = function(eHeroe)
{
   this._eHeroe = eHeroe;
};
_loc1.__get__heroe = function()
{
   return this._eHeroe;
};
_loc1.init = function()
{
   super.init(false,dofus["\r\x14"].gapi.ui.Inventory.CLASS_NAME);
   this.gapi.getUIComponent("Banner").shortcuts.setCurrentTab("Items");
   this.showCharacterPreview(this.api.kernel.OptionsManager.getOption("CharacterPreview"));
   this.showLivingItems(false);
   this.activaeliminar = false;
   this._windowInventoryRapidStuff._visible = false;
   this._tiSearch._visible = false;
   this._tiSearchFont._visible = false;
   this._btnQuitSearch._visible = false;
};
_loc1.createChildren = function()
{
   this._winBg.onRelease = function()
   {
   };
   this._winBg.useHandCursor = false;
   this._winLivingItems.onRelease = function()
   {
   };
   this._winLivingItems.useHandCursor = false;
   this.addToQueue({object:this,method:this.hideEpisodicContent});
   this.addToQueue({object:this,method:this.initFilter});
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initData});
   this.hideItemViewer(true);
   this.hideItemSetViewer(true);
   this._ctrShield = this._ctr15;
   this._ctrWeapon = this._ctr1;
   this._ctrMount = this._ctr16;
   this._mcTwoHandedLink._visible = false;
   this._mcTwoHandedLink.stop();
   this._mcTwoHandedCrossLeft._visible = false;
   this._mcTwoHandedCrossRight._visible = false;
   Mouse.addListener(this);
   this.getCurrentSpriteViewInstance().addEventListener("kamaChanged",this);
   this.getCurrentSpriteViewInstance().addEventListener("OgrineChanged",this);
   this.getCurrentSpriteViewInstance().addEventListener("mountChanged",this);
   this.getCurrentSpriteViewInstance().addEventListener("nameChanged",this);
   this.addToQueue({object:this,method:this.kamaChanged,params:[{value:this.getCurrentSpriteViewInstance().Kama}]});
   this.addToQueue({object:this,method:this.OgrineChanged,params:[{value:this.getCurrentSpriteViewInstance().Ogrine}]});
   this.addToQueue({object:this,method:this.mountChanged});
   this.addToQueue({object:this,method:this.initTexts});
};
_loc1.OgrineChanged = function(_loc2_)
{
   this._lblOgrina.text = new ank["\x1e\n\x07"]["\x0e\x1c"](_loc2_.value).addMiddleChar(this.api.lang.getConfigText("THOUSAND_SEPARATOR"),3);
};
_loc1.getFreeSlot = function(_loc2_)
{
   var _loc3_ = _loc2_.superType;
   _loc2_ = 0;
   while(_loc2_ < dofus["\r\x14"].gapi.ui.Inventory.CONTAINER_BY_TYPE["type" + _loc3_].length)
   {
      if(dofus["\r\x14"].gapi.ui.Inventory.CONTAINER_BY_TYPE["type" + _loc3_][_loc2_] != "_ctr16")
      {
         if(this[dofus["\r\x14"].gapi.ui.Inventory.CONTAINER_BY_TYPE["type" + _loc3_][_loc2_]].contentData == undefined)
         {
            return this[dofus["\r\x14"].gapi.ui.Inventory.CONTAINER_BY_TYPE["type" + _loc3_][_loc2_]];
         }
      }
      _loc2_ += 1;
   }
   return undefined;
};
_loc1.showCustomSet = function(_loc2_)
{
   this._cbTypes._visible = !_loc2_;
   this._cgGrid._visible = !_loc2_;
   if(_loc2_)
   {
      this.attachMovie("UI_CustomSet","_icsCustomSet",this.getNextHighestDepth(),{_x:581,_y:147});
   }
   else
   {
      this._icsCustomSet.removeMovieClip();
   }
};
_loc1.dropDownItem = function()
{
   if(!this.getCurrentSpriteViewInstance().checkCanMoveItem())
   {
      return undefined;
   }
   var _loc2_ = this.gapi.getCursor();
   if(!_loc2_.canDrop)
   {
      this.gapi.loadUIComponent("AskOk","AskOkCantDrop",{title:this.api.lang.getText("IMPOSSIBLE"),text:this.api.lang.getText("CANT_DROP_ITEM")});
      return undefined;
   }
   this.gapi.removeCursor();
   var _loc3_;
   if(_loc2_.Quantity > 1)
   {
      _loc3_ = this.gapi.loadUIComponent("PopupQuantity","PopupQuantity",{value:1,max:_loc2_.Quantity,params:{type:"drop",item:_loc2_}});
      _loc3_.addEventListener("validate",this);
   }
   else if(this.api.kernel.OptionsManager.getOption("ConfirmDropItem"))
   {
      this.api.kernel.showMessage(undefined,this.api.lang.getText("CONFIRM_DROP_ITEM"),"CAUTION_YESNO",{name:"ConfirmDropOne",params:{item:_loc2_},listener:this});
   }
   else
   {
      this.api.network.Items.drop(_loc2_.ID,1,this.getCurrentSpriteViewId());
   }
};
_loc1.dblClickItem = function(_loc2_)
{
   if(!this.getCurrentSpriteViewInstance().checkCanMoveItem())
   {
      return undefined;
   }
   var _loc3_ = _loc2_.target.contentData;
   if(_loc3_ == undefined)
   {
      return undefined;
   }
   var _loc7_;
   var _loc5_;
   var _loc8_;
   var _loc11_;
   var _loc6_;
   var _loc9_;
   var _loc4_;
   if(_loc3_.position == -1)
   {
      if(_loc3_.canUse && this.getCurrentSpriteViewInstance().canUseObject)
      {
         if(Key.isDown(17))
         {
            _loc7_ = this.api.ui;
            _loc5_ = "POPUP_QUANTITY_BATCH_USE_ITEM_DESCRIPTION";
            _loc8_ = _loc3_.name;
            _loc11_ = [function(_loc2_, _loc3, _loc4_)
            {
               return String(_loc4_);
            },_loc8_];
            _loc6_ = _loc3_.Quantity;
            _loc9_ = _loc7_.loadUIComponent("PopupQuantityWithDescription","PopupQuantityWithDescription",{descriptionLangKey:_loc5_,descriptionLangKeyParams:_loc11_,value:1,max:_loc6_,params:{type:"batchUseItem",item:_loc3_}},{bForceLoad:true});
            _loc4_ = new Object();
            _loc4_.validate = function(var2)
            {
               var _loc2_ = var2.params.item.ID;
               _global.API.network.send("OT" + _loc2_ + "|" + var2.value);
            };
            _loc9_.addEventListener("validate",_loc4_);
         }
         else
         {
            this.api.network.Items.use(_loc3_.ID,this.getCurrentSpriteViewId());
         }
      }
      else if(this.api.lang.getConfigText("DOUBLE_CLICK_TO_EQUIP"))
      {
         this.api.network.Items.equipItem(_loc3_,this.getCurrentSpriteViewId());
      }
   }
   else
   {
      this.api.network.Items.movement(_loc3_.ID,-1,this.getCurrentSpriteViewId());
   }
};
_loc1.sortInventory = function(sField)
{
   if(!sField)
   {
      return undefined;
   }
   this._cgGrid.dataProvider.sortOn(sField,Array.NUMERIC);
   this._sCurrentSort = sField;
   this._nLastProviderLen = this._cgGrid.dataProvider.length;
   this._nLastFilterID = this._nCurrentFilterID;
   this._cgGrid.modelChanged();
};
_loc1.change = function(oEvent)
{
   if(this._tiSearch.text.length >= 3)
   {
      this.searchItem(this._tiSearch.text.toUpperCase());
   }
   else
   {
      this.updateData(false);
   }
};
_loc1.showCharacterPreview = function(bShow)
{
   if(bShow)
   {
      this._winPreview._visible = true;
      this._svCharacterViewer._visible = true;
      this._mcItemSetViewerPlacer._x = this._mcBottomPlacer._x;
      this._mcItemSetViewerPlacer._y = this._mcBottomPlacer._y;
      this._isvItemSetViewer._x = this._mcBottomPlacer._x;
      this._isvItemSetViewer._y = this._mcBottomPlacer._y;
   }
   else
   {
      this._winPreview._visible = false;
      this._svCharacterViewer._visible = false;
      this._mcItemSetViewerPlacer._x = this._winPreview._x;
      this._mcItemSetViewerPlacer._y = this._winPreview._y;
      this._isvItemSetViewer._x = this._winPreview._x;
      this._isvItemSetViewer._y = this._winPreview._y;
   }
};
_loc1.searchItem = function(sText)
{
   var _loc9_ = sText.split(" ");
   var _loc8_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc4_ = new Object();
   var _loc7_ = 0;
   var _loc5_ = 0;
   var _loc6_;
   var _loc2_;
   var _loc3_;
   while(_loc5_ < this._cgGridCopy.length)
   {
      _loc6_ = this._cgGridCopy[_loc5_];
      _loc2_ = this.searchWordsInName(_loc9_,_loc6_.name.toUpperCase(),_loc7_);
      if(_loc2_ != 0)
      {
         _loc3_ = new Object();
         _loc3_.oWords = _loc2_;
         _loc3_.oItem = _loc6_;
         _loc4_[_loc5_] = _loc3_;
         _loc7_ = _loc2_;
      }
      _loc5_ += 1;
   }
   for(var _loc10_ in _loc4_)
   {
      if(_loc4_[_loc10_].oWords >= _loc7_)
      {
         _loc8_.push(_loc4_[_loc10_].oItem);
      }
   }
   this._cgGrid.dataProvider = _loc8_;
   this._lblSearchCount.text = _loc8_.length == 0 ? this.api.lang.getText("NO_BIGSTORE_SEARCH_RESULT") : _loc8_.length + " " + ank.utils.PatternDecoder.combine(this.api.lang.getText("OBJECTS"),"m",_loc8_ < 2);
   this._btnView.enabled = false;
};
_loc1.searchWordsInName = function(aWords, sName, nMaxWordsCount)
{
   var _loc3_ = 0;
   var _loc1_ = aWords.length;
   var _loc2_;
   while(_loc1_ >= 0)
   {
      _loc2_ = aWords[_loc1_];
      if(sName.indexOf(_loc2_) != -1)
      {
         _loc3_ += 1;
      }
      else if(_loc3_ + _loc1_ < nMaxWordsCount)
      {
         return 0;
      }
      _loc1_ -= 1;
   }
   return _loc3_;
};
_loc1.resetTwoHandClip = function()
{
   this._cgGridCopy = this._cgGrid.dataProvider.clone();
   this._ctrShield.content._alpha = 100;
   this._ctrWeapon.content._alpha = 100;
   this._mcTwoHandedLink.gotoAndStop(1);
   if(this.getCurrentSpriteViewInstance().weaponItem.needTwoHands)
   {
      this._mcTwoHandedLink._visible = true;
      this._mcTwoHandedCrossLeft._visible = true;
      this._mcTwoHandedCrossRight._visible = false;
   }
   else
   {
      this._mcTwoHandedLink._visible = false;
      this._mcTwoHandedCrossLeft._visible = false;
      this._mcTwoHandedCrossRight._visible = false;
   }
};
_loc1.showSearchButton = function(oValue, oClick)
{
   if(oValue)
   {
      this._cbTypes._visible = false;
      this._btnQuitSearch._visible = true;
      this._btnSearch._visible = false;
      this._tiSearch._visible = true;
      this._tiSearchFont._visible = true;
      this._tiSearch.text = "";
      this._tiSearch.setFocus();
   }
   else
   {
      this._cbTypes._visible = true;
      this._btnQuitSearch._visible = false;
      this._btnSearch._visible = true;
      this._tiSearch.text = "";
      this._tiSearch._visible = false;
      this._tiSearchFont._visible = false;
   }
};
_loc1.outItem = function(oEvent)
{
   this.gapi.hideTooltip();
};
_loc1.actualizarContainers = function(sData)
{
   var _loc3_ = 0;
   while(_loc3_ <= 17)
   {
      this["_sctr" + _loc3_].contentData = undefined;
      _loc3_ = _loc3_ + 1;
   }
   if(sData == undefined || sData == "")
   {
      return undefined;
   }
   var _loc8_ = sData.split(";");
   var _loc4_;
   var _loc6_;
   var _loc7_;
   var _loc5_;
   for(var _loc9_ in _loc8_)
   {
      _loc4_ = _loc8_[_loc9_].split(",");
      _loc6_ = _global.parseInt(_loc4_[0]);
      _loc7_ = _global.parseInt(_loc4_[1]);
      _loc5_ = this.api.datacenter.Player.getObjeto(_loc6_);
      if(_loc5_ != undefined)
      {
         this["_sctr" + _loc7_].contentData = _loc5_.item;
      }
   }
};
_loc1.mostrarPanelSet = function(bMostrar)
{
   this._cgGrid._visible = !bMostrar;
   this._cgSets._visible = bMostrar;
   if(bMostrar)
   {
      this._cgSets.dataProvider = this.api.datacenter.Player.SetsRapidos;
      this.actualizarContainers("");
   }
   else
   {
      this._dgStats._visible = false;
   }
   this._btnNuevo._visible = bMostrar;
   this._txtIntro._visible = bMostrar;
   this._txtInformacion._visible = bMostrar;
   this._nIcono = 1;
   this._oSet = undefined;
   var _loc2_ = 0;
   while(_loc2_ <= 17)
   {
      this["_sctr" + _loc2_]._visible = bMostrar;
      this["_m" + _loc2_]._visible = bMostrar;
      _loc2_ = _loc2_ + 1;
   }
   if(!bMostrar)
   {
      this._txtIconos._visible = false;
      this._cgIconos._visible = false;
      this._btnCrear._visible = false;
      this._btnUsar._visible = false;
      this._btnModificar._visible = false;
      this._btnBorrar._visible = false;
      this._mBlanco._visible = false;
      this._txtNombre._visible = false;
   }
};
_loc1.addListeners = function()
{
   this._cgSets.addEventListener("overItem",this);
   this._cgSets.addEventListener("outItem",this);
   this._btnSearch.addEventListener("click",this);
   this._btnQuitSearch.addEventListener("click",this);
   this._tiSearch.addEventListener("change",this);
   this._cgGrid.addEventListener("dropItem",this);
   this._cgGrid.addEventListener("dragItem",this);
   this._cgGrid.addEventListener("selectItem",this);
   this._cgGrid.addEventListener("overItem",this);
   this._cgGrid.addEventListener("outItem",this);
   this._cgGrid.addEventListener("dblClickItem",this);
   this._btnCrear.addEventListener("click",this);
   this._btnNuevo.addEventListener("click",this);
   this._btnModificar.addEventListener("click",this);
   this._btnBorrar.addEventListener("click",this);
   this._btnUsar.addEventListener("click",this);
   this._btnFilterMimo.addEventListener("click",this);
   this._btnFilterMimo.addEventListener("over",this);
   this._btnFilterMimo.addEventListener("out",this);
   this._btnFilterRunes.addEventListener("click",this);
   this._btnFilterSoul.addEventListener("click",this);
   this._btnFilterCards.addEventListener("click",this);
   this._btnFilterRunes.addEventListener("over",this);
   this._btnFilterSoul.addEventListener("over",this);
   this._btnFilterCards.addEventListener("over",this);
   this._btnFilterRunes.addEventListener("out",this);
   this._btnFilterSoul.addEventListener("out",this);
   this._btnFilterCards.addEventListener("out",this);
   this._btnMoreChoice.addEventListener("click",this);
   this._btnMoreChoice.addEventListener("over",this);
   this._btnMoreChoice.addEventListener("out",this);
   this._btnFilterSets.addEventListener("click",this);
   this._btnFilterSets.addEventListener("over",this);
   this._btnFilterSets.addEventListener("out",this);
   this._btnClose.addEventListener("click",this);
   this._btnFilterEquipement.addEventListener("click",this);
   this._btnFilterNonEquipement.addEventListener("click",this);
   this._btnFilterRessoureces.addEventListener("click",this);
   this._btnFilterQuest.addEventListener("click",this);
   this._btnMultiEliminar.addEventListener("click",this);
   this._btnFilterEquipement.addEventListener("over",this);
   this._btnFilterNonEquipement.addEventListener("over",this);
   this._btnFilterRessoureces.addEventListener("over",this);
   this._btnFilterQuest.addEventListener("over",this);
   this._btnFilterEquipement.addEventListener("out",this);
   this._btnFilterNonEquipement.addEventListener("out",this);
   this._btnFilterRessoureces.addEventListener("out",this);
   this._btnFilterQuest.addEventListener("out",this);
   this._itvItemViewer.addEventListener("useItem",this);
   this._itvItemViewer.addEventListener("destroyItem",this);
   this._itvItemViewer.addEventListener("separarMimobionte",this);
   this._itvItemViewer.addEventListener("verContenido",this);
   this._itvItemViewer.addEventListener("targetItem",this);
   this._cbTypes.addEventListener("itemSelected",this);
   var _loc4_;
   var _loc3_;
   var _loc2_;
   for(var _loc5_ in dofus["\r\x14"].gapi.ui.Inventory.CONTAINER_BY_TYPE)
   {
      _loc4_ = dofus["\r\x14"].gapi.ui.Inventory.CONTAINER_BY_TYPE[_loc5_];
      _loc3_ = 0;
      while(_loc3_ < _loc4_.length)
      {
         _loc2_ = this[_loc4_[_loc3_]];
         _loc2_.addEventListener("over",this);
         _loc2_.addEventListener("out",this);
         if(_loc2_.toolTipText == undefined)
         {
            _loc2_.toolTipText = this.api.lang.getText(_loc2_ != this._ctrMount ? "INVENTORY_" + _loc5_.toUpperCase() : "MOUNT");
         }
         _loc3_ += 1;
      }
   }
};
_loc1.initTexts = function()
{
   this._lblWeight.text = this.api.lang.getText("WEIGHT");
   this._winPreview.title = this.api.lang.getText("CHARACTER_PREVIEW",[this.getCurrentSpriteViewInstance().Name]);
   this._winBg.title = this.api.lang.getText("INVENTORY");
   this._lblFilter.text = this.api.lang.getText("EQUIPEMENT");
   this._lblNoItem.text = this.api.lang.getText("SELECT_ITEM");
   this._winLivingItems.title = this.api.lang.getText("MANAGE_ITEM");
   this._txtNombre.text = "";
   this._txtNombre.restrict = "0-9a-zA-Z ";
   this._txtNombre.maxChars = 20;
   this._txtInformacion.text = this.api.lang.getText("ITEMS_SETS_RAPIDO");
   this._txtIntro.text = this.api.lang.getText("INTRO_SETS_RAPIDO");
   this._txtIconos.text = this.api.lang.getText("ICONOS_SETS_RAPIDO");
   this._btnCrear.label = this.api.lang.getText("SAVE");
   this._btnBorrar.label = this.api.lang.getText("DELETE");
   this._dgStats._visible = false;
   this._txtIconos._visible = false;
   this._cgIconos._visible = false;
   this._btnCrear._visible = false;
   this._btnUsar._visible = false;
   this._btnModificar._visible = false;
   this._btnBorrar._visible = false;
   this._mBlanco._visible = false;
   this._txtNombre._visible = false;
};
_loc1.dragItem = function(_loc2_)
{
   this.gapi.removeCursor();
   if(!this.getCurrentSpriteViewInstance().checkCanMoveItem())
   {
      return undefined;
   }
   if(_loc2_.target.contentData == undefined)
   {
      return undefined;
   }
   if(_loc2_.target.contentData.isCursed)
   {
      return undefined;
   }
   this.enabledFromSuperType(_loc2_.target.contentData);
   this.gapi.setCursor(_loc2_.target.contentData);
};
_loc1.dropItem = function(_loc2_)
{
   if(!this.getCurrentSpriteViewInstance().checkCanMoveItem())
   {
      return undefined;
   }
   var _loc2_ = this.gapi.getCursor();
   if(_loc2_ == undefined)
   {
      return undefined;
   }
   if(_loc2_.isShortcut)
   {
      this.api.network.InventoryShortcuts.sendInventoryShortcutRemove(_loc2_.position);
      return undefined;
   }
   var _loc3_;
   if(_loc2_.target._parent == this)
   {
      _loc3_ = Number(_loc2_.target._name.substr(4));
   }
   else
   {
      if(_loc2_.position == -1)
      {
         this.resetTwoHandClip();
         return undefined;
      }
      _loc3_ = -1;
   }
   if(_loc2_.position == _loc3_)
   {
      this.resetTwoHandClip();
      return undefined;
   }
   this.gapi.removeCursor();
   var _loc4_;
   if(_loc2_.Quantity > 1 && (_loc3_ == -1 || _loc3_ == 16))
   {
      _loc4_ = this.gapi.loadUIComponent("PopupQuantity","PopupQuantity",{value:_loc2_.Quantity,max:_loc2_.Quantity,params:{type:"move",position:_loc3_,item:_loc2_}});
      _loc4_.addEventListener("validate",this);
      this._popupQuantity = _loc4_;
   }
   else
   {
      this.api.network.Items.movement(_loc2_.ID,_loc3_,this.getCurrentSpriteViewId());
   }
};
_loc1.validate = function(_loc2_)
{
   var _loc4_;
   switch(_loc2_.params.type)
   {
      case "destroy":
         if(_loc2_.value > 0 && !_global.isNaN(Number(_loc2_.value)))
         {
            _loc4_ = Math.min(_loc2_.value,_loc2_.params.item.Quantity);
            this.askDestroy(_loc2_.params.item,_loc4_);
         }
         break;
      case "drop":
         this.gapi.removeCursor();
         if(_loc2_.value > 0 && !_global.isNaN(Number(_loc2_.value)))
         {
            if(this.api.kernel.OptionsManager.getOption("ConfirmDropItem"))
            {
               this.api.kernel.showMessage(undefined,this.api.lang.getText("CONFIRM_DROP_ITEM"),"CAUTION_YESNO",{name:"ConfirmDrop",params:{item:_loc2_.params.item,minValue:_loc2_.value},listener:this});
            }
            else
            {
               this.api.network.Items.drop(_loc2_.params.item.ID,Math.min(_loc2_.value,_loc2_.params.item.Quantity));
            }
         }
         break;
      case "move":
         if(_loc2_.value > 0 && !_global.isNaN(Number(_loc2_.value)))
         {
            this.api.network.Items.movement(_loc2_.params.item.ID,_loc2_.params.position,this.getCurrentSpriteViewId(),Math.min(_loc2_.value,_loc2_.params.item.Quantity));
         }
      default:
         return;
   }
};
_loc1.selectItem = function(oEvent)
{
   if(Key.isDown(dofus.Constants.CHAT_INSERT_ITEM_KEY) && oEvent.target.contentData != undefined)
   {
      this.api.kernel.GameManager.insertItemInChat(oEvent.target.contentData);
   }
   else
   {
      if(oEvent.target.contentData.position == -1 && this.activaeliminar)
      {
         this.api.network.send("Od" + oEvent.target.contentData.ID + "|" + oEvent.target.contentData.Quantity + "|1");
         this.getCurrentSpriteViewInstance().dropItem(oEvent.target.contentData.ID);
      }
      this.showItemInfos(oEvent.target.contentData);
      this.showLivingItems(oEvent.target.contentData.skineable == true);
      if(oEvent.target.contentData.skineable)
      {
         this._livItemViewer.itemData = oEvent.target.contentData;
      }
   }
};
_loc1.initFilter = function()
{
   switch(this.api.datacenter.Basics.inventory_filter)
   {
      case "customSet":
         this._btnFilterSets.selected = true;
         this.mostrarPanelSet(true);
         this._btnSelectedFilterButton = this._btnFilterSets;
         break;
      case "nonequipement":
         this._btnFilterNonEquipement.selected = true;
         this._aSelectedSuperTypes = dofus["\r\x14"].gapi.ui.Inventory.FILTER_NONEQUIPEMENT;
         this._btnSelectedFilterButton = this._btnFilterNonEquipement;
         break;
      case "soul":
         this._btnFilterSoul.selected = true;
         this._aSelectedSuperTypes = dofus.Constants.FILTER_SOUL;
         this._btnSelectedFilterButton = this._btnFilterSoul;
         break;
      case "cards":
         this._btnFilterCards.selected = true;
         this._aSelectedSuperTypes = dofus.Constants.FILTER_CARDS;
         this._btnSelectedFilterButton = this._btnFilterCards;
         break;
      case "mimo":
         this._btnFilterMimo.selected = true;
         this._aSelectedSuperTypes = dofus.Constants.FILTER_MIMO;
         this._btnSelectedFilterButton = this._btnFilterMimo;
         this.showCustomSet(false);
         break;
      case "runes":
         this._btnFilterRunes.selected = true;
         this._aSelectedSuperTypes = dofus["\r\x14"].gapi.ui.Inventory.FILTER_NONEQUIPEMENT;
         this._btnSelectedFilterButton = this._btnFilterRunes;
         break;
      case "resources":
         this._btnFilterRessoureces.selected = true;
         this._aSelectedSuperTypes = dofus["\r\x14"].gapi.ui.Inventory.FILTER_RESSOURECES;
         this._btnSelectedFilterButton = this._btnFilterRessoureces;
         break;
      case "quest":
         this._btnFilterQuest.selected = true;
         this._aSelectedSuperTypes = dofus["\r\x14"].gapi.ui.Inventory.FILTER_QUEST;
         this._btnSelectedFilterButton = this._btnFilterQuest;
         break;
      case "equipement":
      default:
         this._btnFilterEquipement.selected = true;
         this._aSelectedSuperTypes = dofus.Constants.FILTER_EQUIPEMENT;
         this._btnSelectedFilterButton = this._btnFilterEquipement;
   }
   if(this._btnSelectedFilterButton != this._btnFilterSets)
   {
      this.mostrarPanelSet(false);
   }
};
_loc1.showSearch = function()
{
   var _loc2_ = this.gapi.loadUIComponent("InventorySearch","InventorySearch",{_oDataProvider:this._cgGrid.dataProvider});
   _loc2_.addEventListener("selected",this);
};
_loc1.updateSet = function(sData)
{
   this._cgSets.dataProvider = this.api.datacenter.Player.SetsRapidos;
};
_loc1.updateSet2 = function(sData)
{
   this.actualizarContainers(sData);
};
_loc1.getData = function()
{
   var _loc4_ = "";
   var _loc3_ = 0;
   var _loc2_;
   while(_loc3_ <= 17)
   {
      _loc2_ = this["_ctr" + _loc3_].contentData;
      if(_loc2_ != undefined)
      {
         if(_loc4_.length > 0)
         {
            _loc4_ += ";";
         }
         _loc4_ += _loc2_.ID + "," + _loc2_.position;
      }
      _loc3_ = _loc3_ + 1;
   }
   return _loc4_;
};
_loc1.deleteSetF = function()
{
   this._cgIconos._visible = false;
   this._btnCrear._visible = false;
   this._mBlanco._visible = false;
   this._txtNombre._visible = false;
   this._dgStats._visible = false;
   this._txtIconos._visible = false;
   this._btnUsar._visible = false;
   this._btnModificar._visible = false;
   this._btnBorrar._visible = false;
   this._cgSets.dataProvider = this.api.datacenter.Player.SetsRapidos;
   this.actualizarContainers("");
};
_loc1.getData = function()
{
   var _loc4_ = "";
   var _loc3_ = 0;
   var _loc2_;
   while(_loc3_ <= 17)
   {
      _loc2_ = this["_ctr" + _loc3_].contentData;
      if(_loc2_ != undefined)
      {
         if(_loc4_.length > 0)
         {
            _loc4_ += ";";
         }
         _loc4_ += _loc2_.ID + "," + _loc2_.position;
      }
      _loc3_ += 1;
   }
   return _loc4_;
};
_loc1.click = function(oEvent)
{
   if(oEvent.target == this._btnClose)
   {
      this.callClose();
      return undefined;
   }
   var _loc3_;
   var _loc5_;
   var _loc9_;
   var _loc4_;
   var _loc6_;
   switch(oEvent.target._name)
   {
      case "_btnNuevo":
         this.gapi.loadUIComponent("CustomSetEdit","CustomSetEdit",{rapidStuff:undefined});
         _loc3_ = 0;
         while(_loc3_ <= 17)
         {
            this["_sctr" + _loc3_].contentData = this["_ctr" + _loc3_].contentData;
            _loc3_ = _loc3_ + 1;
         }
         this._btnNuevo.selected = false;
         return undefined;
      case "_btnModificar":
         if(this._oSet == undefined)
         {
            return undefined;
         }
         this.gapi.loadUIComponent("CustomSetEdit","CustomSetEdit",{rapidStuff:this._oSet});
         this._btnModificar.selected = false;
         return undefined;
         break;
      case "_btnUsar":
         if(this._oSet == undefined)
         {
            return undefined;
         }
         _loc5_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
         _loc9_ = 0;
         _loc4_ = this.api.datacenter.Player;
         _loc5_.push({name:"PDV",total:_loc4_.LP + "/" + _loc4_.LPmax,icon:"Coeur"});
         _loc5_.push({name:"PA",total:_loc4_.AP,icon:"Star"});
         _loc5_.push({name:"PM",total:_loc4_.MP,icon:"IconMP"});
         _loc5_.push({name:this.api.lang.getText("INITIATIVE"),total:_loc4_.Initiative,icon:"IconInit"});
         _loc5_.push({name:this.api.lang.getText("DISCERNMENT"),total:_loc4_.Discernment,icon:"IconPP"});
         _loc5_.push({name:this.api.lang.getText("VITALITY"),total:this.api.datacenter.Player.Vitality + (_loc4_.VitalityXtra != 0 ? (_loc4_.VitalityXtra > 0 ? " (+" : " (") + String(_loc4_.VitalityXtra) + ")" : ""),icon:"IconVita"});
         _loc5_.push({name:this.api.lang.getText("WISDOM"),total:this.api.datacenter.Player.Wisdom + (_loc4_.WisdomXtra != 0 ? (_loc4_.WisdomXtra > 0 ? " (+" : " (") + String(_loc4_.WisdomXtra) + ")" : ""),icon:"IconWisdom"});
         _loc5_.push({name:this.api.lang.getText("FORCE"),total:this.api.datacenter.Player.Force + (_loc4_.ForceXtra != 0 ? (_loc4_.ForceXtra > 0 ? " (+" : " (") + String(_loc4_.ForceXtra) + ")" : ""),icon:"IconEarthBonus"});
         _loc5_.push({name:this.api.lang.getText("INTEL"),total:this.api.datacenter.Player.Intelligence + (_loc4_.IntelligenceXtra != 0 ? (_loc4_.IntelligenceXtra > 0 ? " (+" : " (") + String(_loc4_.IntelligenceXtra) + ")" : ""),icon:"IconFireBonus"});
         _loc5_.push({name:this.api.lang.getText("CHANCE"),total:this.api.datacenter.Player.Chance + (_loc4_.ChanceXtra != 0 ? (_loc4_.ChanceXtra > 0 ? " (+" : " (") + String(_loc4_.ChanceXtra) + ")" : ""),icon:"IconWaterBonus"});
         _loc5_.push({name:this.api.lang.getText("AGILITY"),total:this.api.datacenter.Player.Agility + (_loc4_.AgilityXtra != 0 ? (_loc4_.AgilityXtra > 0 ? " (+" : " (") + String(_loc4_.AgilityXtra) + ")" : ""),icon:"IconAirBonus"});
         this._dgStats.dataProvider = _loc5_;
         this.api.network.send("ZSU" + this._oSet.ID);
         this._btnUsar.selected = false;
         return undefined;
         break;
      default:
         if(this._mcArrowAnimation._visible)
         {
            this._mcArrowAnimation._visible = false;
         }
         if(oEvent.target == this._btnMoreChoice)
         {
            _loc6_ = this.api.ui.createPopupMenu();
            _loc6_.addItem(this.api.lang.getText("INVENTORY_DATE_SORT"),this,this.sortInventory,["_itemDateId"]);
            _loc6_.addItem(this.api.lang.getText("INVENTORY_NAME_SORT"),this,this.sortInventory,["_itemName"]);
            _loc6_.addItem(this.api.lang.getText("INVENTORY_TYPE_SORT"),this,this.sortInventory,["_itemType"]);
            _loc6_.addItem(this.api.lang.getText("INVENTORY_LEVEL_SORT"),this,this.sortInventory,["_itemLevel"]);
            _loc6_.addItem(this.api.lang.getText("INVENTORY_POD_SORT"),this,this.sortInventory,["_itemWeight"]);
            _loc6_.addItem(this.api.lang.getText("INVENTORY_QTY_SORT"),this,this.sortInventory,["_nQuantity"]);
            _loc6_.show(_root._xmouse,_root._ymouse);
            return undefined;
         }
         if(oEvent.target != this._btnSelectedFilterButton)
         {
            this.api.sounds.events.onInventoryFilterButtonClick();
            this._btnSelectedFilterButton.selected = false;
            this._btnSelectedFilterButton = oEvent.target;
            switch(oEvent.target._name)
            {
               case "_btnFilterSets":
                  this._lblFilter.text = this.api.lang.getText("CUSTOM_SET");
                  this.mostrarPanelSet(true);
                  this.api.datacenter.Basics.inventory_filter = "customSet";
                  return undefined;
               case "_btnFilterEquipement":
                  this._aSelectedSuperTypes = dofus.Constants.FILTER_EQUIPEMENT;
                  this._lblFilter.text = this.api.lang.getText("EQUIPEMENT");
                  this.api.datacenter.Basics.inventory_filter = "equipement";
                  break;
               case "_btnFilterCards":
                  this._aSelectedSuperTypes = dofus.Constants.FILTER_CARDS;
                  this._lblFilter.text = this.api.lang.getText("CARDS");
                  this.api.datacenter.Basics.inventory_filter = "cards";
                  break;
               case "_btnFilterRunes":
                  this._aSelectedSuperTypes = dofus.Constants.FILTER_RUNES;
                  this._lblFilter.text = this.api.lang.getText("RUNES");
                  this.api.datacenter.Basics.inventory_filter = "runes";
                  this.showCustomSet(false);
                  break;
               case "_btnFilterSoul":
                  this._aSelectedSuperTypes = dofus.Constants.FILTER_SOUL;
                  this._lblFilter.text = this.api.lang.getText("SOUL");
                  this.api.datacenter.Basics.inventory_filter = "soul";
                  break;
               case "_btnFilterMimo":
                  this._aSelectedSuperTypes = dofus.Constants.FILTER_MIMO;
                  this._lblFilter.text = this.api.lang.getText("MIMO");
                  this.api.datacenter.Basics.inventory_filter = "mimo";
                  this.showCustomSet(false);
                  break;
               case "_btnFilterNonEquipement":
                  this._aSelectedSuperTypes = dofus["\r\x14"].gapi.ui.Inventory.FILTER_NONEQUIPEMENT;
                  this._lblFilter.text = this.api.lang.getText("NONEQUIPEMENT");
                  this.api.datacenter.Basics.inventory_filter = "nonequipement";
                  break;
               case "_btnFilterRessoureces":
                  this._aSelectedSuperTypes = dofus["\r\x14"].gapi.ui.Inventory.FILTER_RESSOURECES;
                  this._lblFilter.text = this.api.lang.getText("RESSOURECES");
                  this.api.datacenter.Basics.inventory_filter = "resources";
                  break;
               case "_btnFilterQuest":
                  this._aSelectedSuperTypes = dofus["\r\x14"].gapi.ui.Inventory.FILTER_QUEST;
                  this._lblFilter.text = this.api.lang.getText("QUEST_OBJECTS");
                  this.api.datacenter.Basics.inventory_filter = "quest";
                  break;
               case "_btnSearch":
                  this.showSearchButton(true);
                  break;
               case "_btnQuitSearch":
                  this.showSearchButton(false);
            }
            this.updateData(true);
            if(this._btnSelectedFilterButton != this._btnFilterSets)
            {
               this.mostrarPanelSet(false);
               return;
            }
            return;
         }
         oEvent.target.selected = true;
         return;
   }
};
_loc1.updateData = function(_loc2_)
{
   var _loc13_ = this.api.datacenter.Basics[dofus["\r\x14"].gapi.ui.Inventory.CLASS_NAME + "_subfilter_" + this._btnSelectedFilterButton._name];
   this._nSelectedTypeID = _loc13_ == undefined ? 0 : _loc13_;
   var _loc4_ = new Object();
   if(!_loc2_)
   {
      for(var _loc12_ in dofus["\r\x14"].gapi.ui.Inventory.CONTAINER_BY_TYPE)
      {
         for(_loc10_ in dofus["\r\x14"].gapi.ui.Inventory.CONTAINER_BY_TYPE[_loc12_])
         {
            _loc4_[dofus["\r\x14"].gapi.ui.Inventory.CONTAINER_BY_TYPE[_loc12_][_loc10_]] = true;
         }
      }
   }
   var _loc9_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc8_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc5_ = new Object();
   var _loc2_;
   var _loc7_;
   var _loc6_;
   var _loc3_;
   for(_loc12_ in this._eaDataProvider)
   {
      _loc2_ = this._eaDataProvider[_loc12_];
      _loc7_ = _loc2_.position;
      if(_loc7_ != -1)
      {
         if(!_loc2_)
         {
            _loc6_ = this["_ctr" + _loc7_];
            _loc6_.contentData = _loc2_;
            delete _loc4_[_loc6_._name];
         }
      }
      else if(this._aSelectedSuperTypes == dofus.Constants.FILTER_MIMO && _loc2_.aquaMimo == true)
      {
         if(_loc2_.type == this._nSelectedTypeID || this._nSelectedTypeID == 0)
         {
            _loc9_.push(_loc2_);
         }
         _loc3_ = _loc2_.type;
         if(_loc5_[_loc3_] != true)
         {
            _loc8_.push({label:this.api.lang.getItemTypeText(_loc3_).n,id:_loc3_});
            _loc5_[_loc3_] = true;
         }
      }
      else if(this._aSelectedSuperTypes[_loc2_.superAquaType])
      {
         if(_loc2_.aquaMimo == true)
         {
            this.api.kernel.debugConsole(_loc2_.aquaMimo);
         }
         else
         {
            if(_loc2_.type == this._nSelectedTypeID || this._nSelectedTypeID == 0)
            {
               _loc9_.push(_loc2_);
            }
            _loc3_ = _loc2_.type;
            if(_loc5_[_loc3_] != true)
            {
               _loc8_.push({label:this.api.lang.getItemTypeText(_loc3_).n,id:_loc3_});
               _loc5_[_loc3_] = true;
            }
         }
      }
   }
   _loc8_.sortOn("label");
   _loc8_.splice(0,0,{label:this.api.lang.getText("WITHOUT_TYPE_FILTER"),id:0});
   this._cbTypes.dataProvider = _loc8_;
   this.setType(this._nSelectedTypeID);
   this._cgGrid.dataProvider = _loc9_;
   this.sortInventoryForce();
   if(!_loc2_)
   {
      for(_loc12_ in _loc4_)
      {
         if(this[_loc12_] != this._ctrMount)
         {
            this[_loc12_].contentData = undefined;
         }
      }
   }
   this.resetTwoHandClip();
};
_loc1.useStuff = function()
{
   if(this._oSet == undefined)
   {
      return undefined;
   }
   var _loc3_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc5_ = 0;
   var _loc2_ = this.api.datacenter.Player;
   _loc3_.push({name:"PDV",total:_loc2_.LP + "/" + _loc2_.LPmax,icon:"Coeur"});
   _loc3_.push({name:"PA",total:_loc2_.AP,icon:"Star"});
   _loc3_.push({name:"PM",total:_loc2_.MP,icon:"IconMP"});
   _loc3_.push({name:this.api.lang.getText("INITIATIVE"),total:_loc2_.Initiative,icon:"IconInit"});
   _loc3_.push({name:this.api.lang.getText("DISCERNMENT"),total:_loc2_.Discernment,icon:"IconPP"});
   _loc3_.push({name:this.api.lang.getText("VITALITY"),total:this.api.datacenter.Player.Vitality + (_loc2_.VitalityXtra != 0 ? (_loc2_.VitalityXtra > 0 ? " (+" : " (") + String(_loc2_.VitalityXtra) + ")" : ""),icon:"IconVita"});
   _loc3_.push({name:this.api.lang.getText("WISDOM"),total:this.api.datacenter.Player.Wisdom + (_loc2_.WisdomXtra != 0 ? (_loc2_.WisdomXtra > 0 ? " (+" : " (") + String(_loc2_.WisdomXtra) + ")" : ""),icon:"IconWisdom"});
   _loc3_.push({name:this.api.lang.getText("FORCE"),total:this.api.datacenter.Player.Force + (_loc2_.ForceXtra != 0 ? (_loc2_.ForceXtra > 0 ? " (+" : " (") + String(_loc2_.ForceXtra) + ")" : ""),icon:"IconEarthBonus"});
   _loc3_.push({name:this.api.lang.getText("INTEL"),total:this.api.datacenter.Player.Intelligence + (_loc2_.IntelligenceXtra != 0 ? (_loc2_.IntelligenceXtra > 0 ? " (+" : " (") + String(_loc2_.IntelligenceXtra) + ")" : ""),icon:"IconFireBonus"});
   _loc3_.push({name:this.api.lang.getText("CHANCE"),total:this.api.datacenter.Player.Chance + (_loc2_.ChanceXtra != 0 ? (_loc2_.ChanceXtra > 0 ? " (+" : " (") + String(_loc2_.ChanceXtra) + ")" : ""),icon:"IconWaterBonus"});
   _loc3_.push({name:this.api.lang.getText("AGILITY"),total:this.api.datacenter.Player.Agility + (_loc2_.AgilityXtra != 0 ? (_loc2_.AgilityXtra > 0 ? " (+" : " (") + String(_loc2_.AgilityXtra) + ")" : ""),icon:"IconAirBonus"});
   this._dgStats.dataProvider = _loc3_;
   this.api.network.send("ZSU" + this._oSet.ID);
   this._btnUsar.selected = false;
};
_loc1.elegirSet = function(oEvent)
{
   var _loc4_ = oEvent.target.contentData;
   if(_loc4_ == undefined)
   {
      return undefined;
   }
   this._oSet = _loc4_;
   this.actualizarContainers(this._oSet.data);
   this._cgIconos._visible = false;
   this._btnCrear._visible = false;
   this._mBlanco._visible = false;
   this._txtNombre._visible = false;
   this._txtIconos._visible = false;
   this._btnUsar._visible = true;
   this._dgStats._visible = true;
   this._btnModificar._visible = true;
   this._btnBorrar._visible = true;
   var _loc3_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc6_ = 0;
   var _loc2_ = this.api.datacenter.Player;
   _loc3_.push({name:"PDV",total:_loc2_.LP + "/" + _loc2_.LPmax,icon:"Coeur"});
   _loc3_.push({name:"PA",total:_loc2_.AP,icon:"Star"});
   _loc3_.push({name:"PM",total:_loc2_.MP,icon:"IconMP"});
   _loc3_.push({name:this.api.lang.getText("INITIATIVE"),total:_loc2_.Initiative,icon:"IconInit"});
   _loc3_.push({name:this.api.lang.getText("DISCERNMENT"),total:_loc2_.Discernment,icon:"IconPP"});
   _loc3_.push({name:this.api.lang.getText("VITALITY"),total:this.api.datacenter.Player.Vitality + (_loc2_.VitalityXtra != 0 ? (_loc2_.VitalityXtra > 0 ? " (+" : " (") + String(_loc2_.VitalityXtra) + ")" : ""),icon:"IconVita"});
   _loc3_.push({name:this.api.lang.getText("WISDOM"),total:this.api.datacenter.Player.Wisdom + (_loc2_.WisdomXtra != 0 ? (_loc2_.WisdomXtra > 0 ? " (+" : " (") + String(_loc2_.WisdomXtra) + ")" : ""),icon:"IconWisdom"});
   _loc3_.push({name:this.api.lang.getText("FORCE"),total:this.api.datacenter.Player.Force + (_loc2_.ForceXtra != 0 ? (_loc2_.ForceXtra > 0 ? " (+" : " (") + String(_loc2_.ForceXtra) + ")" : ""),icon:"IconEarthBonus"});
   _loc3_.push({name:this.api.lang.getText("INTEL"),total:this.api.datacenter.Player.Intelligence + (_loc2_.IntelligenceXtra != 0 ? (_loc2_.IntelligenceXtra > 0 ? " (+" : " (") + String(_loc2_.IntelligenceXtra) + ")" : ""),icon:"IconFireBonus"});
   _loc3_.push({name:this.api.lang.getText("CHANCE"),total:this.api.datacenter.Player.Chance + (_loc2_.ChanceXtra != 0 ? (_loc2_.ChanceXtra > 0 ? " (+" : " (") + String(_loc2_.ChanceXtra) + ")" : ""),icon:"IconWaterBonus"});
   _loc3_.push({name:this.api.lang.getText("AGILITY"),total:this.api.datacenter.Player.Agility + (_loc2_.AgilityXtra != 0 ? (_loc2_.AgilityXtra > 0 ? " (+" : " (") + String(_loc2_.AgilityXtra) + ")" : ""),icon:"IconAirBonus"});
   this._dgStats.dataProvider = _loc3_;
};
_loc1.elegirIcono = function(oEvent)
{
   var _loc2_ = oEvent.target.contentData;
   if(_loc2_ == undefined)
   {
      return undefined;
   }
   this._nIcono = _loc2_.index;
};
_loc1.cargarIconos = function()
{
   var _loc4_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc2_ = 1;
   var _loc3_;
   while(_loc2_ <= 29)
   {
      _loc3_ = new Object();
      _loc3_.iconFile = dofus.Constants.CUSTOM_SET_ICONS + _loc2_ + ".swf";
      _loc3_.index = _loc2_;
      _loc4_.push(_loc3_);
      _loc2_ = _loc2_ + 1;
   }
   this._cgIconos.dataProvider = _loc4_;
};
_loc1.over = function(oEvent)
{
   switch(oEvent.target)
   {
      case this._btnUsar:
         this.api.ui.showTooltip(this.api.lang.getText("USE"),oEvent.target,-20);
         return;
      case this._btnModificar:
         this.api.ui.showTooltip(this.api.lang.getText("MODIFY"),oEvent.target,-20);
         return;
      case this._btnNuevo:
         this.api.ui.showTooltip(this.api.lang.getText("SAVE"),oEvent.target,-20);
         return;
      case this._btnFilterSets:
         this.api.ui.showTooltip(this.api.lang.getText("SETS_RAPIDOS"),oEvent.target,-20);
         return;
      case this._btnFilterSoul:
         this.api.ui.showTooltip(this.api.lang.getText("SOUL"),oEvent.target,-20);
         return;
      case this._btnFilterMimo:
         this.api.ui.showTooltip(this.api.lang.getText("MIMO"),oEvent.target,-20);
         return;
      case this._btnFilterCards:
         this.api.ui.showTooltip(this.api.lang.getText("CARDS"),oEvent.target,-20);
         return;
      case this._btnFilterRunes:
         this.api.ui.showTooltip(this.api.lang.getText("RUNES"),oEvent.target,-20);
         return;
      case this._btnFilterEquipement:
         this.api.ui.showTooltip(this.api.lang.getText("EQUIPEMENT"),oEvent.target,-20);
         return;
      case this._btnFilterNonEquipement:
         this.api.ui.showTooltip(this.api.lang.getText("NONEQUIPEMENT"),oEvent.target,-20);
         return;
      case this._btnFilterRessoureces:
         this.api.ui.showTooltip(this.api.lang.getText("RESSOURECES"),oEvent.target,-20);
         return;
      case this._btnFilterQuest:
         this.api.ui.showTooltip(this.api.lang.getText("QUEST_OBJECTS"),oEvent.target,-20);
         return;
      default:
         this.api.ui.showTooltip(oEvent.target.toolTipText,oEvent.target,-20);
         return;
   }
};
_loc1.showLivingItems = function(bShow)
{
   this._livItemViewer._visible = bShow;
   this._winLivingItems._visible = bShow;
   if(bShow)
   {
      this._mcItemSetViewerPlacer._x = this._mcBottomPlacer._x;
      this._mcItemSetViewerPlacer._y = this._mcBottomPlacer._y;
      this._isvItemSetViewer._x = this._mcBottomPlacer._x;
      this._isvItemSetViewer._y = this._mcBottomPlacer._y;
   }
   else
   {
      this.showCharacterPreview(this.api.kernel.OptionsManager.getOption("CharacterPreview"));
   }
};
_loc1.separarMimobionte = function(oEvent)
{
   this.api.network.send("Om" + oEvent.item.ID);
};
_loc1.verContenido = function(oEvent)
{
   this.api.ui.loadUIComponent("Contenido","Contenido",{datos:oEvent.item.ID});
};
_loc1.getCurrentSpriteViewId = function()
{
   if(this._eHeroe == undefined)
   {
      return this.getCurrentSpriteViewInstance().ID;
   }
   return this._eHeroe.ID;
};
_loc1.getCurrentSpriteViewInstance = function()
{
   if(this._eHeroe == undefined)
   {
      return this.api.datacenter.Player;
   }
   return this._eHeroe;
};
_loc1.initData = function()
{
   this._svCharacterViewer.zoom = 250;
   this.refreshSpriteViewer();
   this.dataProvider = this.getCurrentSpriteViewInstance().Inventory;
};
_loc1.refreshSpriteViewer = function()
{
   var _loc2_ = this.getCurrentSpriteViewInstance().data;
   if(_loc2_ == undefined)
   {
      return undefined;
   }
   var _loc3_ = new ank.battlefield.datacenter["\x1e\x0e\x10"]("viewer",ank.battlefield.mc["\x1e\x0e\x10"],dofus.Constants.CLIPS_PERSOS_PATH + (_loc2_.Guild + "" + _loc2_.Sex) + ".swf",undefined,5);
   _loc3_.color1 = _loc2_.color1;
   _loc3_.color2 = _loc2_.color2;
   _loc3_.color3 = _loc2_.color3;
   _loc3_.accessories = _loc2_.accessories;
   _loc3_.mount = _loc2_.mount;
   this._svCharacterViewer.sourceSpriteData = _loc2_;
   this._svCharacterViewer.spriteData = _loc3_;
};
_loc1.addProperty("heroe",_loc1.__get__heroe,_loc1.__set__heroe);

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

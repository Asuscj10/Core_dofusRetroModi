var _SafeStr_6 = 526;
var _SafeStr_7 = 1;
var _loc1 = dofus["\r\x14"].gapi.controls.MouseShortcuts.prototype;
var sCurrentTab = "Items";
_loc1.__get__currentOverItem = function()
{
   if(this._currentOverContainer != undefined && this._currentOverContainer.contentData != undefined)
   {
      return this._currentOverContainer.contentData;
   }
   return undefined;
};
_loc1.initTexts = function()
{
   this._btnTabSpells.label = this.api.lang.getText("BANNER_TAB_SPELLS");
   this._btnTabSets.label = "SET";
   this._btnTabItems.label = this.api.lang.getText("BANNER_TAB_ITEMS");
};
_loc1.addListeners = function()
{
   this._btnTabSpells.addEventListener("click",this);
   this._btnTabItems.addEventListener("click",this);
   this._btnTabSpells.addEventListener("over",this);
   this._btnTabItems.addEventListener("over",this);
   this._btnTabSpells.addEventListener("out",this);
   this._btnTabItems.addEventListener("out",this);
   this._btnTabSets.addEventListener("click",this);
   this._btnTabSets.addEventListener("over",this);
   this._btnTabSets.addEventListener("out",this);
   var _loc3_ = 1;
   var _loc2_;
   while(_loc3_ < dofus["\r\x14"].gapi.controls.MouseShortcuts.MAX_CONTAINER)
   {
      _loc2_ = this["_ctr" + _loc3_];
      _loc2_.addEventListener("click",this);
      _loc2_.addEventListener("dblClick",this);
      _loc2_.addEventListener("over",this);
      _loc2_.addEventListener("out",this);
      _loc2_.addEventListener("drag",this);
      _loc2_.addEventListener("drop",this);
      _loc2_.addEventListener("onContentLoaded",this);
      _loc2_.params = {position:_loc3_};
      _loc3_ += 1;
   }
   this._ctrCC.addEventListener("click",this);
   this._ctrCC.addEventListener("over",this);
   this._ctrCC.addEventListener("out",this);
   this.api.kernel.KeyManager.addShortcutsListener("onShortcut",this);
   this.api.datacenter.Player.Spells.addEventListener("modelChanged",this);
   this.api.datacenter.Player.Inventory.addEventListener("modelChanged",this);
   this.api.datacenter.Player.SetsRapidos.addEventListener("modelChanged",this);
   this.api.datacenter.Player.InventoryShortcuts.addEventListener("modelChanged",this);
};
_loc1.updateListeners = function()
{
   this.api.datacenter.Player.Spells.addEventListener("modelChanged",this);
   this.api.datacenter.Player.Inventory.addEventListener("modelChanged",this);
   this.api.datacenter.Player.SetsRapidos.addEventListener("modelChanged",this);
   this.api.datacenter.Player.InventoryShortcuts.addEventListener("modelChanged",this);
};
_loc1.getCurrentTab = function()
{
   return this._sCurrentTab;
};
_loc1.updateSets = function()
{
   var _loc6_ = new Array();
   var _loc3_ = 0;
   while(_loc3_ < dofus["\r\x14"].gapi.controls.MouseShortcuts.MAX_CONTAINER)
   {
      _loc6_[_loc3_] = true;
      _loc3_ += 1;
   }
   var _loc8_ = this.api.datacenter.Player.SetsRapidos;
   var _loc5_;
   var _loc4_;
   var _loc7_;
   for(var _loc9_ in _loc8_)
   {
      _loc5_ = _loc8_[_loc9_];
      _loc4_ = _loc5_.ID;
      _loc7_ = this["_ctr" + _loc4_];
      _loc7_.contentData = _loc5_;
      _loc6_[_loc4_] = false;
   }
   var _loc2_ = 0;
   while(_loc2_ < dofus["\r\x14"].gapi.controls.MouseShortcuts.MAX_CONTAINER)
   {
      if(_loc6_[_loc2_])
      {
         this["_ctr" + _loc2_].contentData = undefined;
      }
      _loc2_ += 1;
   }
};
_loc1.updateCurrentTabInformations = function()
{
   switch(this._sCurrentTab)
   {
      case "Spells":
         this.updateSpells();
         this._ctrCC._visible = !this.api.datacenter.Player.isMutant;
         break;
      case "Items":
         this.updateItems();
         this._ctrCC._visible = false;
         break;
      case "Sets":
         this.updateSets();
         this._ctrCC._visible = false;
      default:
         return;
   }
};
_loc1.click = function(oEvent)
{
   var _loc6_;
   var _loc4_;
   var _loc2_;
   var _loc5_;
   switch(oEvent.target._name)
   {
      case "_btnTabSets":
         this.setCurrentTab("Sets");
         return;
      case "_btnTabSpells":
         this.api.sounds.events.onBannerSpellItemButtonClick();
         this.setCurrentTab("Spells");
         return;
      case "_btnTabItems":
         this.api.sounds.events.onBannerSpellItemButtonClick();
         this.setCurrentTab("Items");
         return;
      case "_ctrCC":
         if(this._ctrCC._visible)
         {
            if(this.api.kernel.TutorialManager.isTutorialMode)
            {
               this.api.kernel.TutorialManager.onWaitingCase({code:"CC_CONTAINER_SELECT"});
               return;
            }
            this.api.kernel.GameManager.switchToSpellLaunch(this.api.datacenter.Player.Spells[0],false);
            return;
         }
         return;
         break;
      default:
         switch(this._sCurrentTab)
         {
            case "Spells":
               this.api.sounds.events.onBannerSpellSelect();
               if(this.api.kernel.TutorialManager.isTutorialMode)
               {
                  this.api.kernel.TutorialManager.onWaitingCase({code:"SPELL_CONTAINER_SELECT",params:[Number(oEvent.target._name.substr(4))]});
               }
               else
               {
                  if(this.gapi.getUIComponent("Spells") != undefined)
                  {
                     return undefined;
                  }
                  _loc6_ = oEvent.target.contentData;
                  if(_loc6_ == undefined)
                  {
                     return undefined;
                  }
                  this.api.kernel.GameManager.switchToSpellLaunch(_loc6_,true);
               }
               break;
            case "Items":
               if(this.api.kernel.TutorialManager.isTutorialMode)
               {
                  this.api.kernel.TutorialManager.onWaitingCase({code:"OBJECT_CONTAINER_SELECT",params:[Number(oEvent.target._name.substr(4))]});
               }
               else
               {
                  _loc4_ = oEvent.target.contentData;
                  _loc2_ = _loc4_ != undefined ? _loc4_.realLinkedItem : undefined;
                  if(_loc2_ == undefined)
                  {
                     return undefined;
                  }
                  if(Key.isDown(dofus.Constants.CHAT_INSERT_ITEM_KEY))
                  {
                     this.api.kernel.GameManager.insertItemInChat(_loc2_);
                     return undefined;
                  }
                  _loc5_ = this.gapi.getUIComponent("Inventory");
                  if(_loc5_ != undefined)
                  {
                     _loc5_.showItemInfos(_loc2_);
                  }
                  else
                  {
                     if(!this.api.datacenter.Player.checkCanMoveItem())
                     {
                        return undefined;
                     }
                     if(oEvent.keyBoard)
                     {
                        if(_loc2_.isEquiped)
                        {
                           this.api.network.Items.movement(_loc2_.ID,-1);
                           return undefined;
                        }
                        if(this.api.network.Items.equipItem(_loc2_))
                        {
                           return undefined;
                        }
                     }
                     if(this.api.datacenter.Player.canUseObject)
                     {
                        if(_loc2_.canTarget)
                        {
                           this.api.kernel.GameManager.switchToItemTarget(_loc2_);
                        }
                        else if(_loc2_.canUse && oEvent.keyBoard)
                        {
                           this.api.network.Items.use(_loc2_.ID);
                        }
                     }
                  }
               }
            default:
               return;
         }
   }
};
_loc1.dblClick = function(oEvent)
{
   var _loc0_;
   var _loc10_;
   var _loc17_;
   var _loc5_;
   var _loc3_;
   var _loc9_;
   var _loc8_;
   var _loc7_;
   var _loc6_;
   switch(this._sCurrentTab)
   {
      case "Spells2":
      case "Spells":
         if((_loc0_ = oEvent.target._name) !== "_ctrCC")
         {
            _loc10_ = oEvent.target.contentData;
         }
         else
         {
            _loc10_ = this.api.datacenter.Player.Spells[0];
         }
         if(_loc10_ == undefined)
         {
            return undefined;
         }
         if(Key.isDown(16))
         {
            _loc17_ = oEvent.target.params.position;
            this.api.network.send("SN" + _loc10_.ID + "|" + 0,false);
            this.addToQueue({object:this,method:this.setSpellStateOnAllContainers});
            return undefined;
         }
         this.gapi.loadUIAutoHideComponent("SpellInfos","SpellInfos",{spell:_loc10_},{bStayIfPresent:true});
         break;
      case "Items":
      case "Items":
         if(!this.api.datacenter.Player.checkCanMoveItem())
         {
            return undefined;
         }
         _loc5_ = oEvent.target.contentData;
         _loc3_ = _loc5_ != undefined ? _loc5_.realLinkedItem : undefined;
         if(_loc3_ == undefined)
         {
            return undefined;
         }
         if(Key.isDown(17))
         {
            _loc10_ = this.api.ui;
            _loc5_ = "POPUP_QUANTITY_BATCH_USE_ITEM_DESCRIPTION";
            _loc3_ = _loc4.name;
            _loc9_ = [function(_loc2_, _loc3, _loc4_)
            {
               return String(_loc4_);
            },_loc3_];
            _loc8_ = _loc4.Quantity;
            _loc7_ = _loc10_.loadUIComponent("PopupQuantityWithDescription","PopupQuantityWithDescription",{descriptionLangKey:_loc5_,descriptionLangKeyParams:_loc9_,value:1,max:_loc8_,params:{type:"batchUseItem",item:_loc4}},{bForceLoad:true});
            _loc6_ = new Object();
            _loc6_.validate = function(var2)
            {
               var _loc2_ = var2.params.item.ID;
               _global.API.network.send("OT" + _loc2_ + "|" + var2.value);
            };
            _loc7_.addEventListener("validate",_loc6_);
         }
         else if(!_loc3_.isEquiped)
         {
            if(!_loc3_.canUse || !this.api.datacenter.Player.canUseObject)
            {
               this.api.network.Items.equipItem(_loc3_,this.api.datacenter.Player.ID);
            }
            else
            {
               this.api.network.Items.use(_loc3_.ID,this.api.datacenter.Player.ID);
            }
         }
         else
         {
            this.api.network.Items.movement(_loc3_.ID,-1,this.api.datacenter.Player.ID);
         }
         break;
      case "Sets":
         var _loc4 = oEvent.target.contentData;
         if(_loc4 != undefined)
         {
            this.api.network.send("ZSU" + _loc4.ID);
         }
      default:
         return;
   }
};
_loc1.over = function(oEvent)
{
   if(!this.gapi.isCursorHidden())
   {
      return undefined;
   }
   var _loc0_;
   var _loc5_;
   var _loc7_;
   var _loc4_;
   var _loc6_;
   var _loc8_;
   if((_loc0_ = oEvent.target._name) !== "_ctrCC")
   {
      switch(this._sCurrentTab)
      {
         case "Spells2":
         case "Spells":
            this._currentOverContainer = oEvent.target;
            _loc5_ = oEvent.target.contentData;
            if(_loc5_ != undefined)
            {
               this.gapi.showTooltip(_loc5_.name + " (" + _loc5_.apCost + " " + this.api.lang.getText("AP") + (_loc5_.actualCriticalHit <= 0 ? "" : ", " + this.api.lang.getText("ACTUAL_CRITICAL_CHANCE") + ": 1/" + _loc5_.actualCriticalHit) + ")",oEvent.target,-20,{bXLimit:true,bYLimit:false});
            }
            break;
         case "Items":
            this._currentOverContainer = oEvent.target;
            _loc7_ = oEvent.target.contentData;
            if(_loc7_ != undefined)
            {
               _loc4_ = _loc7_.name;
               if(this.gapi.getUIComponent("Inventory") == undefined)
               {
                  if(_loc7_.canUse && _loc7_.canTarget)
                  {
                     _loc4_ += "\n" + this.api.lang.getText("HELP_SHORTCUT_DBLCLICK_CLICK");
                  }
                  else
                  {
                     if(_loc7_.canUse)
                     {
                        _loc4_ += "\n" + this.api.lang.getText("HELP_SHORTCUT_DBLCLICK");
                     }
                     if(_loc7_.canTarget)
                     {
                        _loc4_ += "\n" + this.api.lang.getText("HELP_SHORTCUT_CLICK");
                     }
                  }
               }
               this.gapi.showTooltip(_loc4_,oEvent.target,-30,{bXLimit:true,bYLimit:false});
            }
            break;
         case "Sets":
            _loc7_ = oEvent.target.contentData;
            if(_loc7_ != undefined)
            {
               this.gapi.showTooltip(_loc7_.name,oEvent.target,-30,{bXLimit:true,bYLimit:false});
            }
         default:
            return;
      }
   }
   else
   {
      _loc6_ = this.api.datacenter.Player.Spells[0];
      _loc8_ = this.api.kernel.GameManager.getCriticalHitChance(this.api.datacenter.Player.weaponItem.criticalHit);
      this.gapi.showTooltip(_loc6_.name + "\n" + _loc6_.descriptionVisibleEffects + " (" + _loc6_.apCost + " " + this.api.lang.getText("AP") + (_global.isNaN(_loc8_) ? "" : ", " + this.api.lang.getText("ACTUAL_CRITICAL_CHANCE") + ": 1/" + _loc8_) + ")",oEvent.target,-30,{bXLimit:true,bYLimit:false});
   }
};
_loc1.out = function(_loc2_)
{
   this._currentOverContainer = undefined;
   this.gapi.hideTooltip();
};
_loc1.drop = function(_loc2_)
{
   var _loc4_;
   var _loc3_;
   var _loc7_;
   var _loc2_;
   var _loc6_;
   var _loc5_;
   switch(this._sCurrentTab)
   {
      case "Spells":
         if(this.gapi.getUIComponent("Spells") == undefined && !Key.isDown(16))
         {
            return undefined;
         }
         _loc4_ = this.gapi.getCursor();
         if(_loc4_ == undefined)
         {
            return undefined;
         }
         this.gapi.removeCursor();
         _loc3_ = _loc4_.position;
         _loc7_ = _loc2_.target.params.position;
         if(_loc3_ == _loc7_)
         {
            return undefined;
         }
         if(_loc3_ != undefined)
         {
            this["_ctr" + _loc3_].contentData = undefined;
         }
         this.api.network.Spells.moveToUsed(_loc4_.ID,_loc7_);
         break;
      case "Items":
         if(this.gapi.getUIComponent("Inventory") == undefined && !Key.isDown(16))
         {
            return undefined;
         }
         _loc2_ = this.gapi.getCursor();
         if(_loc2_ == undefined)
         {
            return undefined;
         }
         _loc6_ = _loc2_.ID;
         if(_loc6_ == -1)
         {
            return undefined;
         }
         this.gapi.removeCursor();
         _loc5_ = _loc2_.target.params.position;
         if(_loc2_.isShortcut && _loc2_.position == _loc5_)
         {
            return undefined;
         }
         if(_loc2_.isShortcut)
         {
            this.api.network.InventoryShortcuts.sendInventoryShortcutMove(_loc2_.position,_loc5_);
         }
         else
         {
            this.api.network.InventoryShortcuts.sendInventoryShortcutAdd(_loc5_,_loc6_);
         }
      default:
         return;
   }
};
_loc1.modelChanged = function(oEvent)
{
   switch(oEvent.eventName)
   {
      case "updateOne":
      case "updateAll":
   }
   if(oEvent.target == this.api.datacenter.Player.Spells)
   {
      if(this._sCurrentTab == "Spells")
      {
         this.updateSpells();
      }
   }
   else if(this._sCurrentTab == "Items")
   {
      this.updateItems();
   }
   else if(this._sCurrentTab == "Sets")
   {
      this.updateSets();
   }
};
_loc1.spellRemove = function(_loc2_)
{
   var _loc3_ = this.api.datacenter.Player.Spells;
   var _loc2_ = _loc3_.findFirstItem("position",_loc2_).item;
   if(_loc2_ == undefined)
   {
      return undefined;
   }
   _loc2_.position = undefined;
   if(this._sCurrentTab != "Spells")
   {
      return undefined;
   }
   this.getContainer(_loc2_).contentData = undefined;
   this.addToQueue({object:this,method:this.setSpellStateOnAllContainers});
};
_loc1.spellMove = function(_loc2_, _loc3_)
{
   var _loc3_ = this.api.datacenter.Player.Spells;
   var _loc2_ = _loc3_.findFirstItem("ID",_loc2_).item;
   if(_loc2_ == undefined)
   {
      return undefined;
   }
   var _loc4_ = _loc3_.findFirstItem("position",_loc3_).item;
   if(_loc4_ != undefined)
   {
      _loc4_.position = undefined;
   }
   _loc2_.position = _loc3_;
   if(this._sCurrentTab != "Spells")
   {
      return undefined;
   }
   this.getContainer(_loc3_).contentData = _loc2_;
   this.addToQueue({object:this,method:this.setSpellStateOnAllContainers});
};
_loc1.updateItems = function()
{
   if(this._sCurrentTab != "Items")
   {
      return undefined;
   }
   var _loc8_ = new Array();
   var _loc5_ = 1;
   _loc5_ = 1;
   while(_loc5_ < dofus["\r\x14"].gapi.controls.MouseShortcuts.MAX_CONTAINER)
   {
      _loc8_[_loc5_] = true;
      _loc5_ += 1;
   }
   var _loc9_ = this.api.datacenter.Player.InventoryShortcuts.getItems();
   var _loc4_;
   var _loc7_;
   var _loc6_;
   for(var _loc10_ in _loc9_)
   {
      _loc4_ = _loc9_[_loc10_];
      if(!_global.isNaN(_loc4_.position))
      {
         _loc7_ = _loc4_.position;
         _loc6_ = this["_ctr" + _loc7_];
         _loc6_.contentData = _loc4_;
         this.setMovieClipTransform(_loc6_.content,_loc4_.findRealItem() ? dofus["\r\x14"].gapi.controls.MouseShortcuts.NO_TRANSFORM : dofus["\r\x14"].gapi.controls.MouseShortcuts.INACTIVE_TRANSFORM);
         _loc8_[_loc7_] = false;
      }
   }
   var _loc3_ = 1;
   while(_loc3_ < dofus["\r\x14"].gapi.controls.MouseShortcuts.MAX_CONTAINER)
   {
      if(_loc8_[_loc3_])
      {
         this["_ctr" + _loc3_].contentData = undefined;
      }
      _loc3_ += 1;
   }
   this.addToQueue({object:this,method:this.setItemStateOnAllContainers});
};
_loc1.setItemStateOnAllContainers = function()
{
   if(this._sCurrentTab != "Items")
   {
      return undefined;
   }
   var _loc4_ = this.api.datacenter.Player.InventoryShortcuts.getItems();
   var _loc3_;
   for(var _loc5_ in _loc4_)
   {
      _loc3_ = _loc4_[_loc5_];
      if(!(_global.isNaN(_loc3_) && _loc5_ < 1))
      {
         this.setItemStateOnContainer(_loc5_);
      }
   }
   this.setSpellStateOnContainer(0);
};
_loc1.setItemStateOnContainer = function(_loc2_)
{
   var _loc3_ = this["_ctr" + _loc2_];
   var _loc2_ = _loc3_.contentData;
   if(_loc2_ == undefined)
   {
      return undefined;
   }
   this.setMovieClipTransform(_loc3_.content,_loc2_.findRealItem() ? dofus["\r\x14"].gapi.controls.MouseShortcuts.NO_TRANSFORM : dofus["\r\x14"].gapi.controls.MouseShortcuts.INACTIVE_TRANSFORM);
   _loc3_.showLabel = _loc2_.label != undefined;
};
_loc1.addProperty("currentOverItem",_loc1.__get__currentOverItem,function()
{
}
);
_global.dofus["\r\x14"].gapi.controls.MouseShortcuts.sCurrentTab = "Items";
_global.dofus["\r\x14"].gapi.controls.MouseShortcuts.MAX_CONTAINER = 31;
_global.dofus["\r\x14"].gapi.controls.MouseShortcuts.VALOR_TAB2 = 31;

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

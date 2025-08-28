var _SafeStr_6 = 645;
var _SafeStr_7 = 1;
var _loc1 = dofus["\r\x14"].gapi.ui.Gifts.prototype;
_loc1.__get__firstGiftInStack = function()
{
   var _loc2_ = this.api.datacenter.Basics.aks_gifts_stack;
   return _loc2_[0];
};
_loc1.__get__isAttributingGifts = function()
{
   return this._bAttributingGifts;
};
_loc1.callClose = function()
{
   if(this._pgWinBackground._visible)
   {
      this.showViewPendingGifts(false);
      return true;
   }
   this.gapi.getUIComponent("ChooseCharacter")._visible = true;
   this.gapi.getUIComponent("CreateCharacter")._visible = true;
   this.unloadThis();
};
_loc1.createChildren = function()
{
   this._pgMovieClips = [this._pgWinBackground,this._pgHeaderRectangle,this._pgLstGifts,this._pgBtnClose,this._pgTxtInfos,this._pgBtnCheckAll,this._pgLblCheckedCount,this._pgBtnChooseCharacter];
   this._visible = false;
   this.showViewPendingGifts(false);
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initTexts});
   this.addToQueue({object:this,method:this.initData});
};
_loc1.addListeners = function()
{
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < 5)
   {
      _loc3_ = this["_ccs" + _loc2_];
      _loc3_.params = {index:_loc2_};
      _loc3_.addEventListener("select",this);
      _loc2_ += 1;
   }
   this._cgGifts.addEventListener("selectItem",this);
   this._cgGifts.multipleContainerSelectionEnabled = false;
   this._btnClose.addEventListener("click",this);
   this._btnSelect.addEventListener("click",this);
   this._btnViewAllGifts.addEventListener("click",this);
   this._pgBtnClose.addEventListener("click",this);
   this._pgBtnChooseCharacter.addEventListener("click",this);
   this._pgBtnCheckAll.addEventListener("click",this);
   this._pgBtnCheckAll.addEventListener("over",this);
   this._pgBtnCheckAll.addEventListener("out",this);
};
_loc1.showViewPendingGifts = function(_loc2_)
{
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < this._pgMovieClips.length)
   {
      _loc3_ = this._pgMovieClips[_loc2_];
      _loc3_._visible = _loc2_;
      _loc2_ += 1;
   }
};
_loc1.initData = function()
{
   var _loc2_ = this.firstGiftInStack;
   var _loc3_;
   if(_loc2_.type !== 1)
   {
      this.checkNextGift();
   }
   else
   {
      this._visible = true;
      this._cgGifts.dataProvider = _loc2_.items;
      this._cgGifts.selectedIndex = 0;
      this._itvItemViewer.itemData = _loc2_.items[0];
      this._ldrGfx.contentPath = _loc2_.gfxUrl;
      this._lblTitleGift.text = _loc2_.items[0].name;
      this._txtDescription.text = _loc2_.items[0].basicDescription;
      _loc2_ = 0;
      while(_loc2_ < 5)
      {
         _loc3_ = this["_ccs" + _loc2_];
         _loc3_.data = this._aSpriteList[_loc2_];
         _loc3_.enabled = this._aSpriteList[_loc2_] != undefined;
         _loc2_ += 1;
      }
      this.refreshGiftsList();
   }
};
_loc1.refreshGiftsList = function()
{
   var _loc11_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc13_ = this.firstGiftInStack;
   _loc13_.forbidPlayerChoice = true;
   _loc13_.playerWantsAttribution = true;
   _loc13_.indexOnGiftsStack = -1;
   _loc13_.addEventListener("giftAttributionStateChanged",this);
   _loc11_.push(_loc13_);
   var _loc9_ = this.api.datacenter.Basics.aks_gifts_stack;
   var _loc8_ = false;
   var _loc10_ = false;
   var _loc5_ = 1;
   this._aPendingAttributionGifts = new Array();
   this._aPendingAttributionGifts.push(_loc13_);
   var _loc3_ = 1;
   var _loc2_;
   while(_loc3_ < _loc9_.length)
   {
      _loc2_ = _loc9_[_loc3_];
      _loc2_.addEventListener("giftAttributionStateChanged",this);
      if(!_loc2_.playerWantsAttribution)
      {
         _loc8_ = true;
      }
      else if(_loc8_)
      {
         _loc2_.playerWantsAttribution = false;
      }
      if(_loc10_)
      {
         _loc2_.forbidPlayerChoice = true;
      }
      else
      {
         _loc2_.forbidPlayerChoice = false;
      }
      if(_loc2_.playerWantsAttribution)
      {
         _loc5_ += 1;
         this._aPendingAttributionGifts.push(_loc2_);
      }
      else
      {
         _loc10_ = true;
      }
      _loc2_.indexOnGiftsStack = _loc3_;
      _loc11_.push(_loc2_);
      _loc3_ += 1;
   }
   this._pgLstGifts.dataProvider = _loc11_;
   var _loc7_ = _loc5_ > 1;
   this._ldrGfx._visible = !_loc7_;
   this._lblGift._visible = !_loc7_;
   this._lblItems._visible = !_loc7_;
   this._lblTitleGift._visible = !_loc7_;
   this._txtDescription._visible = !_loc7_;
   this._cgGifts._visible = !_loc7_;
   this._itvItemViewer._visible = !_loc7_;
   this._mcItvIconBg._visible = !_loc7_;
   this._mcItvEffectsBg._visible = !_loc7_;
   this._mcItvDescBg._visible = !_loc7_;
   this._mcColSeparator._visible = !_loc7_;
   this._mcTopBrownRectangle._visible = !_loc7_;
   var _loc12_;
   var _loc4_;
   var _loc6_;
   if(!_loc7_)
   {
      this._taMultipleGiftsList.text = "";
      this._lblTitle.text = this.api.lang.getText("GIFTS_TITLE");
      this._pgLblCheckedCount.text = this.api.lang.getText("MASS_GIFTS_NOT_CONFIGURED_YET");
      this._pgBtnChooseCharacter.label = this.api.lang.getText("GIFTS_SELECT_CHARACTER_ONE_GIFT");
      this._lblSelectCharacter.text = this.api.lang.getText("GIFT_SELECT_CHARACTER");
   }
   else
   {
      _loc12_ = new Array();
      _loc4_ = 0;
      while(_loc4_ < this._aPendingAttributionGifts.length)
      {
         _loc6_ = this._aPendingAttributionGifts[_loc4_];
         _loc12_.push(_loc6_.items[0].name);
         _loc4_ += 1;
      }
      this._taMultipleGiftsList.text = this.api.lang.getText("GIFTS_MASS_DISTRIBUTION_HELP",[_loc5_,_loc12_.join("\n- ")]);
      this._lblTitle.text = this.api.lang.getText("GIFTS_UI_TITLE_ON_MASS",[_loc5_]);
      this._pgLblCheckedCount.text = this.api.lang.getText("GIFTS_MASS_DISTRIBUTION",[_loc5_]);
      this._pgBtnChooseCharacter.label = this.api.lang.getText("GIFTS_SELECT_CHARACTER_MASS_GIFTS",[_loc5_]);
      this._lblSelectCharacter.text = this.api.lang.getText("GIFTS_SELECT_RECEIVER");
   }
};
_loc1.autoSelectUnselectAllGifts = function()
{
   var _loc2_ = this.api.datacenter.Basics.aks_gifts_stack;
   var _loc4_;
   var _loc5_;
   var _loc3_;
   var _loc6_;
   if(this._aPendingAttributionGifts.length == _loc2_.length)
   {
      _loc4_ = 1;
      while(_loc4_ < _loc2_.length)
      {
         _loc5_ = _loc2_[_loc4_];
         _loc5_.playerWantsAttribution = false;
         _loc4_ += 1;
      }
   }
   else
   {
      _loc3_ = 1;
      while(_loc3_ < _loc2_.length)
      {
         _loc6_ = _loc2_[_loc3_];
         _loc6_.playerWantsAttribution = true;
         _loc3_ += 1;
      }
   }
   this.refreshGiftsList();
};
_loc1.giftAttributionStateChanged = function()
{
   _global.API.kernel.debugConsole("giftAttributionStateChanged on UI");
   this.refreshGiftsList();
};
_loc1.initTexts = function()
{
   this._pgBtnCheckAll.label = this.api.lang.getText("SELECT_UNSELECT_ALL_BUTTON");
   this._lblGift.text = this.api.lang.getText("THE_GIFT");
   this._lblItems.text = this.api.lang.getText("GIFT_CONTENT");
   this._btnClose.label = this.api.lang.getText("CLOSE");
   this._btnViewAllGifts.label = this.api.lang.getText("MY_GIFTS");
   this._btnSelect.label = this.api.lang.getText("SELECT");
   this._pgWinBackground.title = this.api.lang.getText("MY_GIFTS");
   this._pgTxtInfos.text = this.api.lang.getText("GIFTS_VIEWER_INFOS");
};
_loc1.checkNextGift = function()
{
   var _loc3_;
   if(!this._bAttributingGifts && (this._nCurrentGiftsToAttributeCount > 1 && this._nCurrentGiftsToAttributeCount == this._nTotalGiftsToAttributeCount))
   {
      _loc3_ = this["_ccs" + this._nSelectedIndex].data.name;
      this.api.kernel.showMessage(this.api.lang.getText("INFORMATIONS"),this.api.lang.getText("GIFTS_MASS_DISTRIBUTION_FINISHED_SUCCESS",[_loc3_,this._nTotalGiftsToAttributeCount]),"ERROR_BOX");
   }
   var _loc5_;
   if(this._bAttributingGifts && this._nCurrentGiftsToAttributeCount < this._nTotalGiftsToAttributeCount)
   {
      _loc5_ = _global.setTimeout(this,"\x16\x01",200,this._nLastAttributionCharacterID);
   }
   else if(this.api.datacenter.Basics.aks_gifts_stack.length != 0)
   {
      this.api.ui.unloadUIComponent("WaitingMessage");
      this.gapi.loadUIComponent("Gifts","Gifts",{spriteList:this._aSpriteList},{bForceLoad:true});
   }
   else
   {
      this.api.ui.unloadUIComponent("WaitingMessage");
      this.gapi.getUIComponent("ChooseCharacter")._visible = true;
      this.gapi.getUIComponent("ChooseCharacter").verifyHiddenGifts();
      this.gapi.getUIComponent("CreateCharacter")._visible = true;
      this.unloadThis();
   }
};
_loc1.click = function(_loc2_)
{
   var _loc4_;
   var _loc3_;
   var _loc5_;
   var _loc7_;
   var _loc6_;
   switch(_loc2_.target)
   {
      case this._pgBtnCheckAll:
         this.autoSelectUnselectAllGifts();
         break;
      case this._pgBtnClose:
      case this._pgBtnChooseCharacter:
         this.showViewPendingGifts(false);
         break;
      case this._btnViewAllGifts:
         this.showViewPendingGifts(!this._pgWinBackground._visible);
         break;
      case this._btnClose:
         this.callClose();
         break;
      case this._btnSelect:
         if(!_global.isNaN(this._nSelectedIndex))
         {
            _loc4_ = this._aPendingAttributionGifts.length;
            _loc3_ = this["_ccs" + this._nSelectedIndex].data.name;
            _loc5_ = _loc4_ > 1;
            if(_loc5_)
            {
               this.api.kernel.showMessage(this.api.lang.getText("MY_GIFTS"),this.api.lang.getText("GIFT_MASS_ATTRIBUTION_CONFIRMATION",[_loc4_,_loc3_]),"CAUTION_YESNO",{name:"GiftAttribution",listener:this,params:{charId:this["_ccs" + this._nSelectedIndex].data.id}});
            }
            else
            {
               _loc7_ = this.firstGiftInStack;
               _loc6_ = _loc7_.items[0];
               this.api.kernel.showMessage(this.api.lang.getText("THE_GIFT"),this.api.lang.getText("GIFT_ATTRIBUTION_CONFIRMATION",[_loc6_.name,_loc3_]),"CAUTION_YESNO",{name:"GiftAttribution",listener:this,params:{charId:this["_ccs" + this._nSelectedIndex].data.id}});
            }
         }
         else
         {
            this.api.kernel.showMessage(undefined,this.api.lang.getText("SELECT_CHARACTER"),"ERROR_BOX",{name:"NoSelect"});
         }
      default:
         return;
   }
};
_loc1.over = function()
{
   if(_loc2_.target == this._pgBtnCheckAll)
   {
      this.api.ui.showTooltip(this.api.lang.getText("SELECT_UNSELECT_ALL_BUTTON_HELP"),_loc2_.target,-40,{bXLimit:true,bYLimit:false});
   }
};
_loc1.out = function()
{
   if(_loc2_.target == this._pgBtnCheckAll)
   {
      this.api.ui.hideTooltip();
   }
};
_loc1.overItem = function(_loc2_)
{
   var _loc2_ = _loc2_.target;
   var _loc1_ = _loc2_.contentData;
   _loc1_.showStatsTooltip(_loc2_,_loc1_.style);
};
_loc1.outItem = function()
{
   this.gapi.hideTooltip();
};
_loc1.yes = function(_loc2_)
{
   if(_loc2_.target._name == "AskYesNoGiftAttribution")
   {
      this["\x16\x01"](_loc2_.params.charId);
   }
};
_loc1["\x16\x01"] = function(nCharID)
{
   var _loc2_ = this.api.datacenter.Basics.aks_gifts_stack.shift();
   if(!this._bAttributingGifts)
   {
      this._bAttributingGifts = true;
      this._nCurrentGiftsToAttributeCount = 0;
      this._nTotalGiftsToAttributeCount = this._aPendingAttributionGifts.length;
   }
   this._nLastAttributionCharacterID = nCharID;
   this._nCurrentGiftsToAttributeCount++;
   if(this._nCurrentGiftsToAttributeCount == this._nTotalGiftsToAttributeCount)
   {
      this._bAttributingGifts = false;
   }
   this.api.network.Account.attributeGiftToCharacter(_loc2_.id,nCharID);
   this._visible = false;
   this.api.ui.loadUIComponent("WaitingMessage","WaitingMessage",{text:this.api.lang.getText("WAITING_MSG_RECORDING") + " (" + this.api.lang.getText("GIFT") + " " + this._nCurrentGiftsToAttributeCount + "/" + this._nTotalGiftsToAttributeCount + ")"},{bAlwaysOnTop:true,bForceLoad:true});
};
_loc1.addProperty("isAttributingGifts",_loc1.__get__isAttributingGifts,function()
{
}
);
_loc1.addProperty("firstGiftInStack",_loc1.__get__firstGiftInStack,function()
{
}
);
ASSetPropFlags(_loc1_,null,1);
_loc1._aPendingAttributionGifts = new Array();
_loc1._nCurrentGiftsToAttributeCount = 0;
_loc1._nTotalGiftsToAttributeCount = 0;

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

var _SafeStr_6 = 905;
var _SafeStr_7 = 1;
var _loc1 = dofus["\r\x14"].gapi.ui.Banner.prototype;
_loc1.__get__useFlashChat = function()
{
   return this._bUseFlashChat;
};
_loc1.addProperty("useFlashChat",_loc1.__get__useFlashChat,function()
{
}
);
_loc1.createChildren = function()
{
   this._btnFights._visible = false;
   this.addToQueue({object:this,method:this.hideEpisodicContent});
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initData});
   this.showPoints(false);
   this._btnRecompensas._visible = false;
   this.showNextTurnButton(false);
   this.showGiveUpButton(false);
   this._mcRightPanelPlacer._visible = false;
   this._mcCircleXtraPlacer._visible = false;
   this.api.ui.unloadUIComponent("FightOptionButtons");
   this.api.kernel.KeyManager.addShortcutsListener("onShortcut",this);
   this.api.kernel.KeyManager.addKeysListener("onKeys",this);
   this.api.kernel.SpeakingItemsManager.triggerEvent(dofus["\x0b\b"].SpeakingItemsManager.SPEAK_TRIGGER_ON_CONNECT);
   this.api.network.Game.nLastMapIdReceived = -1;
   this._txtConsole.text = "";
   this._txtConsole.onSetFocus = function()
   {
      this._parent.onSetFocus();
   };
   this._txtConsole.onKillFocus = function()
   {
      this._parent.onKillFocus();
   };
   this._txtConsole.maxChars = dofus.Constants.MAX_MESSAGE_LENGTH + dofus.Constants.MAX_MESSAGE_LENGTH_MARGIN;
   ank.battlefield["\x1c\n"].useCacheAsBitmapOnStaticAnim = this.api.lang.getConfigText("USE_CACHEASBITMAP_ON_STATICANIM");
   var _loc2_ = this.api.datacenter.Basics.forceFlashChat || (!this.api.kernel.OptionsManager.getOption("EnableWidescreenPanels") || !this.api.electron.isShowingWidescreenPanel);
   this.addToQueue({object:this,method:this.configureUseFlashChat,params:[_loc2_]});
   k = 0;
   while(k < 10)
   {
      duplicateMovieClip(this.snow,"snow" + k,16384 + k);
      k++;
   }
   this._btnOgrina._visible = false;
   this._btnPase._visible = false;
   this._btnLogin._visible = false;
   this._btnPrestigio._visible = false;
   this._btnRuleta._visible = false;
};
_loc1.setChatPrefix = function(sPrefix, bFocusTxtCommand)
{
   if(bFocusTxtCommand == undefined)
   {
      bFocusTxtCommand = true;
   }
   if(sPrefix == "")
   {
      sPrefix = "/s";
   }
   this._sChatPrefix = sPrefix;
   if(sPrefix != "/s")
   {
      this._btnHelp.label = sPrefix;
      this._btnHelp.icon = "";
   }
   else
   {
      this._btnHelp.label = "";
      this._btnHelp.icon = "UI_BannerChatCommandAll";
   }
   this.api.electron.retroChatSetPrefix(sPrefix);
   if(bFocusTxtCommand)
   {
      this.addToQueue({object:this,method:this.placeCursorAtTheEnd});
   }
};
_loc1.openChatPrefixMenu = function(oCustomPopupPosition)
{
   var _loc3_ = this.api.lang.getConfigText("CHAT_FILTERS");
   var _loc2_ = this.api.ui.createPopupMenu();
   _loc2_.addStaticItem(this.api.lang.getText("CHAT_PREFIX"));
   _loc2_.addItem(this.api.lang.getText("DEFAUT") + " (/s)",this,this.setChatPrefix,["/s"]);
   _loc2_.addItem(this.api.lang.getText("TEAM") + " (/t)",this,this.setChatPrefix,["/t"],this.api.datacenter.Game.isFight);
   _loc2_.addItem(this.api.lang.getText("PARTY") + " (/p)",this,this.setChatPrefix,["/p"],this.api.ui.getUIComponent("Party") != undefined);
   _loc2_.addItem(this.api.lang.getText("GUILD") + " (/g)",this,this.setChatPrefix,["/g"],this.api.datacenter.Player.guildInfos != undefined);
   if(_loc3_[4])
   {
      _loc2_.addItem(this.api.lang.getText("ALIGNMENT") + " (/a)",this,this.setChatPrefix,["/a"],this.api.datacenter.Player.alignment.index != 0);
   }
   if(_loc3_[5])
   {
      _loc2_.addItem(this.api.lang.getText("RECRUITMENT") + " (/r)",this,this.setChatPrefix,["/r"]);
   }
   if(_loc3_[6])
   {
      _loc2_.addItem(this.api.lang.getText("TRADE") + " (/b)",this,this.setChatPrefix,["/b"]);
   }
   if(_loc3_[7])
   {
      _loc2_.addItem(this.api.lang.getText("MEETIC") + " (/i)",this,this.setChatPrefix,["/i"]);
   }
   if(this.api.datacenter.Player.isAuthorized)
   {
      _loc2_.addItem(this.api.lang.getText("PRIVATE_CHANNEL") + " (/q)",this,this.setChatPrefix,["/q"]);
   }
   _loc2_.addItem(this.api.lang.getText("HELP"),this,this.displayChatHelp,[]);
   if(this.api.electron.enabled)
   {
      _loc2_.addItem(this.api.lang.getText("OPEN_EXTERNAL_CHAT"),dofus["\x0f\t"],dofus["\x0f\t"].retroChatOpen,[]);
   }
   if(oCustomPopupPosition != undefined)
   {
      _loc2_.show(oCustomPopupPosition.x,oCustomPopupPosition.y,true);
   }
   else
   {
      _loc2_.show(this._btnHelp._x,this._btnHelp._y,true);
   }
};
_loc1.showRightPanel = function(sPanelName, oParams)
{
   if(this._mcRightPanel.className == sPanelName)
   {
      return undefined;
   }
   if(this._mcRightPanel != undefined)
   {
      this.hideRightPanel();
   }
   var _loc4_ = this.chat.fightSpectatorReplacementPanel;
   _global.API.kernel.debugConsole(_loc4_ != undefined);
   if(_loc4_ != undefined)
   {
      _loc4_.update(oParams.data);
   }
   else if(this.api.kernel.OptionsManager.getOption("SpriteInfos"))
   {
      _global.API.kernel.debugConsole("Check " + this.chat.replacementPanelsManager.currentReplacementPanel);
      if(this.chat.replacementPanelsManager.currentReplacementPanel == dofus["\r\x14"].gapi.ui.ChatReplacementPanelsManager.SHORTCUTS)
      {
         _global.API.kernel.debugConsole("Check showMiniMap");
         this.chat.shortcutsReplacementPanel.showMiniMap(false);
         this.chat.shortcutsReplacementPanel.updateSprite(oParams.data);
      }
      else
      {
         this.chat.useTemporaryReplacementPanel(dofus["\r\x14"].gapi.ui.ChatReplacementPanelsManager.FULL_WIDTH_FIGHTER_EFFECTS,[oParams.data]);
      }
   }
   this._btnSpellsGridOpenClose._visible = false;
   oParams._x = this._mcRightPanelPlacer._x;
   oParams._y = this._mcRightPanelPlacer._y;
   var _loc5_ = this.attachMovie(sPanelName,"_mcRightPanel",this.getNextHighestDepth(),oParams);
   _loc5_.swapDepths(this._mcRightPanelPlacer);
};
_loc1.hideRightPanel = function()
{
   if(this._mcRightPanel != undefined)
   {
      this._mcRightPanel.swapDepths(this._mcRightPanelPlacer);
      this._mcRightPanel.removeMovieClip();
      this._btnSpellsGridOpenClose._visible = true;
   }
};
_loc1.askShowAutoCompleteResult = function()
{
   Selection.setFocus(null);
   if(this._nAutoCompleteTimeout != undefined)
   {
      _global.clearTimeout(this._nAutoCompleteTimeout);
   }
   var _loc3_ = _global.setTimeout(this,"doAutoComplete",100);
   this._nAutoCompleteTimeout = _loc3_;
};
_loc1.doChatWhisperHistoryUp = function()
{
   this._txtConsole.text = this.api.kernel.Console.getWhisperHistoryUp();
   this.addToQueue({object:this,method:this.placeCursorAtTheEnd});
   this.api.electron.retroChatSetPromptText(this._txtConsole.text);
};
_loc1.doChatWhisperHistoryDown = function()
{
   this._txtConsole.text = this.api.kernel.Console.getWhisperHistoryDown();
   this.addToQueue({object:this,method:this.placeCursorAtTheEnd});
   this.api.electron.retroChatSetPromptText(this._txtConsole.text);
};
_loc1.doChatHistoryUp = function()
{
   var _loc2_ = this.api.kernel.Console.getHistoryUp();
   if(_loc2_ != undefined)
   {
      this.api.datacenter.Basics.chatParams = _loc2_.params;
      this._txtConsole.text = _loc2_.value;
   }
   this.addToQueue({object:this,method:this.placeCursorAtTheEnd});
   this.api.electron.retroChatSetPromptText(this._txtConsole.text);
};
_loc1.doChatHistoryDown = function()
{
   var _loc2_ = this.api.kernel.Console.getHistoryDown();
   if(_loc2_ != undefined)
   {
      this.api.datacenter.Basics.chatParams = _loc2_.params;
      this._txtConsole.text = _loc2_.value;
   }
   else
   {
      this._txtConsole.text = "";
   }
   this.addToQueue({object:this,method:this.placeCursorAtTheEnd});
   this.api.electron.retroChatSetPromptText(this._txtConsole.text);
};
_loc1.placeCursorAtTheEnd = function()
{
   if(!this._bUseFlashChat)
   {
      return undefined;
   }
   Selection.setFocus(this._txtConsole);
   Selection.setSelection(this._txtConsole.text.length,dofus.Constants.MAX_MESSAGE_LENGTH + dofus.Constants.MAX_MESSAGE_LENGTH_MARGIN);
};
_loc1.doAutoComplete = function()
{
   var _loc3_ = [];
   var _loc2_ = this.api.datacenter.Sprites.getItems();
   for(var _loc5_ in _loc2_)
   {
      if(_loc2_[_loc5_] instanceof dofus.datacenter["\x13\x01"])
      {
         _loc3_.push(_loc2_[_loc5_].name);
      }
   }
   var _loc4_ = this.api.kernel.Console.autoCompletion(_loc3_,this._txtConsole.text);
   if(!_loc4_.isFull)
   {
      if(_loc4_.list == undefined || _loc4_.list.length == 0)
      {
         this.api.sounds.events.onError();
      }
      else
      {
         this.api.ui.showTooltip(_loc4_.list.sort().join(", "),0,520);
      }
   }
   this._txtConsole.text = _loc4_.result + (!_loc4_.isFull ? "" : " ");
   this.api.electron.retroChatSetPromptText(this._txtConsole.text);
   this.placeCursorAtTheEnd();
};
_loc1.insertChat = function(sText)
{
   if(this._bUseFlashChat)
   {
      this._txtConsole.text += sText;
   }
   else
   {
      this.api.electron.retroChatInsertPromptText(sText);
   }
};
_loc1.isChatFocus = function()
{
   return this._bUseFlashChat && eval(Selection.getFocus())._name == "_txtConsole";
};
_loc1.configureUseFlashChat = function(bUse)
{
   this._bUseFlashChat = bUse;
   this._cChat.useReplacementPanel(bUse ? dofus["\r\x14"].gapi.ui.ChatReplacementPanelsManager.NO_REPLACEMENT_PANEL : this.api.kernel.OptionsManager.getOption("chatReplacementPanel"));
   this._txtConsole._visible = bUse;
   this._mcBgTxtConsole._visible = bUse;
   this._cChat._btnOpenClose._visible = bUse;
   this._cChat._btnHelpForPanel._visible = !bUse;
   this._btnHelp._visible = bUse;
   if(!bUse)
   {
      this._cChat.open(true);
   }
};
_loc1.loadHeroInformation = function(sData)
{
   this._oData = sData;
   this._btnFights._visible = false;
   this.addToQueue({object:this,method:this.hideEpisodicContent});
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initData});
   this.showPoints(false);
   this._btnRecompensas._visible = false;
   this.showNextTurnButton(false);
   this.showGiveUpButton(false);
   this._mcRightPanelPlacer._visible = false;
   this._mcCircleXtraPlacer._visible = false;
   this.api.ui.unloadUIComponent("FightOptionButtons");
   this.api.kernel.KeyManager.addShortcutsListener("onShortcut",this);
   this.api.kernel.KeyManager.addKeysListener("onKeys",this);
   this.api.kernel.SpeakingItemsManager.triggerEvent(dofus["\x0b\b"].SpeakingItemsManager.SPEAK_TRIGGER_ON_CONNECT);
   this.api.network.Game.nLastMapIdReceived = -1;
   this._txtConsole.text = "";
   this._txtConsole.onSetFocus = function()
   {
      this._parent.onSetFocus();
   };
   this._txtConsole.onKillFocus = function()
   {
      this._parent.onKillFocus();
   };
   this._txtConsole.maxChars = dofus.Constants.MAX_MESSAGE_LENGTH + dofus.Constants.MAX_MESSAGE_LENGTH_MARGIN;
   ank.battlefield["\x1c\n"].useCacheAsBitmapOnStaticAnim = this.api.lang.getConfigText("USE_CACHEASBITMAP_ON_STATICANIM");
   k = 0;
   while(k < 10)
   {
      duplicateMovieClip(this.snow,"snow" + k,16384 + k);
      k++;
   }
   this._btnOgrina._visible = false;
   this._btnPase._visible = false;
   this._btnLogin._visible = false;
   this._btnPrestigio._visible = false;
   this._btnRuleta._visible = false;
};
_loc1._nIsHeroCreation = false;
_loc1.__set__isHeroCreation = function(nIsHeroCreation)
{
   this._nIsHeroCreation = nIsHeroCreation;
};
_loc1.__get__isHeroCreation = function()
{
   if(this._nIsHeroCreation == undefined)
   {
      return false;
   }
   return this._nIsHeroCreation;
};
_loc1.__get__currentOverItem = function()
{
   return this._msShortcuts.currentOverItem;
};
_loc1.createSpellActionPopupMenu = function(_loc2_)
{
   var _loc3_ = this.api.ui.createPopupMenu();
   _loc3_.addItem(this.api.lang.getText("REMOVE_SPELL"),this.api.network.Spells,this.api.network.Spells.spellRemove,[_loc2_.position],!_loc2_.isUndeletable);
   _loc3_.show(_root._xmouse,_root._ymouse,true);
};
_loc1.createInventoryShortcutItemActionPopupMenu = function(oInventoryShortcut)
{
   var _loc3_ = this.api.ui.createPopupMenu();
   _loc3_.addItem(this.api.lang.getText("REMOVE_ITEM"),this.api.network.InventoryShortcuts,this.api.network.InventoryShortcuts.sendInventoryShortcutRemove,[oInventoryShortcut.position]);
   _loc3_.show(_root._xmouse,_root._ymouse,true);
};
this._nIsHeroCreation = false;
_loc1.Cargo = function()
{
   if(!this._nIsHeroCreation)
   {
      this.api.network.send("wb");
   }
};
_loc1.ocutalForceButtones = function(_loc2_)
{
   this._btnAntiLagTp._visible = !_global.NOBUTTONS;
};
_loc1.setMovableBarSize = function(_loc2_)
{
   this._mcbMovableBar.size = _loc2_;
   this._mcbMovableBar.forceHorizontal();
};
_loc1.generateMenuList = function(sData)
{
   this.listMenu = sData;
};
_loc1.activarRecompensa = function()
{
   this._btnRecompensas._visible = true;
};
_loc1.ocultarRecompensa = function()
{
   this._btnRecompensas._visible = false;
};
_loc1.displayMovableBar = function(bShow)
{
   if(bShow == undefined)
   {
      bShow = this._mcbMovableBar == undefined;
   }
   var _loc5_;
   var _loc3_;
   var _loc2_;
   if(bShow)
   {
      if(this._mcbMovableBar._name != undefined)
      {
         return undefined;
      }
      this._mcbMovableBar = this.api.ui.loadUIComponent("MovableContainerBar","MovableBar",[],{bAlwaysOnTop:true});
      this._mcbMovableBar.addEventListener("drawBar",this);
      this._mcbMovableBar.addEventListener("drop",this);
      this._mcbMovableBar.addEventListener("dblClick",this);
      _loc5_ = {left:0,top:0,right:this.gapi.screenWidth,bottom:this.gapi.screenHeight};
      _loc3_ = this.api.kernel.OptionsManager.getOption("MovableBarSize");
      _loc2_ = this.api.kernel.OptionsManager.getOption("MovableBarCoord");
      _loc2_ = _loc2_ ? _loc2_ : {x:0,y:(this.gapi.screenHeight - this._mcbMovableBar._height) / 2};
      this._mcbMovableBar.forceHorizontal();
      this.addToQueue({object:this._mcbMovableBar,method:this._mcbMovableBar.setOptions,params:[16,20,_loc5_,_loc3_,_loc2_]});
   }
   else
   {
      this.api.ui.unloadUIComponent("MovableBar");
   }
};
_loc1.botones = function(sDate)
{
   this._btnOgrina._visible = sDate;
   this._btnPase._visible = sDate;
   this._btnLogin._visible = sDate;
   this._btnRuleta._visible = sDate;
   this._btnPrestigio._visible = sDate;
};
_loc1.botonesnormal = function(sDate)
{
   this._btnStatsJob._visible = sDate;
   this._btnSpells._visible = sDate;
   this._btnInventory._visible = sDate;
   this._btnQuests._visible = sDate;
   this._btnMap._visible = sDate;
   this._btnFriends._visible = sDate;
   this._btnGuild._visible = sDate;
   this._btnMount._visible = sDate;
   this._btnPvP._visible = sDate;
};
_loc1.addListeners = function()
{
   this._btnOneWindow.addEventListener("click",this);
   this._btnTacticoMaitre.addEventListener("click",this);
   this._btnAntiLagTp.addEventListener("click",this);
   this._btnOnFeed.addEventListener("click",this);
   this._btnIpDrop.addEventListener("click",this);
   this._btnTemporis.addEventListener("click",this);
   this._btnTPwar.addEventListener("click",this);
   this._btnShow.addEventListener("click",this);
   this._btnPass.addEventListener("click",this);
   this._btnFeedUp.addEventListener("click",this);
   this._btnTacticoMaitre.addEventListener("click",this);
   this._btnAntiLagTp.addEventListener("click",this);
   this._btnLeaderIP.addEventListener("click",this);
   this._btnIpDrop.addEventListener("click",this);
   this._btnDungeon.addEventListener("click",this);
   this._btnObjeGlobalFight.addEventListener("click",this);
   this.objetivodesc._visible = false;
   this.objetivodesc.btncompletar.addEventListener("click",this);
   this.objetivodesc.btnentregar.addEventListener("click",this);
   this.panelobjev.generalObjetivos.Obj.addEventListener("click",this);
   this.panelobjev.generalObjetivos.Obj.addEventListener("click",this);
   this.panelobjev.generalObjetivos.btnCompletarObj.addEventListener("click",this);
   this.panelobjev.generalObjetivos.btnCompletarObj.label = this.api.lang.getText("OBJETIVOS_ACCEPT");
   this.objetivodesc.btnentregar.label = this.api.lang.getText("OBJETIVOS_DELIVER");
   this.objetivodesc.btncompletar.label = this.api.lang.getText("OBJETIVOS_COMPLET");
   this._btnObjetivos2._visible = false;
   this._btnObjetivos._visible = true;
   this._cChat._btnHelpForPanel.addEventListener("click",this);
   this._cChat._btnHelpForPanel.addEventListener("over",this);
   this._cChat._btnHelpForPanel.addEventListener("out",this);
   this._btnGrupo.addEventListener("click",this);
   this._btnMenuList.addEventListener("click",this);
   this._btnPanel.addEventListener("click",this);
   this._btnObje.addEventListener("click",this);
   this._btnObjetivos.addEventListener("click",this);
   this._btnObjetivos2.addEventListener("click",this);
   this.objetivodesc.cerrar.addEventListener("click",this);
   this._btnPvP.addEventListener("click",this);
   this._btnMount.addEventListener("click",this);
   this._btnGuild.addEventListener("click",this);
   this._btnStatsJob.addEventListener("click",this);
   this._btnSpells.addEventListener("click",this);
   this._btnControlInv.addEventListener("click",this);
   this._btnInventory.addEventListener("click",this);
   this._btnQuests.addEventListener("click",this);
   this._btnMap.addEventListener("click",this);
   this._btnFriends.addEventListener("click",this);
   this._btnFights.addEventListener("click",this);
   this._btnHelp.addEventListener("click",this);
   this._btnPvP.addEventListener("over",this);
   this._btnMount.addEventListener("over",this);
   this._btnGuild.addEventListener("over",this);
   this._btnStatsJob.addEventListener("over",this);
   this._btnSpells.addEventListener("over",this);
   this._btnInventory.addEventListener("over",this);
   this._btnQuests.addEventListener("over",this);
   this._btnMap.addEventListener("over",this);
   this._btnFriends.addEventListener("over",this);
   this._btnFights.addEventListener("over",this);
   this._btnHelp.addEventListener("over",this);
   this._btnPvP.addEventListener("out",this);
   this._btnMount.addEventListener("out",this);
   this._btnGuild.addEventListener("out",this);
   this._btnStatsJob.addEventListener("out",this);
   this._btnSpells.addEventListener("out",this);
   this._btnInventory.addEventListener("out",this);
   this._btnQuests.addEventListener("out",this);
   this._btnMap.addEventListener("out",this);
   this._btnFriends.addEventListener("out",this);
   this._btnFights.addEventListener("out",this);
   this._btnHelp.addEventListener("out",this);
   this._btnBonus.addEventListener("click",this);
   this._btnBonus.addEventListener("over",this);
   this._btnBonus.addEventListener("out",this);
   this._btnStatsJob.tabIndex = 0;
   this._btnSpells.tabIndex = 1;
   this._btnInventory.tabIndex = 2;
   this._btnQuests.tabIndex = 3;
   this._btnMap.tabIndex = 4;
   this._btnFriends.tabIndex = 5;
   this._btnGuild.tabIndex = 6;
   this.api.datacenter.Player.addEventListener("huntMatchmakingStatusChanged",this);
   this._ccChrono.addEventListener("finalCountDown",this);
   this._ccChrono.addEventListener("beforeFinalCountDown",this);
   this._ccChrono.addEventListener("tictac",this);
   this._ccChrono.addEventListener("finish",this);
   this._cChat.addEventListener("filterChanged",this);
   this._cChat.addEventListener("selectSmiley",this);
   this._cChat.addEventListener("selectEmote",this);
   this._cChat.addEventListener("href",this);
   this._oData.addEventListener("lpChanged",this);
   this._oData.addEventListener("lpMaxChanged",this);
   this._btnNextTurn.addEventListener("click",this);
   this._btnNextTurn.addEventListener("over",this);
   this._btnNextTurn.addEventListener("out",this);
   this._btnGiveUp.addEventListener("click",this);
   this._btnGiveUp.addEventListener("over",this);
   this._btnGiveUp.addEventListener("out",this);
   this._oData.SpellsManager.addEventListener("spellLaunched",this);
   this._oData.SpellsManager.addEventListener("nextTurn",this);
   this._pvAP.addEventListener("over",this);
   this._pvAP.addEventListener("out",this);
   this._pvMP.addEventListener("over",this);
   this._pvMP.addEventListener("out",this);
   this._oData.Spells.addEventListener("modelChanged",this);
   this._oData.Inventory.addEventListener("modelChanged",this);
   this.notify._mcNotif4._btnOpen.addEventListener("click",this);
   this.notify._mcNotif4.cerrarNot.addEventListener("click",this);
   this._hHeart.onRollOver = function()
   {
      this._parent.over({target:this});
   };
   this._hHeart.onRollOut = function()
   {
      this._parent.out({target:this});
   };
   this._hHeart.onRelease = function()
   {
      this.toggleDisplay();
   };
   var banner = this;
   this._mcCircleXtraMaskBig.onRelease = function()
   {
      var _loc2_ = {};
      _loc2_.target = this;
      banner.click(_loc2_);
   };
   this.SubMenu._visible = false;
   this._btnAlmanax._visible = false;
   this._btnBigStore._visible = false;
   this._btnKoli._visible = false;
   this._btnDailyDash._visible = false;
   this.mostrarBotones();
   this.addToQueue({object:this,method:this.Cargo});
};
_loc1.activarRecompensa = function()
{
   this._btnRecompensas._visible = true;
};
_loc1.ocultarRecompensa = function()
{
   this._btnRecompensas._visible = false;
};
_loc1.ActualizarBarras = function()
{
   this._msShortcuts.Actualizar();
};
_loc1.removerData = function()
{
   this._oData.data.removeEventListener("lpChanged",this);
   this._oData.data.removeEventListener("apChanged",this);
   this._oData.data.removeEventListener("mpChanged",this);
};
_loc1.actualizarData = function()
{
   this._oData.data.addEventListener("lpChanged",this);
   this._oData.data.addEventListener("apChanged",this);
   this._oData.data.addEventListener("mpChanged",this);
   this.apChanged({value:Math.max(0,this._oData.data.AP)});
   this.mpChanged({value:Math.max(0,this._oData.data.MP)});
};
_loc1.updatePvPButtonState = function()
{
   var _loc2_ = this.api.datacenter.Player.huntMatchmakingStatus;
   if(_loc2_ == undefined)
   {
      return undefined;
   }
   var _loc3_ = _loc2_.currentStatus;
   switch(_loc3_)
   {
      case "WAITING_FOR_TARGET":
         this._btnPvP.backgroundDown = "ButtonBannerRoundInSearchDown";
         this._btnPvP.backgroundUp = "ButtonBannerRoundInSearchUp";
         break;
      case "WAITING_FOR_START_CONFIRMATION":
         this._btnPvP.backgroundDown = "ButtonBannerRoundWaitResponseDown";
         this._btnPvP.backgroundUp = "ButtonBannerRoundWaitResponseUp";
         break;
      case "WAITING_FOR_CONFIRMATION_HURRY":
         this._btnPvP.backgroundDown = "ButtonBannerRoundWaitResponseDown";
         this._btnPvP.backgroundUp = "ButtonBannerRoundWaitResponseUp";
         break;
      case "WAITING_FOR_START_CONFIRMATION_TIMEOUT":
      case "PLAYER_LEFT_MATCHMAKING":
      case "HUNT_STARTED":
         this._btnPvP.backgroundDown = "ButtonBannerRoundDown";
         this._btnPvP.backgroundUp = "ButtonBannerRoundUp";
      default:
         return;
   }
};
_loc1.huntMatchmakingStatusChanged = function()
{
   this.updatePvPButtonState();
};
_loc1.href = function(_loc2_)
{
   var _loc3_ = _loc2_.params.split(",");
   var _loc4_;
   switch(_loc3_[0])
   {
      case "HunterAcceptPvPHunt":
         this.addToQueue({object:this.api.network.Game,method:this.api.network.Game.hunterAcceptPvPHunt});
         break;
      case "OpenPayZoneDetails":
         this.addToQueue({object:this.gapi,method:this.gapi.loadUIComponent,params:["PayZoneDialog2","PayZoneDialog2",{name:"El Pemy",gfx:"9059",dialogID:dofus["\r\x14"].gapi.ui.PayZoneDialog.PAYZONE_DETAILS},{bForceLoad:true}]});
         break;
      case "ShowPlayerPopupMenu":
         if(_loc3_[2] != undefined && (String(_loc3_[2]).length > 0 && _loc3_[2] != ""))
         {
            this.addToQueue({object:this.api.kernel.GameManager,method:this.api.kernel.GameManager.showPlayerPopupMenu,params:[undefined,_global.unescape(_loc3_[1]),null,null,null,_loc3_[2],this.api.datacenter.Player.isAuthorized]});
         }
         else
         {
            this.addToQueue({object:this.api.kernel.GameManager,method:this.api.kernel.GameManager.showPlayerPopupMenu,params:[undefined,_global.unescape(_loc3_[1]),null,null,null,null,this.api.datacenter.Player.isAuthorized]});
         }
         break;
      case "ShowMessagePopupMenu":
         if(_loc3_[3] != undefined && (String(_loc3_[3]).length > 0 && _loc3_[3] != ""))
         {
            this.addToQueue({object:this.api.kernel.GameManager,method:this.api.kernel.GameManager.showMessagePopupMenu,params:[_loc3_[1],_global.unescape(_loc3_[2]),_loc3_[3]]});
         }
         else
         {
            this.addToQueue({object:this.api.kernel.GameManager,method:this.api.kernel.GameManager.showMessagePopupMenu,params:[_loc3_[1],_global.unescape(_loc3_[2])]});
         }
         break;
      case "ShowItemViewer":
         _loc4_ = this.api.kernel.ChatManager.getItemFromBuffer(Number(_loc3_[1]));
         if(_loc4_ == undefined)
         {
            this.addToQueue({object:this.api.kernel,method:this.api.kernel.showMessage,params:[this.api.lang.getText("ERROR_WORD"),this.api.lang.getText("ERROR_ITEM_CANT_BE_DISPLAYED"),"ERROR_BOX"]});
         }
         else
         {
            this.addToQueue({object:this.api.ui,method:this.api.ui.loadUIComponent,params:["ItemViewer","ItemViewer",{item:_loc4_},{bAlwaysOnTop:true}]});
         }
         break;
      case "updateCompass":
         this.api.kernel.GameManager.updateCompass(Number(_loc3_[1]),Number(_loc3_[2]));
         break;
      case "OpenGuildTaxCollectors":
         this.addToQueue({object:this.gapi,method:this.gapi.loadUIAutoHideComponent,params:["Guild","Guild",{currentTab:"TaxCollectors"},{bStayIfPresent:true}]});
         break;
      case "ShowLinkWarning":
         this.addToQueue({object:this.api.ui,method:this.api.ui.loadUIComponent,params:["AskLinkWarning","AskLinkWarning",{text:this.api.lang.getText(_loc3_[1])}]});
      default:
         return;
   }
};
_loc1.mostrarBotones = function()
{
   this._btnTacticoMaitre._visible = this.api.datacenter.Game.isFight == true;
   this._btnObje._visible = this.api.datacenter.Game.isFight == false;
   this._btnPass._visible = this.api.datacenter.Game.isFight == false;
   this._btnAntiLagTp._visible = this.api.datacenter.Game.isFight == false;
   this._btnControlInv._visible = this.api.datacenter.Game.isFight == false;
   this._btnPass._visible = this.api.datacenter.Game.isFight == false;
   this._btnLeaderIP._visible = this.api.datacenter.Game.isFight == false;
   this._btnObjeGlobalFight._visible = this.api.datacenter.Game.isFight == false;
   this._btnIpDrop._visible = this.api.datacenter.Game.isFight == false;
   this._btnDungeon._visible = this.api.datacenter.Game.isFight == false;
   this._btnFeedUp._visible = this.api.datacenter.Game.isFight == false;
};
_loc1.getCurrentPercent = function()
{
   var _loc2_ = Math.floor((this.api.datacenter.Player.XP - this.api.datacenter.Player.XPlow) / (this.api.datacenter.Player.XPhigh - this.api.datacenter.Player.XPlow) * 100) + "%";
   return _loc2_;
};
_loc1.showCircleXtra = function(_loc2_, _loc3_, _loc4_, _loc5_)
{
   if(_loc2_ == undefined)
   {
      return null;
   }
   if(_loc2_ == this._sCurrentCircleXtra && _loc3_)
   {
      return null;
   }
   if(_loc2_ != this._sCurrentCircleXtra && !_loc3_)
   {
      return null;
   }
   if(this._sCurrentCircleXtra != undefined && _loc3_)
   {
      this.showCircleXtra(this._sCurrentCircleXtra,false);
   }
   var _loc4_ = new Object();
   var _loc3_ = new Array();
   if(_loc5_ == undefined)
   {
      _loc5_ = new Object();
   }
   this.api.kernel.OptionsManager.setOption("BannerIllustrationMode",_loc2_);
   if(this._nMiniMapCheckInterval != undefined)
   {
      _global.clearInterval(this._nMiniMapCheckInterval);
   }
   var _loc12_;
   var _loc6_;
   var _loc9_;
   switch(_loc2_)
   {
      case "artwork":
         _loc12_ = dofus.Constants.GUILDS_FACES_PATH + this.api.datacenter.Player.Guild + this.api.datacenter.Player.Sex + ".swf";
         _loc6_ = "Loader";
         _loc4_ = {_x:this._mcCircleXtraMask._x,_y:this._mcCircleXtraMask._y,fallbackContentPath:_loc12_,contentPath:dofus.Constants.GUILDS_FACES_PATH + this._oData.data.gfxID + ".swf",enabled:true};
         _loc3_ = ["complete","click","over","out"];
         break;
      case "compass":
         _loc9_ = this.api.datacenter.Map;
         _loc6_ = "Compass";
         _loc4_ = {_x:this._mcCircleXtraPlacer._x,_y:this._mcCircleXtraPlacer._y,_width:this._mcCircleXtraPlacer._width,_height:this._mcCircleXtraPlacer._height,arrow:"UI_BannerCompassArrow",noArrow:"UI_BannerCompassNoArrow",background:"UI_BannerCompassBack",targetCoords:this.api.datacenter.Basics.banner_targetCoords,currentCoords:[_loc9_.x,_loc9_.y]};
         _loc3_ = ["click","over","out"];
         break;
      case "clock":
         _loc6_ = "Clock";
         _loc4_ = {_x:this._mcCircleXtraPlacer._x,_y:this._mcCircleXtraPlacer._y,_width:this._mcCircleXtraPlacer._width,_height:this._mcCircleXtraPlacer._height,arrowHours:"UI_BannerClockArrowHours",arrowMinutes:"UI_BannerClockArrowMinutes",background:"UI_BannerClockBack",updateFunction:{object:this.api.kernel.NightManager,method:this.api.kernel.NightManager.getCurrentTime}};
         _loc3_ = ["click","over","out"];
         break;
      case "helper":
         _loc6_ = "Loader";
         if(dofus.Constants.DOUBLEFRAMERATE)
         {
            _loc4_ = {_x:this._mcCircleXtraPlacer._x,_y:this._mcCircleXtraPlacer._y,contentPath:"Helper_DoubleFramerate",enabled:true};
         }
         else
         {
            _loc4_ = {_x:this._mcCircleXtraPlacer._x,_y:this._mcCircleXtraPlacer._y,contentPath:"Helper",enabled:true};
         }
         _loc3_ = ["click","over","out"];
         break;
      case "map":
         this._nMiniMapCheckInterval = _global.setInterval(this,"checkMouseOnMiniMap",dofus["\r\x14"].gapi.ui.Banner.CHECK_MOUSE_POSITION_REFRESH_RATE);
         _loc6_ = "MiniMap";
         _loc4_ = {_x:this._mcCircleXtraPlacer._x,_y:this._mcCircleXtraPlacer._y,contentPath:"Map",enabled:true};
         _loc3_ = ["over","click"];
         break;
      default:
         _loc6_ = "Loader";
         _loc4_ = {_x:this._mcCircleXtraPlacer._x,_y:this._mcCircleXtraPlacer._y,_width:this._mcCircleXtraPlacer._width,_height:this._mcCircleXtraPlacer._height};
   }
   var _loc10_ = null;
   if(_loc3_)
   {
      for(var _loc8_ in _loc4_)
      {
         _loc5_[_loc8_] = _loc4_[_loc8_];
      }
      _loc10_ = this.attachMovie(_loc6_,"_mcXtra",this.getNextHighestDepth(),_loc5_);
      this._sCurrentCircleXtra = _loc2_;
      if(_loc4_.bMask)
      {
         this._sDefaultMaskType = _loc4_.sMaskSize;
         if(!this.api.datacenter.Game.isFight && this.api.kernel.OptionsManager.getOption("BannerGaugeMode") == "none")
         {
            this.setXtraMask(this._mcCircleXtraMaskBig);
         }
         else
         {
            this.setXtraMask(this._mcCircleXtraMask);
         }
      }
      for(_loc8_ in _loc3_)
      {
         this._mcXtra.addEventListener(_loc3_[_loc8_],this);
      }
      this._mcXtra.swapDepths(this._mcCircleXtraPlacer);
   }
   else if(this._mcXtra != undefined)
   {
      for(_loc8_ in _loc3_)
      {
         this._mcXtra.removeEventListener(_loc3_[_loc8_],this);
      }
      this._mcCircleXtraPlacer.swapDepths(this._mcXtra);
      this._mcXtra.removeMovieClip();
      delete this._sCurrentCircleXtra;
   }
   if(_loc4_.bUpdateGauge)
   {
      dofus["\r\x14"].gapi.ui["\x1c\x10"]["\x1c\x0f"].showGaugeMode(this);
   }
   return _loc10_;
};
_loc1.over = function(_loc2_)
{
   if(!this.gapi.isCursorHidden())
   {
      return undefined;
   }
   var _loc7_;
   var _loc9_;
   var _loc8_;
   var _loc10_;
   var _loc6_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   switch(_loc2_.target._name)
   {
      case "_btnHelpForPanel":
      case "_btnHelp":
         this.gapi.showTooltip(this.api.lang.getText("CHAT_MENU"),_loc2_.target,-20,{bXLimit:false,bYLimit:false});
         return;
      case "_btnBonus":
         this.gapi.showTooltip(this.api.lang.getText("BONUS_PANEL"),_loc2_.target,-20,{bXLimit:false,bYLimit:false});
         return;
      case "_btnGiveUp":
         if(this.api.datacenter.Game.isSpectator)
         {
            _loc7_ = this.api.lang.getText("GIVE_UP_SPECTATOR");
         }
         else if(this.api.datacenter.Game.fightType == dofus["\x0b\b"].GameManager.FIGHT_TYPE_CHALLENGE || !this.api.datacenter.Basics.aks_current_server.isHardcore())
         {
            _loc7_ = this.api.lang.getText("GIVE_UP");
         }
         else
         {
            _loc7_ = this.api.lang.getText("SUICIDE");
         }
         this.gapi.showTooltip(_loc7_,_loc2_.target,-20,{bXLimit:true,bYLimit:false});
         return;
      case "_btnPvP":
         this.gapi.showTooltip(this.api.lang.getText("CONQUEST_WORD"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
         return;
      case "_btnMount":
         this.gapi.showTooltip(this.api.lang.getText("MY_MOUNT"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
         return;
      case "_btnGuild":
         this.gapi.showTooltip(this.api.lang.getText("YOUR_GUILD"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
         return;
      case "_btnStatsJob":
         this.gapi.showTooltip(this.api.lang.getText("YOUR_STATS_JOB"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
         if(this.api.datacenter.Player.Level == 200)
         {
            this.gapi.showTooltip(this.api.lang.getText("YOUR_STATS_JOB"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
            return;
         }
         _loc9_ = this.api.datacenter.Player.XPhigh - this.api.datacenter.Player.XPlow;
         _loc8_ = this.getCurrentPercent();
         _loc10_ = new ank["\x1e\n\x07"]["\x0e\x1c"](_loc9_).addMiddleChar(" ",3);
         this.gapi.showTooltip(this.api.lang.getText("YOUR_STATS_JOB") + "\n\n" + this.api.lang.getText("NEXT_LEVEL") + " " + _loc8_ + "\n" + this.api.lang.getText("REQUIRED") + " " + _loc10_ + " " + this.api.lang.getText("WORD_XP"),_loc2_.target,-54,{bXLimit:true,bYLimit:false});
         return;
         break;
      case "_btnSpells":
         this.gapi.showTooltip(this.api.lang.getText("YOUR_SPELLS"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
         return;
      case "_btnQuests":
         this.gapi.showTooltip(this.api.lang.getText("YOUR_QUESTS"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
         return;
      case "_btnInventory":
         _loc9_ = new ank["\x1e\n\x07"]["\x0e\x1c"](this.api.datacenter.Player.currentWeight).addMiddleChar(" ",3);
         _loc8_ = new ank["\x1e\n\x07"]["\x0e\x1c"](this.api.datacenter.Player.maxWeight).addMiddleChar(" ",3);
         _loc10_ = this.api.lang.getText("PLAYER_WEIGHT",[_loc9_,_loc8_]);
         this.gapi.showTooltip(this.api.lang.getText("YOUR_INVENTORY") + "\n\n" + _loc10_,_loc2_.target,-43,{bXLimit:true,bYLimit:false});
         return;
      case "_btnMap":
         this.gapi.showTooltip(this.api.lang.getText("YOUR_BOOK"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
         return;
      case "_btnFriends":
         this.gapi.showTooltip(this.api.lang.getText("YOUR_FRIENDS"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
         return;
      case "_btnFights":
         if(this._nFightsCount != 0)
         {
            this.gapi.showTooltip(ank["\x1e\n\x07"]["\x1e\x16\x19"].combine(this.api.lang.getText("FIGHTS_ON_MAP",[this._nFightsCount]),"m",this._nFightsCount < 2),_loc2_.target,-20,{bYLimit:false});
            return;
         }
         return;
         break;
      case "_btnNextTurn":
         this.gapi.showTooltip(this.api.lang.getText("NEXT_TURN"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
         return;
      case "_pvAP":
         this.gapi.showTooltip(this.api.lang.getText("ACTIONPOINTS"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
         return;
      case "_pvMP":
         this.gapi.showTooltip(this.api.lang.getText("MOVEPOINTS"),_loc2_.target,-20,{bXLimit:true,bYLimit:false});
         return;
      case "_mcXtra":
         switch(this._sCurrentCircleXtra)
         {
            case "compass":
               _loc6_ = _loc2_.target.targetCoords;
               if(_loc6_ == undefined)
               {
                  this.gapi.showTooltip(this.api.lang.getText("BANNER_SET_FLAG"),_loc2_.target,0,{bXLimit:true,bYLimit:false});
                  break;
               }
               this.gapi.showTooltip(_loc6_[0] + ", " + _loc6_[1],_loc2_.target,0,{bXLimit:true,bYLimit:false});
               break;
            case "clock":
               this.gapi.showTooltip(this.api.kernel.NightManager.time + "\n" + this.api.kernel.NightManager.getCurrentDateString(),_loc2_.target,0,{bXLimit:true,bYLimit:false});
         }
         if(!this.api.datacenter.Game.isFight)
         {
            this.setXtraMask(this._mcCircleXtraMaskBig);
            this.moveHeart(true);
            dofus["\r\x14"].gapi.ui["\x1c\x10"]["\x1c\x0f"].showGaugeMode(this);
            return;
         }
         return;
         break;
      case "_hHeart":
         this.gapi.showTooltip(this.api.lang.getText("HELP_LIFE"),_loc2_.target,-20);
         return;
      default:
         switch(this._msShortcuts.currentTab)
         {
            case "Spells":
               _loc5_ = _loc2_.target.contentData;
               if(_loc5_ != undefined)
               {
                  this.gapi.showTooltip(_loc5_.name + " (" + _loc5_.apCost + " " + this.api.lang.getText("AP") + (_loc5_.actualCriticalHit > 0 ? ", " + this.api.lang.getText("ACTUAL_CRITICAL_CHANCE") + ": 1/" + _loc5_.actualCriticalHit : "") + ")",_loc2_.target,-20,{bXLimit:true,bYLimit:false});
               }
               break;
            case "Items":
               _loc4_ = _loc2_.target.contentData;
               if(_loc4_ != undefined)
               {
                  _loc3_ = _loc4_.name;
                  if(this.gapi.getUIComponent("Inventory") == undefined)
                  {
                     if(_loc4_.canUse && _loc4_.canTarget)
                     {
                        _loc3_ += "\n" + this.api.lang.getText("HELP_SHORTCUT_DBLCLICK_CLICK");
                     }
                     else
                     {
                        if(_loc4_.canUse)
                        {
                           _loc3_ += "\n" + this.api.lang.getText("HELP_SHORTCUT_DBLCLICK");
                        }
                        if(_loc4_.canTarget)
                        {
                           _loc3_ += "\n" + this.api.lang.getText("HELP_SHORTCUT_CLICK");
                        }
                     }
                  }
                  this.gapi.showTooltip(_loc3_,_loc2_.target,-30,{bXLimit:true,bYLimit:false});
               }
            default:
               return;
         }
   }
};
_loc1.SubCerrado = false;
_loc1.click = function(oEvent)
{
   this.api.kernel.GameManager.signalFightActivity();
   var _loc9_;
   var _loc6_;
   var _loc5_;
   var _loc4_;
   var _loc7_;
   var _loc12_;
   var _loc11_;
   var _loc10_;
   switch(oEvent.target._name)
   {
      case "_btnBonus":
         this.api.network.send("Apb");
         return;
      case "_btnTemporis":
         this.api.network.send("wY");
         return;
      case "_btnFeedUp":
         this.api.kernel.Console.process(".heal");
         return;
      case "_btnDungeon":
         this.api.network.send("xA");
         return;
      case "_btnGrupo":
         this.api.kernel.Console.process(".grupo");
         return;
      case "_btnMenuList":
         if(this.listMenu == "")
         {
            return;
         }
         _loc9_ = this.api.ui.createPopupMenu();
         _loc6_ = this.listMenu.split(";");
         _global.API.kernel.debug(this.listMenu);
         _loc5_ = 0;
         for(_loc5_ in _loc6_)
         {
            _loc4_ = _loc6_[_loc5_].split(",");
            _global.API.kernel.debug(_loc4_[0] + " // " + _loc4_[1]);
            _loc9_.addItem(this.api.lang.getText(_loc4_[0]),this.api.network.Chat,this.api.network.Chat.send,["." + _loc4_[1],"*"]);
            _loc5_ = _loc5_ + 1;
         }
         _loc9_.show(_root._xmouse,_root._ymouse,true);
         return;
         break;
      case "_btnTacticoMaitre":
         this.api.kernel.Console.process(".finaction");
         return;
      case "_btnOpen":
         this.api.network.send("wC");
         if(this.Notificacion == true)
         {
            this.notify.gotoAndPlay(8);
            this.Notificacion = false;
            return;
         }
         return;
         break;
      case "cerrarNot":
         if(this.Notificacion == true)
         {
            this.notify.gotoAndPlay(8);
            this.Notificacion = false;
            return;
         }
         return;
         break;
      case "_btnControlInv":
         this.api.kernel.Console.process(".controlinvo");
         return;
      case "_btnMore":
         this.gapi.loadUIAutoHideComponent("BannerMenuIco","BannerMenuIco");
         return;
      case "_btnPvP":
         this.api.sounds.events.onBannerRoundButtonClick();
         if(this.api.datacenter.Player.data.alignment.index == 0)
         {
            this.api.kernel.showMessage(undefined,this.api.lang.getText("NEED_ALIGNMENT"),"ERROR_CHAT");
            return;
         }
         this.showSmileysEmotesPanel(false);
         this.gapi.loadUIAutoHideComponent("Conquest","Conquest",{currentTab:"Stats"});
         return;
         break;
      case "_btnIpDrop":
         this.api.kernel.Console.process(".ipdrop");
         return;
      case "_btnObjeGlobalFight":
         this.api.network.send("wj");
         return;
      case "_btnAntiLagTp":
         this.api.kernel.Console.process(".tp");
         return;
      case "_btnPass":
         this.api.kernel.Console.process(".maitre");
         return;
      case "_btnLeaderIP":
         this.api.kernel.Console.process(".liderip");
         return;
      case "_btnMount":
         this.api.sounds.events.onBannerRoundButtonClick();
         if(this._oData.isMutant)
         {
            this.api.kernel.showMessage(undefined,this.api.lang.getText("CANT_U_ARE_MUTANT"),"ERROR_CHAT");
            return undefined;
         }
         if(this._oData.mount != undefined)
         {
            this.showSmileysEmotesPanel(false);
            if(this.gapi.getUIComponent("MountAncestorsViewer") != undefined)
            {
               this.gapi.unloadUIComponent("MountAncestorsViewer");
               this.gapi.unloadUIComponent("Mount");
               return;
            }
            this.gapi.loadUIAutoHideComponent("Mount","Mount");
            return;
         }
         this.api.kernel.showMessage(undefined,this.api.lang.getText("UI_ONLY_FOR_MOUNT"),"ERROR_CHAT");
         return;
         break;
      case "cerrar":
         this.objetivodesc._visible = false;
         return;
      case "_btnShow":
         if(this.SubCerrado == false)
         {
            this._SubMenu._visible = true;
            this._btnAlmanax._visible = true;
            this._btnBigStore._visible = true;
            this._btnKoli._visible = true;
            this.SubCerrado = true;
            this._btnDailyDash._visible = true;
            return;
         }
         this._SubMenu._visible = false;
         this._btnAlmanax._visible = false;
         this._btnBigStore._visible = false;
         this._btnKoli._visible = false;
         this.SubCerrado = false;
         this._btnDailyDash._visible = false;
         return;
         break;
      case "_btnObje":
         this.api.sounds.events.onBannerRoundButtonClick();
         this.showSmileysEmotesPanel(false);
         if(this.Objetivos == false)
         {
            this.api.network.send("wr");
            return;
         }
         this.panelobjev.gotoAndPlay(19);
         this.Objetivos = false;
         this.CompruebaCerro();
         return;
         break;
      case "btnCompletarObj":
         this.api.network.send("wX");
         if(this.Objetivos == true)
         {
            this.panelobjev.gotoAndPlay(19);
            this.Objetivos = false;
            this.objetivodesc._visible = false;
            return;
         }
         return;
         break;
      case "btnentregar":
         this.api.network.send("wR" + this.Posicion);
         if(this.Objetivos == true)
         {
            this.panelobjev.gotoAndPlay(19);
            this.Objetivos = false;
            this.objetivodesc._visible = false;
            return;
         }
         return;
         break;
      case "_btnGuild":
         this.api.sounds.events.onBannerRoundButtonClick();
         if(this._oData.isMutant)
         {
            this.api.kernel.showMessage(undefined,this.api.lang.getText("CANT_U_ARE_MUTANT"),"ERROR_CHAT");
            return undefined;
         }
         if(this._oData.guildInfos != undefined)
         {
            this.showSmileysEmotesPanel(false);
            this.api.network.send("wg");
            return;
         }
         this.api.kernel.showMessage(undefined,this.api.lang.getText("UI_ONLY_FOR_GUILD"),"ERROR_CHAT");
         return;
         break;
      case "_btnStatsJob":
         this.api.sounds.events.onBannerRoundButtonClick();
         if(this._oData.isMutant)
         {
            this.api.kernel.showMessage(undefined,this.api.lang.getText("CANT_U_ARE_MUTANT"),"ERROR_CHAT");
            return undefined;
         }
         this.showSmileysEmotesPanel(false);
         this.gapi.loadUIAutoHideComponent("StatsJob","StatsJob");
         return;
         break;
      case "_btnSpells":
         this.api.sounds.events.onBannerRoundButtonClick();
         if(this._oData.isMutant)
         {
            this.api.kernel.showMessage(undefined,this.api.lang.getText("CANT_U_ARE_MUTANT"),"ERROR_CHAT");
            return undefined;
         }
         this.showSmileysEmotesPanel(false);
         this.gapi.loadUIAutoHideComponent("Spells","Spells");
         return;
         break;
      case "_btnInventory":
         this.api.sounds.events.onBannerRoundButtonClick();
         this.showSmileysEmotesPanel(false);
         this.gapi.loadUIAutoHideComponent("Inventory","Inventory");
         return;
      case "_btnQuests":
         this.api.sounds.events.onBannerRoundButtonClick();
         this.showSmileysEmotesPanel(false);
         this.gapi.loadUIAutoHideComponent("Quests","Quests");
         return;
      case "_btnMap":
         this.api.sounds.events.onBannerRoundButtonClick();
         this.showSmileysEmotesPanel(false);
         this.gapi.loadUIAutoHideComponent("MapExplorer","MapExplorer");
         return;
      case "_btnFriends":
         this.api.sounds.events.onBannerRoundButtonClick();
         this.showSmileysEmotesPanel(false);
         this.gapi.loadUIAutoHideComponent("Friends","Friends");
         return;
      case "_btnFights":
         if(!this.api.datacenter.Game.isFight)
         {
            this.gapi.loadUIComponent("FightsInfos","FightsInfos");
            return;
         }
         return;
         break;
      case "_btnHelpForPanel":
      case "_btnHelp":
         this.openChatPrefixMenu();
         return;
      case "_btnNextTurn":
         if(this.api.datacenter.Game.isFight)
         {
            this.api.network.Game.prepareTurnEnd();
            return;
         }
         return;
         break;
      case "_btnGiveUp":
         if(this.api.datacenter.Game.isFight)
         {
            if(this.api.datacenter.Game.isSpectator)
            {
               this.api.network.Game.leave();
               return;
            }
            this.api.kernel.GameManager.giveUpGame();
            return;
         }
         return;
         break;
      case "_mcXtra":
      case "_mcCircleXtraMaskBig":
         if(!this.api.datacenter.Player.isAuthorized || this.api.datacenter.Player.isAuthorized && !Key.isDown(16))
         {
            if(this._sCurrentCircleXtra == "helper" && dofus["\x0b\b"].TipsManager.getInstance().hasNewTips())
            {
               dofus["\x0b\b"].TipsManager.getInstance().displayNextTips();
               return;
            }
            _loc7_ = this.api.ui.createPopupMenu();
            _loc7_.addItem(this.api.lang.getText("SHOW") + " >>",dofus["\r\x14"].gapi.ui["\x1c\x10"]["\x1c\x0f"],dofus["\r\x14"].gapi.ui["\x1c\x10"]["\x1c\x0f"].showGaugeModeSelectMenu,[this]);
            if(this._sCurrentCircleXtra == "helper")
            {
               _loc7_.addStaticItem(this.api.lang.getText("HELP_ME"));
               _loc7_.addItem(this.api.lang.getText("KB_TITLE"),this.api.ui,this.api.ui.loadUIComponent,["KnownledgeBase","KnownledgeBase"],true);
               _loc7_.addStaticItem(this.api.lang.getText("OTHER_DISPLAY_OPTIONS"));
            }
            _loc7_.addItem(this.api.lang.getText("BANNER_ARTWORK"),this,this.showCircleXtra,["artwork",true,{bMask:true,bUpdateGauge:true}],this._sCurrentCircleXtra != "artwork");
            _loc7_.addItem(this.api.lang.getText("BANNER_CLOCK"),this,this.showCircleXtra,["clock",true,{bMask:true,bUpdateGauge:true}],this._sCurrentCircleXtra != "clock");
            _loc7_.addItem(this.api.lang.getText("BANNER_COMPASS"),this,this.showCircleXtra,["compass",true,{bUpdateGauge:true}],this._sCurrentCircleXtra != "compass");
            _loc7_.addItem(this.api.lang.getText("BANNER_HELPER"),this,this.showCircleXtra,["helper",true,{bUpdateGauge:true}],this._sCurrentCircleXtra != "helper");
            _loc7_.addItem(this.api.lang.getText("BANNER_MAP"),this,this.showCircleXtra,["map",true,{bMask:true,bUpdateGauge:true}],this._sCurrentCircleXtra != "map");
            _loc7_.show(_root._xmouse,_root._ymouse,true);
            return;
         }
         this.api.kernel.GameManager.showPlayerPopupMenu(undefined,this.api.datacenter.Player.Name);
         return;
         break;
      default:
         switch(this._msShortcuts.currentTab)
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
                  _loc12_ = oEvent.target.contentData;
                  if(_loc12_ == undefined)
                  {
                     return undefined;
                  }
                  this.api.kernel.GameManager.switchToSpellLaunch(_loc12_,true);
               }
               break;
            case "Items":
               if(this.api.kernel.TutorialManager.isTutorialMode)
               {
                  this.api.kernel.TutorialManager.onWaitingCase({code:"OBJECT_CONTAINER_SELECT",params:[Number(oEvent.target._name.substr(4))]});
               }
               else
               {
                  if(Key.isDown(dofus.Constants.CHAT_INSERT_ITEM_KEY) && (oEvent.target.contentData != undefined && !oEvent.target.notInChat))
                  {
                     this.api.kernel.GameManager.insertItemInChat(oEvent.target.contentData);
                     return undefined;
                  }
                  oEvent.target.notInChat = false;
                  _loc11_ = this.gapi.getUIComponent("Inventory");
                  if(_loc11_ != undefined)
                  {
                     _loc11_.showItemInfos(oEvent.target.contentData);
                  }
                  else
                  {
                     _loc10_ = oEvent.target.contentData;
                     if(_loc10_ == undefined)
                     {
                        return undefined;
                     }
                     if(this.api.datacenter.Player.canUseObject)
                     {
                        if(_loc10_.canTarget)
                        {
                           this.api.kernel.GameManager.switchToItemTarget(_loc10_);
                        }
                        else if(_loc10_.canUse && oEvent.keyBoard)
                        {
                           this.api.network.Items.use(_loc10_.ID);
                        }
                     }
                  }
               }
            default:
               return;
         }
   }
};
_loc1.onShortcut = function(sShortcut)
{
   var _loc2_ = true;
   var _loc5_;
   var _loc3_;
   var _loc4_;
   var _loc6_;
   switch(sShortcut)
   {
      case "CTRL_STATE_CHANGED_ON":
         if(this._bIsOnFocus && !(this.api.config.isLinux || this.api.config.isMac))
         {
            fscommand("trapallkeys","false");
         }
         break;
      case "CTRL_STATE_CHANGED_OFF":
         if(this._bIsOnFocus && !(this.api.config.isLinux || this.api.config.isMac))
         {
            fscommand("trapallkeys","true");
         }
         break;
      case "ESCAPE":
         if(this.isChatFocus())
         {
            Selection.setFocus(null);
            _loc2_ = false;
         }
         break;
      case "ACCEPT_CURRENT_DIALOG":
         if(this.isChatFocus())
         {
            if(this._txtConsole.text.length == 0)
            {
               if(this.api.electron.isShowingWidescreenPanel)
               {
                  _loc2_ = false;
                  this.api.electron.focusWidescreenPanelIfPossible();
               }
               break;
            }
            this.api.kernel.Console.process(this.getChatCommand(),this.api.datacenter.Basics.chatParams);
            this.api.datacenter.Basics.chatParams = {};
            if(this._txtConsole.text != undefined)
            {
               this._txtConsole.text = "";
               this.api.electron.retroChatSetPromptText("");
            }
            _loc2_ = false;
            break;
         }
         if(this._bChatAutoFocus)
         {
            _loc5_ = dofus["\r\x14"].gapi.ui.Debug(this.gapi.getUIComponent("Debug"));
            if(Selection.getFocus() != undefined && !(_loc5_ != undefined && (_loc5_.isFocused() && !_loc5_.commandInputHasText())))
            {
               break;
            }
            _loc2_ = false;
            this.setChatFocus();
         }
         break;
      case "TEAM_MESSAGE":
         if(this.isChatFocus())
         {
            if(this._txtConsole.text.length != 0)
            {
               _loc3_ = this.getChatCommand();
               if(_loc3_.charAt(0) == "/")
               {
                  _loc3_ = _loc3_.substr(_loc3_.indexOf(" ") + 1);
               }
               this.api.kernel.Console.process("/t " + _loc3_,this.api.datacenter.Basics.chatParams);
               this.api.datacenter.Basics.chatParams = {};
               if(this._txtConsole.text != undefined)
               {
                  this._txtConsole.text = "";
                  this.api.electron.retroChatSetPromptText("");
               }
               _loc2_ = false;
            }
            break;
         }
         if(Selection.getFocus() == undefined && this._bChatAutoFocus)
         {
            _loc2_ = false;
            this.setChatFocus();
         }
         break;
      case "GUILD_MESSAGE":
         if(this.isChatFocus())
         {
            if(this._txtConsole.text.length != 0)
            {
               _loc4_ = this.getChatCommand();
               if(_loc4_.charAt(0) == "/")
               {
                  _loc4_ = _loc4_.substr(_loc4_.indexOf(" ") + 1);
               }
               this.api.kernel.Console.process("/g " + _loc4_,this.api.datacenter.Basics.chatParams);
               this.api.datacenter.Basics.chatParams = {};
               if(this._txtConsole.text != undefined)
               {
                  this._txtConsole.text = "";
                  this.api.electron.retroChatSetPromptText("");
               }
               _loc2_ = false;
            }
            break;
         }
         if(Selection.getFocus() == undefined && this._bChatAutoFocus)
         {
            _loc2_ = false;
            this.setChatFocus();
         }
         break;
      case "WHISPER_HISTORY_UP":
         if(this.isChatFocus())
         {
            this.doChatWhisperHistoryUp();
            _loc2_ = false;
         }
         break;
      case "WHISPER_HISTORY_DOWN":
         if(this.isChatFocus())
         {
            this.doChatWhisperHistoryDown();
            _loc2_ = false;
         }
         break;
      case "HISTORY_UP":
         if(this.isChatFocus())
         {
            this.doChatHistoryUp();
            _loc2_ = false;
         }
         break;
      case "HISTORY_DOWN":
         if(this.isChatFocus())
         {
            this.doChatHistoryDown();
            _loc2_ = false;
         }
         break;
      case "AUTOCOMPLETE":
         if(this.isChatFocus())
         {
            this.askShowAutoCompleteResult();
            _loc2_ = false;
         }
         break;
      case "NEXTTURN":
         if(!this.isChatFocus() && this.api.datacenter.Game.isFight)
         {
            if(!this.api.datacenter.Game.isRunning)
            {
               _loc6_ = this.gapi.getUIComponent("ChallengeMenu");
               if(_loc6_ != undefined)
               {
                  _loc6_.sendReadyState();
               }
            }
            else
            {
               this.api.network.Game.prepareTurnEnd();
            }
            _loc2_ = false;
         }
         break;
      case "MAXI":
         if(this._bUseFlashChat)
         {
            this._cChat.open(false);
            _loc2_ = false;
         }
         break;
      case "MINI":
         if(this._bUseFlashChat)
         {
            this._cChat.open(true);
            _loc2_ = false;
         }
         break;
      case "CHARAC":
         if(this.api.kernel.OptionsManager.getOption("BannerShortcuts"))
         {
            this.click({target:this._btnStatsJob});
            _loc2_ = false;
         }
         break;
      case "SPELLS":
         if(this.api.kernel.OptionsManager.getOption("BannerShortcuts"))
         {
            this.click({target:this._btnSpells});
            _loc2_ = false;
         }
         break;
      case "INVENTORY":
         if(this.api.kernel.OptionsManager.getOption("BannerShortcuts"))
         {
            this.click({target:this._btnInventory});
            _loc2_ = false;
         }
         break;
      case "QUESTS":
         if(this.api.kernel.OptionsManager.getOption("BannerShortcuts"))
         {
            this.click({target:this._btnQuests});
            _loc2_ = false;
         }
         break;
      case "MAP":
         if(this.api.kernel.OptionsManager.getOption("BannerShortcuts"))
         {
            this.click({target:this._btnMap});
            _loc2_ = false;
         }
         break;
      case "FRIENDS":
         if(this.api.kernel.OptionsManager.getOption("BannerShortcuts"))
         {
            this.click({target:this._btnFriends});
            _loc2_ = false;
         }
         break;
      case "GUILD":
         if(this.api.kernel.OptionsManager.getOption("BannerShortcuts"))
         {
            this.click({target:this._btnGuild});
            _loc2_ = false;
         }
         break;
      case "GUILD_TAX_COLLECTOR":
         if(this.api.kernel.OptionsManager.getOption("BannerShortcuts") && this.api.datacenter.Player.guildInfos.isValid)
         {
            this.click({target:this._btnGuild,currentTab:"TaxCollectors"});
            _loc2_ = false;
            break;
         }
         this.api.kernel.showMessage(undefined,this.api.lang.getText("NOT_ENOUGHT_MEMBERS_IN_GUILD"),"ERROR_CHAT");
         break;
      case "CONQUEST_AND_HUNT":
         if(this.api.kernel.OptionsManager.getOption("BannerShortcuts"))
         {
            this.click({target:this._btnPvP});
            _loc2_ = false;
         }
         break;
      case "MOUNT":
         if(this.api.kernel.OptionsManager.getOption("BannerShortcuts") && !this.api.datacenter.Basics.aks_current_server.isTemporis())
         {
            this.click({target:this._btnMount});
            _loc2_ = false;
         }
         break;
      case "MOUNT_INVENTORY":
         if(this.api.kernel.OptionsManager.getOption("BannerShortcuts"))
         {
            this.api.network.Exchange.request(15);
            _loc2_ = false;
         }
         break;
      case "TEMPORIS":
         if(this.api.kernel.OptionsManager.getOption("BannerShortcuts") && this.api.datacenter.Basics.aks_current_server.isTemporis())
         {
            this.click({target:this._btnTemporis});
            _loc2_ = false;
         }
   }
   this._lastKeyIsShortcut = _loc2_;
   return _loc2_;
};
_loc1.addProperty("isHeroCreation",_loc1.__get__isHeroCreation,_loc1.__set__isHeroCreation);
_loc1.addProperty("currentOverItem",_loc1.__get__currentOverItem,function()
{
}
);
_loc1.listMenu = "";
_loc1.Notificacion = false;
_loc1.Objetivos = false;

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

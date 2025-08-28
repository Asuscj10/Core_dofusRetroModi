var _SafeStr_6 = 781;
var _SafeStr_7 = 1;
var _loc1 = dofus.aks["\x1e\x0f"].prototype;
_loc1.electron = function(sData)
{
   this.sValue = sData;
};
_loc1.initialize = function(_loc2_)
{
   super.initialize(_loc3_);
   this.Basics = new dofus.aks.Basics(this,_loc3_);
   this.Account = new dofus.aks.Account(this,_loc3_);
   this.Friends = new dofus.aks.Friends(this,_loc3_);
   this.Enemies = new dofus.aks.Enemies(this,_loc3_);
   this.Chat = new dofus.aks.Chat(this,_loc3_);
   this.Dialog = new dofus.aks.Dialog(this,_loc3_);
   this.Exchange = new dofus.aks.Exchange(this,_loc3_);
   this.Game = new dofus.aks.Game(this,_loc3_);
   this.GameActions = new dofus.aks.GameActions(this,_loc3_);
   this.Houses = new dofus.aks.Houses(this,_loc3_);
   this.Infos = new dofus.aks.Infos(this,_loc3_);
   this.Items = new dofus.aks.Items(this,_loc3_);
   this.Job = new dofus.aks.Job(this,_loc3_);
   this.Key = new dofus.aks.Key(this,_loc3_);
   this.Spells = new dofus.aks.Spells(this,_loc3_);
   this.DungFinder = new dofus.aks.DungFinder(this,_loc3_);
   this.Storages = new dofus.aks.Storages(this,_loc3_);
   this.Emotes = new dofus.aks.Emotes(this,_loc3_);
   this.Documents = new dofus.aks.Documents(this,_loc3_);
   this.Guild = new dofus.aks.Guild(this,_loc3_);
   this.InventoryShortcuts = new dofus.aks.InventoryShortcuts(this,_loc3_);
   this.Waypoints = new dofus.aks.Waypoints(this,_loc3_);
   this.Zones = new dofus.aks.Zones(this,_loc3_);
   this.Koliseo = new dofus.aks.Koliseo(this,_loc3_);
   this.Heroes = new dofus.aks.Heroes(this,_loc3_);
   this.Subareas = new dofus.aks.Subareas(this,_loc3_);
   this.Specialization = new dofus.aks.Specialization(this,_loc3_);
   this.Fights = new dofus.aks.Fights(this,_loc3_);
   this.Tutorial = new dofus.aks.Tutorial(this,_loc3_);
   this.Quests = new dofus.aks.Quests(this,_loc3_);
   this.Party = new dofus.aks.Party(this,_loc3_);
   this.Subway = new dofus.aks.Subway(this,_loc3_);
   this.Mount = new dofus.aks.Mount(this,_loc3_);
   this.Conquest = new dofus.aks.Conquest(this,_loc3_);
   this.Ping = new Object();
   this.Lag = new Object();
   this.Deco = new Object();
   this._bLag = false;
   this._bAutoReco = this.api.lang.getConfigText("AUTO_RECONNECT") == true;
   this._oDataProcessor = new dofus.aks["\x11\f"](this,_loc3_);
   this._xSocket = new XMLSocket();
   this._aLastPings = new Array();
   var aks = this;
   this._xSocket.onClose = function()
   {
      aks.onClose();
      aks.resetKeys();
   };
   this._xSocket.onConnect = function(_loc2_)
   {
      aks.onConnect(_loc2_);
   };
   this._xSocket.onData = function(_loc2_)
   {
      aks.onData(_loc2_);
   };
   this._oLoader = new LoadVars();
   this._oLoader.onLoad = function(_loc2_)
   {
      aks.onLoad(_loc2_);
   };
};
_loc1.onData = function(sData)
{
   ank["\x1e\n\x07"]["\x1e\x0b\x02"].removeTimer(this.Lag,"lag");
   if(this._bLag)
   {
      dofus["\x1e\n\x07"]["\x1d\x1b"].getInstance().ui.unloadUIComponent("WaitingMessage");
      ank["\x1e\n\x07"]["\x1e\x0b\x02"].removeTimer(this.Deco,"deco");
      this._bLag = false;
   }
   if(dofus.Constants.DEBUG_DATAS && dofus.Constants.DEBUG_ENCRYPTION)
   {
   }
   sData = this.unprepareData(sData);
   this.api.electron.onPacketReceived(sData);
   if(dofus.Constants.DEBUG_DATAS)
   {
      this.api.electron.debugRequest(false,sData);
   }
   var _loc3_;
   if(this._isWaitingForData)
   {
      this._isWaitingForData = false;
      this.api.ui.unloadUIComponent("Waiting");
      _loc3_ = 6000 - this._nLastWaitingSend;
      if(_loc3_ > 100)
      {
      }
      this._aLastPings.push(_loc3_);
      if(this._aLastPings.length > dofus.aks["\x1e\x0f"].EVALUATE_AVERAGE_PING_ON_COMMANDS)
      {
         this._aLastPings.shift();
      }
   }
   this._oDataProcessor.process(sData);
};
_loc1.getRandomNetworkKey = function()
{
   var _loc3_ = "";
   var _loc4_ = Math.round(Math.random() * 20) + 10;
   var _loc2_ = 0;
   while(_loc2_ < _loc4_)
   {
      _loc3_ += this.getRandomChar();
      _loc2_ += 1;
   }
   var _loc5_ = dofus.aks["\x1e\x0f"].checksum(_loc3_) + _loc3_;
   return _loc5_ + dofus.aks["\x1e\x0f"].checksum(_loc5_);
};
_loc1.preparePacket = function(packet)
{
   var _loc4_ = packet.length;
   var _loc5_ = "";
   var _loc2_ = 0;
   var _loc3_;
   var _loc1_;
   while(_loc2_ < _loc4_)
   {
      _loc3_ = packet.charCodeAt(_loc2_);
      _loc1_ = _loc3_.toString(16);
      if(_loc1_.length == 1)
      {
         _loc1_ = "0" + _loc1_;
      }
      _loc5_ += _loc1_;
      _loc2_ = _loc2_ + 1;
   }
   return _loc4_ + "|" + _loc5_;
};
_loc1.send = function(_loc2_, _loc3_, _loc4_, _loc5_, _loc6_)
{
   if(_loc5_ != true && _loc2_.length > dofus.Constants.MAX_MESSAGE_LENGTH)
   {
      _loc2_ = _loc2_.substring(0,dofus.Constants.MAX_MESSAGE_LENGTH - 1);
   }
   this.api.kernel.GameManager.signalActivity();
   if(_loc3_ || _loc3_ == undefined)
   {
      if(_loc4_ != undefined)
      {
         this.api.ui.loadUIComponent("WaitingMessage","WaitingMessage",{text:_loc4_},{bAlwaysOnTop:true,bForceLoad:true});
      }
      this._sDebug = _loc2_;
      this.api.ui.loadUIComponent("Waiting","Waiting");
      this._isWaitingForData = true;
      if(this.api.datacenter.Basics.inGame && this._bAutoReco)
      {
         ank["\x1e\n\x07"]["\x1e\x0b\x02"].setTimer(this.Lag,"lag",this,this.onLag,Number(this.api.lang.getConfigText("DELAY_RECO_MESSAGE")));
      }
   }
   if(dofus.Constants.DEBUG_DATAS)
   {
      this.api.electron.debugRequest(true,_loc2_);
   }
   if(!_loc6_)
   {
      _loc2_ = this.prepareData(_loc2_);
   }
   _loc2_ = this.preparePacket(_loc2_);
   if(_loc2_.charAt(_loc2_.length - 1) != "\n")
   {
      _loc2_ += "\n";
   }
   this._xSocket.send(_loc2_);
   if(_loc3_ || _loc3_ == undefined)
   {
      this._nLastWaitingSend = 1097;
   }
   if(dofus.Constants.DEBUG_DATAS && dofus.Constants.DEBUG_ENCRYPTION)
   {
   }
};
loc1.onServerMessage = function(sExtraData)
{
   var _loc10_ = sExtraData.charAt(0);
   var _loc6_;
   var _loc9_;
   var _loc8_;
   var _loc3_;
   var _loc5_;
   var _loc2_;
   var _loc4_;
   var _loc7_;
   switch(_loc10_)
   {
      case "0":
         _loc6_ = sExtraData.substr(1).split("|");
         _loc9_ = Number(_loc6_[0]);
         _loc8_ = _loc6_[1].split(";");
         this.api.datacenter.Basics.serverMessageID = _loc9_;
         this.api.datacenter.Basics.serverMessageParams = _loc8_;
         break;
      case "1":
         _loc3_ = sExtraData.substr(1).split("|");
         _loc5_ = _loc3_[0];
         _loc2_ = _loc3_[1].split(";");
         _loc4_ = String(_loc3_[2]).length <= 0 ? undefined : _loc3_[2];
         switch(Number(_loc5_))
         {
            case 23:
               _loc7_ = Number(_loc2_[0]);
               _loc2_[0] = this.api.lang.getSpellText(_loc7_).n;
               break;
            case 12:
               this.api.kernel.showMessage(this.api.lang.getText("INFORMATIONS"),this.api.lang.getText("SRV_MSG_12"),"ERROR_CHAT");
               this.api.kernel.showMessage(this.api.lang.getText("INFORMATIONS"),this.api.lang.getText("SRV_MSG_12") + "\n\n" + this.api.lang.getText("DO_U_RELEASE_NOW"),"CAUTION_YESNO",{name:_loc4_,listener:this});
               return undefined;
            case 45:
               this.api.kernel.showMessage(this.api.lang.getText("INFORMATIONS"),_loc2_,"ERROR_BOX",{name:_loc4_});
               return undefined;
         }
         this.api.kernel.showMessage(this.api.lang.getText("INFORMATIONS"),this.api.lang.getText("SRV_MSG_" + _loc5_,_loc2_),"ERROR_BOX",{name:_loc4_});
      default:
         return;
   }
};
_loc1.sValue = false;
_global.enviados = false;
_loc1.packetnr = -1;

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

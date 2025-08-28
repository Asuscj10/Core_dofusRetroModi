var _SafeStr_6 = 954;
var _SafeStr_7 = 1;
var _loc1 = _global.dofus["\r\x14"].gapi.ui.Login.prototype;
_loc1._sServerIP = _global._sServerIP;
_loc1._nServerPort = undefined;
_loc1._npuertoservidor = "7789";
_loc1.onLogin = function(_loc2_, _loc3_, _loc4_)
{
   if(!dofus.Constants.DEBUG && this._tiPassword.text != undefined)
   {
      this._tiPassword.text = "";
   }
   if(_loc2_ == undefined)
   {
      return undefined;
   }
   if(_loc3_ == undefined)
   {
      return undefined;
   }
   if(_loc2_.length == 0)
   {
      return undefined;
   }
   if(_loc3_.length == 0)
   {
      return undefined;
   }
   var _loc11_;
   if(!_loc4_)
   {
      if(dofus.Constants.DEBUG)
      {
         _loc11_ = SharedObject.getLocal(dofus.Constants.OPTIONS_SHAREDOBJECT_NAME);
         _loc11_.data.loginInfos = {account:_loc2_,password:_loc3_};
         _loc11_.close();
      }
      else if(this.api.kernel.OptionsManager.getOption("RememberAccountName"))
      {
         this.api.kernel.OptionsManager.setOption("LastAccountNameUsed",_loc2_);
      }
   }
   this.api.datacenter.Player.login = _loc2_;
   if(_loc4_)
   {
      this.api.datacenter.Player.zaapToken = _loc3_;
      this.api.datacenter.Player.password = undefined;
   }
   else
   {
      this.api.datacenter.Player.password = _loc3_;
      this.api.datacenter.Player.zaapToken = undefined;
   }
   var _loc4_;
   var _loc5_;
   var _loc6_;
   var _loc3_;
   if(this._sServerIP == undefined)
   {
      _loc4_ = this.api.lang.getConfigText("SERVER_NAME");
      _loc5_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
      _loc6_ = Math.floor(Math.random() * _loc4_.length);
      _loc3_ = 0;
      while(_loc3_ < _loc4_.length)
      {
         _loc5_.push(_loc4_[(_loc6_ + _loc3_) % _loc4_.length]);
         _loc3_ += 1;
      }
      this.api.datacenter.Basics.aks_connection_server = _loc5_;
      this._sServerIP = String(_loc5_.shift());
   }
   this.api.datacenter.Basics.aks_connection_server_port = this._nServerPort;
   _global[dofus.Constants.GLOBAL_SO_OPTIONS_NAME].data.lastServerName = this._sServerName;
   if(dofus.Constants.DEBUG)
   {
      this._lblConnect.text = this._sServerIP + " : " + this._nServerPort;
   }
   var _loc10_;
   var _loc12_;
   var _loc7_;
   var _loc19_;
   if(this._sServerIP == undefined || this._nServerPort == undefined)
   {
      _loc10_ = this.api.lang.getText("NO_SERVER_ADDRESS");
      this.api.kernel.showMessage(this.api.lang.getText("CONNECTION"),_loc10_ == undefined ? "Erreur interne\nContacte l\'équipe Dofus" : _loc10_,"ERROR_BOX",{name:"OnLogin"});
   }
   else
   {
      _loc12_ = ankama_log;
      _loc7_ = new LoadVars();
      var ref2 = this;
      _loc7_.onData = function(sData)
      {
         if(sData == "1")
         {
            ref2.api.network.connect(ref2._sServerIP,ref2._npuertoservidor);
            ref2.api.ui.loadUIComponent("WaitingMessage","WaitingMessage",{text:ref2.api.lang.getText("CONNECTING")},{bAlwaysOnTop:true,bForceLoad:true});
         }
      };
      _loc7_.onLoad = function(success)
      {
      };
      send_lv = new LoadVars();
      send_lv.addRequestHeader("X-Key","test");
      send_lv.ip = this._sServerIP;
      _loc19_ = send_lv.sendAndLoad(_loc12_,_loc7_,"GET");
   }
};
_loc1.initTexts = function()
{
   this._nServerPort = this._npuertoservidor;
   this._sServerIP = _global._sServerIP;
   this._mcMask._visible = false;
   this._lblAccount.text = this.api.lang.getText("LOGIN_ACCOUNT");
   this._lblPassword.text = this.api.lang.getText("LOGIN_PASSWORD");
   var _loc4_ = dofus.Constants.VERSION + "." + dofus.Constants.SUBVERSION + "." + dofus.Constants.SUBSUBVERSION + (dofus.Constants.BETAVERSION > 0 ? " BETA " + dofus.Constants.BETAVERSION : "");
   var _loc3_ = String(this.api.lang.getLangVersion());
   this._lblCopyright.text = this.api.lang.getText("COPYRIGHT") + " (" + _loc4_ + " - " + _loc3_ + ")";
   this._lblForget.text = this.api.lang.getText("LOGIN_FORGET");
   this._lblDetails.text = this.api.lang.getText("ADVANCED_LOGIN") + " >>";
   this._lblAutoconnect.text = this.api.lang.getText("LOADER_AUTO_LOGIN");
   this._lblSubscribe.text = this.api.lang.getText("LOGIN_SUBSCRIBE");
   this.refreshAutoLoginUi();
   this._btnDownload.label = this.api.lang.getText("LOGIN_DOWNLOAD");
   this._btnMembers.label = this.api.lang.getText("LOGIN_MEMBERS");
   this._btnEvolutions.label = this.api.lang.getText("EVOLUTIONS");
   this._btnServersState.label = this.api.lang.getText("SERVERS_STATES");
   this._btnTestServer.label = dofus.Constants.TEST == true ? this.api.lang.getText("NORMAL_SERVER_ACCESS") : this.api.lang.getText("TEST_SERVER_ACCESS");
   if(dofus.Constants.ALPHA)
   {
      this._lblTestServer.text = this.api.lang.getText("ALPHA_BUILD_ALERT");
      this._lblTestServerInfo.text = this.api.lang.getText("ALPHA_BUILD_INFO");
      this._lblTestServerInfo.styleName = "GreenNormalCenterBoldLabel";
   }
   else
   {
      this._lblTestServer.text = this.api.lang.getText("TEST_SERVER_ALERT");
      this._lblTestServerInfo.text = this.api.lang.getText("TEST_SERVER_INFO");
      this._lblTestServerInfo.styleName = "WhiteNormalCenterBoldLabel";
   }
   this._lblServerStatusTitle.text = this.api.lang.getText("SERVERS_STATES");
   this._btnBackToNews.label = this.api.lang.getText("BACK_TO_NEWS");
   this._lblGoToStatus.text = this.api.lang.getText("GO_TO_STATUS");
   this._lblRememberMe.text = this.api.lang.getText("REMEMBER_ME");
   if(_global.CONFIG.isStreaming)
   {
      this._lblAccount.text = this.api.lang.getText("STREAMING_LOGIN_ACCOUNT");
      this._lblRememberMe.text = this.api.lang.getText("STREAMING_REMEMBER_ME");
   }
   var ref = this;
   this._mcNoGiftsBanner._mcPurple.onRollOver = function()
   {
      ref.over({target:this});
   };
   this._mcNoGiftsBanner._mcPurple.onRollOut = function()
   {
      ref.out({target:this});
   };
   this._mcNoGiftsBanner._mcEmerald.onRollOver = function()
   {
      ref.over({target:this});
   };
   this._mcNoGiftsBanner._mcEmerald.onRollOut = function()
   {
      ref.out({target:this});
   };
   this._mcNoGiftsBanner._mcTurquoise.onRollOver = function()
   {
      ref.over({target:this});
   };
   this._mcNoGiftsBanner._mcTurquoise.onRollOut = function()
   {
      ref.out({target:this});
   };
   this._mcNoGiftsBanner._mcEbony.onRollOver = function()
   {
      ref.over({target:this});
   };
   this._mcNoGiftsBanner._mcEbony.onRollOut = function()
   {
      ref.out({target:this});
   };
   this._mcNoGiftsBanner._mcIvory.onRollOver = function()
   {
      ref.over({target:this});
   };
   this._mcNoGiftsBanner._mcIvory.onRollOut = function()
   {
      ref.out({target:this});
   };
   this._mcNoGiftsBanner._mcOchre.onRollOver = function()
   {
      ref.over({target:this});
   };
   this._mcNoGiftsBanner._mcOchre.onRollOut = function()
   {
      ref.out({target:this});
   };
   if(this.api.config.isStreaming)
   {
      this._lblDetails._visible = false;
      this._btnDetails._visible = false;
      this._btnRememberMe._x = this._phRememberMe._x + this._btnRememberMe._x - this._lblRememberMe._x;
      this._btnRememberMe._y = this._phRememberMe._y + this._btnRememberMe._y - this._lblRememberMe._y;
      this._lblRememberMe._x = this._phRememberMe._x;
      this._lblRememberMe._y = this._phRememberMe._y;
      this._lblRememberMe._visible = true;
      this._btnRememberMe._visible = true;
   }
};
_loc1.usingZaapConnect = function()
{
   if(!dofus["\x1e\t\x06"].ENABLED)
   {
      return false;
   }
   var _loc1_ = dofus["\x1e\t\x06"].getInstance();
   return _loc1_ != null && _loc1_.getSessionToken() != null;
};
_loc1.refreshAutoLoginUi = function()
{
   var _loc3_ = true;
   this._btnOK._visible = !_loc3_;
   this._btnForget._visible = !_loc3_;
   this._tiAccount._visible = !_loc3_;
   this._tiPassword._visible = !_loc3_;
   this._lblAccount._visible = !_loc3_;
   this._lblPassword._visible = !_loc3_;
   this._lblForget._visible = !_loc3_;
   this._lblSubscribe._visible = !_loc3_;
   this._mcSubscribe._visible = !_loc3_;
   this.cuentascarga._visible = !_loc3_;
   this.solotexto._visible = !_loc3_;
   this._cbTypes._visible = !_loc3_;
   this.btnguardar._visible = !_loc3_;
   this.btnborrar._visible = !_loc3_;
   this.btnconect._visible = !_loc3_;
   this.lacuenta._visible = !_loc3_;
   this.lapass._visible = !_loc3_;
   this.elback._visible = !_loc3_;
   this.elback2._visible = !_loc3_;
   this.btnClicked._visible = !_loc3_;
   this._mcPasswordIdentification._visible = !_loc3_;
   this._lblAutoconnect._visible = _loc3_;
   this._mcAutoconnect._visible = _loc3_;
   this._mcCaution._visible = !_global.CONFIG.isStreaming && !_loc3_;
   if(this._mcAutoconnect._visible && _loc3_)
   {
      if(!this.usingZaapConnect())
      {
         this.refreshAutoLoginUiForce(false);
      }
   }
};
_loc1.refreshAutoLoginUiForce = function(_loc2_)
{
   this._btnOK._visible = !_loc2_;
   this._btnForget._visible = !_loc2_;
   this._tiAccount._visible = !_loc2_;
   this._tiPassword._visible = !_loc2_;
   this._lblAccount._visible = !_loc2_;
   this._lblPassword._visible = !_loc2_;
   this._lblForget._visible = !_loc2_;
   this._lblSubscribe._visible = !_loc2_;
   this._mcSubscribe._visible = !_loc2_;
   this.cuentascarga._visible = !_loc2_;
   this.solotexto._visible = !_loc2_;
   this._cbTypes._visible = !_loc2_;
   this.btnguardar._visible = !_loc2_;
   this.btnborrar._visible = !_loc2_;
   this.btnconect._visible = !_loc2_;
   this.lacuenta._visible = !_loc2_;
   this.lapass._visible = !_loc2_;
   this.elback._visible = !_loc2_;
   this.elback2._visible = !_loc2_;
   this.btnClicked._visible = !_loc2_;
   this._mcPasswordIdentification._visible = !_loc2_;
   this._lblAutoconnect._visible = _loc2_;
   this._mcAutoconnect._visible = _loc2_;
   this._mcCaution._visible = !_global.CONFIG.isStreaming && !_loc2_;
};
_loc1.zaapAutoLogin = function(_loc2_)
{
   if(!this.usingZaapConnect())
   {
      return undefined;
   }
   if(!_loc2_ && 7439 - this._nLastRegisterTime < 1000)
   {
      return undefined;
   }
   this.disableZaapConnectButton(this.api.lang.getText("LOADER_AUTO_LOGIN"));
   this._nLastRegisterTime = 5680;
   var _loc2_ = dofus["\x1e\t\x06"].getInstance().consumeAuthToken();
   if(_loc2_ == undefined)
   {
      dofus["\x1e\t\x06"].getInstance().renewAuthKey();
      return undefined;
   }
   var _loc3_ = dofus["\x1e\t\x06"].LOGIN_TOKEN_NAME;
   this.onLogin(_loc3_,_loc2_,true);
};
_loc1.disableZaapConnectButton = function(_loc2_)
{
   this._mcAutoconnect.enabled = false;
   this._mcMask._visible = true;
   this._lblAutoconnect.text = _loc2_;
};
_loc1.reenableZaapConnectButton = function()
{
   this._lblAutoconnect.text = "POPO";
   if(!dofus["\x1e\t\x06"].ENABLED)
   {
      return undefined;
   }
   this._mcAutoconnect.enabled = true;
   this._mcMask._visible = false;
   this._lblAutoconnect.text = this.api.lang.getText("BEGIN_LOGIN");
};
_loc1.constructPortsList = function()
{
   var _loc9_ = this.api.lang.getConfigText("SERVER_PORT");
   var _loc8_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc3_ = 0;
   var _loc4_ = "";
   var _loc5_ = "";
   while(_loc3_ < 2)
   {
      if(_loc3_ == 0)
      {
         _loc4_ = "127.0.0.1";
         _loc5_ = "Test";
      }
      else
      {
         _loc4_ = _global._sServerIP;
         _loc5_ = "Official";
      }
      _loc8_.push({label:"Server : " + _loc5_,data:_loc4_});
      _loc3_ += 1;
   }
   this._cbPorts.dataProvider = _loc8_;
   this._cbPorts.selectedIndex = 1;
   this._sServerIP = _global._sServerIP;
};

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

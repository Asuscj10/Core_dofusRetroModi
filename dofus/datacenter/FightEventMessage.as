var _SafeStr_6 = 634;
var _SafeStr_7 = 1;
_global.dofus.datacenter.FightEventMessage = function(api, nActionId, aPermanentArgs)
{
   this.initialize(api,nActionId,aPermanentArgs);
};
var _loc1 = _global.dofus.datacenter.FightEventMessage.prototype;
dofus.datacenter.FightEventMessage.JOIN_DELIMITER = ", ";
_loc1.initialize = function(api, nActionId, aPermanentArgs)
{
   this.api = api;
   this._nActionId = nActionId;
   this._aPlayersIds = new Array();
   this._eoPlayers = new ank["\x1e\n\x07"]["\x0e\x1d"]();
   this._aEvolutiveArgs = new Array();
   this._aPermanentArgs = aPermanentArgs;
};
_loc1.getEvolutiveArgsProcessResult = function()
{
   var _loc3_ = this._aEvolutiveArgs;
   if(_loc3_.length == 0)
   {
      return _loc3_;
   }
   var _loc8_ = new Array();
   var _loc17_ = new Object();
   var _loc18_ = new Object();
   var _loc21_ = false;
   var _loc20_ = 0;
   var _loc9_ = 0;
   var _loc7_;
   var _loc2_;
   var _loc16_;
   var _loc13_;
   var _loc12_;
   var _loc15_;
   var _loc6_;
   var _loc11_;
   while(_loc9_ < _loc3_.length)
   {
      _loc20_;
      _loc7_ = this._aPlayersIds[_loc20_++];
      _loc2_ = _loc3_[_loc9_];
      if(this.isUpdateLifeAction(this._nActionId))
      {
         if(this.api.kernel.OptionsManager.getOption("SeeDamagesColor"))
         {
            _loc16_ = _loc3_[_loc9_ += 1];
         }
         _loc13_ = _loc18_[_loc7_];
         if(_loc13_ == undefined)
         {
            _loc18_[_loc7_] = new Array();
            _loc13_ = _loc18_[_loc7_];
         }
         _loc12_ = new Object();
         _loc12_.value = _loc2_;
         _loc12_["\x17\f\x12"] = _loc16_;
         _loc13_.push(_loc12_);
         _loc2_ = "<font color=\"#" + _loc16_ + "\">" + _loc2_ + "</font>";
      }
      if(!_loc21_)
      {
         _loc15_ = true;
         _loc6_ = _loc9_ + 1;
         while(_loc6_ < _loc3_.length)
         {
            if(_loc3_[_loc6_] != _loc2_)
            {
               _loc15_ = false;
               break;
            }
            _loc6_ += 1;
         }
         _loc8_.push(_loc2_);
         if(_loc15_)
         {
            _loc21_ = true;
         }
      }
      _loc11_ = _loc17_[_loc7_];
      if(_loc11_ == undefined)
      {
         _loc17_[_loc7_] = new Array();
         _loc11_ = _loc17_[_loc7_];
      }
      else if(this.isUpdateLifeAction(this._nActionId))
      {
         _loc2_ = _loc11_.pop() + " + " + _loc2_;
      }
      _loc11_.push(dofus.aks.Chat.getLinkHighlightSprite(_loc7_,_loc2_));
      _loc9_ += 1;
   }
   if(this.isUpdateLifeAction(this._nActionId))
   {
      _loc17_ = this.getCleanedDamageArgsForPlayers(_loc18_,_loc17_);
   }
   var _loc4_ = 0;
   var _loc14_;
   var _loc5_;
   var _loc10_;
   var _loc19_;
   while(_loc4_ < _loc8_.length)
   {
      if(_loc4_ + 1 == _loc8_.length && _loc8_.length < _loc3_.length)
      {
         _loc14_ = new Array();
         _loc5_ = _loc4_;
         while(_loc5_ < _loc3_.length)
         {
            _loc10_ = this._aPlayersIds[_loc5_];
            _loc14_.push(_loc10_);
            _loc5_ += 1;
         }
         _loc8_[_loc4_] = dofus.aks.Chat.getLinkHighlightSprites(_loc14_,_loc8_[_loc4_]);
      }
      else
      {
         _loc19_ = this._aPlayersIds[_loc4_];
         _loc8_[_loc4_] = dofus.aks.Chat.getLinkHighlightSprite(_loc19_,_loc8_[_loc4_]);
      }
      _loc4_ += 1;
   }
   if(this.isUpdateLifeAction(this._nActionId) && this._aPlayersIds.length == 1)
   {
      _loc8_.push(_loc18_[this._aPlayersIds[0]]);
   }
   var _loc22_ = new Object();
   _loc22_.cleanedArgs = _loc8_;
   _loc22_.argsForPlayers = _loc17_;
   return _loc22_;
};
_loc1.getCleanedDamageArgsForPlayers = function(oDamagesForPlayers, oCleanedArgsForPlayers)
{
   var _loc15_ = 0;
   var _loc6_;
   var _loc10_ = new Object();
   var _loc11_ = 0;
   var _loc5_;
   var _loc8_;
   var _loc7_;
   var _loc2_;
   var _loc14_;
   var _loc3_;
   var _loc4_;
   var _loc9_;
   var _loc13_;
   var _loc12_;
   while(_loc11_ < this._aPlayersIds.length)
   {
      _loc5_ = this._aPlayersIds[_loc11_];
      if(_loc10_[_loc5_] == null)
      {
         _loc8_ = oDamagesForPlayers[_loc5_];
         _loc7_ = 0;
         _loc14_ = true;
         _loc3_ = 0;
         while(_loc3_ < _loc8_.length)
         {
            _loc4_ = _loc8_[_loc3_];
            _loc7_ += _loc4_.value;
            if(this.api.kernel.OptionsManager.getOption("SeeDamagesColor"))
            {
               if(_loc2_ == undefined)
               {
                  _loc2_ = _loc4_["\x17\f\x12"];
               }
               else if(_loc4_["\x17\f\x12"] != _loc2_)
               {
                  _loc2_ = dofus.Constants.getElementColorById(5);
               }
               if(_loc6_ == undefined)
               {
                  _loc6_ = _loc2_;
               }
               else if(_loc6_ != _loc2_)
               {
                  _loc6_ = dofus.Constants.getElementColorById(5);
               }
            }
            _loc3_ += 1;
         }
         _loc15_ += _loc7_;
         _loc12_ = oCleanedArgsForPlayers[_loc5_];
         if(_loc7_ == 0)
         {
            _loc9_ = "0";
         }
         else if(_loc8_.length < 2)
         {
            _loc9_ = _loc12_.pop();
         }
         else
         {
            _loc9_ = "<font color=\"#" + _loc2_ + "\">" + _loc7_ + "</font>";
            _loc13_ = " (" + _loc12_.pop() + ")";
         }
         _loc10_[_loc5_] = new Array();
         _loc10_[_loc5_].push(_loc9_);
         _loc10_[_loc5_].push(_loc13_);
         _loc10_[_loc5_].push(_loc7_);
      }
      _loc11_ += 1;
   }
   this._sTotal = "<font color=\"#" + _loc6_ + "\">" + _loc15_ + "</font>";
   return _loc10_;
};
_loc1.addSprite = function(sPlayerId, sPlayerName)
{
   this._aPlayersIds.push(sPlayerId);
   this._eoPlayers.addItemAt(sPlayerId,sPlayerName);
};
_loc1.appendEvolutiveArgs = function(aEvolutiveArgsToAppend)
{
   if(aEvolutiveArgsToAppend == undefined)
   {
      return undefined;
   }
   var _loc2_ = 0;
   while(_loc2_ < aEvolutiveArgsToAppend.length)
   {
      this._aEvolutiveArgs.push(aEvolutiveArgsToAppend[_loc2_]);
      _loc2_ += 1;
   }
};
_loc1.getCleanedPlayerNamesString = function(eoTeam0, eoTeam1)
{
   var _loc8_ = this._eoPlayers;
   if(_loc8_ == undefined || _loc8_.getLength() == 0)
   {
      return "";
   }
   var _loc9_ = new Array();
   var _loc2_ = this._aPlayersIds;
   var _loc10_ = true;
   var _loc3_ = 1;
   while(_loc3_ < _loc2_.length)
   {
      if(_loc2_[_loc3_] != _loc2_[_loc3_ - 1])
      {
         _loc10_ = false;
         break;
      }
      _loc3_ += 1;
   }
   var _loc16_;
   var _loc18_;
   var _loc19_;
   if(_loc10_)
   {
      _loc16_ = _loc2_[0];
      _loc18_ = _loc8_.getItemAt(_loc16_);
      _loc19_ = dofus.aks.Chat.getLinkHighlightSprite(_loc16_,String(_loc18_));
      return _loc19_;
   }
   var _loc14_ = eoTeam0.doesAnotherEOContainsAllMyKeys(_loc8_);
   var _loc13_ = eoTeam1.doesAnotherEOContainsAllMyKeys(_loc8_);
   if(_loc14_ && _loc13_)
   {
      return this.api.lang.getText("EVERYONE");
   }
   var _loc17_ = this.api.datacenter.Player.data;
   var _loc15_;
   if(_loc17_ != undefined)
   {
      _loc15_ = _loc17_.Team;
      if(_loc15_ == 0)
      {
         if(_loc14_)
         {
            if(eoTeam0.getLength() > 1)
            {
               _loc8_.removeFromEOKeys(eoTeam0);
               _loc9_.push(this.api.lang.getText("ALLIES"));
            }
         }
         if(_loc13_)
         {
            if(eoTeam1.getLength() > 1)
            {
               _loc8_.removeFromEOKeys(eoTeam1);
               _loc9_.push(this.api.lang.getText("ENEMIES"));
            }
         }
      }
      else if(_loc15_ == 1)
      {
         if(_loc14_)
         {
            if(eoTeam0.getLength() > 1)
            {
               _loc8_.removeFromEOKeys(eoTeam0);
               _loc9_.push(this.api.lang.getText("ENEMIES"));
            }
         }
         if(_loc13_)
         {
            if(eoTeam1.getLength() > 1)
            {
               _loc8_.removeFromEOKeys(eoTeam1);
               _loc9_.push(this.api.lang.getText("ALLIES"));
            }
         }
      }
   }
   var _loc6_ = 0;
   var _loc5_;
   var _loc4_;
   var _loc7_;
   while(_loc6_ < _loc2_.length)
   {
      _loc5_ = _loc2_[_loc6_];
      _loc4_ = _loc8_.getItemAt(_loc5_);
      if(_loc4_ != undefined)
      {
         _loc7_ = dofus.aks.Chat.getLinkHighlightSprite(_loc5_,String(_loc4_));
         _loc9_.push(_loc7_);
      }
      _loc6_ += 1;
   }
   return _loc9_.join(dofus.datacenter.FightEventMessage.JOIN_DELIMITER);
};
_loc1.getPrintableString = function(eoTeam0, eoTeam1)
{
   var _loc11_ = false;
   var _loc8_;
   var feMessage = this;
   switch(this._nActionId)
   {
      case 950:
      case 2128:
      case 2137:
      case 110:
      case 101:
      case 102:
      case 111:
      case 120:
      case 168:
      case 127:
      case 129:
      case 128:
      case 78:
      case 169:
         _loc11_ = true;
         _loc8_ = function(sPlayerNamesPart, sEvolutiveArgsPart)
         {
            return this.api.lang.getText(feMessage.permanentArgs[0],[sPlayerNamesPart,sEvolutiveArgsPart]);
         };
         break;
      case 100:
      case 108:
         _loc11_ = true;
         _loc8_ = function(sPlayerNamesPart, sTotalPart, sSumPart, _loc5_)
         {
            if(sSumPart == undefined)
            {
               sSumPart = "";
            }
            if(_loc5_ == 0)
            {
               return this.api.lang.getText("NOCHANGE_LP",[sPlayerNamesPart]);
            }
            return this.api.lang.getText(feMessage.permanentArgs[0],[sPlayerNamesPart,sTotalPart,sSumPart]);
         };
         break;
      case 103:
         _loc11_ = true;
         _loc8_ = function(sPlayerNamesPart, sSexPart)
         {
            return ank["\x1e\n\x07"]["\x1e\x16\x19"].combine(this.api.lang.getText(feMessage.permanentArgs[0],[sPlayerNamesPart]),sSexPart,true);
         };
         break;
      case 117:
      case 116:
      case 115:
      case 122:
      case 112:
      case 142:
      case 145:
      case 138:
      case 160:
      case 161:
      case 114:
      case 182:
      case 118:
      case 157:
      case 123:
      case 152:
      case 126:
      case 155:
      case 119:
      case 154:
      case 124:
      case 156:
      case 125:
      case 153:
      case 160:
      case 161:
      case 162:
      case 163:
      case 225:
      case 226:
      case 606:
      case 607:
      case 608:
      case 609:
      case 610:
      case 611:
      case 186:
      case 210:
      case 211:
      case 212:
      case 213:
      case 214:
      case 215:
      case 216:
      case 217:
      case 218:
      case 219:
      case 240:
      case 241:
      case 242:
      case 243:
      case 244:
      case 245:
      case 246:
      case 247:
      case 248:
      case 249:
      case 178:
      case 179:
      case 2008:
      case 2009:
      case 2010:
      case 2112:
      case 2113:
      case 2114:
      case 2123:
      case 2124:
         _loc11_ = true;
         _loc8_ = function(sPlayerNamesPart, sEvolutiveArgsPart)
         {
            return "<b>" + sPlayerNamesPart + "</b> : " + sEvolutiveArgsPart;
         };
   }
   var _loc10_;
   var _loc4_;
   var _loc6_;
   var _loc7_;
   var _loc2_;
   var _loc9_;
   var _loc5_;
   var _loc3_;
   if(_loc11_)
   {
      _loc10_ = this.getEvolutiveArgsProcessResult();
      if(_loc10_.cleanedArgs.length > 1)
      {
         _loc4_ = "";
         _loc6_ = new Object();
         _loc6_.count = 0;
         _loc7_ = 0;
         while(_loc7_ < this._aPlayersIds.length)
         {
            _loc2_ = this._aPlayersIds[_loc7_];
            if(!_loc6_[_loc2_])
            {
               _loc6_[_loc2_] = true;
               _loc6_.count++;
               _loc9_ = String(this._eoPlayers.getItemAt(_loc2_));
               _loc5_ = dofus.aks.Chat.getLinkHighlightSprite(_loc2_,_loc9_);
               if(this.isUpdateLifeAction(this._nActionId))
               {
                  _loc3_ = _loc10_.argsForPlayers[_loc2_];
                  _loc4_ += _loc8_.apply(this,[_loc5_,_loc3_[0],_loc3_[1],_loc3_[2]]);
               }
               else
               {
                  _loc4_ += _loc8_.apply(this,[_loc5_,_loc10_.argsForPlayers[_loc2_].join(dofus.datacenter.FightEventMessage.JOIN_DELIMITER)]);
               }
               _loc4_ += "\n";
            }
            _loc7_ += 1;
         }
         if(_loc6_.count > 1 && this.isUpdateLifeAction(this._nActionId))
         {
            _loc4_ += this.api.lang.getText("TOTAL_LP",[this._sTotal]);
         }
         else if(_loc4_.length > 0)
         {
            _loc4_ = _loc4_.substring(0,_loc4_.length - 1);
         }
         return _loc4_;
      }
      return String(_loc8_.apply(this,[this.getCleanedPlayerNamesString(eoTeam0,eoTeam1),_loc10_.cleanedArgs.join(dofus.datacenter.FightEventMessage.JOIN_DELIMITER)]));
   }
   return undefined;
};
_loc1.__get__actionId = function()
{
   return this._nActionId;
};
_loc1.__get__permanentArgs = function()
{
   return this._aPermanentArgs;
};
_loc1.__get__evolutiveArgs = function()
{
   return this._aEvolutiveArgs;
};
_loc1.isUpdateLifeAction = function(nAction)
{
   return nAction == 100 || nAction == 108;
};
_loc1.addProperty("actionId",_loc1.__get__actionId,function()
{
}
);
_loc1.addProperty("permanentArgs",_loc1.__get__permanentArgs,function()
{
}
);
_loc1.addProperty("evolutiveArgs",_loc1.__get__evolutiveArgs,function()
{
}
);

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

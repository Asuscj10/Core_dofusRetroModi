var _SafeStr_6 = 707;
var _SafeStr_7 = 1;
_global.dofus.datacenter.FightEventsMessagesBuffer = function(oApi)
{
   this.initialize(oApi);
};
var _loc1 = _global.dofus.datacenter.FightEventsMessagesBuffer.prototype;
_loc1.initialize = function(oApi)
{
   this.api = oApi;
   this._aMessagesBuffer = new Array();
};
_loc1.addFightEventMessage = function(nActionId, aPermanentArgs, aEvolutiveArgsToAppend, sPlayerId, _loc6_)
{
   var _loc3_ = this.getFightEventMessage(nActionId);
   if(_loc3_ == undefined)
   {
      _loc3_ = new dofus.datacenter.FightEventMessage(this.api,nActionId,aPermanentArgs);
      this._aMessagesBuffer.push(_loc3_);
   }
   _loc3_.addSprite(sPlayerId,_loc6_);
   _loc3_.appendEvolutiveArgs(aEvolutiveArgsToAppend);
   if(this._nPrintAllTimeout != undefined)
   {
      _global.clearTimeout(this._nPrintAllTimeout);
   }
   var _loc4_ = _global.setTimeout(this,"printAll",50);
   this._nPrintAllTimeout = _loc4_;
};
_loc1.getFightEventMessage = function(nActionId)
{
   var _loc4_ = this._aMessagesBuffer;
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < _loc4_.length)
   {
      _loc3_ = _loc4_[_loc2_];
      if(_loc3_.actionId == nActionId)
      {
         return _loc3_;
      }
      _loc2_ += 1;
   }
   return undefined;
};
_loc1.printAll = function()
{
   if(this._nPrintAllTimeout != undefined)
   {
      _global.clearTimeout(this._nPrintAllTimeout);
      this._nPrintAllTimeout = undefined;
   }
   if(this._aMessagesBuffer.length == 0)
   {
      return undefined;
   }
   var _loc8_ = this._aMessagesBuffer;
   this._aMessagesBuffer = new Array();
   var _loc9_ = new ank["\x1e\n\x07"]["\x0e\x1d"]();
   var _loc10_ = new ank["\x1e\n\x07"]["\x0e\x1d"]();
   var _loc11_ = this.api.datacenter.Sprites;
   var _loc3_;
   var _loc5_;
   for(var _loc12_ in _loc11_.getItems())
   {
      _loc3_ = _loc11_.getItemAt(_loc12_);
      _loc5_ = _loc3_.Team;
      if(_loc5_ != undefined)
      {
         if(_loc5_ == 0)
         {
            _loc9_.addItemAt(_loc3_.id,_loc3_);
         }
         else if(_loc5_ == 1)
         {
            _loc10_.addItemAt(_loc3_.id,_loc3_);
         }
      }
   }
   var _loc4_ = 0;
   var _loc7_;
   var _loc6_;
   while(_loc4_ < _loc8_.length)
   {
      _loc7_ = _loc8_[_loc4_];
      _loc6_ = _loc7_.getPrintableString(_loc9_,_loc10_);
      if(!(_loc6_ == undefined || _loc6_.length == 0))
      {
         this.api.kernel.showMessage(undefined,_loc6_,"INFO_FIGHT_CHAT");
      }
      _loc4_ += 1;
   }
};

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

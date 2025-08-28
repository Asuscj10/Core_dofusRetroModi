var _SafeStr_6 = 899;
var _SafeStr_7 = 1;
_global.dofus["\x0b\b"].FightPointAnimManager = function(_loc6_)
{
   this["\x1b\x1e\f"] = _loc2_;
   this._oPlayersBuffer = new Object();
};
var _loc1 = _global.dofus["\x0b\b"].FightPointAnimManager.prototype;
dofus["\x0b\b"].FightPointAnimManager.LIFE_POINT = 0;
dofus["\x0b\b"].FightPointAnimManager.ACTION_POINT = 1;
dofus["\x0b\b"].FightPointAnimManager.MOVEMENT_POINT = 2;
dofus["\x0b\b"].FightPointAnimManager.CLIP_POINT_TYPE_DAMAGE = 0;
dofus["\x0b\b"].FightPointAnimManager.CLIP_POINT_TYPE_ACTION = 1;
dofus["\x0b\b"].FightPointAnimManager.CLIP_POINT_TYPE_MOVEMENT = 2;
dofus["\x0b\b"].FightPointAnimManager.CLIP_POINT_TYPE_HEALTH = 3;
dofus["\x0b\b"].FightPointAnimManager.CLIP_POINT_TYPE_QUANTITY = 4;
_loc1.addLifePointAnim = function(_loc2_, _loc3_)
{
   this.addPointAnim(_loc2_,_loc3_,dofus["\x0b\b"].FightPointAnimManager.LIFE_POINT);
};
_loc1.addActionPointAnim = function(_loc2_, _loc3_)
{
   this.addPointAnim(_loc2_,_loc3_,dofus["\x0b\b"].FightPointAnimManager.ACTION_POINT);
};
_loc1.addMovePointAnim = function(_loc2_, _loc3_)
{
   this.addPointAnim(_loc2_,_loc3_,dofus["\x0b\b"].FightPointAnimManager.MOVEMENT_POINT);
};
_loc1.playPointAnim = function(_loc2_, _loc3_, _loc4_)
{
   if(_loc3_ == 0)
   {
      return undefined;
   }
   var _loc3_ = _loc3_ > 0;
   var _loc5_ = this.getAnimType(_loc3_,_loc4_);
   var _loc4_ = (_loc3_ ? "+" : " ") + String(_loc3_);
   _global.API.gfx.addSpritePoints(_loc2_,_loc4_,_loc5_);
};
_loc1.getAnimType = function(bPositive, _loc3_)
{
   switch(_loc3_)
   {
      case dofus["\x0b\b"].FightPointAnimManager.LIFE_POINT:
         if(bPositive)
         {
            return dofus["\x0b\b"].FightPointAnimManager.CLIP_POINT_TYPE_HEALTH;
         }
         return dofus["\x0b\b"].FightPointAnimManager.CLIP_POINT_TYPE_DAMAGE;
         break;
      case dofus["\x0b\b"].FightPointAnimManager.ACTION_POINT:
         return dofus["\x0b\b"].FightPointAnimManager.CLIP_POINT_TYPE_ACTION;
      case dofus["\x0b\b"].FightPointAnimManager.MOVEMENT_POINT:
         return dofus["\x0b\b"].FightPointAnimManager.CLIP_POINT_TYPE_MOVEMENT;
      default:
         return;
   }
};
_loc1.addPointAnim = function(_loc2_, _loc3_, _loc4_)
{
   if(_loc3_ == 0)
   {
      return undefined;
   }
   var _loc3_;
   var _loc6_;
   if(_global.API.kernel.OptionsManager.getOption("RegroupDamage"))
   {
      if(this._oPlayersBuffer[_loc2_] == undefined)
      {
         this._oPlayersBuffer[_loc2_] = new Object();
      }
      _loc3_ = this._oPlayersBuffer[_loc2_];
      if(_loc3_[_loc4_] == undefined)
      {
         _loc3_[_loc4_] = 0;
      }
      _loc3_[_loc4_] += _loc3_;
      if(this._nPrintAllTimeout != undefined)
      {
         _global.clearTimeout(this._nPrintAllTimeout);
      }
      _loc6_ = _global.setTimeout(this,"playAllPointAnim",50);
      this._nPrintAllTimeout = _loc6_;
   }
   else
   {
      this.playPointAnim(_loc2_,_loc3_,_loc4_);
   }
};
_loc1.playAllPointAnim = function()
{
   var _loc3_;
   var _loc2_;
   for(var _loc4_ in this._oPlayersBuffer)
   {
      _loc3_ = this._oPlayersBuffer[_loc4_];
      _loc2_ = dofus["\x0b\b"].FightPointAnimManager.LIFE_POINT;
      while(_loc2_ <= dofus["\x0b\b"].FightPointAnimManager.MOVEMENT_POINT)
      {
         if(_loc3_[_loc2_] != undefined && _loc3_[_loc2_] != 0)
         {
            this.playPointAnim(_loc4_,_loc3_[_loc2_],_loc2_);
         }
         _loc2_ += 1;
      }
   }
   this._oPlayersBuffer = new Object();
};

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

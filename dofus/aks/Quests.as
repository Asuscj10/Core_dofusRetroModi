var _SafeStr_6 = 488;
var _SafeStr_7 = 1;
var _loc1 = dofus.aks.Quests.prototype;
_loc1.onList = function(_loc2_)
{
   var _loc8_ = 0;
   var _loc10_ = new Array();
   var _loc9_;
   var _loc3_;
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc7_;
   var _loc6_;
   if(_loc2_.length != 0)
   {
      _loc9_ = _loc2_.split("|");
      _loc3_ = 0;
      while(_loc3_ < _loc9_.length)
      {
         _loc2_ = _loc9_[_loc3_].split(";");
         _loc5_ = Number(_loc2_[0]);
         _loc4_ = _loc2_[1] == "1";
         _loc7_ = Number(_loc2_[2]);
         if(!_loc4_)
         {
            _loc8_ += 1;
         }
         _loc6_ = new dofus.datacenter["\x1e\x15\x1b"](_loc5_,_loc4_,_loc7_);
         _loc10_.push(_loc6_);
         _loc3_ += 1;
      }
   }
   this.api.datacenter.Temporary["\x1e\x15\x1a"].quests.replaceAll(0,_loc10_);
   this.api.ui.getUIComponent("Quests").setPendingCount(_loc8_);
   this.api.ui.getUIComponent("Temporis").setQuestTemporis(_loc10_);
};

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

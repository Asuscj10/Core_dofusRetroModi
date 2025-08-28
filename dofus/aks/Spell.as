var _SafeStr_6 = 892;
var _SafeStr_7 = 1;
var _loc1 = dofus.aks.Spells.prototype;
_loc1.moveToUsed = function(_loc2_, _loc3_)
{
   this.aks.send("SM" + _loc2_ + "|" + _loc3_ + "|" + this.api.datacenter.Game.currentPlayerID,false);
};
_loc1.onSpellMove = function(_loc2_)
{
   var _loc2_ = _loc2_.split("|");
   var _loc4_ = Number(_loc2_[0]);
   var _loc3_ = Number(_loc2_[1]);
   this.api.ui.getUIComponent("Banner").shortcuts.spellMove(_loc4_,_loc3_);
};
_loc1.onSpellRemove = function(_loc2_)
{
   var _loc2_ = Number(_loc2_);
   this.api.ui.getUIComponent("Banner").shortcuts.spellRemove(_loc2_);
};
_loc1.updateSummons = function(_loc2_)
{
   this.api.datacenter.Player.SummonedCreatures = _loc2_;
};
_loc1.onSpellCooldown = function(_loc2_)
{
   var _loc5_ = _loc2_.split(";");
   var _loc2_ = Number(_loc5_[0]);
   var _loc6_ = Number(_loc5_[1]);
   var _loc7_ = this.api.datacenter.Player.Spells.findFirstItem("ID",_loc2_).item;
   var _loc3_;
   var _loc4_;
   if(_loc7_ != undefined)
   {
      _loc3_ = this.api.datacenter.Player.SpellsManager;
      if(_loc3_.hasSpellLaunched(_loc2_))
      {
         _loc4_ = _loc3_.getSpellLaunched(_loc2_);
      }
      else
      {
         _loc4_ = new dofus.datacenter["\x0b\x18"](_loc2_,undefined);
         _loc3_.addLaunchedSpell(_loc4_);
      }
      _loc4_.remainingTurn = _loc6_;
      _loc3_.dispatchEvent({type:"nextTurn"});
   }
};
_loc1.onList2 = function(Packet)
{
   var _loc8_ = Packet.split(",");
   var _loc9_ = _loc8_[0];
   var _loc13_ = this.api.datacenter.Sprites.getItemAt(_loc9_);
   var _loc6_ = _loc8_[1];
   var _loc12_ = _loc8_[2];
   var _loc7_ = _loc8_[3];
   var _loc5_;
   var _loc11_;
   var _loc10_;
   var _loc3_;
   var _loc2_;
   var _loc4_;
   if(_loc9_ == this.api.datacenter.Player.ID)
   {
      _loc5_ = this.api.datacenter.Player.SpellsManager;
      _loc11_ = this.api.gfx.mapHandler.getCellData(_loc12_).spriteOnID;
      _loc10_ = new dofus.datacenter["\x0b\x18"](_loc6_,_loc11_);
      _loc5_.addLaunchedSpell(_loc10_);
      _loc10_.remainingTurn = _loc7_;
      _loc3_ = _loc5_._aSpellsDelay.length;
      while((_loc3_ -= 1) >= 0)
      {
         _loc2_ = _loc5_._aSpellsDelay[_loc3_];
         _loc4_ = _loc2_.spell;
         if(_loc4_.ID == _loc6_)
         {
            _loc2_.remainingTurn = _loc7_;
         }
      }
   }
};
_loc1.spellRemove = function(_loc2_)
{
   this.aks.send("SR" + _loc2_);
};
_loc1.boost = function(heroeId, nID)
{
   this.aks.send("SB" + heroeId + ";" + nID);
};
_loc1.onUpgradeSpell = function(bSuccess, sData)
{
   var _loc2_ = sData.split("@")[1];
   var _loc4_ = sData.split("@")[0];
   var _loc3_;
   if(bSuccess)
   {
      _loc3_ = this.api.kernel.CharactersManager.getSpellObjectFromData(_loc4_);
      if(_loc2_ == undefined)
      {
         _loc2 = this.api.datacenter.Player;
      }
      else
      {
         _loc2 = this.api.datacenter.Player.findHeroe(_loc2_);
      }
      _loc2.updateSpell(_loc3_);
   }
   else
   {
      this.api.kernel.showMessage(undefined,this.api.lang.getText("CANT_BOOST_SPELL"),"ERROR_BOX");
   }
};
_loc1.onDowngradeSpell = function(_loc2_, sData)
{
   var _loc2_ = sData.split("@")[1];
   var _loc4_ = sData.split("@")[0];
   var _loc3_;
   if(_loc2_)
   {
      _loc3_ = this.api.kernel.CharactersManager.getSpellObjectFromData(_loc4_);
      if(_loc2_ == undefined)
      {
         _loc2 = this.api.datacenter.Player;
      }
      else
      {
         _loc2 = this.api.datacenter.Player.findHeroe(_loc2_);
      }
      _loc2.updateSpell(_loc3_);
   }
   else
   {
      this.api.kernel.showMessage(undefined,this.api.lang.getText("CANT_FORGET_SPELL"),"ERROR_BOX");
   }
};
_loc1.onListHero = function(sData)
{
   var _loc10_ = sData.split("@")[0];
   var _loc8_ = sData.split("@")[2];
   var _loc5_ = _loc8_.split(";");
   var _loc0_;
   var _loc7_ = _loc4 = this.api.datacenter.Player.findHeroe(_loc10_);
   _loc4.BonusPointsSpell = sData.split("@")[1];
   _loc7_.Spells.removeItems(1,_loc7_.Spells.length);
   var _loc6_ = new Array();
   var _loc2_ = 0;
   var _loc4_;
   var _loc3_;
   while(_loc2_ < _loc5_.length)
   {
      _loc4_ = _loc5_[_loc2_];
      if(_loc4_.length != 0)
      {
         _loc3_ = this.api.kernel.CharactersManager.getSpellObjectFromData(_loc4_);
         if(_loc3_ != undefined)
         {
            _loc6_.push(_loc3_);
         }
      }
      _loc2_ += 1;
   }
   _loc7_.Spells.replaceAll(1,_loc6_);
   if(this.api.ui.getUIComponent("Spells") == undefined)
   {
      this.api.ui.loadUIAutoHideComponent("Spells","Spells",{heroe:_loc4});
   }
   else
   {
      this.api.ui.getUIComponent("Spells").updateHero(_loc4);
   }
};
_loc1.Delete = function(_loc2_)
{
   this.aks.send("SMD" + _loc2_,false);
};

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

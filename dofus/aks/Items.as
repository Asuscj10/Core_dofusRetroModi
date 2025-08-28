var _SafeStr_6 = 515;
var _SafeStr_7 = 1;
var _loc1 = dofus.aks.Items.prototype;
_loc1.setsRapidos = function(sData)
{
   var _loc8_ = sData.split("*");
   var _loc4_;
   var _loc3_;
   var _loc5_;
   var _loc9_;
   var _loc6_;
   var _loc12_;
   var _loc7_;
   for(var _loc13_ in _loc8_)
   {
      _loc4_ = _loc8_[_loc13_];
      if(_loc4_.length > 0)
      {
         _loc3_ = _loc4_.split("|");
         _loc5_ = _global.parseInt(_loc3_[0]);
         _loc9_ = _loc3_[1];
         _loc6_ = _global.parseInt(_loc3_[2]);
         _loc12_ = _loc3_[3];
         _loc7_ = {ID:_loc5_,name:_loc9_,icono:_loc6_,iconFile:dofus.Constants.CUSTOM_SET_ICONS + _loc6_ + ".swf",data:_loc12_};
         this.api.datacenter.Player.addSet(_loc7_);
      }
   }
};
_loc1.onQuantity2 = function(_loc2_)
{
   var _loc2_ = _loc2_.split("|");
   var _loc4_ = Number(_loc2_[0]);
   var _loc3_ = Number(_loc2_[1]);
   var _loc5_ = this.api.datacenter.Player.findHeroe(_loc2_[2]);
   _loc5_.updateItemQuantity(_loc4_,_loc3_);
};
_loc1.onRemove2 = function(_loc2_)
{
   var _loc2_ = _loc2_.split("|");
   var _loc4_ = Number(_loc2_[0]);
   var _loc3_ = this.api.datacenter.Player.findHeroe(_loc2_[1]);
   _loc3_.dropItem(_loc4_);
};
_loc1.onMovementHero = function(_loc2_)
{
   var _loc3_ = _loc2_.split("|");
   var _loc5_ = Number(_loc3_[1]);
   var _loc4_ = _global.isNaN(Number(_loc3_[2])) ? -1 : Number(_loc3_[2]);
   var _loc6_ = this.api.datacenter.Player.findHeroe(Number(_loc3_[0]));
   _loc6_.updateItemPosition(_loc5_,_loc4_);
};
_loc1.movement = function(_loc1_, _loc2_, _loc3_, _loc4_)
{
   if(_loc3_ > 0)
   {
      this.api.kernel.GameManager.setAsModified(_loc3_);
   }
   this.aks.send("OM" + _loc1_ + "|" + _loc2_ + "|" + _loc3_ + (_global.isNaN(_loc4_) ? "" : "|" + _loc4_),true);
};
_loc1.drop = function(nHeroId, nID, nQuantity)
{
   this.aks.send("OD" + nHeroId + "|" + nID + "|" + nQuantity,false);
};
_loc1.selectRouletteItem = function(_loc2_)
{
   this.api.network.send("wc" + _loc2_);
};
_loc1.equipItem = function(_loc2_, sIdHero)
{
   if(_loc2_.isEquiped || _loc2_.isShortcut)
   {
      return false;
   }
   var _loc11_ = _loc2_.superType;
   var _loc5_;
   if(_loc2_.type != 83)
   {
      _loc5_ = 0;
      while(_loc5_ < dofus["\r\x14"].gapi.ui.Inventory.SUPERTYPE_NOT_EQUIPABLE.length)
      {
         if(dofus["\r\x14"].gapi.ui.Inventory.SUPERTYPE_NOT_EQUIPABLE[_loc5_] == _loc11_)
         {
            return false;
         }
         _loc5_ += 1;
      }
   }
   var _loc4_ = this.api.lang.getSlotsFromSuperType(_loc2_.superType);
   var _loc8_;
   var _loc6_ = 0;
   var _loc7_;
   var _loc9_;
   while(_loc6_ < _loc4_.length)
   {
      _loc7_ = Number(_loc4_[_loc6_]);
      _loc9_ = this.api.datacenter.Player.InventoryByItemPositions.getItemAt(_loc7_) == undefined;
      if(_loc9_)
      {
         _loc8_ = _loc7_;
         break;
      }
      _loc6_ += 1;
   }
   var _loc13_ = _loc8_ == undefined;
   var _loc10_;
   var _loc3_;
   if(_loc13_)
   {
      _loc10_ = 9329;
      _loc3_ = 0;
      while(_loc3_ < _loc4_.length)
      {
         if(this.api.kernel.GameManager.getLastModified(_loc4_[_loc3_]) < _loc10_)
         {
            _loc10_ = this.api.kernel.GameManager.getLastModified(_loc4_[_loc3_]);
            _loc8_ = _loc4_[_loc3_];
         }
         _loc3_ += 1;
      }
   }
   if(_loc8_ == undefined || _global.isNaN(_loc8_))
   {
      return false;
   }
   this.api.network.Items.movement(_loc2_.ID,_loc8_,sIdHero);
   return true;
};
_loc1.updateCandy = function(_loc2_)
{
   if(_loc2_.length == 0)
   {
      return null;
   }
   var _loc3_ = _loc2_.split("~");
   var _loc7_ = _global.parseInt(_loc3_[0],16);
   var _loc6_ = _global.parseInt(_loc3_[1],16);
   var _loc9_ = _global.parseInt(_loc3_[2],16);
   var _loc8_ = _loc3_[3].length == 0 ? -1 : _global.parseInt(_loc3_[3],16);
   var _loc5_ = _loc3_[4];
   var _loc4_ = new dofus.datacenter["\f\f"](_loc7_,_loc6_,_loc9_,_loc8_,_loc5_);
   _loc4_.priceMultiplicator = this.api.lang.getConfigText("SELL_PRICE_MULTIPLICATOR");
   this.api.datacenter.Player.updateItem(_loc4_);
};
_loc1.useItemQ = function(sData)
{
   if(!oEvent.item.canUse || !this.api.datacenter.Player.canUseObject)
   {
      return undefined;
   }
   this.api.network.send("Ot" + oEvent.item.ID);
};
_loc1.onAccessories = function(sExtraData)
{
   _global.API.kernel.debugConsole2("onAccessories");
   var _loc13_ = sExtraData.split("|");
   var _loc11_ = _loc13_[0];
   var _loc7_ = _loc13_[1].split(",");
   var _loc10_ = new Array();
   var _loc3_ = 0;
   var _loc5_;
   var _loc6_;
   var _loc8_;
   var _loc4_;
   var _loc9_;
   while(_loc3_ < _loc7_.length)
   {
      if(_loc7_[_loc3_].indexOf("~") != -1)
      {
         _loc5_ = _loc7_[_loc3_].split("~");
         _loc6_ = _global.parseInt(_loc5_[0],16);
         _loc8_ = _global.parseInt(_loc5_[1]);
         _loc4_ = _global.parseInt(_loc5_[2]) - 1;
         if(_loc4_ < 0)
         {
            _loc4_ = 0;
         }
      }
      else
      {
         _loc6_ = _global.parseInt(_loc7_[_loc3_],16);
         _loc8_;
         _loc4_;
      }
      if(!_global.isNaN(_loc6_))
      {
         _loc9_ = new dofus.datacenter["\x11"](_loc6_,_loc8_,_loc4_);
         _loc10_[_loc3_] = _loc9_;
      }
      _loc3_ += 1;
   }
   var _loc12_ = this.api.datacenter.Sprites.getItemAt(_loc11_);
   _global.API.kernel.debugConsole2("IS UNDEFINED " + (_loc12_ == undefined));
   _loc12_.accessories = _loc10_;
   this.api.gfx.setForcedSpriteAnim(_loc11_,"static");
   if(_loc11_ == this.api.datacenter.Player.ID)
   {
      this.api.datacenter.Player.updateCloseCombat();
   }
};
_loc1.onAdd2 = function(_loc2_, _loc3_)
{
   var _loc11_;
   var _loc8_;
   var _loc9_;
   var _loc6_;
   var _loc5_;
   var _loc7_;
   var _loc4_;
   var _loc2_;
   var _loc3_;
   if(!_loc2_)
   {
      switch(_loc3_)
      {
         case "F":
            this.api.kernel.showMessage(undefined,this.api.lang.getText("INVENTORY_FULL"),"ERROR_BOX",{name:"Full"});
            return;
         case "L":
         default:
            this.api.kernel.showMessage(undefined,this.api.lang.getText("TOO_LOW_LEVEL_FOR_ITEM"),"ERROR_BOX",{name:"LowLevel"});
            return;
         case "A":
            this.api.kernel.showMessage(undefined,this.api.lang.getText("ALREADY_EQUIPED"),"ERROR_BOX",{name:"Already"});
            return;
      }
   }
   else
   {
      _loc11_ = _loc3_.split("|")[0];
      _loc8_ = this.api.datacenter.Player.findHeroe(_loc11_);
      _loc9_ = _loc3_.split("|")[1].split("*");
      _loc6_ = 0;
      while(_loc6_ < _loc9_.length)
      {
         _loc5_ = _loc9_[_loc6_];
         _loc7_ = _loc5_.charAt(0);
         _loc5_ = _loc5_.substr(1);
         loop3:
         switch(_loc7_)
         {
            default:
               ank["\x1e\n\x07"]["\x0b\f"].err("Ajout d\'un type obj inconnu");
               break;
            case "O":
               _loc4_ = _loc5_.split(";");
               _loc2_ = 0;
               while(true)
               {
                  if(_loc2_ >= _loc4_.length)
                  {
                     break loop3;
                  }
                  _loc3_ = this.api.kernel.CharactersManager.getItemObjectFromData(_loc4_[_loc2_]);
                  if(_loc3_ != undefined)
                  {
                     _loc8_.addItem(_loc3_);
                  }
                  _loc2_ += 1;
               }
               break;
            case "G":
         }
         _loc6_ += 1;
      }
   }
};
_loc1.onChange2 = function(_loc2_)
{
   var _loc9_ = _loc2_.split("|")[0];
   var _loc7_ = this.api.datacenter.Player.findHeroe(_loc9_);
   var _loc8_ = _loc2_.split("|")[1].split("*");
   var _loc5_ = 0;
   var _loc6_;
   var _loc4_;
   var _loc2_;
   var _loc3_;
   while(_loc5_ < _loc8_.length)
   {
      _loc6_ = _loc8_[_loc5_];
      _loc4_ = _loc6_.split(";");
      _loc2_ = 0;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = this.api.kernel.CharactersManager.getItemObjectFromData(_loc4_[_loc2_]);
         if(_loc3_ != undefined)
         {
            _loc7_.updateItem(_loc3_);
         }
         _loc2_ += 1;
      }
      _loc5_ += 1;
   }
};

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

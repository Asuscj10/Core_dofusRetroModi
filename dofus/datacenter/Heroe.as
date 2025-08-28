var _SafeStr_6 = 686;
var _SafeStr_7 = 1;
_global.dofus.datacenter.Heroe = function(_loc6_)
{
   super();
   super.initialize(_global.API);
   eval("\t\x04").events["\x0f\x03"].initialize(this);
   this.id = _loc6_.split(";")[0];
   this.name = _loc6_.split(";")[1];
   this.guild = _loc6_.split(";")[2];
   this.sex = _loc6_.split(";")[3];
   this.color1 = _loc6_.split(";")[4];
   this.color2 = _loc6_.split(";")[5];
   this.color3 = _loc6_.split(";")[6];
   this.Level = _loc6_.split(";")[8];
   this.selected = _loc6_.split(";")[9] != "1" ? false : true;
};
dofus.datacenter.Heroe.prototype = new dofus.datacenter["\x0b\r"]();
var _loc1 = _global.dofus.datacenter.Heroe.prototype;
_loc1.__get__account = function()
{
   return this._sAccount;
};
_loc1.__set__account = function(sAccount)
{
   this._sAccount = sAccount;
};
_loc1.__set__data = function(oData)
{
   this._oData = oData;
};
_loc1.__get__data = function()
{
   return this._oData;
};
_loc1.__set__sprite = function(oSprite)
{
   this._oSprite = oSprite;
};
_loc1.__get__sprite = function()
{
   return this._oSprite;
};
_loc1.__set__basePo = function(basePo)
{
   this._basePo = basePo;
};
_loc1.__get__basePo = function()
{
   return this._basePo;
};
_loc1.__get__totalPo = function()
{
   return this._sTotalPo;
};
_loc1.__set__totalPo = function(sTotalPo)
{
   this._sTotalPo = sTotalPo;
};
_loc1.__set__maxSummonedCreatures = function(maxSummonedCreatures)
{
   this._nMaxSummonedCreatures = maxSummonedCreatures;
};
_loc1.__get__maxSummonedCreatures = function()
{
   return this._nMaxSummonedCreatures;
};
_loc1.__set__weaponItem = function(oWeaponItem)
{
   this._oWeaponItem = oWeaponItem;
   this.updateCloseCombat();
};
_loc1.__get__weaponItem = function()
{
   if(this._oWeaponItem != undefined)
   {
      return this._oWeaponItem;
   }
   return this.Spells[0];
};
_loc1.__set__spellsBoostManager = function(spellsBoostManager)
{
   this._spellsBoostManager = spellsBoostManager;
};
_loc1.__get__spellsBoostManager = function()
{
   return this._spellsBoostManager;
};
_loc1.__set__SummonedCreatures = function(summonedCreatures)
{
   this._nSummonedCreatures = summonedCreatures;
};
_loc1.__get__SummonedCreatures = function()
{
   return this._nSummonedCreatures;
};
_loc1.__set__totalCriteria = function(totalCriteria)
{
   this._nTotalCriteria = totalCriteria;
};
_loc1.__get__totalCriteria = function()
{
   return this._nTotalCriteria;
};
_loc1.__set__totalAgility = function(totalAgility)
{
   this._nTotalAgility = totalAgility;
};
_loc1.__get__totalAgility = function()
{
   return this._nTotalAgility;
};
_loc1.clearSummon = function()
{
   this._nSummonedCreatures = 0;
   this._nMaxSummonedCreatures = 1;
   this._nTotalAgility = 0;
   this._nTotalCriteria = 0;
   this.summonedCreaturesID = new Object();
   this.updateCloseCombat();
};
_loc1.setSummonedCreaturesID = function(sExtraData)
{
   var _loc3_ = sExtraData.split(",");
   var _loc2_ = 0;
   this.summonedCreaturesID = new Object();
   while(_loc2_ < _loc3_.length)
   {
      this.summonedCreaturesID[_loc3_] = true;
      _loc2_ += 1;
   }
};
_loc1.initialize = function()
{
   this.api = _global.API;
   this._oSprite = oSprite;
   this._basePo = Number(0);
   this._totalCreatures = Number(0);
   this._spellsBoostManager = new dofus["\x0b\b"].SpellsBoostsManager(this.api,false);
   this.Inventory = new ank["\x1e\n\x07"]["\x0f\x01"]();
   this.Spells = new ank["\x1e\n\x07"]["\x0f\x01"]();
   this.clearSummon();
   this.api.datacenter.Player.addEventListener("dropItem",this);
};
_loc1.addItem = function(oItem)
{
   if(oItem.position == 1)
   {
      this.weaponItem = oItem;
   }
   this.Inventory.push(oItem);
};
_loc1.dropItem = function(nItemNum)
{
   var _loc2_ = this.Inventory.findFirstItem("ID",nItemNum);
   if(_loc2_.index != -1)
   {
      if(_loc2_.item.position == 1)
      {
         this.weaponItem = undefined;
      }
      this.Inventory.removeItems(_loc2_.index,1);
   }
};
_loc1.updateItem = function(oNewItem)
{
   var _loc2_ = this.Inventory.findFirstItem("ID",oNewItem.ID);
   this.api.kernel.debug("updateItem : " + _loc2_.index);
   if(_loc2_.item.ID == oNewItem.ID && _loc2_.item.maxSkin != oNewItem.maxSkin)
   {
      if(!_loc2_.item.isLeavingItem && oNewItem.isLeavingItem)
      {
         this.api.kernel.SpeakingItemsManager.triggerPrivateEvent(dofus["\x0b\b"].SpeakingItemsManager.SPEAK_TRIGGER_ASSOCIATE);
      }
      if(_loc2_.item.isLeavingItem && oNewItem.isLeavingItem)
      {
         this.api.kernel.SpeakingItemsManager.triggerPrivateEvent(dofus["\x0b\b"].SpeakingItemsManager.SPEAK_TRIGGER_LEVEL_UP);
      }
   }
   this.Inventory.updateItem(_loc2_.index,oNewItem);
};
_loc1.updateSpell = function(oSpell)
{
   if(this.data.ID == this.api.datacenter.Player.ID)
   {
      this.api.datacenter.Player.updateSpell(oSpell);
   }
   var _loc3_ = this.Spells.findFirstItem("ID",oSpell.ID);
   if(_loc3_.index != -1)
   {
      oSpell.position = _loc3_.item.position;
      this.Spells.updateItem(_loc3_.index,oSpell);
   }
   else
   {
      this.Spells.push(oSpell);
   }
};
_loc1.updateItemPosition = function(nItemNum, nPosition)
{
   var _loc3_ = this.Inventory.findFirstItem("ID",nItemNum);
   var _loc2_ = _loc3_.item;
   if(_loc2_.position == 1)
   {
      this.setWeaponItem();
   }
   else if(nPosition == 1)
   {
      this.setWeaponItem(_loc2_);
   }
   _loc2_.position = nPosition;
   this.Inventory.updateItem(_loc3_.index,_loc2_);
};
_loc1.updateItemQuantity = function(nItemNum, nQuantity)
{
   var _loc2_ = this.Inventory.findFirstItem("ID",nItemNum);
   var _loc3_ = _loc2_.item;
   _loc3_.Quantity = nQuantity;
   this.Inventory.updateItem(_loc2_.index,_loc3_);
};
_loc1.getBoostCostAndCountForCharacteristic = function(nCharacID)
{
   var _loc3_ = this.api.lang.getClassText(this.Guild)["b" + nCharacID];
   var _loc6_ = 1;
   var _loc7_ = 1;
   var _loc5_ = 0;
   switch(nCharacID)
   {
      case 10:
         _loc5_ = this.Force;
         break;
      case 11:
         _loc5_ = this.Vitality;
         break;
      case 12:
         _loc5_ = this.Wisdom;
         break;
      case 13:
         _loc5_ = this.Chance;
         break;
      case 14:
         _loc5_ = this.Agility;
         break;
      case 15:
         _loc5_ = this.Intelligence;
   }
   var _loc2_ = 0;
   var _loc4_;
   while(_loc2_ < _loc3_.length)
   {
      _loc4_ = _loc3_[_loc2_][0];
      if(_loc5_ < _loc4_)
      {
         break;
      }
      _loc6_ = _loc3_[_loc2_][1];
      _loc7_ = _loc3_[_loc2_][2] == undefined ? 1 : _loc3_[_loc2_][2];
      _loc2_ += 1;
   }
   return {cost:_loc6_,count:_loc7_};
};
_loc1.updateCloseCombat = function()
{
   this.Spells.updateItem(0,new dofus.datacenter["\x12\x18"](this._oWeaponItem,this.Guild));
};
_loc1.addProperty("sprite",_loc1.__get__sprite,_loc1.__set__sprite);
_loc1.addProperty("basePo",_loc1.__get__basePo,_loc1.__set__basePo);
_loc1.addProperty("weaponItem",_loc1.__get__weaponItem,_loc1.__set__weaponItem);
_loc1.addProperty("totalPo",_loc1.__get__totalPo,_loc1.__set__totalPo);
_loc1.addProperty("maxSummonedCreatures",_loc1.__get__maxSummonedCreatures,_loc1.__set__maxSummonedCreatures);
_loc1.addProperty("spellsBoostManager",_loc1.__get__spellsBoostManager,_loc1.__set__spellsBoostManager);
_loc1.addProperty("SummonedCreatures",_loc1.__get__SummonedCreatures,_loc1.__set__SummonedCreatures);
_loc1.addProperty("totalCriteria",_loc1.__get__totalCriteria,_loc1.__set__totalCriteria);
_loc1.addProperty("totalAgility",_loc1.__get__totalAgility,_loc1.__set__totalAgility);
_loc1.addProperty("data",_loc1.__get__data,_loc1.__set__data);
_loc1.addProperty("account",_loc1.__get__account,_loc1.__set__account);
_global.dofus.datacenter.Heroe.CLASS_NAME = "Heroe";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

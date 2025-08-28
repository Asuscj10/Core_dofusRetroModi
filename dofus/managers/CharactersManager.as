var _SafeStr_6 = 497;
var _SafeStr_7 = 1;
var _loc1 = _global.dofus["\x0b\b"].CharactersManager.prototype;
_loc1.createHeroe = function(sID, _loc3_, _loc4_)
{
   var _loc9_ = new dofus.datacenter.Heroe(sID,ank.battlefield.mc["\x1e\x0e\x10"],dofus.Constants.CLIPS_PERSOS_PATH + _loc4_.gfxID + ".swf",_loc4_.cell,_loc4_.dir,_loc4_.gfxID,_loc4_.title);
   var _loc4_ = _loc9_.data;
   _loc4_.GameActionsManager.init();
   _loc4_.cellNum = Number(_loc4_.cell);
   _loc4_.scaleX = _loc4_.scaleX;
   _loc4_.scaleY = _loc4_.scaleY;
   _loc4_.name = _loc3_;
   _loc4_.Guild = Number(_loc4_.spriteType);
   _loc9_.Guild = _loc4_.Guild;
   _loc4_.Level = Number(_loc4_.level);
   _loc4_.Sex = _loc4_.sex != undefined ? _loc4_.sex : 1;
   _loc4_.color1 = _loc4_.color1 == -1 ? _loc4_.color1 : Number("0x" + _loc4_.color1);
   _loc4_.color2 = _loc4_.color2 == -1 ? _loc4_.color2 : Number("0x" + _loc4_.color2);
   _loc4_.color3 = _loc4_.color3 == -1 ? _loc4_.color3 : Number("0x" + _loc4_.color3);
   _loc4_.Aura = _loc4_.aura != undefined ? _loc4_.aura : 0;
   _loc4_.Merchant = _loc4_.merchant == "1" ? true : false;
   _loc4_.serverID = Number(_loc4_.serverID);
   _loc4_.alignment = _loc4_.alignment;
   _loc4_.rank = _loc4_.rank;
   _loc4_.mount = _loc4_.mount;
   _loc4_.isDead = _loc4_.isDead == 1;
   _loc4_.deathState = Number(_loc4_.isDead);
   _loc4_.deathCount = Number(_loc4_.deathCount);
   _loc4_.lvlMax = Number(_loc4_.lvlMax);
   _loc4_.pvpGain = Number(_loc4_.pvpGain);
   _loc4_.characterModification = _loc4_.characterModification;
   _loc9_.account = _loc4_.account;
   _loc4_.account = _loc4_.account;
   var _loc8_ = _loc4_.items.split("_");
   var _loc5_ = 0;
   var _loc7_;
   var _loc6_;
   while(_loc5_ < _loc8_.length)
   {
      _loc7_ = _loc8_[_loc5_];
      if(_loc7_.length != 0)
      {
         _loc6_ = this.getItemObjectFromData(_loc7_);
         if(_loc6_ != undefined)
         {
            _loc9_.addItem(_loc6_);
         }
      }
      _loc5_ += 1;
   }
   this.setSpriteAccessories(_loc4_,_loc4_.accessories);
   if(_loc4_.LP != undefined)
   {
      _loc4_.LP = _loc4_.LP;
   }
   if(_loc4_.LP != undefined)
   {
      _loc4_.LPmax = _loc4_.LP;
   }
   if(_loc4_.AP != undefined)
   {
      _loc4_.AP = _loc4_.AP;
   }
   if(_loc4_.AP != undefined)
   {
      _loc4_.APinit = _loc4_.AP;
   }
   if(_loc4_.MP != undefined)
   {
      _loc4_.MP = _loc4_.MP;
   }
   if(_loc4_.MP != undefined)
   {
      _loc4_.MPinit = _loc4_.MP;
   }
   if(_loc4_.resistances != undefined)
   {
      _loc4_.resistances = _loc4_.resistances;
   }
   _loc4_.Team = _loc4_.team == undefined ? null : _loc4_.team;
   if(_loc4_.emote != undefined && _loc4_.emote.length != 0)
   {
      _loc4_.direction = _global.ascalion.ank.battlefield.utils.Pathfinding.convertHeightToFourDirection(_loc4_.dir);
      if(_loc4_.emoteTimer != undefined && _loc4_.emote.length != 0)
      {
         _loc4_.startAnimationTimer = _loc4_.emoteTimer;
      }
      _loc4_.startAnimation = "EmoteStatic" + _loc4_.emote;
   }
   if(_loc4_.guildName != undefined)
   {
      _loc4_.guildName = _loc4_.guildName;
   }
   _loc4_.emblem = this.createGuildEmblem(_loc4_.emblem);
   if(_loc4_.restrictions != undefined)
   {
      _loc4_.restrictions = _global.parseInt(_loc4_.restrictions,36);
   }
   if(sID == this.api.datacenter.Player.ID)
   {
      this.updateLocalPlayerData(_loc4_);
      if(!this.api.datacenter.Player.haveFakeAlignment)
      {
         this.api.datacenter.Player.alignment = _loc4_.alignment.clone();
      }
   }
   return _loc9_;
};
_loc1.createCharacter = function(sID, sName, oData)
{
   var _loc4_ = this.api.datacenter.Sprites.getItemAt(sID);
   if(_loc4_ == undefined)
   {
      _loc4_ = new dofus.datacenter["\x13\x01"](sID,ank.battlefield.mc["\x1e\x0e\x10"],dofus.Constants.CLIPS_PERSOS_PATH + oData.gfxID + ".swf",oData.cell,oData.dir,oData.gfxID,oData.title,oData.title2,oData.ornamento);
      this.api.datacenter.Sprites.addItemAt(sID,_loc4_);
   }
   _loc4_.GameActionsManager.init();
   _loc4_.cellNum = Number(oData.cell);
   _loc4_.scaleX = oData.scaleX;
   _loc4_.scaleY = oData.scaleY;
   _loc4_.name = sName;
   _loc4_.Guild = Number(oData.spriteType);
   _loc4_.Level = Number(oData.level);
   _loc4_.esOmega = Number(oData.esomega);
   _loc4_.Sex = oData.sex == undefined ? 1 : oData.sex;
   _loc4_.color1 = oData.color1 != -1 ? Number("0x" + oData.color1) : oData.color1;
   _loc4_.color2 = oData.color2 != -1 ? Number("0x" + oData.color2) : oData.color2;
   _loc4_.color3 = oData.color3 != -1 ? Number("0x" + oData.color3) : oData.color3;
   _loc4_.Aura = oData.aura == undefined ? 0 : oData.aura;
   _loc4_.Merchant = oData.merchant != "1" ? false : true;
   _loc4_.serverID = Number(oData.serverID);
   _loc4_.alignment = oData.alignment;
   _loc4_.rank = oData.rank;
   _loc4_.mount = oData.mount;
   _loc4_.isDead = oData.isDead == 1;
   _loc4_.deathState = Number(oData.isDead);
   _loc4_.deathCount = Number(oData.deathCount);
   _loc4_.lvlMax = Number(oData.lvlMax);
   _loc4_.pvpGain = Number(oData.pvpGain);
   _loc4_.colorNombre = Number(oData.colorNombre);
   _loc4_.esAbonado = oData.esAbonado;
   this.setSpriteAccessories(_loc4_,oData.accessories);
   if(oData.Huida != undefined)
   {
      _loc4_.Huida = oData.Huida;
   }
   if(oData.Placaje != undefined)
   {
      _loc4_.Placaje = oData.Placaje;
   }
   if(oData.LP != undefined)
   {
      _loc4_.LP = oData.LP;
   }
   if(oData.LP != undefined)
   {
      _loc4_.LP = oData.LP;
   }
   if(oData.LP != undefined)
   {
      _loc4_.LPmax = oData.LP;
   }
   if(oData.AP != undefined)
   {
      _loc4_.AP = oData.AP;
   }
   if(oData.AP != undefined)
   {
      _loc4_.APinit = oData.AP;
   }
   if(oData.MP != undefined)
   {
      _loc4_.MP = oData.MP;
   }
   if(oData.MP != undefined)
   {
      _loc4_.MPinit = oData.MP;
   }
   if(oData.resistances != undefined)
   {
      _loc4_.resistances = oData.resistances;
   }
   _loc4_.Team = oData.team != undefined ? oData.team : null;
   if(oData.emote != undefined && oData.emote.length != 0)
   {
      _loc4_.direction = ank.battlefield["\x1e\n\x07"]["\x1e\x16\x1a"].convertHeightToFourDirection(oData.dir);
      if(oData.emoteTimer != undefined && oData.emote.length != 0)
      {
         _loc4_.startAnimationTimer = oData.emoteTimer;
      }
      _loc4_.startAnimation = "EmoteStatic" + oData.emote;
   }
   if(oData.guildName != undefined)
   {
      _loc4_.guildName = oData.guildName;
   }
   _loc4_.emblem = this.createGuildEmblem(oData.emblem);
   if(oData.restrictions != undefined)
   {
      _loc4_.restrictions = _global.parseInt(oData.restrictions,36);
   }
   if(sID == this.api.datacenter.Player.ID)
   {
      if(!this.api.datacenter.Player.haveFakeAlignment)
      {
         this.api.datacenter.Player.alignment = _loc4_.alignment.clone();
      }
   }
   _loc4_.agilidad = oData.agilidad;
   _loc4_.resets = oData.resets;
   _loc4_.Omega = oData.omega;
   _loc4_.subclase = oData.subclase;
   return _loc4_;
};
_loc1.setLocalPlayerDataLeader = function(_loc2_, _loc3_, _loc4_, _loc6_)
{
   var _loc4_ = this.api.datacenter.Player;
   _loc4_.ID = _loc2_;
   _loc4_.Name = _loc3_;
   _loc4_.Guild = _loc4_.guild;
   _loc4_.Level = _loc4_.level;
   _loc4_.Sex = _loc4_.sex;
   _loc4_.color1 = _loc4_.color1 == -1 ? _loc4_.color1 : Number("0x" + _loc4_.color1);
   _loc4_.color2 = _loc4_.color2 == -1 ? _loc4_.color2 : Number("0x" + _loc4_.color2);
   _loc4_.color3 = _loc4_.color3 == -1 ? _loc4_.color3 : Number("0x" + _loc4_.color3);
   _global.API.kernel.debug("HERE AB WP " + _loc6_);
   _loc4_.weaponItem = _loc6_;
};
_loc1.getNameFromData = function(sData)
{
   var _loc3_ = new Object();
   var _loc5_ = sData.split(",");
   if(_loc5_.length == 2)
   {
      _loc3_.name = this.api.lang.getFullNameText(_loc5_);
      _loc3_.gfx = dofus.Constants.GUILDS_MINI_PATH + "6000.swf";
      _loc3_.type = "taxcollector";
   }
   else if(_global.isNaN(Number(sData)))
   {
      _loc3_.name = sData.split("~")[0];
      _loc3_.gfx = dofus.Constants.GUILDS_MINI_PATH + sData.split("~")[1] + ".swf";
      _loc3_.type = "player";
   }
   else
   {
      _loc3_.name = this.api.lang.getMonstersText(Number(sData)).n;
      _loc3_.gfx = dofus.Constants.GUILDS_MINI_PATH + this.api.lang.getMonstersText(Number(sData)).g + ".swf";
      _loc3_.type = "monster";
   }
   return _loc3_;
};
_loc1.createMonsterGroup = function(sID, sName, oData)
{
   var _loc3_ = this.api.datacenter.Sprites.getItemAt(sID);
   if(_loc3_ == undefined)
   {
      _loc3_ = new dofus.datacenter["\t\x1d"](sID,ank.battlefield.mc["\x1e\x0e\x10"],dofus.Constants.CLIPS_PERSOS_PATH + oData.gfxID + ".swf",oData.cell,oData.dir,oData.bonusValue);
      this.api.datacenter.Sprites.addItemAt(sID,_loc3_);
   }
   _loc3_.archimob = oData.ArchiMob;
   _loc3_.GameActionsManager.init();
   _loc3_.cellNum = oData.cell;
   _loc3_.name = sName;
   _loc3_.Level = oData.level;
   _loc3_.scaleX = oData.scaleX;
   _loc3_.scaleY = oData.scaleY;
   _loc3_.noFlip = oData.noFlip;
   _loc3_.color1 = oData.color1 != -1 ? Number("0x" + oData.color1) : oData.color1;
   _loc3_.color2 = oData.color2 != -1 ? Number("0x" + oData.color2) : oData.color2;
   _loc3_.color3 = oData.color3 != -1 ? Number("0x" + oData.color3) : oData.color3;
   _loc3_.totalExp = oData.totalExp;
   this.setSpriteAccessories(_loc3_,oData.accessories);
   return _loc3_;
};

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

var _SafeStr_6 = 302;
var _SafeStr_7 = 1;
var _loc1 = _global.ank.battlefield["\x1c\n"].prototype;
_loc1.setObject2Frame = function(nCellNum, frame)
{
   if(!this.isMapBuild)
   {
      return undefined;
   }
   this.mapHandler.setObject2Frame(nCellNum,frame);
};
_loc1.addDynamicSpriteExtraClip = function(sID, sFile, nColor, bTop)
{
   this.spriteHandler.addDynamicSpriteExtraClip(sID,sFile,nColor,bTop);
};
_loc1.setObject2Interactive = function(nCellNum, bInteractive, nPermanentLevel, nEstrellas)
{
   if(!this.isMapBuild)
   {
      return undefined;
   }
   this.mapHandler.setObject2Interactive(nCellNum,bInteractive,nPermanentLevel,nEstrellas);
};
_loc1.activateTacticMode = function(_loc2_)
{
   this.mapHandler.tacticMode(_loc2_);
};
_loc1.addEstiloVIP = function(sID)
{
   this.spriteHandler.addEstiloVIP(sID);
};
_loc1.setGlowOnPlayer = function(sID, _loc3_)
{
   this.spriteHandler.setGlowOnPlayer(sID,_loc3_);
};
_loc1.removeGlowOnPlayer = function(sID)
{
   _global.API.kernel.debugConsoleNuevoUltimo("removeGlowOnPlayer Battelfield " + sID);
   this.spriteHandler.removeGlowOnPlayer(sID);
};
_loc1.addSpritePoints = function(sID, _loc3_, nTypePoint)
{
   var _loc4_ = this._oDatacenter.Sprites.getItemAt(sID);
   if(_loc4_ == undefined)
   {
      ank["\x1e\n\x07"]["\x0b\f"].err("[addSpritePoints] Sprite inexistant");
      return undefined;
   }
   if(!_loc4_.isVisible)
   {
      return undefined;
   }
   var _loc5_ = _loc4_.mc;
   var _loc6_ = _loc5_._x;
   var _loc8_;
   var _loc3_;
   if(this.overHeadHandler.overHeadID == sID)
   {
      _loc8_ = this.overHeadHandler.overHead.getBounds(this);
      _loc3_ = Math.max(_loc8_.yMin + 10,50);
      if(_global.isNaN(_loc3_))
      {
         _loc3_ = Math.max(_loc5_._y - 50,50);
      }
   }
   else
   {
      _loc3_ = Math.max(_loc5_._y - 50,50);
   }
   if(_loc6_ == 0 || _loc3_ == 0)
   {
      ank["\x1e\n\x07"]["\x0b\f"].err("[addSpritePoints] le sprite n\'est pas encore placé");
      return undefined;
   }
   this.pointsHandler.addPoints(sID,_loc6_,_loc3_,_loc3_,nTypePoint);
};
_loc1.initialize = function(_loc2_, _loc3_, _loc4_, _loc5_)
{
   this._oDatacenter = _loc2_;
   this._sGroundFile = _loc3_;
   if(!this.initializeDatacenter())
   {
      ank["\x1e\n\x07"]["\x0b\f"].err("BattleField -> Init datacenter impossible");
      this.onInitError();
   }
   ank["\x1e\n\x07"]["\x0e\x1b"].addExtensions();
   if(_global.GAC == undefined)
   {
      _global.GAC = new ank.battlefield["\r\x16"]();
      _global.GAC.setAccessoriesRoot(_loc5_);
   }
   this.attachClassMovie(ank.battlefield.mc.Container,"_mcMainContainer",10,[this,this._oDatacenter,_loc4_]);
   this._bMapBuild = false;
   this.loadManager = new ank.battlefield.LoadManager(this.createEmptyMovieClip("LoadManager",this.getNextHighestDepth()));
   this.fightPointAnimManager = new dofus["\x0b\b"].FightPointAnimManager(_loc6_);
};

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

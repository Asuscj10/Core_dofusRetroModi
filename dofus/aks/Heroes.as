var _SafeStr_6 = 56;
var _SafeStr_7 = 1;
if(!dofus)
{
   _global.dofus = new Object();
}
if(!dofus.aks)
{
   _global.dofus.aks = new Object();
}
_global.dofus.aks.Heroes = function(oAKS, oAPI)
{
   super.initialize(oAKS,oAPI);
};
_global.dofus.aks.Heroes.prototype = new dofus.aks.Handler();
var _loc1 = _global.dofus.aks.Heroes.prototype;
_loc1.onCreate = function(bSuccess, sExtraData)
{
   var _loc2_;
   if(bSuccess)
   {
      this.api.ui.loadUIComponent("Heroesp","Heroesp",undefined,{bStrayIfPresent:true});
   }
   else
   {
      _loc2_ = sExtraData.charAt(0);
      switch(_loc2_)
      {
         case "a":
            this.api.kernel.showMessage(undefined,this.api.lang.getText("KOLISEO_ALREADY_IN_GROUP"),"ERROR_CHAT",{name:"KoliseoError"});
            break;
         case "f":
            this.api.kernel.showMessage(undefined,this.api.lang.getText("KOLISEO_FULL"),"ERROR_CHAT",{name:"KoliseoError"});
         default:
            return;
      }
   }
};
_loc1.onLeave = function(sExtraData)
{
   var _loc3_ = this.api.ui.getUIComponent("Heroesp");
   if(_loc3_.followID != undefined)
   {
      this.api.kernel.GameManager.updateCompass(this.api.datacenter.Basics.banner_targetCoords[0],this.api.datacenter.Basics.banner_targetCoords[1]);
   }
   var _loc2_ = _loc3_.getMember(sExtraData).name;
   if(_loc2_ != undefined)
   {
      this.api.kernel.showMessage(undefined,this.api.lang.getText("A_KICK_FROM_KOLISEO",[_loc2_]),"INFO_CHAT");
   }
   else
   {
      this.api.kernel.showMessage(undefined,this.api.lang.getText("LEAVE_GROUP"),"INFO_CHAT");
   }
   this.api.ui.unloadUIComponent("Heroesp");
   this.api.ui.unloadUIComponent("AskYesNoIgnoreKoliseo");
   this.api.ui.unloadUIComponent("AskCancelKoliseo");
   this.api.datacenter.Player.inKoliseo = false;
   this.api.datacenter.Basics.aks_infos_highlightCoords_clear(2);
};
_loc1.onMovement = function(sExtraData)
{
   _global.API.kernel.debugConsoleNuevo("onMovement " + sExtraData);
   var _loc33_ = sExtraData.charAt(0) == "+";
   var _loc7_ = this.api.ui.getUIComponent("Heroesp");
   var _loc31_ = sExtraData.substr(1).split("|");
   var _loc8_ = -1;
   var _loc3_;
   var _loc6_;
   var _loc18_;
   var _loc19_;
   var _loc17_;
   var _loc14_;
   var _loc11_;
   var _loc9_;
   var _loc29_;
   var _loc27_;
   var _loc25_;
   var _loc23_;
   var _loc21_;
   var _loc5_;
   var _loc15_;
   var _loc12_;
   var _loc10_;
   var _loc30_;
   var _loc28_;
   var _loc26_;
   var _loc24_;
   var _loc22_;
   var _loc20_;
   var _loc16_;
   var _loc13_;
   var _loc4_;
   while(true)
   {
      _loc8_ = _loc8_ + 1;
      if(_loc8_ >= _loc31_.length)
      {
         break;
      }
      _global.API.kernel.debugConsoleNuevo("onMovement while");
      _loc3_ = String(_loc31_[_loc8_]).split(";");
      _loc6_ = _loc3_[0];
      switch(sExtraData.charAt(0))
      {
         case "+":
            _loc18_ = _loc3_[1];
            _loc19_ = _loc3_[2];
            _loc17_ = Number(_loc3_[3]);
            _loc14_ = Number(_loc3_[4]);
            _loc11_ = Number(_loc3_[5]);
            _loc9_ = _loc3_[6];
            _loc29_ = _loc3_[7];
            _loc27_ = Number(_loc3_[8]);
            _loc25_ = Number(_loc3_[9]);
            _loc23_ = Number(_loc3_[10]);
            _loc21_ = Number(_loc3_[11]);
            _loc5_ = new Object();
            _loc5_.id = _loc6_;
            _loc5_.name = _loc18_;
            _loc5_.gfxFile = dofus.Constants.CLIPS_PERSOS_PATH + _loc19_ + ".swf";
            _loc5_.color1 = _loc17_;
            _loc5_.color2 = _loc14_;
            _loc5_.color3 = _loc11_;
            _loc5_.life = _loc29_;
            _loc5_.level = _loc27_;
            _loc5_.initiative = _loc25_;
            _loc5_.prospection = _loc23_;
            _loc5_.side = _loc21_;
            this.api.kernel.CharactersManager.setSpriteAccessories(_loc5_,_loc9_);
            _global.API.kernel.debugConsoleNuevo("onMovement addMember");
            _loc7_.addMember(_loc5_);
            break;
         case "-":
            _loc7_.removeMember(_loc6_,true);
            break;
         case "~":
            _loc15_ = _loc3_[1];
            _loc12_ = _loc3_[2];
            _loc10_ = Number(_loc3_[3]);
            _loc30_ = Number(_loc3_[4]);
            _loc28_ = Number(_loc3_[5]);
            _loc26_ = _loc3_[6];
            _loc24_ = _loc3_[7];
            _loc22_ = Number(_loc3_[8]);
            _loc20_ = Number(_loc3_[9]);
            _loc16_ = Number(_loc3_[10]);
            _loc13_ = Number(_loc3_[11]);
            _loc4_ = new Object();
            _loc4_.id = _loc6_;
            _loc4_.name = _loc15_;
            _loc4_.gfxFile = dofus.Constants.CLIPS_PERSOS_PATH + _loc12_ + ".swf";
            _loc4_.color1 = _loc10_;
            _loc4_.color2 = _loc30_;
            _loc4_.color3 = _loc28_;
            _loc4_.life = _loc24_;
            _loc4_.level = _loc22_;
            _loc4_.initiative = _loc20_;
            _loc4_.prospection = _loc16_;
            _loc4_.side = _loc13_;
            this.api.kernel.CharactersManager.setSpriteAccessories(_loc4_,_loc26_);
            _loc7_.updateData(_loc4_);
      }
   }
   _loc7_.refresh();
};
ASSetPropFlags(_loc1,null,1);

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

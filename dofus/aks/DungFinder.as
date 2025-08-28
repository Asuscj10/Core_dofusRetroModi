var _SafeStr_6 = 486;
var _SafeStr_7 = 1;
if(!dofus)
{
   _global.dofus = new Object();
}
if(!dofus.aks)
{
   _global.dofus.aks = new Object();
}
_global.dofus.aks.DungFinder = function(oAKS, oAPI)
{
   super.initialize(oAKS,oAPI);
};
_global.dofus.aks.DungFinder.prototype = new dofus.aks.Handler();
var _loc1 = _global.dofus.aks.DungFinder.prototype;
_loc1.onInviteFinder = function(bSuccess, sExtraData)
{
   var _loc4_;
   var _loc2_;
   var _loc3_;
   var _loc5_;
   if(bSuccess)
   {
      _loc4_ = sExtraData.split("|");
      _loc2_ = _loc4_[0];
      _loc3_ = _loc4_[1];
      _loc5_ = _loc4_[2];
      if(_loc2_ == undefined || _loc3_ == undefined)
      {
         this.refuseInvitation();
         return undefined;
      }
      if(_loc2_ == this.api.datacenter.Player.Name)
      {
         this.api.kernel.showMessage(this.api.lang.getText("DUNGFINDER"),this.api.lang.getText("WAITIN_CONFIRMATION",[_loc3_]),"INFO_CANCEL",{name:"Koliseo",listener:this});
      }
      if(_loc3_ == this.api.datacenter.Player.Name)
      {
         if(this.api.kernel.ChatManager.isBlacklisted(_loc2_))
         {
            this.refuseInvitation();
            return undefined;
         }
         this.api.kernel.showMessage(undefined,this.api.lang.getText("ACCEPT_DUNG_FINDER",[this.api.kernel.ChatManager.getLinkName(_loc2_)]),"INFO_CHAT");
         this.api.kernel.showMessage(this.api.lang.getText("DUNGFINDER"),this.api.lang.getText("ACCEPT_DUNG_FINDER",[_loc2_]) + "\n" + _loc5_,"CAUTION_YESNOIGNORE",{name:"Koliseo",player:_loc2_,listener:this,params:{player:_loc2_}});
         this.api.sounds.events.onGameInvitation();
      }
   }
};
_loc1.onRefuseFinder = function(sExtraData)
{
   this.api.ui.unloadUIComponent("AskYesNoIgnoreKoliseo");
   this.api.ui.unloadUIComponent("AskCancelKoliseo");
};
_loc1.onAcceptFinder = function(sExtraData)
{
   this.api.ui.unloadUIComponent("AskYesNoIgnoreKoliseo");
   this.api.ui.unloadUIComponent("AskCancelKoliseo");
};
_loc1.cancel = function(oEvent)
{
   var _loc0_;
   if((_loc0_ = oEvent.target._name) === "AskCancelKoliseo")
   {
      this.refuseInvitation();
   }
};
_loc1.ignore = function(oEvent)
{
   var _loc0_;
   if((_loc0_ = oEvent.target._name) === "AskYesNoIgnoreKoliseo")
   {
      this.api.kernel.ChatManager.addToBlacklist(oEvent.params.player);
      this.api.kernel.showMessage(undefined,this.api.lang.getText("TEMPORARY_BLACKLISTED",[oEvent.params.player]),"INFO_CHAT");
      this.refuseInvitation(oEvent.params.spriteID);
   }
};
_loc1.yes = function(oEvent)
{
   var _loc0_;
   if((_loc0_ = oEvent.target._name) === "AskYesNoIgnoreKoliseo")
   {
      this.acceptInvitation();
   }
};
_loc1.no = function(oEvent)
{
   var _loc0_;
   if((_loc0_ = oEvent.target._name) === "AskYesNoIgnoreKoliseo")
   {
      this.refuseInvitation();
   }
};
_loc1.refuseInvitation = function()
{
   this.aks.send("wpR",false);
};
_loc1.acceptInvitation = function()
{
   this.aks.send("wpA");
};
ASSetPropFlags(_loc1,null,1);

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

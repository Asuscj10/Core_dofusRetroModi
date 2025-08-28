var _SafeStr_6 = 196;
var _SafeStr_7 = 1;
if(!dofus)
{
   _global.dofus = new Object();
}
if(!dofus["\r\x14"])
{
   _global.dofus["\r\x14"] = new Object();
}
if(!dofus["\r\x14"].gapi)
{
   _global.dofus["\r\x14"].gapi = new Object();
}
if(!dofus["\r\x14"].gapi.ui)
{
   _global.dofus["\r\x14"].gapi.ui = new Object();
}
_global.dofus["\r\x14"].gapi.ui.Heroesp = function()
{
   super();
};
_global.dofus["\r\x14"].gapi.ui.Heroesp.prototype = new ank.gapi.core["\x1e\n\f"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.Heroesp.prototype;
_loc1.__get__leaderID = function()
{
   return this._sLeaderID;
};
_loc1.__get__followID = function()
{
   return this._sFollowID;
};
_loc1.addMember = function(oMember, bRefresh)
{
   _global.API.kernel.debugConsoleNuevo("ADD MEMBER");
   this._aMembers.push(oMember);
   if(bRefresh)
   {
      _global.API.kernel.debugConsoleNuevo("ADD MEMBER");
      this.updateData();
   }
};
_loc1.getMember = function(sMemberID)
{
   var _loc2_ = this._aMembers.findFirstItem("id",sMemberID);
   if(_loc2_.index != -1)
   {
      return _loc2_.item;
   }
   return null;
};
_loc1.getMemberById = function(nMemberID)
{
   var _loc2_ = -1;
   while(true)
   {
      _loc2_ = _loc2_ + 1;
      if(_loc2_ >= 8)
      {
         break;
      }
      if(this._aMembers[_loc2_].id == nMemberID)
      {
         return this._aMembers[_loc2_];
      }
   }
   return null;
};
_loc1.removeMember = function(sMemberID, bRefresh)
{
   var _loc2_ = this._aMembers.findFirstItem("id",sMemberID);
   if(_loc2_.index != -1)
   {
      this._aMembers.removeItems(_loc2_.index,1);
   }
   if(bRefresh)
   {
      this.updateData();
   }
};
_loc1.refresh = function()
{
   this.addToQueue({object:this,method:this.updateData});
};
_loc1.init = function()
{
   super.init(false,dofus["\r\x14"].gapi.ui.Heroesp.CLASS_NAME);
   this._aMembers = new ank["\x1e\n\x07"]["\x0f\x01"]();
};
_loc1.destroy = function()
{
   this.gapi.hideTooltip();
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.updateData});
   this.addToQueue({object:this,method:this.initOption});
};
_loc1.addListeners = function()
{
   this._mcInfo.gotoAndStop(3);
   this._btnOpenClose.addEventListener("click",this);
   this._btnOpenClose.addEventListener("over",this);
   this._btnOpenClose.addEventListener("out",this);
};
_loc1.updateData = function(oMemberTarget)
{
   var _loc12_ = 0;
   this._nLvlTotal = 0;
   this._nProspectionTotal = 0;
   this._nIniciativaTotal = 0;
   var _loc14_ = false;
   _global.API.kernel.debugConsoleNuevo("MEMBER LENGTH " + this._aMembers.length);
   var _loc9_;
   var _loc5_;
   var _loc7_;
   var _loc8_;
   var _loc3_;
   var _loc6_;
   var _loc4_;
   var _loc11_;
   if(this._aMembers.length != 0)
   {
      _loc9_ = -1;
      while(true)
      {
         _loc9_ = _loc9_ + 1;
         if(_loc9_ >= 8)
         {
            break;
         }
         _loc5_ = this._aMembers[_loc9_];
         _loc7_ = this["_piMember" + _loc12_++];
         if(oMemberTarget && oMemberTarget.id == _loc5_.id)
         {
            _loc5_ = oMemberTarget;
            this._aMembers[_loc9_] = oMemberTarget;
         }
         _loc7_.setData(_loc5_);
         _loc7_.isFollowing = _loc5_.id == this._sFollowID;
         if(_loc7_.isInGroup)
         {
            this._nLvlTotal += _loc5_.level;
            this._nProspectionTotal += _loc5_.prospection;
            this._nIniciativaTotal += _loc5_.initiative;
         }
      }
      _loc8_ = true;
      while(_loc8_)
      {
         _loc8_ = false;
         _loc3_ = -1;
         while(true)
         {
            _loc3_ = _loc3_ + 1;
            if(_loc3_ >= 7)
            {
               break;
            }
            if(this._aMembers[_loc3_].initiative < this._aMembers[_loc3_ + 1].initiative)
            {
               _loc6_ = this._aMembers[_loc3_];
               this._aMembers[_loc3_] = this._aMembers[_loc3_ + 1];
               this._aMembers[_loc3_ + 1] = _loc6_;
               _loc8_ = true;
            }
            _loc4_ = this["_piMember" + _loc3_];
            _loc4_._visible = !this._btnOpenClose.selected;
            _loc4_.setData(this._aMembers[_loc3_]);
            _loc4_.isFollowing = this._aMembers[_loc3_].id == this._sFollowID;
            if(_loc4_.isInGroup)
            {
               _loc11_ = _loc4_;
            }
         }
      }
   }
   var ref = this;
   this._mcInfo.onRollOver = function()
   {
      ref.over({target:this});
   };
   this._mcInfo.onRollOut = function()
   {
      ref.out({target:this});
   };
};
_loc1.over = function(oEvent)
{
   switch(oEvent.target)
   {
      case this._btnOpenClose:
         this.gapi.showTooltip(this.api.lang.getText("PARTY_OPEN_CLOSE"),oEvent.target,20);
         break;
      case this._mcInfo:
         this.gapi.showTooltip(this.api.lang.getText("TOTAL_INITIATIVE") + " : " + this._nIniciativaTotal + "\n" + this.api.lang.getText("TOTAL_LEVEL") + " : " + this._nLvlTotal + "\n" + this.api.lang.getText("TOTAL_DISCERNMENT") + " : " + this._nProspectionTotal,oEvent.target,20);
      default:
         return;
   }
};
_loc1.click = function(oEvent)
{
   this._piMember0._visible = !this._btnOpenClose.selected;
   this._piMember1._visible = !this._btnOpenClose.selected;
   this._piMember2._visible = !this._btnOpenClose.selected;
   this._piMember3._visible = !this._btnOpenClose.selected;
   this._piMember4._visible = !this._btnOpenClose.selected;
   this._piMember5._visible = !this._btnOpenClose.selected;
   this._piMember6._visible = !this._btnOpenClose.selected;
   this._piMember7._visible = !this._btnOpenClose.selected;
   this._mcInfo._visible = !this._btnOpenClose.selected;
};
_loc1.out = function(oEvent)
{
   this.gapi.hideTooltip();
};
_loc1.addProperty("followID",_loc1.__get__followID,function()
{
}
);
ASSetPropFlags(_loc1,null,1);
_global.dofus["\r\x14"].gapi.ui.Heroesp.CLASS_NAME = "Heroesp";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

var _SafeStr_6 = 981;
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
_global.dofus["\r\x14"].gapi.ui.Preview = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.Preview.prototype = new ank.gapi.core["\x1e\n\f"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.Preview.prototype;
_loc1.init = function()
{
   super.init(false,dofus["\r\x14"].gapi.ui.Preview.CLASS_NAME);
};
_loc1.__set__item = function(sData)
{
   this.sItems = sData;
};
_loc1.__set__tipo = function(sData)
{
   this.tipo = sData;
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initTexts});
   this.addToQueue({object:this,method:this.initComponent});
};
_loc1.click = function(var2)
{
   switch(var2.target)
   {
      case this._btnClose:
      case this._btnCancel:
         this.gapi.unloadUIComponent("Preview");
      default:
         return;
   }
};
_loc1.addListeners = function()
{
   this._btnCancel.addEventListener("click",this);
   this._btnClose.addEventListener("click",this);
};
_loc1.initComponent = function()
{
   this.showMyself();
};
_loc1.showMyself = function()
{
   var _loc5_ = false;
   var _loc20_ = false;
   var _loc9_ = this.api.datacenter.Player.data;
   if(_loc9_ == undefined)
   {
      this._svCharacter._visible = false;
      this._csColors._visible = false;
      return undefined;
   }
   var _loc15_;
   var _loc13_;
   var _loc11_;
   if(this._svCharacter.spriteData == undefined)
   {
      _loc15_ = _loc9_.color1;
      _loc13_ = _loc9_.color2;
      _loc11_ = _loc9_.color3;
   }
   else
   {
      _loc15_ = this._svCharacter.getColor(1);
      _loc13_ = this._svCharacter.getColor(2);
      _loc11_ = this._svCharacter.getColor(3);
   }
   this._oColors = {color1:_loc15_,color2:_loc13_,color3:_loc11_};
   this._svCharacter.zoom = 200;
   this._svCharacter.spriteAnims = ["StaticF","StaticR","StaticL","WalkF","RunF","Anim2R","Anim2L"];
   this._svCharacter.refreshDelay = 50;
   this._svCharacter.useSingleLoader = true;
   var _loc18_ = this.api.datacenter.Player.Guild;
   var _loc17_ = this.api.datacenter.Player.Sex;
   this._csColors.breed = _loc18_;
   this._csColors.sex = _loc17_;
   this._csColors.colors = [_loc15_,_loc13_,_loc11_];
   var _loc19_ = _loc18_ + "" + _loc17_;
   var _loc14_ = new ank.battlefield.datacenter["\x1e\x0e\x10"](undefined,ank.battlefield.mc["\x1e\x0e\x10"],dofus.Constants.CLIPS_PERSOS_PATH + _loc19_ + ".swf",undefined,5);
   var _loc16_ = sExtraData.split("|");
   var _loc21_ = _loc16_[0];
   var _loc23_ = _loc16_[1].split(",");
   var _loc8_ = new Array();
   var _loc2_ = 0;
   var _loc4_;
   var _loc3_;
   while(_loc2_ < 5)
   {
      _loc4_ = this.sItems;
      _loc3_ = new dofus.datacenter["\x11"](undefined,undefined,undefined);
      switch(this.tipo)
      {
         case 16:
            if(_loc2_ == 1)
            {
               _loc3_ = new dofus.datacenter["\x11"](_loc4_,undefined,undefined);
            }
            break;
         case 17:
            if(_loc2_ == 2)
            {
               _loc3_ = new dofus.datacenter["\x11"](_loc4_,undefined,undefined);
            }
            break;
         case 18:
            if(_loc2_ == 3)
            {
               _loc3_ = new dofus.datacenter["\x11"](_loc4_,undefined,undefined);
            }
            break;
         case 82:
            if(_loc2_ == 4)
            {
               _loc3_ = new dofus.datacenter["\x11"](_loc4_,undefined,undefined);
            }
      }
      _loc8_[_loc2_] = _loc3_;
      _loc2_ += 1;
   }
   var _loc22_ = this.api.datacenter.Sprites.getItemAt(_loc21_);
   if(!_loc5_)
   {
      _loc14_.accessories = _loc8_;
   }
   var _loc6_;
   var _loc10_;
   var _loc7_;
   if(_loc20_)
   {
      _loc6_ = this.api.datacenter.Player.mount;
      if(_loc6_ != undefined)
      {
         _loc10_ = new dofus.datacenter.Mount(_loc6_.modelID,Number(_loc19_));
         _loc7_ = false;
         for(var _loc12_ in _loc6_.capacities)
         {
            _loc5_ = _loc6_.capacities[_loc12_].data;
            if(_loc5_ == 9)
            {
               _loc7_ = true;
               break;
            }
         }
         if(_loc7_)
         {
            _loc10_.capacities = _loc6_.capacities;
            _loc10_.customColor1 = _loc13_;
            _loc10_.customColor2 = _loc11_;
            _loc10_.customColor3 = _loc11_;
         }
         _loc14_.mount = _loc10_;
      }
   }
   this._svCharacter.enableBlur = true;
   this._svCharacter.refreshAccessories = !_loc5_;
   this._svCharacter.sourceSpriteData = _loc9_;
   this._svCharacter.spriteData = _loc14_;
   this._svCharacter.setColors(this._oColors);
};
_loc1.initTexts = function()
{
   this._winBg.title = this.api.lang.getText("PREVIEW_WINDOW");
   this._lblCharacterName.text = this.api.datacenter.Player.Name;
   this._btnCancel.label = this.api.lang.getText("BACK");
};
_loc1.addProperty("item",function()
{
}
,_loc1.__set__item);
_loc1.addProperty("type",function()
{
}
,_loc1.__set__tipo);
_loc1.sItems = 0;
_loc1.tipo = 0;
ASSetPropFlags(_loc1,null,1);
_global.dofus["\r\x14"].gapi.ui.Preview.CLASS_NAME = "Preview";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

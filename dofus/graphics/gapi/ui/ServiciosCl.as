var _SafeStr_6 = 963;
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
_global.dofus["\r\x14"].gapi.ui.ServiciosCl = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.ServiciosCl.prototype = new ank.gapi.core["\x1e\n\r"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.ServiciosCl.prototype;
_loc1.__set__Ogrinas = function(nValue)
{
   this._nOgrinas = Number(nValue);
};
_loc1.__set__Creditos = function(nValue)
{
   this._nCreditos = Number(nValue);
};
_loc1.__set__Data = function(sData)
{
   this._sData = sData;
};
_loc1.__set__Link = function(sData)
{
   this._sLink = sData;
};
_loc1.init = function()
{
   super.init(false,dofus["\r\x14"].gapi.ui.ServiciosCl.CLASS_NAME);
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initTexts});
   this.addToQueue({object:this,method:this.initData});
};
_loc1.addListeners = function()
{
   this._btnCerrar.addEventListener("click",this);
   this._btnComprar.addEventListener("click",this);
   var _loc3_ = 0;
   while(_loc3_ <= 11)
   {
      this["_btnClase" + _loc3_].addEventListener("click",this);
      _loc3_ += 1;
   }
   if(_global.NO_CREDITOS)
   {
      this._txtCreditos._visible = false;
      this._iconCreditos._visible = false;
      this._txtOgrinas._y -= 15;
      this._iconOgrinas._y -= 15;
   }
};
_loc1.initTexts = function()
{
   this._txtOgrinas.text = this._nOgrinas;
   this._txtCreditos.text = this._nCreditos;
   this._txtComprar.text = this.api.lang.getText("BUY");
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ <= 11)
   {
      _loc3_ = this.api.lang.getClassText(_loc2_ + 1);
      this["_lblClassName" + _loc2_].text = _loc3_.sn;
      this["price" + _loc2_].text = this._sData;
      _loc2_ += 1;
   }
};
_loc1.initData = function()
{
   var _loc7_ = this._sData.split("|");
   var _loc9_ = _loc7_.length;
   var _loc8_ = new ank.utils.ExtendedArray();
   var _loc5_ = 0;
   var _loc4_;
   var _loc6_;
   var _loc3_;
   while(_loc5_ < _loc9_)
   {
      _loc4_ = _loc7_[_loc5_];
      if(!(_loc4_ == undefined || _loc4_ == ""))
      {
         _loc6_ = _loc4_.split(";");
         _loc3_ = new Object();
         _loc3_.id = _global.parseInt(_loc6_[0]);
         _loc3_.descripcion = this.api.lang.getText("SERVICIO_" + _loc3_.id);
         _loc3_.ogrinas = _global.parseInt(_loc6_[1]);
         _loc8_.push(_loc3_);
      }
      _loc5_ = _loc5_ + 1;
   }
   this._dgServicios.dataProvider = _loc8_;
};
_loc1.actualizar = function(nCreditos, nOgrinas)
{
   this._nOgrinas = Number(nOgrinas);
   this._txtOgrinas.text = this._nOgrinas;
   this._nCreditos = Number(nCreditos);
   this._txtCreditos.text = this._nCreditos;
};
_loc1.click = function(oEvent)
{
   switch(oEvent.target._name)
   {
      case "_btnClase0":
         this.api.network.send("wL1");
         break;
      case "_btnClase1":
         this.api.network.send("wL2");
         break;
      case "_btnClase2":
         this.api.network.send("wL3");
         break;
      case "_btnClase3":
         this.api.network.send("wL4");
         break;
      case "_btnClase4":
         this.api.network.send("wL5");
         break;
      case "_btnClase5":
         this.api.network.send("wL6");
         break;
      case "_btnClase6":
         this.api.network.send("wL7");
         break;
      case "_btnClase7":
         this.api.network.send("wL8");
         break;
      case "_btnClase8":
         this.api.network.send("wL9");
         break;
      case "_btnClase9":
         this.api.network.send("wL10");
         break;
      case "_btnClase10":
         this.api.network.send("wL11");
         break;
      case "_btnClase11":
         this.api.network.send("wL12");
      default:
         return;
      case "_btnCerrar":
         this.close();
         return undefined;
   }
};
_loc1.close = function()
{
   this.gapi.unloadUIComponent("Panel");
   this.unloadThis();
};
_loc1.addProperty("ogrinas",function()
{
}
,_loc1.__set__Ogrinas);
_loc1.addProperty("data",function()
{
}
,_loc1.__set__Data);
_loc1._sLink = "https://nebulia.ws/index.php/user/tokens";
_loc1._sData = 0;
_loc1._nOgrinas = 0;
ASSetPropFlags(_loc1,null,1);
_global.dofus["\r\x14"].gapi.ui.ServiciosCl.CLASS_NAME = "ServiciosCl";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

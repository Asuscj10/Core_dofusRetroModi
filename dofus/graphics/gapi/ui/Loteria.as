var _SafeStr_6 = 863;
var _SafeStr_7 = 1;
_global.dofus["\r\x14"].gapi.ui.Loteria = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.Loteria.prototype = new ank.gapi.core["\x1e\n\f"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.Loteria.prototype;
_loc1.__set__Coste = function(sValue)
{
   this._nCoste = sValue;
};
_loc1.__set__Premio = function(sValue)
{
   this._nPremio = sValue;
};
_loc1.init = function()
{
   super.init(false,"Loteria");
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initTexts});
};
_loc1.addListeners = function()
{
   this._btnOk.addEventListener("click",this);
   this._btnCancel.addEventListener("click",this);
};
_loc1.initTexts = function()
{
   this._txtNroBoleto.restrict = "0-9";
   this._txtNroBoleto.maxChars = 4;
   this._btnOk.label = this.api.lang.getText("BUY");
   this._lblPremio.text = this.api.lang.getText("PREMIO");
   this._lblCoste.text = this.api.lang.getText("PRICE");
   this._txtPremio.text = this._nPremio;
   this._txtCoste.text = this._nCoste;
   this._ldrGrande.contentPath = "OgrineSymbol";
   this._ldrChico.contentPath = "OgrineSymbol";
};
_loc1.updatePrice = function(oEvente)
{
   this._txtPremio.text = oEvente;
};
_loc1.click = function(oEvent)
{
   switch(oEvent.target)
   {
      case this._btnOk:
         this.api.network.send("wI");
         break;
      case this._btnCancel:
         this.api.ui.unloadUIComponent("Loteria");
      default:
         return;
   }
};
_loc1.addProperty("coste",function()
{
}
,_loc1.__set__Coste);
_loc1.addProperty("premio",function()
{
}
,_loc1.__set__Premio);
ASSetPropFlags(_loc1,null,1);
_global.dofus["\r\x14"].gapi.ui.Loteria.CLASS_NAME = "Loteria";
_loc1._nPremio = "";
_loc1._nCoste = "";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

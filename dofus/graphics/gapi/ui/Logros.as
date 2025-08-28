var _SafeStr_6 = 629;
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
_global.dofus["\r\x14"].gapi.ui.Logros = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.Logros.prototype = new ank.gapi.core["\x1e\n\f"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.Logros.prototype;
_loc1.__set__data = function(sData)
{
   this._sData = sData;
};
_loc1.init = function()
{
   super.init(false,dofus["\r\x14"].gapi.ui.Logros.CLASS_NAME);
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.initTexts});
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initData});
   this.addToQueue({object:this,method:this.updateData,params:[0]});
};
_loc1.addListeners = function()
{
   this._dgLogros.addEventListener("itemSelected",this);
   this._lstLogros.addEventListener("itemSelected",this);
   this._btnClose.addEventListener("click",this);
   this._btnSearch.addEventListener("click",this);
   this._btnRemoveSuccess.addEventListener("click",this);
   this._btnRemoveSuccess.addEventListener("over",this);
   this._btnRemoveSuccess.addEventListener("out",this);
};
_loc1.initTexts = function()
{
   this._winBackground.title = this.api.lang.getText("LOGROS");
   this._lstLogros.columnsNames = ["",this.api.lang.getText("CATEGORIES")];
   this._btnSearch.label = this.api.lang.getText("SERACH");
   this._lblPersoScore.text = this.api.lang.getText("PERSO_SCORE");
   this._lblDetailLogro.text = this.api.lang.getText("SUCCESS_DETAILS");
   this._lblHideSuccess.text = this.api.lang.getText("HIDE_COMPLETED_ACHIEVEMENTS");
   this._lblNoSuccess.text = this.api.lang.getText("NO_SUCCESS_ON_CATEGORY");
   this._tiSearch.text = "";
   this._tiSearch.setFocus();
   this._tiSearch.borderColor3 = 65280;
   this._ldrBanner.contentPath = "clips/logros/banner.swf";
};
_loc1.initData = function()
{
   this._btnRemoveSuccess.selected = this.api.kernel.OptionsManager.getOption("hideSuccessComplete");
   var _loc9_ = this._sData.split("|")[3].split(";");
   var _loc12_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc7_ = 0;
   var _loc2_;
   for(_loc7_ in _loc9_)
   {
      _loc2_ = new Object();
      _loc2_.id = _loc9_[_loc7_].split(",")[0];
      _loc2_.name = this.api.lang.getText("LCATEGORY_" + _loc2_.id);
      _loc2_.icon = _loc9_[_loc7_].split(",")[2];
      _loc2_.logros = true;
      _loc12_.push(_loc2_);
      _loc7_ = _loc7_ + 1;
   }
   _loc12_.reverse();
   this._lstLogros.dataProvider = _loc12_;
   var _loc13_ = this._sData.split("|")[1];
   this._txtPuntos.text = _loc13_;
   var _loc8_ = this._sData.split("|")[0].split(",");
   this._aLogros = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc11_ = this._sData.split("|")[2].split(";");
   var _loc10_ = 0;
   var _loc6_ = 0;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   for(_loc10_ in _loc11_)
   {
      _loc5_ = _loc11_[_loc10_];
      _loc2_ = new Object();
      _loc2_.id = _loc5_.split("~")[0];
      _loc2_.name = _loc5_.split("~")[1];
      _loc2_.level = _loc5_.split("~")[2];
      _loc2_.tipo = _loc5_.split("~")[3];
      _loc2_.ldr = _loc5_.split("~")[4];
      for(_loc6_ in _loc8_)
      {
         _loc4_ = _loc8_[_loc6_];
         _loc3_ = _loc2_.id;
         if(_loc3_ == _loc4_ || _loc3_ == Number(_loc4_))
         {
            _loc2_.completo = true;
            break;
         }
         _loc6_ = _loc6_ + 1;
      }
      this._aLogros.push(_loc2_);
      _loc10_ = _loc10_ + 1;
   }
   this._mcPlacerLogrosDetail._visible = true;
   this._ctr0._visible = false;
   this._txtCant0._visible = false;
   this._bg0._visible = false;
   this._ctr1._visible = false;
   this._txtCant1._visible = false;
   this._bg1._visible = false;
   this._ctr2._visible = false;
   this._txtCant2._visible = false;
   this._bg2._visible = false;
   this._ctr3._visible = false;
   this._txtCant3._visible = false;
   this._bg3._visible = false;
   this._ctr4._visible = false;
   this._txtCant4._visible = false;
   this._bg4._visible = false;
   this._ctr5._visible = false;
   this._txtCant5._visible = false;
   this._bg5._visible = false;
   this.kkD._visible = false;
   this.xpD._visible = false;
   this._txtKamas._visible = false;
   this._txtXP._visible = false;
};
_loc1.updateData = function(sOption)
{
   var _loc5_ = sOption;
   var _loc3_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc4_ = 0;
   var _loc2_;
   for(var _loc6_ in this._aLogros)
   {
      _loc2_ = this._aLogros[_loc6_];
      if(_loc2_.tipo == _loc5_)
      {
         if(!(this.api.kernel.OptionsManager.getOption("hideSuccessComplete") && _loc2_.completo))
         {
            if(_loc2_.completo)
            {
               _loc4_ = _loc4_ + 1;
            }
            _loc3_.push(_loc2_);
         }
      }
   }
   if(_loc3_.length == 0)
   {
      this._dgLogros._visible = false;
   }
   else
   {
      this._dgLogros._visible = true;
      this._dgLogros.dataProvider = _loc3_;
      this._dgLogros.columnsNames = ["",this.api.lang.getText("SUCCESS_LIST_LABEL",[_loc3_.length]),""];
   }
   this._lblProcces.text = this.api.lang.getText("PROCCES_IN_CATEGORIE_" + _loc5_);
   this._lblProccesCant.text = _loc4_ + "/" + _loc3_.length;
   this._pb1.maximum = Number(_loc3_.length);
   this._pb1.value = Number(_loc4_);
};
_loc1.itemSelected = function(oEvent)
{
   var _loc2_ = oEvent.target._name;
   switch(_loc2_)
   {
      case "_lstLogros":
         this.updateData(this._lstLogros.selectedItem.id);
         break;
      case "_dgLogros":
         this.api.network.send("we" + oEvent.row.item.id);
      default:
         return;
   }
};
_loc1.showSuccessDetail = function(sData)
{
   var _loc10_ = sData.split("|")[0];
   var _loc9_ = sData.split("|")[1];
   var _loc7_ = sData.split("|")[2];
   this._ctr0._visible = true;
   this._txtCant0._visible = true;
   this._bg0._visible = true;
   this._ctr1._visible = true;
   this._txtCant1._visible = true;
   this._bg1._visible = true;
   this._ctr2._visible = true;
   this._txtCant2._visible = true;
   this._bg2._visible = true;
   this._ctr3._visible = true;
   this._txtCant3._visible = true;
   this._bg3._visible = true;
   this._ctr4._visible = true;
   this._txtCant4._visible = true;
   this._bg4._visible = true;
   this._ctr5._visible = true;
   this._txtCant5._visible = true;
   this._bg5._visible = true;
   this.kkD._visible = true;
   this.xpD._visible = true;
   this._txtKamas._visible = true;
   this._txtXP._visible = true;
   var _loc3_ = -1;
   while(true)
   {
      _loc3_ += 1;
      if(_loc3_ >= 6)
      {
         break;
      }
      this["_ctr" + _loc3_].addEventListener("over",this);
      this["_ctr" + _loc3_].addEventListener("out",this);
      this["_ctr" + _loc3_].addEventListener("click",this);
      this["_ctr" + _loc3_]._visible = false;
      this["_txtCant" + _loc3_]._visible = false;
      this["_bg" + _loc3_]._visible = false;
   }
   var _loc8_ = this.api.lang.getLogroUnico(_loc10_);
   var _loc6_ = _loc8_.r;
   var _loc4_ = _loc6_[0];
   _loc3_ = -1;
   var _loc5_;
   while(true)
   {
      _loc3_ += 1;
      if(_loc3_ >= _loc4_.length)
      {
         break;
      }
      _loc5_ = new _global.palmad.dofus.datacenter.Items(0,_loc4_[_loc3_][0],1,-1,-1);
      this["_ctr" + _loc3_].contentData = _loc5_;
      this["_txtCant" + _loc3_].text = _loc4_[_loc3_][1];
      this["_ctr" + _loc3_]._visible = true;
      this["_txtCant" + _loc3_]._visible = true;
      this["_bg" + _loc3_]._visible = true;
   }
   this._pb2.maximum = Number(_loc7_);
   this._pb2.value = Number(_loc9_);
   this._txt1.text = _loc9_ + "/" + _loc7_;
   this._txtXP.text = _loc6_[1];
   this._txtKamas.text = _loc6_[2];
   if(_loc6_[3] != null)
   {
      this._txtTitulo.text = _loc6_[3];
   }
   this._txtDescripcion.text = _loc8_.d;
};
_loc1.generateSucces = function(sData)
{
   this.showSuccessDetail(sData);
};
_loc1.buscar = function(sFilter)
{
   var _loc6_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc3_;
   var _loc4_;
   for(var _loc7_ in this._aLogros)
   {
      _loc3_ = this._aLogros[_loc7_];
      _loc4_ = _global.API.lang.getLogroUnico(_loc3_.id);
      if(!(sFilter.length > 0 && _loc4_.n.toUpperCase().indexOf(sFilter.toUpperCase()) == -1))
      {
         if(_loc4_.n != undefined)
         {
            _loc6_.push(_loc3_);
         }
      }
   }
   if(_loc6_.length == 0)
   {
      this._dgLogros._visible = false;
   }
   else
   {
      this._dgLogros._visible = true;
      this._dgLogros.dataProvider = _loc6_;
      this._dgLogros.columnsNames = ["",this.api.lang.getText("RESULT_LIST",[_loc6_.length]),""];
   }
};
_loc1.click = function(oEvent)
{
   switch(oEvent.target._name)
   {
      case "_btnSearch":
         this.buscar(this._tiSearch.text);
         break;
      case "_btnClose":
         this.api.ui.unloadUIComponent("Logros");
         break;
      case "_btnRemoveSuccess":
         this.api.kernel.OptionsManager.setOption("hideSuccessComplete",oEvent.target.selected);
         this.updateData(this._lstLogros.selectedItem.id);
      default:
         return;
   }
};
_loc1.addProperty("data",function()
{
}
,_loc1.__set__data);
_loc1._aLogros = new Array();
ASSetPropFlags(_loc1,null,1);
_global.dofus["\r\x14"].gapi.ui.Logros.CLASS_NAME = "Logros";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

var _SafeStr_6 = 982;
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
_global.dofus["\r\x14"].gapi.ui.Ladder = function()
{
   super();
};
dofus["\r\x14"].gapi.ui.Ladder.prototype = new ank.gapi.core["\x1e\n\r"]();
var _loc1 = _global.dofus["\r\x14"].gapi.ui.Ladder.prototype;
_loc1.__set__data = function(sData)
{
   this._sData = sData;
};
_loc1.__set__dung = function(sData)
{
   this.sDungs = sData;
};
_loc1.init = function()
{
   super.init(false,dofus["\r\x14"].gapi.ui.Ladder.CLASS_NAME);
};
_loc1.createChildren = function()
{
   this.addToQueue({object:this,method:this.initTexts});
   this.addToQueue({object:this,method:this.addListeners});
   this.addToQueue({object:this,method:this.initData});
};
_loc1.addListeners = function()
{
   this._cbRecursos.addEventListener("itemSelected",this);
   this._dgMembers.addEventListener("itemSelected",this);
   this._btnNivel.addEventListener("click",this);
   this._btnPVP.addEventListener("click",this);
   this._btnGremio.addEventListener("click",this);
   this._btnDiaXP.addEventListener("click",this);
   this._btnKoliseo.addEventListener("click",this);
   this._btnVote.addEventListener("click",this);
   this._btnCerrar.addEventListener("click",this);
   this._btnLogro.addEventListener("click",this);
   this._btnSearch.addEventListener("click",this);
   this._btnNext.addEventListener("click",this);
   this._btnBack.addEventListener("click",this);
};
_loc1.initTexts = function()
{
   this._winBackground.title = this.api.lang.getText("LADDER");
   this._dgMembers.columnsNames = [this.api.lang.getText("NRO"),"",this.api.lang.getText("NAME_BIG"),this.api.lang.getText("TITLE"),this.api.lang.getText("LEVEL_SMALL"),this.api.lang.getText("EXPERIMENT"),""];
   this._btnNivel.label = this.api.lang.getText("LEVEL");
   this._btnPVP.label = this.api.lang.getText("PVP");
   this._btnGremio.label = this.api.lang.getText("GUILD");
   this._btnDiaXP.label = this.api.lang.getText("DIA_XP");
   this._btnKoliseo.label = this.api.lang.getText("KOLISEO");
   this._btnLogro.label = this.api.lang.getText("LOGROS");
   this._btnVote.label = this.api.lang.getText("VOTE");
   this._btnNext.label = this.api.lang.getText("NEXT");
   this._btnBack.label = this.api.lang.getText("BACK");
   this._lblSearch.text = this.api.lang.getText("SEARCH");
   this._btnSearch.label = "OK";
};
_loc1.initData = function()
{
   this._oTipos = new Object();
   var _loc5_ = this._sData.split("|");
   this._btnNivel._visible = false;
   this._btnPVP._visible = false;
   this._btnGremio._visible = false;
   this._btnDiaXP._visible = false;
   this._btnKoliseo._visible = false;
   this._btnVote._visible = false;
   this._btnDuplum._visible = false;
   this._btnLogro._visible = false;
   this._btnNext._visible = false;
   this._btnBack._visible = false;
   this._cbRecursos._visible = false;
   if(_loc5_.length == 0)
   {
      return undefined;
   }
   var _loc6_ = 530 / _loc5_.length;
   var _loc7_ = 0;
   var _loc4_;
   var _loc2_;
   while(_loc7_ < _loc5_.length)
   {
      _loc4_ = _loc5_[_loc7_];
      _loc2_ = this["_btn" + _loc4_];
      _loc2_.width = _loc6_;
      _loc2_._y = 116.4;
      _loc2_._x = 109 + _loc7_ * _loc6_;
      _loc2_._visible = true;
      _loc7_ = _loc7_ + 1;
   }
   var _loc9_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   _loc7_ = 0;
   var _loc8_ = this.sDungs.split(";");
   var _loc3_;
   for(_loc7_ in _loc8_)
   {
      _loc3_ = _loc8_[_loc7_].split(",");
      _loc9_.push({id:_loc3_[0],label:_loc3_[1]});
   }
   _loc9_.push({id:-1,label:"(" + this.api.lang.getText("PLEASE_SELECT") + ")"});
   _loc9_.reverse();
   this._cbRecursos.dataProvider = _loc9_;
   this._cbRecursos.selectedIndex = 0;
};
_loc1.registrar = function(sData)
{
   var _loc12_ = sData.split("|");
   var _loc6_ = _loc12_[0];
   var _loc13_ = _loc12_[1];
   var _loc9_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
   var _loc10_ = true;
   var _loc11_ = 0;
   var _loc8_ = 0;
   var _loc4_;
   var _loc5_;
   var _loc2_;
   var _loc3_;
   if(_loc13_.length > 1)
   {
      _loc10_ = false;
      _loc4_ = 0;
      _loc5_ = _loc13_.split("#");
      while(_loc4_ < _loc5_.length)
      {
         _loc2_ = new Object();
         _loc3_ = _loc5_[_loc4_].split(";");
         _loc2_.nro = Number(_loc3_[0]);
         if(_loc6_ == "GREMIO")
         {
            _loc2_.emblema = _loc3_[1];
         }
         else
         {
            _loc2_.gfx = _loc3_[1];
         }
         _loc2_.nombre = _loc3_[2];
         _loc2_.titulo = _loc3_[3];
         _loc2_.nivel = _loc3_[4];
         _loc2_.experiencia = _loc3_[5];
         _loc2_.estado = _loc3_[6];
         _loc2_.alineacion = _loc3_[7];
         if(_loc6_ == "RUSH")
         {
            _loc2_.rush = "epa";
         }
         _loc2_.buscado = _loc3_[8] == "1";
         _loc9_.push(_loc2_);
         _loc4_ = _loc4_ + 1;
         if(_loc4_ == 1)
         {
            _loc11_ = _loc2_.nro;
         }
         if(_loc4_ == _loc5_.length)
         {
            _loc8_ = _loc2_.nro;
         }
      }
   }
   if(this._oTipos[_loc6_] == undefined)
   {
      this._oTipos[_loc6_] = new Object();
   }
   var _loc7_ = this._oTipos[_loc6_];
   _loc7_.back = _loc12_[2] == "1";
   _loc7_.next = _loc12_[3] == "1";
   if(!_loc10_ || _loc10_ && !_loc7_.back)
   {
      _loc7_.inicio = _loc11_;
   }
   if(!_loc10_ || _loc10_ && !_loc7_.next)
   {
      _loc7_.fin = _loc8_;
   }
   if(!_loc10_ || _loc10_ && (!_loc7_.back && !_loc7_.next))
   {
      _loc7_.data = _loc9_;
   }
   _loc7_.tipo = _loc6_;
   this.updateData(_loc6_);
};
_loc1.updateData = function(sTipo, id)
{
   this._oData = this._oTipos[sTipo];
   var _loc2_ = this._oData.data;
   if(_loc2_ == undefined)
   {
      if(id == undefined)
      {
         this.api.network.send("Zz" + sTipo);
      }
      else
      {
         this.api.network.send("Zz" + sTipo + "|" + id);
      }
   }
   else
   {
      this._tiSearch.text = this._oData.search != undefined ? this._oData.search : "";
      this._dgMembers.dataProvider = _loc2_;
      this._btnNext._visible = this._oData.next;
      this._btnBack._visible = this._oData.back;
   }
};
_loc1.updateData = function(sTipo, id)
{
   this._oData = this._oTipos[sTipo];
   var _loc2_ = this._oData.data;
   var _loc3_;
   if(_loc2_ == undefined)
   {
      if(id != undefined)
      {
         _loc3_ = new Array();
         _loc3_ = new ank["\x1e\n\x07"]["\x0f\x01"]();
         this._dgMembers.dataProvider = _loc3_;
         this.api.network.send("Zz" + sTipo + "|" + id);
      }
      else
      {
         this.api.network.send("Zz" + sTipo);
      }
   }
   else
   {
      this._tiSearch.text = this._oData.search != undefined ? this._oData.search : "";
      this._dgMembers.dataProvider = _loc2_;
      this._btnNext._visible = this._oData.next;
      this._btnBack._visible = this._oData.back;
   }
};
_loc1.itemSelected = function(oEvent)
{
   this._oTipos = new Object();
   var _loc3_;
   var _loc2_;
   if(oEvent.target.selectedIndex > 0)
   {
      _loc3_ = new Array();
      _loc2_ = this._cbRecursos.selectedItem.id;
      this.updateData("RUSH",_loc2_);
   }
};
_loc1.click = function(oEvent)
{
   var _loc2_ = oEvent.target;
   switch(_loc2_)
   {
      case this._btnCerrar:
         this.api.ui.unloadUIComponent("Ladder");
         return undefined;
      case this._btnSearch:
         if(this._oData == undefined)
         {
            return undefined;
         }
         this._oData.search = this._tiSearch.text;
         this.api.network.send("Zz" + this._oData.tipo + "|" + this._oData.search);
         return undefined;
         break;
      case this._btnNext:
         if(this._oData == undefined)
         {
            return undefined;
         }
         this._oData.search = this._tiSearch.text;
         this.api.network.send("Zz" + this._oData.tipo + "|" + this._oData.search + "|" + (this._oData.fin + 1));
         return undefined;
         break;
      case this._btnBack:
         if(this._oData == undefined)
         {
            return undefined;
         }
         this._oData.search = this._tiSearch.text;
         this.api.network.send("Zz" + this._oData.tipo + "|" + this._oData.search + "|" + (- this._oData.inicio));
         return undefined;
         break;
      default:
         this._btnNivel.selected = true;
         this._btnPVP.selected = true;
         this._btnGremio.selected = true;
         this._btnDiaXP.selected = true;
         this._btnKoliseo.selected = true;
         this._btnVote.selected = true;
         this._btnDuplum.selected = true;
         this._btnLogro.selected = true;
         switch(_loc2_)
         {
            case this._btnNivel:
               this.updateData("NIVEL");
               this._cbRecursos._visible = false;
               this._dgMembers.columnsNames = [this.api.lang.getText("NRO"),"",this.api.lang.getText("NAME_BIG"),this.api.lang.getText("TITLE"),this.api.lang.getText("LEVEL_SMALL"),this.api.lang.getText("EXPERIMENT"),"",""];
               break;
            case this._btnPVP:
               this.updateData("PVP");
               this._dgMembers.columnsNames = [this.api.lang.getText("NRO"),"",this.api.lang.getText("NAME_BIG"),this.api.lang.getText("TITLE"),this.api.lang.getText("LEVEL_SMALL"),"Vic.    Der.","",""];
               break;
            case this._btnGremio:
               this.updateData("GREMIO");
               this._cbRecursos._visible = false;
               this._dgMembers.columnsNames = [this.api.lang.getText("NRO"),"",this.api.lang.getText("NAME_BIG"),this.api.lang.getText("CANT_MIEMBROS"),this.api.lang.getText("LEVEL_SMALL"),this.api.lang.getText("EXPERIMENT"),"",""];
               break;
            case this._btnKoliseo:
               this.updateData("KOLISEO");
               this._cbRecursos._visible = false;
               this._dgMembers.columnsNames = [this.api.lang.getText("NRO"),"",this.api.lang.getText("NAME_BIG"),this.api.lang.getText("TITLE"),this.api.lang.getText("LEVEL_SMALL"),"Vic.    Der.","",""];
               break;
            case this._btnDiaXP:
               this.updateData("DIA");
               this._dgMembers.columnsNames = [this.api.lang.getText("NRO"),"",this.api.lang.getText("NAME_BIG"),this.api.lang.getText("TITLE"),this.api.lang.getText("LEVEL_SMALL"),this.api.lang.getText("EXPERIMENT_DIA"),"",""];
               break;
            case this._btnLogro:
               this.updateData("LOGRO");
               this._dgMembers.columnsNames = [this.api.lang.getText("NRO"),"",this.api.lang.getText("NAME_BIG"),this.api.lang.getText("TITLE"),this.api.lang.getText("LEVEL_SMALL"),this.api.lang.getText("P_LOGROS"),"",""];
               break;
            case this._btnVote:
               this.updateData("VOTE");
               this._cbRecursos._visible = false;
               this._dgMembers.columnsNames = [this.api.lang.getText("NRO"),"",this.api.lang.getText("NAME_BIG"),this.api.lang.getText("TITLE"),this.api.lang.getText("LEVEL_SMALL"),this.api.lang.getText("VOTES"),"",""];
         }
         _loc2_.selected = false;
         return;
   }
};
_loc1.addProperty("data",function()
{
}
,_loc1.__set__data);
_loc1.addProperty("dungs",function()
{
}
,_loc1.__set__dung);
_loc1._oTipos = new Object();
ASSetPropFlags(_loc1,null,1);
_global.dofus["\r\x14"].gapi.ui.Ladder.CLASS_NAME = "Ladder";

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

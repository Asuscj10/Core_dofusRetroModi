var _SafeStr_6 = 202;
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
if(!dofus["\r\x14"].gapi.ui.temporis)
{
   _global.dofus["\r\x14"].gapi.ui.temporis = new Object();
}
dofus["\r\x14"].gapi.ui.temporis.TemporisChallengeMonster = function(nMonsterId, nQuestId, nPreviousQuestId)
{
   super();
   this.initialize(nMonsterId,nQuestId,nPreviousQuestId);
};
var _loc1 = dofus["\r\x14"].gapi.ui.temporis.TemporisChallengeMonster.prototype;
_loc1.initialize = function(nMonsterId, nQuestId, nPreviousQuestId)
{
   this._nMonsterId = nMonsterId;
   this._nQuestId = nQuestId;
   this._nPreviousQuestId = nPreviousQuestId;
};
_loc1.__get__monsterId = function()
{
   return this._nMonsterId;
};
_loc1.__set__monsterId = function(sId)
{
   this._nMonsterId = sId;
};
_loc1.__get__questId = function()
{
   return this._nQuestId;
};
_loc1.__set__questId = function(sId)
{
   this._nQuestId = sId;
};
_loc1.__get__previousQuestId = function()
{
   return this._nPreviousQuestId;
};
_loc1.__set__previousQuestId = function(sId)
{
   this._nPreviousQuestId = sId;
};
_loc1.addProperty("monsterId",_loc1.__get__monsterId,_loc1.__set__monsterId);
_loc1.addProperty("previousQuestId",_loc1.__get__previousQuestId,_loc1.__set__previousQuestId);
_loc1.addProperty("questId",_loc1.__get__questId,_loc1.__set__questId);
_loc1._nMonsterId = 0;
_loc1._nQuestId = 0;
_loc1._nPreviousQuestId = 0;
ASSetPropFlags(_loc1,null,1);

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

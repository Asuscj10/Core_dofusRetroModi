var _SafeStr_6 = 12;
var _SafeStr_7 = 1;
var _loc1 = dofus.datacenter.Basics.prototype;
_loc1.__get__pathMove_intoWorld = function()
{
   return this._sPathMove_intoWorld;
};
_loc1.__set__pathMove_intoWorld = function(sPathMove_intoWorld)
{
   this._sPathMove_intoWorld = sPathMove_intoWorld;
};
_loc1.__get__aks_infos_highlightCoords = function()
{
   return this._aks_infos_highlightCoords;
};
_loc1.__set__aks_infos_highlightCoords = function(aCoord)
{
   this._aks_infos_highlightCoords = aCoord;
   var _loc2_ = this.api.ui.getUIComponent("Banner");
   _loc2_.illustration.updateFlags();
   _loc2_.chat.miniMapReplacementPanel.updateFlags();
   _loc2_.chat.shortcutsReplacementPanel.miniMap.updateFlags();
   return this.aks_infos_highlightCoords;
};
_loc1.__set__banner_targetCoords = function(aCoord)
{
   this._banner_targetCoords = aCoord;
   var _loc2_ = this.api.ui.getUIComponent("Banner");
   _loc2_.illustration.updateFlags();
   _loc2_.chat.miniMapReplacementPanel.updateFlags();
   _loc2_.chat.shortcutsReplacementPanel.miniMap.updateFlags();
   return this.banner_targetCoords;
};
_loc1.__get__banner_targetCoords = function()
{
   return this._banner_targetCoords;
};
_loc1.initialize = function()
{
   this.api.kernel.debug("initializeBasics");
   delete this.connexionKey;
   delete this.lastPingTimer;
   delete this.gfx_lastActionTime;
   delete this.gfx_canLaunch;
   delete this.gfx_lastArea;
   this.lastDateUpdate = -1000000;
   this.aks_server_will_disconnect = false;
   this.aks_gifts_stack = new Array();
   delete this.aks_chat_lastActionTime;
   this.chat_type_visible = new Object();
   delete this.aks_emote_lastActionTime;
   delete this.aks_exchange_echangeType;
   _global.clearInterval(this.aks_infos_lifeRestoreInterval);
   delete this.aks_infos_lifeRestoreInterval;
   delete this.aks_infos_highlightCoords;
   delete this.aks_ticket;
   delete this.aks_gameserver_ip;
   delete this.aks_gameserver_port;
   this.aks_rescue_count = -1;
   this.aks_servers = new ank["\x1e\n\x07"]["\x0f\x01"]();
   delete this.aks_current_server;
   delete this.aks_identity;
   if(this.aks_a_logs == undefined)
   {
      this.aks_a_logs = "";
   }
   this.aks_a_prompt = "";
   this.aks_debug_command_line = "";
   delete this.spellManager_errorMsg;
   delete this.interactionsManager_path;
   delete this.inventory_filter;
   delete this.banner_targetCoords;
   this.payzone_isFirst = true;
   delete this.quests_lastID;
   this.forceFlashChat = false;
   this.craftViewer_filter = [true,true,true,true,true,true,true,true];
   this.mapExplorer_filter = [false,false,true,false,true];
   this.mapExplorer_zoom = 50;
   this.mapExplorer_coord = undefined;
   this.mapExplorer_grid = false;
   this.isLogged = false;
   this.inGame = false;
   this.serverMessageID = -1;
   this.createCharacter = false;
   this.chatParams = new Object();
   this.aks_current_team = -1;
   this.aks_team1_starts = null;
   this.aks_team2_starts = null;
   this.inactivity_signaled = 0;
   this.first_connection_from_miniclip = false;
   this.first_movement = false;
   this.canUseSeeAllSpell = true;
   _global.API.kernel.SpellsBoostsManager.clear();
};
_loc1.aks_infos_highlightCoords_clear = function(nFlagType)
{
   var _loc4_;
   var _loc3_;
   if(_global.isNaN(nFlagType))
   {
      this._aks_infos_highlightCoords = [];
   }
   else
   {
      _loc4_ = [];
      _loc3_ = 0;
      while(_loc3_ < this._aks_infos_highlightCoords.length)
      {
         if(this._aks_infos_highlightCoords[_loc3_].type != nFlagType)
         {
            _loc4_.push(this._aks_infos_highlightCoords[_loc3_]);
         }
         _loc3_ += 1;
      }
      this._aks_infos_highlightCoords = _loc4_;
   }
   var _loc6_ = this.api.ui.getUIComponent("Banner");
   _loc6_.illustration.updateFlags();
   _loc6_.chat.miniMapReplacementPanel.updateFlags();
   _loc6_.chat.shortcutsReplacementPanel.miniMap.updateFlags();
};
_loc1.addProperty("banner_targetCoords",_loc1.__get__banner_targetCoords,_loc1.__set__banner_targetCoords);
_loc1.addProperty("aks_infos_highlightCoords",_loc1.__get__aks_infos_highlightCoords,_loc1.__set__aks_infos_highlightCoords);
_loc1.addProperty("pathMove_intoWorld",_loc1.__get__pathMove_intoWorld,_loc1.__set__pathMove_intoWorld);

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6 = "\x01"
 * @identifier _SafeStr_7 = "\x0f"
 */

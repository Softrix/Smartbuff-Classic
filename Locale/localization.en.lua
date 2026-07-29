-------------------------------------------------------------------------------
-- English localization (Default)
-------------------------------------------------------------------------------

-- Whats new info
SMARTBUFF_WHATSNEW = "\n\n"
  .."     |cff00e0ffClassic & Retail versions by Codermik with additional\n"
  .."     retail coding by MrWizard and Speedwaystar.\n\n"
  .."     |cffff8080So much has changed in this release including some file structure\n"
  .."     changes, code optimisation and more. If you have issues please\n"
  .."     completely remove and reinstall the addon including a full reset.\n\n"
  .."     Please join my Discord for support.\n\n\n"
  .."     |cffffffffChanges in r71.290726 (Classic):\n\n"
  .."        * Fixed wrong remaining times and false rebuffs on MOTW & GOTW.\n"
  .."        * Fixed issue that caused MOTW & GOTW to be incorrect.\n\n\n\n"
  .."     |cff00FF7FPlease report any issues on Discord.\n"
  .."\n"
  .."     Many thanks to Chris S., Samantha R. and\n"
  .."     Twilight's Sundries for their kind donations.\n"
 .."\n\n"
;

SMARTBUFF_CREDITS = "|cffffffffRetail & Classic coding by Codermik, additional\nprogramming by MrWizard and Speedwaystar.\n\nJoin and get support via discord:\n|cff00e0ffhttps://discord.gg/R6EkZ94TKK\n\n";


-- Weapon types
SMARTBUFF_WEAPON_STANDARD = {"Daggers", "Axes", "Swords", "Maces", "Staves", "Fist Weapons", "Polearms", "Thrown", "Crossbows", "Bows"};
SMARTBUFF_WEAPON_BLUNT = {"Maces", "Staves", "Fist Weapons"};
SMARTBUFF_WEAPON_BLUNT_PATTERN = "Weightstone$";
SMARTBUFF_WEAPON_SHARP = {"Daggers", "Axes", "Swords", "Polearms"};
SMARTBUFF_WEAPON_SHARP_PATTERN = "Sharpening Stone$";

-- Creature types
SMARTBUFF_HUMANOID  = "Humanoid";
SMARTBUFF_DEMON     = "Demon";
SMARTBUFF_BEAST     = "Beast";
SMARTBUFF_ELEMENTAL = "Elemental";
SMARTBUFF_DEMONTYPE = "Imp";
SMARTBUFF_UNDEAD    = "Undead";


-- Classes (Classic / TBC only
SMARTBUFF_CLASSES = {"Druid", "Hunter", "Mage", "Paladin", "Priest", "Rogue", "Shaman", "Warlock", "Warrior", "Hunter Pet", "Warlock Pet", "Tank", "Healer", "Damage Dealer"};

-- Templates: split into generics, instances, custom. Assembled into SMARTBUFF_TEMPLATES at load (Core.lua).
-- GENERICS: Enum.SmartBuffGroup (Core.lua) matches this order. Do not reorder without updating both.
SMARTBUFF_TEMPLATES_GENERICS = {"Solo", "Party", "LFG", "Raid", "Battleground", "Arena"};
-- INSTANCES: Must match GetInstanceInfo() / GetRealZoneText() name exactly.
SMARTBUFF_TEMPLATES_INSTANCES = {"Molten Core", "Onyxia’s Lair", "Blackwing Lair", "Ruins of Ahn’Qiraj", "Temple of Ahn’Qiraj", "Naxxramas", "Gruul’s Lair", "Magtheridon’s Lair",
	"Karazhan", "Serpentshrine Cavern", "Tempest Keep", "Battle for Mount Hyjal", "Black Temple", "Sunwell Plateau"
};
SMARTBUFF_TEMPLATES_CUSTOM = {"Custom 1", "Custom 2", "Custom 3"};

-- Mount
SMARTBUFF_MOUNT = "Increases speed by (%d+)%%.";

-- Abbreviations
SMARTBUFF_ABBR_CHARGES_OL = "%d c";

-- Bindings (SmartBuff Action = key assigned to the secure action button for buff check)
BINDING_NAME_SMARTBUFF_BIND_TRIGGER = "SmartBuff Action";
BINDING_NAME_SMARTBUFF_BIND_TARGET  = "Target";
BINDING_NAME_SMARTBUFF_BIND_OPTIONS = "Option menu";
BINDING_NAME_SMARTBUFF_BIND_RESETBUFFTIMERS = "Reset buff timers";

-- wrong version
SMARTBUFF_NOTINTENDEDCLIENT	 = "This version of Smartbuff is not intended for this client, please download the correct version.";

-- Options Frame Text

-- mounted warning
SMARTBUFF_OFT_MOUNTEDWARN	 = "Prompt while mounted";
SMARTBUFF_OFTT_MOUNTEDWARN	 = "Continue to remind me of missing buffs or abilities while I am mounted and automatically dismount to buff.";

-- show action button only when pending actions exist.
SMARTBUFF_OFT_HIDEABNOACTION = "Show only when needed";
SMARTBUFF_OFTT_HIDEABNOACTION = "Hide the action button when there are no missing buffs\non yourself, party members, raid or pets. Note that the\nAction Button must be enabled for this option to work.";

SMARTBUFF_OFT                = "SmartBuff On/Off";
SMARTBUFF_OFT_MENU           = "Show/hide options menu";
SMARTBUFF_OFT_AUTO           = "Reminder";
SMARTBUFF_OFT_AUTOTIMER      = "Check timer";
SMARTBUFF_OFT_AUTOCOMBAT     = "in combat";
SMARTBUFF_OFT_AUTOCHAT       = "Chat";
SMARTBUFF_OFT_AUTOSPLASH     = "Splash";
SMARTBUFF_OFT_AUTOSOUND      = "Sound";
SMARTBUFF_OFT_SELECTSOUND    = "Select sound";
SMARTBUFF_OFT_SKIPOVERBUFFING = "Skip over buffing";
SMARTBUFF_OFT_SKIPOVERBUFFING_LIMIT = "Reminders";
SMARTBUFF_OFT_AUTOREST       = "Disable in cities";
SMARTBUFF_OFT_HUNTERPETS     = "Buff Hunter pets";
SMARTBUFF_OFT_WARLOCKPETS    = "Buff Warlock pets";
SMARTBUFF_OFT_ARULES         = "Advance rules";
SMARTBUFF_OFT_BUFFS          = "Buffs/Abilities";
SMARTBUFF_OFT_TARGET         = "Buffs the selected target";
SMARTBUFF_OFT_DONE           = "Done";
SMARTBUFF_OFT_APPLY          = "Apply";
SMARTBUFF_OFT_CLASSBUFFSIZE  = "Class size";
SMARTBUFF_OFT_MESSAGES       = "Disable messages";
SMARTBUFF_OFT_MSGNORMAL      = "normal";
SMARTBUFF_OFT_MSGWARNING     = "warning";
SMARTBUFF_OFT_MSGERROR       = "error";
SMARTBUFF_OFT_HIDEMMBUTTON   = "Hide minimap button";
SMARTBUFF_OFT_INCLUDETOYS	 = "Include toys";
SMARTBUFF_OFT_REBUFFTIMER    = "Rebuff Timer";
SMARTBUFF_OFT_AUTOSWITCHTMP  = "Switch template";
SMARTBUFF_OFT_SELFFIRST      = "Self first";
SMARTBUFF_OFT_SCROLLWHEELUP  = "Buff on scrollwheel up";
SMARTBUFF_OFT_SCROLLWHEELDOWN= "Down";
SMARTBUFF_OFT_SCROLLZOOMING	 = "Zoom";
SMARTBUFF_OFT_TARGETSWITCH   = "target change";
SMARTBUFF_OFT_BUFFTARGET     = "Buff target";
SMARTBUFF_OFT_BUFFPVP        = "Buff PvP";
SMARTBUFF_OFT_AUTOSWITCHTMPINST = "Instances";
SMARTBUFF_OFT_RETAINTEMPLATE = "Retain";
SMARTBUFF_OFT_CHECKCHARGES   = "Check charges";
SMARTBUFF_OFT_RBT            = "Reset BT";
SMARTBUFF_OFT_BUFFINCITIES   = "Buff in cities";
SMARTBUFF_OFT_BLDURATION     = "Blacklisted";
SMARTBUFF_OFT_ANTIDAZE       = "Anti daze";
SMARTBUFF_OFT_HIDESABUTTON   = "Disable Action Button";
SMARTBUFF_OFT_INCOMBAT       = "in combat";
SMARTBUFF_OFT_SMARTDEBUFF    = "SmartDebuff";
SMARTBUFF_OFT_INSHAPESHIFT   = "Shapeshift";
SMARTBUFF_OFT_LINKGRPBUFFCHECK  = "Grp link";
SMARTBUFF_OFT_LINKSELFBUFFCHECK = "Self link";
SMARTBUFF_OFT_USE_SINGLEFORONE  = "Prefer Single Buff";
SMARTBUFF_OFT_USE_SINGLEFORONE_THRESHOLD = "Threshold";
SMARTBUFF_OFT_RESETALL       = "Reset All";
SMARTBUFF_OFT_RESETLIST      = "Reset List";
SMARTBUFF_OFT_CHANGELOG      = "Changelog";
SMARTBUFF_OFT_YES            = "Yes";
SMARTBUFF_OFT_NO             = "No";
SMARTBUFF_OFT_OKAY			     = "Continue"
SMARTBUFF_OFT_PURGE_DATA     = "Are you sure you want to reset ALL SmartBuff data?\nThis action will force a reload of the UI!";
SMARTBUFF_OFT_REQ_RELOAD     = "New versions require a reload of the GUI\nClick Continue when ready.";
SMARTBUFF_OFT_SPLASHICON     = "Show Icon";
SMARTBUFF_OFT_SPLASHMSGSHORT = "Short Message";
SMARTBUFF_OFT_FONTSTYLE      = "Font";
SMARTBUFF_OFT_FONTSIZE       = "Font Size";
SMARTBUFF_OFT_ICONSIZE       = "Icon Size";
SMARTBUFF_OFT_FRODWARN		   = "You are in combat with your fishing rod equipped.";
SMARTBUFF_OFT_FRINSWARN		   = "You have entered a party or raid with your fishing rod equipped.";

-- Casting / input fixes
SMARTBUFF_OFT_FIXCASTING     = "Fix Casting";


-- Options Frame Tooltip Text
SMARTBUFF_OFTT               = "Toggles SmartBuff On/Off";
SMARTBUFF_OFTT_AUTO          = "Toggles the buff reminder On/Off";
SMARTBUFF_OFTT_AUTOTIMER     = "Delay in seconds between two checks.";
SMARTBUFF_OFTT_AUTOCOMBAT    = "Run the check also in combat.";
SMARTBUFF_OFTT_AUTOCHAT      = "Displays missing buffs as chat message.";
SMARTBUFF_OFTT_AUTOSPLASH    = "Displays missing buffs as splash message\nin the middle of the screen.";
SMARTBUFF_OFTT_AUTOSOUND     = "Plays a sound if buffs are missing.";
SMARTBUFF_OFTT_AUTOREST      = "Disable reminder in capital cities";
SMARTBUFF_OFTT_HUNTERPETS    = "Buff the Hunter pets as well.";
SMARTBUFF_OFTT_WARLOCKPETS   = "Buff the Warlock pets as well, except the " .. SMARTBUFF_DEMONTYPE .. ".";
SMARTBUFF_OFTT_USE_SINGLEFORONE_THRESHOLD = "Maximum number of eligible party or raid members\nmissing this buff for which SmartBuff will still prefer\nsingle-target casts over a group buff.\nExample: threshold 1 + one dead member = use singles to save reagents.";
SMARTBUFF_OFTT_ARULES        = "Does not cast:\n- Thorns on Mages, Priests and Warlocks\n- Arcane Intellect on units without Mana\n- Divine Spirit on units without Mana";
SMARTBUFF_OFTT_HIDEMMBUTTON  = "Hides the SmartBuff minimap button.";
SMARTBUFF_OFTT_INCLUDETOYS	 = "Include toys in the list alongside your spells and food.";
SMARTBUFF_OFTT_REBUFFTIMER   = "How many seconds before a buff expires,\nthe reminder should alert you.\n0 = Deactivated";
SMARTBUFF_OFTT_SELFFIRST     = "Buffs your character first of all others.";
SMARTBUFF_OFTT_SCROLLWHEELUP = "Cast buffs when you roll your\nscrollwheel forward.";
SMARTBUFF_OFTT_SCROLLWHEELDOWN = "Cast buffs when you roll your\nscrollwheel backward.";
SMARTBUFF_OFTT_SCROLLZOOMING = "Allow normal camera zooming while buffing missing buffs or abilities (original Smartbuff behaviour).\nNote that when this option is turned off its possible your camera zoom will be temporarily disabled\nwhen a buff or ability fails for whatever reason.";
SMARTBUFF_OFTT_TARGETSWITCH  = "Cast buffs when you switch your target.";
SMARTBUFF_OFTT_BUFFTARGET    = "Buffs first the current target,\nif it is friendly.";
SMARTBUFF_OFTT_BUFFPVP       = "Buff PvP flagged players,\nalso if you are not PvP flagged.";
SMARTBUFF_OFTT_AUTOSWITCHTMP = "Automatically switches the template,\nif the group type changes.";
SMARTBUFF_OFTT_AUTOSWITCHTMPINST = "Automatically switches the template,\nif the instance changes.";
SMARTBUFF_OFTT_RETAINTEMPLATE = "When switching to a fresh template (never used, or no buffs enabled),\nthe current buff settings will be copied to it when this is checked.\nBlank templates are never copied over.";
SMARTBUFF_OFTT_CHECKCHARGES  = "Displays low amount of\ncharges on a buff.\n0 = Deactivated";
SMARTBUFF_OFTT_BUFFINCITIES  = "Buffs also if you are in capital cities.\nIf you are PvP flagged, it buffs in any case.";
SMARTBUFF_OFTT_BLDURATION    = "How many seconds, players will be blacklisted.\n0 = Deactivated";
SMARTBUFF_OFTT_ANTIDAZE      = "Automatically cancels the\naspect of the cheetah/pack\nif someone gets dazed\n(self or group).";
SMARTBUFF_OFTT_SPLASHSTYLE   = "Changes the font style of\nthe buff messages.";
SMARTBUFF_OFTT_HIDESABUTTON  = "Hides the SmartBuff action button.";
SMARTBUFF_OFTT_INCOMBAT      = "At the moment it only works on yourself.\nThe first buff you mark as in combat,\nwill set on the button before combat\nand you can use it in combat.\n!!! Warning !!!\nAll logic is disabled in combat!";
SMARTBUFF_OFTT_SMARTDEBUFF   = "Shows the SmartDebuff frame.";
SMARTBUFF_OFTT_SPLASHDURATION= "How many seconds the splash\nmessage will displayed,\nbefore it fades.";
SMARTBUFF_OFTT_INSHAPESHIFT  = "Cast buffs also if you\nare shapeshifted.";
SMARTBUFF_OFTT_LINKGRPBUFFCHECK  = "Checks if a buff of an other\nclass with similar effect\nis already active.";
SMARTBUFF_OFTT_LINKSELFBUFFCHECK = "Checks if a self buff is active,\nwhose only one can be\nactive at a time.";
SMARTBUFF_OFTT_USE_SINGLEFORONE  = "When a group buff has a linked single buff (e.g. AI/AB, MotW/GotW, Fort/Prayer),\nuse the single-target version when missing count is within the threshold.\nCounts the whole party or raid (not one raid subgroup). Saves reagents.";
SMARTBUFF_OFTT_SOUNDSELECT   = "Select the splash reminder sound.\nIncludes SmartBuff bundled sounds and any sounds\nregistered via LibSharedMedia (e.g. from other addons).";
SMARTBUFF_OFTT_SKIPOVERBUFFING = "After the set number of reminders for a buff,\nskip it and move to the next buff in your list order.\nApplies to splash reminders and scrollwheel/manual casting.\nWhen every enabled buff is skipped, counters reset\nand checking starts again from the top.";
SMARTBUFF_OFTT_SKIPOVERBUFFING_LIMIT = "Number of reminder cycles for each buff\nbefore SmartBuff skips to the next buff in the list.";

SMARTBUFF_OFTT_FIXCASTING    = "Enable this option if you have issues buffing using your mouse scroller. Please note\nthat this will stop the /click feature of the addon from working due to new Blizzard\nrestrictions.";

-- Buffsetup Frame Text
SMARTBUFF_BST_SELFONLY       = "Myself only";
SMARTBUFF_BST_SELFNOT        = "Myself not";
SMARTBUFF_BST_COMBATIN       = "In combat";
SMARTBUFF_BST_COMBATOUT      = "Out of combat";
SMARTBUFF_BST_MAINHAND       = "Main Hand";
SMARTBUFF_BST_OFFHAND        = "Off Hand";
SMARTBUFF_BST_RANGED         = "Thrown";
SMARTBUFF_BST_REMINDER       = "Notification";
SMARTBUFF_BST_MANALIMIT      = "Lower bound";

-- Buffsetup Frame Tooltip Text
SMARTBUFF_BSTT_SELFONLY      = "Buffs only your character.";
SMARTBUFF_BSTT_SELFNOT       = "Buffs all other selected classes,\nexcept your character.";
SMARTBUFF_BSTT_COMBATIN      = "Buffs if you are in combat.";
SMARTBUFF_BSTT_COMBATOUT     = "Buffs if you are out of combat.";
SMARTBUFF_BSTT_MAINHAND      = "Buffs the Main Hand.";
SMARTBUFF_BSTT_OFFHAND       = "Buffs the Off Hand.";
SMARTBUFF_BSTT_RANGED        = "Buffs the ranged slot.";
SMARTBUFF_BSTT_REMINDER      = "Display reminder message.";
SMARTBUFF_BSTT_REBUFFTIMER   = "How many seconds before a buff expires,\nthe reminder should alert you.\n0 = global rebuff timer";
SMARTBUFF_BSTT_MANALIMIT     = "Mana/Rage/Energy threshold\nIf you are below this value\nit will not cast the buff.";

-- Playersetup Frame Tooltip Text
SMARTBUFF_PSTT_RESIZE        = "Minimize/maximize\nthe main options frame";

-- Messages
SMARTBUFF_MSG_LOADED         = "loaded! - Please report any problems on Curse or join discord at |cffffff00discord.gg/R6EkZ94TKK|cffffffff for improved support.";
SMARTBUFF_MSG_NEWVER1		     = "|cff00e0ffSmartbuff : |cffffffff There is a new version available, you are using |cffFFFF00";
SMARTBUFF_MSG_NEWVER2		     = "|cffffffff and revision |cffFFFF00r";
SMARTBUFF_MSG_NEWVER3		     = "|cffffffff is currently available for download.  Join Discord for all the latest information at https://discord.gg/R6EkZ94TKK.";
SMARTBUFF_MSG_DISABLED       = "SmartBuff is disabled!";
SMARTBUFF_MSG_SUBGROUP       = "You've joined a new subgroup, please check the options!";
SMARTBUFF_MSG_NOTHINGTODO    = "Nothing to do";
SMARTBUFF_MSG_BUFFED         = "buffed";
SMARTBUFF_MSG_OOR            = "is out of range to buff!";
--SMARTBUFF_MSG_CD             = "has cooldown!";
SMARTBUFF_MSG_CD             = "Global cooldown!";
SMARTBUFF_MSG_CHAT           = "not possible in chat mode!";
SMARTBUFF_MSG_SHAPESHIFT     = "Casting is not allowed in shapeshift form!";
SMARTBUFF_MSG_NOACTIONSLOT   = "needs a slot in an actionbar to working properly!";
SMARTBUFF_MSG_GROUP          = "Group";
SMARTBUFF_MSG_NEEDS          = "needs";
SMARTBUFF_MSG_OOM            = "Not enough mana/rage/energy!";
SMARTBUFF_MSG_STOCK          = "Actual stock of";
SMARTBUFF_MSG_NOREAGENT      = "Out of reagent:";
SMARTBUFF_MSG_DEACTIVATED    = "deactivated!";
SMARTBUFF_MSG_REBUFF         = "Rebuff";
SMARTBUFF_MSG_LEFT           = "left";
SMARTBUFF_MSG_CLASS          = "Class";
SMARTBUFF_MSG_CHARGES        = "charges";
SMARTBUFF_MSG_SOUNDS		     = "Splash Sound Selection: ";
SMARTBUFF_MSG_SPECCHANGED    = "Spec changed (%s), loading buff templates...";

-- Support
SMARTBUFF_MINIMAP_TT         = "Left mouse for options\nRight mouse to toggle On/Off\nShift drag: Move button";
SMARTBUFF_TITAN_TT           = "Left mouse for options\nRight mouse to toggle On/Off";
SMARTBUFF_FUBAR_TT           = "\nLeft mouse for options\nRight mouse to toggle On/Off\nAlt-Right mouse to toggle mounted prompts";

SMARTBUFF_DEBUFF_TT          = "Shift-Left drag: Move frame\n|cff20d2ff- S button -|r\nLeft click: Show by classes\nShift-Left click: Class colors\nAlt-Left click: Highlight L/R\n|cff20d2ff- P button -|r\nLeft click: Hide pets on/off";


-------------------------------------------------------------------------------
-- Client detection
-------------------------------------------------------------------------------

-- Interface version kept for display / diagnostics only (e.g. load message).
SMARTBUFF_CLIENTVER = select(4, GetBuildInfo()) or 0;

local EXP_CLASSIC = LE_EXPANSION_CLASSIC or 0;
local EXP_BC      = LE_EXPANSION_BURNING_CRUSADE or 1;

-- Current expansion level (0 = Classic Era, 1 = TBC, ...).
local function SmartBuff_GetExpansionLevel()
  if (LE_EXPANSION_LEVEL_CURRENT ~= nil) then
    return LE_EXPANSION_LEVEL_CURRENT;
  end
  if (type(GetClassicExpansionLevel) == "function") then
    return GetClassicExpansionLevel();
  end
  if (type(GetExpansionLevel) == "function") then
    return GetExpansionLevel();
  end
  return EXP_CLASSIC;
end

SMARTBUFF_EXPANSION = SmartBuff_GetExpansionLevel();

SMARTBUFF_IS_MAINLINE = (WOW_PROJECT_ID == WOW_PROJECT_MAINLINE);

-- Burning Crusade content (TBC Classic / TBC Anniversary), not later classic progressions.
SMARTBUFF_CLIENTTBCC = (not SMARTBUFF_IS_MAINLINE) and (
  (WOW_PROJECT_BURNING_CRUSADE_CLASSIC ~= nil and WOW_PROJECT_ID == WOW_PROJECT_BURNING_CRUSADE_CLASSIC)
  or (SMARTBUFF_EXPANSION == EXP_BC)
);

-- This Classic package targets Classic Era and TBC Anniversary/Classic only.
SMARTBUFF_CLIENT_SUPPORTED = (not SMARTBUFF_IS_MAINLINE) and (
  SMARTBUFF_EXPANSION == EXP_CLASSIC
  or SMARTBUFF_EXPANSION == EXP_BC
  or (WOW_PROJECT_CLASSIC ~= nil and WOW_PROJECT_ID == WOW_PROJECT_CLASSIC)
  or (WOW_PROJECT_BURNING_CRUSADE_CLASSIC ~= nil and WOW_PROJECT_ID == WOW_PROJECT_BURNING_CRUSADE_CLASSIC)
);

-- Short label for chat messages
if (SMARTBUFF_IS_MAINLINE) then
  SMARTBUFF_CLIENTLABEL = "Retail";
elseif (SMARTBUFF_CLIENTTBCC) then
  SMARTBUFF_CLIENTLABEL = "TBC";
else
  SMARTBUFF_CLIENTLABEL = "Classic";
end

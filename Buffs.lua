local _;
local S = SMARTBUFF_GLOBALS;

SMARTBUFF_PLAYERCLASS = nil;
SMARTBUFF_BUFFLIST = nil;

-- Buff types
SMARTBUFF_CONST_ALL       = "ALL";
SMARTBUFF_CONST_GROUP     = "GROUP";
SMARTBUFF_CONST_GROUPALL  = "GROUPALL";
SMARTBUFF_CONST_SELF      = "SELF";
SMARTBUFF_CONST_FORCESELF = "FORCESELF";
SMARTBUFF_CONST_TRACK     = "TRACK";
SMARTBUFF_CONST_GATHERING = "GATHERING";
SMARTBUFF_CONST_WEAPON    = "WEAPON";
SMARTBUFF_CONST_INV       = "INVENTORY";
SMARTBUFF_CONST_FOOD      = "FOOD";
SMARTBUFF_CONST_SCROLL    = "SCROLL";
SMARTBUFF_CONST_POTION    = "POTION";
SMARTBUFF_CONST_STANCE    = "STANCE";
SMARTBUFF_CONST_ITEM      = "ITEM";
SMARTBUFF_CONST_ITEMGROUP = "ITEMGROUP";
SMARTBUFF_CONST_TOY       = "TOY";

S.CheckPet = "CHECKPET";
S.CheckPetNeeded = "CHECKPETNEEDED";
S.CheckFishingPole = "CHECKFISHINGPOLE";
S.NIL = "x";
S.Toybox = { };

SBClassicGatherers = { 2580, 2383, 2481 }       -- classic era & hardcore only.

local function GetItems(items)
  local t = { };
  for _, id in pairs(items) do
    local _,name = GetItemInfo(id);
    if (name) then
      tinsert(t, name);
    end
  end
  return t;
end

local function InsertItem(t, type, itemId, spellId, duration, link)
  local _,item = GetItemInfo(itemId); -- item link
  local spell = GetSpellInfo(spellId);
  if (item and spell) then
    tinsert(t, {item, duration, type, nil, spell, link});
  end
end

local function AddItem(itemId, spellId, duration, link)
  InsertItem(SMARTBUFF_SCROLL, SMARTBUFF_CONST_SCROLL, itemId, spellId, duration, link);
end

--
--  Initialise Item Lists
--
function SMARTBUFF_InitItemList()
  if (S._itemListReady) then return; end
  -- Stones and oils  
  _,SMARTBUFF_LOCKHEALTHSTONE               = GetItemInfo(5512);        --"Healthstone"
  _,SMARTBUFF_LOCKSPELLSTONE                = GetItemInfo(5522) or GetItemInfo(13603);  -- Classic/TBC
  _,SMARTBUFF_LOCKFIRESTONE                 = GetItemInfo(1254) or GetItemInfo(13699) or GetItemInfo(13701);  -- Classic/TBC
  _,SMARTBUFF_HSMINOR                       = GetItemInfo(5512);        --"Minor Healthstone"
  _,SMARTBUFF_HSLESSER                      = GetItemInfo(5511);        --"Lesser Healthstone"
  _,SMARTBUFF_HSTONE                        = GetItemInfo(5509);        --"Healthstone"
  _,SMARTBUFF_HSGREATER                     = GetItemInfo(5510);        --"Greater Healthstone"
  _,SMARTBUFF_HSMAJOR                       = GetItemInfo(9421);        --"Major Healthstone"
  _,SMARTBUFF_HSMASTER                      = GetItemInfo(22103);       --"Master Healthstone"
  _,SMARTBUFF_HSDEMONIC                     = GetItemInfo(36889);       --"Demonic Healthstone"
  _,SMARTBUFF_HSFEL                         = GetItemInfo(36892);       --"Fel Healthstone"
  _,SMARTBUFF_FIRESLESSER                   = GetItemInfo(1254);         --"Lesser Firestone"
  _,SMARTBUFF_FIRESSTONE                    = GetItemInfo(13699);      --"Firestone"
  _,SMARTBUFF_FIRESMAJOR                    = GetItemInfo(13701);      --"Major Firestone"
  _,SMARTBUFF_SPELLSTONE                    = GetItemInfo(5522);        --"Spellstone"
  _,SMARTBUFF_SPELLSGREATER                 = GetItemInfo(13602);      --"Greater Spellstone"
  _,SMARTBUFF_SPELLSMAJOR                   = GetItemInfo(13603);       --"Major Spellstone"  
  _,SMARTBUFF_SSROUGH                       = GetItemInfo(2862);        --"Rough Sharpening Stone"
  _,SMARTBUFF_SSCOARSE                      = GetItemInfo(2863);        --"Coarse Sharpening Stone"
  _,SMARTBUFF_SSHEAVY                       = GetItemInfo(2871);        --"Heavy Sharpening Stone"
  _,SMARTBUFF_SSSOLID                       = GetItemInfo(7964);        --"Solid Sharpening Stone"
  _,SMARTBUFF_SSDENSE                       = GetItemInfo(12404);       --"Dense Sharpening Stone"
  _,SMARTBUFF_SSELEMENTAL                   = GetItemInfo(18262);       --"Elemental Sharpening Stone"
  _,SMARTBUFF_SSFEL                         = GetItemInfo(23528);       --"Fel Sharpening Stone"
  _,SMARTBUFF_SSADAMANTITE                  = GetItemInfo(23529);       --"Adamantite Sharpening Stone"
  _,SMARTBUFF_WSROUGH                       = GetItemInfo(3239);        --"Rough Weightstone"
  _,SMARTBUFF_WSCOARSE                      = GetItemInfo(3240);        --"Coarse Weightstone"
  _,SMARTBUFF_WSHEAVY                       = GetItemInfo(3241);        --"Heavy Weightstone"
  _,SMARTBUFF_WSSOLID                       = GetItemInfo(7965);        --"Solid Weightstone"
  _,SMARTBUFF_WSDENSE                       = GetItemInfo(12643);       --"Dense Weightstone"
  _,SMARTBUFF_WSFEL                         = GetItemInfo(28420);       --"Fel Weightstone"
  _,SMARTBUFF_WSADAMANTITE                  = GetItemInfo(28421);       --"Adamantite Weightstone"
  _,SMARTBUFF_SHADOWOIL                     = GetItemInfo(3824);        --"Shadow Oil"
  _,SMARTBUFF_FROSTOIL                      = GetItemInfo(3829);        --"Frost Oil"
  _,SMARTBUFF_MANAOIL1                      = GetItemInfo(20745);       --"Minor Mana Oil"
  _,SMARTBUFF_MANAOIL2                      = GetItemInfo(20747);       --"Lesser Mana Oil"
  _,SMARTBUFF_MANAOIL3                      = GetItemInfo(20748);       --"Brilliant Mana Oil"
  _,SMARTBUFF_MANAOIL4                      = GetItemInfo(22521);       --"Superior Mana Oil"
  _,SMARTBUFF_WIZARDOIL1                    = GetItemInfo(20744);       --"Minor Wizard Oil"
  _,SMARTBUFF_WIZARDOIL2                    = GetItemInfo(20746);       --"Lesser Wizard Oil"
  _,SMARTBUFF_WIZARDOIL3                    = GetItemInfo(20750);       --"Wizard Oil"
  _,SMARTBUFF_WIZARDOIL4                    = GetItemInfo(20749);       --"Brilliant Wizard Oil"
  _,SMARTBUFF_WIZARDOIL5                    = GetItemInfo(22522);       --"Superior Wizard Oil"  
  -- Food
  _,SMARTBUFF_BEERBASTEDBOARRIBS			      = GetItemInfo(2888);		    --Beer Basted Boar Ribs
  _,SMARTBUFF_CRISPYBATWING			            = GetItemInfo(12224);		    --Crispy Bat Wing
  _,SMARTBUFF_KALDOREISPIDERKABOB		        = GetItemInfo(5472);		    --Kaldorei Spider Kabob
  _,SMARTBUFF_ROASTEDKODOMEAT			          = GetItemInfo(5474);		    --Roasted Kodo Meat
  _,SMARTBUFF_HERBBAKEDEGG			            = GetItemInfo(6888);		    --Herb Baked Egg
  _,SMARTBUFF_SPICEDWOLFMEAT			          = GetItemInfo(2680);		    --Spiced Wolf Meat
  _,SMARTBUFF_BOILEDCLAMS				            = GetItemInfo(5525);		    --Boiled Clams
  _,SMARTBUFF_COYOTESTEAK				            = GetItemInfo(2684);		    --Coyote Steak
  _,SMARTBUFF_CRABCAKE				              = GetItemInfo(2683);		    --Crab Cake
  _,SMARTBUFF_DRYPORKRIBS				            = GetItemInfo(2687);		    --Dry Pork Ribs
  _,SMARTBUFF_BLOODSAUSAGE			            = GetItemInfo(3220);		    --Blood Sausage
  _,SMARTBUFF_CROCOLISKSTEAK			          = GetItemInfo(3662);		    --Crocolisk Steak
  _,SMARTBUFF_FILLETOFFRENZY			          = GetItemInfo(5476);		    --Fillet of Frenzy
  _,SMARTBUFF_GORETUSKLIVERPIE			        = GetItemInfo(724);		      --Goretusk Liver Pie
  _,SMARTBUFF_STRIDERSTEW				            = GetItemInfo(5477);		    --Strider Stew
  _,SMARTBUFF_GOBLINDEVILEDCLAMS			      = GetItemInfo(5527);		    --Goblin Deviled Clams
  _,SMARTBUFF_BIGBEARSTEAK			            = GetItemInfo(3726);		    --Big Bear Steak
  _,SMARTBUFF_CRISPYLIZARDTAIL			        = GetItemInfo(5479);		    --Crispy Lizard Tail
  _,SMARTBUFF_CROCOLISKGUMBO			          = GetItemInfo(3664);		    --Crocolisk Gumbo
  _,SMARTBUFF_CURIOUSLYTASTYOMELET		      = GetItemInfo(3665);		    --Curiously Tasty Omelet
  _,SMARTBUFF_GOOEYSPIDERCAKE			          = GetItemInfo(3666);		    --Gooey Spider Cake
  _,SMARTBUFF_HOTLIONCHOPS			            = GetItemInfo(3727);		    --Hot Lion Chops
  _,SMARTBUFF_LEANVENISON				            = GetItemInfo(5480);		    --Lean Venison
  _,SMARTBUFF_LEANWOLFSTEAK			            = GetItemInfo(12209);		    --Lean Wolf Steak
  _,SMARTBUFF_MURLOCFINSOUP			            = GetItemInfo(3663);		    --Murloc Fin Soup
  _,SMARTBUFF_REDRIDGEGOULASH			          = GetItemInfo(1082);		    --Redridge Goulash
  _,SMARTBUFF_SEASONEDWOLFKABOB			        = GetItemInfo(1017);		    --Seasoned Wolf Kabob
  _,SMARTBUFF_CARRIONSURPRISE			          = GetItemInfo(12213);		    -- Carrion Surprise
  _,SMARTBUFF_ROASTRAPTOR			              = GetItemInfo(12210);		    -- Roast Raptor
  _,SMARTBUFF_GIANTCLAMSCORCHO			        = GetItemInfo(6038);		    -- Giant Clam Scorcho
  _,SMARTBUFF_HEAVYCROCOLISKSTEW		        = GetItemInfo(20074);		    -- Heavy Crocolisk Stew
  _,SMARTBUFF_HOTWOLFRIBS				            = GetItemInfo(13851);		    -- Hot Wolf Ribs 
  _,SMARTBUFF_JUNGLESTEW				            = GetItemInfo(12212);		    -- Jungle Stew
  _,SMARTBUFF_MYSTERYSTEW				            = GetItemInfo(12214);		    -- Mystery Stew
  _,SMARTBUFF_SOOTHINGTURTLEBISQUE		      = GetItemInfo(3729);		    -- Soothing Turtle Bisque
  _,SMARTBUFF_TASTYLIONSTEAK			          = GetItemInfo(3728);		    -- Tasty Lion Steak
  _,SMARTBUFF_SPIDERSAUSAGE			            = GetItemInfo(17222);		    -- Spider Sausage
  _,SMARTBUFF_HEAVYKODOSTEW			            = GetItemInfo(12215);		    -- Heavy Kodo Stew
  _,SMARTBUFF_MONSTEROMELET			            = GetItemInfo(12218);		    -- Monster Omelet
  _,SMARTBUFF_SPICEDCHILICRAB			          = GetItemInfo(12216);		    -- Spiced Chili Crab
  _,SMARTBUFF_TENDERWOLFSTEAK			          = GetItemInfo(18045);		    -- Tender Wolf Steak  
  _,SMARTBUFF_JUICYBEARBURGER               = GetItemInfo(35565);       --"Juicy Bear Burger"
  _,SMARTBUFF_CRUNCHYSPIDER                 = GetItemInfo(22645);       --"Crunchy Spider Surprise"
  _,SMARTBUFF_LYNXSTEAK                     = GetItemInfo(27635);       --"Lynx Steak"
  _,SMARTBUFF_CHARREDBEARKABOBS             = GetItemInfo(35563);       --"Charred Bear Kabobs"
  _,SMARTBUFF_BATBITES                      = GetItemInfo(27636);       --"Bat Bites"
  _,SMARTBUFF_ROASTEDMOONGRAZE              = GetItemInfo(24105);       --"Roasted Moongraze Tenderloin"
  _,SMARTBUFF_MOKNATHALSHORTRIBS            = GetItemInfo(31672);       --"Mok'Nathal Shortribs"
  _,SMARTBUFF_CRUNCHYSERPENT                = GetItemInfo(31673);       --"Crunchy Serpent"
  _,SMARTBUFF_ROASTEDCLEFTHOOF              = GetItemInfo(27658);       --"Roasted Clefthoof"
  _,SMARTBUFF_FISHERMANSFEAST               = GetItemInfo(33052);       --"Fisherman's Feast"
  _,SMARTBUFF_WARPBURGER                    = GetItemInfo(27659);       --"Warp Burger"
  _,SMARTBUFF_RAVAGERDOG                    = GetItemInfo(27655);       --"Ravager Dog"
  _,SMARTBUFF_SKULLFISHSOUP                 = GetItemInfo(33825);       --"Skullfish Soup"
  _,SMARTBUFF_BUZZARDBITES                  = GetItemInfo(27651);       --"Buzzard Bites"
  _,SMARTBUFF_TALBUKSTEAK                   = GetItemInfo(27660);       --"Talbuk Steak"
  _,SMARTBUFF_GOLDENFISHSTICKS              = GetItemInfo(27666);       --"Golden Fish Sticks"
  _,SMARTBUFF_SPICYHOTTALBUK                = GetItemInfo(33872);       --"Spicy Hot Talbuk"
  _,SMARTBUFF_FELTAILDELIGHT                = GetItemInfo(27662);       --"Feltail Delight"
  _,SMARTBUFF_BLACKENEDSPOREFISH            = GetItemInfo(27663);       --"Blackened Sporefish"
  _,SMARTBUFF_BROILEDBLOODFIN               = GetItemInfo(33867);       --"Broiled Bloodfin"
  _,SMARTBUFF_SPICYCRAWDAD                  = GetItemInfo(27667);       --"Spicy Crawdad"
  _,SMARTBUFF_POACHEDBLUEFISH               = GetItemInfo(27665);       --"Poached Bluefish"
  _,SMARTBUFF_BLACKENEDBASILISK             = GetItemInfo(27657);       --"Blackened Basilisk"
  _,SMARTBUFF_GRILLEDMUDFISH                = GetItemInfo(27664);       --"Grilled Mudfish"
  _,SMARTBUFF_CLAMBAR                       = GetItemInfo(30155);       --"Clam Bar"
  _,SMARTBUFF_SAGEFISHDELIGHT               = GetItemInfo(21217);       --"Sagefish Delight"
  _,SMARTBUFF_SMOKEDSAGEFISH                = GetItemInfo(21072);       --"Smoked Sagefish"
  _,SMARTBUFF_GRILLEDSQUID                  = GetItemInfo(13928);       --"Grilled Squid"
  _,SMARTBUFF_BARBECUEDBUZZARDWING          = GetItemInfo(4457);        --"Barbecued Buzzard Wing"
  _,SMARTBUFF_NIGHTFINSOUP                  = GetItemInfo(13931);       --"Nightfin Soup" (Classic)
  _,SMARTBUFF_RUNNTUMTUBERSURPRISE          = GetItemInfo(18254);       --"Runn Tum Tuber Surprise" (Classic)
  _,SMARTBUFF_SMOKEDDESERTDUMPLINGS         = GetItemInfo(20452);      --"Smoked Desert Dumplings" (TBC)
  
  -- poisons
  _,SMARTBUFF_INSTANTPOISON1			          = GetItemInfo(6947);	        -- Instant Poison (Classic)
  _,SMARTBUFF_INSTANTPOISON2			          = GetItemInfo(6949);	        -- Instant Poison II (Classic)
  _,SMARTBUFF_INSTANTPOISON3			          = GetItemInfo(6950);	        -- Instant Poison III (Classic)
  _,SMARTBUFF_INSTANTPOISON4			          = GetItemInfo(8926);	        -- Instant Poison IV (Classic)
  _,SMARTBUFF_INSTANTPOISON5			          = GetItemInfo(8927);	        -- Instant Poison V (Classic)
  _,SMARTBUFF_INSTANTPOISON6			          = GetItemInfo(8928);	        -- Instant Poison VI (Classic)
  _,SMARTBUFF_INSTANTPOISON7			          = GetItemInfo(21927);	        -- Instant Poison VII (Classic)
  _,SMARTBUFF_WOUNDPOISON1				    = GetItemInfo(10918);	      -- Wound Poison
  _,SMARTBUFF_WOUNDPOISON2				    = GetItemInfo(10920);	      -- Wound Poison II (Classic)
  _,SMARTBUFF_WOUNDPOISON3				    = GetItemInfo(10921);	      -- Wound Poison III
  _,SMARTBUFF_WOUNDPOISON4				    = GetItemInfo(10922);	      -- Wound Poison IV
  _,SMARTBUFF_WOUNDPOISON5				    = GetItemInfo(22055);	      -- Wound Poison V
  _,SMARTBUFF_MINDPOISON1					= GetItemInfo(5237);	          -- Mind-numbing Poison
  _,SMARTBUFF_MINDPOISON2					= GetItemInfo(6951);	          -- Mind-numbing Poison II
  _,SMARTBUFF_MINDPOISON3					= GetItemInfo(9186);	          -- Mind-numbing Poison III
  _,SMARTBUFF_DEADLYPOISON1				    = GetItemInfo(2892);	      -- Deadly Poison
  _,SMARTBUFF_DEADLYPOISON2				    = GetItemInfo(2893);	      -- Deadly Poison II
  _,SMARTBUFF_DEADLYPOISON3				    = GetItemInfo(8984);	      -- Deadly Poison III
  _,SMARTBUFF_DEADLYPOISON4				    = GetItemInfo(8985);	      -- Deadly Poison IV
  _,SMARTBUFF_DEADLYPOISON5				    = GetItemInfo(20844);	      -- Deadly Poison V
  _,SMARTBUFF_DEADLYPOISON6				    = GetItemInfo(22053);	      -- Deadly Poison VI
  _,SMARTBUFF_DEADLYPOISON7				    = GetItemInfo(22054);	      -- Deadly Poison VII
  _,SMARTBUFF_CRIPPLINGPOISON1			    = GetItemInfo(3775);	    -- Crippling Poison
  _,SMARTBUFF_CRIPPLINGPOISON2			    = GetItemInfo(3776);	    -- Crippling Poison II
  _,SMARTBUFF_ANESTHETICPOISON1			    = GetItemInfo(21835);	    -- Anesthetic Poison 

  -- ignored under wotlk
  SMARTBUFF_MANAAGATE			            = GetItemInfo(5514);	      -- Mana Agate 
  SMARTBUFF_MANACITRINE		                = GetItemInfo(8007);	  -- Mana Citrine 
  SMARTBUFF_MANAJADE			            = GetItemInfo(5513);	      -- Mana Jade
  SMARTBUFF_MANARUBY			            = GetItemInfo(8008);	      -- Mana Ruby 
  
  -- Food item IDs (Classic/TBC only)
  S.FoodItems = GetItems({27635, 27636, 24105, 31672, 31673, 27658, 27659, 27655, 33825, 27651, 27660, 27666, 33872, 27662, 27663, 33867, 27667, 27665, 27657, 27664, 30155, 21217, 21072, 35565, 22645, 35563, 27635, 18045, 13928});

  -- Conjured items (Classic/TBC only)
  ConjuredMageFood = { 5349, 1113, 1114, 1487, 8075, 8076, 22895, 22019, 34062 };
  ConjuredMageWater = { 5350, 2288, 2136, 3772, 8077, 8078, 8079, 22018, 30703, 34062 };
  ConjuredMageGems = { 5514, 5513, 8007, 8008, 22044 };
  ConjuredLockHealthStones = { 5512, 5511, 5509, 5510, 9421, 22103, 36889, 36892 };
  ConjuredLockSoulstones = { 5232, 16892, 16893, 16895, 16896, 22116, 36895 };
  ConjuredLockSpellstones = { 5522, 13602, 13603 };
  ConjuredLockFirestones = { 1254, 13699, 13701 };
  
  -- Scrolls
  _,SMARTBUFF_SOAGILITY1          = GetItemInfo(3012);  --"Scroll of Agility I"
  _,SMARTBUFF_SOAGILITY2          = GetItemInfo(1477);  --"Scroll of Agility II"
  _,SMARTBUFF_SOAGILITY3          = GetItemInfo(4425);  --"Scroll of Agility III"b
  _,SMARTBUFF_SOAGILITY4          = GetItemInfo(10309); --"Scroll of Agility IV"
  _,SMARTBUFF_SOAGILITY5          = GetItemInfo(27498); --"Scroll of Agility V"
  _,SMARTBUFF_SOAGILITY6          = GetItemInfo(33457); --"Scroll of Agility VI"
  _,SMARTBUFF_SOINTELLECT1        = GetItemInfo(955);   --"Scroll of Intellect I"
  _,SMARTBUFF_SOINTELLECT2        = GetItemInfo(2290);  --"Scroll of Intellect II"
  _,SMARTBUFF_SOINTELLECT3        = GetItemInfo(4419);  --"Scroll of Intellect III"
  _,SMARTBUFF_SOINTELLECT4        = GetItemInfo(10308); --"Scroll of Intellect IV"
  _,SMARTBUFF_SOINTELLECT5        = GetItemInfo(27499); --"Scroll of Intellect V"
  _,SMARTBUFF_SOINTELLECT6        = GetItemInfo(33458); --"Scroll of Intellect VI"
  _,SMARTBUFF_SOSTAMINA1          = GetItemInfo(1180);  --"Scroll of Stamina I"
  _,SMARTBUFF_SOSTAMINA2          = GetItemInfo(1711);  --"Scroll of Stamina II"
  _,SMARTBUFF_SOSTAMINA3          = GetItemInfo(4422);  --"Scroll of Stamina III"
  _,SMARTBUFF_SOSTAMINA4          = GetItemInfo(10307); --"Scroll of Stamina IV"
  _,SMARTBUFF_SOSTAMINA5          = GetItemInfo(27502); --"Scroll of Stamina V"
  _,SMARTBUFF_SOSTAMINA6          = GetItemInfo(33461); --"Scroll of Stamina VI"
  _,SMARTBUFF_SOSPIRIT1           = GetItemInfo(1181);  --"Scroll of Spirit I"
  _,SMARTBUFF_SOSPIRIT2           = GetItemInfo(1712);  --"Scroll of Spirit II"
  _,SMARTBUFF_SOSPIRIT3           = GetItemInfo(4424);  --"Scroll of Spirit III"
  _,SMARTBUFF_SOSPIRIT4           = GetItemInfo(10306); --"Scroll of Spirit IV"
  _,SMARTBUFF_SOSPIRIT5           = GetItemInfo(27501); --"Scroll of Spirit V"
  _,SMARTBUFF_SOSPIRIT6           = GetItemInfo(33460); --"Scroll of Spirit VI"
  _,SMARTBUFF_SOSTRENGHT1         = GetItemInfo(954);   --"Scroll of Strength I"
  _,SMARTBUFF_SOSTRENGHT2         = GetItemInfo(2289);  --"Scroll of Strength II"
  _,SMARTBUFF_SOSTRENGHT3         = GetItemInfo(4426);  --"Scroll of Strength III"
  _,SMARTBUFF_SOSTRENGHT4         = GetItemInfo(10310); --"Scroll of Strength IV"
  _,SMARTBUFF_SOSTRENGHT5         = GetItemInfo(27503); --"Scroll of Strength V"
  _,SMARTBUFF_SOSTRENGHT6         = GetItemInfo(33462); --"Scroll of Strength VI"
  _,SMARTBUFF_FLASKTBC1           = GetItemInfo(22854); --"Flask of Relentless Assault"
  _,SMARTBUFF_FLASKTBC2           = GetItemInfo(22866); --"Flask of Pure Death"
  _,SMARTBUFF_FLASKTBC3           = GetItemInfo(22851); --"Flask of Fortification"
  _,SMARTBUFF_FLASKTBC4           = GetItemInfo(22861); --"Flask of Blinding Light"
  _,SMARTBUFF_FLASKTBC5           = GetItemInfo(22853); --"Flask of Mighty Restoration"
  _,SMARTBUFF_FLASKTBC6           = GetItemInfo(33208); --"Flask of Chromatic Wonder"
  _,SMARTBUFF_FLASKCLASSIC1       = GetItemInfo(13510); --"Flask of the Titans"
  _,SMARTBUFF_FLASKCLASSIC2       = GetItemInfo(13511); --"Flask of Distilled Wisdom"
  _,SMARTBUFF_FLASKCLASSIC3       = GetItemInfo(13512); --"Flask of Supreme Power"
  _,SMARTBUFF_FLASKCLASSIC4       = GetItemInfo(13513); --"Flask of Chromatic Resistance"
  _,SMARTBUFF_FLASKUNSTABLE1      = GetItemInfo(32598); --"Unstable Flask of the Beast"
  _,SMARTBUFF_FLASKUNSTABLE2      = GetItemInfo(32599); --"Unstable Flask of the Bandit"
  _,SMARTBUFF_FLASKUNSTABLE3      = GetItemInfo(32596); --"Unstable Flask of the Elder"
  _,SMARTBUFF_FLASKUNSTABLE4      = GetItemInfo(32600); --"Unstable Flask of the Physician"
  _,SMARTBUFF_FLASKUNSTABLE5      = GetItemInfo(32597); --"Unstable Flask of the Soldier"
  _,SMARTBUFF_FLASKUNSTABLE6      = GetItemInfo(32601); --"Unstable Flask of the Sorcerer"
  _,SMARTBUFF_FLASKSHATTRATH1     = GetItemInfo(32898); --"Shattrath Flask of Fortification"
  _,SMARTBUFF_FLASKSHATTRATH2     = GetItemInfo(32899); --"Shattrath Flask of Mighty Restoration"
  _,SMARTBUFF_FLASKSHATTRATH3     = GetItemInfo(32901); --"Shattrath Flask of Relentless Assault"
  _,SMARTBUFF_FLASKSHATTRATH4     = GetItemInfo(32900); --"Shattrath Flask of Supreme Power"
  _,SMARTBUFF_FLASKSHATTRATH5     = GetItemInfo(35716); --"Shattrath Flask of Pure Death"
  _,SMARTBUFF_FLASKSHATTRATH6     = GetItemInfo(35717); --"Shattrath Flask of Blinding Light"
  _,SMARTBUFF_ELIXIRTBC1          = GetItemInfo(22831); --"Elixir of Major Agility"
  _,SMARTBUFF_ELIXIRTBC2          = GetItemInfo(28104); --"Elixir of Mastery"
  _,SMARTBUFF_ELIXIRTBC3          = GetItemInfo(22825); --"Elixir of Healing Power"
  _,SMARTBUFF_ELIXIRTBC4          = GetItemInfo(22834); --"Elixir of Major Defense"
  _,SMARTBUFF_ELIXIRTBC5          = GetItemInfo(22824); --"Elixir of Major Strength"
  _,SMARTBUFF_ELIXIRTBC6          = GetItemInfo(32062); --"Elixir of Major Fortitude"
  _,SMARTBUFF_ELIXIRTBC7          = GetItemInfo(22840); --"Elixir of Major Mageblood"
  _,SMARTBUFF_ELIXIRTBC8          = GetItemInfo(32067); --"Elixir of Draenic Wisdom"
  _,SMARTBUFF_ELIXIRTBC9          = GetItemInfo(28103); --"Adept's Elixir"
  _,SMARTBUFF_ELIXIRTBC10         = GetItemInfo(22848); --"Elixir of Empowerment"
  _,SMARTBUFF_ELIXIRTBC11         = GetItemInfo(28102); --"Onslaught Elixir"
  _,SMARTBUFF_ELIXIRTBC12         = GetItemInfo(22835); --"Elixir of Major Shadow Power"
  _,SMARTBUFF_ELIXIRTBC13         = GetItemInfo(32068); --"Elixir of Ironskin"
  _,SMARTBUFF_ELIXIRTBC14         = GetItemInfo(32063); --"Earthen Elixir"
  _,SMARTBUFF_ELIXIRTBC15         = GetItemInfo(22827); --"Elixir of Major Frost Power"
  _,SMARTBUFF_ELIXIRTBC16         = GetItemInfo(31679); --"Fel Strength Elixir"
  _,SMARTBUFF_ELIXIRTBC17         = GetItemInfo(22833); --"Elixir of Major Firepower"
  _,SMARTBUFF_ELIXIR1             = GetItemInfo(8949);  --"Elixir of Agility" (Classic)
  _,SMARTBUFF_ELIXIR15            = GetItemInfo(9187);  --"Elixir of Greater Agility"
  _,SMARTBUFF_ELIXIRGIANTS        = GetItemInfo(9206);  --"Elixir of Giants" (Classic)
  _,SMARTBUFF_ELIXIRMONGOOSE      = GetItemInfo(13452); --"Elixir of the Mongoose" (Classic/TBC)
  _,SMARTBUFF_ELIXIRGREATERARCANE = GetItemInfo(13454); --"Greater Arcane Elixir"
  _,SMARTBUFF_ELIXIRBRUTEFORCE    = GetItemInfo(13453); --"Elixir of Brute Force"
  _,SMARTBUFF_ELIXIRSUPDEF        = GetItemInfo(13445); --"Elixir of Superior Defense"
  _,SMARTBUFF_ELIXIRSAGES         = GetItemInfo(13447); --"Elixir of the Sages"
  _,SMARTBUFF_MAGEBLOODPOTION     = GetItemInfo(20007); --"Mageblood Potion"
  _,SMARTBUFF_MAJORTROLLBLOOD     = GetItemInfo(20004); --"Major Troll's Blood Potion"
  _,SMARTBUFF_BLOODBERRYELIXIR    = GetItemInfo(34537); --"Bloodberry Elixir"
  _,SMARTBUFF_STORMCHOPS          = GetItemInfo(33866); --"Stormchops"

  -- fishing pole
  _, _, _, _, _, _, S.FishingPole = GetItemInfo(6256);  --"Fishing Pole"
  -- Item cache may be empty on first load; retry until core Classic items resolve.
  if (SMARTBUFF_HSTONE or SMARTBUFF_SSROUGH) then
    S._itemListReady = true;
    SMARTBUFF_AddMsgD("Item list initialized");
  else
    SMARTBUFF_AddMsgD("Item list pending (item cache not ready)");
  end
end

--
--  Initialise SpellId Lists
--
function SMARTBUFF_InitSpellIDs()

  SMARTBUFF_TESTSPELL       = GetSpellInfo(774);

  -- Paladin ------------------------------------------------------------------
  -- blessings
  SMARTBUFF_GBOM                    = GetSpellInfo(25782);    --"Greater Blessing of Might"
  SMARTBUFF_GBOK                    = GetSpellInfo(25898);    --"Greater Blessing of Kings"
  SMARTBUFF_GBOW                    = GetSpellInfo(25894);    --"Greater Blessing of Wisdom"
  SMARTBUFF_GBOS                    = GetSpellInfo(25899);    --"Greater Blessing of Sanctuary"
  SMARTBUFF_GBOSAL                  = GetSpellInfo(25895);    --"Greater Blessing of Salvation"
  SMARTBUFF_GBOL                    = GetSpellInfo(25890);    --"Greater Blessing of Light"
  SMARTBUFF_BOM                     = GetSpellInfo(19740);    --"Blessing of Might"
  SMARTBUFF_BOK                     = GetSpellInfo(20217);    --"Blessing of Kings"
  SMARTBUFF_BOW                     = GetSpellInfo(19742);    --"Blessing of Wisdom"
  SMARTBUFF_BOS                     = GetSpellInfo(20911);    --"Blessing of Sanctuary"
  SMARTBUFF_BOL                     = GetSpellInfo(32770);    --"Blessing of Light"
  SMARTBUFF_BOSAL                   = GetSpellInfo(1038);     --"Blessing of Salvation"
    
  -- hands
  SMARTBUFF_HOF                     = GetSpellInfo(1044);     --"Hand/blessing of Freedom"
  SMARTBUFF_HOP                     = GetSpellInfo(1022);     --"Hand/blessing of Protection"
  SMARTBUFF_HOSAL                   = GetSpellInfo(1038);     --"Hand/blessing of Salvation"
  SMARTBUFF_HOSAC                   = GetSpellInfo(6940);     --"Hand/blessing of Sacrifice"
  -- seals
  SMARTBUFF_SOCOMMAND               = GetSpellInfo(20375);    --"Seal of Command"
  SMARTBUFF_SOVENGEANCE             = GetSpellInfo(31801);    --"Seal of Vengeance"
  SMARTBUFF_SOJUSTICE               = GetSpellInfo(20164);    --"Seal of Justice"
  SMARTBUFF_SORIGHTEOUSNESS         = GetSpellInfo(21084);    --"Seal of Righteousness"
  SMARTBUFF_SOWISDOM                = GetSpellInfo(20166);    --"Seal of Wisdom"
  SMARTBUFF_SOLIGHT                 = GetSpellInfo(20165);    --"Seal of Light"
  SMARTBUFF_SEALOFBLOOD             = GetSpellInfo(31892);    --"Seal of Blood"
  SMARTBUFF_SEALCRUSADER            = GetSpellInfo(21082);    --"Seal of the Crusader"

  -- auras
  SMARTBUFF_CRUSADERAURA            = GetSpellInfo(32223);    --"Crusader Aura"
  SMARTBUFF_DEVOTIONAURA            = GetSpellInfo(465);      --"Devotion Aura"
  SMARTBUFF_RETRIBUTIONAURA         = GetSpellInfo(7294);     --"Retribution Aura"
  SMARTBUFF_FIREAURA                = GetSpellInfo(19891);    --"Fire Resistance Aura"
  SMARTBUFF_FROSTAURA               = GetSpellInfo(19888);    --"Frost Resistance Aura"
  SMARTBUFF_SHADOWAURA              = GetSpellInfo(19876);    --"Shadow Resistance Aura"
  SMARTBUFF_SANCTITYAURA            = GetSpellInfo(20218);    --"Sanctity Aura"
  -- other
  SMARTBUFF_RIGHTEOUSFURY           = GetSpellInfo(25780);    --"Righteous Fury"
  SMARTBUFF_HOLYSHIELD              = GetSpellInfo(20925);    --"Holy Shield"
  SMARTBUFF_AVENGINGWARTH           = GetSpellInfo(31884);    --"Avenging Wrath"

  -- Seasons of Discovery
  SMARTBUFF_HOL                     = GetSpellInfo(425600);   --"SOD: Horn of Lordaeron"
  SMARTBUFF_SOMARTYRDOM             = GetSpellInfo(407798);   --"SOD: Seal of Martyrdom"

  -- Paladin buff links
  S.ChainPaladinAura     = { SMARTBUFF_DEVOTIONAURA, SMARTBUFF_RETRIBUTIONAURA, SMARTBUFF_CRUSADERAURA, SMARTBUFF_FIREAURA, SMARTBUFF_FROSTAURA, SMARTBUFF_SHADOWAURA };
  S.ChainPaladinSeal     = { SMARTBUFF_SOCOMMAND, SMARTBUFF_SOVENGEANCE, SMARTBUFF_SOJUSTICE, SMARTBUFF_SORIGHTEOUSNESS, SMARTBUFF_SOWISDOM, SMARTBUFF_SOLIGHT, SMARTBUFF_SOMARTYRDOM, SMARTBUFF_SEALOFBLOOD, SMARTBUFF_SEALCRUSADER };
  S.ChainPaladinHand     = { SMARTBUFF_HOF, SMARTBUFF_HOP, SMARTBUFF_HOSAL, SMARTBUFF_HOSAC };
  S.ChainPaladinBlessing = { SMARTBUFF_GBOM, SMARTBUFF_GBOK, SMARTBUFF_GBOW, SMARTBUFF_BOS, SMARTBUFF_GBOS, SMARTBUFF_BOM, SMARTBUFF_BOK, SMARTBUFF_BOW, SMARTBUFF_BOL, SMARTBUFF_HOL };

  -- Mage ------------------------------------------------------------------------
  -- buffs
  SMARTBUFF_AI                  = GetSpellInfo(1459);       --"Arcane Intellect"
  SMARTBUFF_AB                  = GetSpellInfo(23028);      --"Arcane Brilliance"
  -- Armor
  SMARTBUFF_ICEARMOR            = GetSpellInfo(7302);       --"Ice Armor"
  SMARTBUFF_FROSTARMOR          = GetSpellInfo(168);        --"Frost Armor"
  SMARTBUFF_MAGEARMOR           = GetSpellInfo(6117);       --"Mage Armor"
  SMARTBUFF_MOLTENARMOR         = GetSpellInfo(30482);      --"Molten Armor"
  -- Shields
  SMARTBUFF_MANASHIELD          = GetSpellInfo(1463);       --"Mana Shield"
  SMARTBUFF_ICEBARRIER          = GetSpellInfo(11426);      --"Ice Barrier"
  -- wards
  SMARTBUFF_FIREWARD            = GetSpellInfo(543);        --"Fire Ward"
  SMARTBUFF_FROSTWARD           = GetSpellInfo(6143);       --"Frost Ward"
  -- other
  SMARTBUFF_AMPLIFYMAGIC        = GetSpellInfo(1008);       --"Amplify Magic"
  SMARTBUFF_DAMPENMAGIC         = GetSpellInfo(604);        --"Dampen Magic"
  SMARTBUFF_SUMMONWATERELE      = GetSpellInfo(31687);      --"Summon Water Elemental"
  SMARTBUFF_COMBUSTION          = GetSpellInfo(11129);      --"Combustion"
  SMARTBUFF_ARCANEPOWER         = GetSpellInfo(12042);      --"Arcane Power"
  SMARTBUFF_PRESENCEOFMIND      = GetSpellInfo(12043);      --"Presence of Mind"
  SMARTBUFF_ICYVEINS            = GetSpellInfo(12472);      --"Icy Veins"
  -- food and drink
  SMARTBUFF_CONJFOOD            = GetSpellInfo(587);        --"Conjure Food"
  SMARTBUFF_CONJWATER           = GetSpellInfo(5504);       --"Conjure Water"

  -- Seasons of Discovery
  SMARTBUFF_ARCANESURGE_SOD     = GetSpellInfo(425124);     --"Arcane Surge"

  -- Conjure Mana Gems (Classic/TBC)
  SMARTBUFF_CREATEMGEM_AGATE    = GetSpellInfo(759);        --"Conjure Mana Agate"
  SMARTBUFF_CREATEMGEM_CITRINE  = GetSpellInfo(10053);      --"Conjure Mana Citrine"
  SMARTBUFF_CREATEMGEM_JADE     = GetSpellInfo(3552);       --"Conjure Mana Jade"
  SMARTBUFF_CREATEMGEM_RUBY     = GetSpellInfo(10054);      --"Conjure Mana Ruby"
  SMARTBUFF_CREATEMGEM_EMERALD  = GetSpellInfo(27101);      --"Conjure Mana Emerald"

  -- Mage buff links
  S.ChainMageArmor = { SMARTBUFF_ICEARMOR, SMARTBUFF_FROSTARMOR, SMARTBUFF_MAGEARMOR, SMARTBUFF_MOLTENARMOR };
  S.ChainMageBuffs = { SMARTBUFF_AI, SMARTBUFF_AB };


  -- Druid ------------------------------------------------------------------------
  -- buffs
  SMARTBUFF_MOTW                = GetSpellInfo(1126);       --"Mark of the Wild"
  SMARTBUFF_GOTW                = GetSpellInfo(21849);      --"Gift of the Wild"
  SMARTBUFF_THORNS              = GetSpellInfo(467);        --"Thorns"
  SMARTBUFF_BARKSKIN            = GetSpellInfo(22812);      --"Barkskin"
  SMARTBUFF_NATURESGRASP        = GetSpellInfo(16689);      --"Nature's Grasp"
  -- forms
  SMARTBUFF_DRUID_CAT           = GetSpellInfo(768);        --"Cat Form"
  SMARTBUFF_DRUID_TREE          = GetSpellInfo(33891);      --"Incarnation: Tree of Life"
  SMARTBUFF_DRUID_MOONKIN       = GetSpellInfo(24858);      --"Moonkin Form"
  SMARTBUFF_DRUID_BEAR          = GetSpellInfo(5487);       --"Bear Form"
  SMARTBUFF_DRUID_DIREBEAR      = GetSpellInfo(9634);       --"Dire Bear Form"
  -- track humanoids
  SMARTBUFF_DRUID_TRACK         = GetSpellInfo(5225);       --"Track Humanoids"
  -- other
  SMARTBUFF_OMENOFCLARITY       = GetSpellInfo(16864);      --"Omen of Clarity"

  -- Seasons of Discovery
  SMARTBUFF_SAVAGEROAR_SOD      = GetSpellInfo(407988);     --"SOD: Savage Roar" (cat form, 9s buff)

  S.ChainDruidBuffs = { SMARTBUFF_MOTW, SMARTBUFF_GOTW }; 


  -- Priest -----------------------------------------------------------------------
  -- buffs
  SMARTBUFF_PWFORTITUDE         = GetSpellInfo(1243);       --"Power Word: Fortitude"
  SMARTBUFF_PRAYERFORTITUDE     = GetSpellInfo(21562);      --"Prayer of Fortitude"
  SMARTBUFF_DIVINESPIRIT        = GetSpellInfo(14752);      --"Divine Spirit"
  SMARTBUFF_PRAYERSPIRIT        = GetSpellInfo(27681);      --"Prayer of Spirit"
  SMARTBUFF_SHADOWPROT          = GetSpellInfo(976);        --"Shadow Protection"
  SMARTBUFF_PRAYERSHADOWPROT    = GetSpellInfo(27683);      --"Prayer of Shadow Protection"
  SMARTBUFF_INNERFOCUS          = GetSpellInfo(14751);      --"Inner Focus"
  SMARTBUFF_INNERFIRE           = GetSpellInfo(588);        --"Inner Fire"
  SMARTBUFF_FEARWARD            = GetSpellInfo(6346);       --"Fear Ward"
  -- forms
  SMARTBUFF_SHADOWFORM          = GetSpellInfo(15473);      --"Shadowform"
  -- Shields
  SMARTBUFF_PWSHIELD            = GetSpellInfo(17);         --"Power Word: Shield"
  -- other
  SMARTBUFF_ELUNESGRACE         = GetSpellInfo(2651);       --"Elune's Grace"
  SMARTBUFF_FEEDBACK            = GetSpellInfo(13896);      --"Feedback"
  SMARTBUFF_SHADOWGUARD         = GetSpellInfo(18137);      --"Shadowguard"
  SMARTBUFF_TOUCHOFWEAKNESS     = GetSpellInfo(2652);       --"Touch of Weakness"
  SMARTBUFF_RENEW               = GetSpellInfo(139);        --"Renew"
  SMARTBUFF_VAMPIRICEMB         = GetSpellInfo(15286);      --"Vampiric Embrace"  
  -- Priest buff links
  S.LinkPriestSpirit            = { SMARTBUFF_DIVINESPIRIT, SMARTBUFF_PRAYERSPIRIT };
  S.LinkPriestShadow            = { SMARTBUFF_SHADOWPROT, SMARTBUFF_PRAYERSHADOWPROT };
  -- Priest chains (single -> group) for reagent-saving logic
  S.ChainPriestFort             = { SMARTBUFF_PWFORTITUDE, SMARTBUFF_PRAYERFORTITUDE };
  S.ChainPriestSpirit           = { SMARTBUFF_DIVINESPIRIT, SMARTBUFF_PRAYERSPIRIT };
  S.ChainPriestShadow           = { SMARTBUFF_SHADOWPROT, SMARTBUFF_PRAYERSHADOWPROT };

  
  -- Warrior -----------------------------------------------------------------------
  -- shouts
  SMARTBUFF_BATTLESHOUT         = GetSpellInfo(6673);       --"Battle Shout"
  SMARTBUFF_COMMANDINGSHOUT     = GetSpellInfo(469);        --"Commanding Shout"
  -- stances
  SMARTBUFF_BATSTANCE           = GetSpellInfo(2457);       --"Battle Stance"
  SMARTBUFF_DEFSTANCE           = GetSpellInfo(71);         --"Defensive Stance"
  SMARTBUFF_BESSTANCE           = GetSpellInfo(2458);       --"Beserker Stance"
  -- other
  SMARTBUFF_BERSERKERRAGE       = GetSpellInfo(18499);      --"Berserker Rage"
  SMARTBUFF_BLOODRAGE           = GetSpellInfo(2687);       --"Bloodrage"
  SMARTBUFF_RAMPAGE             = GetSpellInfo(29801);      --"Rampage"
  SMARTBUFF_SHIELDBLOCK         = GetSpellInfo(2565);       --"Shield Block"

  -- Seasons of Discovery
  SMARTBUFF_GLADIATORSTANCE_SOD = GetSpellInfo(412513);    --"SOD: Gladiator Stance"

  -- Warrior buff links
  S.ChainWarriorStance = { SMARTBUFF_BATSTANCE, SMARTBUFF_DEFSTANCE, SMARTBUFF_BESSTANCE, SMARTBUFF_GLADIATORSTANCE_SOD };
  S.ChainWarriorShout  = { SMARTBUFF_BATTLESHOUT, SMARTBUFF_COMMANDINGSHOUT };
  
  
  -- Shaman ----------------------------------------------------------------------
  -- shields (33736 = TBC Water Shield, 52127 = WotLK+ Water Shield)
  SMARTBUFF_LIGHTNINGSHIELD = GetSpellInfo(324);   --"Lightning Shield"
  SMARTBUFF_WATERSHIELD     = GetSpellInfo(33736) or GetSpellInfo(52127); --"Water Shield" (TBC Anniversary / WotLK+)
  SMARTBUFF_EARTHSHIELD     = GetSpellInfo(974);   --"Earth Shield"
  -- weapons
  SMARTBUFF_ROCKBITERW      = GetSpellInfo(8017);  --"Rockbiter Weapon"
  SMARTBUFF_FROSTBRANDW     = GetSpellInfo(8033);  --"Frostbrand Weapon"
  SMARTBUFF_FLAMETONGUEW    = GetSpellInfo(8024);  --"Flametongue Weapon"
  SMARTBUFF_WINDFURYW       = GetSpellInfo(8232);  --"Windfury Weapon"
  -- buffs
  SMARTBUFF_WATERBREATHING  = GetSpellInfo(131);   --"Water Breathing"
  SMARTBUFF_WATERWALKING    = GetSpellInfo(546);   --"Water Walking"

  -- Seasons of Discovery
  SMARTBUFF_WATERSHIELD_SOD = GetSpellInfo(408510); --"Water Shield"

  -- Shaman chained (include SoD Water Shield when present)
  S.ChainShamanShield = { SMARTBUFF_LIGHTNINGSHIELD, SMARTBUFF_WATERSHIELD, SMARTBUFF_WATERSHIELD_SOD, SMARTBUFF_EARTHSHIELD };
  
  -- Hunter ----------------------------------------------------------------------
  SMARTBUFF_TRUESHOTAURA    = GetSpellInfo(19506); --"Trueshot Aura"
  SMARTBUFF_RAPIDFIRE       = GetSpellInfo(3045);  --"Rapid Fire"
  SMARTBUFF_CALLPET1         = GetSpellInfo(883);  --"Call Pet 1"
  SMARTBUFF_REVIVEPET       = GetSpellInfo(982);   --"Revive Pet" (Classic)
  SMARTBUFF_AOTH            = GetSpellInfo(13165); --"Aspect of the Hawk"
  SMARTBUFF_AOTM            = GetSpellInfo(13163); --"Aspect of the Monkey"
  SMARTBUFF_AOTW            = GetSpellInfo(20043); --"Aspect of the Wild"
  SMARTBUFF_AOTB            = GetSpellInfo(13161); --"Aspect of the Beast"
  SMARTBUFF_AOTC            = GetSpellInfo(5118);  --"Aspect of the Cheetah"
  SMARTBUFF_AOTP            = GetSpellInfo(13159); --"Aspect of the Pack"
  SMARTBUFF_AOTV            = GetSpellInfo(34074); --"Aspect of the Viper"

  -- SOD Runes
  SMARTBUFF_HEARTLION       = GetSpellInfo(409580); --"Heart of the Lion"

  -- Hunter chained
  S.ChainAspects  = { SMARTBUFF_AOTH, SMARTBUFF_AOTM, SMARTBUFF_AOTW, SMARTBUFF_AOTB, SMARTBUFF_AOTC, SMARTBUFF_AOTP, SMARTBUFF_AOTV, SMARTBUFF_HEARTLION };

  -- warlock --------------------------------------------------------------------  
  -- armor
  SMARTBUFF_DEMONSKIN           = GetSpellInfo(687);            --"Demon Armor"
  SMARTBUFF_DEMONARMOR          = GetSpellInfo(706);            --"Demon Armor"
  SMARTBUFF_FELARMOR            = GetSpellInfo(28176);          --"Fel Armor"  
  -- pets
  SMARTBUFF_SUMMONINFERNAL	    = GetSpellInfo(1122);           --"Summon Inferno"
  SMARTBUFF_SUMMONFELHUNTER	    = GetSpellInfo(691);            --"Summon Fellhunter"
  SMARTBUFF_SUMMONFELGUARD	    = GetSpellInfo(30146);          --"Summon Felguard"
  SMARTBUFF_SUMMONIMP	          = GetSpellInfo(688);            --"Summon Imp"
  SMARTBUFF_SUMMONSUCCUBUS	    = GetSpellInfo(712);            --"Summon Succubus"
  SMARTBUFF_SUMMONINCUBUS	      = GetSpellInfo(713);            --"Summon Incubus"
  SMARTBUFF_SUMMONVOIDWALKER    = GetSpellInfo(697);            --"Summon Voidwalker"
  -- buffs
  SMARTBUFF_UNENDINGBREATH      = GetSpellInfo(5697);           --"Unending Breath"
  -- create stones
  SMARTBUFF_CREATEHS            = GetSpellInfo(6201);           --"Create Healthstone"
  SMARTBUFF_CREATESOULS         = GetSpellInfo(693);            --"Create Soulstone"
  SMARTBUFF_CREATESPELLS        = GetSpellInfo(2362);           --"Create Spellstone"
  SMARTBUFF_CREATEFIRES         = GetSpellInfo(6366);           --"Create Firestone"  
  -- other
  SMARTBUFF_LOCKLESSERINVIS     = GetSpellInfo(6512);           --"Detect Lesser Invisibility"
  SMARTBUFF_LOCKINVISIBILITY    = GetSpellInfo(132);            --"Detect Invisibility"
  SMARTBUFF_LOCKSENSEDEMONS     = GetSpellInfo(5500);           --"Sense Demons"
  SMARTBUFF_SOULLINK            = GetSpellInfo(19028);          --"Soul Link"
  SMARTBUFF_GRIMOIRESYNERGY     = GetSpellInfo(426301);         --"Grimoire of Synergy" (SOD)

  -- Rogue --------------------------------------------------------------------
  SMARTBUFF_STEALTH             = GetSpellInfo(1784);           --"Stealth"
  SMARTBUFF_BLADEFLURRY         = GetSpellInfo(13877);          --"Blade Flurry"
  SMARTBUFF_SAD                 = GetSpellInfo(5171);           --"Slice and Dice"
  SMARTBUFF_EVASION             = GetSpellInfo(5277);           --"Evasion"
  -- Poisons
  SMARTBUFF_WOUNDPOISON         = GetSpellInfo(8679);           --"Wound Poison"
  SMARTBUFF_CRIPPLINGPOISON     = GetSpellInfo(3408);           --"Crippling Poison"
  SMARTBUFF_DEADLYPOISON        = GetSpellInfo(2823);           --"Deadly Poison"
  SMARTBUFF_NUMBINGPOISON       = GetSpellInfo(5761);           --"Numbing Poison"


  -- Tracking
  SMARTBUFF_FINDMINERALS    = GetSpellInfo(2580);  --"Find Minerals"
  SMARTBUFF_FINDHERBS       = GetSpellInfo(2383);  --"Find Herbs"
  SMARTBUFF_FINDTREASURE    = GetSpellInfo(2481);  --"Find Treasure"
  SMARTBUFF_TRACKHUMANOIDS  = GetSpellInfo(19883); --"Track Humanoids"
  SMARTBUFF_DTRACKHUMANOIDS = GetSpellInfo(5225);  --"Druid Track Humanoids"
  SMARTBUFF_TRACKBEASTS     = GetSpellInfo(1494);  --"Track Beasts"
  SMARTBUFF_TRACKUNDEAD     = GetSpellInfo(19884); --"Track Undead"
  SMARTBUFF_TRACKHIDDEN     = GetSpellInfo(19885); --"Track Hidden"
  SMARTBUFF_TRACKELEMENTALS = GetSpellInfo(19880); --"Track Elementals"
  SMARTBUFF_TRACKDEMONS     = GetSpellInfo(19878); --"Track Demons"
  SMARTBUFF_TRACKGIANTS     = GetSpellInfo(19882); --"Track Giants"
  SMARTBUFF_TRACKDRAGONKIN  = GetSpellInfo(19879); --"Track Dragonkin"

  -- Racial
  SMARTBUFF_STONEFORM       = GetSpellInfo(20594); --"Stoneform"
  SMARTBUFF_BLOODFURY       = GetSpellInfo(20572); --"Blood Fury" 33697, 33702
  SMARTBUFF_BERSERKING      = GetSpellInfo(26297); --"Berserking"
  SMARTBUFF_WOTFORSAKEN     = GetSpellInfo(7744);  --"Will of the Forsaken"
  SMARTBUFF_WarStomp        = GetSpellInfo(20549); --"War Stomp"

  -- Food
  SMARTBUFF_FOOD_AURA       = GetSpellInfo(19705);  --"Well Fed"
  SMARTBUFF_FOOD_SPELL      = GetSpellInfo(433);    --"Food"
  SMARTBUFF_DRINK_SPELL     = GetSpellInfo(430);    --"Drink"

  -- Misc
  SMARTBUFF_KIRUSSOV        = GetSpellInfo(46302);  --"K'iru's Song of Victory" (TBC)
  SMARTBUFF_FISHING         = GetSpellInfo(7620);   --"Fishing"

  -- Scroll buffs
  SMARTBUFF_SBAGILITY       = GetSpellInfo(8115);   --"Scroll buff: Agility"
  SMARTBUFF_SBINTELLECT     = GetSpellInfo(8096);   --"Scroll buff: Intellect"
  SMARTBUFF_SBSTAMINA       = GetSpellInfo(8099);   --"Scroll buff: Stamina"
  SMARTBUFF_SBSPIRIT        = GetSpellInfo(8112);   --"Scroll buff: Spirit"
  SMARTBUFF_SBSTRENGTH      = GetSpellInfo(8118);   --"Scroll buff: Strength"

  -- Flasks & Elixirs (TBC only)
  SMARTBUFF_BFLASKTBC1      = GetSpellInfo(28520);  --"Flask of Relentless Assault"
  SMARTBUFF_BFLASKTBC2      = GetSpellInfo(28540);  --"Flask of Pure Death"
  SMARTBUFF_BFLASKTBC3      = GetSpellInfo(28518);  --"Flask of Fortification"
  SMARTBUFF_BFLASKTBC4      = GetSpellInfo(28521);  --"Flask of Blinding Light"
  SMARTBUFF_BFLASKTBC5      = GetSpellInfo(28519);  --"Flask of Mighty Restoration"
  SMARTBUFF_BFLASKTBC6      = GetSpellInfo(42735);  --"Chromatic Wonder"
  SMARTBUFF_BFLASKCLASSIC1  = GetSpellInfo(17626);  --"Flask of the Titans"
  SMARTBUFF_BFLASKCLASSIC2  = GetSpellInfo(17627);  --"Distilled Wisdom"
  SMARTBUFF_BFLASKCLASSIC3  = GetSpellInfo(17628);  --"Supreme Power"
  SMARTBUFF_BFLASKCLASSIC4  = GetSpellInfo(17629);  --"Chromatic Resistance"
  SMARTBUFF_BFLASKUNSTABLE1 = GetSpellInfo(40572);  --"Unstable Flask of the Beast"
  SMARTBUFF_BFLASKUNSTABLE2 = GetSpellInfo(40567);  --"Unstable Flask of the Bandit"
  SMARTBUFF_BFLASKUNSTABLE3 = GetSpellInfo(40568);  --"Unstable Flask of the Elder"
  SMARTBUFF_BFLASKUNSTABLE4 = GetSpellInfo(40573);  --"Unstable Flask of the Physician"
  SMARTBUFF_BFLASKUNSTABLE5 = GetSpellInfo(40575);  --"Unstable Flask of the Soldier"
  SMARTBUFF_BFLASKUNSTABLE6 = GetSpellInfo(40576);  --"Unstable Flask of the Sorcerer"
  SMARTBUFF_BFLASKSHATTRATH1 = GetSpellInfo(41609); --"Fortification of Shattrath"
  SMARTBUFF_BFLASKSHATTRATH2 = GetSpellInfo(41610); --"Mighty Restoration of Shattrath"
  SMARTBUFF_BFLASKSHATTRATH3 = GetSpellInfo(41608); --"Relentless Assault of Shattrath"
  SMARTBUFF_BFLASKSHATTRATH4 = GetSpellInfo(41611); --"Supreme Power of Shattrath"
  SMARTBUFF_BFLASKSHATTRATH5 = GetSpellInfo(46837); --"Pure Death of Shattrath"
  SMARTBUFF_BFLASKSHATTRATH6 = GetSpellInfo(46839); --"Blinding Light of Shattrath"

  S.LinkFlaskTBC = {
    SMARTBUFF_BFLASKTBC1, SMARTBUFF_BFLASKTBC2, SMARTBUFF_BFLASKTBC3, SMARTBUFF_BFLASKTBC4, SMARTBUFF_BFLASKTBC5, SMARTBUFF_BFLASKTBC6,
    SMARTBUFF_BFLASKCLASSIC1, SMARTBUFF_BFLASKCLASSIC2, SMARTBUFF_BFLASKCLASSIC3, SMARTBUFF_BFLASKCLASSIC4,
    SMARTBUFF_BFLASKUNSTABLE1, SMARTBUFF_BFLASKUNSTABLE2, SMARTBUFF_BFLASKUNSTABLE3, SMARTBUFF_BFLASKUNSTABLE4, SMARTBUFF_BFLASKUNSTABLE5, SMARTBUFF_BFLASKUNSTABLE6,
    SMARTBUFF_BFLASKSHATTRATH1, SMARTBUFF_BFLASKSHATTRATH2, SMARTBUFF_BFLASKSHATTRATH3, SMARTBUFF_BFLASKSHATTRATH4, SMARTBUFF_BFLASKSHATTRATH5, SMARTBUFF_BFLASKSHATTRATH6,
  };

  SMARTBUFF_BELIXIRTBC1     = GetSpellInfo(54494);  --"Major Agility"
  SMARTBUFF_BELIXIRTBC2     = GetSpellInfo(33726);  --"Mastery"
  SMARTBUFF_BELIXIRTBC3     = GetSpellInfo(28491);  --"Healing Power"
  SMARTBUFF_BELIXIRTBC4     = GetSpellInfo(28502);  --"Major Defense"
  SMARTBUFF_BELIXIRTBC5     = GetSpellInfo(28490);  --"Major Strength"
  SMARTBUFF_BELIXIRTBC6     = GetSpellInfo(39625);  --"Major Fortitude"
  SMARTBUFF_BELIXIRTBC7     = GetSpellInfo(28509);  --"Major Mageblood"
  SMARTBUFF_BELIXIRTBC8     = GetSpellInfo(39627);  --"Draenic Wisdom"
  SMARTBUFF_BELIXIRTBC9     = GetSpellInfo(54452);  --"Adept's Elixir"
  SMARTBUFF_BELIXIRTBC10    = GetSpellInfo(28577) or GetSpellInfo(33763); --"Empowerment" (TBC Elixir of Empowerment 22848)
  SMARTBUFF_BELIXIRTBC11    = GetSpellInfo(33720);  --"Onslaught Elixir"
  SMARTBUFF_BELIXIRTBC12    = GetSpellInfo(28503);  --"Major Shadow Power"
  SMARTBUFF_BELIXIRTBC13    = GetSpellInfo(39628);  --"Ironskin"
  SMARTBUFF_BELIXIRTBC14    = GetSpellInfo(39626);  --"Earthen Elixir"
  SMARTBUFF_BELIXIRTBC15    = GetSpellInfo(28493);  --"Major Frost Power"
  SMARTBUFF_BELIXIRTBC16    = GetSpellInfo(38954);  --"Fel Strength Elixir"
  SMARTBUFF_BELIXIRTBC17    = GetSpellInfo(28501);  --"Major Firepower"

  -- Classic elixir buffs (used by SMARTBUFF_POTION)
  SMARTBUFF_BELIXIR1        = GetSpellInfo(11349);  --"Agility" (Elixir of Agility 8949)
  SMARTBUFF_BELIXIR15       = GetSpellInfo(11467);  --"Greater Agility" (Elixir of Greater Agility 9187)
  SMARTBUFF_BELIXIRGIANTS   = GetSpellInfo(11405);  --"Elixir of the Giants" (9206)
  SMARTBUFF_BELIXIRMONGOOSE = GetSpellInfo(17538);  --"Elixir of the Mongoose" (13452)
  SMARTBUFF_BELIXIRGREATERARCANE = GetSpellInfo(17539); --"Greater Arcane Elixir" (13454)
  SMARTBUFF_BELIXIRBRUTEFORCE    = GetSpellInfo(17537); --"Elixir of Brute Force" (13453)
  SMARTBUFF_BELIXIRSUPDEF        = GetSpellInfo(11348); --"Greater Armor" / Elixir of Superior Defense (13445)
  SMARTBUFF_BELIXIRSAGES         = GetSpellInfo(17535); --"Elixir of the Sages" (13447)
  SMARTBUFF_BMAGEBLOODPOTION     = GetSpellInfo(24363); --"Mana Regeneration" / Mageblood Potion (20007)
  SMARTBUFF_BMAJORTROLLBLOOD     = GetSpellInfo(24361); --"Regeneration" / Major Troll's Blood Potion (20004)
  SMARTBUFF_BBLOODBERRYELIXIR    = GetSpellInfo(45373); --"Bloodberry" (34537)
  SMARTBUFF_BSTORMCHOPS          = GetSpellInfo(43730); --"Electrified" / Stormchops (33866)

  -- Buff map (Classic/TBC only)
  S.LinkStats = { SMARTBUFF_BOK, SMARTBUFF_GBOK, SMARTBUFF_MOTW, SMARTBUFF_GOTW };
  S.LinkSta   = { SMARTBUFF_PWFORTITUDE, SMARTBUFF_PRAYERFORTITUDE, SMARTBUFF_COMMANDINGSHOUT };
  S.LinkAp    = { SMARTBUFF_BATTLESHOUT, SMARTBUFF_TRUESHOTAURA };
  S.LinkMa    = { SMARTBUFF_BOM, SMARTBUFF_HOL };
  S.LinkInt   = { SMARTBUFF_AI, SMARTBUFF_AB };
  --SMARTBUFF_AddMsgD("Spell IDs initialized");
end


function SMARTBUFF_InitSpellList()

  if (SMARTBUFF_PLAYERCLASS == nil) then return; end

  -- Paladin
  if (SMARTBUFF_PLAYERCLASS == "PALADIN") then  
    if SMARTBUFF_CLIENTTBCC then
        SMARTBUFF_BUFFLIST = {
          -- blessings.
          {SMARTBUFF_GBOM, 30, SMARTBUFF_CONST_GROUP, {52, 60, 70}, nil, S.LinkMa},
          {SMARTBUFF_GBOK, 30, SMARTBUFF_CONST_GROUP, {52, 60, 70}, nil, S.LinkStats},
          {SMARTBUFF_GBOW, 30, SMARTBUFF_CONST_GROUP, {52, 60, 70}, nil, S.LinkInt},
          {SMARTBUFF_GBOS, 30, SMARTBUFF_CONST_GROUP, {60}, nil, S.ChainPaladinBlessing},
          {SMARTBUFF_GBOSAL, 30, SMARTBUFF_CONST_GROUP, {60}, nil, S.ChainPaladinBlessing},
          {SMARTBUFF_GBOL, 30, SMARTBUFF_CONST_GROUP, {60, 69}, nil, S.ChainPaladinBlessing},
          {SMARTBUFF_BOM, 10, SMARTBUFF_CONST_GROUP, {4, 12, 22, 32, 42, 52, 60, 70}, nil, S.LinkMa},
          {SMARTBUFF_BOK, 10, SMARTBUFF_CONST_GROUP, {4, 12, 22, 32, 42, 52, 60, 70}, nil, S.LinkStats},
          {SMARTBUFF_BOW, 10, SMARTBUFF_CONST_GROUP, {4, 12, 22, 32, 42, 52, 60, 70}, nil, S.LinkInt},
          {SMARTBUFF_BOS, 10, SMARTBUFF_CONST_GROUP, {26, 36, 46, 56, 66}, nil, S.ChainPaladinBlessing},
		      {SMARTBUFF_BOL, 10, SMARTBUFF_CONST_GROUP, {40,50,60,69}, nil, S.ChainPaladinBlessing},
          {SMARTBUFF_BOSAL, 10, SMARTBUFF_CONST_GROUP, {60}, nil, S.ChainPaladinBlessing},
          -- hands
          {SMARTBUFF_HOF, 0.1, SMARTBUFF_CONST_GROUP, {26}, "WARRIOR;DRUID;SHAMAN;HUNTER;ROGUE;MAGE;PRIEST;PALADIN;WARLOCK;HPET;WPET", S.ChainPaladinHand},
          {SMARTBUFF_HOP, 0.1, SMARTBUFF_CONST_GROUP, {10, 24, 38}, "WARRIOR;DRUID;SHAMAN;HUNTER;ROGUE;MAGE;PRIEST;PALADIN;WARLOCK;HPET;WPET", S.ChainPaladinHand},
          {SMARTBUFF_HOSAL, 0.1, SMARTBUFF_CONST_GROUP, {26}, "WARRIOR;DRUID;SHAMAN;HUNTER;ROGUE;MAGE;PRIEST;PALADIN;WARLOCK;HPET;WPET", S.ChainPaladinHand},
          {SMARTBUFF_HOSAC, 0.1, SMARTBUFF_CONST_GROUP, {46}, "WARRIOR;DRUID;SHAMAN;HUNTER;ROGUE;MAGE;PRIEST;PALADIN;WARLOCK;HPET;WPET", S.ChainPaladinHand},
          -- seals
          {SMARTBUFF_SOCOMMAND, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},
          {SMARTBUFF_SOVENGEANCE, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},
          {SMARTBUFF_SOJUSTICE, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},
          {SMARTBUFF_SORIGHTEOUSNESS, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},
          {SMARTBUFF_SOWISDOM, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},
          {SMARTBUFF_SOLIGHT, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},
          {SMARTBUFF_SEALOFBLOOD, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},
          {SMARTBUFF_SEALCRUSADER, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},
          -- auras
          {SMARTBUFF_CRUSADERAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura},
          {SMARTBUFF_DEVOTIONAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura},
          {SMARTBUFF_RETRIBUTIONAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura},
          {SMARTBUFF_FIREAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura},
          {SMARTBUFF_FROSTAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura},
          {SMARTBUFF_SHADOWAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura},
          -- other
          {SMARTBUFF_RIGHTEOUSFURY, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_HOLYSHIELD, 0.17, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_AVENGINGWARTH, 180, SMARTBUFF_CONST_SELF},
        };
	else
	    -- assume classic era or sod.
        SMARTBUFF_BUFFLIST = {
          -- blessings.
          {SMARTBUFF_GBOM, 15, SMARTBUFF_CONST_GROUP, {52, 60}, nil, S.LinkMa},
          {SMARTBUFF_GBOK, 15, SMARTBUFF_CONST_GROUP, {52, 60}, nil, S.LinkStats},
          {SMARTBUFF_GBOW, 15, SMARTBUFF_CONST_GROUP, {52, 60}, nil, S.LinkInt},
          {SMARTBUFF_GBOS, 15, SMARTBUFF_CONST_GROUP, {60}, nil, S.ChainPaladinBlessing},
          {SMARTBUFF_BOM, 5, SMARTBUFF_CONST_GROUP, {4, 12, 22, 32, 42, 52, 60}, nil, S.LinkMa},
          {SMARTBUFF_BOK, 5, SMARTBUFF_CONST_GROUP, {20}, nil, S.LinkStats},
          {SMARTBUFF_BOW, 5, SMARTBUFF_CONST_GROUP, {14, 24, 34, 44, 54, 60}, nil, S.LinkInt},
          {SMARTBUFF_BOS, 5, SMARTBUFF_CONST_GROUP, {26, 36, 46, 56}, nil, S.ChainPaladinBlessing},
 		      {SMARTBUFF_HOL, 2, SMARTBUFF_CONST_GROUP, {1}, nil, S.LinkMa},
		      {SMARTBUFF_BOL, 5, SMARTBUFF_CONST_GROUP, {40,50,60}, nil, S.ChainPaladinBlessing},
          -- hands
          {SMARTBUFF_HOF, 0.1, SMARTBUFF_CONST_GROUP, {26}, "WARRIOR;DRUID;SHAMAN;HUNTER;ROGUE;MAGE;PRIEST;PALADIN;WARLOCK;HPET;WPET", S.ChainPaladinHand},
          {SMARTBUFF_HOP, 0.1, SMARTBUFF_CONST_GROUP, {10, 24, 38}, "WARRIOR;DRUID;SHAMAN;HUNTER;ROGUE;MAGE;PRIEST;PALADIN;WARLOCK;HPET;WPET", S.ChainPaladinHand},
          {SMARTBUFF_HOSAL, 0.1, SMARTBUFF_CONST_GROUP, {26}, "WARRIOR;DRUID;SHAMAN;HUNTER;ROGUE;MAGE;PRIEST;PALADIN;WARLOCK;HPET;WPET", S.ChainPaladinHand},
          {SMARTBUFF_HOSAC, 0.1, SMARTBUFF_CONST_GROUP, {46}, "WARRIOR;DRUID;SHAMAN;HUNTER;ROGUE;MAGE;PRIEST;PALADIN;WARLOCK;HPET;WPET", S.ChainPaladinHand},
          -- seals
          {SMARTBUFF_SOCOMMAND, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},     
          {SMARTBUFF_SOJUSTICE, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},     
          {SMARTBUFF_SORIGHTEOUSNESS, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},     
          {SMARTBUFF_SOWISDOM, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},   
          {SMARTBUFF_SOLIGHT, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal}, 
          {SMARTBUFF_SOMARTYRDOM, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinSeal},     -- SO
          -- auras
          {SMARTBUFF_CRUSADERAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura},
          {SMARTBUFF_DEVOTIONAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura},
          {SMARTBUFF_RETRIBUTIONAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura},
          {SMARTBUFF_FIREAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura}, 
	        {SMARTBUFF_FROSTAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura}, 
	        {SMARTBUFF_SHADOWAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura},
          {SMARTBUFF_SANCTITYAURA, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainPaladinAura},
          -- other
          {SMARTBUFF_RIGHTEOUSFURY, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_HOLYSHIELD, 0.17, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_AVENGINGWARTH, 180, SMARTBUFF_CONST_SELF},
        };
	end
  end

  -- Mage
  if (SMARTBUFF_PLAYERCLASS == "MAGE") then
    if SMARTBUFF_CLIENTTBCC then
        SMARTBUFF_BUFFLIST = {
          -- buffs
          {SMARTBUFF_AI, 30, SMARTBUFF_CONST_GROUP, {1,14,28,42,56,70}, "WARRIOR;ROGUE;HPET;WPET", S.LinkInt, S.ChainMageBuffs},
          {SMARTBUFF_AB, 60, SMARTBUFF_CONST_GROUP, {56, 70}, "WARRIOR;ROGUE;HPET;WPET", S.LinkInt, S.ChainMageBuffs},
          -- Armor
          {SMARTBUFF_ICEARMOR, 60, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainMageArmor},
          {SMARTBUFF_FROSTARMOR, 60, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainMageArmor},
          {SMARTBUFF_MAGEARMOR, 60, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainMageArmor},
          {SMARTBUFF_MOLTENARMOR, 60, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainMageArmor},
          -- Shields
          {SMARTBUFF_MANASHIELD, 0.5, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_ICEBARRIER, 0.5, SMARTBUFF_CONST_SELF},
          -- Wards
          {SMARTBUFF_FIREWARD, 0.5, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_FROSTWARD, 0.5, SMARTBUFF_CONST_SELF},
          -- other
          {SMARTBUFF_AMPLIFYMAGIC, 10, SMARTBUFF_CONST_GROUP, {18,30,42,54,60}, "WARRIOR;ROGUE;HPET;WPET"},
          {SMARTBUFF_DAMPENMAGIC, 10, SMARTBUFF_CONST_GROUP, {12,24,36,48,60}, "WARRIOR;ROGUE;HPET;WPET"},
          {SMARTBUFF_SUMMONWATERELE, -1, SMARTBUFF_CONST_SELF, nil, S.CheckPet},
          {SMARTBUFF_COMBUSTION, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_ARCANEPOWER, 0.25, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_PRESENCEOFMIND, 0.165, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_ICYVEINS, 0.333, SMARTBUFF_CONST_SELF},
          -- food and drink
          {SMARTBUFF_CONJFOOD, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_CONJWATER, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_CREATEMGEM_AGATE, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_CREATEMGEM_CITRINE, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_CREATEMGEM_JADE, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_CREATEMGEM_RUBY, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_CREATEMGEM_EMERALD, -1, SMARTBUFF_CONST_SELF},
        };
	else
	    -- classic era or sod
        SMARTBUFF_BUFFLIST = {      
          -- buffs
          {SMARTBUFF_AI, 30, SMARTBUFF_CONST_GROUP, {1,14,28,42,56}, "WARRIOR;ROGUE;HPET;WPET", S.LinkInt, S.ChainMageBuffs},
          {SMARTBUFF_AB, 60, SMARTBUFF_CONST_GROUP, {56}, "WARRIOR;ROGUE;HPET;WPET", S.LinkInt, S.ChainMageBuffs},
          -- Armor
          {SMARTBUFF_ICEARMOR, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainMageArmor},
          {SMARTBUFF_FROSTARMOR, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainMageArmor},
          {SMARTBUFF_MAGEARMOR, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainMageArmor},
          {SMARTBUFF_MOLTENARMOR, 30, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainMageArmor},
          -- Shields
          {SMARTBUFF_MANASHIELD, 0.5, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_ICEBARRIER, 0.5, SMARTBUFF_CONST_SELF},
          -- Wards
          {SMARTBUFF_FIREWARD, 0.5, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_FROSTWARD, 0.5, SMARTBUFF_CONST_SELF},
          -- other
          {SMARTBUFF_AMPLIFYMAGIC, 10, SMARTBUFF_CONST_GROUP, {18,30,42,54}, "WARRIOR;ROGUE;HPET;WPET"},
          {SMARTBUFF_DAMPENMAGIC, 10, SMARTBUFF_CONST_GROUP, {12,24,36,48,60}, "WARRIOR;ROGUE;HPET;WPET"},
          {SMARTBUFF_ARCANEPOWER, 0.25, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_PRESENCEOFMIND, 0.165, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_ICYVEINS, 0.333, SMARTBUFF_CONST_SELF},
          -- food and drink
          {SMARTBUFF_CONJFOOD, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_CONJWATER, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_CREATEMGEM_AGATE, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_CREATEMGEM_CITRINE, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_CREATEMGEM_JADE, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_CREATEMGEM_RUBY, -1, SMARTBUFF_CONST_SELF},
          {SMARTBUFF_CREATEMGEM_EMERALD, -1, SMARTBUFF_CONST_SELF},
          -- SOD
		      {SMARTBUFF_ARCANESURGE_SOD, 2, SMARTBUFF_CONST_SELF},
        };
	end
  end

  -- Druid
  if (SMARTBUFF_PLAYERCLASS == "DRUID") then
    if SMARTBUFF_CLIENTTBCC then
      -- TBC (1-70)
      SMARTBUFF_BUFFLIST = {
      {SMARTBUFF_MOTW, 30, SMARTBUFF_CONST_GROUP, {1,10,20,30,40,50,60,70}, "HPET;WPET", S.ChainDruidBuffs, S.ChainDruidBuffs},
      {SMARTBUFF_GOTW, 60, SMARTBUFF_CONST_GROUP, {50,60,70}, "HPET;WPET", S.ChainDruidBuffs, S.ChainDruidBuffs},
      {SMARTBUFF_THORNS, 10, SMARTBUFF_CONST_GROUP, nil, "HPET;WPET"},
      {SMARTBUFF_BARKSKIN, 0.25, SMARTBUFF_CONST_FORCESELF},
	    {SMARTBUFF_NATURESGRASP, 0.25, SMARTBUFF_CONST_FORCESELF},
      {SMARTBUFF_DRUID_CAT, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_DRUID_TREE, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_DRUID_MOONKIN, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_DRUID_BEAR, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_DRUID_DIREBEAR, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_DRUID_TRACK, -1, SMARTBUFF_CONST_SELF, nil, SMARTBUFF_DRUID_CAT},
      {SMARTBUFF_OMENOFCLARITY, 10, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_SAVAGEROAR_SOD, 9, SMARTBUFF_CONST_SELF},
      };
    else
      -- Classic Era / Hardcore / SoD (1-60)
      SMARTBUFF_BUFFLIST = {
      {SMARTBUFF_MOTW, 30, SMARTBUFF_CONST_GROUP, {1,10,20,30,40,50,60}, "HPET;WPET", S.ChainDruidBuffs, S.ChainDruidBuffs},
      {SMARTBUFF_GOTW, 60, SMARTBUFF_CONST_GROUP, {50,60}, "HPET;WPET", S.ChainDruidBuffs, S.ChainDruidBuffs},
      {SMARTBUFF_THORNS, 10, SMARTBUFF_CONST_GROUP, nil, "HPET;WPET"},
      {SMARTBUFF_BARKSKIN, 0.25, SMARTBUFF_CONST_FORCESELF},
	    {SMARTBUFF_NATURESGRASP, 0.25, SMARTBUFF_CONST_FORCESELF},
      {SMARTBUFF_DRUID_CAT, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_DRUID_TREE, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_DRUID_MOONKIN, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_DRUID_BEAR, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_DRUID_DIREBEAR, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_DRUID_TRACK, -1, SMARTBUFF_CONST_SELF, nil, SMARTBUFF_DRUID_CAT},
      {SMARTBUFF_OMENOFCLARITY, 10, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_SAVAGEROAR_SOD, 9, SMARTBUFF_CONST_SELF},
      };
    end
  end

  -- Priest
  if (SMARTBUFF_PLAYERCLASS == "PRIEST") then
    if SMARTBUFF_CLIENTTBCC then
      -- TBC (1-70): rank level requirements per spell
      SMARTBUFF_BUFFLIST = {
	    -- Buffs
	    {SMARTBUFF_PWFORTITUDE, 30, SMARTBUFF_CONST_GROUP, {1, 12, 24, 36, 48, 60, 70}, "HPET;WPET", S.LinkSta, S.ChainPriestFort},
	    {SMARTBUFF_PRAYERFORTITUDE, 60, SMARTBUFF_CONST_GROUP, {48, 60, 70}, "HPET;WPET", S.LinkSta, S.ChainPriestFort},
	    {SMARTBUFF_DIVINESPIRIT, 30, SMARTBUFF_CONST_GROUP, {30, 40, 50, 60, 70}, "WARRIOR;ROGUE;HPET;WPET", S.LinkPriestSpirit, S.ChainPriestSpirit},
	    {SMARTBUFF_PRAYERSPIRIT, 60, SMARTBUFF_CONST_GROUP, {60, 70}, "WARRIOR;ROGUE;HPET;WPET", S.LinkPriestSpirit, S.ChainPriestSpirit},
	    {SMARTBUFF_SHADOWPROT, 30, SMARTBUFF_CONST_GROUP, {30, 42, 56, 68}, "HPET;WPET", S.LinkPriestShadow, S.ChainPriestShadow},
	    {SMARTBUFF_PRAYERSHADOWPROT, 60, SMARTBUFF_CONST_GROUP, {56, 70}, "HPET;WPET", S.LinkPriestShadow, S.ChainPriestShadow},
	    {SMARTBUFF_FEARWARD, 3, SMARTBUFF_CONST_GROUP, {54}, "HPET;WPET"},
      {SMARTBUFF_INNERFOCUS, -1, SMARTBUFF_CONST_SELF},
	    {SMARTBUFF_INNERFIRE, 30, SMARTBUFF_CONST_FORCESELF},
	    {SMARTBUFF_VAMPIRICEMB, 30, SMARTBUFF_CONST_SELF},
	    {SMARTBUFF_SHADOWFORM, -1, SMARTBUFF_CONST_FORCESELF},
      {SMARTBUFF_PWSHIELD, 0.5, SMARTBUFF_CONST_GROUP, {6, 12, 18, 24, 30, 36, 42, 48, 54, 60, 65, 70}, "MAGE;WARLOCK;ROGUE;PALADIN;WARRIOR;DRUID;HUNTER;SHAMAN;HPET;WPET"},
	    {SMARTBUFF_ELUNESGRACE, 0.25, SMARTBUFF_CONST_SELF},
	    {SMARTBUFF_FEEDBACK, 0.25, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_SHADOWGUARD, 10, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_TOUCHOFWEAKNESS, 10, SMARTBUFF_CONST_SELF},
      };
    else
      -- Classic Era / Hardcore / SoD (1-60): rank level requirements per spell
      SMARTBUFF_BUFFLIST = {
	    {SMARTBUFF_PWFORTITUDE, 30, SMARTBUFF_CONST_GROUP, {1, 12, 24, 36, 48, 60}, "HPET;WPET", S.LinkSta, S.ChainPriestFort},
	    {SMARTBUFF_PRAYERFORTITUDE, 60, SMARTBUFF_CONST_GROUP, {48, 60}, "HPET;WPET", S.LinkSta, S.ChainPriestFort},
	    {SMARTBUFF_DIVINESPIRIT, 30, SMARTBUFF_CONST_GROUP, {30, 40, 50, 60}, "WARRIOR;ROGUE;HPET;WPET", S.LinkPriestSpirit, S.ChainPriestSpirit},
	    {SMARTBUFF_PRAYERSPIRIT, 60, SMARTBUFF_CONST_GROUP, {60}, "WARRIOR;ROGUE;HPET;WPET", S.LinkPriestSpirit, S.ChainPriestSpirit},
	    {SMARTBUFF_SHADOWPROT, 30, SMARTBUFF_CONST_GROUP, {30, 42, 56}, "HPET;WPET", S.LinkPriestShadow, S.ChainPriestShadow},
	    {SMARTBUFF_PRAYERSHADOWPROT, 60, SMARTBUFF_CONST_GROUP, {56, 60}, "HPET;WPET", S.LinkPriestShadow, S.ChainPriestShadow},
	    {SMARTBUFF_FEARWARD, 3, SMARTBUFF_CONST_GROUP, {54}, "HPET;WPET"},
      {SMARTBUFF_INNERFOCUS, -1, SMARTBUFF_CONST_SELF},
	    {SMARTBUFF_INNERFIRE, 30, SMARTBUFF_CONST_FORCESELF},
	    {SMARTBUFF_VAMPIRICEMB, 30, SMARTBUFF_CONST_SELF},
	    {SMARTBUFF_SHADOWFORM, -1, SMARTBUFF_CONST_FORCESELF},
      {SMARTBUFF_PWSHIELD, 0.5, SMARTBUFF_CONST_GROUP, {6, 12, 18, 24, 30, 36, 42, 48, 54, 60}, "MAGE;WARLOCK;ROGUE;PALADIN;WARRIOR;DRUID;HUNTER;SHAMAN;HPET;WPET"},
	    {SMARTBUFF_ELUNESGRACE, 0.25, SMARTBUFF_CONST_SELF},
	    {SMARTBUFF_FEEDBACK, 0.25, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_SHADOWGUARD, 10, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_TOUCHOFWEAKNESS, 10, SMARTBUFF_CONST_SELF},
      };
    end
  end
    
  -- Warrior
  if (SMARTBUFF_PLAYERCLASS == "WARRIOR") then
    SMARTBUFF_BUFFLIST = {
      -- stances
      {SMARTBUFF_GLADIATORSTANCE_SOD, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainWarriorStance},
      {SMARTBUFF_BATSTANCE, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainWarriorStance},
      {SMARTBUFF_DEFSTANCE, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainWarriorStance},
      {SMARTBUFF_BESSTANCE, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainWarriorStance},
      -- shouts
      {SMARTBUFF_BATTLESHOUT, 2, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainWarriorShout},
      {SMARTBUFF_COMMANDINGSHOUT, 2, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainWarriorShout},
      -- other
      {SMARTBUFF_BERSERKERRAGE, 0.165, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_SHIELDBLOCK, 0.1666, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_BLOODRAGE, 0.165, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_RAMPAGE, 0.5, SMARTBUFF_CONST_SELF},
    };
  end

  -- Shaman
  if (SMARTBUFF_PLAYERCLASS == "SHAMAN") then
    if SMARTBUFF_CLIENTTBCC then
      -- TBC (1-70)
      SMARTBUFF_BUFFLIST = {
      {SMARTBUFF_LIGHTNINGSHIELD, 10, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainShamanShield},
      {SMARTBUFF_WATERSHIELD, 10, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainShamanShield},
      {SMARTBUFF_EARTHSHIELD, 10, SMARTBUFF_CONST_GROUP, {50,60,70}, "WARRIOR;DRUID;SHAMAN;HUNTER;ROGUE;MAGE;PRIEST;PALADIN;WARLOCK;HPET;WPET", nil, S.ChainShamanShield},
      {SMARTBUFF_WINDFURYW, 30, SMARTBUFF_CONST_WEAPON},
      {SMARTBUFF_FLAMETONGUEW, 30, SMARTBUFF_CONST_WEAPON},
      {SMARTBUFF_FROSTBRANDW, 30, SMARTBUFF_CONST_WEAPON},
      {SMARTBUFF_ROCKBITERW, 30, SMARTBUFF_CONST_WEAPON},
      {SMARTBUFF_WATERBREATHING, 10, SMARTBUFF_CONST_GROUP, {22}},
      {SMARTBUFF_WATERWALKING, 10, SMARTBUFF_CONST_GROUP, {28}},
	    {SMARTBUFF_WATERSHIELD_SOD, 10, SMARTBUFF_CONST_SELF},
      };
    else
      -- Classic Era / Hardcore / SoD (1-60)
      SMARTBUFF_BUFFLIST = {
      {SMARTBUFF_LIGHTNINGSHIELD, 10, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainShamanShield},
      {SMARTBUFF_WATERSHIELD, 10, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainShamanShield},
      {SMARTBUFF_WINDFURYW, 30, SMARTBUFF_CONST_WEAPON},
      {SMARTBUFF_FLAMETONGUEW, 30, SMARTBUFF_CONST_WEAPON},
      {SMARTBUFF_FROSTBRANDW, 30, SMARTBUFF_CONST_WEAPON},
      {SMARTBUFF_ROCKBITERW, 30, SMARTBUFF_CONST_WEAPON},
      {SMARTBUFF_WATERBREATHING, 10, SMARTBUFF_CONST_GROUP, {22}},
      {SMARTBUFF_WATERWALKING, 10, SMARTBUFF_CONST_GROUP, {28}},
	    {SMARTBUFF_WATERSHIELD_SOD, 10, SMARTBUFF_CONST_SELF},
      };
    end
  end

  -- Hunter
  if (SMARTBUFF_PLAYERCLASS == "HUNTER") then
    SMARTBUFF_BUFFLIST = {
      {SMARTBUFF_TRUESHOTAURA, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_RAPIDFIRE, 0.2, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_AOTH, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainAspects},
      {SMARTBUFF_AOTM, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainAspects},
      {SMARTBUFF_AOTV, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainAspects},
      {SMARTBUFF_AOTW, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainAspects},
      {SMARTBUFF_AOTB, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainAspects},
      {SMARTBUFF_AOTC, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainAspects},
      {SMARTBUFF_AOTP, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainAspects},
      {SMARTBUFF_HEARTLION, -1, SMARTBUFF_CONST_SELF, nil, nil, nil, S.ChainAspects},
      {SMARTBUFF_REVIVEPET, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_CALLPET1, -1, SMARTBUFF_CONST_SELF, nil, S.CheckPet},
    };
  end
    
  -- Warlock
  if (SMARTBUFF_PLAYERCLASS == "WARLOCK") then
    SMARTBUFF_BUFFLIST = {
      -- buffs
      {SMARTBUFF_DEMONARMOR, 30, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_DEMONSKIN, 30, SMARTBUFF_CONST_SELF},
	    {SMARTBUFF_FELARMOR, 30, SMARTBUFF_CONST_SELF},
	    {SMARTBUFF_SOULLINK, -1, SMARTBUFF_CONST_SELF},
	    {SMARTBUFF_LOCKSENSEDEMONS, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_UNENDINGBREATH, 10, SMARTBUFF_CONST_GROUP, {16}, "HPET;WPET"},
	    {SMARTBUFF_LOCKLESSERINVIS, 10, SMARTBUFF_CONST_GROUP, {26}, "HPET;WPET"},
	    {SMARTBUFF_LOCKINVISIBILITY, 10, SMARTBUFF_CONST_GROUP, {26}, "HPET;WPET"},
	    -- pets
	    {SMARTBUFF_SUMMONINFERNAL, -1, SMARTBUFF_CONST_SELF, nil, S.CheckPet},
      {SMARTBUFF_SUMMONFELHUNTER, -1, SMARTBUFF_CONST_SELF, nil, S.CheckPet},
      {SMARTBUFF_SUMMONFELGUARD, -1, SMARTBUFF_CONST_SELF, nil, S.CheckPet},
      {SMARTBUFF_SUMMONIMP, -1, SMARTBUFF_CONST_SELF, nil, S.CheckPet},
      {SMARTBUFF_SUMMONSUCCUBUS, -1, SMARTBUFF_CONST_SELF, nil, S.CheckPet},
      {SMARTBUFF_SUMMONINCUBUS, -1, SMARTBUFF_CONST_SELF, nil, S.CheckPet},
      {SMARTBUFF_SUMMONVOIDWALKER, -1, SMARTBUFF_CONST_SELF, nil, S.CheckPet},
      -- create stones
	    {SMARTBUFF_CREATEHS, -1, SMARTBUFF_CONST_SELF},
	    {SMARTBUFF_CREATESOULS, -1, SMARTBUFF_CONST_SELF},
	    {SMARTBUFF_CREATESPELLS, -1, SMARTBUFF_CONST_SELF},
	    {SMARTBUFF_CREATEFIRES, -1, SMARTBUFF_CONST_SELF},
      -- other
      {SMARTBUFF_GRIMOIRESYNERGY, -1, SMARTBUFF_CONST_SELF},		  -- (SOD)
    };
  end

  -- Rogue
  if (SMARTBUFF_PLAYERCLASS == "ROGUE") then
    SMARTBUFF_BUFFLIST = {
      {SMARTBUFF_STEALTH, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_BLADEFLURRY, -1, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_SAD, 0.2, SMARTBUFF_CONST_SELF},
      {SMARTBUFF_EVASION, 0.2, SMARTBUFF_CONST_SELF},
    };
  end
  
  -- Stones and oils
  SMARTBUFF_WEAPON = {
    {SMARTBUFF_SSROUGH, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_SSCOARSE, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_SSHEAVY, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_SSSOLID, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_SSDENSE, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_SSELEMENTAL, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_SSFEL, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_SSADAMANTITE, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WSROUGH, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WSCOARSE, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WSHEAVY, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WSSOLID, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WSDENSE, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WSFEL, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WSADAMANTITE, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_SHADOWOIL, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_FROSTOIL, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_MANAOIL4, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_MANAOIL3, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_MANAOIL2, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_MANAOIL1, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WIZARDOIL5, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WIZARDOIL4, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WIZARDOIL3, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WIZARDOIL2, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WIZARDOIL1, 60, SMARTBUFF_CONST_INV},
	  {SMARTBUFF_FIRESLESSER, 60, SMARTBUFF_CONST_INV},
	  {SMARTBUFF_FIRESSTONE, 60, SMARTBUFF_CONST_INV},
	  {SMARTBUFF_FIRESGREATER, 60, SMARTBUFF_CONST_INV},
	  {SMARTBUFF_FIRESMAJOR, 60, SMARTBUFF_CONST_INV},
	  {SMARTBUFF_FIRESMASTER, 60, SMARTBUFF_CONST_INV},
	  {SMARTBUFF_FIRESFEL, 60, SMARTBUFF_CONST_INV},
	  {SMARTBUFF_FIRESGRAND, 60, SMARTBUFF_CONST_INV},  	
    {SMARTBUFF_SPELLSTONE, 60, SMARTBUFF_CONST_INV},  
    {SMARTBUFF_SPELLSGREATER, 60, SMARTBUFF_CONST_INV},  
    {SMARTBUFF_SPELLSMAJOR, 60, SMARTBUFF_CONST_INV},  
    {SMARTBUFF_SPELLSMASTER, 60, SMARTBUFF_CONST_INV},  
    {SMARTBUFF_SPELLSDEMONIC, 60, SMARTBUFF_CONST_INV},  
    {SMARTBUFF_SPELLSGRAND, 60, SMARTBUFF_CONST_INV},  	
    {SMARTBUFF_INSTANTPOISON1, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_INSTANTPOISON2, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_INSTANTPOISON3, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_INSTANTPOISON4, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_INSTANTPOISON5, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_INSTANTPOISON6, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_INSTANTPOISON7, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_INSTANTPOISON8, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_INSTANTPOISON9, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WOUNDPOISON1, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WOUNDPOISON2, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WOUNDPOISON3, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WOUNDPOISON4, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WOUNDPOISON5, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WOUNDPOISON6, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_WOUNDPOISON7, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_MINDPOISON1, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_MINDPOISON2, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_MINDPOISON3, 60, SMARTBUFF_CONST_INV}, 
    {SMARTBUFF_DEADLYPOISON1, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_DEADLYPOISON2, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_DEADLYPOISON3, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_DEADLYPOISON4, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_DEADLYPOISON5, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_DEADLYPOISON6, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_DEADLYPOISON7, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_DEADLYPOISON8, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_DEADLYPOISON9, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_CRIPPLINGPOISON1, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_CRIPPLINGPOISON2, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_ANESTHETICPOISON1, 60, SMARTBUFF_CONST_INV},
    {SMARTBUFF_ANESTHETICPOISON2, 60, SMARTBUFF_CONST_INV},
  };

  -- Tracking
  SMARTBUFF_TRACKING = {
    {SMARTBUFF_FINDMINERALS, -1, SMARTBUFF_CONST_TRACK},
    {SMARTBUFF_FINDHERBS, -1, SMARTBUFF_CONST_TRACK},
    {SMARTBUFF_FINDTREASURE, -1, SMARTBUFF_CONST_TRACK},
    {SMARTBUFF_TRACKHUMANOIDS, -1, SMARTBUFF_CONST_TRACK},
    {SMARTBUFF_TRACKBEASTS, -1, SMARTBUFF_CONST_TRACK},
    {SMARTBUFF_TRACKUNDEAD, -1, SMARTBUFF_CONST_TRACK},
    {SMARTBUFF_TRACKHIDDEN, -1, SMARTBUFF_CONST_TRACK},
    {SMARTBUFF_TRACKELEMENTALS, -1, SMARTBUFF_CONST_TRACK},
    {SMARTBUFF_TRACKDEMONS, -1, SMARTBUFF_CONST_TRACK},
    {SMARTBUFF_TRACKGIANTS, -1, SMARTBUFF_CONST_TRACK},
    {SMARTBUFF_TRACKDRAGONKIN, -1, SMARTBUFF_CONST_TRACK},
	  -- these are used under era and hardcore only.
    {SMARTBUFF_FINDMINERALS, -1, SMARTBUFF_CONST_GATHERING}, 
    {SMARTBUFF_FINDHERBS, -1, SMARTBUFF_CONST_GATHERING},	
    {SMARTBUFF_FINDTREASURE, -1, SMARTBUFF_CONST_GATHERING},
};

  -- Racial
  SMARTBUFF_RACIAL = {
    {SMARTBUFF_STONEFORM, 0.133, SMARTBUFF_CONST_SELF},  -- Dwarv
    --{SMARTBUFF_PRECEPTION, 0.333, SMARTBUFF_CONST_SELF}, -- Human
    {SMARTBUFF_BLOODFURY, 0.416, SMARTBUFF_CONST_SELF},  -- Orc
    {SMARTBUFF_BERSERKING, 0.166, SMARTBUFF_CONST_SELF}, -- Troll
    {SMARTBUFF_WOTFORSAKEN, 0.083, SMARTBUFF_CONST_SELF}, -- Undead
    {SMARTBUFF_WarStomp, 0.033, SMARTBUFF_CONST_SELF} -- Tauer
  };

  -- FOOD
    SMARTBUFF_FOOD = {  
  	{SMARTBUFF_JUICYBEARBURGER,	15,	SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_CRUNCHYSPIDER,	15,	SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_LYNXSTEAK,	15,	SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_CHARREDBEARKABOBS,	15,	SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_BATBITES,	15,	SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_ROASTEDMOONGRAZE,	15,	SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_MOKNATHALSHORTRIBS, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_CRUNCHYSERPENT, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_ROASTEDCLEFTHOOF, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_FISHERMANSFEAST, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_WARPBURGER, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_RAVAGERDOG, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_SKULLFISHSOUP, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_BUZZARDBITES, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_TALBUKSTEAK, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_GOLDENFISHSTICKS, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_SPICYHOTTALBUK, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_FELTAILDELIGHT, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_BLACKENEDSPOREFISH, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_BROILEDBLOODFIN, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_SPICYCRAWDAD, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_POACHEDBLUEFISH, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_BLACKENEDBASILISK, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_GRILLEDMUDFISH, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_CLAMBAR, 30, SMARTBUFF_CONST_FOOD},
	  {SMARTBUFF_SAGEFISHDELIGHT, 15, SMARTBUFF_CONST_FOOD},	
	  {SMARTBUFF_SMOKEDSAGEFISH, 15, SMARTBUFF_CONST_FOOD},	
    {SMARTBUFF_HERBBAKEDEGG, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_SPICEDWOLFMEAT, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_BEERBASTEDBOARRIBS, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_CRISPYBATWING, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_KALDOREISPIDERKABOB, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_ROASTEDKODOMEAT, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_BOILEDCLAMS, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_COYOTESTEAK, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_CRABCAKE, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_DRYPORKRIBS, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_BLOODSAUSAGE, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_CROCOLISKSTEAK, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_FILLETOFFRENZY, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_GORETUSKLIVERPIE, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_STRIDERSTEW, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_GOBLINDEVILEDCLAMS, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_BIGBEARSTEAK, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_CRISPYLIZARDTAIL, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_CROCOLISKGUMBO, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_CURIOUSLYTASTYOMELET, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_GOOEYSPIDERCAKE, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_HOTLIONCHOPS, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_LEANVENISON, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_LEANWOLFSTEAK, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_MURLOCFINSOUP, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_REDRIDGEGOULASH, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_SEASONEDWOLFKABOB, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_CARRIONSURPRISE, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_ROASTRAPTOR, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_GIANTCLAMSCORCHO, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_HEAVYCROCOLISKSTEW, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_HOTWOLFRIBS, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_JUNGLESTEW, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_MYSTERYSTEW, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_SOOTHINGTURTLEBISQUE, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_TASTYLIONSTEAK, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_SPIDERSAUSAGE, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_HEAVYKODOSTEW, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_MONSTEROMELET, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_SPICEDCHILICRAB, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_TENDERWOLFSTEAK, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_SMOKEDSAGEFISH, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_SAGEFISHDELIGHT, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_NIGHTFINSOUP, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_GRILLEDSQUID, 10, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_RUNNTUMTUBERSURPRISE, 10, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_SMOKEDDESERTDUMPLINGS, 15, SMARTBUFF_CONST_FOOD},
    {SMARTBUFF_GRILLEDSQUID, 10, SMARTBUFF_CONST_FOOD}, 
    {SMARTBUFF_BARBECUEDBUZZARDWING, 15, SMARTBUFF_CONST_FOOD}, 
  };

  for n, name in pairs(S.FoodItems) do
    if (name) then
      --print("Adding: "..n..". "..name);
      tinsert(SMARTBUFF_FOOD, 1, {name, 60, SMARTBUFF_CONST_FOOD});
    end
  end


  -- Scrolls (Classic/TBC only)
  SMARTBUFF_SCROLL = {
    {SMARTBUFF_SOAGILITY6, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBAGILITY},
    {SMARTBUFF_SOAGILITY5, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBAGILITY},
    {SMARTBUFF_SOAGILITY4, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBAGILITY},
    {SMARTBUFF_SOAGILITY3, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBAGILITY},
    {SMARTBUFF_SOAGILITY2, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBAGILITY},
    {SMARTBUFF_SOAGILITY1, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBAGILITY},
    {SMARTBUFF_SOINTELLECT6, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBINTELLECT},
    {SMARTBUFF_SOINTELLECT5, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBINTELLECT},
    {SMARTBUFF_SOINTELLECT4, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBINTELLECT},
    {SMARTBUFF_SOINTELLECT3, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBINTELLECT},
    {SMARTBUFF_SOINTELLECT2, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBINTELLECT},
    {SMARTBUFF_SOINTELLECT1, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBINTELLECT},
    {SMARTBUFF_SOSTAMINA6, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSTAMINA},
    {SMARTBUFF_SOSTAMINA5, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSTAMINA},
    {SMARTBUFF_SOSTAMINA4, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSTAMINA},
    {SMARTBUFF_SOSTAMINA3, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSTAMINA},
    {SMARTBUFF_SOSTAMINA2, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSTAMINA},
    {SMARTBUFF_SOSTAMINA1, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSTAMINA},
    {SMARTBUFF_SOSPIRIT6, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSPIRIT},
    {SMARTBUFF_SOSPIRIT5, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSPIRIT},
    {SMARTBUFF_SOSPIRIT4, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSPIRIT},
    {SMARTBUFF_SOSPIRIT3, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSPIRIT},
    {SMARTBUFF_SOSPIRIT2, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSPIRIT},
    {SMARTBUFF_SOSPIRIT1, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSPIRIT},
    {SMARTBUFF_SOSTRENGHT6, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSTRENGTH},
    {SMARTBUFF_SOSTRENGHT5, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSTRENGTH},
    {SMARTBUFF_SOSTRENGHT4, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSTRENGTH},
    {SMARTBUFF_SOSTRENGHT3, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSTRENGTH},
    {SMARTBUFF_SOSTRENGHT2, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSTRENGTH},
    {SMARTBUFF_SOSTRENGHT1, 30, SMARTBUFF_CONST_SCROLL, nil, SMARTBUFF_SBSTRENGTH},
  };

  -- Potions (Classic/TBC only)
  SMARTBUFF_POTION = {
    {SMARTBUFF_ELIXIRTBC1, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC1},
    {SMARTBUFF_ELIXIRTBC2, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC2},
    {SMARTBUFF_ELIXIRTBC3, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC3},
    {SMARTBUFF_ELIXIRTBC4, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC4},
    {SMARTBUFF_ELIXIRTBC5, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC5},
    {SMARTBUFF_ELIXIRTBC6, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC6},
    {SMARTBUFF_ELIXIRTBC7, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC7},
    {SMARTBUFF_ELIXIRTBC8, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC8},
    {SMARTBUFF_ELIXIRTBC9, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC9},
    {SMARTBUFF_ELIXIRTBC10, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC10},
    {SMARTBUFF_ELIXIRTBC11, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC11},
    {SMARTBUFF_ELIXIRTBC12, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC12},
    {SMARTBUFF_ELIXIRTBC13, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC13},
    {SMARTBUFF_ELIXIRTBC14, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC14},
    {SMARTBUFF_ELIXIRTBC15, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC15},
    {SMARTBUFF_ELIXIRTBC16, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC16},
    {SMARTBUFF_ELIXIRTBC17, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRTBC17},
    {SMARTBUFF_FLASKTBC1, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKTBC1, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKTBC2, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKTBC2, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKTBC3, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKTBC3, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKTBC4, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKTBC4, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKTBC5, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKTBC5, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKTBC6, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKTBC6, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKCLASSIC1, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKCLASSIC1, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKCLASSIC2, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKCLASSIC2, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKCLASSIC3, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKCLASSIC3, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKCLASSIC4, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKCLASSIC4, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKUNSTABLE1, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKUNSTABLE1, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKUNSTABLE2, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKUNSTABLE2, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKUNSTABLE3, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKUNSTABLE3, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKUNSTABLE4, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKUNSTABLE4, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKUNSTABLE5, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKUNSTABLE5, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKUNSTABLE6, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKUNSTABLE6, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKSHATTRATH1, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKSHATTRATH1, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKSHATTRATH2, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKSHATTRATH2, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKSHATTRATH3, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKSHATTRATH3, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKSHATTRATH4, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKSHATTRATH4, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKSHATTRATH5, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKSHATTRATH5, S.LinkFlaskTBC},
    {SMARTBUFF_FLASKSHATTRATH6, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BFLASKSHATTRATH6, S.LinkFlaskTBC},
    {SMARTBUFF_ELIXIR1,  60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIR1},
    {SMARTBUFF_ELIXIR15, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIR15},
    {SMARTBUFF_ELIXIRGIANTS, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRGIANTS},
    {SMARTBUFF_ELIXIRMONGOOSE, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRMONGOOSE},
    {SMARTBUFF_ELIXIRGREATERARCANE, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRGREATERARCANE},
    {SMARTBUFF_ELIXIRBRUTEFORCE, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRBRUTEFORCE},
    {SMARTBUFF_ELIXIRSUPDEF, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRSUPDEF},
    {SMARTBUFF_ELIXIRSAGES, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BELIXIRSAGES},
    {SMARTBUFF_MAGEBLOODPOTION, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BMAGEBLOODPOTION},
    {SMARTBUFF_MAJORTROLLBLOOD, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BMAJORTROLLBLOOD},
    {SMARTBUFF_BLOODBERRYELIXIR, 60, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BBLOODBERRYELIXIR},
    {SMARTBUFF_STORMCHOPS, 30, SMARTBUFF_CONST_POTION, nil, SMARTBUFF_BSTORMCHOPS},
  }
  SMARTBUFF_AddMsgD("Spell list initialized");

--  LoadToys();

end

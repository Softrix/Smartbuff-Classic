-------------------------------------------------------------------------------
-- Simplified Chinese localization
-- By Kurax Kuang
-------------------------------------------------------------------------------

if (GetLocale() == "zhCN") then

SMARTBUFF_CREDITS = "|cffffffff正式版与经典版程序由 Codermik 编写，\n额外编程由 MrWizard 与 Speedwaystar 完成。\n\n加入 Discord 获取支持：\n|cff00e0ffhttps://discord.gg/R6EkZ94TKK\n\n";

-- Whats new info
SMARTBUFF_WHATSNEW = "\n\n"
  .."          |cff00e0ffClassic 与 Retail 版本由 Codermik 制作，\n"
  .."          额外 Retail 代码由 MrWizard 与 Speedwaystar 编写。\n\n"
  .."          |cffff8080此版本改动较多，包括文件结构调整、代码优化等。\n"
  .."          如遇问题，请完全移除并重新安装插件，\n"
  .."          并进行完整重置。\n\n"
  .."          请加入我的 Discord 以获取支持。\n\n\n"
  .."          |cffffffffr71.290726（Classic）更新内容：\n\n"
  .."             * 修复 MOTW 与 GOTW 剩余时间错误及误判重新上buff的问题。\n"
  .."             * 修复导致 MOTW 与 GOTW 不正确的问题。\n\n\n\n"
  .."          |cff00FF7F请在 Discord 反馈任何问题。\n"
  .."\n"
  .."          非常感谢 Chris S.、Samantha R. 与\n"
  .."          Twilight's Sundries 的慷慨捐赠。\n"
 .."\n\n"
;

-- 武器类型
SMARTBUFF_WEAPON_STANDARD = {"匕首", "斧", "剑", "锤", "法杖", "拳套", "长柄武器", "投掷", "弩", "弓"};
SMARTBUFF_WEAPON_BLUNT = {"锤", "法杖", "拳套"};
SMARTBUFF_WEAPON_BLUNT_PATTERN = "平衡石$";
SMARTBUFF_WEAPON_SHARP = {"匕首", "斧", "剑", "长柄武器"};
SMARTBUFF_WEAPON_SHARP_PATTERN = "磨刀石$";

-- 生物类型
SMARTBUFF_HUMANOID  = "人型生物";
SMARTBUFF_DEMON     = "恶魔";
SMARTBUFF_BEAST     = "野兽";
SMARTBUFF_ELEMENTAL = "元素生物";
SMARTBUFF_DEMONTYPE = "小鬼";
SMARTBUFF_UNDEAD    = "亡灵";


-- 职业（经典/TBC）
SMARTBUFF_CLASSES = {"德鲁伊", "猎人", "法师", "圣骑士", "牧师", "潜行者", "萨满祭司", "术士", "战士", "猎人宠物", "术士宠物", "坦克", "治疗", "输出"};

-- 方案与副本
SMARTBUFF_TEMPLATES_GENERICS = {"单人", "小队", "LFG", "团队", "战场", "竞技场"};
SMARTBUFF_TEMPLATES_INSTANCES = {"熔火之心", "奥妮克希亚的巢穴", "黑翼之巢", "安其拉废墟", "安其拉神殿", "纳克萨玛斯", "格鲁尔的巢穴", "玛瑟里顿的巢穴",
	"卡拉赞", "毒蛇神殿", "风暴要塞", "海加尔山之战", "黑暗神殿", "太阳之井高地"
};
SMARTBUFF_TEMPLATES_CUSTOM = {"自定义 1", "自定义 2", "自定义 3"};

-- 骑乘
SMARTBUFF_MOUNT = "速度提高(%d+)%%。";

-- 缩写
SMARTBUFF_ABBR_CHARGES_OL = "%d 次";

-- 快捷键
BINDING_NAME_SMARTBUFF_BIND_TRIGGER = "SmartBuff 动作";
BINDING_NAME_SMARTBUFF_BIND_TARGET  = "目标";
BINDING_NAME_SMARTBUFF_BIND_OPTIONS = "选项菜单";
BINDING_NAME_SMARTBUFF_BIND_RESETBUFFTIMERS = "重置增益计时器";

-- 错误版本
SMARTBUFF_NOTINTENDEDCLIENT	 = "此版本的 Smartbuff 不适用于当前客户端，请下载对应版本。";

-- 选项界面

-- 骑乘提示
SMARTBUFF_OFT_MOUNTEDWARN	 = "骑乘时提示";
SMARTBUFF_OFTT_MOUNTEDWARN	 = "骑乘时继续提示缺失的增益或技能，并自动下马施放。";

-- 仅在有待处理动作时显示动作按钮
SMARTBUFF_OFT_HIDEABNOACTION = "仅在需要时显示";
SMARTBUFF_OFTT_HIDEABNOACTION = "当自己、队友、团队或宠物没有缺失增益时隐藏动作按钮。\n请注意须启用动作按钮后此选项才生效。";

SMARTBUFF_OFT                = "SmartBuff 开/关";
SMARTBUFF_OFT_MENU           = "显示/隐藏选项菜单";
SMARTBUFF_OFT_AUTO           = "提醒";
SMARTBUFF_OFT_AUTOTIMER      = "检测间隔";
SMARTBUFF_OFT_AUTOCOMBAT     = "战斗中";
SMARTBUFF_OFT_AUTOCHAT       = "聊天";
SMARTBUFF_OFT_AUTOSPLASH     = "闪烁";
SMARTBUFF_OFT_AUTOSOUND      = "声音";
SMARTBUFF_OFT_SELECTSOUND    = "选择音效";
SMARTBUFF_OFT_SKIPOVERBUFFING = "跳过增益";
SMARTBUFF_OFT_SKIPOVERBUFFING_LIMIT = "提醒次数";
SMARTBUFF_OFT_AUTOREST       = "主城禁用";
SMARTBUFF_OFT_HUNTERPETS     = "增益猎人宠物";
SMARTBUFF_OFT_WARLOCKPETS    = "增益术士宠物";
SMARTBUFF_OFT_ARULES         = "高级规则";
SMARTBUFF_OFT_BUFFS          = "增益/技能";
SMARTBUFF_OFT_TARGET         = "增益选中的目标";
SMARTBUFF_OFT_DONE           = "确定";
SMARTBUFF_OFT_APPLY          = "应用";
SMARTBUFF_OFT_CLASSBUFFSIZE  = "职业人数";
SMARTBUFF_OFT_MESSAGES       = "禁用消息";
SMARTBUFF_OFT_MSGNORMAL      = "普通";
SMARTBUFF_OFT_MSGWARNING     = "警告";
SMARTBUFF_OFT_MSGERROR       = "错误";
SMARTBUFF_OFT_HIDEMMBUTTON   = "隐藏小地图按钮";
SMARTBUFF_OFT_INCLUDETOYS	 = "包含玩具";
SMARTBUFF_OFT_REBUFFTIMER    = "补益计时";
SMARTBUFF_OFT_AUTOSWITCHTMP  = "切换方案";
SMARTBUFF_OFT_SELFFIRST      = "自身优先";
SMARTBUFF_OFT_SCROLLWHEELUP  = "滚轮向上时增益";
SMARTBUFF_OFT_SCROLLWHEELDOWN= "向下";
SMARTBUFF_OFT_SCROLLZOOMING	 = "缩放";
SMARTBUFF_OFT_TARGETSWITCH   = "目标改变";
SMARTBUFF_OFT_BUFFTARGET     = "增益目标";
SMARTBUFF_OFT_BUFFPVP        = "增益 PvP";
SMARTBUFF_OFT_AUTOSWITCHTMPINST = "副本";
SMARTBUFF_OFT_CHECKCHARGES   = "检查层数";
SMARTBUFF_OFT_RBT            = "重置计时";
SMARTBUFF_OFT_BUFFINCITIES   = "主城增益";
SMARTBUFF_OFT_BLDURATION     = "黑名单";
SMARTBUFF_OFT_ANTIDAZE       = "防眩晕";
SMARTBUFF_OFT_HIDESABUTTON   = "禁用动作按钮";
SMARTBUFF_OFT_INCOMBAT       = "战斗中";
SMARTBUFF_OFT_SMARTDEBUFF    = "SmartDebuff";
SMARTBUFF_OFT_INSHAPESHIFT   = "变形";
SMARTBUFF_OFT_LINKGRPBUFFCHECK  = "队伍关联";
SMARTBUFF_OFT_LINKSELFBUFFCHECK = "自身关联";
SMARTBUFF_OFT_USE_SINGLEFORONE  = "优先单体增益";
SMARTBUFF_OFT_USE_SINGLEFORONE_THRESHOLD = "阈值";
SMARTBUFF_OFT_RESETALL       = "全部重置";
SMARTBUFF_OFT_RESETLIST      = "重置列表";
SMARTBUFF_OFT_CHANGELOG      = "更新日志";
SMARTBUFF_OFT_YES            = "是";
SMARTBUFF_OFT_NO             = "否";
SMARTBUFF_OFT_OKAY			     = "继续"
SMARTBUFF_OFT_PURGE_DATA     = "确定要重置全部 SmartBuff 数据吗？\n此操作将强制重新加载界面！";
SMARTBUFF_OFT_REQ_RELOAD     = "新版本需要重新加载界面。\n准备就绪后点击继续。";
SMARTBUFF_OFT_SPLASHICON     = "显示图标";
SMARTBUFF_OFT_SPLASHMSGSHORT = "简短消息";
SMARTBUFF_OFT_FONTSTYLE      = "字体";
SMARTBUFF_OFT_FONTSIZE       = "字号";
SMARTBUFF_OFT_ICONSIZE       = "图标大小";
SMARTBUFF_OFT_FRODWARN		   = "你正装备钓鱼竿进行战斗。";
SMARTBUFF_OFT_FRINSWARN		   = "你带着钓鱼竿加入了小队或团队。";


-- 选项界面提示
SMARTBUFF_OFTT               = "切换 SmartBuff 开/关";
SMARTBUFF_OFTT_AUTO          = "切换增益提醒开/关";
SMARTBUFF_OFTT_AUTOTIMER     = "两次检测之间的间隔（秒）。";
SMARTBUFF_OFTT_AUTOCOMBAT    = "战斗中同样进行检测。";
SMARTBUFF_OFTT_AUTOCHAT      = "在聊天框显示缺失的增益。";
SMARTBUFF_OFTT_AUTOSPLASH    = "在屏幕中央以闪烁方式显示缺失的增益。";
SMARTBUFF_OFTT_AUTOSOUND     = "有增益缺失时播放声音。";
SMARTBUFF_OFTT_AUTOREST      = "在主城禁用提醒";
SMARTBUFF_OFTT_HUNTERPETS    = "同时增益猎人宠物。";
SMARTBUFF_OFTT_WARLOCKPETS   = "同时增益术士宠物，" .. SMARTBUFF_DEMONTYPE .. " 除外。";
SMARTBUFF_OFTT_USE_SINGLEFORONE_THRESHOLD = "每组中最多有多少个目标缺失时，SmartBuff 仍优先使用\n单体增益而非群体增益。\n(1 = 当前行为)";
SMARTBUFF_OFTT_ARULES        = "不施放：\n- 对法师、牧师、术士施放荆棘术\n- 对无法力单位施放奥术智慧\n- 对无法力单位施放神圣之灵";
SMARTBUFF_OFTT_HIDEMMBUTTON  = "隐藏 SmartBuff 小地图按钮。";
SMARTBUFF_OFTT_INCLUDETOYS	 = "在列表中将玩具与法术、食物一并包含。";
SMARTBUFF_OFTT_REBUFFTIMER   = "增益到期前多少秒提醒。\n0 = 关闭";
SMARTBUFF_OFTT_SELFFIRST     = "优先增益你的角色。";
SMARTBUFF_OFTT_SCROLLWHEELUP = "滚轮向前滚动时施放增益。";
SMARTBUFF_OFTT_SCROLLWHEELDOWN = "滚轮向后滚动时施放增益。";
SMARTBUFF_OFTT_SCROLLZOOMING = "在补增益或技能时允许正常镜头缩放（原 Smartbuff 行为）。\n关闭此选项后，若增益或技能因故失败，镜头缩放可能被暂时禁用。";
SMARTBUFF_OFTT_TARGETSWITCH  = "切换目标时施放增益。";
SMARTBUFF_OFTT_BUFFTARGET    = "若当前目标为友方，则优先增益该目标。";
SMARTBUFF_OFTT_BUFFPVP       = "增益 PvP 标记玩家，\n即使你未标记 PvP。";
SMARTBUFF_OFTT_AUTOSWITCHTMP = "队伍类型变化时自动切换方案。";
SMARTBUFF_OFTT_AUTOSWITCHTMPINST = "副本变化时自动切换方案。";
SMARTBUFF_OFTT_CHECKCHARGES  = "显示增益层数过低。\n0 = 关闭";
SMARTBUFF_OFTT_BUFFINCITIES  = "在主城也会增益。\n若你已标记 PvP，则无论如何都会增益。";
SMARTBUFF_OFTT_BLDURATION    = "玩家被加入黑名单的时长（秒）。\n0 = 关闭";
SMARTBUFF_OFTT_ANTIDAZE      = "若自己或队友被眩晕，\n自动取消猎豹/豹群守护。";
SMARTBUFF_OFTT_SPLASHSTYLE   = "更改增益消息的字体样式。";
SMARTBUFF_OFTT_HIDESABUTTON  = "隐藏 SmartBuff 动作按钮。";
SMARTBUFF_OFTT_INCOMBAT      = "目前仅对自身有效。\n标记为“战斗中”的第一个增益会在战前设到按钮上，\n以便战斗中施放。\n！！！注意！！！\n战斗中所有逻辑均会关闭！";
SMARTBUFF_OFTT_SMARTDEBUFF   = "显示 SmartDebuff 窗口。";
SMARTBUFF_OFTT_SPLASHDURATION= "闪烁消息显示多少秒后消失。";
SMARTBUFF_OFTT_INSHAPESHIFT  = "处于变形状态时也可施放增益。";
SMARTBUFF_OFTT_LINKGRPBUFFCHECK  = "检查其他职业是否已有同类效果的增益。";
SMARTBUFF_OFTT_LINKSELFBUFFCHECK = "检查自身是否已有仅能存在一个的增益。";
SMARTBUFF_OFTT_USE_SINGLEFORONE  = "当群体增益有关联单体增益（如奥术智慧/奥术光辉、野性印记/野性赐福、韧/祷言）时，若小组中仅有一个单位缺失该效果则使用单体增益。节省材料，行为类似手动增益。";
SMARTBUFF_OFTT_SOUNDSELECT	 = "选择所需的闪烁提示音。";
SMARTBUFF_OFTT_SKIPOVERBUFFING = "当某个增益达到设定的提醒次数后，\n跳过它并按列表顺序检查下一个增益。\n适用于闪烁提醒与滚轮/手动增益。\n当所有已启用的增益都被跳过后，计数器会重置\n并从列表顶部重新开始。";
SMARTBUFF_OFTT_SKIPOVERBUFFING_LIMIT = "每个增益在跳过前\n可显示的提醒周期次数。";

-- 增益设置
SMARTBUFF_BST_SELFONLY       = "仅自身";
SMARTBUFF_BST_SELFNOT       = "排除自身";
SMARTBUFF_BST_COMBATIN       = "战斗中";
SMARTBUFF_BST_COMBATOUT      = "战斗外";
SMARTBUFF_BST_MAINHAND       = "主手";
SMARTBUFF_BST_OFFHAND        = "副手";
SMARTBUFF_BST_RANGED         = "投掷";
SMARTBUFF_BST_REMINDER       = "通知";
SMARTBUFF_BST_MANALIMIT      = "下限";

-- 增益设置提示
SMARTBUFF_BSTT_SELFONLY      = "仅增益你的角色。";
SMARTBUFF_BSTT_SELFNOT       = "增益所有其他已选职业，排除你的角色。";
SMARTBUFF_BSTT_COMBATIN      = "处于战斗中时增益。";
SMARTBUFF_BSTT_COMBATOUT     = "处于战斗外时增益。";
SMARTBUFF_BSTT_MAINHAND      = "增益主手。";
SMARTBUFF_BSTT_OFFHAND       = "增益副手。";
SMARTBUFF_BSTT_RANGED        = "增益远程栏位。";
SMARTBUFF_BSTT_REMINDER      = "显示提醒消息。";
SMARTBUFF_BSTT_REBUFFTIMER   = "增益到期前多少秒提醒。\n0 = 使用全局补益计时";
SMARTBUFF_BSTT_MANALIMIT     = "法力/怒气/能量阈值\n低于此值时不会施放该增益。";

-- 玩家设置提示
SMARTBUFF_PSTT_RESIZE        = "最小化/最大化\n主选项窗口";

-- 消息
SMARTBUFF_MSG_LOADED         = "已加载！如有问题请到 Curse 反馈或加入 |cffffff00discord.gg/R6EkZ94TKK|cffffffff 获取支持。";
SMARTBUFF_MSG_NEWVER1		     = "|cff00e0ffSmartbuff：|cffffffff 有新版本可用，你当前使用 |cffFFFF00";
SMARTBUFF_MSG_NEWVER2		     = "|cffffffff，修订 |cffFFFF00r";
SMARTBUFF_MSG_NEWVER3		     = "|cffffffff 已可下载。加入 Discord 获取最新信息：https://discord.gg/R6EkZ94TKK。";
SMARTBUFF_MSG_DISABLED       = "SmartBuff 已禁用！";
SMARTBUFF_MSG_SUBGROUP       = "你已加入新的小队，请检查选项！";
SMARTBUFF_MSG_NOTHINGTODO    = "无事可做";
SMARTBUFF_MSG_BUFFED         = "已增益";
SMARTBUFF_MSG_OOR            = "超出增益范围！";
SMARTBUFF_MSG_CD             = "公共冷却中！";
SMARTBUFF_MSG_CHAT           = "聊天模式下不可用！";
SMARTBUFF_MSG_SHAPESHIFT     = "变形状态下无法施法！";
SMARTBUFF_MSG_NOACTIONSLOT   = "需在动作条留有空位才能正常使用！";
SMARTBUFF_MSG_GROUP          = "队伍";
SMARTBUFF_MSG_NEEDS          = "需要";
SMARTBUFF_MSG_OOM            = "法力/怒气/能量不足！";
SMARTBUFF_MSG_STOCK          = "当前拥有";
SMARTBUFF_MSG_NOREAGENT      = "缺少材料：";
SMARTBUFF_MSG_DEACTIVATED    = "已禁用！";
SMARTBUFF_MSG_REBUFF         = "补益";
SMARTBUFF_MSG_LEFT           = "剩余";
SMARTBUFF_MSG_CLASS          = "职业";
SMARTBUFF_MSG_CHARGES        = "层数";
SMARTBUFF_MSG_SOUNDS		     = "闪烁提示音选择：";
SMARTBUFF_MSG_SPECCHANGED    = "专精已变更（%s），正在加载增益方案…";

-- 支持说明
SMARTBUFF_MINIMAP_TT         = "左键：选项\n右键：开/关\nShift+拖动：移动按钮";
SMARTBUFF_TITAN_TT           = "左键：选项\n右键：开/关";
SMARTBUFF_FUBAR_TT           = "\n左键：选项\n右键：开/关\nAlt+右键：切换骑乘提示";

SMARTBUFF_DEBUFF_TT          = "Shift+左键拖动：移动窗口\n|cff20d2ff- S 按钮 -|r\n左键：按职业显示\nShift+左键：职业颜色\nAlt+左键：高亮左/右\n|cff20d2ff- P 按钮 -|r\n左键：隐藏宠物 开/关";

end

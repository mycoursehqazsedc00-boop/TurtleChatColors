-- vanilla 1.12	+ TurtleWoW
--- .hcmessages 60 		turns off all death message below 60
--- alt+0177 = �  (+-)
--- damagepyhun@gmail.com

TurtleChatColorsVer = 1.7
local gspecial = false
local tccGuildBrackets = 1
local HAS_CAPI_PLAYERCACHE = false
local HAS_CAPI_CHATGUID = false
local HAS_CAPI_NAMEPLATE = false
local HAS_CAPI_FOCUS = false
local HAS_CAPI_CHATCLASS = false
local HAS_CAPI_CLASSCOLOR = false
local HAS_CAPI_OPTIONS = false
local tccOptionsPanel = nil
local TCC_DEFAULTS = {
	highlight = true,
	hc = true,
	rip = false,
	ahsound = true,
	classnames = false,
}
local CLORANGE = "|cFFEEDD55"
local CDYELLOW = "|cFFC9CC00"
local CGUILD = "|cFF3CE13F"
local CYELLOW = "|cFFFFFF00"
local CGREEN = "|cFF00FF00"
local CDGREEN = "|cFF00BB00"
local CBLUE = "|cFF7070FF"
local CWHITE = "|cFFFFFFFF"
local CORANGE = "|cFFFF8000"
local CBROWN = "|cFFFFB080"
local CPURPLE = "|cFFD060D0"
local CPINK = "|cFFFF80FF"
local CRED = "|cFFFF0000"
local CLRED = "|cFFFF8080"
local CLLRED = "|cFFFFA8A8"
local CLGREEN = "|cFF80FF80"
local CLLGREEN = "|cFFDDFF88"
local CLGRAY = "|cFFC0C0C0"
local CBGRAY = "|cFFC0E0E0"
local CGRAY  = "|cFF888888"
local CDGRAY = "|cFF707070"
local CLBLUE = "|cFF40FFFF"
local CEND = "|r"
local CMYCOLOR = "|cFFFF8060"
local CSTART = CBLUE.."-"..CYELLOW.."-"..CBLUE.."- ";
local TurtleChatColorsHooked = false
local grip = CLRED.." RIP"..CRED.." :("
local gripmsg = false
local grelayer = false
local TurtleChatColors_Names = {};
local TurtleChatColors_Level = {};
local GSnum = 0
local CSV = ""


CSV = "zulgurub=Zul'Gurub,loch modan=LochModan,crescent grove=CrescentGrove,gilneas city=GilneasCity,scarlet monastery=ScarletMonastery,guild base=GuildBase,guild bank=GuildBank,zul gurub=Zul'Gurub"
CSV=CSV..",blackwing lair=BlackwingLair,wailing cavern=WailingCavern,molten core=MoltenCore,dire maul=DireMaul,dm east=DM:east,dm north=DM:north,dm west=DM:west,sunken temple=SunkenTemple,plaguelands"
CSV=CSV..",zul farrak=Zul'Farrak,zul farak=Zul'Farrak,zul'farak=Zul'Farrak,brd princess=BRD:princess,black morass=BlackMorass,blackfathom deep=BlackfathomDeep,razorfen downs=RazorfenDowns,razorfen kraul=RazorfenKraul"
CSV=CSV..",ragefire chasm=RagefireChasm,shadowfang keep=ShadowfangKeep,maraudon princess=Maraudon:princess,mara princess=Mara:princess,full run=Full-run,q run=Quest-run,quest run=Quest-run,arm cath=Cath-Arms"
CSV=CSV..",xp farm=XP-farm,xp run=XP-run,exp run=XP-run,elite quest=Elite-quest,aoe run=AoE-run,aoe farming=AoE-farming,aoe farm=AoE-farm,last spot=last-spot,emp run=Emp-run,emperor run=Emperor-run,jail break=JailBreak"
CSV=CSV..",main tank=MainTank,turtle wow=TurtleWoW,alterac valley=AlteracValley,warsong gulch=WarsongGulch,need mt=Need:MT,need ot=Need:OT,project epoch=project:Epoch,project ascension=project:Ascension"
CSV=CSV..",arcanite transmute=Arcanite-Transmute,pvp=PvP,pve=PvE,wpvp=wPvP,turtle mount=Turtle-mount,darkmoon faire=DarkmoonFaire,dragonmaw retreat=DragonmawRetreat,kara crypt=KaraCrypt"
CSV=CSV..",strat undead=Strat:UD,strath undead=Strat:UD,strat live=Strat:Live,strath live=Strat:Live,strat living=Strat:Live,sm arm=SM:Arm,hateforge quarry=HateForgeQuarry,rep run=Repu-run,repu run=Repu-run"
CSV=CSV..",vanilla wow=VanillaWoW,ranged dps=ranged-DPS,melee dps=melee-DPS,dmwest=DM:West,dmeast=DM:East,dmnorth=DM:North,cath/arms=Cath-Arms,arathi basin=ArathiBasin,first aid=FirstAid,war mode=WarMode"
CSV=CSV..",feral druid=FeralDruid,resto druid=RestoDruid,combat log=CombatLog,arms sm=SM:Arm,booty bay=BootyBay,lava run=lava-run,kara 10=Kara10,flight path=FlightPath,sw gates=SW:gates,aq 40=AQ40"
CSV=CSV..",princess run=princess-run,maraudon princess run=Maraudon:Princess-run,leveling guild=leveling-Guild,escort quest=escort-quest,guild leader=GuildLeader,guild invite=Guild-invite,repair bot=RepairBot"
CSV=CSV..",emerald sanctum=EmeraldSanctum,guild charter=Guild-charter,raid times=raid-times,honorable kill=HonorableKill,burning crusade=BurningCrusade,classic wow=ClassicWoW,world pvp=world-PvP"
CSV=CSV..",server first=ServerFirst,corpse camp=corpse-camp,ninja loot=ninjaloot,tarren mill=TarrenMill,tauren mill=TarrenMill,arms warrior=arms-warrior"
CSV=CSV..",stormwrought ruins=StormwroughtRuins,grim batol=GrimBatol,tel abim=Tel'Abim"
local cPos,chReplace1,chReplace2,cp1,cp2 = nil,{},{};  
for part in string.gfind(CSV, "([^,]+)") do cPos=strfind(part,"="); 
	if cPos then cp1=strsub(part,1,cPos-1); cp2=strsub(part,cPos+1);
		if cp1~="" and cp2~="" then table.insert(chReplace1,cp1); table.insert(chReplace2,cp2) end end end

CSV = "lf,lfm,lfg,lf1m,lf2m,lf3m,lf4m,wtb,buying,wts,selling,wtt,brd,lbrs,ubrs,bwl,zg,zf,dmw,dme,dmn,epl,wpl,stv,sm,hfq,aq,aq20,aq40,mc,dmf,dps,rdps,f,twow,sw,bs,av,wsg"
local chatUP = {}; local chatUPMap = {};
for part in string.gfind(CSV, "([^,]+)") do if part~="" then table.insert(chatUP, part); chatUPMap[part] = true end end -- convert to uppercase before any detection

CSV = "ES,BB,BM,FARM,QUEST,ARM,AH,IF,SS,TM";
local chLocBig = {}; local chLocBigMap = {};
for part in string.gfind(CSV, "([^,]+)") do if part~="" then table.insert(chLocBig, part); chLocBigMap[part] = true end end

CSV = "elites,elite,lochmodan,redridge,wetlands,wetland,gbase,guildbase,gbank,guildbank,dmf,stv,wpl,blackmorass,morass,westfall,arathi,mulgore,hogger,alah'thalas,dragonmawretreat,dr,karacrypt,sml,sma,smc,smg"
CSV=CSV..",sw,stormwind,ironforge,darnassus,darna,darn,undercity,uc,thunderbluff,tb,orgrimmar,orgri,org,ogri,sw:gates,goldshire,southshore,tarrenmill,jintha'alor,ubers,barrens,theramore,northshire"
CSV=CSV..",silithus,duskwood,westfall,bootybay,ratchet,everlook,gadgetzan,desolace,elwynn,ashenvale,darkshore,darkshire,lakeshire,tanaris,un'goro,winterspring,stocks,strat:live,azshara,stonard,hammerfall"
CSV=CSV..",deadmines,deathmines,deathmine,deadmine,dm,vc,wailingcaverns,wailingcavern,wc,stockades,stockade,crescentgrove,cg,gnomeregan,gnomer,ragefirechasm,rfc,sm:armory,hinterlands,hinterland"
CSV=CSV..",blackfathomdeeps,blackfathomdeep,blackfathom,bfd,razorfendowns,razorfen,rfd,razorfenkraul,rfk,rr,shadowfangkeep,sfk,swv,stranglethorn,princess-runs,maraudon:princess-runs,atal'hakkar,atal'hakar"
CSV=CSV..",scarletmonastery,sm,graveyard,graveyards,gy,library,lib,cathedral,cath,armory,cath-arms,sm:arms,sm:arm,gilneascity,gilneas,gc,sunkentemple,st,uldaman,ulda,uld,zul'farrak,zulfarrak,zulfarak,zf,maraudon,mara,maraudon:princess,mara:princess"
CSV=CSV..",hfq,hateforgequarry,hateforge,scholomance,scholo,sholo,stratholme,strath,strat,ud,strat:ud,live,brm,brd,arena,brd:princess,lbrs,ubrs,rend,diremaul,dm,dme,dm:e,dmn,dm:n,dmw,dm:w,dm:,dm:east,dm:north,dm:west,tribute,trib,direm"
CSV=CSV..",karazhan,kara,kara5,kara10,kara20,kara40,zulgurub,zul'gurub,zg,onyxia,kazzak,ony,nefarian,nefa,hyjal,emeraldsanctum,stormwrought,ungoro"
CSV=CSV..",moltencore,mc,blackwinglair,bwl,ahn'qiraj,ahnqiraj,aq,aq20,aq40,naxxramas,naxramas,naxx,nax"
CSV=CSV..",kc,swr,stormwroughtruins,balor,grimbatol,telabim,tel'abim,timbermaw"
local chLocation = {};  for part in string.gfind(CSV, "([^,]+)") do if part~="" then table.insert(chLocation, part) end end
local CLOCATION = "|cFFEEFFAA" -- LGreen

CSV = "tank,tanks,dps,dd,rdpsmt,ot,offtank,maintank,1heal,1healer,1tank,1dps,2dps,3dps,escort,healer,healers,heal,healz,heals,fullrun,full-run,last-spot,qs,questrun,quest-run,xp-farm,xp-run,quest-runs,xp-runs,wanted:"
CSV=CSV..",elite-quest,elite-quests,aoe-runs,aoe-run,aoe,aoe-farm,aoe-farming,emp-run,emperor,repu-run,repu-runs,lotus,eels,petri,middleman,middle-man,7d,emp,xp,experience,jailbreak,gm,gm's,need:all,caster,congrats,congratz,gratz,grats,grat"
CSV=CSV..",enchanter,enchanting,enchants,ench,tailor,blacksmith,bs,alch,alchemist,crafter,questline,lockboxes,lockbox,need:mt,need:ot,transmute,fountain,turtle-mount,arcanite-transmute,jc,jewelcrafter,jcer,escort-quest,engineer,engi,leatherworker,lw"
CSV=CSV..",seller,pug,ranged-dps,melee-dps,nessingwary,survival,jewelcrafting"
local chGreen = {}; for part in string.gfind(CSV, "([^,]+)") do if part~="" then table.insert(chGreen, part) end end
local CROLEGREEN = "|cFFB8E800" -- YellowyGreen

CSV = "lava,lava-run,lava-runs,hc,hcs,hardcore,hardcores,inferno,immortal,rip,f,wtf,pvp,wpvp,showtooltip,nohelf,:nohelf,afk,dnd,oom,<AFK>,mailbox,pm,pst,w,retail,dkp,dkps,epgp,addons,addon,cooking,firstaid"
CSV=CSV..",bg,battleground,battlegrounds,alteracvalley,av,wsg,ab,arathibasin,warsonggulch,warsong,twink,twinks,battlemasters,battlemaster,horde,combatlog,stitches,oops,nvm,hk,honorablekill,rppvp,sv"
CSV=CSV..",spam,spamming,reported,ignore,ignoring,bot,bots,lunatic,lunatics,warmode,gank,ganker,gankers,ganking,ganked,lag,lags,lagging,disconnect,disconnecting,disconnects,cod,nerfed,bugged,invite,inv"
CSV=CSV..",scam,scammer,scamming,world-pvp,dmg,corpse-camp,camping,corpse,devilsaur,ninjaloot,ninjalooter,ninjad,unseen,mods,offline,toxic,def,defense,hr"
CSV=CSV..",worldboss,azuregos,emeriss,lethon,taerar,ysondre"
local chRed = {}; for part in string.gfind(CSV, "([^,]+)") do if part~="" then table.insert(chRed, part) end end
local CLIGHTRED = "|cFFFF9999" -- LRed

CSV = "lf,lfg,lfm,lf1,lf2,lf3,lf4,lf1m,lf2m,lf3m,lf4m,lf5m,lf6m,lf7m,lf8m,lf9m,lfw,eu,na,en,group,que,queue,opening,alliance,selling,vanillawow,port,portal,bigwigs,bigwig,trainer,trainers,server,servers,serverfirst"
CSV=CSV..",summon,summons,sum,summ,summoning,recruiting,jed,project:ascension,ascension,epoch,project:epoch,devs,grp,party,dungeon,dung,dungeons,inviting,blizzard,blizz,fishing"
local chBlue = {}; for part in string.gfind(CSV, "([^,]+)") do if part~="" then table.insert(chBlue, part) end end
local CLFMBLUE = "|cFF66DDFF" -- Blue

CSV = "wts,wtb,wtt,turtlewow,twow,guild,guildleader,github,guild-invite,leveling-guild,leveling-guilds,tent,tents,pve,macro,macros,google,wiki,SR,ambershire,nordanaar,vendor,vendors,bijou,bijous,raid,raids,raiding,raiders,gardening,rmt"
CSV=CSV..",guild-charter,raid-times,fp,flightpath,flightpaths,rp,tmog,transmog,roleplay,roleplaying,roleplayer,rppve,tbc,wotlk,pandaria,draenor,cataclysm,burningcrusade,bc,vanilla,classicwow,repairbot,turtle,online,reputation,repu,rep"
CSV=CSV..",achievement,attune,attunement,attuned,attu"
local chLGreen = {}; for part in string.gfind(CSV, "([^,]+)") do if part~="" then table.insert(chLGreen, part) end end
local CWTSGREEN = "|cFF77FF77" -- Green

-- Build O(1) word-to-color lookup table for fast chat highlighting
local chWordColor = {}
local function TCC_AddWordColors(list, color)
	for i = 1, table.getn(list) do
		local w = strlower(list[i])
		if not chWordColor[w] then chWordColor[w] = color end
	end
end
TCC_AddWordColors(chLocation, CLOCATION)
TCC_AddWordColors(chGreen, CROLEGREEN)
TCC_AddWordColors(chRed, CLIGHTRED)
TCC_AddWordColors(chBlue, CLFMBLUE)
TCC_AddWordColors(chLGreen, CWTSGREEN)
TCC_AddWordColors({"mage","mages","frostmage","frostmages","firemage","firemages"}, "|cff69ccf0")
TCC_AddWordColors({"warlock","warlocks","locks"}, "|cff9482c9")
TCC_AddWordColors({"priest","priests","holypriests"}, "|cffffffff")
TCC_AddWordColors({"druid","druids","restodruid","restodruids","feraldruid","feraldruids","drood","droods","boomkin","boomkins","moonkins","moonkin","orange","oranges"}, "|cffff7d0a")
TCC_AddWordColors({"shaman","shamans"}, "|cff0070de")
TCC_AddWordColors({"paladin","paladins","retri","retpal","retpala","pala","palas"}, "|cfff58cba")
TCC_AddWordColors({"rogue","rogues","rouge"}, "|cfffff569")
TCC_AddWordColors({"hunter","hunters","huntard","hunt"}, "|cffabd473")
TCC_AddWordColors({"warrior","warriors","warrs","prot","fury","arms-warrior"}, "|cffc79c6e")
		
function gkiir(kirtxt) if kirtxt then DEFAULT_CHAT_FRAME:AddMessage(CSTART..CMYCOLOR..kirtxt..CEND); end end
function DCFmsg(dcftxt) if dcftxt then DEFAULT_CHAT_FRAME:AddMessage(dcftxt); end end
function CharChain(scc,scn)	local sctxt=""; if scc and scn then for i=1,scn do sctxt=sctxt..scc end end return sctxt end

local TCCcount = table.getn(chReplace1) + table.getn(chatUP) + table.getn(chLocBig) + table.getn(chLocation) + table.getn(chGreen) + table.getn(chRed) + table.getn(chBlue) + table.getn(chLGreen) + 45;
DCFmsg(CROLEGREEN.."TurtleChatColors loaded "..CYELLOW..TCCcount..CROLEGREEN.." highlight-word!")




local tccSepMap = {}
do
	local seps = " .,?!;/()+=@&#*"
	for i = 1, strlen(seps) do
		tccSepMap[strsub(seps, i, i)] = true
	end
end

local tccLinks = {}
local tccStxt = {}
local tccWtxt = {}

function TCCHighlightStrs (message)
  if (message ~= "") and (message ~= nil) then
	if string.upper(message)=="GZ" or string.upper(message)=="GZ!" then return CWTSGREEN..message.."|r" end

	-- Protect hyperlinks (items, spells, players, quests) and inline textures/atlases from phrase replacement & word splitting
	local linkCount = 0
	message = string.gsub(message, "(|c%x%x%x%x%x%x%x%x|H.-|h.-|h|r)", function(link)
		linkCount = linkCount + 1
		tccLinks[linkCount] = link
		return "\1TCCLINK"..linkCount.."\1"
	end)
	message = string.gsub(message, "(|H.-|h.-|h)", function(link)
		linkCount = linkCount + 1
		tccLinks[linkCount] = link
		return "\1TCCLINK"..linkCount.."\1"
	end)
	message = string.gsub(message, "(|T.-|t)", function(tex)
		linkCount = linkCount + 1
		tccLinks[linkCount] = tex
		return "\1TCCLINK"..linkCount.."\1"
	end)
	message = string.gsub(message, "(|A.-|a)", function(atlas)
		linkCount = linkCount + 1
		tccLinks[linkCount] = atlas
		return "\1TCCLINK"..linkCount.."\1"
	end)

	-- Replaces in original string, before word-splitting (plain text search)
	local s,e
	local lmessage = strlower(message)
	for tcf = 1,table.getn(chReplace1) do
		s,e = strfind(lmessage, chReplace1[tcf], 1, true)
		if s and e then
			message = strsub(message,1,s-1)..chReplace2[tcf]..strsub(message,e+1);
			lmessage = strlower(message)
			s,e = strfind(lmessage, chReplace1[tcf], 1, true) -- again (2x)
			if s and e then
				message = strsub(message,1,s-1)..chReplace2[tcf]..strsub(message,e+1);
				lmessage = strlower(message)
			end
		end
	end

	-- SPLIT: tccStxt[1..num+1] / tccWtxt[1..num] (alternating sep, word, sep, ...)
	local num = 0
	local sep, word, chr = "", "", ""
	local msglen = strlen(message)
	for i = 1, msglen do
		chr = strsub(message,i,i)
		if tccSepMap[chr] then
			if strlen(word) > 0 then
				tccWtxt[num] = word
				word = ""
			end
			sep = sep..chr
		else
			if strlen(word) == 0 then
				num = num + 1
				tccStxt[num] = sep
				sep = ""
			end
			word = word..chr
		end
	end
	if strlen(word) > 0 then
		tccWtxt[num] = word
		tccStxt[num+1] = ""
	else
		tccStxt[num+1] = sep
	end

	-- PARSING word-by-word (O(1) hash lookups)
	local low, color
	for wrd = 1, num do
		low = strlower(tccWtxt[wrd])
		if chatUPMap[low] then
			tccWtxt[wrd] = strupper(tccWtxt[wrd])
		end
		if chLocBigMap[tccWtxt[wrd]] then
			tccWtxt[wrd] = CLOCATION..tccWtxt[wrd].."|r"
		else
			color = chWordColor[low]
			if not color and tccWtxt[wrd] == "lock" then
				color = "|cff9482c9"
			end
			if color then
				tccWtxt[wrd] = color..tccWtxt[wrd].."|r"
			end
		end
	end
	if num >= 1 and tccWtxt[1] then
		local low1 = strlower(tccWtxt[1])
		if strlen(tccWtxt[1])>3 and (strsub(low1,1,3)=="wts" or strsub(low1,1,3)=="wtb") and strsub(low1,4,4)~=" " then
			tccWtxt[1] = CWTSGREEN..strupper(strsub(tccWtxt[1],1,3)).."|r "..strsub(tccWtxt[1],4)
		end
	end

	-- Merge everything back together
	message = tccStxt[1] or ""
	for i = 1, num do
		message = message..tccWtxt[i]..(tccStxt[i+1] or "")
		tccWtxt[i] = nil
		tccStxt[i] = nil
	end
	tccStxt[num+1] = nil

	message = string.gsub(message, "%+%-", "\194\177");
	message = string.gsub(message, "%-%+", "\194\177");
	message = string.gsub(message, ":%(", CLRED..":%(|r");
	message = string.gsub(message, "<AFK>", CLRED.."<AFK>|r");

	-- Restore protected hyperlinks
	if linkCount > 0 then
		message = string.gsub(message, "\1TCCLINK(%d+)\1", function(idx)
			local i = tonumber(idx)
			return (i and tccLinks[i]) or ""
		end)
		for i = 1, linkCount do tccLinks[i] = nil end
	end
  end
  return message
end


function IsIn (iitxt, iichr) -- string contains the char?
	if strlen(iichr)>0 and strlen(iitxt)>0 then	
		for iif = 1,strlen(iitxt) do 
			if strsub(iitxt,iif,iif)==strsub(iichr,1,1) then return true end 
		end
	end	
	return false
end




function CheckIfGAnn()
	return false
end

local function TCC_LearnUnit(unit)
	if not UnitExists(unit) or not UnitIsPlayer(unit) then return end
	local name = UnitName(unit)
	if not name or name == "" or name == UNKNOWN then return end
	local _, engClass = UnitClass(unit)
	if engClass and engClass ~= "" then
		TurtleChatColors_ClassData(name, engClass, UnitLevel(unit))
	end
end

local function TCC_GetKnownClassColor(hName, parsedLevel)
	if not hName or hName == "" then return CLGRAY end
	local color = TurtleChatColors_ClassData(string.upper(hName))
	if color and color ~= "" then return color end
	if HAS_CAPI_PLAYERCACHE then
		local _, cClass = C_PlayerCache.GetPlayerInfoByName(hName)
		if cClass and cClass ~= "" then
			TurtleChatColors_ClassData(hName, cClass, parsedLevel)
			return TurtleChatColors_GetClassColor(string.upper(cClass))
		end
	end
	return CLGRAY
end

function TurtleChangeGuildChat (message)
	if string.upper(message)=="F :(" or string.upper(message)=="RIP" or string.upper(message)=="F" or string.upper(message)=="FF" then message=CLRED..string.upper(message);
	elseif string.upper(strsub(message,-2))==" F" then message=strsub(message,1,-2)..CLRED.."F";
	elseif string.upper(strsub(message,-4))==" RIP" then message=strsub(message,1,-4)..CLRED..strsub(message,-3);
	elseif string.upper(strsub(message,-5))==" F :(" then message=strsub(message,1,-5)..CLRED.."F :(";
	end
	if strsub(message,1,1)=="+" then message=CLOCATION.."+|r"..strsub(message,2); end
	local a,b = string.find(message,"%[")
	local c,d = string.find(message,"%]")
	local e,f = string.find(message,"@")
	local g,h = string.find(message," ")
	if ((a and c and a<3 and b<c) or (e and g and e<3 and f<g)) and (not string.find(message,"cleanchat")) then
		local hName,gname,i
		local isBracket = (a and c and a<3 and b<c)
		if isBracket then hName = strsub(message,b+1,c-1) else hName = strsub(message,f+1,g-1); end
		if hName ~= "" and not string.find(hName, "|", 1, true) then
			gname = hName
			i = string.find(gname," "); if i then gname=strsub(gname,1,i-1) end
			i = string.find(gname,"%("); if i then gname=strsub(gname,1,i-1) end
			i = string.find(gname,"/"); if i then gname=strsub(gname,1,i-1) end		
			gname = string.upper(strsub(gname,1,1))..string.lower(strsub(gname,2)) -- first character uppercase, rest lowercase
			local level,hClass = GetGuildMemberInfo(gname)
			local hColor = CLGRAY;
			if level then 
				if not hClass then hClass=""; end
				hColor = TurtleChatColors_GetClassColor(string.upper(hClass));
			else
				hColor = TCC_GetKnownClassColor(gname, nil)
			end
			if isBracket then message = "["..hColor..hName.."|r]"..strsub(message,d+1);
			else message = "@"..hColor..hName.."|r"..strsub(message,h); end
		end
	end
	if not TurtleChatColorsDB or TurtleChatColorsDB.highlight then
		message = TCCHighlightStrs(message)
	end
	return message
end



local function TCC_LookupGuildie(hName, parsedLevel)
	local level, hClass, hZone, hNote, _, oNote = GetGuildMemberInfo(hName)
	local tccGuildie = (level ~= nil)
	if not level then level = parsedLevel end
	if not level then
		_, level = TurtleChatColors_ClassData(string.upper(hName))
		if level then
			gReadRoster()
			level, hClass, hZone, hNote, _, oNote = GetGuildMemberInfo(hName)
			tccGuildie = (level ~= nil)
		end
	end
	return level, hClass, hZone, hNote, oNote, tccGuildie
end

function TurtleChangeSystem (message)	-- special characters (must escape with %):   ( ) . % + - * ? [ ^ $
	local wasokk = false;
	local omessage = message;
	if message then	
		local a,b,c,d,e,f,g,h
		local HCstars=1
		local level, hName, hNameLink, hLevel, hClass, hColor, hKiller, hKillerLvl, hZone, hNote, oNote, hZoneCut, tccGuildie;
		local hcEnabled = (not TurtleChatColorsDB) or TurtleChatColorsDB.hc
		
		if hcEnabled and strsub(message,1,9)=="A tragedy" then 
			if not (string.find(message," natural") or string.find(message," burned") or string.find(message," drowned") or string.find(message,"in PvP")) then -- MOB death
			-- A tragedy has occurred. Hardcore/Inferno character XXX (level NN) has fallen to YY1 YY2 (level 37) in ZZZ. May this sacrifice not be forgotten. --
				hLevel=1;
				_,a = string.find(message," character ");
				b,f = string.find(message," %(level ");
				g,_ = string.find(message,"%) has fallen to");
				if not (a and b and f and g) then return CYELLOW..message end
				hName = strsub(message,a+1,b-1);
				hNameLink = "|Hplayer:"..hName.."|h"..string.upper(hName).."|h"
				_,a = string.find(message,"fallen to ");
				b,c = string.find(message," %(level ",f);
				d,e = string.find(message,"%) in ");
				h,_ = string.find(message,". May");
				if f and g then	hLevel = tonumber(strsub(message,f+1,g-1));	end
				if hLevel==60 or hLevel=="60" then h,_ = string.find(message,". They"); end
				if e and h then hZoneCut = strsub(message,e+1,h-1) end
				if a and b and c and d then
					hKiller = strsub(message,a+1,b-1);
					hKillerLvl = tonumber(strsub(message,c+1,d-1));
					if not (hKiller and hKillerLvl) then gkiir("ERROR!  hKiller / hKillerLvl = nil") end
				else hKiller="??"; hKillerLvl="?"; end
				level, hClass, hZone, hNote, oNote, tccGuildie = TCC_LookupGuildie(hName, hLevel)
				if tccGuildie and e and h then -- is in the guild, can get more info (class, location)
					if not hZone or hZone=="" then hZone = strsub(message,e+1,h-1); end
					if not hClass then hClass=""; end
					hColor = TurtleChatColors_GetClassColor(string.upper(hClass))
				else
					hColor = TCC_GetKnownClassColor(hName, hLevel); hClass=""; hNote=nil;
				end
				if hZone==nil then hZone=hZoneCut end
				if hZone==nil then hZone="??" elseif string.find(hZone,"\\'") then hZone = string.gsub(hZone, "\\'", "'") end
				if hKillerLvl==nil then gkiir("ERROR! hKillerLvl nil"); hKillerLvl="?" end
				if hLevel==nil then gkiir("ERROR! hLevel nil"); hLevel="?"; HCstars=1; else HCstars = math.floor(hLevel/10) end
				if hKillerLvl=="?" or hLevel=="?" or hLevel<10 then gkiir(CYELLOW..message);
				elseif level and tccGuildie then -- a guildie
					message = "   "..CRED..CharChain("*",HCstars)..CYELLOW.."*"..CLRED.."HC Death".."!"..CYELLOW.."*"..CRED..CharChain("*",HCstars)..": "..hColor..hNameLink..CGRAY.." ("..CWHITE..hLevel..CGRAY..") "..CLORANGE.."has fallen to:\n";
					message = message.."   "..CharChain(" ",math.floor((HCstars+1)*1.3))..CLLRED..hKiller..CDGRAY.." ("..CLRED..hKillerLvl..CDGRAY..")"..CLORANGE.." @ ".."|cFFAA9999"..hZone
					if oNote then message = message..CGRAY.." ("..oNote..")" end
					if gripmsg then message = message..grip; end
					if hNote then hNote=CGRAY.."("..hNote..")|r "; else hNote="" end 
					if gspecial and hName~=UnitName("player") and CheckIfGAnn() then 
						SendChatMessage("We lost "..CBGRAY..hLevel.."|r "..hColor..hNameLink.."|r "..hNote..": "..CLLRED..hKiller.."|r "..CLRED..hKillerLvl.."|r @ "..hZone..", F :(","GUILD"); 
						SendChatMessage("Rest In Peace brave "..hClass.."... we hope you go agane :(","WHISPER",nil,hName); 
					end
					wasokk=true;
				else -- not in guild
					message = "   "..CRED..CharChain("*",HCstars)..CYELLOW.."*"..CLRED.."HC Death"..CYELLOW.."*"..CRED..CharChain("*",HCstars)..":  "..hColor..hNameLink..CGRAY.." ("..CWHITE..hLevel..CGRAY..") "..CLORANGE.."<< ";
					message = message..CLLRED..hKiller..CDGRAY.." ("..CLRED..hKillerLvl..CDGRAY..") "..CLORANGE.."@ |cFFAA9999"..hZone
					if gripmsg then message = message..grip; end
					local rtarget="hardcore";					
					if gspecial and hName~=UnitName("player") then 
						if string.find(hKiller,"Tunnel Rat") then SendChatMessage("Tunnel rats rule!",rtarget);	end 
					end
					wasokk=true;
				end
			elseif string.find(message,"in PvP") then
			-- A tragedy has occurred. Hardcore character XXX (level NN) has fallen in PvP to XXX (level NN) in ZZZ. May this sacrifice not be forgotten. --
				local kLevel = 1
				_,a = string.find(message," character ");
				b,f = string.find(message," %(level ");
				g,_ = string.find(message,"%) has fallen");
				if not (a and b and f and g) then return CYELLOW..message end
				hName = strsub(message,a+1,b-1);
				hNameLink = "|Hplayer:"..hName.."|h"..string.upper(hName).."|h"
				_,a = string.find(message,"in PvP to ");
				b,c = string.find(message," %(level ",f);
				d,e = string.find(message,"%) in ");
				h,_ = string.find(message,". May");
				if not h then h,_ = string.find(message,". They"); end
				if e and h then hZoneCut = strsub(message,e+1,h-1) end
				if f and g then	hLevel = tonumber(strsub(message,f+1,g-1));	end
				if a and b and c and d then
					hKiller = strsub(message,a+1,b-1);
					kLevel = tonumber(strsub(message,c+1,d-1));
					if not (hKiller and kLevel) then gkiir("ERROR!  hKiller / hLevel = nil"); kLevel=1; end
				else hKiller="??"; kLevel=1; end
				level, hClass, hZone, hNote, oNote, tccGuildie = TCC_LookupGuildie(hName, hLevel)
				if tccGuildie then -- is in the guild, can get more info (class, location)
					if (not hZone or hZone=="") and e and h then hZone = strsub(message,e+1,h-1); end					
					if hClass==nil then hClass=""; end
					hColor = TurtleChatColors_GetClassColor( string.upper(hClass) );					
				else hColor=TCC_GetKnownClassColor(hName, hLevel); hClass=""; hNote=nil; end
				if hLevel==nil then gkiir("ERROR! hLevel nil"); hLevel="?"; HCstars=1; else HCstars = math.floor(hLevel/10) end
				if hZone==nil then hZone=hZoneCut end
				if hZone==nil then hZone="??" elseif string.find(hZone,"\\'") then hZone = string.gsub(hZone, "\\'", "'") end
				if hLevel=="?" or hLevel<10 then gkiir(CYELLOW..message);
				elseif level and tccGuildie then -- a guildie
					message = "   "..CRED..CharChain("*",HCstars)..CYELLOW.."*"..CLRED.."HC Death".."!"..CYELLOW.."*"..CRED..CharChain("*",HCstars)..": "..hColor..hNameLink..CGRAY.." ("..CWHITE..hLevel..CGRAY..") "..CLORANGE.."was killed in "..CLLRED.."PvP"..CLORANGE.." by:\n";
					message = message.."   "..CharChain(" ",math.floor((HCstars+1)*1.3))..CLLRED..hKiller..CGRAY.." ("..CRED..kLevel..CGRAY..") "..CLORANGE.." @ ".."|cFFAA9999"..hZone
					if oNote then message = message..CGRAY.." ("..oNote..")" end
					if gripmsg then message = message..grip; end
					if hNote then hNote=CGRAY.."("..hNote..")|r "; else hNote="" end 
					if gspecial and hName~=UnitName("player") and CheckIfGAnn() then 
						SendChatMessage("We lost "..CBGRAY..hLevel.."|r "..hColor..hNameLink.."|r "..hNote.."in PvP @ "..hZone..", F :(","GUILD"); 
						SendChatMessage("Rest In Peace brave "..hClass.."... we hope you go agane :(","WHISPER",nil,hName); 
					end
					wasokk=true;
				else -- not in guild
					message = "   "..CRED..CharChain("*",HCstars)..CYELLOW.."*"..CLRED.."HC Death"..CYELLOW.."*"..CRED..CharChain("*",HCstars)..":  "..hColor..hNameLink..CGRAY.." ("..CWHITE..hLevel..CGRAY..") "..CLORANGE.."in "..CLLRED.."PvP"..CLORANGE.." by ";
					message = message..CLLRED..hKiller..CGRAY.." ("..CRED..kLevel..CGRAY..") "..CLORANGE.." @ ".."|cFFAA9999"..hZone
					if gripmsg then message = message..grip; end
					wasokk=true;
				end
			elseif string.find(message,"natural cau") or string.find(message," burned to ") or string.find(message," has drowned") then
			-- A tragedy has occurred. Hardcore character XXX (level NN) died of natural causes in ZZ. May this sacrifice not be forgotten. --
			-- 														   ) has burned to death in ZZ. May
				local hcause = "";
				_,a = string.find(message," character ");
				b,f = string.find(message," %(level ");
				g,_ = string.find(message,"%) died");
				_,e = string.find(message,"causes in ");
				if e then hcause = CLORANGE.."natural causes"
				else
					g,_ = string.find(message,"%) has burned"); 
					_,e = string.find(message,"to death in ");
					if g then hcause = CLRED.."burned"..CLORANGE.." to death"
					else
						g,_ = string.find(message,"%) has drowned"); 
						_,e = string.find(message,"drowned in ");
						if g then hcause = CLBLUE.."drowned"
						end
					end
				end
				if not (a and b) then return CYELLOW..message end
				hName = strsub(message,a+1,b-1);
				hNameLink = "|Hplayer:"..hName.."|h"..string.upper(hName).."|h"
				if f and g then	hLevel = tonumber(strsub(message,f+1,g-1));	else hLevel=1; end
				h,_ = string.find(message,". May");
				if not h then h,_ = string.find(message,". They"); end
				if hLevel==60 or hLevel=="60" then h,_ = string.find(message,". They"); end
				level, hClass, hZone, hNote, oNote, tccGuildie = TCC_LookupGuildie(hName, hLevel)
				if tccGuildie then -- is in the guild, can get more info (class, location)
					if (not hZone or hZone=="") and e and h then hZone = strsub(message,e+1,h-1); end					
					if not hClass then hClass=""; end
					hColor = TurtleChatColors_GetClassColor( string.upper(hClass) );					
				else hColor=TCC_GetKnownClassColor(hName, hLevel); hClass=""; hNote=nil; end
				if hLevel==nil then gkiir("ERROR! hLevel nil"); hLevel="?"; HCstars=1; else HCstars = math.floor(hLevel/10) end
				if hZone==nil then hZone="??" elseif string.find(hZone,"\\'") then hZone = string.gsub(hZone, "\\'", "'") end
				if hLevel=="?" or hLevel<10 then gkiir(CYELLOW..message);
				elseif level and tccGuildie then -- a guildie
					message = "   "..CRED..CharChain("*",HCstars)..CYELLOW.."*"..CLRED.."HC Death".."!"..CYELLOW.."*"..CRED..CharChain("*",HCstars)..": "..hColor..hNameLink..CGRAY.." ("..CWHITE..hLevel..CGRAY..") "..hcause..CLORANGE.." @ ".."|cFFAA9999"..hZone
					if oNote then message = message..CGRAY.." ("..oNote..")" end
					if gripmsg then message = message..grip; end
					if hNote then hNote=CGRAY.."("..hNote..")|r "; else hNote="" end 
					if gspecial and hName~=UnitName("player") and CheckIfGAnn() then 
						SendChatMessage("We lost "..CBGRAY..hLevel.."|r "..hColor..hNameLink.."|r "..hNote.."@ "..hZone..", F :(","GUILD"); 
						SendChatMessage("Rest In Peace brave "..hClass.."... we hope you go agane :(","WHISPER",nil,hName); 
					end
					wasokk=true;
				else -- not in guild
					message = "   "..CRED..CharChain("*",HCstars)..CYELLOW.."*"..CLRED.."HC Death"..CYELLOW.."*"..CRED..CharChain("*",HCstars)..":  "..hColor..hNameLink..CGRAY.." ("..CWHITE..hLevel..CGRAY..") "..hcause..CLORANGE.." @ ".."|cFFAA9999"..hZone
					if gripmsg then message = message..grip; end
					wasokk=true;
				end
			else -- unknown death cause
				message=omessage
			end 
		-- end of Tragedy :)
		elseif hcEnabled and (strsub(message,-8)=="ey face.") and (string.find(message,"Hardcore m") or 0)>15 then 
			-- XXX has reached level YYY in Hardcore mode! As they ascend towards immortality, their glory grows! However, so too does the danger they face.
			local e,_ = string.find(message," has reached level ")
			if e then 
				hName = strsub(message,1,e-1)
				hNameLink = "|Hplayer:"..hName.."|h"..string.upper(hName).."|h"
				level, hClass, hZone, hNote, oNote, tccGuildie = TCC_LookupGuildie(hName, nil)
				if tccGuildie then hColor = TurtleChatColors_GetClassColor( string.upper(hClass or "") ) else hColor=TCC_GetKnownClassColor(hName, nil); hClass=""; hZone=""; hNote=""; end
				_,a = string.find(message,"reached level ");
				b,_ = string.find(message," in Hardcore");
				if a and b then	
					hLevel = tonumber(strsub(message,a+1,b-1)); 
					if not hLevel then gkiir("ERROR!  hLevel = nil"); hLevel=1; end
				else hLevel=1; end
				if hLevel then HCstars = math.floor(hLevel/10) else HCstars=1; end
				if hLevel=="?" or hLevel<10 then gkiir(CYELLOW..message);
				elseif level and tccGuildie then -- a guildie
					message = "   "..CDGREEN..CharChain("*",HCstars)..hColor..hNameLink..CDGREEN..CharChain("*",HCstars)..CYELLOW.." has reached level "..CDGREEN.."*"..CWHITE..hLevel..CDGREEN.."*"..CYELLOW.." in Hardcore"..CDGREEN.." @ |cFFAA9999"..(hZone or "??")..CYELLOW.." !";
					if oNote then message = message..CGRAY.." ("..oNote..")" end
					if gspecial and hName~=UnitName("player") and CheckIfGAnn() then 
						if hNote then hNote=CGRAY.." ("..hNote..")|r"; else hNote="" end 
						if hLevel>=50 then SendChatMessage("GRATS on "..CBGRAY..hLevel.."|r "..hColor..hNameLink.."|r"..hNote..", almost there!","GUILD"); 
						elseif hLevel>=20 then SendChatMessage("Grats on "..CBGRAY..hLevel.."|r "..hColor..hNameLink.."|r"..hNote.."!","GUILD"); end 
					end
					wasokk=true;
				else -- not in guild
					message = "   "..CDGREEN..CharChain("*",HCstars)..hColor..hNameLink..CDGREEN..CharChain("*",HCstars)..CYELLOW.." has reached level "..CDGREEN.."*"..CWHITE..hLevel..CDGREEN.."*"..CYELLOW.." in Hardcore!"
					wasokk=true;
				end
			else -- unknown message format
				message=omessage
			end	
		elseif hcEnabled and (strsub(message,-9)=="Immortal!") then 
			-- XXX has transcended death and reached level 60 on Hardcore mode without dying once! XXX shall henceforth be known as the Immortal! --
			a,_ = string.find(message," has transc");
			_,b = string.find(message,"reached level ");
			c,_ = string.find(message," on Hardcore");
			if a and b and c then
				hName = strsub(message,1,a-1)
				hNameLink = "|Hplayer:"..hName.."|h"..string.upper(hName).."|h"
				hLevel = tonumber(strsub(message,b+1,c-1));
				if not hLevel then gkiir("ERROR!  hLevel = nil"); hLevel=60; end
				level, hClass, hZone, hNote, oNote, tccGuildie = TCC_LookupGuildie(hName, hLevel)
				if hNote then hNote=CGRAY.." ("..hNote..")|r"; else hNote="" end 
				if tccGuildie then hColor = TurtleChatColors_GetClassColor( string.upper(hClass or "") ) else hColor=TCC_GetKnownClassColor(hName, hLevel); hClass=""; hZone=""; end
				message = "   "..CDGREEN..CharChain("*",6)..hColor..hNameLink..CDGREEN..CharChain("*",6)..CYELLOW.." has transcended death and reached level "..CDGREEN.."*"..CWHITE..hLevel..CDGREEN.."*"..CYELLOW.." on Hardcore mode without dying once! ";
				message = message..hColor..hName..CLORANGE.." shall henceforth be known as the "..CLGREEN.."IMMORTAL"..CLORANGE.." !";
				if level and gspecial and CheckIfGAnn() then 
					if tccGuildie and hName~=UnitName("player") then SendChatMessage("Grats "..hColor..hNameLink.."|r"..hNote.." on becoming a "..CLGREEN.."normie|r! "..CRED.."RIP","GUILD"); end
				end
				wasokk=true;
			end 
		elseif hcEnabled and (strsub(message,-13)=="no Challenge!") then 
			-- XXX has laughed in the face of death in the Hardcore challenge. XXX has begun the Inferno Challenge! --
			a,_ = string.find(message," has laugh");
			if a then
				hName = strsub(message,1,a-1)
				hNameLink = "|Hplayer:"..hName.."|h"..string.upper(hName).."|h"
				level, hClass, hZone, hNote, oNote, tccGuildie = TCC_LookupGuildie(hName, nil)
				if hNote then hNote=CGRAY.." ("..hNote..")|r"; else hNote="" end 
				if tccGuildie then hColor = TurtleChatColors_GetClassColor( string.upper(hClass or "") ) else hColor=TCC_GetKnownClassColor(hName, nil); hClass=""; hZone=""; end
				message = "   "..CDGREEN..CharChain("*",6)..hColor..hNameLink..CDGREEN..CharChain("*",6)..CYELLOW.." has laughed in the face of death in the "..CLRED.."Hardcore challenge"..CYELLOW..", and has begun the "..CRED.."INFERNO Challenge"..CYELLOW.."!";
				if level and gspecial and CheckIfGAnn() then 
					if tccGuildie and hName~=UnitName("player") then SendChatMessage("CONGRATULATIONS "..hColor..hNameLink.."|r"..hNote.." on "..CWHITE.."60|r!","GUILD"); end
				end
				wasokk=true;
			end 
        elseif strsub(message,1,7)=="XP gain" then 
			_,a = string.find(message," gain is");
			if a then				
				if strsub(message,-3)=="OFF" then message = strsub(message,1,a)..": "..CLRED.."OFF" else message = strsub(message,1,a)..": "..CGREEN.."ON" end
				message = CYELLOW..message
			end
			showrested(1) -- %
			wasokk=true
		elseif (strsub(message,1,15)=="Your auction of") and (strsub(message,-5)=="sold.") then 
			_,a = string.find(message,"auction of");
			b,_ = string.find(message,"sold.");
			if a and b then
				hName = strsub(message,a+2,b-2)
				message = "   "..CYELLOW..strsub(message,1,a+1)..CGREEN.."*"..CWHITE..hName..CGREEN.."*"..CYELLOW..strsub(message,b-1)
				if not TurtleChatColorsDB or TurtleChatColorsDB.ahsound then
					PlaySound("AuctionWindowClose")
				end
			end
			wasokk=true;
		else wasokk=true;
			message = CYELLOW..message;
		end	
	end
	if gspecial and omessage and wasokk==false and omessage~="" then DCFmsg("!"..CYELLOW..omessage); end
	return message;
end



function showrested(sr)
	local p="player";
	local x=UnitXP(p);
	local m=UnitXPMax(p);
	local r=GetXPExhaustion();  -- /run DEFAULT_CHAT_FRAME:AddMessage( (math.floor((GetXPExhaustion()*1000)/(UnitXPMax("player")*1.5))/10).." percent rested");
	local t
	if -1==(r or -1) then t=CLRED.."You are not rested." 
	else t="|cFF9999FFRested: "..CWHITE..(math.floor((r*1000)/(m*1.5))/10)..CGRAY.."%";end;
	if sr then t=t.."            "..CDGRAY.."macro:  "..CLGRAY.."/run showrested()" end
	DCFmsg(CSTART..t..CEND);
	if sr then
		if UnitLevel("player")<5 then DCFmsg(CLRED.."You can't chat until level "..CYELLOW.."5"..CLRED.." !"..CEND); end
	end
end


--MACRO: /run for b=0,4 do if GetBagName(b) then for s=GetContainerNumSlots(b),1,-1 do if GetContainerItemLink(b,s) then if string.find(GetContainerItemLink(b,s),"Dim Torch") then PickupContainerItem(b,s); DeleteCursorItem() end end end end end
function deletetorches() -- Deletes all Torch from the inventory when lvling survival from 1..50
    for bag=0,4 do
        if (GetBagName(bag)~=nil) then
            for slot=GetContainerNumSlots(bag),1,-1 do
				local link = GetContainerItemLink(bag,slot)
				if (link and string.find(link, "Dim Torch")) then
					PickupContainerItem(bag,slot); DeleteCursorItem()
				end
            end
        end
    end
end

function gspec(gsp) -- shows auto F / GZ message with class/location info in guildchat... only for myself! :)
	local gspold=gspecial
	if gsp==nil or gsp then gspecial=true else gspecial=false end
	local gsptxt=CLRED.."OFF"; if gspecial then gsptxt=CGREEN.."ON" end
	if gspold~=gspecial then DCFmsg(CWHITE.."TurtleChatColors"..CYELLOW.." announcements are: "..gsptxt..CEND); end
end 



local guildRosterCache = {}
local guildRosterReady = false

function gReadRoster()
	for k in pairs(guildRosterCache) do guildRosterCache[k] = nil end
	local numGuild = GetNumGuildMembers();
	for i = 1, numGuild do
		local name,_,_,level,class,zone,nnote,onote,online = GetGuildRosterInfo(i);
		if name then
			if onote == "" then onote = nil end
			if nnote == "" then nnote = nil end
			guildRosterCache[strlower(name)] = {
				level = level,
				class = class,
				zone = zone,
				nnote = nnote,
				online = online,
				onote = onote,
			}
			if class then TurtleChatColors_ClassData(name, class, level); end
		end
	end
	guildRosterReady = (numGuild > 0)
end

function GetGuildMemberInfo(gname)
	if not gname or gname == "" then return nil end
	if not guildRosterReady and GetNumGuildMembers() > 0 then
		gReadRoster()
	end
	local entry = guildRosterCache[strlower(gname)]
	if entry and (entry.class or entry.level) then
		return entry.level, entry.class, entry.zone, entry.nnote, entry.online, entry.onote
	end
	return nil
end

function searchguild(arg) -- Search text in names and notes
	GSnum = 0
	if arg and arg~="" then
		gReadRoster()
		arg = string.lower(arg)
		local numGuild = GetNumGuildMembers();
		if numGuild>0 then
			DCFmsg(CYELLOW.."Searching for:  "..CWHITE..string.upper(arg)..CGRAY.." ...")
			for i = 1, numGuild do
				local name,_,_,level,class,zone,nnote,onote,online = GetGuildRosterInfo(i); -- online: nil / 1
				if (class and name and not online) then 
					if string.find(string.lower(name),arg,1,true) then GShowGNInfo(name)
					elseif nnote and nnote~="" and string.find(string.lower(nnote),arg,1,true) then GShowGNInfo(name)
					elseif onote and onote~="" and string.find(string.lower(onote),arg,1,true) then GShowGNInfo(name)
					end
				end
			end	
			for i = 1, numGuild do
				local name,_,_,level,class,zone,nnote,onote,online = GetGuildRosterInfo(i); -- online: nil / 1
				if (class and name and online) then 
					if string.find(string.lower(name),arg,1,true) then GShowGNInfo(name)
					elseif nnote and nnote~="" and string.find(string.lower(nnote),arg,1,true) then GShowGNInfo(name)
					elseif onote and onote~="" and string.find(string.lower(onote),arg,1,true) then GShowGNInfo(name)
					end
				end
			end	
			if GSnum>0 then DCFmsg(CWHITE..GSnum..CGRAY.." member(s) listed, you can click on a "..CLGRAY.."NAME"..CGRAY.." to whisper!")
			else gkiir(CRED.."No players found!") end
		else gkiir(CRED.."You are not in a GUILD!")
		end
	else gkiir(CLRED.."As parameter, you must specify a TEXT to find!:  /gs alch")
	end
end


function GShowGNInfo(hName)
	if hName then
		local hLevel,hClass,hZone,hNote,online,oNote = GetGuildMemberInfo(hName) -- online: nil / 1
		if hLevel then
			GSnum = GSnum + 1
			local hColor = TurtleChatColors_GetClassColor(string.upper(hClass or ""))
			local hNameLink = "|Hplayer:"..hName.."|h"..string.upper(hName).."|h"
			local note = ""
			if hNote and oNote then note = CGRAY.." ("..hNote.."|r"..CLGRAY.." / "..CGRAY..oNote..")|r"
			elseif hNote then note = CGRAY.." ("..hNote..")|r"
			elseif oNote then note = CGRAY.." ("..oNote..")|r" 
			end 
			if online then online=CGRAY.." ("..CWHITE.."Online"..CGRAY..")" else online = CGRAY.." (Offline)" end
			local message="   "..CBGRAY..hLevel.."|r "..hColor..hNameLink.."|r"..note..CLORANGE.." @ "..CGREEN..(hZone or "?")..online;
			DCFmsg(message)
		end
	end
end

local TCC_CHAT_CLASS_TYPES = {
	"SAY", "YELL", "GUILD", "OFFICER", "PARTY", "PARTY_LEADER",
	"RAID", "RAID_LEADER", "RAID_WARNING", "BATTLEGROUND", "BATTLEGROUND_LEADER",
	"WHISPER", "CHANNEL1", "CHANNEL2", "CHANNEL3", "CHANNEL4", "CHANNEL5",
	"CHANNEL6", "CHANNEL7", "CHANNEL8", "CHANNEL9", "CHANNEL10",
}

local function TCC_ApplyChatClassNames(enabled)
	if not HAS_CAPI_CHATCLASS then return end
	local flag = enabled and true or false
	for i = 1, table.getn(TCC_CHAT_CLASS_TYPES) do
		SetChatColorNameByClass(TCC_CHAT_CLASS_TYPES[i], flag)
	end
end

local function TCC_InitOptionsPanel()
	if tccOptionsPanel or not HAS_CAPI_OPTIONS then return end
	local panel = CreateFrame("Frame", "TurtleChatColorsOptionsPanel")
	panel.name = "TurtleChatColors"

	local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
	title:SetPoint("TOPLEFT", 16, -16)
	title:SetText("TurtleChatColors v"..TurtleChatColorsVer)

	local sub = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
	sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -6)
	sub:SetText("Configure chat keyword highlighting, Hardcore system messages, and ClassicAPI features.")

	local checks = {}
	local items = {
		{ key = "highlight", label = "Enable chat keyword highlighting" },
		{ key = "hc", label = "Format Hardcore death & level-up system messages" },
		{ key = "rip", label = "Append 'RIP :(' suffix to Hardcore death messages" },
		{ key = "ahsound", label = "Play sound when an auction sells" },
		{ key = "classnames", label = "Color sender names by class (ClassicAPI)", requiresChatClass = true },
	}

	for i = 1, table.getn(items) do
		local item = items[i]
		local cb = CreateFrame("CheckButton", "TurtleChatColorsOptCheck"..i, panel, "OptionsCheckButtonTemplate")
		cb:SetPoint("TOPLEFT", sub, "BOTTOMLEFT", -2, -14 - (i - 1) * 30)
		local labelFS = getglobal(cb:GetName().."Text")
		if labelFS then labelFS:SetText(item.label) end
		cb.tccKey = item.key
		cb.tccRequiresChatClass = item.requiresChatClass
		cb:SetScript("OnClick", function()
			if not TurtleChatColorsDB then TurtleChatColorsDB = {} end
			local checked = this:GetChecked() and true or false
			TurtleChatColorsDB[this.tccKey] = checked
			if this.tccKey == "rip" then gripmsg = checked end
			if this.tccKey == "classnames" and HAS_CAPI_CHATCLASS then
				TCC_ApplyChatClassNames(checked)
			end
		end)
		checks[i] = cb
	end

	local statusText = panel:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
	statusText:SetPoint("TOPLEFT", sub, "BOTTOMLEFT", 0, -14 - table.getn(items) * 30 - 12)

	local function refreshPanel()
		local db = TurtleChatColorsDB or TCC_DEFAULTS
		for i = 1, table.getn(checks) do
			local cb = checks[i]
			cb:SetChecked(db[cb.tccKey] and 1 or nil)
			if cb.tccRequiresChatClass and not HAS_CAPI_CHATCLASS then
				cb:Disable()
			else
				cb:Enable()
			end
		end
		local function flag(v) return v and "ON" or "OFF" end
		statusText:SetText("ClassicAPI features: C_PlayerCache="..flag(HAS_CAPI_PLAYERCACHE)..", ChatGUID="..flag(HAS_CAPI_CHATGUID)..", NamePlate="..flag(HAS_CAPI_NAMEPLATE)..", Focus="..flag(HAS_CAPI_FOCUS)..", ClassColor="..flag(HAS_CAPI_CLASSCOLOR))
	end

	panel.refresh = refreshPanel
	panel.default = function()
		if not TurtleChatColorsDB then TurtleChatColorsDB = {} end
		for k, v in pairs(TCC_DEFAULTS) do
			TurtleChatColorsDB[k] = v
		end
		gripmsg = TurtleChatColorsDB.rip
		if HAS_CAPI_CHATCLASS then TCC_ApplyChatClassNames(TurtleChatColorsDB.classnames) end
		refreshPanel()
	end

	InterfaceOptions_AddCategory(panel)
	tccOptionsPanel = panel
end

local function TCC_ToggleSetting(key, label)
	if not TurtleChatColorsDB then TurtleChatColorsDB = {} end
	TurtleChatColorsDB[key] = not TurtleChatColorsDB[key]
	if key == "rip" then gripmsg = TurtleChatColorsDB.rip end
	local state = TurtleChatColorsDB[key] and (CGREEN.."ON") or (CLRED.."OFF")
	gkiir(label..": "..state)
end

function TCC_SlashCommandHandler(arg)
	if arg and arg~="" then
		local _,_,command,rest = string.find(arg,"^(%S+)%s*(.-)%s*$")
		if command then
			command = string.lower(command)
			if command=="dt" then
				deletetorches()
				gkiir("Deleted all 'Dim Torch' items from bags.")
				return
			elseif command=="gs" or command=="sg" then
				searchguild(rest)
				return
			elseif command=="rested" then
				showrested(1)
				return
			elseif command=="highlight" or command=="hl" then
				TCC_ToggleSetting("highlight", "Keyword highlight")
				return
			elseif command=="hc" then
				TCC_ToggleSetting("hc", "HC death/level-up formatting")
				return
			elseif command=="rip" then
				TCC_ToggleSetting("rip", "HC death RIP suffix")
				return
			elseif command=="ahsound" or command=="ah" then
				TCC_ToggleSetting("ahsound", "AH sold sound")
				return
			elseif command=="classnames" or command=="cn" then
				if not HAS_CAPI_CHATCLASS then
					gkiir("ClassicAPI SetChatColorNameByClass is not available.")
					return
				end
				TCC_ToggleSetting("classnames", "Sender class names")
				TCC_ApplyChatClassNames(TurtleChatColorsDB.classnames)
				return
			elseif command=="options" or command=="config" then
				if HAS_CAPI_OPTIONS and tccOptionsPanel and type(InterfaceOptionsFrame_OpenToCategory) == "function" then
					InterfaceOptionsFrame_OpenToCategory(tccOptionsPanel)
				else
					gkiir("AddOn Options panel requires ClassicAPI v1.27+.")
				end
				return
			elseif command=="status" then
				local db = TurtleChatColorsDB or TCC_DEFAULTS
				local function fmt(v) return v and (CGREEN.."ON|r") or (CLRED.."OFF|r") end
				gkiir("Status v"..TurtleChatColorsVer..": highlight="..fmt(db.highlight)..", hc="..fmt(db.hc)..", rip="..fmt(db.rip)..", ahsound="..fmt(db.ahsound)..", classnames="..fmt(db.classnames)..", C_PlayerCache="..fmt(HAS_CAPI_PLAYERCACHE)..", ChatGUID="..fmt(HAS_CAPI_CHATGUID)..", NamePlate="..fmt(HAS_CAPI_NAMEPLATE)..", ClassColor="..fmt(HAS_CAPI_CLASSCOLOR))
				return
			end
		end
	end
	gkiir("TurtleChatColors v"..TurtleChatColorsVer.." /tcc commands:")
	gkiir("options - Open Interface Options panel (ClassicAPI)")
	gkiir("highlight - Toggle keyword highlighting")
	gkiir("hc - Toggle HC death/level-up formatting")
	gkiir("rip - Toggle 'RIP :(' suffix on HC deaths")
	gkiir("ahsound - Toggle sound on AH sale")
	gkiir("classnames - Toggle sender class colors (ClassicAPI)")
	gkiir("status - Show current settings")
	gkiir("dt - Deletes all 'Dim Torch' from your bags")
	gkiir("rested - Shows current rested XP percentage")
	gkiir("gs <text> - Search guildmembers and notes for text (same as /gs <text>)")
end


function GSRC_SlashCommandHandler(argu)
	searchguild(argu) -- Search text in names and notes
end


function TurtleChatColors_OnLoad() 
	this:RegisterEvent("GUILD_ROSTER_UPDATE");
	this:RegisterEvent("VARIABLES_LOADED");
	this:RegisterEvent("PLAYER_LOGIN");
	this:RegisterEvent("PLAYER_ENTERING_WORLD");
	this:RegisterEvent("PLAYER_TARGET_CHANGED");
	this:RegisterEvent("UPDATE_MOUSEOVER_UNIT");
	this:RegisterEvent("PARTY_MEMBERS_CHANGED");
	this:RegisterEvent("RAID_ROSTER_UPDATE");
	SlashCmdList["TCC"] = TCC_SlashCommandHandler; -- "TCC" --> SLASH_TCCn
	SLASH_TCC1 = "/tcc"
	SLASH_TCC2 = "/turtlechatcolors"
	SlashCmdList["GSRC"] = GSRC_SlashCommandHandler; -- "GSRC" --> SLASH_GSRCn
	SLASH_GSRC1 = "/gsearch"
	SLASH_GSRC2 = "/searchguild"
	SLASH_GSRC3 = "/guildsearch"
	SLASH_GSRC4 = "/gsrc"
	SLASH_GSRC5 = "/gsrch"
	SLASH_GSRC6 = "/searchg"
	SLASH_GSRC7 = "/gs"
end

function TurtleChatColors_OnEvent(event)
	if (event == "PLAYER_LOGIN") then
		local hasCAPI = (CLASSIC_API_VERSION ~= nil)
		HAS_CAPI_PLAYERCACHE = hasCAPI and C_PlayerCache and (type(C_PlayerCache.GetPlayerInfoByName) == "function") and true or false
		HAS_CAPI_CHATGUID = hasCAPI and (type(GetCurrentChatGUID) == "function") and (type(GetPlayerInfoByGUID) == "function") and true or false
		HAS_CAPI_NAMEPLATE = hasCAPI and (C_NamePlate ~= nil) and true or false
		HAS_CAPI_FOCUS = hasCAPI and (type(FocusUnit) == "function") and true or false
		HAS_CAPI_CHATCLASS = hasCAPI and (type(SetChatColorNameByClass) == "function") and true or false
		HAS_CAPI_CLASSCOLOR = hasCAPI and C_ClassColor and (type(C_ClassColor.GetClassColor) == "function") and true or false
		HAS_CAPI_OPTIONS = hasCAPI and (type(InterfaceOptions_AddCategory) == "function") and true or false
		if HAS_CAPI_NAMEPLATE then
			this:RegisterEvent("NAME_PLATE_UNIT_ADDED")
		end
		if HAS_CAPI_FOCUS then
			this:RegisterEvent("PLAYER_FOCUS_CHANGED")
		end
		if HAS_CAPI_CHATCLASS and TurtleChatColorsDB and TurtleChatColorsDB.classnames then
			TCC_ApplyChatClassNames(true)
		end
		if HAS_CAPI_OPTIONS then
			TCC_InitOptionsPanel()
		end
	end
	if ((event == "PLAYER_ENTERING_WORLD") or (event == "PLAYER_LOGIN")) and (TurtleChatColorsHooked==false) then 
		TurtleChatColorsHooked = true
		TurtleChatColors_OrigChatFrame_OnEvent = ChatFrame_OnEvent;
		ChatFrame_OnEvent = TurtleChatColors_ChatFrame_OnEvent;
	end
	if (event == "VARIABLES_LOADED") then 
		if not TurtleChatColorsDB then TurtleChatColorsDB = {} end
		for k, v in pairs(TCC_DEFAULTS) do
			if TurtleChatColorsDB[k] == nil then TurtleChatColorsDB[k] = v end
		end
		gripmsg = TurtleChatColorsDB.rip
		SetWhoToUI(0);
		GuildRoster(); 
	end	
	if (event == "GUILD_ROSTER_UPDATE") then gReadRoster(); end
	if (event == "PLAYER_TARGET_CHANGED") then TCC_LearnUnit("target"); end
	if (event == "UPDATE_MOUSEOVER_UNIT") then TCC_LearnUnit("mouseover"); end
	if (event == "PLAYER_FOCUS_CHANGED") then TCC_LearnUnit("focus"); end
	if (event == "NAME_PLATE_UNIT_ADDED") and arg1 then TCC_LearnUnit(arg1); end
	if (event == "PARTY_MEMBERS_CHANGED") then
		for i = 1, 4 do TCC_LearnUnit("party"..i) end
	end
	if (event == "RAID_ROSTER_UPDATE") then
		for i = 1, 40 do TCC_LearnUnit("raid"..i) end
	end
end


function TurtleChatColors_ChatFrame_OnEvent(event)
-- arg1 is the actual message
-- arg2 is the player name
	local origArg1 = arg1
	if HAS_CAPI_CHATGUID and arg2 and arg2 ~= "" and strsub(event, 1, 9) == "CHAT_MSG_" and event ~= "CHAT_MSG_SYSTEM" then
		if not TurtleChatColors_Names[string.upper(arg2)] then
			local guid = GetCurrentChatGUID()
			if guid then
				local _, engClass = GetPlayerInfoByGUID(guid)
				if engClass and engClass ~= "" then
					TurtleChatColors_ClassData(arg2, engClass, nil)
				end
			end
		end
	end
	local hl = (not TurtleChatColorsDB) or TurtleChatColorsDB.highlight
	if (event == "CHAT_MSG_SYSTEM") then
		local sysresult = TurtleChangeSystem(arg1)
		if sysresult==nil or sysresult=="" then return end
		arg1 = sysresult
	elseif hl and (event == "CHAT_MSG_CHANNEL") and arg9 then --text, playerName, languageName, channelName, playerName2, specialFlags, zoneChannelID, channelIndex, channelBaseName
		if arg9=="World" then arg1 = TCCHighlightStrs(arg1)
		elseif strsub(arg9,1,5)=="Trade"   then arg1 = TCCHighlightStrs(arg1)
		elseif strsub(arg9,1,7)=="General" then arg1 = TCCHighlightStrs(arg1)
		elseif strsub(arg9,1,7)=="Looking" then arg1 = TCCHighlightStrs(arg1)
		end
	elseif hl and (event == "CHAT_MSG_HARDCORE") then
		arg1 = TCCHighlightStrs(arg1)
	elseif (event == "CHAT_MSG_GUILD") then
		arg1 = TurtleChangeGuildChat(arg1)
	end
	
	TurtleChatColors_OrigChatFrame_OnEvent(event);
	arg1 = origArg1
end


function TurtleChatColors_ClassData(arg2, class, level )
	if arg2 then arg2 = string.upper(arg2); end		-- NAME
	if class then class = string.upper(class); end	-- CLASS
	if not TurtleChatColors_Names then TurtleChatColors_Names = {}; end
	if not TurtleChatColors_Level then TurtleChatColors_Level = {}; end
	if not arg2 then return ""; end

	if not class then  -- only name --> return with classcolor, level
		local color = TurtleChatColors_Names[arg2]
		if color then
			if pfUI and pfUI.chat then if pfUI.chat.classcolor then if pfUI.chat.classcolor~=1 then color=CGUILD; end end end
			return color, TurtleChatColors_Level[arg2]; 
		end
		return "";
	end
    -- NOT FOUND, have to check if I already have the name there...
    local found = TurtleChatColors_Names[arg2] and (TurtleChatColors_Level[arg2] == level) or nil
	--only get here if I don't find the name in my dbase.
	if not found then
		--if (not class) and arg2 then SendWho("n-\""..string.lower(arg2).."\"") end -- for later: doing a /who for the player and waiting for the answer in "CHAT_MSG_SYSTEM"
		local color = TurtleChatColors_GetClassColor( class );
		--if class then gkiir(arg2.." = "..class) else gkiir(arg2.." = ???") end
		TurtleChatColors_Names[arg2] = color;
		if level then
			TurtleChatColors_Level[arg2] = level
		else
			TurtleChatColors_Level[arg2] = 0
		end
	end
	return "";
end

-- Class-colorz
CB_CLASS_MAGE     =	"MAGE";
CB_CLASS_WARLOCK  =	"WARLOCK";
CB_CLASS_PRIEST   =	"PRIEST";
CB_CLASS_DRUID    =	"DRUID";
CB_CLASS_SHAMAN   =	"SHAMAN";
CB_CLASS_PALADIN  =	"PALADIN";
CB_CLASS_ROGUE    =	"ROGUE";
CB_CLASS_HUNTER   =	"HUNTER";
CB_CLASS_WARRIOR  =	"WARRIOR";
if (GetLocale()=="deDE") then
CB_CLASS_MAGE = "MAGIER";
CB_CLASS_WARLOCK = "HEXENMEISTER";
CB_CLASS_PRIEST = "PRIESTER";
CB_CLASS_DRUID = "DRUIDE";
CB_CLASS_SHAMAN = "SCHAMANE";
CB_CLASS_PALADIN = "PALADIN";
CB_CLASS_ROGUE = "SCHURKE";
CB_CLASS_HUNTER = "J�GER";
CB_CLASS_WARRIOR = "KRIEGER";
end

function TurtleChatColors_GetClassColor( class )
	local token = nil
	local classcolor = CGUILD;
	--coloring class text (support both localized CB_CLASS_* and English class tokens from UnitClass/C_PlayerCache)
	if (class == CB_CLASS_MAGE or class == "MAGE") then
		token = "MAGE"; classcolor = "|cff69ccf0";
	elseif (class == CB_CLASS_WARLOCK or class == "WARLOCK") then
		token = "WARLOCK"; classcolor = "|cff9482c9";
	elseif (class == CB_CLASS_PRIEST or class == "PRIEST") then
		token = "PRIEST"; classcolor = "|cffffffff";
	elseif (class == CB_CLASS_DRUID or class == "DRUID") then
		token = "DRUID"; classcolor = "|cffff7d0a";
	elseif (class == CB_CLASS_SHAMAN or class == "SHAMAN") then
		token = "SHAMAN"; classcolor = "|cff0070de";
	elseif (class == CB_CLASS_PALADIN or class == "PALADIN") then
		token = "PALADIN"; classcolor = "|cfff58cba";
	elseif (class == CB_CLASS_ROGUE or class == "ROGUE") then
		token = "ROGUE"; classcolor = "|cfffff569";
	elseif (class == CB_CLASS_HUNTER or class == "HUNTER") then
		token = "HUNTER"; classcolor = "|cffabd473";
	elseif (class == CB_CLASS_WARRIOR or class == "WARRIOR") then
		token = "WARRIOR"; classcolor = "|cffc79c6e";
	end
	if HAS_CAPI_CLASSCOLOR and token then
		local c = C_ClassColor.GetClassColor(token)
		if c and c.GenerateHexColorMarkup then
			local markup = c:GenerateHexColorMarkup()
			if markup and markup ~= "" then return markup end
		end
	end
	return classcolor;
end


-- IsQuestFlaggedCompleted(QID)
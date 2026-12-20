local gibbed_spawner_count = 1
local gibbed_spawner_type = "flyer"
local gibbed_spawner_types =
{

  "civilian_male", "civilian_generic", "civilian_female", "bw_scientist_2008", "nis_bw_scientist_2008",
  "bw_scientist_high_clearance","bw_scientist_high_clearance_mod","ChopShopCharacterTemplate",
  "mission_disguise_gerrard", "mission_disguise_scientist","mission_disguise_archer","mission_disguise_mole1", "mission_disguise_mole2","mission_disguise_koenig","mission_evolved_koenig",

--Infected
"Brawler","BrawlerArmoured","BrawlerEvader","SummonedBrawler","UndergroundBrawler","BrawlerPackLeader",
"Infected1Pedestrian","Infected1FemalePedestrian","AI_Infected1_Male1","Infected1AI","infected3_Slammer",
"infected3_Slammer_Buff","infected3_Hammerer","infected3_Hammerer_Buff","flyer","nis_flyer","Hydra","MotherHydra",
"Leader","behemoth",

--evolved
"mission_evolved_runner1","mission_evolved_runner3",
"mission_evolved_whipfist","mission_evolved_gerrard","mission_evolved_archer","mission_evolved_mole","mission_evolved_gerrard",
"mission_evolved_messenger","mission_evolved_officer","mission_evolved_scientist","evolved_basic_generic","evolved_lancer_generic","evolved_tornado_generic","evolved_lancer_dana","evolved_tornado_dana","evolved_basic_dana",


--military
  "Soldier", "RocketSoldier", "SoldierHeadGearGasMask", "SoldierHeadGear",
  "SoldierHeadGearGasMaskNoSatchels", "SoldierPedestrian",
  "SoldierCollectibleRagdollTemplate", "BlackwatchBaseDestruction", "KeyCommander",
  "Blackwatch", "nis_Blackwatch", "BlackwatchCommander", "BlackwatchNoRifle",
  "SuperSoldier", "OrionSuperSoldier", "uav",
  "BlackwatchPilot", "BwOfficer", "TheHunter", "BwOfficerFull","BwOfficerFullNoGun","BwOfficerFullV2","BwOfficerFullV2NoGun","BwOfficerFullV3","BwOfficerFullV3NoGun","bw_plain_clothes_01","bw_plain_clothes_02", "riley", "nis_riley",

--vehicles
  "apc_m2_marine", "apc_m2_blackwatch",
  "bw_scientist_high_clearance","tank_ram_blackwatch","tank_ram_thermobolic_blackwatch","tank_ram_thermobolic_blackwatch_fast","tank_ram_thermobolic_blackwatch_fast_trigger",
  "heli_bh_marine_rocket", "heli_bh_marine_empty", "heli_bh_marine",
  "heli_bh_blackwatch_thermobaric_empty", "heli_bh_blackwatch_thermobaric",
  "heli_bh_blackwatch_supersoldier", "heli_bh_blackwatch_rocket",
  "heli_bh_blackwatch_empty", "heli_bh_blackwatch_empty_fix",
  "heli_bh_blackwatch", "heli_bh_blackwatch_thermobaric_empty", "heli_bh_blackwatch_thermobaric",

--this will crash the game / not gonna work correctly if spawned with ai_Spawn_CPP
--for non managed spawn
--[[
"alex_boss", "alex_regular", "pustule", "snifferTrailer", "snifferTrailerPercepM22","hunting_target",
"nis_randall", "nis_specialist", "Ambient_CubeVan001", "Ambient_CubeVan_Husk001","Ambient_LMV001",
"Ambient_LMV_Husk001","Ambient_Sedan001","Ambient_Sedan_Husk001","Ambient_Sedan002","Ambient_Sedan_Husk002",
"Ambient_SUV001","Ambient_SUV_Husk001",
--]]
  
  
}

function gibbed_Spawner_Spawn()
  for i = 1, gibbed_spawner_count, 1 do
    npcnum = npcnum or 0
    npcnum = npcnum + 1
    local pos = ai_GetCentrePos()
    local mob = ai_Spawn_CPP("gibbed_spawned_" .. npcnum, gibbed_spawner_type, pos, Vector(0, 0, 1))
  end
end

function gibbed_Spawner_Spawn_Safe()
  gibbed_Spawner_Spawn()
  --[[--
  local status, result = pcall(gibbed_Spawner_Spawn)
  table.insert(Pause_Debug_Options_Buttons, 1, {Label = "@" .. tostring(status), Function = "dummy_for_error"})
  table.insert(Pause_Debug_Options_Buttons, 2, {Label = "@" .. tostring(result), Function = "dummy_for_error"})
  --]]--
end

function gibbed_Spawner_SetCount(target)
  gibbed_spawner_count = tonumber(target)
end

function gibbed_Spawner_GetCount()
  return tostring(gibbed_spawner_count)
end

function gibbed_Spawner_SetType(target)
  gibbed_spawner_type = target
end

function gibbed_Spawner_GetType()
  return gibbed_spawner_type
end

function gibbed_Spawner_GenerateTypeEntries()
  local entries = {}
  for i, v in ipairs(gibbed_spawner_types)do
    table.insert(entries, {Name = v, Value = v})
  end
  return entries
end

--//////////////////////////////////////////////////////////////////////////
--//////////////////////////////////////////////////////////////////////////]
--From here, are your available functions. you can create news or use these
--//////////////////////////////////////////////////////////////////////////
--//////////////////////////////////////////////////////////////////////////
function DisableStrikeTeams()
ai_EnableStrikeTeams(false)
end
function gibbed_Spawner_GetCount()
  return tostring(gibbed_spawner_count)
end
function BladeTransformationbeta()
  --bladeTransformationbeta

  slowdown2 = true
  go_ClearMotionTree(PLAYER)
  go_SetDamageable(PLAYER, false)
    go_SetVisibility(PLAYER, false, false)
    go_SetUninterruptible(PLAYER, true)
  phys_EnablePhysics(PLAYER, false)
  if go_HasTag(ALEX_BOSS_PACKAGE,"TempPlayer") then
  	go_KillCharacter(ALEX_BOSS_PACKAGE)
  end
  ALEX_BOSS_PACKAGE = ai_NonManaged_Spawn_CPP("ALEX_BOSS_PACKAGE", "alex_boss", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
  ai_SetPersistent(ALEX_BOSS_PACKAGE, true)
  cm_SetCameraAvatar(0, ALEX_BOSS_PACKAGE)
  go_AddTag(ALEX_BOSS_PACKAGE, "TempPlayer")
  go_Teleport(PLAYER, go_GetPosition(ALEX_BOSS_PACKAGE) + go_GetOrientation(ALEX_BOSS_PACKAGE), go_GetOrientation(ALEX_BOSS_PACKAGE))
  go_PlayMotionBranchByPath(ALEX_BOSS_PACKAGE, "//alex_boss/scripted/bladeTransformation", -10, false)
  sm_StartTimer(6.0, "EndSpike()")
  schedule(4.2, cm_Reset)
  --end

  if go_HasTag(ALEX_BOSS_PACKAGE, "TempPlayer") then
  if go_IsValid(ai_GetTarget(PLAYER)) then
  	go_Teleport(PLAYER, go_GetPosition(ai_GetTarget(PLAYER)), go_GetOrientation(ALEX_BOSS_PACKAGE))
  else
  	go_Teleport(PLAYER, go_GetPosition(ALEX_BOSS_PACKAGE) + go_GetOrientation(ALEX_BOSS_PACKAGE) * 2, go_GetOrientation(ALEX_BOSS_PACKAGE))
  end
  go_PlayMotionBranchByPath(PLAYER, "//prototype_grapple/grapples/alex_boss/player/player_lock/lock_player", -10, false)

  if slowdown2 == true then
  	go_SlowMotion(1)
  end
  end

  function StartSlowDown2()
  slowdown2 = true
  end


  function EndSpike()
  go_SlowMotion(1)
  go_RemoveTag(ALEX_BOSS_PACKAGE, "TempPlayer")
  go_Teleport(PLAYER, go_GetPosition(ALEX_BOSS_PACKAGE), go_GetOrientation(ALEX_BOSS_PACKAGE))
  go_KillCharacter(ALEX_BOSS_PACKAGE)
  go_ClearMotionTree(PLAYER)
  go_SetVisibility(PLAYER, true, true)
  phys_EnablePhysics(PLAYER, true)
  go_SetDamageable(PLAYER, true)
    go_SetUninterruptible(PLAYER, false)
  cm_SetCameraAvatar(0, PLAYER)
  tableOfAllRezoPaths = nil
  end
end
function WhipfistTransformbeta()
  --whipfistTransformbeta

  	slowdown2 = true
  	go_ClearMotionTree(PLAYER)
  	go_SetDamageable(PLAYER, false)
    	go_SetVisibility(PLAYER, false, false)
    	go_SetUninterruptible(PLAYER, true)
  	phys_EnablePhysics(PLAYER, false)
  	if go_HasTag(ALEX_BOSS_PACKAGE,"TempPlayer") then
  		go_KillCharacter(ALEX_BOSS_PACKAGE)
  	end
  	ALEX_BOSS_PACKAGE = ai_NonManaged_Spawn_CPP("ALEX_BOSS_PACKAGE", "alex_boss", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
  	ai_SetPersistent(ALEX_BOSS_PACKAGE, true)
  	cm_SetCameraAvatar(0, ALEX_BOSS_PACKAGE)
  	go_AddTag(ALEX_BOSS_PACKAGE, "TempPlayer")
  	go_Teleport(PLAYER, go_GetPosition(ALEX_BOSS_PACKAGE) + go_GetOrientation(ALEX_BOSS_PACKAGE), go_GetOrientation(ALEX_BOSS_PACKAGE))
  	go_PlayMotionBranchByPath(ALEX_BOSS_PACKAGE, "//alex_boss/main/ground/transformation/whipfistTransform", -10, false)
  	sm_StartTimer(7.0, "EndSpike()")
  	schedule(6.5, cm_Reset)
  --end

  if go_HasTag(ALEX_BOSS_PACKAGE, "TempPlayer") then
  	if go_IsValid(ai_GetTarget(PLAYER)) then
  		go_Teleport(PLAYER, go_GetPosition(ai_GetTarget(PLAYER)), go_GetOrientation(ALEX_BOSS_PACKAGE))
  	else
  		go_Teleport(PLAYER, go_GetPosition(ALEX_BOSS_PACKAGE) + go_GetOrientation(ALEX_BOSS_PACKAGE) * 2, go_GetOrientation(ALEX_BOSS_PACKAGE))
  	end
  	go_PlayMotionBranchByPath(PLAYER, "//prototype_grapple/grapples/alex_boss/player/player_lock/lock_player", -10, false)

  	if slowdown2 == true then
          go_SlowMotion(1)
      end
  end

  function StartSlowDown2()
      slowdown2 = true
  end


  function EndSpike()
  	go_SlowMotion(1)
  	go_RemoveTag(ALEX_BOSS_PACKAGE, "TempPlayer")
  	go_Teleport(PLAYER, go_GetPosition(ALEX_BOSS_PACKAGE), go_GetOrientation(ALEX_BOSS_PACKAGE))
  	go_KillCharacter(ALEX_BOSS_PACKAGE)
  	go_ClearMotionTree(PLAYER)
  	go_SetVisibility(PLAYER, true, true)
  	phys_EnablePhysics(PLAYER, true)
  	go_SetDamageable(PLAYER, true)
    	go_SetUninterruptible(PLAYER, false)
  	cm_SetCameraAvatar(0, PLAYER)
  	tableOfAllRezoPaths = nil
  end
end
function UnlockPlayer()
  go_ClearMotionTree(PLAYER)
end
function Mass100()
  go_SetMassMeter(PLAYER, 100)
end
function Mass200()
  go_SetMassMeter(PLAYER, 200)
end
function Mass300()
  go_SetMassMeter(PLAYER, 300)
end
--==========================================================================================================================================================================================
--==========================================================================================================================================================================================
--==========================================================================================================================================================================================
function GO_SPAWN_SUPERSOLDIER()
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "SUPERSOLDIER_PACKAGE" .. util_GetUniqueName(), "SuperSoldier", pos, Vector( 0, 0, 1 ), "" )
  --SUPERSOLDIER_PACKAGE = ai_NonManaged_Spawn_CPP("SUPERSOLDIER_PACKAGE", "SuperSoldier", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
end
function GO_SPAWN_BRAWLEREVADER()
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "BRAWLEREVADER_PACKAGE" .. util_GetUniqueName(), "BrawlerEvader", pos, Vector( 0, 0, 1 ), "" )
  --BRAWLEREVADER_PACKAGE = ai_NonManaged_Spawn_CPP("BRAWLEREVADER_PACKAGE", "BrawlerEvader", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
end
function GO_SPAWN_INFECTED3_HAMMERER()
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "INFECTED3_HAMMERER_PACKAGE" .. util_GetUniqueName(), "infected3_Hammerer", pos, Vector( 0, 0, 1 ), "" )
  --INFECTED3_HAMMERER_PACKAGE = ai_NonManaged_Spawn_CPP("INFECTED3_HAMMERER_PACKAGE", "infected3_Hammerer", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
end
function GO_SPAWN_INFECTED3_SLAMMER()
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "INFECTED3_SLAMMER_PACKAGE" .. util_GetUniqueName(), "infected3_Slammer", pos, Vector( 0, 0, 1 ), "" )
  --INFECTED3_SLAMMER_PACKAGE = ai_NonManaged_Spawn_CPP("INFECTED3_SLAMMER_PACKAGE", "infected3_Slammer", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
end
function GO_SPAWN_INFECTED3_HAMMERER_BUFF()
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "INFECTED3_HAMMERER_BUFF_PACKAGE" .. util_GetUniqueName(), "infected3_Slammer_Buff", pos, Vector( 0, 0, 1 ), "" )
  --INFECTED3_HAMMERER_BUFF_PACKAGE = ai_NonManaged_Spawn_CPP("INFECTED3_HAMMERER_BUFF_PACKAGE", "infected3_Slammer_Buff", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
end
function GO_SPAWN_INFECTED3_SLAMMER_BUFF()
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "INFECTED3_SLAMMER_BUFF_PACKAGE" .. util_GetUniqueName(), "infected3_Hammerer_Buff", pos, Vector( 0, 0, 1 ), "" )
  --INFECTED3_SLAMMER_BUFF_PACKAGE = ai_NonManaged_Spawn_CPP("INFECTED3_SLAMMER_BUFF_PACKAGE", "infected3_Hammerer_Buff", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
end
function GO_SPAWN_EVOLVED_LANCER()
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "EVOLVED_LANCER_GENERIC_PACKAGE" .. util_GetUniqueName(), "evolved_lancer_generic", pos, Vector( 0, 0, 1 ), "" )
  --EVOLVED_LANCER_GENERIC_PACKAGE = ai_NonManaged_Spawn_CPP("EVOLVED_LANCER_GENERIC_PACKAGE", "evolved_lancer_generic", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
end
function GO_SPAWN_EVOLVED_BASIC_GENERIC()
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "EVOLVED_BASIC_GENERIC_PACKAGE" .. util_GetUniqueName(), "evolved_basic_generic", pos, Vector( 0, 0, 1 ), "" )
  --EVOLVED_BASIC_GENERIC_PACKAGE = ai_NonManaged_Spawn_CPP("EVOLVED_BASIC_GENERIC_PACKAGE", "evolved_basic_generic", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
end
function GO_SPAWN_EVOLVED_WHIPFIST_GIRL()
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "MISSION_EVOLVED_WHIPFIST_PACKAGE" .. util_GetUniqueName(), "mission_evolved_whipfist", pos, Vector( 0, 0, 1 ), "" )
  --MISSION_EVOLVED_WHIPFIST_PACKAGE = ai_NonManaged_Spawn_CPP("MISSION_EVOLVED_WHIPFIST_PACKAGE", "mission_evolved_whipfist", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
end
function GO_SPAWN_EVOLVEDRUNNER()
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "MISSION_EVOLVED_RUNNER_PACKAGE" .. util_GetUniqueName(), "mission_evolved_runner", pos, Vector( 0, 0, 1 ), "" )
  --MISSION_EVOLVED_RUNNER_PACKAGE = ai_NonManaged_Spawn_CPP("MISSION_EVOLVED_RUNNER_PACKAGE", "mission_evolved_runner", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
end
function GO_SPAWN_EVOLVEDRUNNER1()
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "MISSION_EVOLVED_RUNNER1_PACKAGE" .. util_GetUniqueName(), "mission_evolved_runner1", pos, Vector( 0, 0, 1 ), "" )
  --MISSION_EVOLVED_RUNNER1_PACKAGE = ai_NonManaged_Spawn_CPP("MISSION_EVOLVED_RUNNER1_PACKAGE", "mission_evolved_runner1", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
end
function GO_SPAWN_EVOLVEDRUNNER3()
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "MISSION_EVOLVED_RUNNER3_PACKAGE" .. util_GetUniqueName(), "mission_evolved_runner3", pos, Vector( 0, 0, 1 ), "" )
  --MISSION_EVOLVED_RUNNER3_PACKAGE = ai_NonManaged_Spawn_CPP("MISSION_EVOLVED_RUNNER3_PACKAGE", "mission_evolved_runner3", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
end
function GO_SPAWN_ALEX_REGULAR()
--ALEX_REGULAR_PACKAGE = ai_NonManaged_Spawn_CPP("ALEX_REGULAR_PACKAGE", "alex_regular", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
local pos,dir = ai_GetCentrePos()
ai_NonManaged_Spawn_CPP( "ALEX_REGULAR_PACKAGE" .. util_GetUniqueName(), "alex_regular", pos, Vector( 0, 0, 1 ), "" )
end
function GO_SPAWN_ALEXBOSS()
--finalMercerGOH = ai_NonManaged_Spawn_CPP("finalMercerGOH", "alex_boss", go_GetPosition(PLAYER), go_GetOrientation(PLAYER), "")
local pos,dir = ai_GetCentrePos()
finalMercerGOH = ai_NonManaged_Spawn_CPP( "finalMercerGOH" .. util_GetUniqueName(), "alex_boss", pos, Vector( 0, 0, 1 ), "" )
end
--==========================================================================================================================================================================================
--==========================================================================================================================================================================================
--==========================================================================================================================================================================================
function GO_TELEPORT_TO_WAYPOINT()
go_Teleport(PLAYER, fes_GetWayPointPos(), fes_GetWayPointPos())
--go_Teleport(ai_GetTarget(PLAYER), fes_GetWayPointPos(), fes_GetWayPointPos())
end
function TellAmbientSystemToFlushEverthing()
mms_PurgeAmbientPackages()
WaitFrames(2)
mms_DestroyAmbientStreamGroups()
end
function ALEX_BOSS_ENRAGE()
	local body = go_GetGrabbedObject(PLAYER, "AlexBody")
	go_PlayMotionBranchByPath(body, "//motioneffects/character_body_effects/enrage_mode/alex_boss/on", -10, false)
end
function GO_SETHEALTH()
go_SetHealth(PLAYER,5000)
end


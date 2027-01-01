-- Aizo V3: the debug menu, sorted into groups.
-- A group is a list: each row has a name (shown) and a job (run when it is chosen).

Aizo_Rows = {} -- number -> { name, job }
Aizo_Jobs = {} -- name -> job

local function Put(base, rows)
  local ids = ""
  for i, row in ipairs(rows) do
    Aizo_Rows[base + i] = row
    Aizo_Jobs[row[1]] = row[2]
    ids = ids .. (base + i) .. ","
  end
  return ids
end

function Aizo_Label(id)
  local row = Aizo_Rows[tonumber(id)]
  return row and row[1] or "@?"
end

function Aizo_Run(name)
  local job = Aizo_Jobs[name]
  if job then
    job()
  end
end

-- ---------------------------------------------------------------- missions
-- the story in the order in which it is played (the order comes from the game's own unlock table)
local STORY = {
  { "story_intro1", "MEET YOUR MAKER" },
  { "story_intro2", "RESURRECTION" },
  { "story_l1", "THE STRONG SURVIVE" },
  { "story_c1", "OPERATION FLYTRAP" },
  { "story_a1", "BRAIN DRAIN" },
  { "story_a2", "PROJECT LONG SHADOW" },
  { "story_a3", "THE LAB RAT" },
  { "story_c2", "FEEDING TIME" },
  { "story_c3", "SALVATION" },
  { "story_b2", "THE MAD SCIENTIST" },
  { "story_b3", "ORION PHASE TWO" },
  { "story_m1", "NATURAL SELECTION" },
  { "story_l2pre", "THE AIRBRIDGE" },
  { "story_l2", "ENEMIES AND ALLIES" },
  { "story_d3", "THE WHITE LIGHT" },
  { "story_e1", "TAKING THE CASTLE" },
  { "story_e2", "A MAZE OF BLOOD" },
  { "story_e3", "ALPHA WOLF" },
  { "story_f1", "A STRANGER AMONG US" },
  { "story_f2", "A NEST OF VIPERS" },
  { "story_m2", "FALL FROM GRACE" },
  { "story_l3pre", "THE DESCENT" },
  { "story_l3", "PREDATOR AND PREY" },
  { "story_h1", "BURNED FROM MEMORY" },
  { "story_g1", "LAST RESORT" },
  { "story_g2", "FLY IN THE OINTMENT" },
  { "story_g3", "OPERATION FIREHAWK" },
  { "story_i1", "DIVINE INTERVENTION" },
  { "story_i3", "LOST IN THE SYSTEM" },
  { "story_m3", "A LABOR OF LOVE" },
  { "story_FinalBoss", "MURDER YOUR MAKER (FINAL BOSS)" },
}
local KINDS = {
  { "fi", "Facility Infiltration" },
  { "it", "Infected Transport" },
  { "re", "Recovery" },
  { "sc", "Scientist Consume" },
  { "vc", "Vehicle Commander" },
  { "la", "Lair" },
  { "ra", "Rampage" },
}

local function Go(mission)
  return function()
    mms_DebugStartMission(mission)
  end
end

local function Story(base, first, last)
  local rows = {}
  for i = first, last do
    rows[#rows + 1] = { string.format("@%02d. %s", i, STORY[i][2]), Go(STORY[i][1]) }
  end
  return Put(base, rows)
end

-- every mission the game knows that is not in the story: zone "yz", "gz", "rz", or nil for all the others
local function Side(base, zone)
  local story, found = {}, {}
  for _, m in ipairs(STORY) do
    story[string.lower(m[1])] = true
  end
  for i = 0, fe_GetNumMissions() - 1 do
    local name = fe_GetMissionName(i)
    if type(name) == "string" and name ~= "" and not story[string.lower(name)] then
      local low = string.lower(name)
      local z, kind, number = string.match(low, "^([ygr]z)_(%a+)_?(%d+)$")
      if not z then
        z = string.match(low, "^ow_(%a)%a+_black_net") or string.match(low, "^([ygr])z_")
        if z then z = z .. "z" end
      end
      if z == zone then
        local order, title = 50, name
        for k, v in ipairs(KINDS) do
          if v[1] == kind then
            order, title = k, v[2] .. " " .. number .. "  (" .. name .. ")"
          end
        end
        found[#found + 1] = { "@" .. title, Go(name), string.format("%02d%s", order, low) }
      end
    end
  end
  table.sort(found, function(a, b) return a[3] < b[3] end)
  return Put(base, found)
end

function Aizo_List_Story1() return Story(1000, 1, 12) end
function Aizo_List_Story2() return Story(1100, 13, 21) end
function Aizo_List_Story3() return Story(1200, 22, 31) end
function Aizo_List_SideY() return Side(2000, "yz") end
function Aizo_List_SideG() return Side(3000, "gz") end
function Aizo_List_SideR() return Side(4000, "rz") end
function Aizo_List_Other() return Side(5000, nil) end

-- ---------------------------------------------------------------- the other groups
local function Event(name)
  return function()
    fe_SetScreenResultScenarioEvent(name)
  end
end

function Aizo_List_Control()
  return Put(6000, {
    { "@Complete Mission", Event("DEBUG_CompleteMission") },
    { "@Restart Mission", function() mms_DebugRestartMission() end },
    { "@Close Mission", function() mms_DebugCloseMission() end },
    { "@Fail Stage", Event("DEBUG_FailStage") },
    { "@Checkpoint: Next", Event("DEBUG_CheckpointNext") },
    { "@Checkpoint: Previous", Event("DEBUG_CheckpointPrev") },
    { "@Checkpoint: Restore", Event("DEBUG_CheckpointRestore") },
    { "@Reset ALL Missions", function() mms_DebugResetAllMissions() end },
  })
end

function Aizo_List_Player()
  return Put(6100, {
    { "@Mass: Full", function() fes_AddPheromones() end },
    { "@Mass: 300", function() Mass300() end },
    { "@Mass: 200", function() Mass200() end },
    { "@Mass: 100", function() Mass100() end },
    { "@Set Health", function() GO_SETHEALTH() end },
    { "@Immortality On / Off", function() fe_TogglePlayerImmortality() end },
    { "@Give 5000 EP", function() ep_AwardEP(5000) end },
    { "@Next Level -1", function() fes_NextLevelMinusOne() end },
    { "@Unlock Player", function() UnlockPlayer() end },
    { "@Fake New Game+", function() fes_FakeNewGamePlus() end },
  })
end

function Aizo_List_Boss()
  return Put(6200, {
    { "@Blade Transformation (Beta)", function() BladeTransformationbeta() end },
    { "@Whipfist Transformation (Beta)", function() WhipfistTransformbeta() end },
    { "@Alex Boss: Enrage", function() ALEX_BOSS_ENRAGE() end },
  })
end

function Aizo_List_Enemy()
  return Put(6300, {
    { "@Alex: Boss", function() GO_SPAWN_ALEXBOSS() end },
    { "@Alex: Regular", function() GO_SPAWN_ALEX_REGULAR() end },
    { "@Evolved: Basic", function() GO_SPAWN_EVOLVED_BASIC_GENERIC() end },
    { "@Evolved: Lancer", function() GO_SPAWN_EVOLVED_LANCER() end },
    { "@Evolved: Whipfist Girl", function() GO_SPAWN_EVOLVED_WHIPFIST_GIRL() end },
    { "@Evolved: Runner", function() GO_SPAWN_EVOLVEDRUNNER() end },
    { "@Evolved: Runner 1", function() GO_SPAWN_EVOLVEDRUNNER1() end },
    { "@Evolved: Runner 3", function() GO_SPAWN_EVOLVEDRUNNER3() end },
    { "@Infected: Brawler Evader", function() GO_SPAWN_BRAWLEREVADER() end },
    { "@Infected: Hammerer", function() GO_SPAWN_INFECTED3_HAMMERER() end },
    { "@Infected: Slammer", function() GO_SPAWN_INFECTED3_SLAMMER() end },
    { "@Army: Super Soldier", function() GO_SPAWN_SUPERSOLDIER() end },
  })
end

function Aizo_List_World()
  return Put(6400, {
    { "@Disable Strike Teams", function() DisableStrikeTeams() end },
    { "@Clear Streets (Flush Ambient)", function() TellAmbientSystemToFlushEverthing() end },
  })
end

-- ---------------------------------------------------------------- the menu: 15 rows on the left, the rest beside them
return
{
  {
    Label = "@Spawn (type: right side)",
    Function = "gibbed_Spawner_Spawn",
    ExitOnSelect = true,
  },

  {
    Label = "@Teleport To Waypoint",
    Function = "GO_TELEPORT_TO_WAYPOINT",
    ExitOnSelect = true,
  },

  {
    Label = "@Story 01-12  Yellow Zone",
    Function = "Aizo_Run",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "Aizo_Label",
    Param = "Aizo_List_Story1",
    ParamIsNumber = true,
  },

  {
    Label = "@Story 13-21  Green Zone",
    Function = "Aizo_Run",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "Aizo_Label",
    Param = "Aizo_List_Story2",
    ParamIsNumber = true,
  },

  {
    Label = "@Story 22-31  Red Zone",
    Function = "Aizo_Run",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "Aizo_Label",
    Param = "Aizo_List_Story3",
    ParamIsNumber = true,
  },

  {
    Label = "@Side Jobs  Yellow Zone",
    Function = "Aizo_Run",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "Aizo_Label",
    Param = "Aizo_List_SideY",
    ParamIsNumber = true,
  },

  {
    Label = "@Side Jobs  Green Zone",
    Function = "Aizo_Run",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "Aizo_Label",
    Param = "Aizo_List_SideG",
    ParamIsNumber = true,
  },

  {
    Label = "@Side Jobs  Red Zone",
    Function = "Aizo_Run",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "Aizo_Label",
    Param = "Aizo_List_SideR",
    ParamIsNumber = true,
  },

  {
    Label = "@Other / Test Missions",
    Function = "Aizo_Run",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "Aizo_Label",
    Param = "Aizo_List_Other",
    ParamIsNumber = true,
  },

  {
    Label = "@Mission Control",
    Function = "Aizo_Run",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "Aizo_Label",
    Param = "Aizo_List_Control",
    ParamIsNumber = true,
  },

  {
    Label = "@Checkpoint List",
    Function = "fes_DebugCheckpointChosen",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "fes_DebugCheckpointIndexToName",
    Param = "fes_GetDebugCheckpointList",
  },

  {
    Label = "@Player",
    Function = "Aizo_Run",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "Aizo_Label",
    Param = "Aizo_List_Player",
    ParamIsNumber = true,
  },

  {
    Label = "@Alex Boss",
    Function = "Aizo_Run",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "Aizo_Label",
    Param = "Aizo_List_Boss",
    ParamIsNumber = true,
  },

  {
    Label = "@Spawn Enemy",
    Function = "Aizo_Run",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "Aizo_Label",
    Param = "Aizo_List_Enemy",
    ParamIsNumber = true,
  },

  {
    Label = "@World",
    Function = "Aizo_Run",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "Aizo_Label",
    Param = "Aizo_List_World",
    ParamIsNumber = true,
  },

  {
    Label = "@Unlock Powers",
    Function = "fes_UnlockUnlockables",
    ExitOnSelect = false,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "fes_GetAllUnlockablesGroupKey",
    Param = "fes_GetAllUnlockablesGroup",
  },

  {
    Label = "@Lock Powers",
    Function = "fes_LockUnlockables",
    ExitOnSelect = false,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "fes_GetAllUnlockablesGroupKey",
    Param = "fes_GetAllUnlockablesGroup",
  },

  {
    Label = "@Mutations: Offensive",
    Function = "fes_Dbg_SetMutations",
    ExitOnSelect = false,
    HasSublist = true,
    SublistType = "toggle",
    ParamCaller = "fes_Dbg_ReturnMutationId",
    Param = "fes_Dbg_GetMutationsOffensiveId",
    ParamToName = "fes_Dbg_GetMutationsName",
    ParamIsNumber = true,
    GetValueFunction = "fes_Dbg_unlockable_IsAcquired",
    Entries =
    {
      {Name = "$OFF", Value = "0"},
      {Name = "$ON",  Value = "1"},
    },
  },

  {
    Label = "@Mutations: Defensive",
    Function = "fes_Dbg_SetMutations",
    ExitOnSelect = false,
    HasSublist = true,
    SublistType = "toggle",
    ParamCaller = "fes_Dbg_ReturnMutationId",
    Param = "fes_Dbg_GetMutationsDefensiveId",
    ParamToName = "fes_Dbg_GetMutationsName",
    ParamIsNumber = true,
    GetValueFunction = "fes_Dbg_unlockable_IsAcquired",
    Entries =
    {
      {Name = "$OFF", Value = "0"},
      {Name = "$ON",  Value = "1"},
    },
  },

  {
    Label = "@Mutations: Locomotion",
    Function = "fes_Dbg_SetMutations",
    ExitOnSelect = false,
    HasSublist = true,
    SublistType = "toggle",
    ParamCaller = "fes_Dbg_ReturnMutationId",
    Param = "fes_Dbg_GetMutationsLocoId",
    ParamToName = "fes_Dbg_GetMutationsName",
    ParamIsNumber = true,
    GetValueFunction = "fes_Dbg_unlockable_IsAcquired",
    Entries =
    {
      {Name = "$OFF", Value = "0"},
      {Name = "$ON",  Value = "1"},
    },
  },

  {
    Label = "@Mutations: Predator",
    Function = "fes_Dbg_SetMutations",
    ExitOnSelect = false,
    HasSublist = true,
    SublistType = "toggle",
    ParamCaller = "fes_Dbg_ReturnMutationId",
    Param = "fes_Dbg_GetMutationsHuntingId",
    ParamToName = "fes_Dbg_GetMutationsName",
    ParamIsNumber = true,
    GetValueFunction = "fes_Dbg_unlockable_IsAcquired",
    Entries =
    {
      {Name = "$OFF", Value = "0"},
      {Name = "$ON",  Value = "1"},
    },
  },

  {
    Label = "@Mutations: Powers",
    Function = "fes_Dbg_SetMutations",
    ExitOnSelect = false,
    HasSublist = true,
    SublistType = "toggle",
    ParamCaller = "fes_Dbg_ReturnMutationId",
    Param = "fes_Dbg_GetMutationsWildCardId",
    ParamToName = "fes_Dbg_GetMutationsName",
    ParamIsNumber = true,
    GetValueFunction = "fes_Dbg_unlockable_IsAcquired",
    Entries =
    {
      {Name = "$OFF", Value = "0"},
      {Name = "$ON",  Value = "1"},
    },
  },

  {
    Label = "@Mutations: RADNET",
    Function = "fes_Dbg_SetMutations",
    ExitOnSelect = false,
    HasSublist = true,
    SublistType = "toggle",
    ParamCaller = "fes_Dbg_ReturnMutationId",
    Param = "fes_Dbg_GetMutationsOpStickyId",
    ParamToName = "fes_Dbg_GetMutationsName",
    ParamIsNumber = true,
    GetValueFunction = "fes_Dbg_unlockable_IsAcquired",
    Entries =
    {
      {Name = "$OFF", Value = "0"},
      {Name = "$ON",  Value = "1"},
    },
  },

  {
    Label = "@Play Cutscene (NIS)",
    Function = "nis_PlayDebug",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "GetNisNameDebug",
    Param = "GetAllNisNames",
  },

  {
    Label = "@Play Movie (FMV)",
    Function = "fmv_PlayDebugDelayed",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "GetFmvNameDebug",
    Param = "GetAllFmvNames",
  },

  {
    Label = "@Low Violence",
    Function = "fes_Dbg_SetLowViolenceBit",
    ExitOnSelect = false,
    HasSublist = true,
    SublistType = "toggle",
    ParamCaller = "fes_Dbg_ReturnLowViolenceId",
    Param = "fes_Dbg_GetLowViolenceList",
    ParamToName = "fes_Dbg_LowViolenceName",
    ParamIsNumber = true,
    GetValueFunction = "fes_Dbg_LowViolence_IsBitSet",
    Entries =
    {
      {Name = "$OFF", Value = "0"},
      {Name = "$ON",  Value = "1"},
    },
  },
}

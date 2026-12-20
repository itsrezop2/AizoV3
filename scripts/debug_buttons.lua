return
{
  {
    Label = "@Spawn (see spawn options on right side)",
    Function = "gibbed_Spawner_Spawn",
    ExitOnSelect = true,
  },

  {
    Label = "@Go To Mission",
    Function = "mms_DebugStartMission",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "fe_GetMissionName",
    Param = "fes_DebugGetAllMissionIds",
    ParamIsNumber = true,
  },

  {
    Label = "@BladeTransformationBata",
    Function = "BladeTransformationbeta",
    ExitOnSelect = true,
  },

  {
    Label = "@WhipfistTransformationBata",
    Function = "WhipfistTransformbeta",
    ExitOnSelect = true,
  },

  {
    Label = "@ALEX_BOSS_ENRAGE",
    Function = "ALEX_BOSS_ENRAGE",
    ExitOnSelect = true,
  },

  {
    Label = "@UnlockPlayer",
    Function = "UnlockPlayer",
    ExitOnSelect = true,
  },
  
  {
    Label = "@Give Mass",
    Function = "fes_AddPheromones",
    Param = nil,
    ExitOnSelect = true,
  },

  {
    Label = "@Mass 300",
    Function = "Mass300",
    Param = nil,
    ExitOnSelect = true,
  },

  {
    Label = "@Mass 200",
    Function = "Mass200",
    Param = nil,
    ExitOnSelect = true,
  },

  {
    Label = "@Mass 100",
    Function = "Mass100",
    Param = nil,
    ExitOnSelect = true,
  },

  {
    Label = "@GO_SETHEALTH",
    Function = "GO_SETHEALTH",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_TELEPORT_TO_WAYPOINT",
    Function = "GO_TELEPORT_TO_WAYPOINT",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_SPAWN_EVOLVED_LANCER",
    Function = "GO_SPAWN_EVOLVED_LANCER",
    ExitOnSelect = true,
  },

  {
    Label = "@GO_SPAWN_SUPERSOLDIER",
    Function = "GO_SPAWN_SUPERSOLDIER",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_SPAWN_EVOLVED_WHIPFIST_GIRL",
    Function = "GO_SPAWN_EVOLVED_WHIPFIST_GIRL",
    ExitOnSelect = true,
  },

  {
    Label = "@GO_SPAWN_BRAWLEREVADER",
    Function = "GO_SPAWN_BRAWLEREVADER",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_SPAWN_INFECTED3_HAMMERER",
    Function = "GO_SPAWN_INFECTED3_HAMMERER",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_SPAWN_INFECTED3_SLAMMER",
    Function = "GO_SPAWN_INFECTED3_SLAMMER",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_SPAWN_INFECTED3_HAMMERER_BUFF",
    Function = "GO_SPAWN_INFECTED3_HAMMERER_BUFF",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_SPAWN_INFECTED3_SLAMMER_BUFF",
    Function = "GO_SPAWN_INFECTED3_SLAMMER_BUFF",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_SPAWN_EVOLVED_BASIC_GENERIC",
    Function = "GO_SPAWN_EVOLVED_BASIC_GENERIC",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_SPAWN_EVOLVEDRUNNER",
    Function = "GO_SPAWN_EVOLVEDRUNNER",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_SPAWN_EVOLVEDRUNNER1",
    Function = "GO_SPAWN_EVOLVEDRUNNER1",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_SPAWN_EVOLVEDRUNNER3",
    Function = "GO_SPAWN_EVOLVEDRUNNER3",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_SPAWN_ALEX_REGULAR",
    Function = "GO_SPAWN_ALEX_REGULAR",
    ExitOnSelect = true,
  },
  
  {
    Label = "@GO_SPAWN_ALEXBOSS",
    Function = "GO_SPAWN_ALEXBOSS",
    ExitOnSelect = true,
  },
  
  {
    Label = "@TellAmbientSystemToFlushEverthing",
    Function = "TellAmbientSystemToFlushEverthing",
    ExitOnSelect = true,
  },

  {
    Label = "@Lock Unlockables",
    Function = "fes_LockUnlockables",
    ExitOnSelect = false,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "fes_GetAllUnlockablesGroupKey",
    Param = "fes_GetAllUnlockablesGroup",
  },

  {
    Label = "@Unlock Unlockables",
    Function = "fes_UnlockUnlockables",
    ExitOnSelect = false,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "fes_GetAllUnlockablesGroupKey",
    Param = "fes_GetAllUnlockablesGroup",
  },

  {
    Label = "@Complete Mission",
    Function = "fe_SetScreenResultScenarioEvent",
    Param = "DEBUG_CompleteMission",
    ExitOnSelect = true,
  },

  {
    Label = "@Close Mission",
    Function = "mms_DebugCloseMission",
    Param = nil,
    ExitOnSelect = true,
  },

  {
    Label = "@Restart Mission",
    Function = "mms_DebugRestartMission",
    Param = nil,
    ExitOnSelect = true,
  },

  {
    Label = "@Reset ALL Missions",
    Function = "mms_DebugResetAllMissions",
    Param = nil,
    ExitOnSelect = true,
  },

  {
    Label = "@DisableStrikeTeams",
    Function = "DisableStrikeTeams",
    ExitOnSelect = true,
  },

  {
    Label = "@Toggle Player Immortality",
    Function = "fe_TogglePlayerImmortality",
    Param = nil,
  },
  
  {
    Label = "@Checkpoints (Prev)",
    Function = "fe_SetScreenResultScenarioEvent",
    Param = "DEBUG_CheckpointPrev",
    ExitOnSelect = true,
  },

  {
    Label = "@Checkpoints (Restore)",
    Function = "fe_SetScreenResultScenarioEvent",
    Param = "DEBUG_CheckpointRestore",
    ExitOnSelect = true,
  },

  {
    Label = "@Checkpoints (Next)",
    Function = "fe_SetScreenResultScenarioEvent",
    Param = "DEBUG_CheckpointNext",
    ExitOnSelect = true,
  },

  {
    Label = "@Checkpoints (Choice)",
    Function = "fes_DebugCheckpointChosen",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "fes_DebugCheckpointIndexToName",
    Param = "fes_GetDebugCheckpointList",
  },

  {
    Label = "@Fail Stage",
    Function = "fe_SetScreenResultScenarioEvent",
    Param = "DEBUG_FailStage",
    ExitOnSelect = true,
  },

  -- Was named "Give Pheromones", but it actually gives max mass.

  {
    Label = "@Next Level -1",
    Function = "fes_NextLevelMinusOne",
    ExitOnSelect = true,
  },

  {
    Label = "@Give 5000 EP",
    Function = "ep_AwardEP",
    Param = 5000,
    ExitOnSelect = true,
  },

  -- This appears to flag the current game as a NG+
  {
    Label = "@Fake New Game+",
    Function = "fes_FakeNewGamePlus",
    Param = nil,
  },

  {
    Label = "@Play NIS",
    Function = "nis_PlayDebug",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "GetNisNameDebug",
    Param = "GetAllNisNames",
  },

  {
    Label = "@Play FMV",
    Function = "fmv_PlayDebugDelayed",
    ExitOnSelect = true,
    HasSublist = true,
    SublistType = "listbutton",
    ParamCaller = "GetFmvNameDebug",
    Param = "GetAllFmvNames",
  },

  {
    Label = "@Mutations (Offensive)",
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
    Label = "@Mutations (Locomotion)",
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
    Label = "@Mutations (Defensive)",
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
    Label = "@Mutations (Predator)",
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
    Label = "@Mutations (Power Spe)",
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
    Label = "@Mutations (RADNET)",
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

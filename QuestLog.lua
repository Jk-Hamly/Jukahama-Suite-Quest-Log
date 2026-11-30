local addonName, ns = ...
local Jukahama = Jukahama

local Style = Jukahama.Style

local Module = Jukahama:RegisterModule("QuestLog", {
  defaults = {
    enabled = true,
    layout = {
      isPlaced = true,
      point = "CENTER",
      relativePoint = "CENTER",
      x = 0,
      y = 0,
      width = Style.QuestLog.DEFAULT_WIDTH,
      height = Style.QuestLog.DEFAULT_HEIGHT,
    },
  },
})
ns.module = Module

-- Blizzard's quest log is part of its world map, which lives in this addon; ToggleQuestLog and
-- QuestMapFrame_OpenToQuestDetails are what the micro menu and the objective tracker call.
local BLIZZARD_MAP_ADDON = "Blizzard_WorldMap"
local QUEST_LOG_BINDING = "TOGGLEQUESTLOG"

-- Opens or closes the quest log: beside the map while the map is open, else its window.
function Module:ToggleWindow()
  local map = self:GetShownMap()
  if map then
    self:ToggleMapPanel(map)
  elseif self.window and self.window:IsShown() then
    self.window:Hide()
  else
    self:OpenWindow()
  end
end

-- Closes Blizzard's map, which something opened to show its quest log.
local function CloseBlizzardQuestLog()
  if WorldMapFrame:IsShown() then
    HideUIPanel(WorldMapFrame)
  end
end

-- Something opened Blizzard's quest log through ToggleQuestLog (the micro menu): close it and
-- toggle this one.
local function OnBlizzardQuestLogToggled()
  CloseBlizzardQuestLog()
  Module:ToggleWindow()
end

-- Something opened Blizzard's quest log on one quest (a click in the objective tracker): close it
-- and open this one on that quest.
local function OnBlizzardQuestDetailsOpened(questID)
  CloseBlizzardQuestLog()
  Module:OpenWindow(questID)
end

-- Something opened Blizzard's quest log through OpenQuestLog (other Blizzard windows, addons):
-- close it and open this one.
local function OnBlizzardQuestLogOpened()
  CloseBlizzardQuestLog()
  Module:OpenWindow()
end

-- Blizzard's pop-up quest window opened on a quest (a quest link, QuestUtil.OpenQuestDetails):
-- show the quest here instead. It is closed a frame later, once the panel manager has finished
-- showing it.
local function OnBlizzardQuestPopupShown(popup)
  local questID = popup.questID
  C_Timer.After(0, function()
    HideUIPanel(popup)
  end)
  Module:OpenWindow(questID)
end

-- Hooks Blizzard's ways into its quest log.
local function TakeOverQuestLog()
  hooksecurefunc("ToggleQuestLog", OnBlizzardQuestLogToggled)
  hooksecurefunc("OpenQuestLog", OnBlizzardQuestLogOpened)
  if QuestMapFrame_OpenToQuestDetails then
    hooksecurefunc("QuestMapFrame_OpenToQuestDetails", OnBlizzardQuestDetailsOpened)
  else
    Jukahama:Debug("Quest log: Blizzard's quest details function is missing")
  end
end

-- Registers this module's options page.
function Module:OnInitialize()
  -- Always on, with no switch (CLAUDE.md section 7): this undoes one set before.
  self.db.enabled = true
  self:RegisterOptionsPage()
end

-- Re-applies the settings after the profile changed: the window's place and size.
function Module:OnProfileChanged()
  self.db.enabled = true
  self:ApplyLayout()
end

-- Takes over the quest log key and Blizzard's ways into its quest log.
function Module:OnEnable()
  Jukahama.Bindings:TakeOver(QUEST_LOG_BINDING, "QuestLog", function()
    Module:ToggleWindow()
  end)
  -- Both are part of Blizzard's game panels, loaded with the game's interface.
  QuestLogPopupDetailFrame:HookScript("OnShow", OnBlizzardQuestPopupShown)
  -- The quest giver window borrows the quest text the details show; draw them again after it.
  QuestFrame:HookScript("OnHide", function()
    Module:QueueRefresh()
  end)
  if C_AddOns.IsAddOnLoaded(BLIZZARD_MAP_ADDON) then
    TakeOverQuestLog()
  else
    self:RegisterEvent("ADDON_LOADED", "OnAddOnLoaded")
  end
end

-- Hooks Blizzard's quest log once its addon has loaded.
function Module:OnAddOnLoaded(_, loadedName)
  if loadedName == BLIZZARD_MAP_ADDON then
    self:UnregisterEvent("ADDON_LOADED")
    TakeOverQuestLog()
  end
end

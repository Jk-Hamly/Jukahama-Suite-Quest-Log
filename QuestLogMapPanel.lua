local addonName, ns = ...
local Jukahama = Jukahama

local L = Jukahama.L
local Module = ns.module

-- The module whose map the panel docks beside.
local MAP_MODULE = "Map"

-- The quest log docked beside the map (the map's quest button opens it, and the quest log key
-- or a quest picked from the tracker while the map is open), on a spellbook page like the Warband
-- Journal's boss loot (the list in the spellbook's ink): the quest list, and a
-- quest's details in its place when one is clicked, with a back button to the list. It shows the
-- window's own list and details (QuestLogWindow.lua), moved here, so opening it closes the quest
-- log window and the other way round; the details leave out the location card, as the map beside
-- them shows the place. The map docks it (Map module's DockPanel), closing whatever was docked
-- there before (the Warband Journal's boss loot), and it closes with the map.
local MapPanel = {}
ns.MapPanel = MapPanel

local panel, content, backButton
-- The page's heading line, under which the back button and the list or details sit.
local headingLine
-- Which pane shows: "list" or "details".
local view = "list"

-- Shows the list or the details, and the back button with the details: under the page's
-- heading, the details below the back button's bar, the list (its search at the top) right
-- under the heading.
local function ShowView()
  local listPane, detailsPane = Module:GetPanes(content)
  local isDetails = view == "details"
  listPane:SetShown(not isDetails)
  detailsPane:SetShown(isDetails)
  backButton:SetShown(isDetails)
  local gap = Jukahama.Style.Spellbook.HEADING_GAP
  content:SetPoint("TOPLEFT", headingLine, "BOTTOMLEFT", 0,
    -gap - (isDetails and Jukahama.Style.QuestLog.MAP_PANEL_BAR_HEIGHT or 0))
end

-- Moves the list and details into the panel, each filling it, the details on the page itself.
local function PlacePanes()
  for _, pane in ipairs({ Module:GetPanes(content) }) do
    pane:SetParent(content)
    pane:ClearAllPoints()
    pane:SetAllPoints(content)
  end
  ns.Details:SetOnPage(true)
  ns.List:SetInk(true)
  ShowView()
end

-- Back to the list, turning the page.
local function OnBackClick()
  C_Sound.PlaySound(Jukahama.Style.ClickSounds.PAGE_TURN)
  view = "list"
  ShowView()
  Module:QueueRefresh()
end

-- Fills the panel on its first update after showing: still before that frame is drawn, but
-- outside the click that opened it.
local function FinishShowing()
  panel:SetScript("OnUpdate", nil)
  local start = debugprofilestop()
  Module:CollapseToPlayerZone()
  Module:RefreshNow()
  Jukahama:Debug(("Quest Log beside the map: finished opening on its first update in %.1f ms")
    :format(debugprofilestop() - start))
end

-- Follows the quest log while shown, and fills the panel on its first update.
local function OnPanelShow()
  Module:StartFollowing()
  panel:SetScript("OnUpdate", FinishShowing)
end

local function OnPanelHide()
  Module:StopFollowing()
end

-- Builds the panel the first time, hidden: a spellbook page with its close button in the
-- page's margin, the page's heading (Quest Log), a bar under it (the back button) and the list
-- or details under that.
local function CreatePanel()
  local Style = Jukahama.Style
  local metrics = Style.QuestLog
  panel = CreateFrame("Frame", nil, UIParent)
  panel:SetWidth(metrics.MAP_PANEL_WIDTH)
  -- Catches the pointer, so clicks on the panel do not reach what lies under it.
  panel:EnableMouse(true)
  panel:Hide()
  local area = Style:CreateSpellbookPage(panel)
  local _
  _, headingLine = Style:AddSpellbookHeading(area, L["Quest Log"])
  -- Blizzard's buttons play their own sounds; the close button hides the panel (its parent).
  local close = CreateFrame("Button", nil, panel, Style.Templates.CLOSE_BUTTON)
  close:SetPoint("TOPRIGHT", metrics.MAP_PANEL_CLOSE_OFFSET[1], metrics.MAP_PANEL_CLOSE_OFFSET[2])
  backButton = CreateFrame("Button", nil, area, Style.Templates.BUTTON)
  backButton:SetSize(metrics.BACK_BUTTON_WIDTH, Style.Toolbar.SEARCH_HEIGHT)
  backButton:SetPoint("TOPLEFT", headingLine, "BOTTOMLEFT", 0, -Style.Spellbook.HEADING_GAP)
  backButton:SetText(L["Back"])
  backButton:SetScript("OnClick", OnBackClick)
  content = CreateFrame("Frame", nil, area)
  content:SetPoint("TOPLEFT", headingLine, "BOTTOMLEFT", 0, -Style.Spellbook.HEADING_GAP)
  content:SetPoint("BOTTOMRIGHT")
  panel:SetScript("OnShow", OnPanelShow)
  panel:SetScript("OnHide", OnPanelHide)
  -- Opens and closes with the quest log window's sounds.
  Style:AddWindowSounds(panel, "QUEST_LOG")
end

-- Returns the Map module while its window is open, else nil.
function Module:GetShownMap()
  local map = Jukahama:GetModule(MAP_MODULE)
  if map and map.isEnabled and map.DockPanel and map.window and map.window:IsShown() then
    return map
  end
  return nil
end

-- Opens the quest log beside the map (map: the Map module, which docks it), closing the quest
-- log window: on questID's details when given, else on its list. Already open, it shows that
-- quest's details (or stays as it is).
function Module:OpenMapPanel(map, questID)
  if questID then
    self:SetQuestToShow(questID)
  end
  if panel and panel:IsShown() then
    if questID then
      MapPanel:ShowDetails()
      self:QueueRefresh()
    end
    return
  end
  local start = debugprofilestop()
  local isFirst = not panel
  if isFirst then
    CreatePanel()
  end
  if self.window and self.window:IsShown() then
    self.window:Hide()
  end
  view = questID and "details" or "list"
  PlacePanes()
  map:DockPanel(panel)
  Jukahama:Debug(("Quest Log beside the map: opened in %.1f ms%s"):format(
    debugprofilestop() - start, isFirst and " (built the window)" or ""))
end

-- Opens the quest log beside the map on its list, or closes it when open. Returns whether it is
-- open now.
function Module:ToggleMapPanel(map)
  if panel and panel:IsShown() then
    panel:Hide()
    return false
  end
  self:OpenMapPanel(map)
  return true
end

-- True while the panel shows.
function MapPanel:IsShown()
  return panel ~= nil and panel:IsShown()
end

-- Closes the panel (the quest log window is opening).
function MapPanel:Close()
  if panel and panel:IsShown() then
    panel:Hide()
  end
end

-- A quest was picked: the panel turns its page to the quest's details, in the list's place.
-- Returns true when it did.
function MapPanel:ShowDetails()
  if self:IsShown() and view ~= "details" then
    C_Sound.PlaySound(Jukahama.Style.ClickSounds.PAGE_TURN)
    view = "details"
    ShowView()
    return true
  end
  return false
end

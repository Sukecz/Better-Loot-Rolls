local ns = {}
for _, file in ipairs({ "Locales/enUS.lua", "Defaults.lua", "ApiCompat.lua", "Database.lua",
    "MainWindow.lua", "Options.lua" }) do
    assert(loadfile(file))("BetterLootRolls", ns)
end
ns.Database:Initialize("Me")

local function Node(frameType, name, parent, template)
    local node = { scripts = {}, visible = true }
    if template == "UICheckButtonTemplate" then
        node.text = Node()
    elseif template == "OptionsSliderTemplate" then
        node.Low, node.High, node.Text = Node(), Node(), Node()
    end
    function node:SetScript(event, handler) self.scripts[event] = handler end
    function node:GetScript(event) return self.scripts[event] end
    function node:GetName() return name end
    function node:SetText(text) self.text = text end
    function node:SetTexture(texture) self.texture = texture end
    function node:SetChecked(value) self.checked = value end
    function node:GetChecked() return self.checked end
    function node:SetNumber(value) self.number = value end
    function node:GetNumber() return self.number end
    function node:SetValue(value) self.value = value end
    function node:GetValue() return self.value end
    function node:IsShown() return self.visible end
    function node:Show()
        self.visible = true
        if self.scripts.OnShow then self.scripts.OnShow(self) end
    end
    function node:Hide()
        self.visible = false
        if self.scripts.OnHide then self.scripts.OnHide(self) end
    end
    function node:SetShown(show) if show then self:Show() else self:Hide() end end
    node.CreateTexture = Node
    node.CreateFontString = Node
    node.GetHighlightTexture = Node
    node.GetThumbTexture = Node
    return setmetatable(node, { __index = function(_, key)
        if key:match("^Set") or key:match("^RegisterFor") or key:match("^Enable")
            or key == "ClearAllPoints" then
            return function() end
        end
        error("Unexpected frame method: " .. key)
    end })
end
CreateFrame = Node
local owner, text, tooltipShown, lastPlayerLine
GameTooltip = {
    SetOwner = function(_, value) owner = value end,
    IsOwned = function(_, value) return owner == value end,
    SetText = function(_, value) text = value end,
    SetHyperlink = function(_, value) text = value end,
    AddLine = function() end,
    AddDoubleLine = function(_, playerLine) lastPlayerLine = playerLine end,
    Show = function() tooltipShown = true end,
    Hide = function() owner = nil; tooltipShown = false end,
}
ns.ApiCompat.GetItemTexture = function() return 123 end
IsModifiedClick = function() return false end
local card = ns.MainWindow:CreateCard()
local record = { rollID = 1, itemLink = "item:123", isDone = true, players = {
    { name = "Me", isMe = true, choice = "GREED", roll = 100 },
    { name = "Winner", isWinner = true, choice = "NEED", roll = 20 },
} }
ns.MainWindow:RenderCard(card, record, 0, 118, true)
assert(card.status.text:find("Dice-Up", 1, true))
assert(card.ownChoiceIcon.texture:find("Coin-Up", 1, true))
card.ownChoiceButton.scripts.OnEnter()
assert(text == "Your roll: Greed" and tooltipShown)
record.players[1].choice = "NEED"
ns.MainWindow:RenderCard(card, record, 0, 118, true)
assert(text == "Your roll: Need")
card.itemButton.scripts.OnEnter()
assert(text == "item:123")
record.itemLink = "item:456"
ns.MainWindow:RenderCard(card, record, 0, 118, true)
assert(text == "item:456")
card:Hide()
assert(not tooltipShown)
local refreshed = false
ns.MainWindow.Refresh = function() refreshed = true end
card.ownChoiceButton.scripts.OnClick()
assert(refreshed and ns.MainWindow.expandedRecords[card.recordKey])
record.players[1].choice = "GREED"
ns.MainWindow:RenderCard(card, record, 0, 280, false)
assert(card.playerRows[1].name.text:find("Winner", 1, true))
card.scripts.OnEnter(card)
assert(owner == card and tooltipShown)
card:Hide()
assert(not tooltipShown)

WOW_PROJECT_CAMELOT = 18
WOW_PROJECT_ID = 18
NameUtil = { SplitPlayerNameIntoParts = function(name) return name:match("^(%S+) (.+)$") end }
record.players[1].name = "Me Stone"
record.players[2].name = "Winner Sage"
assert(ns.Database:Get("firstNamesOnly"))
ns.MainWindow:RenderCard(card, record, 0, 280, false)
assert(card.playerRows[1].name.text:match(" Winner$"))
ns.MainWindow:ShowRollTooltip(card)
assert(lastPlayerLine == "Me (You)")
assert(record.players[1].name == "Me Stone")

UISpecialFrames = { "OtherFrame" }
ns.Database:Set("windowShown", true)
ns.MainWindow:Initialize()
local window = ns.MainWindow.frame
assert(not window:IsShown() and ns.Database:Get("windowShown"))
assert(#UISpecialFrames == 1)
ns.Options:Initialize()
ns.Options:Show()
assert(ns.Options.closeOnEscape:GetChecked() == false)
assert(ns.Options.firstNamesOnly:GetChecked() == true)
ns.Options.closeOnEscape:SetChecked(true)
ns.Options.firstNamesOnly:SetChecked(false)
ns.Options:Apply()
ns.Options:Apply()
assert(#UISpecialFrames == 2 and UISpecialFrames[2] == window:GetName())
ns.MainWindow:RenderCard(card, record, 0, 280, false)
assert(card.playerRows[1].name.text:find("Winner Sage", 1, true))
ns.MainWindow:ShowRollTooltip(card)
assert(lastPlayerLine == "Me Stone (You)")

ns.MainWindow:Show()
window.scripts.OnHide(window) -- Simulate UIParent hiding while the window is still marked shown.
assert(ns.Database:Get("windowShown"))
window:Hide() -- FrameXML closes registered frames directly.
assert(not ns.Database:Get("windowShown"))
ns.Options.closeOnEscape:SetChecked(false)
ns.Options.firstNamesOnly:SetChecked(true)
ns.Options:Apply()
assert(#UISpecialFrames == 1 and UISpecialFrames[1] == "OtherFrame")
ns.MainWindow:RenderCard(card, record, 0, 280, false)
assert(card.playerRows[1].name.text:match(" Winner$"))

print("test_hover_frames.lua: ok")

-- The turn's countdowns, "get ready" and playing (audit 2026-12-08, M2/M3/M4).
-- * A tick repaints the timer box alone (ScreenBase:repaintPart), never the
--   whole screen.
-- * The time left is read from a clock (game-common Timer), not counted down
--   one tick at a time: a late tick does not lengthen the round, and the
--   time the reader sleeps does not count.
-- The real screen.lua runs on top of permissive stubs for KOReader's UI.
local DIR = debug.getinfo(1, "S").source:sub(2):match("(.*[/\\])") or "./"

local permissive
local function first_value(...)
    for i = 1, select("#", ...) do
        local v = select(i, ...)
        if type(v) == "number" or type(v) == "string" then return v end
    end
    return permissive()
end
local function zero() return 0 end
permissive = function()
    return setmetatable({}, {
        __index = function(t, k) local v = permissive(); rawset(t, k, v); return v end,
        __call = function(_, ...) return first_value(...) end,
        __add = zero, __sub = zero, __mul = zero, __div = zero, __unm = zero,
        __mod = zero, __idiv = zero,
        __concat = function() return "" end,
        __lt = function() return false end, __le = function() return false end,
    })
end
local function stubSearcher(name)
    return function() return permissive() end, name
end

-- What the screen asked for: deferred ticks, partial and full repaints.
local scheduled, parts, dirty = {}, {}, {}

local ScreenBase = {}
ScreenBase.__index = ScreenBase
function ScreenBase:extend(o) o = o or {}; o.__index = o; return setmetatable(o, self) end
function ScreenBase.init() end
function ScreenBase.schedule(_self, _delay, fn) scheduled[#scheduled + 1] = fn end
function ScreenBase.cancelScheduled() scheduled = {} end
function ScreenBase.repaintPart(_self, widget) parts[#parts + 1] = widget end
function ScreenBase.onClose() end

local UIManager = setmetatable({
    setDirty = function(_self, widget) dirty[#dirty + 1] = widget or false end,
}, { __index = function() return function() end end })

local PRELOADS = {
    screen_base = function() return ScreenBase end,
    ["ui/uimanager"] = function() return UIManager end,
    i18n = function()
        return setmetatable({ lang = function() return "en" end, extend = function() end },
            { __call = function(_, s) return s end })
    end,
}

local saved = {}
local PluginBase, Timer, Screen
local now = 1000

local function newPlugin(store)
    store = store or {}
    local p = setmetatable({}, { __index = PluginBase })
    p.ensureSettings = function() end
    p.settings = {
        readSetting = function(_, k) return store[k] end,
        saveSetting = function(_, k, v) store[k] = v end,
        flush = function() end,
    }
    return p
end

local function open()
    local s = setmetatable({ plugin = newPlugin() }, Screen)
    s.buildLayout = function() end
    s:init()
    return s
end

-- Loads a game file. Lua 5.5 (Homebrew busted) makes a for-loop variable
-- constant, which LuaJIT does not: a loop that reassigns it gets a fresh
-- local copy here.
local function loadGameFile(name)
    local path = DIR .. name
    local f = assert(io.open(path))
    local src = f:read("a")
    f:close()
    src = src:gsub("for ([%a_][%w_]*) in ([^\n]-) do\n", "for %1__ in %2 do local %1 = %1__\n")
    return assert(load(src, "@" .. path))()
end

-- Runs the ticks due now.
local function tick()
    local due = scheduled
    scheduled = {}
    for _i, fn in ipairs(due) do fn() end
end

local function fakeTimerBox()
    return { setText = function(self, t) self.text = t end }
end

local function setupHarness()
    saved.path = package.path
    saved.time = os.time
    saved.G = _G.G_reader_settings
    _G.G_reader_settings = { readSetting = function() return "en" end }
    os.time = function() return now end
    saved.preload = {}
    for name, f in pairs(PRELOADS) do
        saved.preload[name] = package.preload[name]
        package.preload[name] = f
    end
    saved.loaded = {}
    for k, v in pairs(package.loaded) do saved.loaded[k] = v end
    for name in pairs(PRELOADS) do package.loaded[name] = nil end
    package.loaded.timer = nil
    package.path = DIR .. "?.lua;" .. DIR .. "common/?.lua;" .. package.path
    local searchers = package.searchers or package.loaders
    searchers[#searchers + 1] = stubSearcher
    PluginBase = dofile(DIR .. "common/plugin_base.lua")
    Timer = require("timer")
    Screen = loadGameFile("screen.lua")
end

local function teardownHarness()
    local searchers = package.searchers or package.loaders
    for i = #searchers, 1, -1 do
        if searchers[i] == stubSearcher then table.remove(searchers, i) end
    end
    for name, v in pairs(saved.preload) do package.preload[name] = v end
    for k in pairs(package.loaded) do
        if saved.loaded[k] == nil then package.loaded[k] = nil end
    end
    for k, v in pairs(saved.loaded) do package.loaded[k] = v end
    package.path = saved.path
    os.time = saved.time
    _G.G_reader_settings = saved.G
end

describe("Who am I? countdown", function()
    setup(setupHarness)
    teardown(teardownHarness)

    before_each(function()
        scheduled, parts, dirty = {}, {}, {}
    end)

    local function withFakeTimer(s)
        s.timer_text = fakeTimerBox()
        s.timer_box  = {}
        parts, dirty = {}, {}
    end

    local function ready()
        local s = open()
        assert.equals("handover", s.phase)
        s:onReady()
        assert.equals("ready", s.phase)
        withFakeTimer(s)
        return s
    end

    local function playing()
        local s = ready()
        now = now + 3
        tick()
        assert.equals("playing", s.phase)
        withFakeTimer(s)
        return s
    end

    it("repaints only the timer box on a tick", function()
        local s = ready()
        now = now + 1
        tick()
        assert.equals(1, #parts)
        assert.equals(s.timer_box, parts[1])
        assert.equals(0, #dirty)
        assert.equals("2", s.timer_text.text)
        assert.equals(1, #scheduled)
        s = playing()
        now = now + 1
        tick()
        assert.equals(1, #parts)
        assert.equals(s.timer_box, parts[1])
        assert.equals(0, #dirty)
        assert.equals(s:_timerText(), s.timer_text.text)
    end)

    it("reads the time left from the clock, not from the number of ticks", function()
        local s = playing()
        now = now + 5            -- a slow repaint: the tick comes 5 s late
        tick()
        assert.equals(s.duration - 5, s.time_left)
    end)

    it("does not count the time the reader sleeps", function()
        local s = playing()
        now = now + 2
        Timer.suspendAll()
        now = now + 3600
        Timer.resumeAll()
        now = now + 1
        tick()
        assert.equals(s.duration - 3, s.time_left)
    end)

    it("ends the turn with a full repaint when time is up", function()
        local s = playing()
        now = now + s.duration
        tick()
        assert.equals("summary", s.phase)
        assert.equals(0, #parts)
        assert.equals(s, dirty[#dirty])
        assert.equals(0, #scheduled)
        assert.is_nil(s._clock)
    end)
end)

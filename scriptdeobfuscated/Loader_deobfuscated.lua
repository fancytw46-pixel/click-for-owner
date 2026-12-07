return (function (...)
  local F = game:GetService("Players")
  local d = game:GetService("RunService")
  local B = game:GetService("UserInputService")
  local X = game:GetService("HttpService")
  local j = game:GetService("ReplicatedStorage")
  local V = game:GetService("PhysicsService")
  local w = game:GetService("Lighting")
  local s
  local f = (getgenv and getgenv()) or _G
  if f.SilentAimCleanup then
    pcall(f.SilentAimCleanup)
  end
  local J = F.LocalPlayer
  local M = "XGOD_Config.json"
  local t = "XGOD_Configs"
  local z = "XGOD_UI.json"
  local i = {errors = {}; blocked = {}, fallback = {}}
  f.XGODMigrationErrors = i.errors
  local u, h = 10, 500
  local L, y = 500, 380
  local C = {"Default"; "BBot"; "Fatality", "Jester"; "Mint", "Tokyo Night"; "Ubuntu"; "Quartz"; "Nord"; "Dracula", "Monokai"; "Gruvbox"; "Solarized"; "Catppuccin", "One Dark", "Cyberpunk"; "Oceanic Next", "Material"}
  local U = {"shadows", "postfx"; "effects", "meshLow"; "smoothPlastic", "hideDecals"; "water", "quality"}
  local q = {Red = {255, 60, 60}, Green = {80; 230, 110}, Blue = {70; 130; 255}, Yellow = {255; 230, 60}; Orange = {255, 140; 40}, Purple = {170, 90, 255}; White = {255; 255, 255}, Cyan = {60, 230; 230}; Pink = {255; 110, 200}}
  local function Z(k)
    local F = q[k]
    if not F then
      return Color3.fromRGB(255, 255, 255)
    end
    return Color3.fromRGB(F[1], F[2], F[3])
  end
  local S = {"Red", "Green"; "Blue", "Yellow"; "Orange"; "Purple", "White"; "Cyan", "Pink", "Rainbow"}
  local n = {"enabled", "box", "skeleton"; "name", "hpBar", "hpText"; "distance", "highlight"}
  local P = {enabled = true, box = true; skeleton = false; name = true; hpBar = true, hpText = true; distance = true, highlight = false, maxDistance = 300, highlightColor = "Red"}
  local N = {"ToggleKey", "FOVKey", "GuiKey", "stretch", "esp"}
  local v = {"Nearest", "Low Health"}
  local e = true
  local o = false
  local b = {Enabled = false; Mode = "Nearest", BossPriority = false; WallCheck = true; FOVEnabled = true, FOVRadius = 120; FOVVisible = true, ToggleKey = "F"; FOVKey = "V"; GuiKey = "RightControl"}
  local a = {}
  for O, p in pairs(b) do
    a[O] = p
  end
  local r = {}
  local Q = {}
  local function G(k, F)
    local d = k:Connect(function (...)
      if not o then
        return F(...)
      end
    end)
    table.insert(r, d)
    return d
  end
  local function Y(k)
    if type(k) ~= "string" or k == "" or k == "Unknown" then
      return false
    end
    if k == "None" then
      return true
    end
    if k == "MouseButton1" or k == "MouseButton2" or k == "MouseButton3" then
      return true
    end
    local F, d = pcall(function ()
      return Enum.KeyCode[k] ~= nil
    end)
    return F and d
  end
  local function I(k)
    if type(k) ~= "string" then
      return nil
    end
    local F = k:match("^%s*(.-)%s*$")
    if F == "" or #F > 32 or not F:match("^[%w_%- ]+$") then
      return nil
    end
    return (F:gsub("[Ss][Ii][Ll][Ee][Nn][Tt][Aa][Ii][Mm]", "XGOD"))
  end
  local function m(k, F, d)
    return type(k) == "number" and (k == k and (k >= F and k <= d))
  end
  local function H(k)
    local F = {}
    for O, p in pairs(b) do
      F[O] = p
    end
    if type(k) ~= "table" then
      return F
    end
    for O, p in pairs(b) do
      local d = k[O]
      if d ~= nil and type(d) == type(p) then
        F[O] = d
      end
    end
    for O, p in pairs(k) do
      if F[O] == nil and b[O] == nil then
        F[O] = p
      end
    end
    if k.Mode == "FOV" then
      F.Mode = "Nearest"
      if type(k.FOVEnabled) ~= "boolean" then
        F.FOVEnabled = true
      end
    end
    if type(F.FOVRadius) ~= "number" or F.FOVRadius ~= F.FOVRadius then
      F.FOVRadius = b.FOVRadius
    end
    F.FOVRadius = math.clamp(F.FOVRadius, u, h)
    if F.Mode ~= "Nearest" and F.Mode ~= "Low Health" then
      F.Mode = "Nearest"
    end
    if not Y(F.ToggleKey) then
      F.ToggleKey = b.ToggleKey
    end
    if not Y(F.FOVKey) then
      F.FOVKey = b.FOVKey
    end
    if not Y(F.GuiKey) then
      F.GuiKey = b.GuiKey
    end
    return F
  end
  local function A(k)
    for O in pairs(b) do
      a[O] = k[O]
    end
    a.controls = type(k.controls) == "table" and k.controls or {}
  end
  local function g(k)
    return t .. ("/" .. (k .. ".json"))
  end
  local function K(k)
    if type(isfile) ~= "function" or type(readfile) ~= "function" then
      return nil
    end
    local F, d = pcall(isfile, k)
    if not F or not d then
      return nil
    end
    local B, j = pcall(function ()
      return X:JSONDecode(readfile(k))
    end)
    if B and type(j) == "table" then
      return j
    end
    return nil
  end
  local function W(k, F)
    if i.blocked[k] then
      return false, "migration failed; legacy data preserved"
    end
    if type(writefile) ~= "function" then
      return false, "writefile not available"
    end
    return pcall(function ()
      writefile(k, X:JSONEncode(F))
    end)
  end
  local function E()
    if type(makefolder) ~= "function" then
      return
    end
    local k, F = pcall(function ()
      return type(isfolder) == "function" and isfolder(t)
    end)
    if not ((k and F)) then
      pcall(makefolder, t)
    end
  end
  function i.copy(k, F, d)
    if type(isfile) ~= "function" or type(readfile) ~= "function" then
      table.insert(i.errors, "file API unavailable: " .. k)
      i.blocked[F] = true
      return
    end
    local B, j = pcall(isfile, F)
    if not B then
      i.blocked[F] = true
      table.insert(i.errors, "destination check failed: " .. F)
      return
    end
    if j then
      if not K(F) then
        i.blocked[F] = true
        table.insert(i.errors, "destination read/decode failed: " .. F)
      end
      return
    end
    local V, w = pcall(isfile, k)
    if not V then
      i.blocked[F] = true
      table.insert(i.errors, "legacy check failed: " .. k)
      return
    end
    if not w then
      return
    end
    local s, f = pcall(readfile, k)
    local J, M = false, nil
    if s then
      J, M = pcall(function ()
        return X:JSONDecode(f)
      end)
    end
    if not J or type(M) ~= "table" then
      i.blocked[F] = true
      table.insert(i.errors, "legacy read/decode failed: " .. k)
      return
    end
    i.fallback[F] = M
    if d then
      E()
    end
    local t, z = pcall(function ()
      if type(writefile) ~= "function" then
        error("writefile unavailable")
      end
      writefile(F, f)
      if readfile(F) ~= f then
        error("readback mismatch")
      end
    end)
    if not t then
      i.blocked[F] = true
      table.insert(i.errors, "migration failed: " .. (k .. (" -> " .. (F .. (": " .. tostring(z))))))
    else
      i.fallback[F] = nil
    end
  end
  function i.profiles()
    if type(listfiles) ~= "function" then
      table.insert(i.errors, "listfiles unavailable: SilentAimConfigs")
      return
    end
    if type(isfolder) == "function" then
      local k, F = pcall(isfolder, "SilentAimConfigs")
      if not k then
        table.insert(i.errors, "legacy folder check failed: SilentAimConfigs")
        return
      end
      if not F then
        return
      end
    end
    local k, F = pcall(listfiles, "SilentAimConfigs")
    if not k or type(F) ~= "table" then
      table.insert(i.errors, "legacy profiles could not be listed")
      return
    end
    for k, F in ipairs(F) do
      local d = (tostring(F)):match("([^/\\]+)$")
      local B = d and d:match("^(.-)%.json$")
      local X = I(B)
      if X then
        if i.profileSources and (i.profileSources[g(X)] and i.profileSources[g(X)] ~= F) then
          table.insert(i.errors, "profile name collision: " .. tostring(F))
        else
          i.profileSources = i.profileSources or {}
          i.profileSources[g(X)] = F
          i.copy(F, g(X), true)
        end
      elseif B then
        table.insert(i.errors, "invalid legacy profile name: " .. tostring(F))
      end
    end
  end
  i.copy("SilentAimConfig.json", M, false)
  i.copy("SilentAimUI.json", z, false)
  i.profiles()
  local function c()
    local k = {}
    if type(listfiles) == "function" then
      local F, d = pcall(function ()
        return type(isfolder) ~= "function" or isfolder(t)
      end)
      if F and d then
        local F, d = pcall(listfiles, t)
        if F and type(d) == "table" then
          for F, d in ipairs(d) do
            local B = (tostring(d)):match("([^/\\]+)$")
            local X = B and B:match("^(.-)%.json$")
            local j = I(X)
            if j and j == X then
              table.insert(k, j)
            end
          end
        end
      end
    end
    for F in pairs(i.fallback) do
      local d = F:match("^XGOD_Configs/(.-)%.json$")
      if d and not table.find(k, d) then
        table.insert(k, d)
      end
    end
    table.sort(k)
    return k
  end
  local function T(O)
    E()
    return W(g(O), a)
  end
  local function l(k)
    local F = {qualityLevel = 1}
    for O, p in ipairs(U) do
      F[p] = false
    end
    if type(k) == "table" then
      for d, B in ipairs(U) do
        if type(k[B]) == "boolean" then
          F[B] = k[B]
        end
      end
      if m(k.qualityLevel, 1, 21) then
        F.qualityLevel = math.floor(k.qualityLevel + .5)
      end
    end
    return F
  end
  local function R(k)
    local F = {stretch = false; amount = 70, esp = {}}
    for k, d in pairs(P) do
      F.esp[k] = d
    end
    if type(k) == "table" then
      if type(k.stretch) == "boolean" then
        F.stretch = k.stretch
      end
      if m(k.amount, 30, 100) then
        F.amount = math.floor(k.amount + .5)
      end
      if type(k.esp) == "table" then
        for d, B in ipairs(n) do
          if type(k.esp[B]) == "boolean" then
            F.esp[B] = k.esp[B]
          end
        end
        if m(k.esp.maxDistance, 50, 1000) then
          F.esp.maxDistance = math.floor(k.esp.maxDistance + .5)
        end
        if type(k.esp.highlightColor) == "string" and table.find(S, k.esp.highlightColor) then
          F.esp.highlightColor = k.esp.highlightColor
        end
      end
    end
    return F
  end
  local function D(k)
    local F = {autoShoot = false; noSpread = false; noRecoil = false, fastReload = false, autoReload = false, autoSprint = false, rapidFire = false}
    if type(k) == "table" then
      for d in pairs(F) do
        if type(k[d]) == "boolean" then
          F[d] = k[d]
        end
      end
    end
    return F
  end
  local function x(k)
    local F = {autoTrain = false; autoRebirth = false, antiAfk = false}
    if type(k) == "table" then
      for d in pairs(F) do
        if type(k[d]) == "boolean" then
          F[d] = k[d]
        end
      end
    end
    return F
  end
  local function Ov(k)
    local F = {enabled = false, wrap = "Olive", avatar = false}
    if type(k) == "table" then
      if type(k.enabled) == "boolean" then
        F.enabled = k.enabled
      end
      if type(k.avatar) == "boolean" then
        F.avatar = k.avatar
      end
      if type(k.wrap) == "string" and k.wrap:match("^[%w_]+$") then
        F.wrap = k.wrap
      end
    end
    return F
  end
  local function pv(k)
    local F = {stretch = "None", esp = "None"}
    if type(k) == "table" then
      if Y(k.stretch) then
        F.stretch = k.stretch
      end
      if Y(k.esp) then
        F.esp = k.esp
      end
    end
    return F
  end
  local function kv(k)
    local F = {theme = "Default", autoSave = false, autoExecute = false; lastConfig = "default", window = nil; screen = nil, opt = l(nil), visual = R(nil), binds = pv(nil); combat = D(nil), skin = Ov(nil), misc = x(nil); farmContinue = false; upgradeOrder = {}; upgradeSeenRarity = {}, startHidden = false}
    if type(k) ~= "table" then
      return F
    end
    if type(k.theme) == "string" and table.find(C, k.theme) then
      F.theme = k.theme
    end
    if type(k.autoSave) == "boolean" then
      F.autoSave = k.autoSave
    end
    if type(k.autoExecute) == "boolean" then
      F.autoExecute = k.autoExecute
    end
    local d = I(k.lastConfig)
    if d then
      F.lastConfig = d
    end
    local B = k.window
    if type(B) == "table" and (m(B.xs, - 2, 2) and (m(B.xo, - 10000, 10000) and (m(B.ys, - 2, 2) and m(B.yo, - 10000, 10000)))) then
      F.window = {xs = B.xs, xo = B.xo, ys = B.ys; yo = B.yo}
      if m(B.wo, 120, 4000) and m(B.ho, 100, 4000) then
        F.window.wo = math.floor(B.wo)
        F.window.ho = math.floor(B.ho)
      end
    end
    local X = k.screen
    if type(X) == "string" and #X <= 32 then
      F.screen = X
    end
    F.opt = l(k.opt)
    F.visual = R(k.visual)
    F.binds = pv(k.binds)
    F.combat = D(k.combat)
    F.skin = Ov(k.skin)
    F.misc = x(k.misc)
    if type(k.upgradeOrder) == "table" then
      local d = {}
      for k, B in ipairs(k.upgradeOrder) do
        if type(B) == "string" and (#B > 0 and (#B <= 100 and (not d[B] and #F.upgradeOrder < 500))) then
          d[B] = true
          table.insert(F.upgradeOrder, B)
        end
      end
    end
    if type(k.upgradeSeenRarity) == "table" then
      local d = 0
      for k, B in pairs(k.upgradeSeenRarity) do
        if d < 500 and (type(k) == "string" and (#k > 0 and (#k <= 100 and (type(B) == "string" and (#B > 0 and #B <= 40))))) then
          d += 1
          F.upgradeSeenRarity[k] = B
        end
      end
    end
    if type(k.farmContinue) == "boolean" then
      F.farmContinue = k.farmContinue
    end
    if type(k.startHidden) == "boolean" then
      F.startHidden = k.startHidden
    end
    return F
  end
  local Fv = kv(i.fallback[z] or K(z))
  local function dv()
    W(z, Fv)
  end
  local function Bv()
    local k = Fv.lastConfig
    local F = i.fallback[g(k)] or K(g(k))
    if not F and k == "default" then
      F = i.fallback[M] or K(M)
    end
    A(H(F))
  end
  Bv()
  local Xv = 0
  local function jv()
    if not Fv.autoSave then
      return
    end
    Xv = Xv + 1
    local k = Xv
    task.delay(.4, function ()
      if k == Xv and (Fv.autoSave and not o) then
        T(Fv.lastConfig)
      end
    end)
  end
  local Vv
  do
    local k, F = pcall(function ()
      return j:WaitForChild("Remotes", 10)
    end)
    if k and F then
      local k, d = pcall(function ()
        return F:WaitForChild("Fire", 10)
      end)
      if k then
        Vv = d
      end
    end
  end
  local wv = {initializing = true; modules = {bullets = nil; zr = nil}, modulePaths = {{key = "bullets", name = "Bullets", paths = {{"ReplicatedStorage"; "Shared"; "Bullets"}; {"ReplicatedStorage"; "Bullets"}}}; {key = "zr"; name = "ZombieRenderer"; paths = {{"ReplicatedStorage"; "Shared"; "ZombieRenderer"}, {"ReplicatedStorage", "ZombieRenderer"}}}}, loaded = false; modulesWarned = false}
  function wv.snapListenerCount()
    local k, F = pcall(wv.netRemote, "ZombieSnap")
    if not k or not F then
      return nil
    end
    if type(getconnections) == "function" then
      local k, d = pcall(getconnections, F.OnClientEvent)
      if k and type(d) == "table" then
        return #d, F
      end
    end
    return - 1, F
  end
  function wv.snapKeepAlive()
    if o then
      return false
    end
    local k, F = pcall(wv.netRemote, "ZombieSnap")
    if o or not k or not F then
      return false
    end
    if wv.snapKeepAliveConn then
      return true
    end
    local d, B = pcall(function ()
      return F.OnClientEvent:Connect(function ()
      end)
    end)
    if d then
      wv.snapKeepAliveConn = B
      return true
    end
    return false
  end
  function wv.ensureSnapListener()
    if o then
      return true
    end
    local k = wv.snapListenerCount()
    if k == nil then
      return true
    end
    if k and k > 0 then
      wv.snapHealAt = nil
      return true
    end
    local F = os.clock()
    if wv.snapHealAt and F < wv.snapHealAt then
      return true
    end
    wv.snapHealAt = F + 30
    if k == 0 and ((wv.snapRepairs or 0)) < 3 then
      wv.snapRepairs = ((wv.snapRepairs or 0)) + 1
      local F = wv.modules.zr
      if not F then
        wv.modules.zr = nil
        wv.loaded = false
        F = wv.requireModule("zr")
      end
      if o then
        return true
      end
      if F and type(F.start) == "function" then
        pcall(F.start)
      end
      k = wv.snapListenerCount()
    end
    if k == - 1 or k == 0 then
      wv.snapKeepAlive()
    end
    return k ~= 0
  end
  f.SilentAimSnapStatus = function ()
    return (wv.snapListenerCount())
  end
  f.SilentAimSnapHeal = function ()
    wv.snapRepairs = 0
    wv.nextSnapCheckAt = 0
    local k, F = pcall(wv.ensureSnapListener)
    return k and F
  end
  f.SilentAimSnapKeepAlive = function ()
    return wv.snapKeepAlive()
  end
  wv.startupSnapStatus = f.SilentAimSnapStatus
  wv.startupSnapHeal = f.SilentAimSnapHeal
  wv.startupSnapKeepAlive = f.SilentAimSnapKeepAlive
  function wv.stopStartupBackground()
    if wv.snapKeepAliveConn then
      pcall(function ()
        wv.snapKeepAliveConn:Disconnect()
      end)
      wv.snapKeepAliveConn = nil
    end
    if f.SilentAimSnapStatus == wv.startupSnapStatus then
      f.SilentAimSnapStatus = nil
    end
    if f.SilentAimSnapHeal == wv.startupSnapHeal then
      f.SilentAimSnapHeal = nil
    end
    if f.SilentAimSnapKeepAlive == wv.startupSnapKeepAlive then
      f.SilentAimSnapKeepAlive = nil
    end
  end
  function wv.reportStartupFailure(k, F)
    local d = k .. (": " .. string.sub(tostring(F or "unknown error"), 1, 180))
    f.SilentAimStartupError = d
    pcall(function ()
      task.spawn(function ()
        for k = 1, 3, 1 do
          local F = pcall(function ()
            (game:GetService("StarterGui")):SetCore("SendNotification", {Title = "XGOD Hub", Text = d, Duration = 8})
          end)
          if F then
            return
          end
          if k < 3 then
            task.wait(.5)
          end
        end
      end)
    end)
  end
  local sv
  function wv.findModule(k)
    local F = nil
    for d, B in ipairs(wv.modulePaths) do
      if B.key == k then
        F = B
        break
      end
    end
    if not F then
      return nil
    end
    for k, F in ipairs(F.paths) do
      local d = game
      for O, p in ipairs(F) do
        d = d and d:FindFirstChild(p)
      end
      if d and d:IsA("ModuleScript") then
        return d
      end
    end
    local d = F.name
    local B, X = pcall(function ()
      return game:GetDescendants()
    end)
    if B and type(X) == "table" then
      for k, F in ipairs(X) do
        if F:IsA("ModuleScript") and F.Name == d then
          return F
        end
      end
    end
    return nil
  end
  function wv.requireModule(k)
    local F = wv.findModule(k)
    if not F then
      return nil
    end
    local d = getthreadidentity and getthreadidentity()
    local B, X = pcall(require, F)
    if d and setthreadidentity then
      pcall(setthreadidentity, d)
    end
    if not B or type(X) ~= "table" then
      return nil
    end
    return X
  end
  function wv.loadModules(k)
    if o then
      return false
    end
    if wv.loaded then
      return true
    end
    local F, d = wv.modules.bullets, wv.modules.zr
    if not F then
      local k = wv.requireModule("bullets")
      if o then
        return false
      end
      if k and type(k.fire) == "function" then
        F = k
        wv.modules.bullets = k
        if sv then
          k.fire = sv
        end
      end
    end
    if not d then
      local k = wv.requireModule("zr")
      if o then
        return false
      end
      if k and type(k.targets) == "function" then
        d = k
        wv.modules.zr = k
        if type(k.start) == "function" then
          pcall(k.start)
        end
      end
    end
    if o then
      return false
    end
    wv.loaded = F ~= nil and d ~= nil
    if k and (not wv.initializing and (not wv.loaded and (not wv.modulesWarned and wv.fluent))) then
      wv.modulesWarned = true
      pcall(function ()
        wv.fluent:Notify({Title = "XGOD Hub"; Content = "Game modules not loaded yet. The menu works; aiming starts on its own.", Duration = 6})
      end)
    end
    return wv.loaded
  end
  wv.onModulesLoaded = nil
  wv.loadModules(true)
  task.spawn(function ()
    for k = 1, 60, 1 do
      if wv.loaded then
        return
      end
      task.wait(3)
      if o then
        return
      end
      if wv.loadModules(true) then
        if wv.onModulesLoaded then
          pcall(wv.onModulesLoaded)
        end
        return
      end
    end
  end)
  task.spawn(function ()
    for k = 1, 1200, 1 do
      task.wait(3)
      if o then
        return
      end
      pcall(wv.ensureSnapListener)
    end
  end)
  local fv = {active = false}
  function wv.discoverWeaponController()
    if wv.weaponController then
      return wv.weaponController
    end
    local function k(k)
      for k, F in ipairs(k) do
        if F:IsA("ModuleScript") and F.Name == "WeaponController" then
          local k, d = pcall(require, F)
          if k and (type(d) == "table" and (type(d.update) == "function" and (type(d.weapon) == "function" and type(d.able) == "function"))) then
            return d
          end
        end
      end
    end
    wv.weaponController = k(game:GetDescendants())
    if not wv.weaponController and type(getnilinstances) == "function" then
      local F, d = pcall(getnilinstances)
      if F and type(d) == "table" then
        wv.weaponController = k(d)
      end
    end
    return wv.weaponController
  end
  wv.ammo = {mag = nil, reserve = nil, capacity = nil, endless = false; reloading = false; reloadAt = 0; at = 0, reloadEndAt = nil, clientAnim = nil, animMul = nil, serverRefill = nil, hooked = false; nextFindAt = 0, serverMag = nil, serverReserve = nil; serverAt = 0; nextServerFindAt = 0}
  function wv.netRemote(k)
    local F, d = pcall(function ()
      local k = j:FindFirstChild("Shared")
      local F = k and k:FindFirstChild("Net")
      return F and require(F)
    end)
    if F and (type(d) == "table" and type(d.get) == "function") then
      local F, B = pcall(d.get, k)
      if F and typeof(B) == "Instance" then
        return B
      end
    end
    local B = j:FindFirstChild("Remotes")
    local X = B and B:FindFirstChild(k)
    if X then
      return X
    end
    for F, d in ipairs(j:GetDescendants()) do
      if d.Name == k and d:IsA("RemoteEvent") then
        return d
      end
    end
    return nil
  end
  function wv.hookWeaponState()
    local k = wv.ammo
    if k.serverHooked then
      return true
    end
    local F = os.clock()
    if F < k.nextServerFindAt then
      return false
    end
    k.nextServerFindAt = F + 2
    local d = wv.netRemote("WeaponState")
    if not d then
      return false
    end
    local function B(k)
      if type(k) ~= "table" then
        return false
      end
      local F = k.ammo
      if type(F) ~= "table" then
        return false
      end
      local d = F[k.equipped]
      if type(d) ~= "table" then
        d = F[1]
        if type(d) ~= "table" then
          for k, F in next, F do
            d = type(F) == "table" and F or nil
            break
          end
        end
      end
      if type(d) ~= "table" or type(d.mag) ~= "number" then
        return false
      end
      local B = os.clock()
      local X = wv.ammo
      if type(d.mag) == "number" and (d.mag > 0 and (X.reloadAt > 0 and B - X.reloadAt < 6)) then
        X.serverRefill = B - X.reloadAt
      end
      X.serverMag = d.mag
      X.serverReserve = d.reserve
      X.serverAt = B
      return true
    end
    local X, j = pcall(function ()
      return d.OnClientEvent:Connect(B)
    end)
    if X then
      wv.ammo.serverConn = j
    end
    wv.ammo.serverHooked = X
    return X
  end
  function wv.hookAmmo()
    local k = wv.ammo
    if k.hooked then
      return true
    end
    local F = os.clock()
    if F < k.nextFindAt then
      return false
    end
    k.nextFindAt = F + .5
    local function d(k)
      if not k:IsA("ModuleScript") then
        return nil
      end
      local F, d = pcall(require, k)
      if F and (type(d) == "table" and type(d.setAmmo) == "function") then
        return d
      end
      return nil
    end
    local function B(k, F)
      for k, B in ipairs(k) do
        if not F or B.Name == "Hud" then
          local O = d(B)
          if O then
            return O
          end
        end
      end
      return nil
    end
    local X = B(game:GetDescendants(), true)
    if not X then
      X = B(game:GetDescendants(), false)
    end
    if not X and type(getnilinstances) == "function" then
      local k, F = pcall(getnilinstances)
      if k and type(F) == "table" then
        X = B(F, true) or B(F, false)
      end
    end
    if not X then
      return false
    end
    local j = X.setAmmo
    local V = X.setReloading
    local w = X.reloaded
    local function s(O, p)
      return pcall(function ()
        X[O] = p
      end) and X[O] == p
    end
    if not s("setAmmo", function (F, d, B, X, V)
      if type(F) == "number" then
        k.mag = F
        k.reserve = d
        k.capacity = B
      end
      k.endless = X == true
      k.at = os.clock()
      return j(F, d, B, X, V)
    end) then
      return false
    end
    if type(V) == "function" then
      s("setReloading", function (F)
        local d = os.clock()
        k.reloading = F ~= false and F ~= nil
        k.at = d
        if k.reloading then
          k.reloadAt = d
          k.reloadEndAt = nil
        else
          k.reloadEndAt = d
          if k.reloadAt > 0 and d > k.reloadAt then
            k.clientAnim = d - k.reloadAt
          end
        end
        return V(F)
      end)
    end
    if type(w) == "function" then
      s("reloaded", function (F, d)
        local B = os.clock()
        k.reloading = false
        k.at = B
        k.reloadEndAt = B
        if k.reloadAt > 0 and B > k.reloadAt then
          k.clientAnim = B - k.reloadAt
        end
        return w(F, d)
      end)
    end
    k.hooked = true
    return true
  end
  local function Jv()
    local k = {}
    local F = {}
    if type(gethui) == "function" then
      local k, d = pcall(gethui)
      if k and d then
        table.insert(F, d)
      end
    end
    local d, B = pcall(function ()
      return game:GetService("CoreGui")
    end)
    if d and B then
      table.insert(F, B)
    end
    local X = J:FindFirstChildOfClass("PlayerGui")
    if X then
      table.insert(F, X)
    end
    for F, d in ipairs(F) do
      pcall(function ()
        for F, d in ipairs(d:GetChildren()) do
          if d:IsA("ScreenGui") then
            k[d] = true
          end
        end
      end)
    end
    return k
  end
  local function Mv(k, F, d)
    for k, B in ipairs(k:GetDescendants()) do
      if B:IsA("Frame") and (B.Size.X.Scale == 0 and (B.Size.X.Offset == F and (B.Size.Y.Scale == 0 and B.Size.Y.Offset == d))) then
        return B
      end
    end
    return nil
  end
  local tv = Jv()
  local zv, iv = pcall(function ()
    local F = (loadstring([====[
--[=[
MIT License

Copyright (c) 2025 deividcomsono

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.


MIT License

Copyright (c) 2025 deividcomsono

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.


ISC License

Copyright (c) 2026 Lucide Icons and Contributors

Permission to use, copy, modify, and/or distribute this software for any
purpose with or without fee is hereby granted, provided that the above
copyright notice and this permission notice appear in all copies.

THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

---

The following Lucide icons are derived from the Feather project:

airplay, alert-circle, alert-octagon, alert-triangle, aperture, arrow-down-circle, arrow-down-left, arrow-down-right, arrow-down, arrow-left-circle, arrow-left, arrow-right-circle, arrow-right, arrow-up-circle, arrow-up-left, arrow-up-right, arrow-up, at-sign, calendar, cast, check, chevron-down, chevron-left, chevron-right, chevron-up, chevrons-down, chevrons-left, chevrons-right, chevrons-up, circle, clipboard, clock, code, columns, command, compass, corner-down-left, corner-down-right, corner-left-down, corner-left-up, corner-right-down, corner-right-up, corner-up-left, corner-up-right, crosshair, database, divide-circle, divide-square, dollar-sign, download, external-link, feather, frown, hash, headphones, help-circle, info, italic, key, layout, life-buoy, link-2, link, loader, lock, log-in, log-out, maximize, meh, minimize, minimize-2, minus-circle, minus-square, minus, monitor, moon, more-horizontal, more-vertical, move, music, navigation-2, navigation, octagon, pause-circle, percent, plus-circle, plus-square, plus, power, radio, rss, search, server, share, shopping-bag, sidebar, smartphone, smile, square, table-2, tablet, target, terminal, trash-2, trash, triangle, tv, type, upload, x-circle, x-octagon, x-square, x, zoom-in, zoom-out

The MIT License (MIT) (for the icons listed above)

Copyright (c) 2013-present Cole Bemis

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

]=]
local Library = (function()
local cloneCandidate = cloneref or clonereference
local function cloneref(instance: any)
    if typeof(instance) ~= "Instance" then return instance end
    if type(cloneCandidate) == "function" then
        local ok, cloned = pcall(cloneCandidate, instance)
        if ok and typeof(cloned) == "Instance" then return cloned end
    end
    return instance
end
local coreOk, rawCoreGui = pcall(function() return game:GetService("CoreGui") end)
local CoreGui = if coreOk and typeof(rawCoreGui) == "Instance" then cloneref(rawCoreGui) else nil
local GuiService: GuiService = cloneref(game:GetService("GuiService"))
local Players: Players = cloneref(game:GetService("Players"))
local RunService: RunService = cloneref(game:GetService("RunService"))
local SoundService: SoundService = cloneref(game:GetService("SoundService"))
local UserInputService: UserInputService = cloneref(game:GetService("UserInputService"))
local TextService: TextService = cloneref(game:GetService("TextService"))
local Teams: Teams = cloneref(game:GetService("Teams"))
local TweenService: TweenService = cloneref(game:GetService("TweenService"))

local getgenv = getgenv or function()
    return shared
end
local setclipboard = setclipboard or nil
local protectgui = protectgui or (syn and syn.protect_gui) or function() end
local gethui = gethui or function()
    return CoreGui
end

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local Mouse = cloneref(LocalPlayer:GetMouse())

local Labels = {}
local Buttons = {}
local Toggles = {}
local Options = {}
local Tooltips = {}

local BaseURL = "https://raw.githubusercontent.com/deividcomsono/Obsidian/refs/heads/main/"
local CustomImageManager = {}
local CustomImageManagerAssets = {
    TransparencyTexture = {
        RobloxId = 139785960036434,
        Path = "Obsidian/assets/TransparencyTexture.png",
        URL = BaseURL .. "assets/TransparencyTexture.png",

        Id = nil,
    },

    SaturationMap = {
        RobloxId = 4155801252,
        Path = "Obsidian/assets/SaturationMap.png",
        URL = BaseURL .. "assets/SaturationMap.png",

        Id = nil,
    },

    LoadingIcon = {
        RobloxId = 97544096941083,
        Path = "Obsidian/assets/LoadingIcon.png",
        URL = BaseURL .. "assets/LoadingIcon.png",

        Id = nil,
    },

    CheckIcon = {
        RobloxId = 97682394690683,
        Path = "Obsidian/assets/CheckIcon.png",
        URL = BaseURL .. "assets/CheckIcon.png",

        Id = nil,
    },
}
do
    local function RecursiveCreatePath(Path: string, IsFile: boolean?)
        if not isfolder or not makefolder then
            return
        end

        local Segments = Path:split("/")
        local TraversedPath = ""

        if IsFile then
            table.remove(Segments, #Segments)
        end

        for _, Segment in ipairs(Segments) do
            if not isfolder(TraversedPath .. Segment) then
                makefolder(TraversedPath .. Segment)
            end

            TraversedPath = TraversedPath .. Segment .. "/"
        end

        return TraversedPath
    end

    function CustomImageManager.AddAsset(
        AssetName: string,
        RobloxAssetId: number,
        URL: string,
        ForceRedownload: boolean?
    )
        if CustomImageManagerAssets[AssetName] ~= nil then
            error(string.format("Asset %q already exists", AssetName))
        end

        assert(typeof(RobloxAssetId) == "number", "RobloxAssetId must be a number")

        CustomImageManagerAssets[AssetName] = {
            RobloxId = RobloxAssetId,
            Path = string.format("Obsidian/custom_assets/%s", AssetName),
            URL = URL,

            Id = nil,
        }

        CustomImageManager.DownloadAsset(AssetName, ForceRedownload)
    end

    function CustomImageManager.GetAsset(AssetName: string)
        if not CustomImageManagerAssets[AssetName] then
            return nil
        end

        local AssetData = CustomImageManagerAssets[AssetName]
        if AssetData.Id then
            return AssetData.Id
        end

        local AssetID = string.format("rbxassetid://%s", AssetData.RobloxId)

        if getcustomasset then
            local Success, NewID = pcall(getcustomasset, AssetData.Path)

            if Success and NewID then
                AssetID = NewID
            end
        end

        AssetData.Id = AssetID
        return AssetID
    end

    -- Controlled offline candidate: never download or overwrite assets.
    function CustomImageManager.DownloadAsset(AssetName: string, ForceRedownload: boolean?)
        return false, "offline assets disabled"
    end

    for AssetName, _ in CustomImageManagerAssets do
        CustomImageManager.DownloadAsset(AssetName)
    end
end

local Library = {
    LocalPlayer = LocalPlayer,
    IsRobloxFocused = true,

    --// Device \\--
    DevicePlatform = nil,
    IsMobile = false,

    --// Obsidian Windows \\--
    ScreenGui = nil,
    Floats = nil,
    Overlay = nil,

    Window = nil,
    WindowContainer = nil,

    --// Search \\--
    SearchText = "",
    Searching = false,
    GlobalSearch = false,
    LastSearchTab = nil,

    --// Tabs \\--
    ActiveTab = nil,
    PreviousTab = nil,
    Tabs = {},
    TabButtons = {},

    --// Dependency Boxes \\--
    DependencyBoxes = {},

    --// Keybinds Frame \\--
    KeybindFrame = nil,
    KeybindContainer = nil,
    KeybindToggles = {},
    KeybindMenu = nil,

    --// Notifications \\--
    Notifications = {},
    NotifySide = "Right",
    NotifyTweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),

    --// Dialogues \\--
    Dialogues = {},
    ActiveDialog = nil,

    --// Loading Window \\--
    ActiveLoading = nil,

    --// Context Menu \\--
    ContextMenus = {}, 

    --// Corners \\--
    Corners = {},
    SpecificCorners = {},

    --// Animations \\--
    TweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),

    TabTransitionInfo = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    TabSwipeOffset = 26,
    TabSwipeFrom = "bottom",

    WindowAnimationInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    DropdownTransitionInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    KeyPickerTransitionInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),

    GroupboxTweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    RotatingChevronTweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),

    Animations = {
        ToggleWindow = false,
        TabSwitch = false,
        Groupbox = false,
        Dropdown = false,
        KeyPicker = false
    },

    --// States \\--
    Toggled = false,
    Unloaded = false,

    --// Elements \\--
    Labels = Labels,
    Buttons = Buttons,
    Toggles = Toggles,
    Options = Options,

    --// Options \\--
    ToggleKeybind = Enum.KeyCode.RightControl,
    ShowToggleFrameInKeybinds = true,

    NotifyOnError = false,
    ShowCustomCursor = true,
    ForceCheckbox = false,

    CantDragForced = false,
    DraggableElements = {},

    --// Pop Out \\--
    PopOutSnapDistance = 80,
    PopOutDragThreshold = 8,
    PopOutHoldTime = 0.15,

    --// Signals \\--
    Signals = {},
    UnloadSignals = {},

    OriginalMinSize = Vector2.new(480, 360),
    MinSize = Vector2.new(480, 360),
    DPIScale = 1,
    CornerRadius = 4,

    --// Scheme \\--
    IsLightTheme = false,
    Scheme = {
        BackgroundColor = Color3.fromRGB(15, 15, 15),
        MainColor = Color3.fromRGB(25, 25, 25),
        AccentColor = Color3.fromRGB(125, 85, 255),
        OutlineColor = Color3.fromRGB(40, 40, 40),
        FontColor = Color3.new(1, 1, 1),
        Font = Font.fromEnum(Enum.Font.Code),

        RedColor = Color3.fromRGB(255, 50, 50),
        DestructiveColor = Color3.fromRGB(220, 38, 38),
        DarkColor = Color3.new(0, 0, 0),
        WhiteColor = Color3.new(1, 1, 1),

        BackgroundImage = ""
    },

    --// Registry \\--
    Registry = {},
    Scales = {},
    ScalesOffset = {},

    --// Mouse \\--
    OriginalMouseIconEnabled = UserInputService.MouseIconEnabled,
    ShowCursorBinding = string.sub(tostring({}), 10),

    --// Image Manager \\--
    ImageManager = CustomImageManager,

    --// Misc \\--
    Notify = nil, Toggle = nil -- we love luau lsp
}

if RunService:IsStudio() then
    if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
        Library.IsMobile = true
        Library.OriginalMinSize = Vector2.new(480, 240)
    else
        Library.IsMobile = false
        Library.OriginalMinSize = Vector2.new(480, 360)
    end
else
    pcall(function()
        Library.DevicePlatform = UserInputService:GetPlatform()
    end)

    Library.IsMobile = (Library.DevicePlatform == Enum.Platform.Android or Library.DevicePlatform == Enum.Platform.IOS)
    Library.OriginalMinSize = Library.IsMobile and Vector2.new(480, 240) or Vector2.new(480, 360)
end

local Templates = {
    --// UI \\--
    Frame = {
        BorderSizePixel = 0,
    },
    ImageLabel = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    },
    ImageButton = {
        AutoButtonColor = false,
        BorderSizePixel = 0,
    },
    ScrollingFrame = {
        BorderSizePixel = 0,
    },
    TextLabel = {
        BorderSizePixel = 0,
        FontFace = "Font",
        RichText = true,
        TextColor3 = "FontColor",
    },
    TextButton = {
        AutoButtonColor = false,
        BorderSizePixel = 0,
        FontFace = "Font",
        RichText = true,
        TextColor3 = "FontColor",
    },
    TextBox = {
        BorderSizePixel = 0,
        FontFace = "Font",
        PlaceholderColor3 = function()
            local H, S, V = Library.Scheme.FontColor:ToHSV()
            return Color3.fromHSV(H, S, V / 2)
        end,
        Text = "",
        TextColor3 = "FontColor",
    },
    UIListLayout = {
        SortOrder = Enum.SortOrder.LayoutOrder,
    },
    UIStroke = {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    },

    --// Library \\--
    Window = {
        Title = "No Title",
        Footer = "No Footer",

        Position = UDim2.fromOffset(6, 6),
        Size = UDim2.fromOffset(720, 600),
        IconSize = UDim2.fromOffset(30, 30),

        AutoShow = true,
        Center = true,
        Resizable = true,
        AlwaysOnTop = false,

        --// Window Snapping \\--
        Snapping = false,
        SnapDistance = 28,
        SnapMargin = 8,
        SnapAvoidCoreGui = true,

        SearchbarSize = UDim2.fromScale(1, 1),
        GlobalSearch = false,

        CornerRadius = 4,
        NotifySide = "Right",
        ShowCustomCursor = true,

        Font = Enum.Font.Code,
        ToggleKeybind = Enum.KeyCode.RightControl,

        ShowMobileButtons = true,
        MobileButtonsSide = "Left",

        UnlockMouseWhileOpen = true,

        EnableSidebarResize = false,
        EnableCompacting = true,
        DisableCompactingSnap = false,
        SidebarCompacted = false,
        MinContainerWidth = 256,

        --// Snapping \\--
        MinSidebarWidth = 128,
        SidebarCompactWidth = 48,
        SidebarCollapseThreshold = 0.5,

        --// Dragging \\--
        CompactWidthActivation = 128,

        --// Background \\--
        BackgroundImage = "",

        --// Animations \\--
        Animations = {
            ToggleWindow = false,
            TabSwitch = false,
            Groupbox = false,
            Dropdown = false,
            KeyPicker = false,
        },

        TabTransitionTime = 0.22,
        TabSwipeOffset = 26,
        TabSwipeFrom = "bottom",
        TabButtonsStyle = {
            Gap = 0,
            Padding = 0,
            CornerRadius = 0,
            Indicator = false,
            IndicatorWidth = 2,
            IndicatorHeight = 20,
        },
    },
    Groupbox = {
        Side = 1,
        Name = "Groupbox",
        IconName = nil,
        Description = nil,
        Visible = true,
        Collapsed = false,
        DisableCollapsing = false,
        MaxHeight = nil,
        PopOut = true,
        MaxPopOutHeight = nil,
        PopOutWidth = nil,
    },
    Tabbox = {
        Side = 1,
        Name = nil,
        MaxHeight = nil,
        PopOut = true,
        MaxPopOutHeight = nil,
        PopOutWidth = nil,
    },
    Settings = {
        Width = nil,
    },
    Dialog = {
        Title = "Dialog",
        Description = "Description",
        AutoDismiss = true,
        OutsideClickDismiss = true,
        FooterButtons = {}
    },
    Loading = {
        Title = "mspaint",
        Icon = 95816097006870,
        IconSize = UDim2.fromOffset(30, 30),

        LoadingIcon = CustomImageManager.GetAsset("LoadingIcon"),
        LoadingIconColor = nil,
        LoadingIconTweenTime = 1,

        CurrentStep = 0,
        TotalSteps = 10,

        ShowSidebar = false,
        AutoResizeHeight = false,
        AlwaysOnTop = true,

        WindowWidth = 450,
        WindowHeight = 275,

        ContentWidth = 450,
        SidebarWidth = 250,
    },
    Toggle = {
        Text = "Toggle",
        Default = false,

        Callback = function() end,
        Changed = function() end,

        Risky = false,
        Disabled = false,
        Visible = true,
    },
    Input = {
        Text = "Input",
        Default = "",
        Finished = false,
        Numeric = false,
        ClearTextOnFocus = true,
        ClearTextOnBlur = false,
        Placeholder = "",
        AllowEmpty = true,
        EmptyReset = "---",

        Callback = function() end,
        Changed = function() end,
        VerifyValue = nil,

        Disabled = false,
        Visible = true,
    },
    Slider = {
        Text = "Slider",
        Default = 0,
        Min = 0,
        Max = 100,
        Rounding = 0,

        Prefix = "",
        Suffix = "",

        Callback = function() end,
        Changed = function() end,

        Disabled = false,
        Visible = true,

        AllowRightClickInput = true
    },
    Dropdown = {
        Values = {},
        DisabledValues = {},
        ValueImages = {},

        Multi = false,
        DragSelect = false,
        MaxVisibleDropdownItems = 8,
        KeepDisabledValuePosition = false,
        AutoWidth = false,

        Callback = function() end,
        Changed = function() end,

        Disabled = false,
        Visible = true,
    },
    Viewport = {
        Object = nil,
        Camera = nil,
        Clone = true,
        AutoFocus = true,
        Interactive = false,
        Height = 200,
        Visible = true,
    },
    Image = {
        Image = "",
        Transparency = 0,
        BackgroundTransparency = 0,
        Color = Color3.new(1, 1, 1),
        RectOffset = Vector2.zero,
        RectSize = Vector2.zero,
        ScaleType = Enum.ScaleType.Fit,
        Height = 200,
        Visible = true,
    },
    Video = {
        Video = "",
        Looped = false,
        Playing = false,
        Volume = 1,
        Height = 200,
        Visible = true,
    },
    UIPassthrough = {
        Instance = nil,
        Height = 24,
        Visible = true,
    },

    --// Addons \\-
    KeyPicker = {
        Text = "KeyPicker",

        Default = "None",
        DefaultModifiers = {},

        Blacklisted = {},
        BlacklistedModifiers = {},
        Whitelisted = {},
        WhitelistedModifiers = {},

        Mode = "Toggle",
        Modes = { "Always", "Toggle", "Hold" },
        SyncToggleState = false,

        Callback = function() end,
        ChangedCallback = function() end,
        Changed = function() end,
        Clicked = function() end,
    },
    ColorPicker = {
        Default = Color3.new(1, 1, 1),

        Resizable = true,

        Callback = function() end,
        Changed = function() end,
    },
}

local Places = {
    Bottom = { 0, 1 },
    Right = { 1, 0 },
}
local Sizes = {
    Left = { 0.5, 1 },
    Right = { 0.5, 1 },
}
local SideIndex = {
    left = 1,
    right = 2,
}

--// Scheme Functions \\--
local SchemeReplaceAlias = {
    RedColor = "Red",
    WhiteColor = "White",
    DarkColor = "Dark"
}

local SchemeAlias = {
    Red = "RedColor",
    White = "WhiteColor",
    Dark = "DarkColor"
}

local function GetSchemeValue(Index)
    if not Index then
        return nil
    end

    local ReplaceAliasIndex = SchemeReplaceAlias[Index]
    if ReplaceAliasIndex and Library.Scheme[ReplaceAliasIndex] ~= nil then
        Library.Scheme[Index] = Library.Scheme[ReplaceAliasIndex]
        Library.Scheme[ReplaceAliasIndex] = nil

        return Library.Scheme[Index]
    end

    local AliasIndex = SchemeAlias[Index]
    if AliasIndex and Library.Scheme[AliasIndex] ~= nil then
        return Library.Scheme[AliasIndex]
    end

    return Library.Scheme[Index]
end

local function GetTextStrokeColor(): Color3
    local Color = Library.Scheme.FontColor
    return (Color.R * 0.299 + Color.G * 0.587 + Color.B * 0.114) > 0.5 and Library.Scheme.DarkColor or Library.Scheme.WhiteColor
end

--// Basic Functions \\--
local function WaitForEvent(Event, Timeout, Condition)
    local Bindable = Instance.new("BindableEvent")
    local Connection = Event:Once(function(...)
        if not Condition or typeof(Condition) == "function" and Condition(...) then
            Bindable:Fire(true)
        else
            Bindable:Fire(false)
        end
    end)
    task.delay(Timeout, function()
        Connection:Disconnect()
        Bindable:Fire(false)
    end)

    local Result = Bindable.Event:Wait()
    Bindable:Destroy()

    return Result
end

local function IsMouseInput(Input: InputObject, IncludeM2: boolean?)
    return Input.UserInputType == Enum.UserInputType.MouseButton1
        or (IncludeM2 == true and Input.UserInputType == Enum.UserInputType.MouseButton2)
        or Input.UserInputType == Enum.UserInputType.Touch
end
local function IsClickInput(Input: InputObject, IncludeM2: boolean?)
    return IsMouseInput(Input, IncludeM2)
        and Input.UserInputState == Enum.UserInputState.Begin
        and Library.IsRobloxFocused
end
local function IsHoverInput(Input: InputObject)
    return (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch)
        and Input.UserInputState == Enum.UserInputState.Change
end
local function IsDragInput(Input: InputObject, IncludeM2: boolean?)
    return IsMouseInput(Input, IncludeM2)
        and (Input.UserInputState == Enum.UserInputState.Begin or Input.UserInputState == Enum.UserInputState.Change)
        and Library.IsRobloxFocused
end
local function IsMouseClickInput(Input: InputObject)
    return Input.UserInputType == Enum.UserInputType.MouseButton1 or
        Input.UserInputType == Enum.UserInputType.MouseButton2 or
        Input.UserInputType == Enum.UserInputType.MouseButton3
end
local function IsMovementInput(Input: InputObject)
    return (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch)
        and Library.IsRobloxFocused
end

local function GetTableSize(Table: { [any]: any })
    local Size = 0

    for _, _ in Table do
        Size += 1
    end

    return Size
end
local function IsSequentialArray(Table: { [any]: any })
    for Key in Table do
        if typeof(Key) ~= "number" or Key < 1 or Key % 1 ~= 0 then
            return false
        end
    end

    return true
end

local function IsDropdownDivider(Value: any): boolean
    return typeof(Value) == "table" and Value.DropdownDivider == true
end

function Library:DropdownDivider(Title: string?)
    return { DropdownDivider = true, Title = Title }
end

local function StopTween(Tween: TweenBase, Destroy: boolean?)
    if not Tween then
        return
    end

    if Tween.PlaybackState == Enum.PlaybackState.Playing then
        Tween:Cancel()
    end

    if Destroy == true then
        pcall(Tween.Destroy, Tween)
    end
end

local function Trim(Text: string)
    return Text:match("^%s*(.-)%s*$")
end
local function Round(Value, Rounding)
    assert(Rounding >= 0, "Invalid rounding number.")

    if Rounding == 0 then
        return math.floor(Value)
    end

    return tonumber(string.format("%." .. Rounding .. "f", Value))
end

--// Fuzzy Search \\--
local function LowerText(Text: string): string
    return (Text:lower():gsub("[\195\206\208][\128-\191]", function(Char)
        local Code = utf8.codepoint(Char)
        if (Code >= 0xC0 and Code <= 0xDE and Code ~= 0xD7) or (Code >= 0x391 and Code <= 0x3AB) or (Code >= 0x410 and Code <= 0x42F) then
            return utf8.char(Code + 32)
        elseif Code >= 0x400 and Code <= 0x40F then
            return utf8.char(Code + 80)
        end

        return Char
    end))
end

local function FuzzyScore(Text: string, Search: string): (boolean, number)
    if Search == "" then
        return true, 0
    end
    if Text == "" then
        return false, 0
    end

    --// Fast path: literal substring match (also the best possible score) \\--
    local ExactIdx = Text:find(Search, 1, true)
    if ExactIdx then
        local PrevChar = ExactIdx > 1 and Text:sub(ExactIdx - 1, ExactIdx - 1) or ""
        local AtBoundary = ExactIdx == 1 or PrevChar:match("[%s%p_]") ~= nil

        return true, 1e5 - ExactIdx + (AtBoundary and 500 or 0) + (Search:len() * 5)
    end

    --// Fallback: fuzzy, in-order, non-consecutive character matching \\--
    local TextChars, SearchChars = {}, {}
    for Char in Text:gmatch(utf8.charpattern) do table.insert(TextChars, Char) end
    for Char in Search:gmatch(utf8.charpattern) do table.insert(SearchChars, Char) end

    local TextLen, SearchLen = #TextChars, #SearchChars
    if SearchLen > TextLen then
        return false, 0
    end

    local SearchIdx = 1
    local Score = 0
    local RunLength = 0
    local LastMatchIdx = 0

    for TextIdx = 1, TextLen do
        if SearchIdx > SearchLen then
            break
        end

        if TextChars[TextIdx] == SearchChars[SearchIdx] then
            local PrevChar = TextIdx > 1 and TextChars[TextIdx - 1] or ""
            local AtBoundary = TextIdx == 1 or PrevChar:match("[%s%p_]") ~= nil

            RunLength = (LastMatchIdx == TextIdx - 1) and (RunLength + 1) or 1
            Score += 1 + (AtBoundary and 6 or 0) + math.min(RunLength - 1, 5) * 3

            LastMatchIdx = TextIdx
            SearchIdx += 1
        end
    end

    if SearchIdx <= SearchLen then
        return false, 0 --// Not every Search character was found, in order
    end

    Score -= (LastMatchIdx - SearchLen) * 0.05 --// Slightly favour tighter matches
    return true, Score
end

local function NormalizeSearch(Search: string): string
    return (Search:gsub("%s+", ""))
end

local function TryFuzzyMatch(Text: any, Search: string): (boolean, number)
    if typeof(Text) ~= "string" or Text == "" then
        return false, 0
    end

    return FuzzyScore(LowerText(Text), Search)
end

local function FuzzyMatchScore(Text: any, Search: string): number
    if typeof(Text) ~= "string" or Text == "" then
        return 0
    end

    local Normalized = NormalizeSearch(LowerText(Text))
    local Matched, Score = FuzzyScore(Normalized, Search)
    if not Matched then
        return 0
    end

    if Normalized == Search then
        Score += 1000
    end

    return Score
end

local function MatchesSearch(ElementInfo, Search: string, ForceMatch: boolean?): boolean
    if not ElementInfo then
        return false
    end
    if ForceMatch then
        return true
    end

    if TryFuzzyMatch(ElementInfo.Text, Search) then
        return true
    end
    if TryFuzzyMatch(ElementInfo.Tooltip, Search) then
        return true
    end
    if TryFuzzyMatch(ElementInfo.DisabledTooltip, Search) then
        return true
    end

    --// Optional: search inside Dropdown value lists, so e.g. searching a specific option name reveals the Dropdown that contains it \\--
    if typeof(ElementInfo.Values) == "table" then
        local Checked = 0
        for Key, Value in ElementInfo.Values do
            Checked += 1
            if Checked > 200 then
                break
            end

            if IsDropdownDivider(Value) then
                continue
            end

            if TryFuzzyMatch(Value, Search) or (typeof(Value) ~= "string" and TryFuzzyMatch(tostring(Value), Search)) then
                return true
            end
            if typeof(Key) == "string" and TryFuzzyMatch(Key, Search) then
                return true
            end
        end
    end

    return false
end

local function GetPlayers(ExcludeLocalPlayer: boolean?)
    local PlayerList = Players:GetPlayers()

    if ExcludeLocalPlayer then
        local Idx = table.find(PlayerList, LocalPlayer)
        if Idx then
            table.remove(PlayerList, Idx)
        end
    end

    table.sort(PlayerList, function(Player1, Player2)
        return Player1.Name:lower() < Player2.Name:lower()
    end)

    return PlayerList
end
local function GetTeams()
    local TeamList = Teams:GetTeams()

    table.sort(TeamList, function(Team1, Team2)
        return Team1.Name:lower() < Team2.Name:lower()
    end)

    return TeamList
end

--// Deferred Layout \\--
local QueuedResizes = {}
local ResizeFlushQueued = false
local SearchUpdateQueued = false
local DependencyUpdateQueued = false

local function IsTabShown(Tab): boolean
    if Tab.ParentTab then
        return Tab.ParentTab.ActiveSubTab == Tab and Library.ActiveTab == Tab.ParentTab
    end

    return Library.ActiveTab == Tab
end

local function FlushResizes()
    ResizeFlushQueued = false

    local Boxes = QueuedResizes
    QueuedResizes = {}

    if Library.Unloaded then
        return
    end

    for Box in Boxes do
        if not Box.Destroyed then
            Box:Resize()
        end
    end
end

local function QueueResize(Box)
    if not Box or Box.Destroyed or not Box.Resize then
        return
    end

    local Tab = Box.Tab
    if not Box.PoppedOut and typeof(Tab) == "table" and Tab.Groupboxes and not IsTabShown(Tab) then
        Tab.DirtyBoxes = Tab.DirtyBoxes or {}
        Tab.DirtyBoxes[Box] = true
        return
    end

    QueuedResizes[Box] = true
    if ResizeFlushQueued then
        return
    end

    ResizeFlushQueued = true
    task.defer(FlushResizes)
end

local function FlushTabLayout(Tab)
    if not Tab then
        return
    end

    local Boxes = Tab.DirtyBoxes
    if Boxes then
        Tab.DirtyBoxes = nil

        for Box in Boxes do
            if not Box.Destroyed then
                Box:Resize(true)
            end
        end
    end

    if Tab.ActiveSubTab then
        FlushTabLayout(Tab.ActiveSubTab)
    end
end

local function QueueSearchUpdate()
    if SearchUpdateQueued then
        return
    end

    SearchUpdateQueued = true
    task.defer(function()
        SearchUpdateQueued = false

        if Library.Searching and not Library.Unloaded then
            Library:UpdateSearch(Library.SearchText)
        end
    end)
end

function Library:UpdateDependencyBoxes(Immediate: boolean?)
    if not Immediate then
        if DependencyUpdateQueued then
            return
        end

        DependencyUpdateQueued = true
        task.defer(Library.UpdateDependencyBoxes, Library, true)
        return
    end

    DependencyUpdateQueued = false
    if Library.Unloaded then
        return
    end

    for _, Depbox in Library.DependencyBoxes do
        Depbox:Update(true)
    end

    if Library.Searching then
        Library:UpdateSearch(Library.SearchText)
    end
end

function Library:UpdateAddons(Parent)
    if not Parent or not Parent.Addons then
        return
    end

    for _, Addon in Parent.Addons do
        Addon:Update()
    end
end

local function CheckDepbox(Box, Search, ForceVisible: boolean?)
    local VisibleElements = 0
    local BestScore = 0

    for _, ElementInfo in Box.Elements do
        if ElementInfo.Type == "Divider" then
            ElementInfo.Holder.Visible = false
            continue
        elseif ElementInfo.SubButton then
            --// Check if any of the Buttons Name matches with Search
            local Visible = false

            --// Check if Search matches Element's Name and if Element is Visible
            if MatchesSearch(ElementInfo, Search, ForceVisible) and ElementInfo.Visible then
                Visible = true
                BestScore = math.max(BestScore, FuzzyMatchScore(ElementInfo.Text, Search))
            else
                ElementInfo.Base.Visible = false
            end
            if MatchesSearch(ElementInfo.SubButton, Search, ForceVisible) and ElementInfo.SubButton.Visible then
                Visible = true
                BestScore = math.max(BestScore, FuzzyMatchScore(ElementInfo.SubButton.Text, Search))
            else
                ElementInfo.SubButton.Base.Visible = false
            end
            ElementInfo.Holder.Visible = Visible
            if Visible then
                VisibleElements += 1
            end

            continue
        end

        --// Check if Search matches Element's Name and if Element is Visible
        if ElementInfo.Text and MatchesSearch(ElementInfo, Search, ForceVisible) and ElementInfo.Visible then
            ElementInfo.Holder.Visible = true
            VisibleElements += 1
            BestScore = math.max(BestScore, FuzzyMatchScore(ElementInfo.Text, Search))
        else
            ElementInfo.Holder.Visible = false
        end
    end

    for _, Depbox in Box.DependencyBoxes do
        if not Depbox.Visible then
            continue
        end

        local DepVisible, DepScore = CheckDepbox(Depbox, Search, ForceVisible)
        VisibleElements += DepVisible
        if DepScore > BestScore then
            BestScore = DepScore
        end
    end

    Box.Holder.Visible = VisibleElements > 0
    return VisibleElements, BestScore
end
local function RestoreDepbox(Box)
    for _, ElementInfo in Box.Elements do
        ElementInfo.Holder.Visible = ElementInfo.Visible ~= false

        if ElementInfo.SubButton then
            ElementInfo.Base.Visible = ElementInfo.Visible
            ElementInfo.SubButton.Base.Visible = ElementInfo.SubButton.Visible
        end
    end

    for _, Depbox in Box.DependencyBoxes do
        RestoreDepbox(Depbox)
    end

    Box.Holder.Visible = Box.Visible
    if Box.Visible then
        Box:Resize()
    end
end

--// Pop Out
function SyncPopOutVisibility(Box: any)
    if not Box.PopOutFloat then
        return
    end

    Box.PopOutFloat.Visible = Box.BoxHolder.Visible ~= false and Box.Visible ~= false
end

local function RegisterPopOutClone(Source: Instance, Clone: Instance)
    local SourceProps = Library.Registry[Source]
    if SourceProps then
        local CloneProps = {}
        for Property, Index in SourceProps do
            if Property ~= "FontFace" then
                CloneProps[Property] = Index
            end
        end
        if next(CloneProps) then
            Library.Registry[Clone] = CloneProps
        end
    end

    local SourceChildren = Source:GetChildren()
    local CloneChildren = Clone:GetChildren()
    for Index = 1, math.min(#SourceChildren, #CloneChildren) do
        RegisterPopOutClone(SourceChildren[Index], CloneChildren[Index])
    end
end

local function DimPopOutClone(Root: GuiObject)
    for _, Descendant in Root:QueryDescendants("TextLabel, TextButton, TextBox") do
        Descendant.TextTransparency = math.max(Descendant.TextTransparency, 0.45)
    end

    for _, Descendant in Root:QueryDescendants("ImageLabel, ImageButton") do
        Descendant.ImageTransparency = math.max(Descendant.ImageTransparency, 0.45)
    end

    for _, Descendant in Root:QueryDescendants("GuiButton") do
        Descendant.Active = false
        Descendant.AutoButtonColor = false
    end
end

local function IsScreenPointOutsideMain(Point: Vector2): boolean
    local MainFrame = Library.Window and Library.Window.MainFrame
    if not MainFrame or not Library.Toggled or not MainFrame.Visible then
        return true
    end

    return not Library:MouseIsOverFrame(MainFrame, Point)
end

local function GetTopFloatAt(Point: Vector2): GuiObject?
    local Best: GuiObject? = nil
    local BestOrder = -math.huge
    local Floats = Library.Floats

    for _, Surface in Library.DraggableElements do
        if not Surface or not Surface.Parent or not Surface.Visible then
            continue
        end
        if Floats and Surface.Parent ~= Floats then
            continue
        end
        if not Library:MouseIsOverFrame(Surface, Point) then
            continue
        end

        local SiblingIndex = tonumber(select(2, pcall(function() return Surface:GetSiblingIndex() end))) or 0
        local Order = Surface.ZIndex * 100000 + SiblingIndex
        if Order >= BestOrder then
            BestOrder = Order
            Best = Surface
        end
    end

    return Best
end

local function GetPopOutBodyMaxHeight(Box: any, Reserved: number): number
    local Float = Box.PopOutFloat
    local ScreenGui = Library.ScreenGui
    if not Float or not ScreenGui then
        return math.huge
    end

    local Gap = 12 * Library.DPIScale
    local MaxBottom = ScreenGui.AbsolutePosition.Y + ScreenGui.AbsoluteSize.Y - Gap
    local Available = math.min(MaxBottom - Float.AbsolutePosition.Y, ScreenGui.AbsoluteSize.Y * 0.9)
    local ScreenMax = math.max(0, Available / Library.DPIScale - Reserved)

    local CustomMax = Box.PopOutMaxHeight
    if typeof(CustomMax) == "number" then
        return math.min(ScreenMax, math.max(0, CustomMax))
    end

    return ScreenMax
end

--// Search
local function ApplySearchToTab(Tab, Search)
    if not Tab then
        return false, 0
    end

    local HasVisible = false
    local BestScore = 0

    --// If the Tab itself matches Search (by name/description), don't filter out its contents -- pull everything in the Tab along with it \\--
    local TabMatches = TryFuzzyMatch(Tab.Name, Search) or TryFuzzyMatch(Tab.Description, Search)
    BestScore = math.max(BestScore, FuzzyMatchScore(Tab.Name, Search), FuzzyMatchScore(Tab.Description, Search))

    for _, Groupbox in Tab.Groupboxes do
        if Groupbox.Visible == false then
            continue
        end

        --// Optional: matching the Groupbox's own name/description reveals every element inside it, without needing each one to match too
        local GroupboxMatches = TabMatches or (TryFuzzyMatch(Groupbox.Name, Search) or TryFuzzyMatch(Groupbox.Description, Search))
        BestScore = math.max(BestScore, FuzzyMatchScore(Groupbox.Name, Search), FuzzyMatchScore(Groupbox.Description, Search))

        local VisibleElements = 0
        for _, ElementInfo in Groupbox.Elements do
            if ElementInfo.Type == "Divider" then
                ElementInfo.Holder.Visible = false
                continue
            elseif ElementInfo.SubButton then
                --// Check if any of the Buttons Name matches with Search
                local Visible = false
                if MatchesSearch(ElementInfo, Search, GroupboxMatches) and ElementInfo.Visible then
                    Visible = true
                    BestScore = math.max(BestScore, FuzzyMatchScore(ElementInfo.Text, Search))
                else
                    ElementInfo.Base.Visible = false
                end

                if MatchesSearch(ElementInfo.SubButton, Search, GroupboxMatches) and ElementInfo.SubButton.Visible then
                    Visible = true
                    BestScore = math.max(BestScore, FuzzyMatchScore(ElementInfo.SubButton.Text, Search))
                else
                    ElementInfo.SubButton.Base.Visible = false
                end

                ElementInfo.Holder.Visible = Visible
                if Visible then
                    VisibleElements += 1
                end

                continue
            end

            --// Check if Search matches Element's Name and if Element is Visible
            if ElementInfo.Text and MatchesSearch(ElementInfo, Search, GroupboxMatches) and ElementInfo.Visible then
                ElementInfo.Holder.Visible = true
                VisibleElements += 1
                BestScore = math.max(BestScore, FuzzyMatchScore(ElementInfo.Text, Search))
            else
                ElementInfo.Holder.Visible = false
            end
        end

        for _, Depbox in Groupbox.DependencyBoxes do
            if not Depbox.Visible then
                continue
            end

            local DepVisible, DepScore = CheckDepbox(Depbox, Search, GroupboxMatches)
            VisibleElements += DepVisible
            if DepScore > BestScore then
                BestScore = DepScore
            end
        end

        --// Update Groupbox Size and Visibility if found any element
        if VisibleElements > 0 then
            QueueResize(Groupbox)
            HasVisible = true
        end
        Groupbox.BoxHolder.Visible = VisibleElements > 0
        SyncPopOutVisibility(Groupbox)
    end

    for _, Tabbox in Tab.Tabboxes do
        local VisibleTabs = 0
        local VisibleElements = {}
        local SubTabScores = {}

        for _, SubTab in Tabbox.Tabs do
            VisibleElements[SubTab] = 0

            --// Optional: matching a Tabbox sub-tab's own name reveals every element inside it, without needing each one to match too
            local SubTabMatches = TabMatches or TryFuzzyMatch(SubTab.Name, Search)
            local SubScore = FuzzyMatchScore(SubTab.Name, Search)
            BestScore = math.max(BestScore, SubScore)

            for _, ElementInfo in SubTab.Elements do
                if ElementInfo.Type == "Divider" then
                    ElementInfo.Holder.Visible = false
                    continue
                elseif ElementInfo.SubButton then
                    --// Check if any of the Buttons Name matches with Search
                    local Visible = false
                    if MatchesSearch(ElementInfo, Search, SubTabMatches) and ElementInfo.Visible then
                        Visible = true
                        local ElementScore = FuzzyMatchScore(ElementInfo.Text, Search)
                        SubScore = math.max(SubScore, ElementScore)
                        BestScore = math.max(BestScore, ElementScore)
                    else
                        ElementInfo.Base.Visible = false
                    end

                    if MatchesSearch(ElementInfo.SubButton, Search, SubTabMatches) and ElementInfo.SubButton.Visible then
                        Visible = true
                        local ElementScore = FuzzyMatchScore(ElementInfo.SubButton.Text, Search)
                        SubScore = math.max(SubScore, ElementScore)
                        BestScore = math.max(BestScore, ElementScore)
                    else
                        ElementInfo.SubButton.Base.Visible = false
                    end

                    ElementInfo.Holder.Visible = Visible
                    if Visible then
                        VisibleElements[SubTab] += 1
                    end

                    continue
                end

                --// Check if Search matches Element's Name and if Element is Visible
                if ElementInfo.Text and MatchesSearch(ElementInfo, Search, SubTabMatches) and ElementInfo.Visible then
                    ElementInfo.Holder.Visible = true
                    VisibleElements[SubTab] += 1
                    local ElementScore = FuzzyMatchScore(ElementInfo.Text, Search)
                    SubScore = math.max(SubScore, ElementScore)
                    BestScore = math.max(BestScore, ElementScore)
                else
                    ElementInfo.Holder.Visible = false
                end
            end

            for _, Depbox in SubTab.DependencyBoxes do
                if not Depbox.Visible then
                    continue
                end

                local DepVisible, DepScore = CheckDepbox(Depbox, Search, SubTabMatches)
                VisibleElements[SubTab] += DepVisible
                SubScore = math.max(SubScore, DepScore)
                BestScore = math.max(BestScore, DepScore)
            end

            SubTabScores[SubTab] = SubScore
        end

        local BestSubTab = nil
        local BestSubScore = -1

        for SubTab, Visible in VisibleElements do
            SubTab.ButtonHolder.Visible = Visible > 0
            if Visible > 0 then
                VisibleTabs += 1
                HasVisible = true

                local SubScore = SubTabScores[SubTab] or 0
                if SubScore > BestSubScore then
                    BestSubScore = SubScore
                    BestSubTab = SubTab
                end
            end
        end

        local ActiveSubTab = Tabbox.ActiveTab
        local ActiveSubVisible = ActiveSubTab and (VisibleElements[ActiveSubTab] or 0) > 0
        local ActiveSubScore = ActiveSubTab and (SubTabScores[ActiveSubTab] or -1) or -1

        if ActiveSubVisible and ActiveSubScore >= BestSubScore then
            ActiveSubTab:Resize()
        elseif BestSubTab then
            BestSubTab:Show()
        end

        --// Update Tabbox Visibility if any visible
        Tabbox.BoxHolder.Visible = VisibleTabs > 0
        SyncPopOutVisibility(Tabbox)
    end

    return HasVisible, BestScore
end

local function ResetTab(Tab)
    if not Tab then
        return
    end

    for _, Groupbox in Tab.Groupboxes do
        for _, ElementInfo in Groupbox.Elements do
            ElementInfo.Holder.Visible = ElementInfo.Visible ~= false

            if ElementInfo.SubButton then
                ElementInfo.Base.Visible = ElementInfo.Visible
                ElementInfo.SubButton.Base.Visible = ElementInfo.SubButton.Visible
            end
        end

        for _, Depbox in Groupbox.DependencyBoxes do
            RestoreDepbox(Depbox)
        end

        QueueResize(Groupbox)
        Groupbox.BoxHolder.Visible = Groupbox.Visible ~= false
        SyncPopOutVisibility(Groupbox)
    end

    for _, Tabbox in Tab.Tabboxes do
        for _, SubTab in Tabbox.Tabs do
            for _, ElementInfo in SubTab.Elements do
                ElementInfo.Holder.Visible = ElementInfo.Visible ~= false

                if ElementInfo.SubButton then
                    ElementInfo.Base.Visible = ElementInfo.Visible
                    ElementInfo.SubButton.Base.Visible = ElementInfo.SubButton.Visible
                end
            end

            for _, Depbox in SubTab.DependencyBoxes do
                RestoreDepbox(Depbox)
            end

            SubTab.ButtonHolder.Visible = true
        end

        if Tabbox.ActiveTab then
            Tabbox.ActiveTab:Resize()
        end
        Tabbox.BoxHolder.Visible = true
        SyncPopOutVisibility(Tabbox)
    end
end

function Library:UpdateSearch(SearchText)
    Library.SearchText = SearchText

    local TabsToSearch = {}
    for _, Tab in Library.Tabs do
        if typeof(Tab) == "table" and not Tab.IsKeyTab and not Tab.IsCustomTab and not Tab.HasSubTabs then
            table.insert(TabsToSearch, Tab)
        end
    end

    for _, Tab in TabsToSearch do
        ResetTab(Tab)
    end

    local Search = NormalizeSearch(LowerText(SearchText))
    if Trim(Search) == "" then
        Library.Searching = false
        Library.LastSearchTab = nil
        return
    end
    if not Library.GlobalSearch and Library.ActiveTab and Library.ActiveTab.IsKeyTab then
        Library.Searching = false
        Library.LastSearchTab = nil
        return
    end

    Library.Searching = true

    local BestTab = nil
    local BestScore = -1
    local ActiveScore = -1
    local ActiveHasVisible = false
    local CurrentTab = Library.ActiveTab and (Library.ActiveTab.ActiveSubTab or Library.ActiveTab)

    for _, Tab in TabsToSearch do
        local HasVisible, Score = ApplySearchToTab(Tab, Search)
        if not HasVisible then
            continue
        end

        if Tab == CurrentTab then
            ActiveHasVisible = true
            ActiveScore = Score
        end
        if Score > BestScore then
            BestScore = Score
            BestTab = Tab
        end
    end

    if not Library.GlobalSearch then
        for _, Tab in TabsToSearch do
            if Tab ~= BestTab then
                ResetTab(Tab)
            end
        end
    end

    local StayOnActive = ActiveHasVisible and ActiveScore >= BestScore
    if StayOnActive and Library.ActiveTab then
        Library.ActiveTab:RefreshSides()
    elseif BestTab then
        local SearchMarker = SearchText
        task.defer(function()
            if Library.SearchText ~= SearchMarker then
                return
            end

            local Current = Library.ActiveTab and (Library.ActiveTab.ActiveSubTab or Library.ActiveTab)
            if Current ~= BestTab then
                BestTab:Show()
            elseif Library.ActiveTab then
                Library.ActiveTab:RefreshSides()
            end
        end)
    end

    Library.LastSearchTab = nil
end

function Library:AddToRegistry(Instance, Properties)
    Library.Registry[Instance] = Properties
end

function Library:RemoveFromRegistry(Instance)
    Library.Registry[Instance] = nil
end

function Library:UpdateColorsUsingRegistry()
    for Instance, Properties in Library.Registry do
        for Property, Index in Properties do
            local SchemeValue = GetSchemeValue(Index)

            if SchemeValue or typeof(Index) == "function" then
                Instance[Property] = SchemeValue or Index()
            end
        end
    end
end

function Library:SetDPIScale(DPIScale: number)
    Library.DPIScale = DPIScale / 100
    Library.MinSize = Library.OriginalMinSize * Library.DPIScale

    for _, UIScale in Library.Scales do
        UIScale.Scale = Library.DPIScale - (tonumber(Library.ScalesOffset[UIScale]) or 0)
    end

    for _, Option in Options do
        if Option.Type == "Dropdown" then
            Option:RecalculateListSize()
            Option:RefreshPool()
        end
    end

    for _, Notification in Library.Notifications do
        Notification:Resize()
    end
end

function Library:GiveSignal(Connection: RBXScriptConnection | RBXScriptSignal)
    local ConnectionType = typeof(Connection)
    if Connection and (ConnectionType == "RBXScriptConnection" or ConnectionType == "RBXScriptSignal") then
        table.insert(Library.Signals, Connection)
    end

    return Connection
end

function IsValidCustomIcon(Icon: string)
    return typeof(Icon) == "string" and (Icon:match("^rbxasset://textures/") or Icon:match("roblox%.com/asset/%?id=") or Icon:match("rbxthumb://type="))
end

local function IsCustomAssetIcon(Icon: string, IncludeAssetId: boolean)
    return typeof(Icon) == "string" and (Icon:match("^content://") or (Icon:match("^rbxasset://%x+/") or Icon:match("^rbxasset://[^/]+/")) or (IncludeAssetId == true and Icon:match("^rbxassetid://")))
end

type Icon = {
    Url: string,
    Id: number,
    IconName: string,
    ImageRectOffset: Vector2,
    ImageRectSize: Vector2,
    FontFace: Font?,
    Text: string?,
    Custom: boolean?,
}

type IconModule = {
    Icons: { string },
    GetAsset: (Name: string) -> Icon?,
}

local FetchIcons = false
local Icons: IconModule | nil = nil

function Library:GetIcon(IconName: string): Icon?
    if not FetchIcons or not Icons then
        return nil
    end

    local Success, Icon = pcall(Icons.GetAsset, IconName)
    return if Success then Icon else nil
end

function Library:GetCustomIcon(IconName: string): any
    if not IconName then
        return nil
    end

    if tonumber(IconName) then
        IconName = string.format("rbxassetid://%s", tostring(IconName))
    end

    if IsCustomAssetIcon(IconName, true) then
        return {
            Url = IconName,
            ImageRectOffset = Vector2.zero,
            ImageRectSize = Vector2.zero,
        }
    elseif IsValidCustomIcon(IconName) then
        return {
            Url = IconName,
            ImageRectOffset = Vector2.zero,
            ImageRectSize = Vector2.zero,
            Custom = true,
        }
    end

    local LucideIcon = Library:GetIcon(IconName)
    if LucideIcon then
        return LucideIcon
    end

    return nil
end

function Library:Validate(Table: { [string]: any }, Template: { [string]: any }): { [string]: any }
    if typeof(Table) ~= "table" then
        return Template
    end

    for k, v in Template do
        if typeof(k) == "number" then
            continue
        end

        if typeof(v) == "table" then
            Table[k] = Library:Validate(Table[k], v)
        elseif Table[k] == nil then
            Table[k] = v
        end
    end

    return Table
end

--// Creator Functions \\--
local function FillInstance(Table: { [string]: any }, Instance: GuiObject)
    local ThemeProperties = Library.Registry[Instance] or {}

    for key, value in Table do
        if key == "Parent" then
            continue
        end

        if key ~= "Text" then
            local SchemeValue = GetSchemeValue(value)

            if SchemeValue or typeof(value) == "function" then
                ThemeProperties[key] = value
                value = SchemeValue or value()
            else
                ThemeProperties[key] = nil
            end
        end

        Instance[key] = value
    end

    if next(ThemeProperties) ~= nil then
        Library.Registry[Instance] = ThemeProperties
    end

    if Table.Parent ~= nil then
        Instance.Parent = Table.Parent
    end
end

local function New(ClassName: string, Properties: { [string]: any }): any
    local Instance = Instance.new(ClassName)

    if Templates[ClassName] then
        FillInstance(Templates[ClassName], Instance)
    end

    if Properties["Parent"] and not Properties["ZIndex"] then
        pcall(function()
            Instance.ZIndex = Properties.Parent.ZIndex
        end)
    end

    FillInstance(Properties, Instance)
    return Instance
end

--// Icon Instances \\--
local IconTextProperties = { ImageColor3 = "TextColor3", ImageTransparency = "TextTransparency" }
local IconSharedProperties = { "Name", "AnchorPoint", "Position", "Size", "SizeConstraint", "LayoutOrder", "ZIndex", "Visible", "Rotation", "ImageColor3", "ImageTransparency" }

local function IconProperties(ClassName: string, Properties: { [string]: any }): { [string]: any }
    if ClassName ~= "TextLabel" and ClassName ~= "TextButton" then
        return Properties
    end

    local Mapped: { [string]: any } = {}
    for Property, Value in Properties do
        Mapped[IconTextProperties[Property] or Property] = Value
    end

    return Mapped
end

local function IsFontIcon(Icon: Icon?): boolean
    return Icon ~= nil and Icon.FontFace ~= nil
end

local function ImageContent(Icon: Icon?): { [string]: any }
    return {
        Image = Icon and Icon.Url or "",
        ImageRectOffset = Icon and Icon.ImageRectOffset or Vector2.zero,
        ImageRectSize = Icon and Icon.ImageRectSize or Vector2.zero,
    }
end

local function SetIconProperties(Target: GuiObject, Properties: { [string]: any })
    FillInstance(IconProperties(Target.ClassName, Properties), Target)
end

local function TweenIcon(Target: GuiObject, Properties: { [string]: any }): Tween
    local Tween = TweenService:Create(Target, Library.TweenInfo, IconProperties(Target.ClassName, Properties))
    Tween:Play()

    return Tween
end

function Library:CreateIcon(Icon: Icon?, Properties: { [string]: any }?, IsButton: boolean?): GuiObject
    local IsFont = IsFontIcon(Icon)
    local ClassName = (if IsFont then "Text" else "Image") .. (if IsButton then "Button" else "Label")

    local Merged: { [string]: any } = {
        BackgroundTransparency = 1,
        ImageColor3 = Color3.new(1, 1, 1),
    }

    if not IsFont then
        Merged.ScaleType = Enum.ScaleType.Fit
    end

    if Properties then
        for Property, Value in Properties do
            Merged[Property] = Value
        end
    end

    return Library:ApplyIcon(New(ClassName, IconProperties(ClassName, Merged)), Icon)
end

function Library:ApplyIcon(Target: GuiObject, Icon: Icon?): GuiObject
    local IsFont = IsFontIcon(Icon)
    local IsText = Target:IsA("TextLabel") or Target:IsA("TextButton")

    if IsFont ~= IsText then
        local Theme = Library.Registry[Target] or {}
        local Properties: { [string]: any } = { Parent = Target.Parent }

        for _, Property in IconSharedProperties do
            local Source = if IsText then IconTextProperties[Property] or Property else Property
            Properties[Property] = if Theme[Source] ~= nil then Theme[Source] else (Target :: any)[Source]
        end

        local Replacement = Library:CreateIcon(Icon, Properties, Target:IsA("GuiButton"))
        Library:RemoveFromRegistry(Target)
        Target:Destroy()

        return Replacement
    end

    if IsFont and Icon then
        FillInstance({
            FontFace = Icon.FontFace,
            RichText = false,
            Text = Icon.Text,
            TextScaled = true,
        }, Target)

        if not Target:FindFirstChild("IconPadding") then
            New("UIPadding", {
                Name = "IconPadding",
                PaddingLeft = UDim.new(-0.5, -0.5),
                PaddingRight = UDim.new(-0.5, 0),
                Parent = Target,
            })
        end
    else
        FillInstance(ImageContent(Icon), Target)
    end

    return Target
end

--// DEPRECATED
function Library:ApplyLucideIcon(ImageGui: ImageLabel | ImageButton, Icon: Icon, Rotation: number?)

    ImageGui.Rotation = Rotation or ImageGui.Rotation
    FillInstance(ImageContent(Icon), ImageGui)
end

--// Main Instances \\-
local function ParentUI(UI: Instance, SkipHiddenUI: boolean?)
    if not SkipHiddenUI then pcall(protectgui, UI) end
    local function tryParent(parent)
        if typeof(parent) ~= "Instance" then return false end
        local ok, assigned = pcall(function()
            UI.Parent = parent
            return UI.Parent == parent
        end)
        return ok and assigned
    end
    if not SkipHiddenUI and type(gethui) == "function" then
        local ok, hidden = pcall(gethui)
        if ok and tryParent(hidden) then return end
    end
    if tryParent(CoreGui) then return end
    local ok, playerGui = pcall(function()
        return Library.LocalPlayer:FindFirstChildOfClass("PlayerGui")
            or Library.LocalPlayer:WaitForChild("PlayerGui", 5)
    end)
    if ok and tryParent(playerGui) then return end
    pcall(function() UI:Destroy() end)
    error("Obsidian: no usable GUI parent (gethui, CoreGui, PlayerGui)")
end

local function SetAlwaysOnTop(Gui: ScreenGui, Enabled: boolean)
    if not Gui then
        return
    end

    pcall(function()
        if sethiddenproperty then
            sethiddenproperty(Gui, "OnTopOfCoreBlur", Enabled)
        elseif setscriptable then
            setscriptable(Gui, "OnTopOfCoreBlur", true)
            Gui.OnTopOfCoreBlur = Enabled
            setscriptable(Gui, "OnTopOfCoreBlur", false)
        end
    end)
end

local ScreenGui = New("ScreenGui", {
    Name = "Obsidian",
    DisplayOrder = 998,
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
ParentUI(ScreenGui)
Library.ScreenGui = ScreenGui

ScreenGui.DescendantRemoving:Connect(function(Instance)
    task.defer(function()
        if Instance.Parent and Instance:IsDescendantOf(ScreenGui) then
            return
        end

        Library:RemoveFromRegistry(Instance)
    end)
end)

local ModalElement = New("TextButton", {
    BackgroundTransparency = 1,
    Modal = false,
    Size = UDim2.fromScale(0, 0),
    AnchorPoint = Vector2.zero,
    Text = "",
    ZIndex = -999,
    Parent = ScreenGui,
})

--// Floats and Overlays
local Floats = New("Frame", {
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1),
    ZIndex = 10,
    Active = false,
    Parent = ScreenGui,
})

local Overlay = New("Frame", {
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1),
    ZIndex = 20,
    Active = false,
    Parent = ScreenGui,
})

Library.Floats = Floats
Library.Overlay = Overlay

--// Cursor
local Cursor
local CursorCross
local InnerCross = {}
local CursorCustomImage
do
    Cursor = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(1, 1),
        Visible = false,
        ZIndex = 11000,
        Parent = ScreenGui,
    })

    CursorCross = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(11, 11),
        Parent = Cursor,
    })

    New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = "DarkColor",
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, 0, 0, 3),
        ZIndex = 1,
        Parent = CursorCross,
    })
    table.insert(InnerCross, New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = "WhiteColor",
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, -2, 0, 1),
        ZIndex = 2,
        Parent = CursorCross,
    }))

    New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = "DarkColor",
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0, 3, 1, 0),
        ZIndex = 1,
        Parent = CursorCross,
    })
    table.insert(InnerCross, New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = "WhiteColor",
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0, 1, 1, -2),
        ZIndex = 2,
        Parent = CursorCross,
    }))

    CursorCustomImage = Library:CreateIcon(nil, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(20, 20),
        ZIndex = 3,
        Visible = false,
        Parent = Cursor,
    })
end

local function RestoreMouseIcon()
    pcall(function() 
        RunService:UnbindFromRenderStep(Library.ShowCursorBinding)
        RunService.RenderStepped:Wait()
    end)

    UserInputService.MouseIconEnabled = Library.OriginalMouseIconEnabled
    if Cursor then Cursor.Visible = false end
end

--// Notification \\--
local NotificationArea
local NotifyOrder = {}
do
    NotificationArea = New("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -6, 0, 6),
        Size = UDim2.new(0, 300, 1, -6),
        ZIndex = 200,
        Parent = ScreenGui,
    })
    table.insert(
        Library.Scales,
        New("UIScale", {
            Parent = NotificationArea,
        })
    )
end

--// Icons \\--
local CheckIcon, ArrowIcon, ResizeIcon, KeyIcon, MoveIcon, PopOutIcon, CloseIcon, SettingsIcon
function Library:SetIconModule(module: IconModule)
    FetchIcons = true
    Icons = module

    CheckIcon = Library:GetIcon("check")
    ArrowIcon = Library:GetIcon("chevron-up")
    ResizeIcon = Library:GetIcon("move-diagonal-2")
    KeyIcon = Library:GetIcon("key")
    MoveIcon = Library:GetIcon("move")
    PopOutIcon = Library:GetIcon("square-arrow-down-left")
    CloseIcon = Library:GetIcon("x")
    SettingsIcon = Library:GetIcon("settings")
end

-- Pinned local offline sprite provider; no remote executable code.
local offlineIcons = (function()
-- Offline sprite lookup derived from notpoiu/lucide-roblox-direct
-- 04f2bbae632268b1c165b4e477340b1566606958; MIT, see LICENSE.
-- File/network/cache/font code intentionally excluded.
local icons = {{"align-vertical-distribute-center","chevron-down","list-restart","table-cells-split","gavel","dna-off","refresh-ccw-dot","venus","bean","circle-question-mark","folder-code","bolt","heater","feather","align-horizontal-distribute-center","grip-vertical","pill-bottle","person-standing","badge-swiss-franc","between-horizontal-end","file-braces-corner","rotate-cw","house-plus","bus-front","shield-ellipsis","between-vertical-end","globe-lock","tags","concierge-bell","bookmark-minus","plant-pot","file-down","picture-in-picture","messages-square","scissors","file-check-corner","phone-call","anchor","hand-helping","text-wrap","birdhouse","wifi-off","cloud-alert","message-square","cloud-download","folder-plus","cctv-off","notebook-dot","mirror-round","user-round","pointer","between-horizontal-start","chevrons-up-down","brush","message-circle-more","parentheses","book-up-2","flame","chevrons-up","square-dashed","square-mouse-pointer","superscript","signal","wifi-cog","hexagon","navigation-2-off","eye-off","arrows-up-from-line","file-code-corner","square-centerline-dashed-horizontal","panels-right-bottom","scaling","hash","arrow-left-from-line","ship","ticket-percent","calendar-clock","x","non-binary","voicemail","presentation","tree-palm","badge","captions-off","align-vertical-justify-center","download","mouse-right","text-align-justify-start","lens-convex","shrimp-off","focus","diamond-percent","arrow-big-up","volume-x","mouse-pointer-click","face-slightly-smiling-plus","hard-drive","grid-2x2-x","package-minus","cloud","pipette","corner-left-down","badge-cent","cloud-lightning","user-round-pen","arrow-left-to-line","book-open-text","monitor-cloud","parking-meter","cat","heart-handshake","dam","trees","ham","circle-pause","chess-king","bean-off","clef-alto","separator-horizontal","ambulance","globe-code","citrus","phone-missed","calendar-off","chart-column","battery-medium","square-minus","star-check","decimals-arrow-left","folder-output","menu","bangladeshi-taka","image-down","terminal","building-complex-plus","circle-dot-dashed","medal","cake-slice","git-graph","armchair","tickets","qr-code","copy","goal","book-bookmark","trending-down","creative-commons","layers-arrow-down","ev-charger","user-star","road","nfc","align-center-horizontal","text-align-justify-end","car","notebook-tabs","ear","videotape","sun-moon","chart-scatter","podium","toolbox","calendar","calendar-cog","gallery-horizontal","clipboard-x","list-sort-ascending","book-open","circle-pile","rectangle-ellipsis","badge-plus","badge-info","file-headphone","bow-arrow","clipboard-pen-line","user-round-key","folder-search","utensils-crossed","arrow-up","arrow-up-from-dot","align-vertical-justify-start","layers-minus","pause","shrub","flag","biceps-flexed","align-horizontal-distribute-end","donut","calendar-plus-2","move-vertical","file-pen-line","badge-russian-ruble","radius","pilcrow","corner-left-up","georgian-lari","cable","book-user","square-arrow-down","circle-plus","view","cctv","circle-arrow-left","square-off","octagon-alert","panel-bottom-dashed","book-a","align-end-vertical","thumbs-up","globe","rabbit","layers-plus","door-stairwell","banknote-arrow-down","message-square-off","dice-4","message-circle-x","folder-x","message-circle-warning","map","move","zoom-out","zoom-in","arrow-up-left","award","zodiac-virgo","layout-panel-top","file-check","list-music","arrow-down-wide-narrow","unfold-horizontal","lens-concave","zodiac-pisces","stone","motorbike","music-4","wind-arrow-up","shield-x","file-volume","disc-3","file-signal","columns-4","archive-x","zodiac-libra","square-dashed-kanban","mouse-pointer-2","clock-arrow-up","clock-fading","pencil-sparkles","zodiac-leo","vegan","star-plus","zodiac-gemini","clef-bass","message-circle-plus","popsicle","credit-card-plus","square-chevron-left","fast-forward","user-pen","chess-knight","wifi-pen","files","send-to-back","alarm-clock","zodiac-aries","zodiac-aquarius","receipt","wifi","shopping-basket","send","x-line-top","solar-panel","shelving-unit","worm","workflow","wine-off","germ-off","brush-cleaning","skip-back","wine","book-audio","wind-arrow-down","file-scan","cupcake","midi-port","message-square-dashed","tic-tac-toe","euro","chevrons-left","wifi-sync","umbrella","skip-forward","clipboard-copy","map-pin-off","arrow-up-from-line","circle-chevron-up","magnet","wifi-high","circle-small","align-vertical-space-between","lamp-desk","circle-arrow-up","zap","beaker","sun-dim","whistle","wheat-off","paintbrush","wheat","broccoli","weight-tilde","weight","chevron-up","send-horizontal","flask-conical-off","pen-tool","database-check","webcam-off","form","pencil-ruler","dna","arrow-big-down-dash","chart-area","bug-off","webcam","waypoints","card-sim","waves-vertical","waves-ladder","map-pin-search","waves-horizontal","eye-dashed","save","ellipse","spell-check","waves-arrow-down","watch","popcorn","blocks","washing-machine","layer-arrow-up","microchip","heart","badge-minus","cloud-sun","circle","shield-alert","wand-sparkles","utensils","map-minus","wallpaper","wallet-minimal","separator-vertical","wallet-cards","wallet","scan-square","ampersands","vote","user-search","volume-off","fence","rows-3","square-user-round","volume-1","volume","sunrise","strikethrough","calendar-days","folder-bookmark","volleyball","banknote-arrow-up","layout-arrow-right","clock-arrow-right","dollar-sign","message-square-quote","virus","tag","video","list-minus","cloud-hail","package-plus","eye-closed","app-window-mac","vibrate","ellipsis","copy-check","venus-and-mars","satellite","bookmark-plus","pentagon","folder-key","coffee","circle-power","logs","hourglass","tickets-plane","folder-git","vector-polygon","bomb","layers-2","battery-full","vault","line-dot-bottom-vertical","chart-gantt","folder-tree","command","badge-dollar-sign","align-start-vertical","briefcase-conveyor-belt","message-circle-question-mark","badge-x","bluetooth-off","van","square-square","cannabis","equal-approximately-not","book","grip-horizontal","circle-minus","audio-waveform","moon-star","arrow-down-narrow-wide","maximize-2","database-backup","wand","receipt-turkish-lira","users-round","calendar-minus-2","copy-minus","users","folder-input","book-image","user-x","mouse-left","tag-plus","shirt","percent","server-off","move-up","user-round-x","user-round-search","plug-2","crosshair","chess-rook","brackets","calendar-heart","list-ordered","image-plus","star-x","mic-off","user-round-group","arrow-big-left","square-split-horizontal","user-round-cog","user-round-check","clover","sun-snow","sofa","user-round-arrow-left","computer","funnel-x","user-minus","clock-2","calendar-fold","fish-off","baby","database-x","fold-vertical","user-lock","hop","face-angry","user-key","cigarette","calendar-chevrons-right","user-group","user-cog","diamond-plus","server-cog","file-chart-column","triangle-dashed","git-pull-request-closed","badge-check","user","usb-c-port","layers-arrow-up","plug-zap","heading-4","chess-queen","graduation-cap","grid-3x2","zodiac-sagittarius","square-dashed-x-corner","square-dashed-bottom-code","clock-7","ethernet-port","scan-text","upload","shower-head","equal-not","unplug","move-down","clock-arrow-down","ticket-slash","ruler","locate","unlink","circle-user-round","university","ungroup","list-filter","map-pin-check","egg-off","unfold-vertical","cog","dog","ice-cream-bowl","swords","spotlight","panel-right-dashed","undo-2","paper-bag","truck-electric","undo","check-line","underline","bubbles","bot","chart-bar-increasing","umbrella-off","playing-card","air-vent","type-outline","dot","flask-round","mouth","armenian-dram","clipboard-paste","chevron-last","book-heart","paperclip","circle-parking","globe-check","cloud-check","panel-left","circle-chevron-right","case-lower","fan","squares-unite","arrow-down-up","git-fork","forward","brain-circuit","between-vertical-start","database","panel-right","fingerprint-pattern","turntable","turkish-lira","log-out","git-branch-plus","clipboard-minus","file-text","tube-lotion","truck","trophy","table-rows-split","milk-off","tv-minimal","cloud-upload","banknote","triangles-centerline-dashed-horizontal","message-circle-dashed-check","drumstick","folder-closed","calendar-search","triangle-alert","line-dot-top-vertical","bell-ring","circle-chevron-left","triangle","arrow-down","arrow-up-down","folder-dot","tree-deciduous","trending-up","whole-word","monitor","disc-2","trending-up-down","square-asterisk","user-shield","transgender","tv-minimal-play","circle-stop","align-vertical-space-around","chess-bishop","train-front-tunnel","train-front","arrow-big-down","circle-parking-off","calendar-x-2","user-plus","move-diagonal-2","bandage","gallery-horizontal-end","panel-top-dashed","traffic-cone","tractor","tram-front","tower-control","plug","touchpad-off","audio-lines","touchpad","torus","tornado","toothbrush-sparkles","rocket","toothbrush","ear-off","tool-case","save-check","toilet","squares-exclude","printer","megaphone-off","toggle-left","arrow-big-right","section","file-clock","timer-reset","toy-brick","square-chevron-down","dice-1","drill","app-window","robot-vacuum","hand-metal","timer","spell-check-2","timeline","ticket-x","list-plus","sport-shoe","rotate-ccw-key","ticket-minus","chart-pie","replace","message-circle-off","copy-slash","wind","move-down-left","layout-panel-left","thermometer-sun","circle-percent","thermometer-snowflake","circle-arrow-out-down-right","square-x","italic","chart-column-increasing","thermometer","step-forward","theater","a-arrow-down","broom-sparkles","sticker","lock-keyhole-open","text-quote","newspaper","text-cursor-input","text-cursor","heart-pulse","import","badge-turkish-lira","square-terminal","file-music","text-align-justify-center","beef","faucet","file-user","text-align-justify","square-radical","text-align-end","image-upscale","book-type","text-align-center","signpost-big","test-tubes","cloudy","test-tube-diagonal","rugby-ball","brick-wall-fire","navigation-off","arrow-left","car-taxi-front","square-scissors","mouth-off","chevrons-right-left","tent","telescope","house-wifi","tangent","saudi-riyal","leaf","square-dimensions","face-slightly-smiling","align-end-horizontal","layer-arrow-down","equal","megaphone","calendar-x","tally-3","table-of-contents","egg","tally-1","rotate-cw-clock","ship-cargo","circle-pound-sterling","video-off","japanese-yen","tablets","tablet-smartphone","refresh-cw-off","library","file-terminal","circle-chevron-down","accessibility","table-properties","square-library","amphora","hourglass-cog","tally-2","table-columns-split","table-cells-merge","building-complex","table-2","sheet","circle-check-big","table","syringe","map-pinned","corner-down-left","circuit-board","power-off","switch-camera","swiss-franc","shield-lock","folder-open-dot","book-dashed","sunset","sun-medium","bluetooth","tree-pine","receipt-indian-rupee","rotate-ccw-clock","mic-audio-lines","subscript","stretch-vertical","stretch-horizontal","can-soda","flask-conical","hotel","funnel","square-star","folder-sync","monitor-pc","zodiac-ophiuchus","headset","sticky-note-x","arrow-up-narrow-wide","fishing-hook","chart-no-axes-column-increasing","equal-approximately","gap-horizontal","frame","calendar-arrow-down","clock-12","star-minus","sticky-note-check","sticky-note","images","lollipop","book-text","stethoscope","lamp-floor","file-plus-corner","image","step-back","badge-euro","bike","angle","star-off","refrigerator","star","stamp","squirrel","file-video-camera","option","banknote-check","scroll-text","server-plus","squircle","search-alert","repeat","toggle-right","square-user","ferris-wheel","camera-off","square-text","case-sensitive","square-stack","square-split-vertical","soap-dispenser-droplet","group","square-slash","battery","rewind","tent-tree","square-round-corner","rectangle-horizontal","iv-bag","square-plus","square-play","bitcoin","square-pilcrow","battery-plus","database-search","square-pi","file-diff","square-percent","message-square-lock","square-pause","spline-pointer","ligature","axis-3d","square-parking","piano","binoculars","square-m","square-kanban","square-function","rose","land-plot","mail-minus","square-equal","square-dot","square-divide","nut-off","clipboard-pen","bottle-wine","alarm-clock-off","shield-question-mark","list","monitor-pause","square-arrow-right","dome","badge-pound-sterling","bookmark-check","sliders-horizontal","wrench-off","square-dashed-bottom","a-arrow-up","clock-check","square-code","square-chevron-up","vibrate-off","face-grinning","zodiac-cancer","ratio","file-code","sliders-vertical","carton-off","credit-card-reader","square-chart-gantt","cassette-tape","battery-low","square-centerline-dashed-vertical","square-bottom-dashed-scissors","signpost","square-bookmark","calendar-arrow-up","landmark","fish-symbol","trash-off","loader","bold","dice-2","file-type","clipboard-clock","beer","lectern","square-arrow-up-right","router","phone-incoming","binary","move-diagonal","square-arrow-right-exit","door-closed","square-arrow-right-enter","layout-template","square-arrow-out-up-right","square-arrow-out-up-left","monitor-off","bookmark-off","hand-heart","square-arrow-out-down-left","scan-qr-code","message-square-check","search-x","square-arrow-down-right","gamepad-directional","brain","monitor-up","square","sprout","key","clock-11","spray-can","ticket-plus","arrow-up-0-1","bell-electric","shield-keyhole","heading","book-open-check","panel-top-close","lasso-select","screen-share-off","caravan","speech","speaker","bus","sparkles","audio-lines-x","chart-no-axes-gantt","file-spreadsheet","sparkle","clipboard-list","spade","contact-round","file-play","keyboard-off","soup","file-badge","battery-warning","mail-question-mark","arrow-down-from-line","briefcase","biohazard","rectangle-circle","braces","scale-3d","panel-top-bottom-dashed","mail-x","square-dashed-mouse-pointer","square-sparkles","lock-open","snowflake","pizza","list-indent-decrease","arrow-up-wide-narrow","snail","clock-5","smartphone-nfc","rotate-ccw","align-horizontal-justify-center","chevrons-down","antenna","memory-stick","scan-eye","smartphone","square-check","heart-plus","door-closed-cog","map-pin-minus-inside","git-merge","gallery-vertical-end","square-dashed-plus","hand-coins","zodiac-capricorn","wifi-low","skull","clock","file-pen","git-compare-arrows","cloud-sun-rain","align-horizontal-justify-start","siren","signature","signal-zero","calendar-plus","signal-medium","arrow-down-z-a","bath","signal-low","unlink-2","sigma","shopping-cart-minus","folder-check","shuffle","book-key","ribbon","microwave","shrink","gallery-vertical","shrimp","hard-drive-download","square-dashed-text","map-pin-pen","move-up-left","shopping-cart-plus","folder-heart","orbit","shopping-bag","ship-wheel","arrow-up-a-z","shield-user","square-dashed-top-solid","shield-plus","shield-off","git-pull-request-create","swatch-book","receipt-cent","spool","folder-archive","folder-symlink","can","ban","message-square-x","paint-roller","shield-half","archive","shield-cog-corner","shield-cog","shield-check","circle-slash-2","shield-ban","cake","cloud-rain","chart-bar","shield","wrench","shell","gamepad","share","flag-triangle-right","shapes","settings-2","bell","settings","server-crash","music-3","chart-bar-big","user-check","proportions","server","plane","webhook-off","carrot","square-arrow-left","file-cog","circle-dashed","search-slash","search-code","dices","germ","squares-subtract","search","scroll","split","list-sort-descending","screen-share","forklift","lightbulb","alarm-clock-minus","heart-x","eraser","square-sigma","school","bluetooth-connected","rotate-ccw-square","chart-no-axes-column","cannabis-off","folder-kanban","scan-search","mars-stroke","phone-off","messages-circle","scan-face","file-box","scan-box","paint-bucket","glass-water","scan-barcode","glasses","piggy-bank","scan","cuboid","cloud-off","check-check","activity","axe","plane-takeoff","pin-off","cloud-rain-wind","save-plus","gem","copy-x","file-axis-3d","radical","chart-column-decreasing","save-off","bug-play","align-vertical-distribute-start","file-braces","waves-arrow-up","tally-5","satellite-dish","sandwich","salad","circle-divide","sailboat","rows-2","ruler-dimension-line","life-buoy","external-link","rows-4","volume-2","battery-charging","russian-ruble","square-arrow-up-left","brick-wall-shield","footprints","route-off","building","route","fire-extinguisher","rotate-cw-fading-clock","tag-x","book-alert","link-2","astroid","bell-minus","image-up","closed-caption","drum","arrow-up-z-a","sun","rotate-3d","roller-coaster","file-key","database-arrow-down","robot-arm","scissors-line-dashed","layers","reply","replace-all","ticket-check","combine","repeat-off","repeat-2","mountain","mars","picture-in-picture-2","radio-off","flower-2","repeat-1","squares-intersect","remove-formatting","regex","keyboard-music","star-half","playing-cards-fan","code-xml","pencil-line","mails","brain-cog","tablet","refresh-cw","pi","trash","book-down","hdmi-port","trailer","case-upper","circle-fading-arrow-up","pilcrow-left","croissant","redo","circle-arrow-right","barcode","rectangle-vertical","rectangle-goggles","bed","git-merge-conflict","divide","grape","receipt-swiss-franc","party-popper","file-chart-pie","receipt-russian-ruble","list-indent-increase","dice-6","receipt-japanese-yen","blender","receipt-euro","zap-off","square-check-big","rat","rainbow","octagon-pause","laptop-minimal","radio-receiver","radio","map-pin-minus","radiation","chart-spline","message-square-more","radar","chart-candlestick","quote","arrow-down-a-z","pyramid","puzzle","move-horizontal","file-sliders","projector","square-exclamation-point","cup-soda","printer-check","map-pin-plus","sword","power","pound-sterling","earth","slice","dice-3","milk","mouse-pointer-ban","crown","circle-slash","circle-star","rotate-cw-square","atom","package-x","bed-double","layout-dashboard","circle-dot","file-exclamation-point","hand-fist","message-circle-code","folder-git-2","message-square-code","plus","towel-rack","playing-cards","arrow-big-left-dash","play-off","dumbbell","play","plane-landing","houses","scale","pin","flashlight","panel-top-open","pill","mailbox","notebook","redo-2","pickaxe","square-menu","chevrons-left-right","monitor-smartphone","laptop","scan-line","clock-4","square-arrow-up","book-minus","file-question-mark","phone-forwarded","phone","save-pen","arrow-down-to-line","phi","refresh-ccw","venetian-mask","calendar-check-2","pencil-off","spline","banknote-x","git-pull-request-create-arrow","pen-off","circle-check","pen-line","hand","pc-case","paw-print","bed-single","parasol","timer-off","arrow-big-right-dash","calendar-minus","panels-left-bottom","panel-top","backpack","panel-right-open","panel-right-close","panel-left-right-dashed","panel-left-open","mic-signal","arrow-down-right","panel-left-dashed","letters","wifi-zero","eject","panel-bottom-close","panel-bottom","layout-grid-circles","image-off","panda","move-right","paintbrush-vertical","package-search","square-chevron-right","mail-search","package-open","bone-fracture","crop","package-2","package","origami","lambda","ampersand","ad","shopping-cart","align-vertical-justify-end","omega","alarm-smoke","dock","file-input","clock-8","hand-grab","cloud-cog","blend","hd","radio-tower","list-tree","droplet","octagon-minus","eye","cloud-sync","square-dashed-x","banana","gpu","nut","notepad-text-dashed","circle-equal","face-slightly-frowning","notepad-text","library-big","file-chart-column-increasing","text-initial","arrow-up-right","network","leafy-green","message-square-dot","file-chart-line","columns-3-cog","nepali-rupee","navigation-2","minimize-2","navigation","music-2","cone","engine","file-image","move-up-right","palette","barrel","gallery-thumbnails","move-left","cpu","move-down-right","thumbs-down","merge","hamburger","move-3d","hat-glasses","code","mail","mouse-pointer","mouse-off","list-clock","carton","circle-arrow-out-down-left","kanban","bone","apple","rocking-chair","bot-off","flower","mop","moon","circle-arrow-out-up-left","message-square-plus","cable-car","arrow-down-left","square-activity","monitor-stop","cigarette-off","monitor-speaker","message-circle","circle-arrow-out-up-right","car-battery","monitor-play","fold-horizontal","shovel","calendar-1","cloud-moon","square-arrow-out-down-right","lock-keyhole","clock-plus","circle-euro","cloud-snow","anvil","arrow-big-up-dash","monitor-dot","monitor-cog","monitor-check","link-2-off","minus","list-chevrons-up-down","chevrons-down-up","clipboard-plus","circle-x","list-end","milestone","microscope","chevrons-right","audio-lines-off","message-square-reply","corner-down-right","mic-vocal","summary","lamp-wall-down","mic","layout-arrow-down","ellipsis-vertical","globe-off","square-stop","arrow-up-1-0","align-horizontal-justify-end","scan-heart","align-vertical-distribute-end","heart-crack","airplay","message-square-warning","message-square-text","message-square-share","monitor-x","bell-check","database-minus","square-pen","message-square-heart","message-square-diff","dice-5","octagon","ticket","message-circle-heart","message-circle-dashed","briefcase-plus","bookmark","message-circle-check","utility-pole","maximize","chart-bar-decreasing","database-plus","calendar-sync","funnel-plus","store","circle-arrow-down","notebook-pen","egg-fried","map-pin-x-inside","map-pin-x","corner-right-up","hand-platter","printer-3d","user-round-plus","panel-left-close","map-pin","pilcrow-right","user-round-minus","bell-off","mail-pen","mail-plus","mail-clock","mail-check","mail-badge","mouse-pointer-2-off","drone","slash","credit-card-x","aperture","arrow-right-left","circle-alert","vector-square","circle-gauge","log-in","check","text-search","arrow-down-to-dot","monitor-down","lock","chef-hat","calculator","locate-fixed","file-archive","signal-high","inbox","loader-pinwheel","loader-circle","image-play","align-horizontal-space-between","corner-right-down","calendar-check","database-zap","droplets","list-video","broom","bird","layout-list","file-search","lamp-ceiling","alarm-clock-plus","circle-dollar-sign","usb","house","receipt-pound-sterling","house-plug","list-collapse","id-card","mouse","minimize","list-chevrons-down-up","list-checks","galaxy","list-check","book-x","mirror-rectangular","link","line-style","line-squiggle","headphone-off","asterisk","line-dot-right-horizontal","octagon-x","languages","lighthouse","alarm-clock-check","guitar","calendar-range","beer-off","scooter","square-parking-off","notebook-text","arrow-right-to-line","clef-treble","tally-4","zodiac-taurus","layout-grid","door-open","flag-triangle-left","grid-3x3","file","layout-freeform","pocket-knife","book-copy","castle","car-front","clock-alert","reply-all","cloud-moon-rain","clipboard-type","lasso","list-todo","printer-x","lamp-wall-up","list-start","lamp","a-large-small","keyboard","key-square","map-plus","kazakh-tenge","kayak","joystick","database-arrow-up","arrow-right-from-line","flame-kindling","square-power","iteration-cw","bring-to-front","iteration-ccw","inspection-panel","bell-plus","info","infinity","indian-rupee","folders","mail-warning","image-minus","id-card-lanyard","ice-cream-cone","bridge","chart-line","file-lock","cast","circle-fading-plus","clock-10","undo-dot","target","list-filter-plus","house-heart","drama","compass","baseline","martini","contrast","hospital","candy-off","heart-minus","book-check","highlighter","book-lock","helicopter","briefcase-medical","calendars","text-align-start","heart-off","hop-off","warehouse","sticky-notes","drafting-compass","save-all","heading-6","heading-5","heading-3","heading-2","heading-1","fishing-rod","book-headphones","credit-card","haze","hard-hat","hard-drive-upload","shredder","panel-bottom-open","door-closed-package","handbag","credit-card-check","balloon","map-pin-plus-inside","bookmark-x","badge-question-mark","pen","hammer","candy-cane","grip","file-symlink","gamepad-2","grid-2x2-check","grid-2x2","globe-x","git-pull-request-draft","shield-minus","circle-off","dessert","eclipse","church","columns-3","cylinder","badge-japanese-yen","file-x","receipt-text","git-compare","git-commit-vertical","git-commit-horizontal","circle-ellipsis","file-output","disc-album","git-branch","arrow-down-0-1","captions","gift","ghost","philippine-peso","badge-alert","gauge","folder-pen","cross","gap-vertical","chevron-right","sticky-note-minus","square-arrow-down-left","share-2","fullscreen","fuel","folder-up","folder-search-2","folder-root","folder-open","chess-pawn","folder-minus","briefcase-business","folder-lock","message-circle-reply","folder-cog","triangle-right","folder-clock","folder","mop-sparkles","type","webhook","flashlight-off","align-horizontal-distribute-start","flag-off","fish","pointer-off","turtle","camera","film","file-x-corner","git-pull-request","bluetooth-searching","arrow-up-to-line","squircle-dashed","clock-3","badge-percent","face-expressionless","file-up","file-type-corner","grid-2x2-plus","file-stack","box","file-search-corner","clock-1","file-heart","house-cog","space","file-minus-corner","file-minus","file-digit","corner-up-left","clock-6","zodiac-scorpio","key-round","headphones","tv","factory","face-neutral","rss","expand","at-sign","map-pin-check-inside","sticky-note-off","music","handshake","earth-lock","circle-user","copy-plus","droplet-off","virus-off","line-dot-left-horizontal","disc","diff","search-check","clipboard-check","columns-2","diamond-minus","clipboard","align-center-vertical","diameter","delete","club","cloud-fog","mosque","currency","map-pin-house","package-check","chevron-first","pencil","boxes","list-x","copyright","copyleft","corner-up-right","cookie","clock-arrow-left","container","contact","badge-indian-rupee","construction","redo-dot","component","align-start-horizontal","chart-column-stacked","file-plus","git-pull-request-arrow","coins","decimals-arrow-right","bell-dot","folder-down","cloud-drizzle","cloud-backup","align-horizontal-space-around","door-closed-locked","clock-9","diamond","blinds","clapperboard","circle-play","book-search","git-branch-minus","circle-dashed-check","recycle","mountain-snow","luggage","chevrons-left-right-ellipsis","bot-message-square","phone-outgoing","smartphone-charging","chevron-left","train-track","cherry","chart-bar-stacked","sticky-note-plus","chart-no-axes-column-decreasing","chart-network","chart-column-big","chart-no-axes-combined","metronome","triangles-centerline-dashed-vertical","arrow-down-1-0","credit-card-minus","candy","arrow-left-right","lightbulb-off","panels-top-left","beef-off","locate-off","bug","test-tube","brick-wall","cooking-pot","boom-box","book-up","book-plus","laptop-minimal-check","mail-open","park","baggage-claim","variable","arrow-right","archive-restore"},{"rbxassetid://136111683851629","rbxassetid://135883070486325"},{[48]={{1,{24,24},{175,0}},{1,{24,24},{625,25}},{1,{24,24},{750,350}},{2,{24,24},{25,125}},{1,{24,24},{200,750}},{1,{24,24},{575,250}},{1,{24,24},{475,900}},{2,{24,24},{25,425}},{1,{24,24},{25,375}},{1,{24,24},{650,50}},{1,{24,24},{450,475}},{1,{24,24},{25,425}},{1,{24,24},{25,975}},{1,{24,24},{775,100}},{1,{24,24},{50,75}},{1,{24,24},{125,850}},{1,{24,24},{950,375}},{1,{24,24},{750,550}},{1,{24,24},{300,75}},{1,{24,24},{75,350}},{1,{24,24},{600,275}},{1,{24,24},{850,575}},{1,{24,24},{675,350}},{1,{24,24},{400,150}},{1,{24,24},{525,975}},{1,{24,24},{25,400}},{1,{24,24},{500,475}},{2,{24,24},{150,50}},{1,{24,24},{0,750}},{1,{24,24},{275,225}},{1,{24,24},{725,600}},{1,{24,24},{250,625}},{1,{24,24},{400,900}},{1,{24,24},{850,325}},{1,{24,24},{925,550}},{1,{24,24},{450,425}},{1,{24,24},{675,625}},{1,{24,24},{100,100}},{1,{24,24},{850,150}},{2,{24,24},{0,250}},{1,{24,24},{300,150}},{2,{24,24},{375,150}},{1,{24,24},{150,575}},{1,{24,24},{900,275}},{1,{24,24},{50,675}},{1,{24,24},{50,875}},{1,{24,24},{200,400}},{1,{24,24},{425,800}},{1,{24,24},{400,775}},{2,{24,24},{25,400}},{1,{24,24},{400,925}},{1,{24,24},{50,375}},{1,{24,24},{300,350}},{1,{24,24},{25,500}},{1,{24,24},{675,475}},{1,{24,24},{500,775}},{1,{24,24},{425,75}},{1,{24,24},{850,75}},{1,{24,24},{275,375}},{1,{24,24},{950,750}},{1,{24,24},{925,800}},{2,{24,24},{75,50}},{1,{24,24},{625,925}},{2,{24,24},{450,75}},{1,{24,24},{950,75}},{1,{24,24},{650,575}},{1,{24,24},{200,650}},{1,{24,24},{225,100}},{1,{24,24},{375,500}},{1,{24,24},{800,850}},{1,{24,24},{625,650}},{1,{24,24},{750,700}},{1,{24,24},{600,400}},{1,{24,24},{75,200}},{1,{24,24},{675,850}},{2,{24,24},{50,225}},{1,{24,24},{75,475}},{2,{24,24},{450,100}},{1,{24,24},{450,775}},{2,{24,24},{300,175}},{1,{24,24},{900,450}},{2,{24,24},{200,150}},{1,{24,24},{225,150}},{1,{24,24},{25,550}},{1,{24,24},{100,75}},{1,{24,24},{225,600}},{1,{24,24},{425,775}},{2,{24,24},{200,50}},{1,{24,24},{675,400}},{1,{24,24},{875,675}},{1,{24,24},{650,275}},{1,{24,24},{125,675}},{1,{24,24},{125,125}},{2,{24,24},{175,300}},{1,{24,24},{475,725}},{1,{24,24},{25,825}},{1,{24,24},{650,350}},{1,{24,24},{250,725}},{1,{24,24},{675,575}},{1,{24,24},{450,300}},{1,{24,24},{850,475}},{1,{24,24},{325,450}},{1,{24,24},{225,125}},{1,{24,24},{725,25}},{2,{24,24},{125,300}},{1,{24,24},{25,250}},{1,{24,24},{50,425}},{1,{24,24},{350,825}},{1,{24,24},{450,825}},{1,{24,24},{225,375}},{1,{24,24},{200,800}},{1,{24,24},{550,250}},{2,{24,24},{150,200}},{1,{24,24},{25,950}},{1,{24,24},{100,575}},{1,{24,24},{75,550}},{1,{24,24},{50,350}},{1,{24,24},{325,375}},{1,{24,24},{525,950}},{1,{24,24},{200,0}},{1,{24,24},{525,450}},{1,{24,24},{375,325}},{1,{24,24},{600,700}},{1,{24,24},{500,75}},{1,{24,24},{525,100}},{1,{24,24},{175,225}},{1,{24,24},{950,775}},{1,{24,24},{975,875}},{1,{24,24},{275,525}},{1,{24,24},{100,825}},{1,{24,24},{850,300}},{1,{24,24},{75,300}},{1,{24,24},{475,550}},{2,{24,24},{125,100}},{1,{24,24},{475,75}},{1,{24,24},{400,275}},{1,{24,24},{950,200}},{1,{24,24},{300,250}},{1,{24,24},{825,150}},{1,{24,24},{75,150}},{2,{24,24},{225,75}},{1,{24,24},{675,675}},{1,{24,24},{450,325}},{1,{24,24},{400,575}},{1,{24,24},{350,125}},{2,{24,24},{125,225}},{1,{24,24},{150,625}},{1,{24,24},{225,825}},{1,{24,24},{325,525}},{2,{24,24},{425,25}},{1,{24,24},{650,750}},{1,{24,24},{475,750}},{1,{24,24},{0,100}},{2,{24,24},{225,25}},{1,{24,24},{525,75}},{1,{24,24},{375,850}},{1,{24,24},{800,50}},{2,{24,24},{400,75}},{2,{24,24},{50,50}},{1,{24,24},{275,350}},{1,{24,24},{450,875}},{2,{24,24},{0,300}},{1,{24,24},{300,275}},{1,{24,24},{50,500}},{1,{24,24},{450,500}},{1,{24,24},{0,700}},{1,{24,24},{725,375}},{1,{24,24},{25,450}},{1,{24,24},{50,625}},{1,{24,24},{675,700}},{1,{24,24},{0,350}},{1,{24,24},{100,250}},{1,{24,24},{200,675}},{1,{24,24},{25,475}},{1,{24,24},{100,600}},{2,{24,24},{175,250}},{1,{24,24},{950,0}},{2,{24,24},{300,150}},{1,{24,24},{250,75}},{1,{24,24},{100,200}},{1,{24,24},{50,125}},{1,{24,24},{175,875}},{1,{24,24},{400,875}},{1,{24,24},{800,750}},{1,{24,24},{900,25}},{1,{24,24},{450,0}},{1,{24,24},{25,100}},{1,{24,24},{425,400}},{1,{24,24},{475,100}},{1,{24,24},{800,425}},{1,{24,24},{875,25}},{1,{24,24},{325,50}},{1,{24,24},{425,925}},{1,{24,24},{975,350}},{1,{24,24},{300,475}},{1,{24,24},{150,800}},{1,{24,24},{325,225}},{1,{24,24},{375,125}},{1,{24,24},{825,800}},{1,{24,24},{0,675}},{2,{24,24},{375,100}},{1,{24,24},{175,425}},{1,{24,24},{125,525}},{1,{24,24},{900,825}},{1,{24,24},{950,300}},{1,{24,24},{350,900}},{1,{24,24},{425,50}},{1,{24,24},{75,50}},{2,{24,24},{150,125}},{1,{24,24},{425,550}},{1,{24,24},{625,725}},{1,{24,24},{150,900}},{1,{24,24},{275,550}},{1,{24,24},{50,325}},{1,{24,24},{275,875}},{1,{24,24},{825,0}},{1,{24,24},{525,625}},{1,{24,24},{825,125}},{1,{24,24},{550,600}},{1,{24,24},{250,875}},{1,{24,24},{775,450}},{2,{24,24},{450,125}},{2,{24,24},{475,100}},{1,{24,24},{50,250}},{1,{24,24},{0,325}},{2,{24,24},{75,475}},{1,{24,24},{825,250}},{1,{24,24},{425,450}},{1,{24,24},{825,275}},{1,{24,24},{150,125}},{2,{24,24},{275,125}},{1,{24,24},{700,375}},{2,{24,24},{175,375}},{2,{24,24},{50,0}},{1,{24,24},{675,525}},{1,{24,24},{700,525}},{2,{24,24},{225,300}},{1,{24,24},{775,750}},{1,{24,24},{350,550}},{1,{24,24},{675,150}},{1,{24,24},{650,250}},{1,{24,24},{150,600}},{1,{24,24},{125,100}},{2,{24,24},{225,325}},{1,{24,24},{825,850}},{1,{24,24},{525,675}},{1,{24,24},{300,425}},{1,{24,24},{250,475}},{1,{24,24},{850,450}},{2,{24,24},{250,300}},{2,{24,24},{100,350}},{1,{24,24},{875,975}},{2,{24,24},{275,275}},{1,{24,24},{300,400}},{1,{24,24},{625,525}},{1,{24,24},{350,975}},{1,{24,24},{75,700}},{1,{24,24},{975,700}},{1,{24,24},{825,50}},{2,{24,24},{325,100}},{1,{24,24},{50,575}},{2,{24,24},{350,175}},{1,{24,24},{250,650}},{1,{24,24},{575,900}},{1,{24,24},{50,50}},{2,{24,24},{350,200}},{2,{24,24},{375,175}},{1,{24,24},{725,650}},{2,{24,24},{275,250}},{1,{24,24},{600,925}},{1,{24,24},{550,925}},{2,{24,24},{475,75}},{1,{24,24},{975,625}},{1,{24,24},{675,825}},{2,{24,24},{100,425}},{2,{24,24},{125,400}},{2,{24,24},{175,350}},{1,{24,24},{125,825}},{1,{24,24},{50,475}},{1,{24,24},{925,650}},{2,{24,24},{150,375}},{1,{24,24},{375,100}},{2,{24,24},{250,275}},{1,{24,24},{725,175}},{1,{24,24},{625,175}},{1,{24,24},{600,575}},{1,{24,24},{425,725}},{2,{24,24},{125,150}},{1,{24,24},{350,500}},{1,{24,24},{375,275}},{2,{24,24},{325,200}},{2,{24,24},{400,0}},{1,{24,24},{900,675}},{1,{24,24},{200,500}},{1,{24,24},{500,625}},{1,{24,24},{75,225}},{1,{24,24},{525,150}},{1,{24,24},{150,950}},{2,{24,24},{425,100}},{1,{24,24},{575,125}},{1,{24,24},{0,175}},{1,{24,24},{625,425}},{1,{24,24},{675,0}},{2,{24,24},{400,150}},{1,{24,24},{75,325}},{2,{24,24},{100,0}},{2,{24,24},{25,475}},{2,{24,24},{75,425}},{1,{24,24},{450,800}},{2,{24,24},{50,450}},{1,{24,24},{125,400}},{2,{24,24},{125,375}},{2,{24,24},{100,400}},{1,{24,24},{500,150}},{1,{24,24},{600,875}},{1,{24,24},{775,150}},{1,{24,24},{975,325}},{1,{24,24},{450,350}},{2,{24,24},{225,275}},{1,{24,24},{700,250}},{1,{24,24},{875,425}},{1,{24,24},{550,275}},{1,{24,24},{25,200}},{1,{24,24},{150,450}},{1,{24,24},{550,0}},{2,{24,24},{200,300}},{2,{24,24},{250,250}},{1,{24,24},{475,125}},{2,{24,24},{275,225}},{2,{24,24},{300,200}},{1,{24,24},{400,725}},{2,{24,24},{325,175}},{1,{24,24},{225,625}},{1,{24,24},{825,625}},{1,{24,24},{600,250}},{1,{24,24},{750,850}},{2,{24,24},{375,125}},{2,{24,24},{400,100}},{1,{24,24},{375,950}},{1,{24,24},{175,275}},{2,{24,24},{425,75}},{1,{24,24},{275,775}},{1,{24,24},{675,500}},{1,{24,24},{50,950}},{1,{24,24},{50,300}},{1,{24,24},{525,225}},{1,{24,24},{425,275}},{1,{24,24},{650,850}},{2,{24,24},{0,475}},{2,{24,24},{275,175}},{1,{24,24},{650,475}},{2,{24,24},{25,450}},{2,{24,24},{75,400}},{1,{24,24},{500,975}},{2,{24,24},{100,375}},{2,{24,24},{50,425}},{1,{24,24},{525,925}},{1,{24,24},{150,50}},{2,{24,24},{125,350}},{2,{24,24},{0,425}},{2,{24,24},{200,275}},{1,{24,24},{750,125}},{1,{24,24},{725,700}},{1,{24,24},{950,850}},{2,{24,24},{250,225}},{2,{24,24},{150,325}},{2,{24,24},{125,0}},{2,{24,24},{50,25}},{1,{24,24},{25,525}},{1,{24,24},{550,375}},{2,{24,24},{275,200}},{1,{24,24},{25,350}},{1,{24,24},{75,975}},{1,{24,24},{325,400}},{1,{24,24},{475,350}},{1,{24,24},{225,925}},{2,{24,24},{325,150}},{2,{24,24},{175,25}},{2,{24,24},{425,50}},{1,{24,24},{850,250}},{1,{24,24},{750,0}},{1,{24,24},{625,625}},{1,{24,24},{250,600}},{1,{24,24},{225,0}},{2,{24,24},{475,0}},{1,{24,24},{550,300}},{1,{24,24},{575,200}},{2,{24,24},{50,400}},{1,{24,24},{450,975}},{1,{24,24},{225,275}},{1,{24,24},{800,500}},{1,{24,24},{225,700}},{1,{24,24},{300,450}},{1,{24,24},{675,25}},{1,{24,24},{225,875}},{1,{24,24},{775,250}},{2,{24,24},{250,50}},{1,{24,24},{325,600}},{2,{24,24},{150,300}},{1,{24,24},{0,450}},{1,{24,24},{250,800}},{1,{24,24},{225,175}},{2,{24,24},{175,275}},{1,{24,24},{450,625}},{1,{24,24},{500,125}},{1,{24,24},{875,75}},{1,{24,24},{100,650}},{1,{24,24},{175,175}},{1,{24,24},{0,150}},{1,{24,24},{250,275}},{1,{24,24},{600,550}},{1,{24,24},{250,125}},{1,{24,24},{125,325}},{2,{24,24},{225,225}},{1,{24,24},{900,875}},{1,{24,24},{50,525}},{1,{24,24},{500,350}},{1,{24,24},{325,175}},{1,{24,24},{150,825}},{1,{24,24},{200,475}},{1,{24,24},{25,300}},{1,{24,24},{800,400}},{1,{24,24},{275,0}},{1,{24,24},{150,975}},{1,{24,24},{475,325}},{2,{24,24},{475,25}},{1,{24,24},{750,625}},{2,{24,24},{350,100}},{1,{24,24},{550,25}},{1,{24,24},{550,225}},{2,{24,24},{325,125}},{1,{24,24},{275,650}},{1,{24,24},{175,300}},{2,{24,24},{400,50}},{1,{24,24},{600,600}},{2,{24,24},{0,175}},{1,{24,24},{650,875}},{1,{24,24},{775,525}},{1,{24,24},{925,575}},{1,{24,24},{825,400}},{2,{24,24},{50,375}},{2,{24,24},{75,350}},{1,{24,24},{575,750}},{1,{24,24},{725,75}},{1,{24,24},{650,0}},{1,{24,24},{475,50}},{1,{24,24},{575,0}},{1,{24,24},{800,300}},{1,{24,24},{375,650}},{1,{24,24},{975,900}},{1,{24,24},{775,400}},{2,{24,24},{200,225}},{1,{24,24},{225,25}},{1,{24,24},{950,825}},{2,{24,24},{225,200}},{2,{24,24},{250,175}},{1,{24,24},{400,350}},{2,{24,24},{25,75}},{1,{24,24},{600,975}},{2,{24,24},{275,150}},{1,{24,24},{25,725}},{1,{24,24},{550,400}},{2,{24,24},{350,75}},{1,{24,24},{600,125}},{1,{24,24},{0,550}},{1,{24,24},{150,750}},{1,{24,24},{300,50}},{1,{24,24},{350,450}},{1,{24,24},{600,325}},{2,{24,24},{375,50}},{1,{24,24},{875,150}},{1,{24,24},{150,700}},{2,{24,24},{400,25}},{1,{24,24},{200,450}},{1,{24,24},{100,450}},{2,{24,24},{425,0}},{2,{24,24},{0,400}},{1,{24,24},{100,700}},{1,{24,24},{975,525}},{1,{24,24},{525,350}},{2,{24,24},{25,325}},{1,{24,24},{725,250}},{1,{24,24},{200,150}},{2,{24,24},{375,75}},{2,{24,24},{75,325}},{1,{24,24},{200,850}},{1,{24,24},{550,775}},{1,{24,24},{400,600}},{1,{24,24},{0,625}},{1,{24,24},{350,625}},{1,{24,24},{200,775}},{2,{24,24},{150,400}},{1,{24,24},{700,975}},{1,{24,24},{875,800}},{1,{24,24},{475,250}},{1,{24,24},{375,475}},{1,{24,24},{500,950}},{2,{24,24},{100,300}},{1,{24,24},{925,625}},{1,{24,24},{450,400}},{2,{24,24},{125,275}},{1,{24,24},{975,250}},{1,{24,24},{375,350}},{2,{24,24},{0,275}},{1,{24,24},{600,825}},{1,{24,24},{400,700}},{2,{24,24},{150,250}},{1,{24,24},{500,200}},{2,{24,24},{200,200}},{2,{24,24},{225,175}},{1,{24,24},{925,175}},{1,{24,24},{600,525}},{1,{24,24},{675,175}},{2,{24,24},{250,150}},{1,{24,24},{275,475}},{1,{24,24},{500,325}},{1,{24,24},{575,450}},{2,{24,24},{125,25}},{1,{24,24},{975,650}},{1,{24,24},{850,425}},{2,{24,24},{350,50}},{1,{24,24},{575,700}},{2,{24,24},{275,100}},{2,{24,24},{300,100}},{1,{24,24},{200,425}},{2,{24,24},{375,25}},{1,{24,24},{0,525}},{1,{24,24},{75,425}},{1,{24,24},{75,525}},{2,{24,24},{0,375}},{1,{24,24},{650,675}},{1,{24,24},{75,0}},{2,{24,24},{50,325}},{1,{24,24},{250,575}},{1,{24,24},{725,200}},{1,{24,24},{350,850}},{1,{24,24},{50,175}},{1,{24,24},{125,575}},{1,{24,24},{575,75}},{1,{24,24},{200,275}},{1,{24,24},{550,725}},{1,{24,24},{125,550}},{1,{24,24},{550,425}},{1,{24,24},{100,625}},{1,{24,24},{900,375}},{1,{24,24},{550,125}},{1,{24,24},{375,225}},{1,{24,24},{850,25}},{1,{24,24},{950,875}},{1,{24,24},{175,100}},{1,{24,24},{850,125}},{1,{24,24},{675,275}},{1,{24,24},{450,75}},{1,{24,24},{0,425}},{1,{24,24},{300,500}},{1,{24,24},{800,475}},{1,{24,24},{200,700}},{2,{24,24},{175,200}},{2,{24,24},{200,175}},{1,{24,24},{250,850}},{1,{24,24},{0,950}},{1,{24,24},{150,550}},{1,{24,24},{500,400}},{2,{24,24},{225,150}},{2,{24,24},{250,125}},{2,{24,24},{300,75}},{2,{24,24},{125,50}},{1,{24,24},{550,625}},{2,{24,24},{100,275}},{1,{24,24},{475,275}},{1,{24,24},{375,25}},{2,{24,24},{350,25}},{1,{24,24},{750,400}},{1,{24,24},{0,825}},{1,{24,24},{475,450}},{1,{24,24},{400,175}},{2,{24,24},{50,300}},{1,{24,24},{375,700}},{1,{24,24},{125,300}},{1,{24,24},{575,100}},{2,{24,24},{375,0}},{1,{24,24},{100,175}},{1,{24,24},{125,175}},{1,{24,24},{400,525}},{2,{24,24},{225,125}},{2,{24,24},{75,275}},{2,{24,24},{475,50}},{1,{24,24},{825,375}},{1,{24,24},{700,125}},{2,{24,24},{100,250}},{1,{24,24},{875,775}},{2,{24,24},{450,0}},{2,{24,24},{300,50}},{2,{24,24},{125,250}},{1,{24,24},{525,175}},{1,{24,24},{25,150}},{1,{24,24},{100,525}},{2,{24,24},{25,300}},{2,{24,24},{0,325}},{1,{24,24},{0,225}},{1,{24,24},{150,525}},{1,{24,24},{350,225}},{2,{24,24},{300,125}},{1,{24,24},{300,900}},{1,{24,24},{100,275}},{1,{24,24},{475,475}},{1,{24,24},{725,550}},{2,{24,24},{75,250}},{2,{24,24},{100,225}},{2,{24,24},{325,25}},{2,{24,24},{150,175}},{1,{24,24},{525,800}},{2,{24,24},{225,100}},{1,{24,24},{50,275}},{2,{24,24},{200,125}},{2,{24,24},{250,75}},{2,{24,24},{275,50}},{2,{24,24},{325,0}},{1,{24,24},{575,825}},{2,{24,24},{300,25}},{1,{24,24},{825,25}},{2,{24,24},{25,275}},{1,{24,24},{925,525}},{2,{24,24},{50,250}},{1,{24,24},{850,950}},{1,{24,24},{800,550}},{1,{24,24},{925,225}},{2,{24,24},{100,200}},{1,{24,24},{175,75}},{1,{24,24},{625,850}},{1,{24,24},{400,475}},{2,{24,24},{150,150}},{2,{24,24},{125,200}},{1,{24,24},{675,975}},{1,{24,24},{50,750}},{1,{24,24},{150,675}},{1,{24,24},{200,25}},{1,{24,24},{600,800}},{1,{24,24},{825,175}},{2,{24,24},{125,175}},{1,{24,24},{775,825}},{2,{24,24},{200,100}},{2,{24,24},{300,0}},{1,{24,24},{775,325}},{1,{24,24},{625,975}},{1,{24,24},{425,975}},{2,{24,24},{75,200}},{1,{24,24},{300,325}},{1,{24,24},{775,625}},{1,{24,24},{650,500}},{1,{24,24},{500,275}},{2,{24,24},{200,325}},{1,{24,24},{250,950}},{1,{24,24},{850,225}},{2,{24,24},{225,50}},{1,{24,24},{75,600}},{2,{24,24},{250,25}},{1,{24,24},{75,575}},{1,{24,24},{900,900}},{1,{24,24},{100,925}},{1,{24,24},{575,50}},{2,{24,24},{200,75}},{1,{24,24},{900,975}},{2,{24,24},{275,0}},{1,{24,24},{0,0}},{1,{24,24},{100,425}},{1,{24,24},{950,950}},{1,{24,24},{375,725}},{2,{24,24},{50,200}},{1,{24,24},{500,725}},{2,{24,24},{125,125}},{2,{24,24},{100,150}},{1,{24,24},{100,900}},{1,{24,24},{250,775}},{1,{24,24},{275,100}},{1,{24,24},{800,975}},{1,{24,24},{0,875}},{2,{24,24},{250,0}},{1,{24,24},{350,75}},{1,{24,24},{800,75}},{1,{24,24},{400,500}},{2,{24,24},{175,75}},{1,{24,24},{875,875}},{2,{24,24},{0,225}},{1,{24,24},{325,700}},{1,{24,24},{450,50}},{2,{24,24},{25,200}},{1,{24,24},{575,975}},{2,{24,24},{50,175}},{1,{24,24},{425,325}},{2,{24,24},{100,125}},{1,{24,24},{650,775}},{1,{24,24},{375,150}},{1,{24,24},{600,625}},{1,{24,24},{0,275}},{1,{24,24},{550,50}},{1,{24,24},{825,925}},{1,{24,24},{375,825}},{1,{24,24},{350,300}},{2,{24,24},{150,75}},{2,{24,24},{200,25}},{1,{24,24},{650,375}},{2,{24,24},{0,200}},{1,{24,24},{975,475}},{1,{24,24},{775,300}},{1,{24,24},{925,775}},{1,{24,24},{0,850}},{1,{24,24},{100,25}},{1,{24,24},{300,750}},{1,{24,24},{425,425}},{1,{24,24},{900,250}},{1,{24,24},{325,250}},{2,{24,24},{75,125}},{2,{24,24},{175,0}},{1,{24,24},{650,200}},{2,{24,24},{125,75}},{1,{24,24},{925,500}},{1,{24,24},{725,800}},{1,{24,24},{700,0}},{2,{24,24},{450,25}},{1,{24,24},{950,100}},{2,{24,24},{25,150}},{2,{24,24},{75,100}},{1,{24,24},{425,950}},{1,{24,24},{600,475}},{1,{24,24},{525,375}},{1,{24,24},{600,75}},{1,{24,24},{50,0}},{2,{24,24},{150,25}},{1,{24,24},{750,950}},{1,{24,24},{125,75}},{1,{24,24},{800,225}},{2,{24,24},{100,100}},{2,{24,24},{0,150}},{2,{24,24},{50,100}},{1,{24,24},{450,100}},{2,{24,24},{75,75}},{1,{24,24},{725,775}},{1,{24,24},{650,25}},{2,{24,24},{100,75}},{2,{24,24},{100,50}},{1,{24,24},{300,825}},{1,{24,24},{375,400}},{1,{24,24},{400,300}},{1,{24,24},{950,400}},{2,{24,24},{0,125}},{2,{24,24},{25,100}},{1,{24,24},{925,600}},{1,{24,24},{150,775}},{1,{24,24},{275,200}},{2,{24,24},{100,25}},{2,{24,24},{75,25}},{1,{24,24},{75,375}},{2,{24,24},{175,175}},{1,{24,24},{900,475}},{1,{24,24},{450,950}},{1,{24,24},{800,375}},{2,{24,24},{25,50}},{2,{24,24},{75,0}},{2,{24,24},{0,50}},{1,{24,24},{200,375}},{1,{24,24},{750,175}},{1,{24,24},{825,200}},{1,{24,24},{525,425}},{1,{24,24},{850,925}},{1,{24,24},{900,50}},{1,{24,24},{200,975}},{2,{24,24},{200,350}},{1,{24,24},{250,750}},{2,{24,24},{0,0}},{1,{24,24},{25,275}},{1,{24,24},{75,825}},{1,{24,24},{400,225}},{1,{24,24},{475,375}},{1,{24,24},{275,675}},{1,{24,24},{650,300}},{1,{24,24},{200,350}},{1,{24,24},{625,100}},{1,{24,24},{925,925}},{1,{24,24},{925,975}},{2,{24,24},{25,0}},{1,{24,24},{275,750}},{1,{24,24},{200,900}},{1,{24,24},{475,25}},{1,{24,24},{975,925}},{1,{24,24},{600,450}},{1,{24,24},{800,100}},{1,{24,24},{300,725}},{1,{24,24},{925,950}},{1,{24,24},{150,200}},{1,{24,24},{425,25}},{1,{24,24},{75,125}},{1,{24,24},{900,950}},{1,{24,24},{975,425}},{1,{24,24},{950,925}},{1,{24,24},{850,975}},{1,{24,24},{875,950}},{1,{24,24},{375,525}},{1,{24,24},{800,450}},{1,{24,24},{0,375}},{1,{24,24},{825,650}},{1,{24,24},{900,600}},{1,{24,24},{900,925}},{1,{24,24},{775,700}},{1,{24,24},{825,575}},{2,{24,24},{75,225}},{1,{24,24},{925,875}},{1,{24,24},{725,150}},{1,{24,24},{250,325}},{1,{24,24},{975,825}},{1,{24,24},{350,250}},{1,{24,24},{875,900}},{1,{24,24},{925,850}},{1,{24,24},{625,950}},{1,{24,24},{75,900}},{1,{24,24},{775,975}},{1,{24,24},{100,300}},{1,{24,24},{700,700}},{2,{24,24},{175,50}},{1,{24,24},{850,900}},{1,{24,24},{625,750}},{1,{24,24},{975,75}},{1,{24,24},{925,825}},{1,{24,24},{950,800}},{1,{24,24},{275,175}},{1,{24,24},{975,775}},{1,{24,24},{150,250}},{1,{24,24},{375,425}},{1,{24,24},{750,975}},{1,{24,24},{300,575}},{1,{24,24},{775,950}},{1,{24,24},{325,825}},{1,{24,24},{825,900}},{1,{24,24},{725,875}},{1,{24,24},{550,525}},{1,{24,24},{325,25}},{1,{24,24},{850,875}},{1,{24,24},{475,825}},{1,{24,24},{375,75}},{1,{24,24},{725,975}},{1,{24,24},{775,925}},{1,{24,24},{800,900}},{1,{24,24},{500,900}},{1,{24,24},{500,550}},{1,{24,24},{925,200}},{1,{24,24},{850,850}},{1,{24,24},{875,825}},{1,{24,24},{900,800}},{1,{24,24},{250,975}},{1,{24,24},{75,625}},{1,{24,24},{50,450}},{1,{24,24},{100,0}},{1,{24,24},{825,700}},{1,{24,24},{550,550}},{1,{24,24},{225,950}},{1,{24,24},{975,675}},{1,{24,24},{450,375}},{1,{24,24},{375,0}},{1,{24,24},{300,200}},{1,{24,24},{800,775}},{2,{24,24},{75,450}},{1,{24,24},{850,825}},{1,{24,24},{25,0}},{1,{24,24},{275,450}},{1,{24,24},{900,775}},{1,{24,24},{925,750}},{2,{24,24},{0,450}},{1,{24,24},{100,750}},{2,{24,24},{325,225}},{1,{24,24},{975,400}},{1,{24,24},{350,525}},{1,{24,24},{775,800}},{1,{24,24},{425,175}},{1,{24,24},{50,725}},{1,{24,24},{750,900}},{1,{24,24},{300,300}},{1,{24,24},{200,200}},{1,{24,24},{775,875}},{1,{24,24},{825,825}},{1,{24,24},{975,600}},{1,{24,24},{850,800}},{1,{24,24},{175,375}},{1,{24,24},{475,575}},{1,{24,24},{125,775}},{2,{24,24},{275,75}},{1,{24,24},{475,625}},{1,{24,24},{50,400}},{1,{24,24},{25,775}},{1,{24,24},{450,450}},{1,{24,24},{225,475}},{1,{24,24},{300,125}},{1,{24,24},{725,350}},{1,{24,24},{925,725}},{1,{24,24},{775,650}},{1,{24,24},{625,675}},{1,{24,24},{400,50}},{1,{24,24},{275,925}},{1,{24,24},{650,975}},{1,{24,24},{325,500}},{1,{24,24},{675,950}},{1,{24,24},{800,275}},{1,{24,24},{700,925}},{1,{24,24},{725,900}},{1,{24,24},{250,925}},{1,{24,24},{250,250}},{1,{24,24},{875,125}},{1,{24,24},{775,850}},{1,{24,24},{575,875}},{1,{24,24},{475,675}},{1,{24,24},{675,800}},{1,{24,24},{850,775}},{1,{24,24},{325,625}},{1,{24,24},{400,125}},{1,{24,24},{875,325}},{1,{24,24},{875,925}},{1,{24,24},{925,700}},{1,{24,24},{775,275}},{1,{24,24},{650,75}},{1,{24,24},{950,675}},{2,{24,24},{25,250}},{1,{24,24},{200,100}},{1,{24,24},{225,200}},{1,{24,24},{950,575}},{1,{24,24},{325,675}},{1,{24,24},{75,400}},{1,{24,24},{750,525}},{1,{24,24},{350,700}},{1,{24,24},{875,600}},{1,{24,24},{500,100}},{1,{24,24},{800,800}},{1,{24,24},{825,775}},{1,{24,24},{375,175}},{1,{24,24},{850,750}},{1,{24,24},{75,250}},{1,{24,24},{325,300}},{1,{24,24},{600,300}},{1,{24,24},{875,725}},{1,{24,24},{175,525}},{1,{24,24},{900,700}},{1,{24,24},{725,50}},{1,{24,24},{825,75}},{1,{24,24},{725,325}},{1,{24,24},{950,650}},{1,{24,24},{650,225}},{1,{24,24},{125,275}},{1,{24,24},{825,300}},{1,{24,24},{25,225}},{1,{24,24},{175,350}},{1,{24,24},{350,100}},{1,{24,24},{700,675}},{1,{24,24},{500,25}},{1,{24,24},{800,650}},{1,{24,24},{775,500}},{1,{24,24},{750,375}},{1,{24,24},{800,875}},{1,{24,24},{975,800}},{1,{24,24},{325,775}},{1,{24,24},{650,925}},{1,{24,24},{825,500}},{1,{24,24},{900,200}},{1,{24,24},{300,25}},{1,{24,24},{675,900}},{1,{24,24},{525,200}},{1,{24,24},{725,850}},{1,{24,24},{950,475}},{1,{24,24},{150,0}},{1,{24,24},{450,200}},{1,{24,24},{50,150}},{1,{24,24},{875,275}},{1,{24,24},{675,775}},{1,{24,24},{700,875}},{1,{24,24},{700,950}},{1,{24,24},{125,875}},{1,{24,24},{400,425}},{1,{24,24},{550,575}},{1,{24,24},{775,200}},{1,{24,24},{400,550}},{1,{24,24},{775,900}},{1,{24,24},{950,50}},{2,{24,24},{300,250}},{2,{24,24},{400,125}},{1,{24,24},{875,700}},{1,{24,24},{200,525}},{1,{24,24},{850,50}},{1,{24,24},{900,75}},{1,{24,24},{550,200}},{1,{24,24},{100,50}},{1,{24,24},{950,625}},{1,{24,24},{600,950}},{1,{24,24},{650,900}},{1,{24,24},{450,125}},{1,{24,24},{675,875}},{1,{24,24},{125,150}},{1,{24,24},{275,125}},{1,{24,24},{700,850}},{2,{24,24},{175,225}},{1,{24,24},{750,800}},{1,{24,24},{575,950}},{1,{24,24},{525,400}},{1,{24,24},{775,775}},{1,{24,24},{150,325}},{1,{24,24},{675,725}},{1,{24,24},{625,550}},{1,{24,24},{825,725}},{1,{24,24},{375,575}},{1,{24,24},{850,700}},{1,{24,24},{700,300}},{1,{24,24},{750,925}},{1,{24,24},{475,650}},{1,{24,24},{875,350}},{1,{24,24},{550,975}},{1,{24,24},{300,625}},{1,{24,24},{775,475}},{1,{24,24},{625,900}},{1,{24,24},{700,825}},{1,{24,24},{150,150}},{1,{24,24},{800,725}},{1,{24,24},{725,950}},{1,{24,24},{850,675}},{1,{24,24},{875,650}},{1,{24,24},{675,300}},{2,{24,24},{50,75}},{1,{24,24},{950,425}},{1,{24,24},{650,950}},{1,{24,24},{575,350}},{1,{24,24},{925,25}},{1,{24,24},{175,400}},{1,{24,24},{150,225}},{1,{24,24},{925,250}},{1,{24,24},{500,750}},{1,{24,24},{975,550}},{1,{24,24},{100,125}},{1,{24,24},{575,925}},{1,{24,24},{550,950}},{1,{24,24},{600,900}},{1,{24,24},{625,75}},{1,{24,24},{625,875}},{1,{24,24},{275,275}},{1,{24,24},{600,150}},{1,{24,24},{25,575}},{1,{24,24},{750,775}},{2,{24,24},{50,475}},{1,{24,24},{700,800}},{1,{24,24},{300,650}},{1,{24,24},{750,750}},{1,{24,24},{925,0}},{1,{24,24},{800,700}},{1,{24,24},{850,650}},{1,{24,24},{100,325}},{1,{24,24},{825,675}},{1,{24,24},{950,550}},{1,{24,24},{725,500}},{1,{24,24},{125,475}},{2,{24,24},{25,375}},{1,{24,24},{750,600}},{1,{24,24},{875,625}},{1,{24,24},{750,575}},{2,{24,24},{175,325}},{1,{24,24},{450,150}},{1,{24,24},{800,825}},{1,{24,24},{325,550}},{1,{24,24},{475,200}},{1,{24,24},{700,775}},{1,{24,24},{725,750}},{1,{24,24},{750,75}},{1,{24,24},{100,850}},{1,{24,24},{975,850}},{1,{24,24},{650,825}},{1,{24,24},{800,675}},{1,{24,24},{675,925}},{1,{24,24},{700,400}},{1,{24,24},{850,625}},{1,{24,24},{725,225}},{1,{24,24},{500,575}},{1,{24,24},{0,75}},{1,{24,24},{75,925}},{1,{24,24},{400,450}},{1,{24,24},{800,950}},{1,{24,24},{975,500}},{1,{24,24},{150,300}},{1,{24,24},{975,450}},{1,{24,24},{375,250}},{1,{24,24},{75,500}},{1,{24,24},{250,675}},{1,{24,24},{550,900}},{1,{24,24},{225,900}},{1,{24,24},{575,725}},{1,{24,24},{875,300}},{1,{24,24},{650,800}},{1,{24,24},{625,250}},{1,{24,24},{700,750}},{1,{24,24},{525,725}},{1,{24,24},{600,375}},{1,{24,24},{725,725}},{1,{24,24},{575,400}},{1,{24,24},{375,925}},{1,{24,24},{475,975}},{1,{24,24},{675,125}},{1,{24,24},{650,100}},{1,{24,24},{225,400}},{1,{24,24},{25,25}},{1,{24,24},{350,0}},{1,{24,24},{775,550}},{1,{24,24},{900,425}},{1,{24,24},{625,125}},{1,{24,24},{850,600}},{1,{24,24},{175,775}},{1,{24,24},{475,300}},{1,{24,24},{675,200}},{1,{24,24},{550,800}},{1,{24,24},{600,25}},{1,{24,24},{900,550}},{1,{24,24},{525,25}},{1,{24,24},{125,50}},{1,{24,24},{575,300}},{2,{24,24},{350,150}},{2,{24,24},{25,175}},{1,{24,24},{475,950}},{1,{24,24},{500,925}},{1,{24,24},{525,900}},{1,{24,24},{450,225}},{1,{24,24},{550,875}},{1,{24,24},{750,675}},{1,{24,24},{625,800}},{1,{24,24},{575,500}},{1,{24,24},{275,575}},{1,{24,24},{700,725}},{2,{24,24},{225,250}},{1,{24,24},{250,150}},{1,{24,24},{575,850}},{1,{24,24},{950,700}},{1,{24,24},{350,175}},{1,{24,24},{750,200}},{1,{24,24},{825,600}},{1,{24,24},{425,125}},{1,{24,24},{800,625}},{1,{24,24},{175,725}},{1,{24,24},{900,525}},{2,{24,24},{200,0}},{1,{24,24},{400,75}},{1,{24,24},{275,800}},{1,{24,24},{175,150}},{1,{24,24},{200,225}},{1,{24,24},{350,675}},{1,{24,24},{175,550}},{1,{24,24},{25,800}},{1,{24,24},{275,50}},{2,{24,24},{0,100}},{1,{24,24},{475,925}},{1,{24,24},{525,875}},{1,{24,24},{100,775}},{1,{24,24},{525,275}},{1,{24,24},{625,775}},{1,{24,24},{950,525}},{1,{24,24},{125,925}},{1,{24,24},{725,675}},{1,{24,24},{800,600}},{2,{24,24},{100,175}},{1,{24,24},{125,625}},{1,{24,24},{850,550}},{1,{24,24},{875,525}},{1,{24,24},{625,575}},{1,{24,24},{200,925}},{1,{24,24},{425,875}},{1,{24,24},{525,825}},{1,{24,24},{700,225}},{1,{24,24},{900,500}},{1,{24,24},{825,975}},{1,{24,24},{925,475}},{1,{24,24},{950,450}},{1,{24,24},{750,300}},{1,{24,24},{950,900}},{1,{24,24},{625,700}},{1,{24,24},{350,400}},{1,{24,24},{925,375}},{1,{24,24},{675,450}},{1,{24,24},{425,100}},{2,{24,24},{50,125}},{1,{24,24},{400,975}},{1,{24,24},{500,800}},{2,{24,24},{250,100}},{1,{24,24},{250,225}},{1,{24,24},{500,500}},{2,{24,24},{50,275}},{1,{24,24},{325,275}},{1,{24,24},{275,400}},{1,{24,24},{350,950}},{1,{24,24},{800,0}},{1,{24,24},{500,875}},{1,{24,24},{0,650}},{1,{24,24},{350,50}},{1,{24,24},{600,775}},{1,{24,24},{650,725}},{1,{24,24},{400,25}},{1,{24,24},{800,175}},{1,{24,24},{600,225}},{1,{24,24},{325,650}},{1,{24,24},{800,575}},{1,{24,24},{425,850}},{1,{24,24},{475,400}},{1,{24,24},{825,550}},{1,{24,24},{875,225}},{1,{24,24},{775,50}},{1,{24,24},{875,500}},{1,{24,24},{225,225}},{1,{24,24},{925,450}},{2,{24,24},{425,125}},{1,{24,24},{725,925}},{1,{24,24},{375,975}},{1,{24,24},{400,950}},{1,{24,24},{900,350}},{1,{24,24},{400,650}},{1,{24,24},{500,850}},{1,{24,24},{450,900}},{1,{24,24},{525,600}},{1,{24,24},{575,775}},{1,{24,24},{250,375}},{1,{24,24},{300,850}},{1,{24,24},{600,750}},{1,{24,24},{0,600}},{1,{24,24},{650,700}},{1,{24,24},{50,200}},{1,{24,24},{700,650}},{1,{24,24},{725,625}},{1,{24,24},{950,275}},{1,{24,24},{625,275}},{1,{24,24},{775,575}},{1,{24,24},{825,875}},{1,{24,24},{650,150}},{1,{24,24},{850,500}},{1,{24,24},{425,700}},{2,{24,24},{150,0}},{1,{24,24},{925,425}},{1,{24,24},{975,375}},{1,{24,24},{750,100}},{1,{24,24},{825,750}},{1,{24,24},{0,800}},{1,{24,24},{525,650}},{1,{24,24},{500,700}},{1,{24,24},{700,100}},{1,{24,24},{600,100}},{1,{24,24},{550,150}},{1,{24,24},{875,550}},{1,{24,24},{125,200}},{1,{24,24},{575,675}},{1,{24,24},{0,400}},{1,{24,24},{975,100}},{1,{24,24},{375,300}},{1,{24,24},{225,650}},{1,{24,24},{925,75}},{1,{24,24},{775,375}},{1,{24,24},{350,575}},{1,{24,24},{450,700}},{1,{24,24},{500,825}},{2,{24,24},{175,150}},{1,{24,24},{600,725}},{1,{24,24},{250,0}},{1,{24,24},{700,625}},{1,{24,24},{850,0}},{1,{24,24},{675,650}},{1,{24,24},{800,525}},{1,{24,24},{600,425}},{1,{24,24},{775,675}},{1,{24,24},{875,450}},{1,{24,24},{800,125}},{1,{24,24},{700,575}},{1,{24,24},{925,400}},{1,{24,24},{700,425}},{1,{24,24},{325,900}},{1,{24,24},{550,825}},{1,{24,24},{450,850}},{1,{24,24},{975,750}},{1,{24,24},{400,250}},{1,{24,24},{950,250}},{1,{24,24},{375,675}},{1,{24,24},{600,850}},{1,{24,24},{550,175}},{1,{24,24},{900,750}},{1,{24,24},{100,375}},{1,{24,24},{750,150}},{1,{24,24},{650,650}},{1,{24,24},{525,775}},{1,{24,24},{875,575}},{1,{24,24},{200,75}},{1,{24,24},{725,575}},{1,{24,24},{450,925}},{2,{24,24},{75,375}},{1,{24,24},{150,400}},{1,{24,24},{900,400}},{1,{24,24},{700,900}},{1,{24,24},{400,0}},{1,{24,24},{700,275}},{1,{24,24},{300,975}},{1,{24,24},{625,50}},{1,{24,24},{325,950}},{1,{24,24},{775,225}},{1,{24,24},{350,925}},{1,{24,24},{375,900}},{1,{24,24},{425,0}},{1,{24,24},{525,750}},{2,{24,24},{175,125}},{1,{24,24},{200,50}},{1,{24,24},{525,50}},{1,{24,24},{650,625}},{1,{24,24},{675,600}},{1,{24,24},{275,75}},{1,{24,24},{825,450}},{1,{24,24},{875,400}},{1,{24,24},{925,350}},{1,{24,24},{950,325}},{1,{24,24},{750,425}},{1,{24,24},{250,25}},{1,{24,24},{975,300}},{1,{24,24},{650,425}},{2,{24,24},{300,225}},{1,{24,24},{625,225}},{1,{24,24},{375,875}},{1,{24,24},{300,950}},{1,{24,24},{925,150}},{1,{24,24},{425,600}},{1,{24,24},{400,850}},{1,{24,24},{900,325}},{1,{24,24},{475,775}},{1,{24,24},{600,650}},{1,{24,24},{950,725}},{1,{24,24},{800,325}},{1,{24,24},{650,600}},{1,{24,24},{475,0}},{1,{24,24},{775,25}},{1,{24,24},{725,525}},{1,{24,24},{550,700}},{1,{24,24},{750,500}},{1,{24,24},{675,375}},{1,{24,24},{175,25}},{1,{24,24},{0,50}},{1,{24,24},{975,575}},{1,{24,24},{75,100}},{1,{24,24},{825,425}},{1,{24,24},{25,75}},{1,{24,24},{525,300}},{1,{24,24},{125,750}},{1,{24,24},{450,275}},{1,{24,24},{900,100}},{1,{24,24},{75,650}},{1,{24,24},{250,200}},{1,{24,24},{525,475}},{1,{24,24},{475,875}},{1,{24,24},{625,475}},{1,{24,24},{75,750}},{1,{24,24},{925,325}},{1,{24,24},{175,675}},{1,{24,24},{500,250}},{1,{24,24},{975,725}},{1,{24,24},{125,250}},{1,{24,24},{375,600}},{1,{24,24},{975,275}},{1,{24,24},{300,925}},{1,{24,24},{325,350}},{1,{24,24},{50,800}},{1,{24,24},{275,950}},{1,{24,24},{625,450}},{1,{24,24},{550,325}},{2,{24,24},{75,175}},{1,{24,24},{0,300}},{1,{24,24},{525,700}},{1,{24,24},{750,325}},{1,{24,24},{375,775}},{1,{24,24},{500,375}},{1,{24,24},{200,550}},{1,{24,24},{550,675}},{1,{24,24},{625,600}},{1,{24,24},{500,675}},{1,{24,24},{575,650}},{1,{24,24},{750,475}},{1,{24,24},{775,0}},{1,{24,24},{525,325}},{1,{24,24},{150,725}},{1,{24,24},{850,375}},{1,{24,24},{425,825}},{1,{24,24},{325,75}},{1,{24,24},{425,525}},{1,{24,24},{925,300}},{1,{24,24},{175,600}},{1,{24,24},{225,975}},{2,{24,24},{175,100}},{1,{24,24},{825,325}},{1,{24,24},{0,975}},{1,{24,24},{325,875}},{1,{24,24},{575,425}},{1,{24,24},{325,425}},{1,{24,24},{725,400}},{1,{24,24},{450,750}},{1,{24,24},{575,625}},{1,{24,24},{125,950}},{1,{24,24},{400,200}},{1,{24,24},{100,550}},{1,{24,24},{900,150}},{1,{24,24},{450,25}},{1,{24,24},{175,50}},{1,{24,24},{550,850}},{1,{24,24},{100,400}},{1,{24,24},{675,250}},{1,{24,24},{725,475}},{1,{24,24},{775,425}},{1,{24,24},{50,600}},{1,{24,24},{250,900}},{1,{24,24},{350,200}},{1,{24,24},{0,250}},{1,{24,24},{900,725}},{1,{24,24},{900,300}},{1,{24,24},{225,425}},{1,{24,24},{925,275}},{1,{24,24},{500,650}},{1,{24,24},{25,625}},{1,{24,24},{600,0}},{1,{24,24},{975,225}},{1,{24,24},{625,300}},{1,{24,24},{950,600}},{1,{24,24},{225,325}},{1,{24,24},{675,75}},{1,{24,24},{750,875}},{1,{24,24},{350,750}},{1,{24,24},{225,500}},{1,{24,24},{300,375}},{1,{24,24},{575,175}},{1,{24,24},{25,175}},{1,{24,24},{150,100}},{1,{24,24},{300,875}},{1,{24,24},{325,850}},{1,{24,24},{375,800}},{1,{24,24},{300,775}},{1,{24,24},{450,725}},{1,{24,24},{150,925}},{1,{24,24},{475,175}},{1,{24,24},{50,650}},{1,{24,24},{450,250}},{1,{24,24},{975,125}},{1,{24,24},{575,600}},{1,{24,24},{650,525}},{1,{24,24},{325,325}},{1,{24,24},{100,225}},{1,{24,24},{200,950}},{1,{24,24},{350,425}},{1,{24,24},{725,450}},{2,{24,24},{0,75}},{1,{24,24},{575,475}},{1,{24,24},{700,475}},{1,{24,24},{100,950}},{1,{24,24},{575,275}},{1,{24,24},{475,500}},{1,{24,24},{825,950}},{1,{24,24},{175,125}},{1,{24,24},{125,25}},{1,{24,24},{625,825}},{1,{24,24},{150,25}},{1,{24,24},{225,775}},{1,{24,24},{50,25}},{1,{24,24},{950,225}},{1,{24,24},{975,200}},{1,{24,24},{175,975}},{1,{24,24},{850,350}},{1,{24,24},{275,150}},{1,{24,24},{425,375}},{1,{24,24},{800,925}},{1,{24,24},{350,800}},{1,{24,24},{400,750}},{1,{24,24},{800,25}},{1,{24,24},{850,400}},{2,{24,24},{275,25}},{1,{24,24},{700,450}},{1,{24,24},{725,425}},{1,{24,24},{200,325}},{1,{24,24},{175,325}},{1,{24,24},{800,350}},{2,{24,24},{250,200}},{1,{24,24},{975,175}},{1,{24,24},{100,500}},{1,{24,24},{400,400}},{1,{24,24},{375,200}},{1,{24,24},{575,375}},{2,{24,24},{25,25}},{1,{24,24},{150,500}},{1,{24,24},{400,825}},{1,{24,24},{700,150}},{1,{24,24},{375,750}},{1,{24,24},{350,775}},{1,{24,24},{250,525}},{1,{24,24},{800,200}},{1,{24,24},{875,475}},{2,{24,24},{100,325}},{1,{24,24},{275,975}},{1,{24,24},{325,800}},{1,{24,24},{325,975}},{2,{24,24},{150,275}},{1,{24,24},{175,250}},{1,{24,24},{875,250}},{1,{24,24},{850,275}},{1,{24,24},{950,175}},{1,{24,24},{975,150}},{1,{24,24},{125,975}},{1,{24,24},{550,650}},{1,{24,24},{125,700}},{1,{24,24},{850,725}},{1,{24,24},{25,750}},{1,{24,24},{0,200}},{1,{24,24},{275,25}},{1,{24,24},{175,475}},{2,{24,24},{125,325}},{1,{24,24},{225,450}},{1,{24,24},{275,825}},{1,{24,24},{175,450}},{2,{24,24},{25,225}},{1,{24,24},{225,50}},{1,{24,24},{275,900}},{1,{24,24},{300,800}},{1,{24,24},{150,475}},{1,{24,24},{250,300}},{1,{24,24},{450,650}},{1,{24,24},{700,175}},{1,{24,24},{725,825}},{1,{24,24},{225,800}},{1,{24,24},{500,600}},{1,{24,24},{525,575}},{1,{24,24},{400,625}},{1,{24,24},{50,100}},{1,{24,24},{275,500}},{1,{24,24},{125,425}},{1,{24,24},{325,475}},{1,{24,24},{50,775}},{1,{24,24},{600,500}},{1,{24,24},{75,450}},{1,{24,24},{325,125}},{1,{24,24},{875,200}},{1,{24,24},{675,225}},{1,{24,24},{650,400}},{1,{24,24},{75,25}},{1,{24,24},{425,250}},{2,{24,24},{50,350}},{1,{24,24},{625,400}},{1,{24,24},{850,525}},{1,{24,24},{700,325}},{1,{24,24},{100,975}},{1,{24,24},{500,525}},{1,{24,24},{400,800}},{1,{24,24},{475,700}},{1,{24,24},{175,900}},{1,{24,24},{200,875}},{1,{24,24},{500,450}},{1,{24,24},{225,850}},{1,{24,24},{350,150}},{1,{24,24},{425,750}},{1,{24,24},{250,825}},{1,{24,24},{325,750}},{1,{24,24},{350,725}},{1,{24,24},{300,700}},{1,{24,24},{200,125}},{1,{24,24},{400,675}},{1,{24,24},{875,375}},{1,{24,24},{450,600}},{1,{24,24},{475,600}},{1,{24,24},{25,50}},{1,{24,24},{50,925}},{1,{24,24},{425,150}},{1,{24,24},{325,100}},{1,{24,24},{900,575}},{1,{24,24},{875,850}},{1,{24,24},{350,875}},{1,{24,24},{250,50}},{1,{24,24},{275,425}},{2,{24,24},{50,150}},{2,{24,24},{100,450}},{1,{24,24},{900,175}},{1,{24,24},{300,525}},{1,{24,24},{0,900}},{1,{24,24},{175,800}},{1,{24,24},{275,625}},{1,{24,24},{950,125}},{1,{24,24},{475,850}},{1,{24,24},{300,175}},{1,{24,24},{250,350}},{1,{24,24},{575,25}},{1,{24,24},{400,325}},{1,{24,24},{750,650}},{1,{24,24},{700,50}},{1,{24,24},{25,675}},{1,{24,24},{325,725}},{1,{24,24},{650,450}},{1,{24,24},{825,525}},{1,{24,24},{550,500}},{1,{24,24},{675,425}},{1,{24,24},{525,525}},{1,{24,24},{0,25}},{1,{24,24},{700,350}},{1,{24,24},{800,250}},{1,{24,24},{275,850}},{1,{24,24},{850,200}},{1,{24,24},{875,175}},{1,{24,24},{925,125}},{1,{24,24},{500,300}},{1,{24,24},{300,0}},{1,{24,24},{875,50}},{1,{24,24},{900,850}},{1,{24,24},{50,975}},{1,{24,24},{150,375}},{1,{24,24},{75,950}},{1,{24,24},{125,900}},{1,{24,24},{150,275}},{1,{24,24},{150,875}},{1,{24,24},{175,850}},{1,{24,24},{200,825}},{1,{24,24},{775,175}},{1,{24,24},{775,350}},{1,{24,24},{450,575}},{1,{24,24},{525,500}},{1,{24,24},{550,475}},{1,{24,24},{300,225}},{1,{24,24},{475,150}},{1,{24,24},{75,800}},{1,{24,24},{275,325}},{1,{24,24},{250,425}},{1,{24,24},{675,50}},{2,{24,24},{325,75}},{2,{24,24},{225,0}},{1,{24,24},{950,150}},{1,{24,24},{725,300}},{1,{24,24},{175,650}},{1,{24,24},{75,675}},{1,{24,24},{300,100}},{1,{24,24},{175,950}},{1,{24,24},{650,125}},{1,{24,24},{850,175}},{1,{24,24},{125,450}},{1,{24,24},{175,825}},{1,{24,24},{325,150}},{1,{24,24},{925,100}},{1,{24,24},{125,350}},{1,{24,24},{975,50}},{1,{24,24},{225,300}},{1,{24,24},{275,300}},{2,{24,24},{150,100}},{1,{24,24},{150,850}},{1,{24,24},{900,125}},{2,{24,24},{450,50}},{2,{24,24},{0,25}},{1,{24,24},{200,625}},{1,{24,24},{950,500}},{1,{24,24},{350,650}},{1,{24,24},{375,625}},{1,{24,24},{425,575}},{1,{24,24},{450,550}},{1,{24,24},{475,525}},{1,{24,24},{50,850}},{1,{24,24},{225,250}},{1,{24,24},{0,775}},{1,{24,24},{550,450}},{1,{24,24},{625,375}},{1,{24,24},{675,325}},{1,{24,24},{900,650}},{1,{24,24},{325,925}},{1,{24,24},{350,475}},{1,{24,24},{750,250}},{1,{24,24},{125,650}},{1,{24,24},{175,200}},{1,{24,24},{450,675}},{1,{24,24},{200,300}},{1,{24,24},{350,25}},{1,{24,24},{950,350}},{1,{24,24},{975,25}},{1,{24,24},{150,425}},{1,{24,24},{100,875}},{1,{24,24},{550,350}},{1,{24,24},{350,600}},{1,{24,24},{300,675}},{1,{24,24},{225,750}},{1,{24,24},{450,525}},{1,{24,24},{650,325}},{1,{24,24},{900,625}},{1,{24,24},{175,500}},{1,{24,24},{200,600}},{1,{24,24},{725,125}},{1,{24,24},{250,400}},{1,{24,24},{175,575}},{1,{24,24},{575,225}},{1,{24,24},{75,275}},{1,{24,24},{300,600}},{1,{24,24},{775,600}},{1,{24,24},{875,100}},{1,{24,24},{925,50}},{1,{24,24},{950,25}},{1,{24,24},{350,325}},{1,{24,24},{900,0}},{1,{24,24},{650,175}},{1,{24,24},{975,0}},{1,{24,24},{100,150}},{1,{24,24},{0,575}},{1,{24,24},{50,900}},{1,{24,24},{75,875}},{1,{24,24},{700,600}},{1,{24,24},{250,100}},{1,{24,24},{225,725}},{1,{24,24},{75,850}},{1,{24,24},{750,50}},{1,{24,24},{250,700}},{1,{24,24},{525,125}},{1,{24,24},{975,950}},{1,{24,24},{875,750}},{1,{24,24},{775,725}},{1,{24,24},{600,350}},{1,{24,24},{625,325}},{1,{24,24},{850,100}},{1,{24,24},{0,925}},{1,{24,24},{25,900}},{1,{24,24},{125,800}},{1,{24,24},{25,600}},{1,{24,24},{175,750}},{1,{24,24},{275,250}},{1,{24,24},{200,725}},{1,{24,24},{575,575}},{1,{24,24},{425,500}},{2,{24,24},{0,350}},{1,{24,24},{500,425}},{1,{24,24},{800,150}},{1,{24,24},{750,450}},{2,{24,24},{25,350}},{2,{24,24},{150,350}},{1,{24,24},{825,100}},{1,{24,24},{0,125}},{1,{24,24},{25,875}},{1,{24,24},{100,800}},{1,{24,24},{425,900}},{2,{24,24},{150,225}},{1,{24,24},{225,350}},{1,{24,24},{225,675}},{1,{24,24},{325,575}},{1,{24,24},{625,350}},{1,{24,24},{100,350}},{1,{24,24},{325,0}},{1,{24,24},{925,900}},{1,{24,24},{575,150}},{1,{24,24},{25,325}},{1,{24,24},{125,725}},{1,{24,24},{425,475}},{1,{24,24},{475,425}},{1,{24,24},{275,700}},{1,{24,24},{575,325}},{1,{24,24},{0,500}},{1,{24,24},{700,200}},{1,{24,24},{700,25}},{1,{24,24},{175,700}},{1,{24,24},{750,275}},{1,{24,24},{925,675}},{1,{24,24},{50,825}},{1,{24,24},{25,850}},{1,{24,24},{275,600}},{1,{24,24},{225,550}},{1,{24,24},{500,225}},{2,{24,24},{125,425}},{1,{24,24},{825,225}},{1,{24,24},{275,725}},{2,{24,24},{75,300}},{1,{24,24},{875,0}},{1,{24,24},{75,775}},{1,{24,24},{675,750}},{1,{24,24},{300,550}},{1,{24,24},{150,175}},{1,{24,24},{625,500}},{1,{24,24},{950,975}},{1,{24,24},{675,550}},{1,{24,24},{725,275}},{1,{24,24},{775,75}},{1,{24,24},{475,225}},{1,{24,24},{525,250}},{1,{24,24},{100,725}},{2,{24,24},{350,125}},{1,{24,24},{425,650}},{1,{24,24},{625,200}},{1,{24,24},{725,100}},{1,{24,24},{750,725}},{1,{24,24},{250,450}},{1,{24,24},{225,525}},{1,{24,24},{150,650}},{1,{24,24},{725,0}},{1,{24,24},{125,0}},{1,{24,24},{175,625}},{1,{24,24},{225,575}},{1,{24,24},{375,375}},{1,{24,24},{0,725}},{1,{24,24},{700,500}},{1,{24,24},{600,200}},{1,{24,24},{575,550}},{1,{24,24},{700,550}},{1,{24,24},{600,50}},{1,{24,24},{825,475}},{1,{24,24},{525,0}},{1,{24,24},{575,525}},{1,{24,24},{400,375}},{1,{24,24},{425,350}},{1,{24,24},{200,575}},{1,{24,24},{625,150}},{1,{24,24},{350,375}},{1,{24,24},{675,100}},{1,{24,24},{700,75}},{1,{24,24},{125,225}},{1,{24,24},{750,25}},{1,{24,24},{525,850}},{1,{24,24},{50,700}},{1,{24,24},{25,125}},{1,{24,24},{550,75}},{1,{24,24},{775,125}},{1,{24,24},{750,225}},{1,{24,24},{250,500}},{1,{24,24},{250,550}},{1,{24,24},{250,175}},{1,{24,24},{375,550}},{1,{24,24},{25,700}},{1,{24,24},{125,600}},{1,{24,24},{75,75}},{1,{24,24},{375,450}},{1,{24,24},{425,300}},{1,{24,24},{75,725}},{1,{24,24},{200,250}},{1,{24,24},{350,350}},{1,{24,24},{25,650}},{1,{24,24},{500,0}},{1,{24,24},{25,925}},{1,{24,24},{500,175}},{1,{24,24},{575,800}},{1,{24,24},{650,550}},{1,{24,24},{175,925}},{1,{24,24},{425,225}},{1,{24,24},{125,375}},{1,{24,24},{550,750}},{1,{24,24},{750,825}},{1,{24,24},{550,100}},{2,{24,24},{350,0}},{1,{24,24},{125,500}},{1,{24,24},{50,550}},{1,{24,24},{975,975}},{1,{24,24},{425,200}},{1,{24,24},{450,175}},{1,{24,24},{625,0}},{1,{24,24},{350,275}},{1,{24,24},{825,350}},{2,{24,24},{325,50}},{1,{24,24},{75,175}},{1,{24,24},{100,675}},{1,{24,24},{100,475}},{1,{24,24},{50,225}},{1,{24,24},{525,550}},{1,{24,24},{600,675}},{1,{24,24},{375,50}},{1,{24,24},{425,675}},{1,{24,24},{500,50}},{2,{24,24},{75,150}},{1,{24,24},{325,200}},{1,{24,24},{600,175}},{1,{24,24},{150,350}},{1,{24,24},{400,100}},{1,{24,24},{0,475}},{1,{24,24},{425,625}},{1,{24,24},{900,225}},{1,{24,24},{475,800}},{1,{24,24},{200,175}},{2,{24,24},{200,250}},{1,{24,24},{225,75}},{1,{24,24},{150,75}}}}}
local iconIndices: { string } = icons[1]
local idIndices: { string } = icons[2]
local iconRegistry: { [number]: { number | { number } } } = icons[3]

local Lucide = { Icons = iconIndices }
function Lucide.GetAsset(name: string)
    local index = table.find(iconIndices, name)
    if not index then return nil end
    local data = iconRegistry[48][index]
    if not data then return nil end
    return { IconName = name, Url = idIndices[data[1]], ImageRectSize = Vector2.new(data[2][1], data[2][2]), ImageRectOffset = Vector2.new(data[3][1], data[3][2]) }
end
return Lucide

end)()
Library:SetIconModule(offlineIcons)

--// Lib Functions \\--
Library.Cursor = {}

function Library.Cursor:ResetCross()
    for _, Inner in InnerCross do
        Library.Registry[Inner].BackgroundColor3 = "WhiteColor"
        Inner.BackgroundColor3 = Library.Scheme.WhiteColor
    end
end

function Library.Cursor:ResetIcon()
    CursorCross.Visible = true
    CursorCustomImage.Visible = false
    CursorCustomImage.Size = UDim2.fromOffset(20, 20)
    SetIconProperties(CursorCustomImage, { ImageColor3 = Color3.new(1, 1, 1) })
end

function Library.Cursor:ResetCursor()
    Library.Cursor:ResetCross()
    Library.Cursor:ResetIcon()
end

function Library.Cursor:ChangeCrossColor(Color: Color3)
    assert(typeof(Color) == "Color3", "Color3 expected.")
    for _, Inner in InnerCross do
        Inner.BackgroundColor3 = Color
        Library.Registry[Inner].BackgroundColor3 = nil
    end
end

function Library.Cursor:ChangeIcon(ImageId: string)
    if not ImageId or ImageId == "" then
        Library.Cursor:ResetIcon()
        return
    end

    local Icon = Library:GetCustomIcon(ImageId)
    assert(Icon, "Image must be a valid Roblox asset or a valid URL or a valid lucide icon.")

    CursorCross.Visible = false
    CursorCustomImage = Library:ApplyIcon(CursorCustomImage, Icon)
    CursorCustomImage.Visible = true
end

function Library.Cursor:ChangeIconColor(Color: Color3)
    assert(typeof(Color) == "Color3", "Color3 expected.")
    SetIconProperties(CursorCustomImage, { ImageColor3 = Color })
end

function Library.Cursor:ChangeIconSize(Size: UDim2)
    assert(typeof(Size) == "UDim2", "UDim2 expected.")
    CursorCustomImage.Size = Size
end

--// DEPRECATED
function Library:ChangeCursorCrossColor(Color: Color3)
    Library.Cursor:ChangeCrossColor(Color)
end

--// DEPRECATED
function Library:ResetCursorCross()
    Library.Cursor:ResetCross()
end

--// DEPRECATED
function Library:ChangeCursorIcon(ImageId: string)
    Library.Cursor:ChangeIcon(ImageId)
end

--// DEPRECATED
function Library:ChangeCursorIconColor(Color: Color3)
    Library.Cursor:ChangeIconColor(Color)
end

--// DEPRECATED
function Library:ChangeCursorIconSize(Size: UDim2)
    Library.Cursor:ChangeIconSize(Size)
end

--// DEPRECATED
function Library:ResetCursorIcon()
    Library.Cursor:ResetIcon()
end

--// Colors \\--
function Library:GetBetterColor(Color: Color3, Add: number): Color3
    Add = Add * (Library.IsLightTheme and -4 or 2)
    return Color3.fromRGB(
        math.clamp(Color.R * 255 + Add, 0, 255),
        math.clamp(Color.G * 255 + Add, 0, 255),
        math.clamp(Color.B * 255 + Add, 0, 255)
    )
end

function Library:GetLighterColor(Color: Color3): Color3
    local H, S, V = Color:ToHSV()
    return Color3.fromHSV(H, math.max(0, S - 0.1), math.min(1, V + 0.1))
end

function Library:GetDarkerColor(Color: Color3): Color3
    local H, S, V = Color:ToHSV()
    return Color3.fromHSV(H, S, V / 2)
end

function Library:GetKeyString(KeyCode: Enum.KeyCode)
    if KeyCode.EnumType == Enum.KeyCode and KeyCode.Value > 33 and KeyCode.Value < 127 then
        return string.char(KeyCode.Value)
    end

    return KeyCode.Name
end

function Library:GetTextBounds(Text: string, Font: Font, Size: number, Width: number?): (number, number)
    local Scale = Library.DPIScale
    local Params = Instance.new("GetTextBoundsParams")
    Params.Text = Text
    Params.RichText = true
    Params.Font = Font
    Params.Size = Size * Scale
    if Width then
        Params.Width = Width * Scale
    else
        Params.Width = workspace.CurrentCamera.ViewportSize.X - 32
    end

    local Bounds = TextService:GetTextBoundsAsync(Params)
    return math.ceil(Bounds.X / Scale), math.ceil(Bounds.Y / Scale)
end

function Library:MouseIsOverFrame(Frame: GuiObject, Mouse: Vector2): boolean
    local AbsPos, AbsSize = Frame.AbsolutePosition, Frame.AbsoluteSize
    return Mouse.X >= AbsPos.X
        and Mouse.X <= AbsPos.X + AbsSize.X
        and Mouse.Y >= AbsPos.Y
        and Mouse.Y <= AbsPos.Y + AbsSize.Y
end

function Library:IsInsideFrame(ParentFrame: GuiObject, Frame: GuiObject)
    local GuiPos = Frame.AbsolutePosition
    local GuiSize = Frame.AbsoluteSize

    local FramePos = ParentFrame.AbsolutePosition
    local FrameSize = ParentFrame.AbsoluteSize

    return GuiPos.X >= FramePos.X
        and GuiPos.X + GuiSize.X <= FramePos.X + FrameSize.X
        and GuiPos.Y >= FramePos.Y
        and GuiPos.Y + GuiSize.Y <= FramePos.Y + FrameSize.Y
end

function Library:SafeCallback(Func: (...any) -> ...any, ...: any)
    if not (Func and typeof(Func) == "function") then
        return
    end

    local Result = table.pack(xpcall(Func, function(Error)
        task.defer(error, debug.traceback(Error, 2))
        if Library.NotifyOnError and Library.Notify then
            Library:Notify(Error)
        end

        return Error
    end, ...))

    if not Result[1] then
        return nil
    end

    return table.unpack(Result, 2, Result.n)
end

function GetOverlappingDraggable(UI: GuiObject, TargetPos: Vector2?)
    local Pos1 = TargetPos or UI.AbsolutePosition
    local Size1 = UI.AbsoluteSize

    for _, Other in ipairs(Library.DraggableElements) do
        if Other == UI or not Other.Visible or not Other.Parent then
            continue
        end

        local Pos2 = Other.AbsolutePosition
        local Size2 = Other.AbsoluteSize

        if Pos1.X < Pos2.X + Size2.X and
            Pos1.X + Size1.X > Pos2.X and
            Pos1.Y < Pos2.Y + Size2.Y and
            Pos1.Y + Size1.Y > Pos2.Y then
            return Other
        end
    end

    return nil
end

function GetNonOverlappingPosition(UI: GuiObject, StartPos: UDim2?)
    local ScreenSize = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)) - Vector2.new(100, 100)
    local Start = StartPos and Vector2.new(StartPos.X.Offset, StartPos.Y.Offset) or Vector2.new(6, 6)
    local Padding = 6

    local CurrentX = Start.X
    local CurrentY = Start.Y

    local Size = UI.AbsoluteSize
    if Size.X == 0 and Size.Y == 0 then
        RunService.RenderStepped:Wait()
        Size = UI.AbsoluteSize
    end

    if Size.X == 0 then Size = Vector2.new(150, 40) end

    local MaxXInColumn = Size.X

    while true do
        local Obstacle = GetOverlappingDraggable(UI, Vector2.new(CurrentX, CurrentY))
        if not Obstacle then
            break
        end

        if Obstacle.AbsoluteSize.X > MaxXInColumn then
            MaxXInColumn = Obstacle.AbsoluteSize.X
        end

        local NextY = Obstacle.AbsolutePosition.Y + Obstacle.AbsoluteSize.Y + Padding
        if NextY + Size.Y > ScreenSize.Y - Padding then
            local NextX = CurrentX + MaxXInColumn + Padding

            if NextX + Size.X > ScreenSize.X - Padding then
                break
            end

            CurrentY = Start.Y
            CurrentX = NextX
            MaxXInColumn = Size.X
        else
            CurrentY = NextY
        end
    end

    return UDim2.fromOffset(CurrentX, CurrentY)
end

function PositionDraggable(UI: GuiObject, StartPos: UDim2?)
    UI.Position = GetNonOverlappingPosition(UI, StartPos)
end

--// Window Snapping \\--
local function GetCoreGuiInset(): (Vector2, Vector2)
    local Success, TopLeft, BottomRight = pcall(function()
        return GuiService:GetGuiInset()
    end)

    if Success and TopLeft and BottomRight then
        return TopLeft, BottomRight
    end

    return Vector2.zero, Vector2.zero
end

local function GetSnapEdges(ElemSize: Vector2, ViewportSize: Vector2, Margin: number, AvoidCoreGui: boolean)
    local SafeMin, SafeMax = Vector2.zero, ViewportSize

    if AvoidCoreGui then
        local TopLeftInset, BottomRightInset = GetCoreGuiInset()
        SafeMin = TopLeftInset
        SafeMax = ViewportSize - BottomRightInset
    end

    local TargetsX = {
        LeftEdge = SafeMin.X + Margin,
        Center = SafeMin.X + (SafeMax.X - SafeMin.X - ElemSize.X) / 2,
        RightEdge = SafeMax.X - ElemSize.X - Margin,
    }
    local TargetsY = {
        TopEdge = SafeMin.Y + Margin,
        Center = SafeMin.Y + (SafeMax.Y - SafeMin.Y - ElemSize.Y) / 2,
        BottomEdge = SafeMax.Y - ElemSize.Y - Margin,
    }

    return TargetsX, TargetsY
end

local function GetClosestSnapTarget(Value: number, Targets: { [string]: number }, Distance: number): (number?, string?)
    local ClosestName, ClosestValue, ClosestDist = nil, nil, Distance

    for Name, Target in Targets do
        local Dist = math.abs(Value - Target)
        if Dist <= ClosestDist then
            ClosestDist = Dist
            ClosestName = Name
            ClosestValue = Target
        end
    end

    return ClosestValue, ClosestName
end

local function GetSnapGuideOffset(Name: string, SnappedValue: number, ElemDimension: number): number
    if Name == "RightEdge" or Name == "BottomEdge" then
        return SnappedValue + ElemDimension
    elseif Name == "Center" then
        return SnappedValue + ElemDimension / 2
    end

    return SnappedValue -- LeftEdge / TopEdge
end

function Library:MakeDraggable(
    UI: GuiObject,
    DragFrame: GuiObject,
    IgnoreToggled: boolean?,
    IsMainWindow: boolean?,
    SnapConfig: { Enabled: boolean, Distance: number?, Margin: number?, AvoidCoreGui: boolean? }?
)
    local StartPos
    local FramePos
    local Dragging = false
    local DragInput
    local Changed
    local InputBegan
    local InputChanged

    local SnapGuideX, SnapGuideY

    local function GetSnapGuides()
        if not SnapGuideX then
            SnapGuideX = New("Frame", {
                BackgroundColor3 = "AccentColor",
                BackgroundTransparency = 0.25,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0),
                Size = UDim2.new(0, 2, 1, 0),
                Visible = false,
                ZIndex = 10000,
                Parent = ScreenGui,
            })
        end

        if not SnapGuideY then
            SnapGuideY = New("Frame", {
                BackgroundColor3 = "AccentColor",
                BackgroundTransparency = 0.25,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.new(1, 0, 0, 2),
                Visible = false,
                ZIndex = 10000,
                Parent = ScreenGui,
            })
        end

        return SnapGuideX, SnapGuideY
    end

    local function HideSnapGuides()
        if SnapGuideX then
            SnapGuideX.Visible = false
        end
        if SnapGuideY then
            SnapGuideY.Visible = false
        end
    end

    InputBegan = DragFrame.InputBegan:Connect(function(Input: InputObject)
        if not IsClickInput(Input) or IsMainWindow and Library.CantDragForced then
            return
        end

        StartPos = Input.Position
        FramePos = UI.Position
        Dragging = true
        DragInput = Input

        Changed = Input.Changed:Connect(function()
            if Input.UserInputState ~= Enum.UserInputState.End and Input.UserInputState ~= Enum.UserInputState.Cancel then
                return
            end

            Dragging = false
            DragInput = nil
            HideSnapGuides()

            if Changed and Changed.Connected then
                Changed:Disconnect()
                Changed = nil
            end
        end)
    end)

    InputChanged = UserInputService.InputChanged:Connect(function(Input: InputObject)
        if
            (not IgnoreToggled and not Library.Toggled)
            or (IsMainWindow and Library.CantDragForced)
            or not (ScreenGui and ScreenGui.Parent)
        then
            Dragging = false
            HideSnapGuides()

            if Changed and Changed.Connected then
                Changed:Disconnect()
                Changed = nil
            end

            return
        end

        if Dragging and IsHoverInput(Input)
            and (not DragInput or DragInput.UserInputType ~= Enum.UserInputType.Touch or Input == DragInput) then
            local Delta = Input.Position - StartPos
            local NewX = FramePos.X.Offset + Delta.X
            local NewY = FramePos.Y.Offset + Delta.Y

            if SnapConfig and SnapConfig.Enabled and not (Library.IsMobile or (UserInputService.TouchEnabled and not UserInputService.MouseEnabled)) then
                local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)
                local Distance = SnapConfig.Distance or 28
                local Margin = SnapConfig.Margin or 8

                local AbsX = FramePos.X.Scale * ViewportSize.X + NewX
                local AbsY = FramePos.Y.Scale * ViewportSize.Y + NewY

                local ElemSize = UI.AbsoluteSize
                local TargetsX, TargetsY = GetSnapEdges(ElemSize, ViewportSize, Margin, SnapConfig.AvoidCoreGui ~= false)
                local SnappedX, SnappedXName = GetClosestSnapTarget(AbsX, TargetsX, Distance)
                local SnappedY, SnappedYName = GetClosestSnapTarget(AbsY, TargetsY, Distance)

                if SnappedX then
                    NewX = SnappedX - FramePos.X.Scale * ViewportSize.X
                end
                if SnappedY then
                    NewY = SnappedY - FramePos.Y.Scale * ViewportSize.Y
                end

                local GuideX, GuideY = GetSnapGuides()
                GuideX.Visible = SnappedX ~= nil
                if SnappedX then
                    GuideX.Position = UDim2.fromOffset(GetSnapGuideOffset(SnappedXName, SnappedX, ElemSize.X), 0)
                end

                GuideY.Visible = SnappedY ~= nil
                if SnappedY then
                    GuideY.Position = UDim2.fromOffset(0, GetSnapGuideOffset(SnappedYName, SnappedY, ElemSize.Y))
                end
            end

            UI.Position = UDim2.new(FramePos.X.Scale, NewX, FramePos.Y.Scale, NewY)
        end
    end)

    Library:GiveSignal(InputChanged)
    Library:GiveSignal(InputBegan)

    UI.Destroying:Once(function()
        if InputChanged and InputChanged.Connected then
            InputChanged:Disconnect()
        end

        if InputBegan and InputBegan.Connected then
            InputBegan:Disconnect()
        end

        if Changed and Changed.Connected then
            Changed:Disconnect()
        end

        if SnapGuideX then
            SnapGuideX:Destroy()
        end
        if SnapGuideY then
            SnapGuideY:Destroy()
        end

        local IdxChanged = table.find(Library.Signals, InputChanged)
        if IdxChanged then
            table.remove(Library.Signals, IdxChanged)
        end

        local IdxBegan = table.find(Library.Signals, InputBegan)
        if IdxBegan then
            table.remove(Library.Signals, IdxBegan)
        end
    end)
end

function Library:MakeResizable(UI: GuiObject, DragFrame: GuiObject, Callback: () -> ()?)
    local StartPos
    local FrameSize
    local Dragging = false
    local Changed
    local InputBegan
    local InputChanged

    InputBegan = DragFrame.InputBegan:Connect(function(Input: InputObject)
        if not IsClickInput(Input) then
            return
        end

        StartPos = Input.Position
        FrameSize = UI.Size
        Dragging = true

        Changed = Input.Changed:Connect(function()
            if Input.UserInputState ~= Enum.UserInputState.End then
                return
            end

            Dragging = false
            if Changed and Changed.Connected then
                Changed:Disconnect()
                Changed = nil
            end
        end)
    end)

    InputChanged = UserInputService.InputChanged:Connect(function(Input: InputObject)
        if not UI.Visible or not (ScreenGui and ScreenGui.Parent) then
            Dragging = false
            if Changed and Changed.Connected then
                Changed:Disconnect()
                Changed = nil
            end

            return
        end

        if Dragging and IsHoverInput(Input) then
            local Delta = Input.Position - StartPos
            UI.Size = UDim2.new(
                FrameSize.X.Scale,
                math.clamp(FrameSize.X.Offset + Delta.X, Library.MinSize.X, math.huge),
                FrameSize.Y.Scale,
                math.clamp(FrameSize.Y.Offset + Delta.Y, Library.MinSize.Y, math.huge)
            )
            if Callback then
                Library:SafeCallback(Callback)
            end
        end
    end)

    Library:GiveSignal(InputChanged)
    Library:GiveSignal(InputBegan)

    UI.Destroying:Once(function()
        if InputChanged and InputChanged.Connected then
            InputChanged:Disconnect()
        end

        if InputBegan and InputBegan.Connected then
            InputBegan:Disconnect()
        end

        if Changed and Changed.Connected then
            Changed:Disconnect()
        end

        local IdxChanged = table.find(Library.Signals, InputChanged)
        if IdxChanged then
            table.remove(Library.Signals, IdxChanged)
        end

        local IdxBegan = table.find(Library.Signals, InputBegan)
        if IdxBegan then
            table.remove(Library.Signals, IdxBegan)
        end
    end)
end

function Library:MakeCover(Holder: GuiObject, Place: string)
    local Pos = Places[Place] or { 0, 0 }
    local Size = Sizes[Place] or { 1, 0.5 }

    local Cover = New("Frame", {
        AnchorPoint = Vector2.new(Pos[1], Pos[2]),
        BackgroundColor3 = Holder.BackgroundColor3,
        Position = UDim2.fromScale(Pos[1], Pos[2]),
        Size = UDim2.fromScale(Size[1], Size[2]),
        Parent = Holder,
    })

    return Cover
end

function Library:MakeLine(Frame: GuiObject, Info)
    local Line = New("Frame", {
        AnchorPoint = Info.AnchorPoint or Vector2.zero,
        BackgroundColor3 = "OutlineColor",
        LayoutOrder = Info.LayoutOrder or 0,
        Position = Info.Position,
        Size = Info.Size,
        ZIndex = Info.ZIndex or Frame.ZIndex,
        Parent = Frame,
    })

    return Line
end

function Library:AddOutline(Frame: GuiObject)
    local OutlineStroke = New("UIStroke", {
        Color = "OutlineColor",
        Thickness = 1,
        ZIndex = 2,
        Parent = Frame,
    })
    local ShadowStroke = New("UIStroke", {
        Color = "DarkColor",
        Thickness = 1.5,
        ZIndex = 1,
        Parent = Frame,
    })
    return OutlineStroke, ShadowStroke
end

function Library:AddBlank(Frame: GuiObject, Size: UDim2)
    return New("Frame", {
        BackgroundTransparency = 1,
        Size = Size or UDim2.fromScale(0, 0),
        Parent = Frame,
    })
end

--// Animations \\--
local ActiveTabTweens = setmetatable({}, { __mode = "k" })

function Library:PlayTabAnimation(Tab, Showing: boolean, OnComplete: (() -> ())?, PreviousTab: any?)
    if type(Tab) ~= "table" or not Tab.Container then
        if OnComplete then
            OnComplete()
        end

        return
    end

    local TabContainer = Tab.Container :: Frame
    local Existing = ActiveTabTweens[TabContainer]
    if Existing then
        StopTween(Existing, true)
        ActiveTabTweens[TabContainer] = nil
    end

    local BaseZIndex = TabContainer.ZIndex
    if not (Library.Animations and Library.Animations.TabSwitch) then
        TabContainer.Visible = Showing
        TabContainer.Position = UDim2.fromScale(0, 0)
        TabContainer.ZIndex = BaseZIndex

        if OnComplete then
            OnComplete()
        end

        return
    end

    if Showing then
        local TweenInfo = Library.TabTransitionInfo or TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local Offset = Library.TabSwipeOffset or 26
        local SwipeFrom = string.lower(Library.TabSwipeFrom or "bottom")
        local StartPosition
        local StartingPositions = {
            Left = UDim2.fromOffset(-Offset, 0),
            Right = UDim2.fromOffset(Offset, 0),
            Top = UDim2.fromOffset(0, -Offset),
            Bottom = UDim2.fromOffset(0, Offset),
        }

        PreviousTab = PreviousTab or Library.PreviousTab
        if SwipeFrom == "auto" and PreviousTab then
            local CurrentOrder = Tab.Button.LayoutOrder
            local PreviousOrder = PreviousTab.Button.LayoutOrder
            if CurrentOrder and PreviousOrder and Tab.IsSubTab then
                StartPosition = CurrentOrder > PreviousOrder and StartingPositions.Right or StartingPositions.Left
            elseif CurrentOrder and PreviousOrder then -- this may be unnecessary but oh well
                StartPosition = CurrentOrder > PreviousOrder and StartingPositions.Top or StartingPositions.Bottom -- bigger order means its under the current button
            else
                StartPosition = StartingPositions.Bottom
            end
        elseif SwipeFrom == "left" then
            StartPosition = StartingPositions.Left
        elseif SwipeFrom == "top" then
            StartPosition = StartingPositions.Top
        elseif SwipeFrom == "right" then
            StartPosition = StartingPositions.Right
        else -- bottom (Default)
            StartPosition = StartingPositions.Bottom
        end

        TabContainer.ZIndex = BaseZIndex + 1
        TabContainer.Position = StartPosition
        TabContainer.Visible = true

        local Tween = TweenService:Create(TabContainer, TweenInfo, {
            Position = UDim2.fromScale(0, 0)
        })

        ActiveTabTweens[TabContainer] = Tween
        Tween:Play()

        local Connection; Connection = Tween.Completed:Connect(function(PlaybackState)
            if Connection then
                Connection:Disconnect()
            end

            if ActiveTabTweens[TabContainer] == Tween then
                ActiveTabTweens[TabContainer] = nil
            end

            if PlaybackState == Enum.PlaybackState.Cancelled then
                return
            end

            TabContainer.ZIndex = BaseZIndex
            if OnComplete then
                OnComplete()
            end
        end)
    else
        TabContainer.Visible = false
        TabContainer.Position = UDim2.fromScale(0, 0)
        TabContainer.ZIndex = BaseZIndex

        if OnComplete then
            OnComplete()
        end
    end
end

--// Pop Out \\--
function Library:MakeBoxPopOut(Box: any, Options: {
    Enabled: boolean?,
    Header: GuiObject?,
    Children: (() -> { GuiObject })?,
    Before: (() -> ())?,
    After: (() -> ())?,
    MaxPopOutHeight: number?,
    PopOutWidth: number?,
})
    Box.PoppedOut = false
    Box.PopOutEnabled = Options.Enabled ~= false
    Box.PopOutFloat = nil
    Box.PopOutPlaceholder = nil
    Box.PopOutMaxHeight = if typeof(Options.MaxPopOutHeight) == "number" then Options.MaxPopOutHeight else nil
    Box.PopOutWidth = if typeof(Options.PopOutWidth) == "number" then Options.PopOutWidth else nil

    if not Box.PopOutEnabled then
        function Box:SetPoppedOut(_Value: boolean, _SetPoppedOut: UDim2) end
        function Box:TogglePoppedOut() end
        function Box:RefreshPopOutPlaceholder() end
        function Box:SetMaxPopOutHeight(_Height: number?) end
        function Box:SetPopOutWidth(_Width: number?) end
        return
    end

    local BoxHolder = Box.BoxHolder
    local Holder = Box.Holder
    local Header = Options.Header

    local Placeholder
    local PlaceholderHeader
    local Float
    local FloatScale

    local HandledChildren: { GuiObject } = {}
    local OriginalParents: { [GuiObject]: Instance? } = {}
    local OriginalLayoutOrders: { [GuiObject]: number } = {}

    local DragState: "Idle" | "Holding" | "Dragging" = "Idle"
    local DragInput: InputObject?
    local PressMouse: Vector2?

    local DragStartPos: UDim2?
    local DragChanged: RBXScriptConnection?
    local DragDidMove = false

    --// UI Handler
    local function GetPopOutWidth(): number
        if typeof(Box.PopOutWidth) == "number" then
            return math.max(50, math.floor(Box.PopOutWidth + 0.5))
        end

        if typeof(Box.PopOutDockedWidth) == "number" then
            return math.max(50, math.floor(Box.PopOutDockedWidth + 0.5))
        end

        local Width = Holder.AbsoluteSize.X / Library.DPIScale
        if Width < 50 then
            Width = 200
        end

        return math.max(50, math.floor(Width + 0.5))
    end

    local function ApplyPopOutWidth()
        if not (Box.PoppedOut and Float) then
            return
        end

        Float.Size = UDim2.fromOffset(GetPopOutWidth(), Float.Size.Y.Offset)
        if Box.Resize then
            Box:Resize()
        end
    end

    local function RaiseFloat()
        if not Float or not Floats then
            return
        end

        local MaxZ = Float.ZIndex
        for _, Child in Floats:GetChildren() do
            if Child:IsA("GuiObject") and Child ~= Float then
                MaxZ = math.max(MaxZ, Child.ZIndex)
            end
        end

        Float.ZIndex = MaxZ + 1
        if Float.Parent == Floats then
            Float.Parent = Overlay
        end
        Float.Parent = Floats
    end

    local function CreatePlaceholder()
        local Frame = New("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = "BackgroundColor",
            BackgroundTransparency = 0.12,
            ClipsDescendants = true,
            Size = UDim2.new(1, 0, 0, 0),
            Parent = BoxHolder,
        })
        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, Library.CornerRadius),
                Parent = Frame,
            })
        )
        Library:AddOutline(Frame)

        PlaceholderHeader = Header:Clone()
        PlaceholderHeader.Parent = Frame
        RegisterPopOutClone(Header, PlaceholderHeader)
        DimPopOutClone(PlaceholderHeader)

        if PopOutIcon then
            local PlaceholderDockIcon = Library:CreateIcon(PopOutIcon, {
                AnchorPoint = Vector2.new(1, 0.5),
                ImageColor3 = "WhiteColor",
                Position = UDim2.new(1, -8, 0.5, 0),
                Size = UDim2.fromOffset(22, 22),
                ZIndex = PlaceholderHeader.ZIndex + 1,
                Parent = Frame,
            }, true)
            PlaceholderDockIcon.MouseButton1Click:Connect(function()
                Box:SetPoppedOut(false)
            end)
        end

        return Frame
    end

    function Box:RefreshPopOutPlaceholder()
        if not Box.PoppedOut or not Placeholder or not Header then
            return
        end

        if PlaceholderHeader then
            PlaceholderHeader:Destroy()
            PlaceholderHeader = nil
        end

        PlaceholderHeader = Header:Clone()
        PlaceholderHeader.Parent = Placeholder
        RegisterPopOutClone(Header, PlaceholderHeader)
        DimPopOutClone(PlaceholderHeader)
    end

    function Box:SetPoppedOut(Value: boolean, FloatPosition: UDim2?)
        if not Box.PopOutEnabled or Box.Destroyed then
            return
        end

        Value = Value == true
        if Box.PoppedOut == Value then
            if Value and FloatPosition and Float then
                Float.Position = FloatPosition
            end
            return
        end

        if Value then
            if Options.Before then
                Options.Before()
            end

            local BoxChildren = if Options.Children then Options.Children() else { Holder }
            HandledChildren = {}

            table.clear(OriginalParents)
            table.clear(OriginalLayoutOrders)

            for _, Child in BoxChildren do
                if not Child or not Child.Parent then
                    continue
                end

                table.insert(HandledChildren, Child)
                OriginalParents[Child] = Child.Parent
                OriginalLayoutOrders[Child] = Child.LayoutOrder
            end

            if #HandledChildren == 0 then
                return
            end

            local DockedWidth = Holder.AbsoluteSize.X / Library.DPIScale
            if DockedWidth < 50 then
                DockedWidth = 200
            end
            Box.PopOutDockedWidth = math.max(50, math.floor(DockedWidth + 0.5))

            local Width = GetPopOutWidth()

            local AbsolutePosition = Holder.AbsolutePosition
            Placeholder = CreatePlaceholder()
            Box.PopOutPlaceholder = Placeholder

            Float = New("Frame", {
                Active = true,
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Position = FloatPosition or UDim2.fromOffset(
                    AbsolutePosition.X / Library.DPIScale,
                    AbsolutePosition.Y / Library.DPIScale
                ),
                Size = UDim2.fromOffset(Width, 0),
                ZIndex = 1,
                Parent = Floats,
            })
            FloatScale = New("UIScale", {
                Parent = Float,
            })
            table.insert(Library.Scales, FloatScale)
            FloatScale.Scale = Library.DPIScale - (tonumber(Library.ScalesOffset[FloatScale]) or 0)

            New("UIListLayout", {
                Padding = UDim.new(0, 6),
                Parent = Float,
            })

            for _, Child in HandledChildren do
                Child.Parent = Float
            end

            if not table.find(Library.DraggableElements, Float) then
                table.insert(Library.DraggableElements, Float)
            end

            Box.PopOutFloat = Float
            Box.PoppedOut = true
            SyncPopOutVisibility(Box)
            RaiseFloat()

            Float:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
                Box:Resize()
            end)

            if Options.After then
                Options.After()
            end

            return
        end

        if Float then
            local DraggableIndex = table.find(Library.DraggableElements, Float)
            if DraggableIndex then
                table.remove(Library.DraggableElements, DraggableIndex)
            end
        end

        if FloatScale then
            local ScaleIndex = table.find(Library.Scales, FloatScale)
            if ScaleIndex then
                table.remove(Library.Scales, ScaleIndex)
            end

            FloatScale = nil
        end

        for _, Child in HandledChildren do
            if not Child or not Child.Parent then
                continue
            end

            Child.Parent = OriginalParents[Child] or BoxHolder
            Child.LayoutOrder = OriginalLayoutOrders[Child] or 0
        end

        if Placeholder then
            Placeholder:Destroy()
            Placeholder = nil
        end
        
        PlaceholderHeader = nil

        if Float then
            Float:Destroy()
            Float = nil
        end

        Box.PopOutFloat = nil
        Box.PopOutPlaceholder = nil
        Box.PopOutDockedWidth = nil
        Box.PoppedOut = false

        table.clear(HandledChildren)
        table.clear(OriginalParents)
        table.clear(OriginalLayoutOrders)

        if Options.After then
            Options.After()
        end
    end

    function Box:TogglePoppedOut()
        Box:SetPoppedOut(not Box.PoppedOut)
    end

    function Box:SetMaxPopOutHeight(Height: number?)
        if Height ~= nil then
            assert(typeof(Height) == "number", "Height must be a number or nil")
            assert(Height >= 0, "Height must be higher than 0")
        end

        Box.PopOutMaxHeight = Height
        if Box.PoppedOut and Box.Resize then
            Box:Resize()
        end
    end

    function Box:SetPopOutWidth(Width: number?)
        if Width ~= nil then
            assert(typeof(Width) == "number", "Width must be a number or nil")
            assert(Width >= 0, "Width must be higher than 0")
        end

        Box.PopOutWidth = Width
        ApplyPopOutWidth()
    end

    --// Drag Handler
    local function StopDrag()
        if DragState == "Idle" then
            return
        end

        local WasDragging = DragState == "Dragging"
        local DidMove = DragDidMove
        DragState = "Idle"
        DragInput = nil
        PressMouse = nil
        DragStartPos = nil
        DragDidMove = false

        if DragChanged and DragChanged.Connected then
            DragChanged:Disconnect()
            DragChanged = nil
        end

        if not WasDragging or not Box.PoppedOut or not Float then
            return
        end

        local FloatCenter = Float.AbsolutePosition + (Float.AbsoluteSize * 0.5)
        local NearPlaceholder = false
        if Library.Toggled and Placeholder and Placeholder.Parent then
            local PlaceholderCenter = Placeholder.AbsolutePosition + (Placeholder.AbsoluteSize * 0.5)
            NearPlaceholder = (FloatCenter - PlaceholderCenter).Magnitude <= Library.PopOutSnapDistance
        end

        if NearPlaceholder or (DidMove and not IsScreenPointOutsideMain(FloatCenter)) then
            Box:SetPoppedOut(false)
        end
    end

    local function BeginDrag(Input: InputObject)
        if DragState ~= "Idle" or Box.Destroyed or not (ScreenGui and ScreenGui.Parent) then
            return
        end

        local Point = Vector2.new(Input.Position.X, Input.Position.Y)
        local Top = GetTopFloatAt(Point)
        if Box.PoppedOut then
            if not Float or Top ~= Float then
                return
            end
        elseif Top ~= nil and not Header:IsDescendantOf(Top) then
            return
        end

        DragState = "Holding"
        DragInput = Input
        PressMouse = Vector2.new(Input.Position.X, Input.Position.Y)
        DragStartPos = nil
        DragDidMove = false

        if Box.PoppedOut and Float then
            RaiseFloat()
        end

        DragChanged = Input.Changed:Connect(function()
            if Input.UserInputState == Enum.UserInputState.End then
                StopDrag()
            end
        end)

        task.delay(Library.PopOutHoldTime, function()
            if (DragState :: any) ~= "Holding" or DragInput ~= Input then
                return
            end

            DragState = "Dragging"
            if Box.PoppedOut and Float then
                RaiseFloat()
                DragStartPos = Float.Position
            end
        end)
    end

    local function UpdateDrag(Input: InputObject)
        if DragState ~= "Dragging" or not PressMouse then
            return
        end
        if not (ScreenGui and ScreenGui.Parent) then
            StopDrag()
            return
        end

        local MousePosition = Vector2.new(Input.Position.X, Input.Position.Y)
        local Delta = MousePosition - PressMouse

        if not Box.PoppedOut then
            if Delta.Magnitude < Library.PopOutDragThreshold then
                return
            end

            Box:SetPoppedOut(true)
            if not Float then
                return
            end

            RaiseFloat()
            DragStartPos = Float.Position
            DragDidMove = true
        elseif Delta.Magnitude >= Library.PopOutDragThreshold then
            DragDidMove = true
        end

        if Float and DragStartPos then
            Float.Position = UDim2.new(
                DragStartPos.X.Scale,
                DragStartPos.X.Offset + Delta.X,
                DragStartPos.Y.Scale,
                DragStartPos.Y.Offset + Delta.Y
            )
        end
    end

    local function BindDragSource(Gui: GuiObject)
        Library:GiveSignal(Gui.InputBegan:Connect(function(Input: InputObject)
            if IsClickInput(Input) then
                BeginDrag(Input)
            end
        end))
    end

    BindDragSource(Header)
    for _, Descendant in Header:QueryDescendants("GuiObject:not(ImageButton)") do
        BindDragSource(Descendant)
    end

    Library:GiveSignal(Header.DescendantAdded:Connect(function(Descendant)
        if Descendant:IsA("GuiObject") and not Descendant:IsA("ImageButton") then
            BindDragSource(Descendant)
        end
    end))

    Library:GiveSignal(UserInputService.InputChanged:Connect(function(Input: InputObject)
        if IsHoverInput(Input) then
            UpdateDrag(Input)
        end
    end))
end

--// Deprecated \\--
function Library:MakeOutline(Frame: GuiObject, Corner: number?, ZIndex: number?)
    local Holder = New("Frame", {
        BackgroundColor3 = "DarkColor",
        Position = UDim2.fromOffset(-2, -2),
        Size = UDim2.new(1, 4, 1, 4),
        ZIndex = ZIndex,
        Parent = Frame,
    })

    local Outline = New("Frame", {
        BackgroundColor3 = "OutlineColor",
        Position = UDim2.fromOffset(1, 1),
        Size = UDim2.new(1, -2, 1, -2),
        ZIndex = ZIndex,
        Parent = Holder,
    })

    if Corner and Corner > 0 then
        New("UICorner", {
            CornerRadius = UDim.new(0, Corner + 1),
            Parent = Holder,
        })
        New("UICorner", {
            CornerRadius = UDim.new(0, Corner),
            Parent = Outline,
        })
    end

    return Holder, Outline
end

function Library:AddDraggableLabel(...)
    local Params = select(1, ...)
    local Text
    local Icon
    local IconPosition = "left"

    if typeof(Params) == "table" then
        Text = Params.Text
        Icon = Params.Icon
        IconPosition = Params.IconPosition or "left"
    elseif typeof(Params) == "string" then
        Text = Params
        Icon = select(2, ...)
        IconPosition = select(3, ...) or "left"
    end

    if typeof(IconPosition) ~= "string" then
        IconPosition = "left"
    end

    IconPosition = string.lower(IconPosition)
    assert(IconPosition == "left" or IconPosition == "right", "Icon Position needs to be either 'left' or 'right'.")

    local DraggableLabel = {
        Connections = {},
        Destroyed = false
    }

    local IconImage
    local Label = New("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundColor3 = "BackgroundColor",
        Size = UDim2.fromOffset(0, 0),
        Position = UDim2.fromOffset(6, 6),
        Text = Text,
        TextSize = 15,
        ZIndex = 1,
        Parent = Floats,
    })

    table.insert(
        Library.Corners,
        New("UICorner", {
            CornerRadius = UDim.new(0, Library.CornerRadius),
            Parent = Label,
        })
    )

    local Padding = New("UIPadding", {
        PaddingBottom = UDim.new(0, 6),
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12),
        PaddingTop = UDim.new(0, 6),
        Parent = Label,
    })
    table.insert(
        Library.Scales,
        New("UIScale", {
            Parent = Label,
        })
    )

    Library:AddOutline(Label)
    Library:MakeDraggable(Label, Label, true)

    function DraggableLabel:SetText(Text: string)
        Label.Text = Text
    end

    function DraggableLabel:SetIcon(NewIcon: string)
        Icon = NewIcon

        local IsNotEmpty = Icon and Trim(tostring(Icon)) ~= ""
        if IsNotEmpty then
            local CustomIcon = Library:GetCustomIcon(Icon)
            assert(CustomIcon, "Icon must be a valid Roblox asset or a valid URL or a valid lucide icon.")

            IconImage = if IconImage then Library:ApplyIcon(IconImage, CustomIcon) else Library:CreateIcon(CustomIcon, {
                ImageColor3 = "FontColor",
                Size = UDim2.fromOffset(16, 16),
                ZIndex = 2,
                Parent = Label,
            })
        end

        if IconImage then IconImage.Visible = IsNotEmpty end
        DraggableLabel:SetIconPosition(IconPosition)
    end

    function DraggableLabel:SetIconPosition(NewPosition: string)
        IconPosition = string.lower(NewPosition)
        assert(IconPosition == "left" or IconPosition == "right", "Icon Position needs to be either 'left' or 'right'.")

        local IsNotEmpty = Icon and Trim(tostring(Icon)) ~= ""
        Padding.PaddingLeft = UDim.new(0, (IsNotEmpty and IconPosition == "left") and 34 or 12)
        Padding.PaddingRight = UDim.new(0, (IsNotEmpty and IconPosition == "right") and 34 or 12)

        if IconImage then
            if IconPosition == "left" then
                IconImage.AnchorPoint = Vector2.new(0, 0.5)
                IconImage.Position = UDim2.new(0, -22, 0.5, 0)
            else
                IconImage.AnchorPoint = Vector2.new(1, 0.5)
                IconImage.Position = UDim2.new(1, 22, 0.5, 0)
            end
        end
    end

    function DraggableLabel:SetVisible(Visible: boolean)
        Label.Visible = Visible
    end

    DraggableLabel:SetIcon(Icon)
    DraggableLabel.Label = Label

    if not table.find(Library.DraggableElements, Label) then
        table.insert(Library.DraggableElements, Label)
    end

    PositionDraggable(Label, Label.Position)

    function DraggableLabel:Destroy()
        DraggableLabel.Destroyed = true

        if DraggableLabel.Connections then
            for _, connection in DraggableLabel.Connections do
                connection:Disconnect()
            end
        end

        local ElemIdx = table.find(Library.DraggableElements, Label)
        if ElemIdx then
            table.remove(Library.DraggableElements, ElemIdx)
        end

        if Label then
            Label:Destroy()
        end
    end

    return DraggableLabel
end

function Library:AddDraggableButton(...)
    local Params = select(1, ...)

    local Text
    local Func
    local ExcludeScaling
    local ExcludeDragging

    if typeof(Params) == "table" then
        Text = Params.Text
        Func = Params.Callback or Params.Func
        ExcludeScaling = Params.ExcludeScaling
        ExcludeDragging = Params.ExcludeDragging
    elseif typeof(Params) == "string" then
        Text = Params
        Func = select(2, ...)
        ExcludeScaling = select(3, ...)
        ExcludeDragging = select(4, ...)
    end

    local DraggableButton = {
        Connections = {},
        Destroyed = false
    }

    local Button = New("TextButton", {
        BackgroundColor3 = "BackgroundColor",
        Position = UDim2.fromOffset(6, 6),
        TextSize = 16,
        ZIndex = 1,
        Parent = Floats,
    })
    table.insert(
        Library.Corners,
        New("UICorner", {
            CornerRadius = UDim.new(0, Library.CornerRadius),
            Parent = Button,
        })
    )
    if not ExcludeScaling then
        table.insert(
            Library.Scales,
            New("UIScale", {
                Parent = Button,
            })
        )
    end
    Library:AddOutline(Button)

    local PressPosition
    Button.InputBegan:Connect(function(Input: InputObject)
        if IsMouseInput(Input) then
            PressPosition = Button.AbsolutePosition
        end
    end)
    Button.Activated:Connect(function()
        if PressPosition and (Button.AbsolutePosition - PressPosition).Magnitude > 10 then
            return
        end

        Library:SafeCallback(Func, DraggableButton)
    end)

    function DraggableButton:SetText(Text: string)
        local X, Y = Library:GetTextBounds(Text, Library.Scheme.Font, 16)

        Button.Text = Text
        Button.Size = UDim2.fromOffset(X * 2, Y * 2)
    end

    if not ExcludeDragging then
        Library:MakeDraggable(Button, Button, true)
    end
    DraggableButton:SetText(Text)
    DraggableButton.Button = Button

    if not table.find(Library.DraggableElements, Button) then
        table.insert(Library.DraggableElements, Button)
    end

    PositionDraggable(Button, Button.Position)

    function DraggableButton:Destroy()
        DraggableButton.Destroyed = true

        if DraggableButton.Connections then
            for _, connection in DraggableButton.Connections do
                connection:Disconnect()
            end
        end

        local ElemIdx = table.find(Library.DraggableElements, Button)
        if ElemIdx then
            table.remove(Library.DraggableElements, ElemIdx)
        end

        if Button then
            Button:Destroy()
        end
    end

    return DraggableButton
end

function Library:AddDraggableMenu(Name: string)
    local Holder = New("Frame", {
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundColor3 = "BackgroundColor",
        Position = UDim2.fromOffset(6, 6),
        Size = UDim2.fromOffset(0, 0),
        ZIndex = 1,
        Parent = Floats,
    })
    table.insert(
        Library.Corners,
        New("UICorner", {
            CornerRadius = UDim.new(0, Library.CornerRadius),
            Parent = Holder,
        })
    )
    table.insert(
        Library.Scales,
        New("UIScale", {
            Parent = Holder,
        })
    )
    Library:AddOutline(Holder)

    local DividerLine = Library:MakeLine(Holder, {
        Position = UDim2.fromOffset(0, 34),
        Size = UDim2.new(1, 0, 0, 1),
    })

    local Label = New("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 34),
        Text = Name,
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Holder,
    })
    local LabelPadding = New("UIPadding", {
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12),
        Parent = Label,
    })

    local Container = New("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 35),
        Size = UDim2.new(1, 0, 1, -35),
        Parent = Holder,
    })
    New("UIListLayout", {
        Padding = UDim.new(0, 7),
        Parent = Container,
    })
    New("UIPadding", {
        PaddingBottom = UDim.new(0, 7),
        PaddingLeft = UDim.new(0, 7),
        PaddingRight = UDim.new(0, 7),
        PaddingTop = UDim.new(0, 7),
        Parent = Container,
    })

    Library:MakeDraggable(Holder, Label, true)

    if not table.find(Library.DraggableElements, Holder) then
        table.insert(Library.DraggableElements, Holder)
    end

    PositionDraggable(Holder, Holder.Position)

    return Holder, Container, Label, DividerLine, LabelPadding
end

function Library:AddDraggableImageButton(...)
    local Params = select(1, ...)

    local Icon
    local IconSize
    local Func
    local ExcludeScaling
    local ExcludeDragging

    if typeof(Params) == "table" then
        Icon = Params.Icon
        IconSize = Params.IconSize or 24
        Func = Params.Callback or Params.Func
        ExcludeScaling = Params.ExcludeScaling
        ExcludeDragging = Params.ExcludeDragging
    elseif typeof(Params) == "string" or typeof(Params) == "number" then
        Icon = Params
        IconSize = select(2, ...)
        Func = select(3, ...)
        ExcludeScaling = select(4, ...)
        ExcludeDragging = select(5, ...)
    end

    local DraggableImageButton = {}

    local Button = New("TextButton", {
        BackgroundColor3 = "BackgroundColor",
        Position = UDim2.fromOffset(6, 6),
        Size = UDim2.fromOffset(IconSize + 12, IconSize + 12),
        Text = "",
        ZIndex = 1,
        Parent = Floats,
    })

    local IconImage = Library:CreateIcon(nil, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(IconSize, IconSize),
        ImageColor3 = "FontColor",
        ZIndex = 2,
        Parent = Button,
    })

    table.insert(
        Library.Corners,
        New("UICorner", {
            CornerRadius = UDim.new(0, Library.CornerRadius),
            Parent = Button,
        })
    )
    if not ExcludeScaling then
        table.insert(
            Library.Scales,
            New("UIScale", {
                Parent = Button,
            })
        )
    end
    Library:AddOutline(Button)

    local PressPosition
    Button.InputBegan:Connect(function(Input: InputObject)
        if IsMouseInput(Input) then
            PressPosition = Button.AbsolutePosition
        end
    end)
    Button.Activated:Connect(function()
        if PressPosition and (Button.AbsolutePosition - PressPosition).Magnitude > 10 then
            return
        end

        Library:SafeCallback(Func, DraggableImageButton)
    end)

    function DraggableImageButton:SetIcon(NewIcon: string)
        Icon = NewIcon or Icon

        local CustomIcon = Library:GetCustomIcon(Icon)
        assert(CustomIcon, "Icon must be a valid Roblox asset or a valid URL or a valid lucide icon.")

        IconImage = Library:ApplyIcon(IconImage, CustomIcon)
    end

    function DraggableImageButton:SetIconSize(NewSize: number)
        IconSize = NewSize
        IconImage.Size = UDim2.fromOffset(IconSize, IconSize)
        Button.Size = UDim2.fromOffset(IconSize + 12, IconSize + 12)
    end

    if not ExcludeDragging then
        Library:MakeDraggable(Button, Button, true)
    end
    DraggableImageButton:SetIcon(Icon)
    DraggableImageButton.Button = Button

    if not table.find(Library.DraggableElements, Button) then
        table.insert(Library.DraggableElements, Button)
    end

    PositionDraggable(Button, Button.Position)

    return DraggableImageButton
end

--// Watermark - Deprecated \\--
do
    local WatermarkLabel = Library:AddDraggableLabel("")
    WatermarkLabel:SetVisible(false)

    function Library:SetWatermark(Text: string)
        WatermarkLabel:SetText(Text)
    end

    function Library:SetWatermarkVisibility(Visible: boolean)
        WatermarkLabel:SetVisible(Visible)
    end
end

--// Context Menu \\--
local CurrentMenu

local function CloseMenus(Until: any?, ShouldClose: ((Menu: any) -> boolean)?)
    local Closed = {}

    while CurrentMenu and CurrentMenu ~= Until and not Closed[CurrentMenu] do
        local Menu = CurrentMenu
        if ShouldClose and not ShouldClose(Menu) then
            break
        end

        Closed[Menu] = true
        Menu:Close()
    end
end

function Library:AddContextMenu(
    Holder: GuiObject,
    Size: UDim2 | () -> (),
    Offset: { [number]: number } | () -> {},
    List: number?,
    ActiveCallback: (Active: boolean) -> ()?,
    IgnoreCornerRadius: boolean?,
    SpecificCornersOnly: ("top" | "bottom" | "no_left" | "no_top_left")?, -- stupid way of doing this
    AnimationType: ("Dropdown" | "KeyPicker" | "none")?
)
    local Menu
    local HolderGui = Holder:FindFirstAncestorOfClass("ScreenGui")
    local ParentGui = Overlay
    if HolderGui and HolderGui ~= ScreenGui and Library.ActiveLoading and HolderGui == Library.ActiveLoading.ScreenGui then
        ParentGui = HolderGui
    end

    if List then
        Menu = New("ScrollingFrame", {
            AutomaticCanvasSize = Enum.AutomaticSize.None,
            AutomaticSize = List == 1 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
            BackgroundColor3 = "BackgroundColor",
            BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
            CanvasSize = UDim2.fromOffset(0, 0),
            ScrollBarImageColor3 = "OutlineColor",
            ScrollBarThickness = List == 2 and 2 or 0,
            Size = typeof(Size) == "function" and UDim2.new() or Size,
            TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
            Visible = false,
            ZIndex = 1,
            Parent = ParentGui,
        })
    else
        Menu = New("Frame", {
            BackgroundColor3 = "BackgroundColor",
            Size = typeof(Size) == "function" and UDim2.new() or Size,
            Visible = false,
            ZIndex = 1,
            Parent = ParentGui,
        })
    end
    table.insert(
        Library.Scales,
        New("UIScale", {
            Parent = Menu,
        })
    )

    New("UIStroke", {
        Color = "OutlineColor",
        Parent = Menu,
    })

    local Corner;
    if IgnoreCornerRadius ~= true then
        if SpecificCornersOnly == "top" then
            Corner = New("UICorner", {
                TopLeftRadius = UDim.new(0, Library.CornerRadius / 2),
                TopRightRadius = UDim.new(0, Library.CornerRadius / 2),
                BottomRightRadius = UDim.new(0, 0),
                BottomLeftRadius = UDim.new(0, 0),
                Parent = Menu,
            }); table.insert(Library.SpecificCorners, Corner)
        elseif SpecificCornersOnly == "bottom" then
            Corner = New("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, 0),
                BottomRightRadius = UDim.new(0, Library.CornerRadius / 2),
                BottomLeftRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = Menu,
            }); table.insert(Library.SpecificCorners, Corner)
        elseif SpecificCornersOnly == "no_left" then
            Corner = New("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, Library.CornerRadius / 2),
                BottomRightRadius = UDim.new(0, Library.CornerRadius / 2),
                BottomLeftRadius = UDim.new(0, 0),
                Parent = Menu,
            }); table.insert(Library.SpecificCorners, Corner)
        elseif SpecificCornersOnly == "no_top_left" then
            Corner = New("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, Library.CornerRadius / 2),
                BottomRightRadius = UDim.new(0, Library.CornerRadius / 2),
                BottomLeftRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = Menu,
            }); table.insert(Library.SpecificCorners, Corner)
        else
            Corner = New("UICorner", {
                CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = Menu,
            }); table.insert(Library.Corners, Corner)
        end
    end

    local Table = {
        Connections = {},
        Destroyed = false,

        Active = false,
        ActiveCallback = ActiveCallback,

        Holder = Holder,
        Menu = Menu,
        Corner = Corner,

        List = nil,
        Signal = nil,

        Size = Size,
        AutoSizeY = List == 1,

        OpenCloseTween = nil,
        Animated = function()
            if not AnimationType or AnimationType == "none" then
                return false
            end

            if not (Library.Animations and Library.Animations[AnimationType] == true) then
                return false
            end

            return true, Library[string.format("%sTransitionInfo", AnimationType)] or TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        end
    }

    if List == 1 then
        Table.List = New("UIListLayout", {
            Parent = Menu,
        })
    end

    function Table:Open()
        if CurrentMenu == Table then
            return
        end

        local NestedParent = nil
        local Check = CurrentMenu
        while Check do
            if Holder:IsDescendantOf(Check.Menu) then
                NestedParent = Check
                break
            end
            Check = Check.ParentMenu
        end

        CloseMenus(NestedParent)

        Table.ParentMenu = NestedParent
        CurrentMenu = Table
        Table.Active = true
        Menu.ZIndex = NestedParent and NestedParent.Menu.ZIndex + 1 or 1

        local TargetParent = if ParentGui == Overlay then Overlay else ParentGui
        Menu.Parent = nil
        Menu.Parent = TargetParent

        if typeof(Offset) == "function" then
            Menu.Position = UDim2.fromOffset(
                math.floor(Holder.AbsolutePosition.X + Offset()[1]),
                math.floor(Holder.AbsolutePosition.Y + Offset()[2])
            )
        else
            Menu.Position = UDim2.fromOffset(
                math.floor(Holder.AbsolutePosition.X + Offset[1]),
                math.floor(Holder.AbsolutePosition.Y + Offset[2])
            )
        end

        local TargetSize = typeof(Table.Size) == "function" and Table.Size() or Table.Size

        if typeof(ActiveCallback) == "function" then
            Library:SafeCallback(ActiveCallback, true)
        end

        if Table.OpenCloseTween then
            StopTween(Table.OpenCloseTween, true)
            Table.OpenCloseTween = nil
        end

        local IsAnimated, TweenInfo = Table.Animated()
        if IsAnimated == true then
            local OpenSize = TargetSize
            if Table.AutoSizeY then
                local FullHeight = Menu.AbsoluteSize.Y

                Menu.AutomaticSize = Enum.AutomaticSize.None
                OpenSize = UDim2.new(TargetSize.X.Scale, TargetSize.X.Offset, 0, FullHeight)
            end

            Menu.Size = UDim2.new(OpenSize.X.Scale, OpenSize.X.Offset, 0, 0)
            Menu.Visible = true

            local Tween = TweenService:Create(Menu, TweenInfo, { Size = OpenSize })
            Table.OpenCloseTween = Tween

            Tween.Completed:Once(function()
                if Table.OpenCloseTween == Tween then
                    StopTween(Table.OpenCloseTween, true)
                    Table.OpenCloseTween = nil

                    if Table.AutoSizeY then
                        Menu.AutomaticSize = Enum.AutomaticSize.Y
                    end
                end
            end)

            Tween:Play()
        else
            Menu.Size = TargetSize
            Menu.Visible = true
        end

        Table.Signal = Holder:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
            if typeof(Offset) == "function" then
                Menu.Position = UDim2.fromOffset(
                    math.floor(Holder.AbsolutePosition.X + Offset()[1]),
                    math.floor(Holder.AbsolutePosition.Y + Offset()[2])
                )
            else
                Menu.Position = UDim2.fromOffset(
                    math.floor(Holder.AbsolutePosition.X + Offset[1]),
                    math.floor(Holder.AbsolutePosition.Y + Offset[2])
                )
            end

            local HolderAllowed = Table.ParentMenu ~= nil or Library:IsInsideFrame(Library.WindowContainer, Holder)
            if not HolderAllowed then
                for _, Surface in Library.DraggableElements do
                    if not (Surface and Library:IsInsideFrame(Surface, Holder)) then
                        continue
                    end

                    HolderAllowed = true
                    break
                end
            end

            if not HolderAllowed and Table.Active then
                Table:Close()
            end
        end)
    end

    function Table:Close()
        if CurrentMenu ~= Table then
            return
        end

        if Table.Signal then
            Table.Signal:Disconnect()
            Table.Signal = nil
        end

        Table.Active = false
        CurrentMenu = Table.ParentMenu
        Table.ParentMenu = nil

        if typeof(ActiveCallback) == "function" then
            Library:SafeCallback(ActiveCallback, false)
        end

        if Table.OpenCloseTween then
            StopTween(Table.OpenCloseTween, true)
            Table.OpenCloseTween = nil
        end

        local IsAnimated, TweenInfo = Table.Animated()
        if IsAnimated == true then
            if Table.AutoSizeY then
                Menu.AutomaticSize = Enum.AutomaticSize.None
            end

            local CurrentSize = Menu.Size
            local CollapsedSize = UDim2.new(CurrentSize.X.Scale, CurrentSize.X.Offset, 0, 0)

            local Tween = TweenService:Create(Menu, TweenInfo, { Size = CollapsedSize })
            Table.OpenCloseTween = Tween

            Tween.Completed:Once(function()
                if Table.OpenCloseTween == Tween then
                    StopTween(Table.OpenCloseTween, true)
                    Table.OpenCloseTween = nil

                    Menu.Visible = false
                    if Table.AutoSizeY then
                        Menu.AutomaticSize = Enum.AutomaticSize.Y
                    end
                end
            end)

            Tween:Play()
        else
            Menu.Visible = false
        end
    end

    function Table:Toggle()
        if Table.Active then
            Table:Close()
        else
            Table:Open()
        end
    end

    function Table:SetSize(Size)
        Table.Size = Size

        if typeof(Size) ~= "function" then
            Menu.Size = Size
        elseif Table.Active then
            Menu.Size = Size()
        end
    end

    function Table:Destroy()
        Table.Destroyed = true

        if Table.Connections then
            for _, Connection in Table.Connections do
                Connection:Disconnect()
            end
        end

        if Table.Active then
            CloseMenus(Table)
            Table:Close()
        end

        if Table.OpenCloseTween then
            StopTween(Table.OpenCloseTween, true)
            Table.OpenCloseTween = nil
        end

        local MenuIndex = table.find(Library.ContextMenus, Table)
        if MenuIndex then
            table.remove(Library.ContextMenus, MenuIndex)
        end

        if Menu then
            Menu:Destroy()
        end
    end

    table.insert(Library.ContextMenus, Table)
    return Table
end

Library:GiveSignal(UserInputService.InputBegan:Connect(function(Input: InputObject)
    if Library.Unloaded then
        return
    end

    if IsClickInput(Input, true) then
        local Location = Input.Position

        CloseMenus(nil, function(Menu)
            return not (Library:MouseIsOverFrame(Menu.Menu, Location) or Library:MouseIsOverFrame(Menu.Holder, Location))
        end)
    end
end))

--// Tooltip \\--
local TooltipLabel = New("TextLabel", {
    BackgroundColor3 = "BackgroundColor",
    TextSize = 14,
    TextWrapped = true,
    Visible = false,
    ZIndex = 30,
    Parent = ScreenGui,
})
New("UIPadding", {
    PaddingBottom = UDim.new(0, 2),
    PaddingLeft = UDim.new(0, 4),
    PaddingRight = UDim.new(0, 4),
    PaddingTop = UDim.new(0, 2),
    Parent = TooltipLabel,
})
table.insert(
    Library.Scales,
    New("UIScale", {
        Parent = TooltipLabel,
    })
)
New("UIStroke", {
    Color = "OutlineColor",
    Parent = TooltipLabel,
})
table.insert(
    Library.Corners,
    New("UICorner", {
        CornerRadius = UDim.new(0, Library.CornerRadius / 2),
        Parent = TooltipLabel,
    })
)

local TooltipMeasureId = 0
local LastTooltipText = ""
local LastTooltipMaxWidth = 0

local function UpdateTooltipSize(Force: boolean?)
    if Library.Unloaded or not TooltipLabel.Visible then
        return
    end

    local MaxWidth = math.max(
        40,
        (workspace.CurrentCamera.ViewportSize.X - TooltipLabel.AbsolutePosition.X - 8) / Library.DPIScale
    )

    if
        not Force
        and TooltipLabel.Text == LastTooltipText
        and math.abs(MaxWidth - LastTooltipMaxWidth) < 1
        and TooltipLabel.Size.X.Offset > 0
    then
        return
    end

    TooltipMeasureId += 1
    local MeasureId = TooltipMeasureId
    local Text = TooltipLabel.Text

    local X, Y = Library:GetTextBounds(Text, TooltipLabel.FontFace, TooltipLabel.TextSize, MaxWidth)
    if MeasureId ~= TooltipMeasureId or TooltipLabel.Text ~= Text then
        return
    end

    LastTooltipText = Text
    LastTooltipMaxWidth = MaxWidth
    TooltipLabel.Size = UDim2.fromOffset(X + 8, Y + 4)
end

TooltipLabel:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
    UpdateTooltipSize(false)
end)

local CurrentHoverInstance
function Library:AddTooltip(InfoStr: string, DisabledInfoStr: string, HoverInstance: GuiObject)
    local TooltipTable = {
        Disabled = false,
        Hovering = false,
        Signals = {},
    }

    local function DoHover()
        if
            CurrentHoverInstance == HoverInstance
            or Library.ActiveDialog
            or (CurrentMenu and not HoverInstance:IsDescendantOf(CurrentMenu.Menu) and Library:MouseIsOverFrame(CurrentMenu.Menu, Mouse))
            or (TooltipTable.Disabled and typeof(DisabledInfoStr) ~= "string")
            or (not TooltipTable.Disabled and typeof(InfoStr) ~= "string")
        then
            return
        end
        CurrentHoverInstance = HoverInstance

        local HolderGui = HoverInstance:FindFirstAncestorOfClass("ScreenGui")
        if HolderGui and HolderGui ~= ScreenGui and Library.ActiveLoading and HolderGui == Library.ActiveLoading.ScreenGui then
            TooltipLabel.Parent = HolderGui
        else
            TooltipLabel.Parent = ScreenGui
        end

        TooltipLabel.Text = TooltipTable.Disabled and DisabledInfoStr or InfoStr
        TooltipLabel.Position = UDim2.fromOffset(
            Mouse.X + (Library.ShowCustomCursor and 8 or 14),
            Mouse.Y + (Library.ShowCustomCursor and 8 or 12)
        )
        TooltipLabel.Visible = true
        UpdateTooltipSize(true)

        while
            (Library.Toggled or Library.ActiveLoading)
            and not Library.ActiveDialog
            and Library:MouseIsOverFrame(HoverInstance, Mouse)
            and not (CurrentMenu and not HoverInstance:IsDescendantOf(CurrentMenu.Menu) and Library:MouseIsOverFrame(CurrentMenu.Menu, Mouse))
        do
            TooltipLabel.Position = UDim2.fromOffset(
                Mouse.X + (Library.ShowCustomCursor and 8 or 14),
                Mouse.Y + (Library.ShowCustomCursor and 8 or 12)
            )

            RunService.RenderStepped:Wait()
        end

        TooltipLabel.Visible = false
        CurrentHoverInstance = nil
    end

    local function GiveSignal(Connection: RBXScriptConnection | RBXScriptSignal)
        local ConnectionType = typeof(Connection)
        if Connection and (ConnectionType == "RBXScriptConnection" or ConnectionType == "RBXScriptSignal") then
            table.insert(TooltipTable.Signals, Connection)
        end

        return Connection
    end

    GiveSignal(HoverInstance.MouseEnter:Connect(DoHover))
    GiveSignal(HoverInstance.MouseMoved:Connect(DoHover))
    GiveSignal(HoverInstance.MouseLeave:Connect(function()
        if CurrentHoverInstance ~= HoverInstance then
            return
        end

        TooltipLabel.Visible = false
        CurrentHoverInstance = nil
    end))

    function TooltipTable:Destroy()
        for Index = #TooltipTable.Signals, 1, -1 do
            local Connection = table.remove(TooltipTable.Signals, Index)
            if Connection and Connection.Connected then
                Connection:Disconnect()
            end
        end

        if CurrentHoverInstance == HoverInstance then
            if TooltipLabel then
                TooltipLabel.Visible = false
            end

            CurrentHoverInstance = nil
        end
    end

    table.insert(Tooltips, TooltipLabel)
    return TooltipTable
end

function Library:OnUnload(Callback)
    table.insert(Library.UnloadSignals, Callback)
end

local BaseAddons, BaseGroupbox = {}, {}
do
    local Funcs = {}

    function Funcs:AddKeyPicker(Idx, Info)
        if self.Destroyed then return nil end

        Info = Library:Validate(Info, Templates.KeyPicker)

        local ParentObj = self
        local ToggleLabel = ParentObj.TextLabel

        if ParentObj.Type == "Button" or ParentObj.Type == "SubButton" then
            assert(Info.Mode == "Press", "KeyPicker on Buttons can only be applied with the 'Press' mode.")

            ToggleLabel = ParentObj.Base
        end

        local KeyPicker = {
            Connections = {},

            Text = Info.Text,
            Value = Info.Default, -- Key
            Modifiers = Info.DefaultModifiers, -- Modifiers
            DisplayValue = Info.Default, -- Picker Text

            Blacklisted = Info.Blacklisted,
            BlacklistedModifiers = Info.BlacklistedModifiers,
            Whitelisted = Info.Whitelisted,
            WhitelistedModifiers = Info.WhitelistedModifiers,

            Toggled = false,
            Mode = Info.Mode,
            SyncToggleState = Info.SyncToggleState,

            NoUI = Info.NoUI == true,
            MenuVisible = Info.NoUI ~= true,

            Callback = Info.Callback,
            ChangedCallback = Info.ChangedCallback,
            Changed = Info.Changed,
            Clicked = Info.Clicked,

            Type = "KeyPicker",
            Idx = Idx,
        }

        if KeyPicker.Mode == "Press" then
            assert(ParentObj.Type == "Label" or ParentObj.Type == "Button" or ParentObj.Type == "SubButton", "KeyPicker with the mode 'Press' can be only applied on Labels and Buttons.")

            KeyPicker.SyncToggleState = false
            Info.Modes = { "Press" }
            Info.Mode = "Press"
        end

        if KeyPicker.SyncToggleState then
            Info.Modes = { "Toggle", "Hold" }

            if not table.find(Info.Modes, Info.Mode) then
                Info.Mode = "Toggle"
            end
        end

        local Picking = false
        local IsForButton = ParentObj.Type == "Button" or ParentObj.Type == "SubButton"

        -- Special Keys
        local SpecialKeys = {
            ["MB1"] = Enum.UserInputType.MouseButton1,
            ["MB2"] = Enum.UserInputType.MouseButton2,
            ["MB3"] = Enum.UserInputType.MouseButton3,
        }

        local SpecialKeysInput = {
            [Enum.UserInputType.MouseButton1] = "MB1",
            [Enum.UserInputType.MouseButton2] = "MB2",
            [Enum.UserInputType.MouseButton3] = "MB3",
        }

        -- Modifiers
        local Modifiers = {
            ["LAlt"] = Enum.KeyCode.LeftAlt,
            ["RAlt"] = Enum.KeyCode.RightAlt,

            ["LCtrl"] = Enum.KeyCode.LeftControl,
            ["RCtrl"] = Enum.KeyCode.RightControl,

            ["LShift"] = Enum.KeyCode.LeftShift,
            ["RShift"] = Enum.KeyCode.RightShift,

            ["Tab"] = Enum.KeyCode.Tab,
            ["CapsLock"] = Enum.KeyCode.CapsLock,
        }

        local ModifiersInput = {
            [Enum.KeyCode.LeftAlt] = "LAlt",
            [Enum.KeyCode.RightAlt] = "RAlt",

            [Enum.KeyCode.LeftControl] = "LCtrl",
            [Enum.KeyCode.RightControl] = "RCtrl",

            [Enum.KeyCode.LeftShift] = "LShift",
            [Enum.KeyCode.RightShift] = "RShift",

            [Enum.KeyCode.Tab] = "Tab",
            [Enum.KeyCode.CapsLock] = "CapsLock",
        }

        local IsModifierInput = function(Input)
            return Input.UserInputType == Enum.UserInputType.Keyboard and ModifiersInput[Input.KeyCode] ~= nil
        end

        local GetActiveModifiers = function()
            local ActiveModifiers = {}

            for Name, Input in Modifiers do
                if table.find(ActiveModifiers, Name) then
                    continue
                end
                if not UserInputService:IsKeyDown(Input) then
                    continue
                end

                table.insert(ActiveModifiers, Name)
            end

            return ActiveModifiers
        end

        local AreModifiersHeld = function(Required)
            if not (typeof(Required) == "table" and GetTableSize(Required) > 0) then
                return true
            end

            local ActiveModifiers = GetActiveModifiers()
            local Holding = true

            for _, Name in Required do
                if table.find(ActiveModifiers, Name) then
                    continue
                end

                Holding = false
                break
            end

            return Holding
        end

        local IsInputDown = function(Input)
            if not Input then
                return false
            end

            if SpecialKeysInput[Input.UserInputType] ~= nil then
                return UserInputService:IsMouseButtonPressed(Input.UserInputType)
                    and not UserInputService:GetFocusedTextBox()
            elseif Input.UserInputType == Enum.UserInputType.Keyboard then
                return UserInputService:IsKeyDown(Input.KeyCode) and not UserInputService:GetFocusedTextBox()
            else
                return false
            end
        end

        local ConvertToInputModifiers = function(CurrentModifiers)
            local InputModifiers = {}

            for _, name in CurrentModifiers do
                table.insert(InputModifiers, Modifiers[name])
            end

            return InputModifiers
        end

        local VerifyModifiers = function(CurrentModifiers)
            if typeof(CurrentModifiers) ~= "table" then
                return {}
            end

            local ValidModifiers = {}

            for _, name in CurrentModifiers do
                if not Modifiers[name] then
                    continue
                end

                table.insert(ValidModifiers, name)
            end

            return ValidModifiers
        end

        KeyPicker.Modifiers = VerifyModifiers(KeyPicker.Modifiers)

        local SlideOverflow = true
        local LastDisplayText = nil
        local MaxPickerWidth = 85
        local SlidingLabel

        local SlideForwardTween
        local SlideBackTween
        local HandleForwardTween = function(State)
            if State ~= Enum.PlaybackState.Completed then
                return
            end

            task.wait(1.5)
            if SlideBackTween then
                SlideBackTween:Play()
            end
        end

        local HandleBackTween = function(State)
            if State ~= Enum.PlaybackState.Completed then
                return
            end

            task.wait(1.5)
            if SlideForwardTween then
                SlideForwardTween:Play()
            end
        end

        local SlideForwardConn, SlideBackConn
        local CancelSlidingTweens = function()
            if SlideForwardConn then
                SlideForwardConn:Disconnect()
                SlideForwardConn = nil
            end

            if SlideBackConn then
                SlideBackConn:Disconnect()
                SlideBackConn = nil
            end

            if SlideForwardTween then
                StopTween(SlideForwardTween, true)
                SlideForwardTween = nil
            end

            if SlideBackTween then
                StopTween(SlideBackTween, true)
                SlideBackTween = nil
            end

            RunService.RenderStepped:Wait()
        end

        local Picker = New("TextButton", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromOffset(21, 21),
            Text = (IsForButton and SlideOverflow) and "" or KeyPicker.Value,
            TextSize = 14,
            TextTransparency = 0.4,
            Parent = ToggleLabel,
        })

        if IsForButton and SlideOverflow then
            Picker.ClipsDescendants = true

            SlidingLabel = New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Position = UDim2.new(0, 0, 0, 0),
                Text = KeyPicker.Value,
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Center,
                Parent = Picker,
            })
        end

        New("UIStroke", {
            Color = "OutlineColor",
            Parent = Picker,
        })

        local PickerCorner = New("UICorner", {
            TopLeftRadius = UDim.new(0, Library.CornerRadius / 2),
            TopRightRadius = UDim.new(0, Library.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, Library.CornerRadius / 2),
            BottomLeftRadius = UDim.new(0, Library.CornerRadius / 2),
            Parent = Picker,
        }); table.insert(Library.SpecificCorners, PickerCorner)

        local PickerHoverTween = nil

        local function ApplyPickerTextTransparency(Transparency: number)
            StopTween(PickerHoverTween)
            PickerHoverTween = nil

            Picker.TextTransparency = Transparency
            if SlidingLabel then
                SlidingLabel.TextTransparency = Transparency
            end
        end

        local function TweenPickerTextTransparency(Transparency: number)
            StopTween(PickerHoverTween)

            PickerHoverTween = TweenService:Create(Picker, Library.TweenInfo, {
                TextTransparency = Transparency,
            })
            PickerHoverTween:Play()

            if SlidingLabel then
                TweenService:Create(SlidingLabel, Library.TweenInfo, {
                    TextTransparency = Transparency,
                }):Play()
            end
        end

        table.insert(KeyPicker.Connections, Picker.MouseEnter:Connect(function()
            if ParentObj.Disabled then
                return
            end

            TweenPickerTextTransparency(0)
        end))

        table.insert(KeyPicker.Connections, Picker.MouseLeave:Connect(function()
            if ParentObj.Disabled then
                return
            end

            TweenPickerTextTransparency(0.4)
        end))

        if IsForButton then
            local Holder = New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 21),
                Parent = ToggleLabel.Parent,
            })

            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 6),
                Parent = Holder,
            })

            New("UIFlexItem", {
                FlexMode = Enum.UIFlexMode.Fill,
                Parent = ToggleLabel,
            })

            ToggleLabel.Parent = Holder
            Picker.Parent = Holder

            Picker.Size = UDim2.new(0, 18, 1, 0)
        end

        local KeybindsToggle = { Normal = KeyPicker.Mode ~= "Toggle" }
        do
            local Holder = New("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 16),
                Text = "",
                Visible = not Info.NoUI,
                Parent = Library.KeybindContainer,
            })
            table.insert(
                Library.Corners,
                New("UICorner", {
                    CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                    Parent = Holder,
                })
            )
            local ButtonStroke = New("UIStroke", {
                Color = "OutlineColor",
                Enabled = false,
                Parent = Holder,
            })
            local ButtonPadding = New("UIPadding", {
                Parent = Holder,
            })

            local Label = New("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0, 1),
                Text = "",
                TextSize = 14,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Holder,
            })

            local Checkbox = New("Frame", {
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundColor3 = "MainColor",
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.fromOffset(14, 14),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Parent = Holder,
            })
            table.insert(
                Library.Corners,
                New("UICorner", {
                    CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                    Parent = Checkbox,
                })
            )
            New("UIStroke", {
                Color = "OutlineColor",
                Parent = Checkbox,
            })

            local CheckImage = Library:CreateIcon(CheckIcon, {
                ImageColor3 = "FontColor",
                ImageTransparency = 1,
                Position = UDim2.fromOffset(2, 2),
                Size = UDim2.new(1, -4, 1, -4),
                Parent = Checkbox,
            })

            function KeybindsToggle:Display(State)
                if KeyPicker.Mode == "Press" then
                    Label.TextTransparency = 0.4
                    SetIconProperties(CheckImage, { ImageTransparency = 1 })
                    return
                end

                Label.TextTransparency = State and 0 or 0.5
                SetIconProperties(CheckImage, { ImageTransparency = State and 0 or 1 })
            end

            function KeybindsToggle:SetText(Text)
                Label.Text = Text
            end

            function KeybindsToggle:SetVisibility(Visibility)
                Holder.Visible = Visibility
            end

            function KeybindsToggle:SetNormal(Normal)
                KeybindsToggle.Normal = Normal

                local IsPress = KeyPicker.Mode == "Press"
                Holder.Active = not Normal or IsPress
                Checkbox.Visible = not Normal
                ButtonStroke.Enabled = IsPress
                Holder.BackgroundTransparency = IsPress and 0 or 1
                Holder.AutomaticSize = IsPress and Enum.AutomaticSize.X or Enum.AutomaticSize.None
                Holder.Size = IsPress and UDim2.fromOffset(0, 20) or UDim2.new(1, 0, 0, 16)
                ButtonPadding.PaddingLeft = UDim.new(0, IsPress and 8 or 0)
                ButtonPadding.PaddingRight = UDim.new(0, IsPress and 8 or 0)

                Label.AutomaticSize = Enum.AutomaticSize.X
                Label.Size = UDim2.fromScale(0, 1)
                Label.TextXAlignment = Enum.TextXAlignment.Left
                Label.Position = (not IsPress and not Normal) and UDim2.fromOffset(22, 0) or UDim2.fromOffset(0, 0)
            end

            KeyPicker.DoClick = function(...) end --// make luau lsp shut up
            table.insert(KeyPicker.Connections, Holder.MouseButton1Click:Connect(function()
                if KeyPicker.Mode == "Press" then
                    KeyPicker:DoClick()
                    return
                end

                if KeybindsToggle.Normal then
                    return
                end

                KeyPicker.Toggled = not KeyPicker.Toggled
                KeyPicker:DoClick()
                KeyPicker:Update()
            end))
            table.insert(KeyPicker.Connections, Holder.MouseEnter:Connect(function()
                if KeyPicker.Mode == "Press" and not ParentObj.Disabled then
                    Label.TextTransparency = 0
                end
            end))
            table.insert(KeyPicker.Connections, Holder.MouseLeave:Connect(function()
                if KeyPicker.Mode == "Press" then
                    Label.TextTransparency = 0.4
                end
            end))

            KeybindsToggle.Holder = Holder
            KeybindsToggle.Label = Label
            KeybindsToggle.Checkbox = Checkbox
            KeybindsToggle.Loaded = true
            table.insert(Library.KeybindToggles, KeybindsToggle)
        end

        local ModeButtons = {}
        local ModeCorners = {}
        local TotalModeButtons = GetTableSize(Info.Modes) + 1
        local MenuCornersOnly = if TotalModeButtons == 1 then "no_left" else "no_top_left"

        local MenuTable
        MenuTable = Library:AddContextMenu(Picker, UDim2.fromOffset(62, 0), function()
            return { Picker.AbsoluteSize.X + 1.5, 0.5 }
        end, 1, function(Active: boolean)
            local Half = UDim.new(0, Library.CornerRadius / 2)
            local Zero = UDim.new(0, 0)

            PickerCorner.TopLeftRadius = Half
            PickerCorner.BottomLeftRadius = Half
            PickerCorner.TopRightRadius = Active and Zero or Half
            PickerCorner.BottomRightRadius = Active and Zero or Half

            local MenuCorner = MenuTable and MenuTable.Corner
            if MenuCorner then
                if MenuCornersOnly == "no_left" then
                    MenuCorner.TopLeftRadius = Zero
                    MenuCorner.BottomLeftRadius = Zero
                    MenuCorner.TopRightRadius = Half
                    MenuCorner.BottomRightRadius = Half
                else
                    MenuCorner.TopLeftRadius = Zero
                    MenuCorner.TopRightRadius = Half
                    MenuCorner.BottomRightRadius = Half
                    MenuCorner.BottomLeftRadius = Half
                end
            end

            for _, Entry in ModeCorners do
                local Corner = Entry.Corner
                if Entry.Style == "single" then
                    Corner.TopLeftRadius = Zero
                    Corner.BottomLeftRadius = Zero
                    Corner.TopRightRadius = Half
                    Corner.BottomRightRadius = Half
                elseif Entry.Style == "first" then
                    Corner.TopLeftRadius = Zero
                    Corner.TopRightRadius = Half
                    Corner.BottomLeftRadius = Zero
                    Corner.BottomRightRadius = Zero
                elseif Entry.Style == "last" then
                    Corner.TopLeftRadius = Zero
                    Corner.TopRightRadius = Zero
                    Corner.BottomLeftRadius = Half
                    Corner.BottomRightRadius = Half
                end
            end
        end, false, MenuCornersOnly, "KeyPicker")
        KeyPicker.Menu = MenuTable

        for Index, Mode in Info.Modes do
            local ModeButton = {}

            local Button = New("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, IsForButton and 21 or (TotalModeButtons == 1 and 18 or 19)),
                Text = Mode,
                TextSize = 14,
                TextTransparency = 0.5,
                Parent = MenuTable.Menu,
            })

            if Index == 1 and TotalModeButtons == 1 then
                local Corner = New("UICorner", {
                    TopLeftRadius = UDim.new(0, 0),
                    TopRightRadius = UDim.new(0, Library.CornerRadius / 2),
                    BottomLeftRadius = UDim.new(0, 0),
                    BottomRightRadius = UDim.new(0, Library.CornerRadius / 2),
                    Parent = Button,
                })
                table.insert(Library.SpecificCorners, Corner)
                table.insert(ModeCorners, { Corner = Corner, Style = "single" })
            elseif Index == 1 then
                local Corner = New("UICorner", {
                    TopLeftRadius = UDim.new(0, 0),
                    TopRightRadius = UDim.new(0, Library.CornerRadius / 2),
                    BottomLeftRadius = UDim.new(0, 0),
                    BottomRightRadius = UDim.new(0, 0),
                    Parent = Button,
                })
                table.insert(Library.SpecificCorners, Corner)
                table.insert(ModeCorners, { Corner = Corner, Style = "first" })
            elseif Index == TotalModeButtons then
                local Corner = New("UICorner", {
                    TopLeftRadius = UDim.new(0, 0),
                    TopRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, Library.CornerRadius / 2),
                    BottomRightRadius = UDim.new(0, Library.CornerRadius / 2),
                    Parent = Button,
                })
                table.insert(Library.SpecificCorners, Corner)
                table.insert(ModeCorners, { Corner = Corner, Style = "last" })
            end

            function ModeButton:Select()
                for _, Button in ModeButtons do
                    Button:Deselect()
                end

                KeyPicker.Mode = Mode

                Button.BackgroundTransparency = 0
                Button.TextTransparency = 0

                MenuTable:Close()
                if KeyPicker.Update then
                    KeyPicker:Update()
                end
            end

            function ModeButton:Deselect()
                KeyPicker.Mode = nil

                Button.BackgroundTransparency = 1
                Button.TextTransparency = 0.5
            end

            table.insert(KeyPicker.Connections, Button.MouseButton1Click:Connect(function()
                ModeButton:Select()
            end))

            table.insert(KeyPicker.Connections, Button.MouseEnter:Connect(function()
                if KeyPicker.Mode == Mode then
                    return
                end

                TweenService:Create(Button, Library.TweenInfo, {
                    BackgroundTransparency = 0.7,
                    TextTransparency = 0.1,
                }):Play()
            end))

            table.insert(KeyPicker.Connections, Button.MouseLeave:Connect(function()
                if KeyPicker.Mode == Mode then
                    return
                end

                TweenService:Create(Button, Library.TweenInfo, {
                    BackgroundTransparency = 1,
                    TextTransparency = 0.5,
                }):Play()
            end))

            if KeyPicker.Mode == Mode then
                ModeButton:Select()
            end

            ModeButtons[Mode] = ModeButton
        end

        do
            local RemoveButton = New("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                LayoutOrder = TotalModeButtons,
                Size = UDim2.new(1, 0, 0, IsForButton and 21 or 19),
                Text = "Remove",
                TextSize = 14,
                TextTransparency = 0.5,
                Parent = MenuTable.Menu,
            })

            local Corner = New("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, 0),
                BottomLeftRadius = UDim.new(0, Library.CornerRadius / 2),
                BottomRightRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = RemoveButton,
            })
            table.insert(Library.SpecificCorners, Corner)
            table.insert(ModeCorners, { Corner = Corner, Style = "last" })

            table.insert(KeyPicker.Connections, RemoveButton.MouseButton1Click:Connect(function()
                MenuTable:Close()
                KeyPicker:SetValue({ "None", KeyPicker.Mode, {} })
            end))

            table.insert(KeyPicker.Connections, RemoveButton.MouseEnter:Connect(function()
                TweenService:Create(RemoveButton, Library.TweenInfo, {
                    BackgroundTransparency = 0.7,
                    TextTransparency = 0.1,
                }):Play()
            end))

            table.insert(KeyPicker.Connections, RemoveButton.MouseLeave:Connect(function()
                TweenService:Create(RemoveButton, Library.TweenInfo, {
                    BackgroundTransparency = 1,
                    TextTransparency = 0.5,
                }):Play()
            end))
        end

        local SetPickingState = function(State, SkipUpdate: boolean?)
            Picking = State
            Library.IsPicking = State

            if ParentObj then
                ParentObj.AnyKeyPickerPicking = Picking
            end

            if IsForButton then
                ToggleLabel.Visible = not Picking
                LastDisplayText = nil
                RunService.RenderStepped:Wait()
            end

            if SkipUpdate ~= true then
                (KeyPicker :: any):Update()
            end
        end

        function KeyPicker:Display(PickerText)
            if Library.Unloaded then
                return
            end

            local DisplayText = PickerText or KeyPicker.DisplayValue
            if IsForButton and SlideOverflow then
                local X, _Y = Library:GetTextBounds(
                    DisplayText,
                    Picker.FontFace,
                    Picker.TextSize,
                    10000
                )

                local OffsetScale = X + 9
                local TextChanged = LastDisplayText ~= DisplayText
                local LabelWidth

                SlidingLabel.Text = DisplayText
                LastDisplayText = DisplayText

                if Picking then
                    Picker.Size = UDim2.new(1, 0, 1, 0)
                    RunService.RenderStepped:Wait()
                    LabelWidth = Picker.AbsoluteSize.X

                    if LabelWidth <= 0 then
                        LabelWidth = MaxPickerWidth
                    end
                else
                    LabelWidth = math.min(OffsetScale, MaxPickerWidth)
                    Picker.Size = UDim2.new(0, LabelWidth, 1, 0)
                end

                if OffsetScale > LabelWidth then
                    SlidingLabel.TextXAlignment = Enum.TextXAlignment.Left
                    SlidingLabel.Size = UDim2.new(0, OffsetScale, 1, 0)

                    local OverflowDistance = OffsetScale - LabelWidth - 4.5
                    if OverflowDistance > 0 then
                        if TextChanged or not SlideForwardTween then
                            SlidingLabel.Position = UDim2.fromOffset(4.5, 0)
                            CancelSlidingTweens()

                            local Duration = math.max(OverflowDistance / 25, 0.35)
                            local TweenInfo = TweenInfo.new(
                                Duration,
                                Enum.EasingStyle.Linear,
                                Enum.EasingDirection.InOut
                            )

                            SlideForwardTween = TweenService:Create(SlidingLabel, TweenInfo, {
                                Position = UDim2.fromOffset(-OverflowDistance, 0),
                            })

                            SlideBackTween = TweenService:Create(SlidingLabel, TweenInfo, {
                                Position = UDim2.fromOffset(4.5, 0),
                            })

                            SlideForwardTween:Play()

                            if SlideForwardConn then
                                SlideForwardConn:Disconnect()
                            end

                            if SlideBackConn then
                                SlideBackConn:Disconnect()
                            end

                            SlideForwardConn = SlideForwardTween.Completed:Connect(HandleForwardTween)
                            SlideBackConn = SlideBackTween.Completed:Connect(HandleBackTween)
                        end
                    else
                        CancelSlidingTweens()

                        SlidingLabel.TextXAlignment = Enum.TextXAlignment.Center
                        SlidingLabel.Size = UDim2.new(1, 0, 1, 0)
                        SlidingLabel.Position = UDim2.new(0, 0, 0, 0)
                    end
                else
                    CancelSlidingTweens()

                    SlidingLabel.TextXAlignment = Enum.TextXAlignment.Center
                    SlidingLabel.Size = UDim2.new(1, 0, 1, 0)
                    SlidingLabel.Position = UDim2.new(0, 0, 0, 0)
                end
            else
                local X, Y = Library:GetTextBounds(
                    DisplayText,
                    Picker.FontFace,
                    Picker.TextSize,
                    ToggleLabel.AbsoluteSize.X / Library.DPIScale
                )
                Picker.Text = DisplayText
                Picker.Size = IsForButton and UDim2.new(0, X + 9, 1, 0) or UDim2.fromOffset(X + 9, 21)
            end
        end

        function KeyPicker:Update()
            local Disabled = ParentObj.Disabled == true

            if Disabled and Picking then
                SetPickingState(false, true)
            end

            KeyPicker:Display()

            Picker.Active = not Disabled
            ApplyPickerTextTransparency(Disabled and 0.8 or 0.4)

            if Disabled then
                if MenuTable.Active then
                    MenuTable:Close()
                end
            end

            if KeyPicker.Mode == "Toggle" and ParentObj.Type == "Toggle" and ParentObj.Disabled then
                KeybindsToggle:SetVisibility(false)
                return
            end

            local State = KeyPicker:GetState()
            local ShowToggle = Library.ShowToggleFrameInKeybinds and KeyPicker.Mode == "Toggle"

            if KeyPicker.SyncToggleState and ParentObj.Value ~= State then
                ParentObj:SetValue(State)
                State = KeyPicker:GetState()
            end

            if Info.NoUI then
                return
            end

            if KeybindsToggle.Loaded then
                if ShowToggle then
                    KeybindsToggle:SetNormal(false)
                else
                    KeybindsToggle:SetNormal(true)
                end

                KeybindsToggle:SetText(("[%s] %s (%s)"):format(KeyPicker.DisplayValue, KeyPicker.Text, KeyPicker.Mode))
                KeybindsToggle:SetVisibility(KeyPicker.MenuVisible ~= false)
                KeybindsToggle:Display(State)
            end
        end

        function KeyPicker:GetState()
            if KeyPicker.Mode == "Always" then
                return true
            elseif KeyPicker.Mode == "Hold" then
                local Key = KeyPicker.Value
                if Key == "None" then
                    return false
                end

                if not AreModifiersHeld(KeyPicker.Modifiers) then
                    return false
                end

                if Picking then
                    return false
                end

                if SpecialKeys[Key] ~= nil then
                    if Library.Toggled then
                        return false
                    end

                    return UserInputService:IsMouseButtonPressed(SpecialKeys[Key])
                        and not UserInputService:GetFocusedTextBox()
                else
                    return UserInputService:IsKeyDown(Enum.KeyCode[Key] :: any) and not UserInputService:GetFocusedTextBox()
                end
            else
                return KeyPicker.Toggled
            end
        end

        function KeyPicker:OnChanged(Func)
            KeyPicker.Changed = Func
        end

        function KeyPicker:OnClick(Func)
            KeyPicker.Clicked = Func
        end

        function KeyPicker:DoClick()
            if Picking or ParentObj.Disabled then
                return
            end

            if KeyPicker.Mode == "Press" then
                if KeyPicker.Toggled and Info.WaitForCallback == true then
                    return
                end

                KeyPicker.Toggled = true
            end

            Library:SafeCallback(KeyPicker.Callback, KeyPicker.Toggled)
            Library:SafeCallback(KeyPicker.Clicked, KeyPicker.Toggled)

            if IsForButton then
                Library:SafeCallback(ParentObj.Func, KeyPicker.Toggled)
            end

            if Library.ToggleKeybind == KeyPicker and Library.Toggle then
                Library:Toggle()
            end

            if KeyPicker.Mode == "Press" then
                KeyPicker.Toggled = false
            end
        end

        function KeyPicker:RunChanged(IsKeyValid, KeyCode)
            if ParentObj.Disabled then
                return
            end

            if IsKeyValid == nil or KeyCode == nil then
                IsKeyValid, KeyCode = pcall(function()
                    if KeyPicker.Value == "None" then
                        return nil
                    end

                    if SpecialKeys[KeyPicker.Value] == nil then
                        return Enum.KeyCode[KeyPicker.Value]
                    end

                    return SpecialKeys[KeyPicker.Value]
                end)
            end

            local NewModifiers = ConvertToInputModifiers(KeyPicker.Modifiers)
            Library:SafeCallback(KeyPicker.ChangedCallback, KeyCode, NewModifiers)
            Library:SafeCallback(KeyPicker.Changed, KeyCode, NewModifiers)
        end

        function KeyPicker:SetValue(Data)
            local Key, Mode, Modifiers = Data[1], Data[2], Data[3]

            local IsKeyValid, KeyCode = pcall(function()
                if Key == "None" then
                    Key = nil
                    return nil
                end

                if SpecialKeys[Key] == nil then
                    return Enum.KeyCode[Key]
                end

                return SpecialKeys[Key]
            end)

            if Key == nil then
                KeyPicker.Value = "None"
            elseif IsKeyValid then
                KeyPicker.Value = Key
            else
                KeyPicker.Value = "Unknown"
            end

            KeyPicker.Modifiers =
                VerifyModifiers(if typeof(Modifiers) == "table" then Modifiers else KeyPicker.Modifiers)
            KeyPicker.DisplayValue = if GetTableSize(KeyPicker.Modifiers) > 0
                then (table.concat(KeyPicker.Modifiers, " + ") .. " + " .. KeyPicker.Value)
                else KeyPicker.Value

            if ModeButtons[Mode] then
                ModeButtons[Mode]:Select()
            end

            KeyPicker:Update()
            KeyPicker:RunChanged(IsKeyValid, KeyCode)
        end

        function KeyPicker:SetText(Text)
            KeyPicker.Text = Text
            KeybindsToggle:SetText(Text)
            KeyPicker:Update()

            local KeybindMenu = Library.KeybindMenu
            if KeybindMenu and KeybindMenu.SettingsOpen then
                KeybindMenu:RefreshSettings()
            end
        end

        function KeyPicker:SetMenuVisibility(Visible: boolean)
            assert(typeof(Visible) == "boolean", "Visible must be a boolean")

            KeyPicker.MenuVisible = Visible
            KeyPicker:Update()

            local KeybindMenu = Library.KeybindMenu
            if KeybindMenu and KeybindMenu.SettingsOpen then
                KeybindMenu:RefreshSettings()
            end
        end

        table.insert(KeyPicker.Connections, Picker.MouseButton1Click:Connect(function()
            if Picking or Library.IsPicking or ParentObj.Disabled then
                return
            end

            SetPickingState(true)

            if IsForButton and SlideOverflow then
                KeyPicker:Display("...")
            else
                Picker.Text = "..."
                Picker.Size = IsForButton and UDim2.new(0, 29, 1, 0) or UDim2.fromOffset(29, 21)
            end

            -- Wait for any input --
            local ActiveModifiers = {}
            local CurrentInput = nil

            local IsValidInput = function(InputObj)
                if InputObj.KeyCode == Enum.KeyCode.Escape then
                    return true
                end

                local IsMod = IsModifierInput(InputObj)
                local KeyName
                if SpecialKeysInput[InputObj.UserInputType] ~= nil then
                    KeyName = SpecialKeysInput[InputObj.UserInputType]
                elseif InputObj.UserInputType == Enum.UserInputType.Keyboard then
                    if IsMod then
                        KeyName = ModifiersInput[InputObj.KeyCode]
                    else
                        KeyName = InputObj.KeyCode.Name
                    end
                end

                if KeyName then
                    if IsMod then
                        if KeyPicker.WhitelistedModifiers and #KeyPicker.WhitelistedModifiers > 0 and not table.find(KeyPicker.WhitelistedModifiers, KeyName) then
                            return false
                        end

                        if KeyPicker.BlacklistedModifiers and table.find(KeyPicker.BlacklistedModifiers, KeyName) then
                            return false
                        end
                    else
                        if KeyPicker.Whitelisted and #KeyPicker.Whitelisted > 0 and not table.find(KeyPicker.Whitelisted, KeyName) then
                            return false
                        end

                        if KeyPicker.Blacklisted and table.find(KeyPicker.Blacklisted, KeyName) then
                            return false
                        end
                    end
                end

                return true
            end

            -- Wait for the first valid InputBegan --
            while true do
                local InputObj = UserInputService.InputBegan:Wait()
                if UserInputService:GetFocusedTextBox() ~= nil then
                    SetPickingState(false)
                    return
                end

                if IsValidInput(InputObj) then
                    CurrentInput = InputObj
                    break
                end
            end

            -- If it's a modifier key, we wait for either its release or another input --
            while IsModifierInput(CurrentInput) do
                if CurrentInput.KeyCode == Enum.KeyCode.Escape then
                    break
                end

                -- Display the current state including the current modifier key --
                local ModName = ModifiersInput[CurrentInput.KeyCode]
                if ModName then
                    local text = if #ActiveModifiers > 0 then table.concat(ActiveModifiers, " + ") .. " + " .. ModName .. " + ..." else ModName .. " + ..."
                    KeyPicker:Display(text)
                end

                local NextInput = nil
                local Released = false

                local BeganConn
                local EndedConn

                BeganConn = UserInputService.InputBegan:Connect(function(InputObj)
                    if UserInputService:GetFocusedTextBox() ~= nil then
                        return
                    end
                    if IsValidInput(InputObj) then
                        NextInput = InputObj
                    end
                end)

                EndedConn = UserInputService.InputEnded:Connect(function(InputObj)
                    if InputObj.KeyCode == CurrentInput.KeyCode then
                        Released = true
                    end
                end)

                repeat
                    task.wait()
                until Released or NextInput or UserInputService:GetFocusedTextBox() ~= nil or Library.Unloaded

                if BeganConn then BeganConn:Disconnect() end
                if EndedConn then EndedConn:Disconnect() end

                if UserInputService:GetFocusedTextBox() ~= nil or Library.Unloaded then
                    SetPickingState(false)
                    return
                end

                if Released then
                    break -- Use modifier key as bind
                elseif NextInput then
                    -- Add another modifier or continue to normal key
                    local OldModName = ModifiersInput[CurrentInput.KeyCode]
                    if OldModName and not table.find(ActiveModifiers, OldModName) then
                        ActiveModifiers[#ActiveModifiers + 1] = OldModName
                    end

                    CurrentInput = NextInput
                    if CurrentInput.KeyCode == Enum.KeyCode.Escape then
                        break
                    end
                end
            end

            local Key = "Unknown"
            if SpecialKeysInput[CurrentInput.UserInputType] ~= nil then
                Key = SpecialKeysInput[CurrentInput.UserInputType]
            elseif CurrentInput.UserInputType == Enum.UserInputType.Keyboard then
                Key = CurrentInput.KeyCode == Enum.KeyCode.Escape and "None" or CurrentInput.KeyCode.Name
            end

            ActiveModifiers = if CurrentInput.KeyCode == Enum.KeyCode.Escape or Key == "Unknown" then {} else ActiveModifiers

            KeyPicker.Toggled = if ParentObj.Type == "Toggle" then ParentObj.Value else false
            KeyPicker:SetValue({ Key, KeyPicker.Mode, ActiveModifiers })

            repeat
                task.wait()
            until not IsInputDown(CurrentInput) or UserInputService:GetFocusedTextBox()

            SetPickingState(false)
        end))

        table.insert(KeyPicker.Connections, Picker.MouseButton2Click:Connect(function()
            if ParentObj.Disabled then
                return
            end

            MenuTable:Toggle()
        end))

        table.insert(KeyPicker.Connections, UserInputService.InputBegan:Connect(function(Input: InputObject)
            if Library.Unloaded then
                return
            end

            local IsMouse = IsMouseClickInput(Input)
            if
                ParentObj.Disabled
                or KeyPicker.Mode == "Always"
                or KeyPicker.Value == "Unknown"
                or KeyPicker.Value == "None"
                or Picking
                or Library.IsPicking
                or UserInputService:GetFocusedTextBox()
                or (IsMouse and Library.Toggled)
            then
                return
            end

            local Key = KeyPicker.Value
            local HoldingModifiers = AreModifiersHeld(KeyPicker.Modifiers)
            local HoldingKey = false

            if
                Key
                and HoldingModifiers == true
                and (
                    SpecialKeysInput[Input.UserInputType] == Key
                    or (Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode.Name == Key)
                )
            then
                HoldingKey = true
            end

            if HoldingKey then
                if KeyPicker.Mode == "Toggle" then
                    KeyPicker.Toggled = not KeyPicker.Toggled
                    KeyPicker:DoClick()
                elseif KeyPicker.Mode == "Press" then
                    KeyPicker:DoClick()
                elseif KeyPicker.Mode == "Hold" then
                    InputChanged = Input.Changed:Connect(function()
                        if KeyPicker:GetState() then
                            return
                        end

                        KeyPicker:Update()
                        if InputChanged and InputChanged.Connected then
                            InputChanged:Disconnect()
                            InputChanged = nil
                        end
                    end)
                end

                KeyPicker:Update()
            end
        end))

        KeyPicker:Update()

        if not ParentObj.Addons then
            ParentObj.Addons = {}
        end

        table.insert(ParentObj.Addons, KeyPicker)

        KeyPicker.Default = KeyPicker.Value
        KeyPicker.DefaultModifiers = table.clone(KeyPicker.Modifiers or {})

        function KeyPicker:Destroy()
            KeyPicker.Destroyed = true

            if SlideForwardConn then
                SlideForwardConn:Disconnect()
                SlideForwardConn = nil
            end

            if SlideBackConn then
                SlideBackConn:Disconnect()
                SlideBackConn = nil
            end

            if KeyPicker.Connections then
                for _, Connection in KeyPicker.Connections do
                    Connection:Disconnect()
                end
            end

            if KeybindsToggle and KeybindsToggle.Loaded then
                if KeybindsToggle.Holder then
                    KeybindsToggle.Holder:Destroy()
                end
                local KTIdx = table.find(Library.KeybindToggles, KeybindsToggle)
                if KTIdx then
                    table.remove(Library.KeybindToggles, KTIdx)
                end
            end

            if MenuTable then
                MenuTable:Destroy()
            end

            if IsForButton and SlideOverflow then
                if SlideForwardTween then
                    SlideForwardTween:Destroy()
                end

                if SlideBackTween then
                    SlideBackTween:Destroy()
                end
            end

            if Picker then
                Picker:Destroy()
            end

            if ParentObj and ParentObj.Addons then
                local AddonIdx = table.find(ParentObj.Addons, KeyPicker)

                if AddonIdx then
                    table.remove(ParentObj.Addons, AddonIdx)
                end
            end

            Options[Idx] = nil

            local KeybindMenu = Library.KeybindMenu
            if KeybindMenu and KeybindMenu.SettingsOpen then
                KeybindMenu:RefreshSettings()
            end
        end

        Options[Idx] = KeyPicker

        local KeybindMenu = Library.KeybindMenu
        if KeybindMenu and KeybindMenu.SettingsOpen then
            KeybindMenu:RefreshSettings()
        end

        return self
    end

    local HueSequenceTable = {}
    for Hue = 0, 1, 0.1 do
        table.insert(HueSequenceTable, ColorSequenceKeypoint.new(Hue, Color3.fromHSV(Hue, 1, 1)))
    end
    function Funcs:AddColorPicker(Idx, Info)
        if self.Destroyed then return nil end

        Info = Library:Validate(Info, Templates.ColorPicker)

        local ParentObj = self
        local ToggleLabel = ParentObj.TextLabel

        local ColorPicker = {
            Connections = {},
            Destroyed = false,

            Value = Info.Default,

            Transparency = Info.Transparency or 0,
            Title = Info.Title,

            Callback = Info.Callback,
            Changed = Info.Changed,

            Type = "ColorPicker",
        }
        ColorPicker.Hue, ColorPicker.Sat, ColorPicker.Vib = ColorPicker.Value:ToHSV()

        local Holder = New("TextButton", {
            BackgroundColor3 = ColorPicker.Value,
            Size = UDim2.fromOffset(21, 21),
            Text = "",
            Parent = ToggleLabel,
        })

        local HolderStroke = New("UIStroke", {
            Color = Library:GetDarkerColor(ColorPicker.Value),
            Parent = Holder,
        })

        local ColorPickerCorner = New("UICorner", {
            TopLeftRadius = UDim.new(0, Library.CornerRadius / 2),
            TopRightRadius = UDim.new(0, Library.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, Library.CornerRadius / 2),
            BottomLeftRadius = UDim.new(0, Library.CornerRadius / 2),
            Parent = Holder,
        }); table.insert(Library.SpecificCorners, ColorPickerCorner)

        local HolderTransparency = New("ImageLabel", {
            Image = CustomImageManager.GetAsset("TransparencyTexture"),
            ImageTransparency = (1 - ColorPicker.Transparency),
            ScaleType = Enum.ScaleType.Tile,
            Position = UDim2.new(0, -1, 0, -1),
            Size = UDim2.new(1, 2, 1, 2),
            TileSize = UDim2.fromOffset(9, 9),
            Parent = Holder,
        })

        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = HolderTransparency,
            })
        )

        --// Color Menu \\--
        local MapSize = Library.IsMobile and 140 or 200
        local BarWidth = 16
        local MenuWidth = MapSize + BarWidth + 6 + 12
        if Info.Transparency then
            MenuWidth += BarWidth + 6
        end

        local ColorMenu
        local FooterCorner
        ColorMenu = Library:AddContextMenu(
            Holder,
            UDim2.fromOffset(MenuWidth, 0),
            function()
                return { 0.5, Holder.AbsoluteSize.Y + 1.5 }
            end,
            1, function(Active: boolean)
                local Half = UDim.new(0, Library.CornerRadius / 2)
                local Zero = UDim.new(0, 0)

                ColorPickerCorner.TopLeftRadius = Half
                ColorPickerCorner.TopRightRadius = Half
                ColorPickerCorner.BottomRightRadius = Active and Zero or Half
                ColorPickerCorner.BottomLeftRadius = Active and Zero or Half

                local MenuCorner = ColorMenu and ColorMenu.Corner
                if MenuCorner then
                    MenuCorner.TopLeftRadius = Zero
                    MenuCorner.TopRightRadius = Half
                    MenuCorner.BottomRightRadius = Half
                    MenuCorner.BottomLeftRadius = Half
                end

                if FooterCorner then
                    FooterCorner.TopLeftRadius = Zero
                    FooterCorner.TopRightRadius = Zero
                    FooterCorner.BottomLeftRadius = Half
                    FooterCorner.BottomRightRadius = Half
                end
            end, false, "no_top_left")
        ColorMenu.List.Padding = UDim.new(0, 0)
        ColorPicker.ColorMenu = ColorMenu

        --// Content Holder \\--
        local ContentHolder = New("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            Parent = ColorMenu.Menu,
        })
        New("UIListLayout", {
            Padding = UDim.new(0, 8),
            Parent = ContentHolder,
        })
        New("UIPadding", {
            PaddingBottom = UDim.new(0, 6),
            PaddingLeft = UDim.new(0, 6),
            PaddingRight = UDim.new(0, 6),
            PaddingTop = UDim.new(0, 6),
            Parent = ContentHolder,
        })

        --// Footer \\--
        local FooterHeight = Library.IsMobile and 30 or 22

        local FooterBackground = New("Frame", {
            BackgroundColor3 = function()
                return Library:GetBetterColor(Library.Scheme.BackgroundColor, 4)
            end,
            Size = UDim2.new(1, 0, 0, FooterHeight),
            Parent = ColorMenu.Menu,
        })
        FooterCorner = New("UICorner", {
            TopLeftRadius = UDim.new(0, 0),
            TopRightRadius = UDim.new(0, 0),
            BottomLeftRadius = UDim.new(0, Library.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, Library.CornerRadius / 2),
            Parent = FooterBackground,
        })
        table.insert(Library.SpecificCorners, FooterCorner)
        Library:MakeLine(FooterBackground, {
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.new(1, 0, 0, 1),
        })

        local FooterBar = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Parent = FooterBackground,
        })
        New("UIPadding", {
            PaddingLeft = UDim.new(0, 6),
            PaddingRight = UDim.new(0, Info.Resizable and (FooterHeight + 4) or 6),
            Parent = FooterBar,
        })

        local FooterInfoLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            TextSize = 14,
            TextTransparency = 0.5,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Center,
            Parent = FooterBar,
        })

        local function RefreshFooterInfo()
            FooterInfoLabel.Text = string.format(
                "#%s • %d, %d, %d",
                ColorPicker.Value:ToHex(),
                math.floor(ColorPicker.Value.R * 255),
                math.floor(ColorPicker.Value.G * 255),
                math.floor(ColorPicker.Value.B * 255)
            )
        end
        RefreshFooterInfo()

        if typeof(ColorPicker.Title) == "string" then
            New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 8),
                Text = ColorPicker.Title,
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = ContentHolder,
            })
        end

        local ColorHolder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, MapSize),
            Parent = ContentHolder,
        })
        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6),
            Parent = ColorHolder,
        })

        --// Sat Map
        local SatVipMap = New("ImageButton", {
            BackgroundColor3 = ColorPicker.Value,
            Image = CustomImageManager.GetAsset("SaturationMap"),
            Size = UDim2.fromOffset(MapSize, MapSize),
            Parent = ColorHolder,
        })

        local SatVibCursor = New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = "WhiteColor",
            Size = UDim2.fromOffset(6, 6),
            Parent = SatVipMap,
        })
        New("UICorner", {
            CornerRadius = UDim.new(1, 0),
            Parent = SatVibCursor,
        })
        New("UIStroke", {
            Color = "DarkColor",
            Parent = SatVibCursor,
        })

        --// Hue
        local HueSelector = New("TextButton", {
            Size = UDim2.fromOffset(BarWidth, MapSize),
            Text = "",
            Parent = ColorHolder,
        })
        New("UIGradient", {
            Color = ColorSequence.new(HueSequenceTable),
            Rotation = 90,
            Parent = HueSelector,
        })

        local HueCursor = New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = "WhiteColor",
            BorderColor3 = "DarkColor",
            BorderSizePixel = 1,
            Position = UDim2.fromScale(0.5, ColorPicker.Hue),
            Size = UDim2.new(1, 2, 0, 1),
            Parent = HueSelector,
        })

        --// Alpha
        local TransparencySelector, TransparencyColor, TransparencyCursor
        if Info.Transparency then
            TransparencySelector = New("ImageButton", {
                Image = CustomImageManager.GetAsset("TransparencyTexture"),
                ScaleType = Enum.ScaleType.Tile,
                Size = UDim2.fromOffset(BarWidth, MapSize),
                TileSize = UDim2.fromOffset(8, 8),
                Parent = ColorHolder,
            })

            TransparencyColor = New("Frame", {
                BackgroundColor3 = ColorPicker.Value,
                Size = UDim2.fromScale(1, 1),
                Parent = TransparencySelector,
            })
            New("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 1),
                }),
                Parent = TransparencyColor,
            })

            TransparencyCursor = New("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = "WhiteColor",
                BorderColor3 = "DarkColor",
                BorderSizePixel = 1,
                Position = UDim2.fromScale(0.5, ColorPicker.Transparency),
                Size = UDim2.new(1, 2, 0, 1),
                Parent = TransparencySelector,
            })
        end

        --// Resizing \\--
        local ResizeGrabber
        if Info.Resizable then
            local BaseMapSize = 200
            local BaseBarWidth = BarWidth
            local BasePadding = 6
            local MinMapSize = 140

            ColorPicker.MapWidth = MapSize
            ColorPicker.MapHeight = MapSize

            local function GetBarWidth(MapWidth)
                return math.clamp(math.floor((MapWidth / BaseMapSize) * BaseBarWidth + 0.5), 12, 24)
            end

            local function GetContentWidth(MapWidth)
                local CurrentBarWidth = GetBarWidth(MapWidth)
                local Width = MapWidth + CurrentBarWidth + BasePadding
                if Info.Transparency then
                    Width += (CurrentBarWidth + BasePadding)
                end

                return Width + 12
            end

            local FixedVerticalOverhead = 6 + 6 + 8 + 20 + 8 + 20 + FooterHeight
            if typeof(ColorPicker.Title) == "string" then
                FixedVerticalOverhead += 8 + 8
            end

            local function ClampToViewport(NewWidth, NewHeight)
                local Camera = workspace.CurrentCamera
                if not Camera then
                    return NewWidth, NewHeight
                end

                local ViewportSize = Camera.ViewportSize
                local ScreenMargin = 12

                local MaxWidth = ViewportSize.X - ColorMenu.Menu.AbsolutePosition.X - ScreenMargin
                local MaxHeight = ViewportSize.Y - ColorMenu.Menu.AbsolutePosition.Y - ScreenMargin - FixedVerticalOverhead

                while NewWidth > MinMapSize and GetContentWidth(NewWidth) > MaxWidth do
                    NewWidth -= 4
                end

                if NewHeight > MaxHeight then
                    NewHeight = math.max(MinMapSize, math.floor(MaxHeight))
                end

                return NewWidth, NewHeight
            end

            local function UpdateColorMenuSize(NewWidth, NewHeight)
                NewWidth = math.max(MinMapSize, math.floor(NewWidth + 0.5))
                NewHeight = math.max(MinMapSize, math.floor(NewHeight + 0.5))
                NewWidth, NewHeight = ClampToViewport(NewWidth, NewHeight)

                if NewWidth == ColorPicker.MapWidth and NewHeight == ColorPicker.MapHeight then
                    return
                end

                local CurrentBarWidth = GetBarWidth(NewWidth)
                local CursorSize = math.clamp(math.floor((math.min(NewWidth, NewHeight) / BaseMapSize) * 6 + 0.5), 4, 10)

                ColorHolder.Size = UDim2.new(1, 0, 0, NewHeight)
                SatVipMap.Size = UDim2.fromOffset(NewWidth, NewHeight)
                SatVibCursor.Size = UDim2.fromOffset(CursorSize, CursorSize)
                HueSelector.Size = UDim2.new(0, CurrentBarWidth, 0, NewHeight)

                if TransparencySelector then
                    TransparencySelector.Size = UDim2.new(0, CurrentBarWidth, 0, NewHeight)
                end

                ColorPicker.MapWidth = NewWidth
                ColorPicker.MapHeight = NewHeight
                ColorMenu:SetSize(UDim2.new(0, GetContentWidth(NewWidth), 0, 0))
            end

            ResizeGrabber = New("TextButton", {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -Library.CornerRadius / 4, 0, 0),
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Text = "",
                Parent = FooterBackground,
            })
            Library:CreateIcon(ResizeIcon, {
                ImageColor3 = "FontColor",
                ImageTransparency = 0.5,
                Position = UDim2.fromOffset(2, 2),
                Size = UDim2.new(1, -4, 1, -4),
                Parent = ResizeGrabber,
            })

            table.insert(ColorPicker.Connections, ResizeGrabber.InputBegan:Connect(function(Input: InputObject)
                Library.CantDragForced = true
                local StartMouse = Vector2.new(Mouse.X, Mouse.Y)
                local StartWidth = ColorPicker.MapWidth
                local StartHeight = ColorPicker.MapHeight

                while IsDragInput(Input) and not ColorPicker.Destroyed do
                    local Delta = Vector2.new(Mouse.X, Mouse.Y) - StartMouse
                    UpdateColorMenuSize(StartWidth + Delta.X, StartHeight + Delta.Y)

                    RunService.RenderStepped:Wait()
                end

                Library.CantDragForced = false
            end))
        end

        local InfoHolder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 20),
            Parent = ContentHolder,
        })
        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            Padding = UDim.new(0, 8),
            Parent = InfoHolder,
        })

        local HueBox = New("TextBox", {
            BackgroundColor3 = "MainColor",
            ClearTextOnFocus = false,
            Size = UDim2.fromScale(1, 1),
            Text = "#??????",
            TextSize = 14,
            Parent = InfoHolder,
        })

        local HueBoxStroke = New("UIStroke", {
            Color = "OutlineColor",
            Parent = HueBox,
        })

        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = HueBox,
            })
        )

        local RgbBox = New("TextBox", {
            BackgroundColor3 = "MainColor",
            ClearTextOnFocus = false,
            Size = UDim2.fromScale(1, 1),
            Text = "?, ?, ?",
            TextSize = 14,
            Parent = InfoHolder,
        })

        local RgbBoxStroke = New("UIStroke", {
            Color = "OutlineColor",
            Parent = RgbBox,
        })

        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = RgbBox,
            })
        )

        --// Context Menu \\--
        local ContextMenu
        ContextMenu = Library:AddContextMenu(Holder, UDim2.fromOffset(93, 0), function()
            return { Holder.AbsoluteSize.X + 1.5, 0.5 }
        end, 1, function(Active: boolean)
            local Half = UDim.new(0, Library.CornerRadius / 2)
            local Zero = UDim.new(0, 0)

            ColorPickerCorner.TopLeftRadius = Half
            ColorPickerCorner.BottomLeftRadius = Half
            ColorPickerCorner.TopRightRadius = Active and Zero or Half
            ColorPickerCorner.BottomRightRadius = Active and Zero or Half

            local MenuCorner = ContextMenu and ContextMenu.Corner
            if MenuCorner then
                MenuCorner.TopLeftRadius = Zero
                MenuCorner.TopRightRadius = Half
                MenuCorner.BottomRightRadius = Half
                MenuCorner.BottomLeftRadius = Half
            end
        end, false, "no_top_left")
        ColorPicker.ContextMenu = ContextMenu
        ContextMenu.List.Padding = UDim.new(0, 6)
        do
            local function CreateButton(Text, Func)
                local Button = New("TextButton", {
                    BackgroundColor3 = "MainColor",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 21),
                    Text = Text,
                    TextSize = 14,
                    Parent = ContextMenu.Menu,
                })

                table.insert(ColorPicker.Connections, Button.MouseButton1Click:Connect(function()
                    Library:SafeCallback(Func)
                    ContextMenu:Close()
                end))

                table.insert(ColorPicker.Connections, Button.MouseEnter:Connect(function()
                    TweenService:Create(Button, Library.TweenInfo, {
                        BackgroundTransparency = 0.7,
                    }):Play()
                end))

                table.insert(ColorPicker.Connections, Button.MouseLeave:Connect(function()
                    TweenService:Create(Button, Library.TweenInfo, {
                        BackgroundTransparency = 1,
                    }):Play()
                end))
            end

            CreateButton("Copy color", function()
                Library.CopiedColor = { ColorPicker.Value, ColorPicker.Transparency }
            end)

            ColorPicker.SetValueRGB = function(...) end --// make luau lsp shut up
            CreateButton("Paste color", function()
                if not Library.CopiedColor then
                    return
                end

                ColorPicker:SetValueRGB(Library.CopiedColor[1], Library.CopiedColor[2])
            end)

            if setclipboard then
                CreateButton("Copy Hex", function()
                    setclipboard(tostring(ColorPicker.Value:ToHex()))
                end)

                CreateButton("Copy RGB", function()
                    setclipboard(table.concat({
                        math.floor(ColorPicker.Value.R * 255),
                        math.floor(ColorPicker.Value.G * 255),
                        math.floor(ColorPicker.Value.B * 255),
                    }, ", "))
                end)
            end
        end

        --// Copy/Paste Buttons \\--
        local ActionHolder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 20),
            Parent = ContentHolder,
        })
        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            Padding = UDim.new(0, 8),
            Parent = ActionHolder,
        })

        local CopyColorButton = New("TextButton", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromScale(1, 1),
            Text = "Copy color",
            TextSize = 14,
            Parent = ActionHolder,
        })
        New("UIStroke", {
            Color = "OutlineColor",
            Parent = CopyColorButton,
        })
        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = CopyColorButton,
            })
        )

        local PasteColorButton = New("TextButton", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromScale(1, 1),
            Text = "Paste color",
            TextSize = 14,
            Parent = ActionHolder,
        })
        New("UIStroke", {
            Color = "OutlineColor",
            Parent = PasteColorButton,
        })
        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = PasteColorButton,
            })
        )

        local CopyColorOriginalText = CopyColorButton.Text
        local PasteColorOriginalText = PasteColorButton.Text
        local CopyColorResetId = 0
        local PasteColorResetId = 0

        table.insert(ColorPicker.Connections, CopyColorButton.MouseEnter:Connect(function()
            TweenService:Create(CopyColorButton, Library.TweenInfo, {
                BackgroundColor3 = Library:GetBetterColor(Library.Scheme.MainColor, 10),
            }):Play()
        end))

        table.insert(ColorPicker.Connections, CopyColorButton.MouseLeave:Connect(function()
            TweenService:Create(CopyColorButton, Library.TweenInfo, {
                BackgroundColor3 = Library.Scheme.MainColor,
            }):Play()
        end))

        table.insert(ColorPicker.Connections, PasteColorButton.MouseEnter:Connect(function()
            TweenService:Create(PasteColorButton, Library.TweenInfo, {
                BackgroundColor3 = Library:GetBetterColor(Library.Scheme.MainColor, 10),
            }):Play()
        end))

        table.insert(ColorPicker.Connections, PasteColorButton.MouseLeave:Connect(function()
            TweenService:Create(PasteColorButton, Library.TweenInfo, {
                BackgroundColor3 = Library.Scheme.MainColor,
            }):Play()
        end))

        table.insert(ColorPicker.Connections, CopyColorButton.MouseButton1Click:Connect(function()
            Library.CopiedColor = { ColorPicker.Value, ColorPicker.Transparency }

            CopyColorResetId += 1
            local ThisResetId = CopyColorResetId
            CopyColorButton.Text = "Copied color"

            task.delay(1, function()
                if ColorPicker.Destroyed or ThisResetId ~= CopyColorResetId then
                    return
                end

                CopyColorButton.Text = CopyColorOriginalText
            end)
        end))

        table.insert(ColorPicker.Connections, PasteColorButton.MouseButton1Click:Connect(function()
            PasteColorResetId += 1
            local ThisResetId = PasteColorResetId

            if not Library.CopiedColor then
                PasteColorButton.Text = "Nothing to paste"
            else
                ColorPicker:SetValueRGB(Library.CopiedColor[1], Library.CopiedColor[2])
                PasteColorButton.Text = "Pasted color"
            end

            task.delay(1, function()
                if ColorPicker.Destroyed or ThisResetId ~= PasteColorResetId then
                    return
                end

                PasteColorButton.Text = PasteColorOriginalText
            end)
        end))

        --// End \\--
        function ColorPicker:SetHSVFromRGB(Color)
            ColorPicker.Hue, ColorPicker.Sat, ColorPicker.Vib = Color:ToHSV()
        end

        function ColorPicker:Display()
            if Library.Unloaded then
                return
            end

            ColorPicker.Value = Color3.fromHSV(ColorPicker.Hue, ColorPicker.Sat, ColorPicker.Vib)

            SatVipMap.BackgroundColor3 = Color3.fromHSV(ColorPicker.Hue, 1, 1)
            if TransparencyColor then
                TransparencyColor.BackgroundColor3 = ColorPicker.Value
            end

            SatVibCursor.Position = UDim2.fromScale(ColorPicker.Sat, 1 - ColorPicker.Vib)
            HueCursor.Position = UDim2.fromScale(0.5, ColorPicker.Hue)
            if TransparencyCursor then
                TransparencyCursor.Position = UDim2.fromScale(0.5, ColorPicker.Transparency)
            end

            HueBox.Text = "#" .. ColorPicker.Value:ToHex()
            RgbBox.Text = table.concat({
                math.floor(ColorPicker.Value.R * 255),
                math.floor(ColorPicker.Value.G * 255),
                math.floor(ColorPicker.Value.B * 255),
            }, ", ")

            RefreshFooterInfo()
        end

        local function ApplyHolderVisual(Disabled: boolean)
            Holder.Active = not Disabled
            HolderStroke.Transparency = Disabled and 0.5 or 0
            Holder.BackgroundTransparency = Disabled and 0.5 or 0

            if Disabled then
                Holder.BackgroundColor3 = ColorPicker.Value:Lerp(Library.Scheme.BackgroundColor, 0.5)
                HolderTransparency.ImageTransparency = math.clamp((1 - ColorPicker.Transparency) + 0.5, 0, 1)
            else
                Holder.BackgroundColor3 = ColorPicker.Value
                HolderStroke.Color = Library:GetDarkerColor(ColorPicker.Value)
                HolderTransparency.ImageTransparency = (1 - ColorPicker.Transparency)
            end
        end

        function ColorPicker:RunChanged()
            if ParentObj.Disabled then
                return
            end

            Library:SafeCallback(ColorPicker.Callback, ColorPicker.Value)
            Library:SafeCallback(ColorPicker.Changed, ColorPicker.Value)
        end

        function ColorPicker:Update()
            ColorPicker:Display()

            local Disabled = ParentObj.Disabled == true
            ApplyHolderVisual(Disabled)

            if Disabled then
                if ColorMenu.Active then
                    ColorMenu:Close()
                end

                if ContextMenu.Active then
                    ContextMenu:Close()
                end
            end

            ColorPicker:RunChanged()
        end

        function ColorPicker:OnChanged(Func)
            ColorPicker.Changed = Func
        end

        function ColorPicker:SetValue(HSV, Transparency)
            if typeof(HSV) == "Color3" then
                ColorPicker:SetValueRGB(HSV, Transparency)
                return
            end

            local Color = Color3.fromHSV(HSV[1], HSV[2], HSV[3])
            ColorPicker.Transparency = Info.Transparency and Transparency or 0
            ColorPicker:SetHSVFromRGB(Color)
            ColorPicker:Update()
        end

        function ColorPicker:SetValueRGB(Color, Transparency)
            ColorPicker.Transparency = Info.Transparency and Transparency or 0
            ColorPicker:SetHSVFromRGB(Color)
            ColorPicker:Update()
        end

        table.insert(ColorPicker.Connections, Holder.MouseButton1Click:Connect(function()
            if ParentObj.Disabled then
                return
            end

            ColorMenu:Toggle()
        end))

        table.insert(ColorPicker.Connections, Holder.MouseButton2Click:Connect(function()
            if ParentObj.Disabled then
                return
            end

            ContextMenu:Toggle()
        end))

        table.insert(ColorPicker.Connections, SatVipMap.InputBegan:Connect(function(Input: InputObject)
            while IsDragInput(Input) and not ColorPicker.Destroyed do
                local MinX = SatVipMap.AbsolutePosition.X
                local MaxX = MinX + SatVipMap.AbsoluteSize.X
                local LocationX = math.clamp(Mouse.X, MinX, MaxX)

                local MinY = SatVipMap.AbsolutePosition.Y
                local MaxY = MinY + SatVipMap.AbsoluteSize.Y
                local LocationY = math.clamp(Mouse.Y, MinY, MaxY)

                local OldSat = ColorPicker.Sat
                local OldVib = ColorPicker.Vib
                ColorPicker.Sat = (LocationX - MinX) / (MaxX - MinX)
                ColorPicker.Vib = 1 - ((LocationY - MinY) / (MaxY - MinY))

                if ColorPicker.Sat ~= OldSat or ColorPicker.Vib ~= OldVib then
                    ColorPicker:Update()
                end

                RunService.RenderStepped:Wait()
            end
        end))

        table.insert(ColorPicker.Connections, HueSelector.InputBegan:Connect(function(Input: InputObject)
            while IsDragInput(Input) and not ColorPicker.Destroyed do
                local Min = HueSelector.AbsolutePosition.Y
                local Max = Min + HueSelector.AbsoluteSize.Y
                local Location = math.clamp(Mouse.Y, Min, Max)

                local OldHue = ColorPicker.Hue
                ColorPicker.Hue = (Location - Min) / (Max - Min)

                if ColorPicker.Hue ~= OldHue then
                    ColorPicker:Update()
                end

                RunService.RenderStepped:Wait()
            end
        end))

        if TransparencySelector then
            table.insert(ColorPicker.Connections, TransparencySelector.InputBegan:Connect(function(Input: InputObject)
                while IsDragInput(Input) and not ColorPicker.Destroyed do
                    local Min = TransparencySelector.AbsolutePosition.Y
                    local Max = TransparencySelector.AbsolutePosition.Y + TransparencySelector.AbsoluteSize.Y
                    local Location = math.clamp(Mouse.Y, Min, Max)

                    local OldTransparency = ColorPicker.Transparency
                    ColorPicker.Transparency = (Location - Min) / (Max - Min)

                    if ColorPicker.Transparency ~= OldTransparency then
                        ColorPicker:Update()
                    end

                    RunService.RenderStepped:Wait()
                end
            end))
        end

        table.insert(ColorPicker.Connections, HueBox.FocusLost:Connect(function(Enter)
            if not Enter then
                return
            end

            local Success, Color = pcall(Color3.fromHex, HueBox.Text)
            if Success and typeof(Color) == "Color3" then
                ColorPicker.Hue, ColorPicker.Sat, ColorPicker.Vib = Color:ToHSV()
            end

            ColorPicker:Update()
        end))

        table.insert(ColorPicker.Connections, RgbBox.FocusLost:Connect(function(Enter)
            if not Enter then
                return
            end

            local R, G, B = RgbBox.Text:match("(%d+),%s*(%d+),%s*(%d+)")
            if R and G and B then
                ColorPicker:SetHSVFromRGB(Color3.fromRGB(R, G, B))
            end

            ColorPicker:Update()
        end))

        for _, BoxPair in {
            { HueBox, HueBoxStroke },
            { RgbBox, RgbBoxStroke }
        } do
            local TextBoxInstance, Stroke = BoxPair[1], BoxPair[2]

            table.insert(ColorPicker.Connections, TextBoxInstance.Focused:Connect(function()
                Library.Registry[Stroke].Color = "AccentColor"
                TweenService:Create(Stroke, Library.TweenInfo, {
                    Color = Library.Scheme.AccentColor,
                }):Play()
            end))

            table.insert(ColorPicker.Connections, TextBoxInstance.FocusLost:Connect(function()
                Library.Registry[Stroke].Color = "OutlineColor"
                TweenService:Create(Stroke, Library.TweenInfo, {
                    Color = Library.Scheme.OutlineColor,
                }):Play()
            end))
        end

        ColorPicker:Update()

        if not ParentObj.Addons then
            ParentObj.Addons = {}
        end

        table.insert(ParentObj.Addons, ColorPicker)

        ColorPicker.Default = ColorPicker.Value

        function ColorPicker:Destroy()
            ColorPicker.Destroyed = true

            if ColorPicker.Connections then
                for _, Connection in ColorPicker.Connections do
                    Connection:Disconnect()
                end
            end

            if ColorMenu then
                ColorMenu:Destroy()
            end

            if ResizeGrabber then
                ResizeGrabber:Destroy()
            end

            if ContextMenu then
                ContextMenu:Destroy()
            end

            if Holder then
                Holder:Destroy()
            end

            if ParentObj and ParentObj.Addons then
                local AddonIdx = table.find(ParentObj.Addons, ColorPicker)

                if AddonIdx then
                    table.remove(ParentObj.Addons, AddonIdx)
                end
            end

            Options[Idx] = nil
        end

        Options[Idx] = ColorPicker

        return self
    end

    function Funcs:AddSettings(Info)
        if self.Destroyed then return nil end

        local ParentObj = self
        if ParentObj.Settings and not ParentObj.Settings.Destroyed then
            return ParentObj.Settings
        end

        Info = Library:Validate(Info, Templates.Settings)

        local Settings = {
            Connections = {},
            Destroyed = false,

            Elements = {},
            DependencyBoxes = {},

            Width = Info.Width,

            Type = "Settings",
            Parent = ParentObj,
        }

        local IsForButton = ParentObj.Type == "Button" or ParentObj.Type == "SubButton"
        local IsForContainer = ParentObj.Type == "Input" or ParentObj.Type == "Dropdown"
        local ParentContainer = IsForContainer and ParentObj.Container or nil

        local Gear = New("TextButton", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromOffset(18, 18),
            Text = "",
        })

        New("UIStroke", {
            Color = "OutlineColor",
            Parent = Gear,
        })

        local GearCorner = New("UICorner", {
            TopLeftRadius = UDim.new(0, Library.CornerRadius / 2),
            TopRightRadius = UDim.new(0, Library.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, Library.CornerRadius / 2),
            BottomLeftRadius = UDim.new(0, Library.CornerRadius / 2),
            Parent = Gear,
        }); table.insert(Library.SpecificCorners, GearCorner)

        New("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 3),
            PaddingRight = UDim.new(0, 3),
            PaddingTop = UDim.new(0, 3),
            Parent = Gear,
        })

        local Icon = Library:CreateIcon(SettingsIcon, {
            ImageColor3 = "FontColor",
            ImageTransparency = 0.5,
            Size = UDim2.fromScale(1, 1),
            Parent = Gear,
        })

        if IsForButton then
            New("UIFlexItem", {
                FlexMode = Enum.UIFlexMode.None,
                Parent = Gear,
            })

            Gear.LayoutOrder = ParentObj.Base.LayoutOrder + 1
            Gear.Size = UDim2.new(0, 21, 1, 0)
            Gear.Parent = ParentObj.Base.Parent
        elseif IsForContainer then
            local Height = ParentContainer.Size.Y.Offset
            ParentContainer.Size = UDim2.new(1, -(Height + 6), 0, Height)

            Gear.AnchorPoint = Vector2.new(1, 1)
            Gear.Position = UDim2.fromScale(1, 1)
            Gear.Size = UDim2.fromOffset(Height, Height)
            Gear.Parent = ParentObj.Holder
        else
            Gear.Size = UDim2.fromOffset(21, 21)
            Gear.Parent = ParentObj.TextLabel
        end

        local function GetMenuSize()
            if typeof(Settings.Width) == "number" then
                return UDim2.fromOffset(Settings.Width, 0)
            end

            if not Library.WindowContainer then
                return UDim2.fromOffset(200, 0)
            end

            local Width = (Library.WindowContainer.AbsoluteSize.X / Library.DPIScale - 12) / 2 - 7
            return UDim2.fromOffset(math.floor(Width), 0)
        end

        local SettingsMenu; SettingsMenu = Library:AddContextMenu(Gear, GetMenuSize, function()
            return { 0.5, Gear.AbsoluteSize.Y + 1.5 }
        end, 1, function(Active: boolean)
            local Half = UDim.new(0, Library.CornerRadius / 2)
            local Zero = UDim.new(0, 0)

            GearCorner.TopLeftRadius = Half
            GearCorner.TopRightRadius = Half
            GearCorner.BottomRightRadius = Active and Zero or Half
            GearCorner.BottomLeftRadius = Active and Zero or Half

            local MenuCorner = SettingsMenu and SettingsMenu.Corner
            if MenuCorner then
                MenuCorner.TopLeftRadius = Zero
                MenuCorner.TopRightRadius = Half
                MenuCorner.BottomRightRadius = Half
                MenuCorner.BottomLeftRadius = Half
            end

            if ParentObj.Disabled then
                return
            end

            SetIconProperties(Icon, { ImageTransparency = Active and 0 or 0.5 })
        end, false, "no_top_left")
        Settings.Menu = SettingsMenu

        local Container = New("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            Parent = SettingsMenu.Menu,
        })
        New("UIListLayout", {
            Padding = UDim.new(0, 8),
            Parent = Container,
        })
        New("UIPadding", {
            PaddingBottom = UDim.new(0, 7),
            PaddingLeft = UDim.new(0, 7),
            PaddingRight = UDim.new(0, 7),
            PaddingTop = UDim.new(0, 7),
            Parent = Container,
        })

        Settings.Holder = Container
        Settings.Container = Container
        Settings.Gear = Gear

        function Settings:Resize() end

        function Settings:SetWidth(Width: number?)
            if Width ~= nil then
                assert(typeof(Width) == "number", "Width must be a number or nil")
                assert(Width >= 0, "Width must be higher than 0")
            end

            Settings.Width = Width
            SettingsMenu:SetSize(GetMenuSize)
        end

        function Settings:Open()
            if ParentObj.Disabled then
                return
            end

            SettingsMenu:Open()
        end

        function Settings:Close()
            if not SettingsMenu.Active then
                return
            end

            CloseMenus(SettingsMenu)

            SettingsMenu:Close()
        end

        function Settings:Toggle()
            if SettingsMenu.Active then
                Settings:Close()
            else
                Settings:Open()
            end
        end

        function Settings:Update()
            local Disabled = ParentObj.Disabled == true

            Gear.Active = not Disabled
            Gear.BackgroundColor3 = Disabled and Library.Scheme.BackgroundColor or Library.Scheme.MainColor
            Library.Registry[Gear].BackgroundColor3 = Disabled and "BackgroundColor" or "MainColor"
            SetIconProperties(Icon, { ImageTransparency = Disabled and 0.8 or (SettingsMenu.Active and 0 or 0.5) })

            if Disabled then
                Settings:Close()
            end
        end

        table.insert(Settings.Connections, Gear.MouseButton1Click:Connect(function()
            Settings:Toggle()
        end))

        table.insert(Settings.Connections, Gear.MouseEnter:Connect(function()
            if ParentObj.Disabled then
                return
            end

            TweenIcon(Icon, { ImageTransparency = 0 })
        end))

        table.insert(Settings.Connections, Gear.MouseLeave:Connect(function()
            if ParentObj.Disabled then
                return
            end

            TweenIcon(Icon, { ImageTransparency = SettingsMenu.Active and 0 or 0.5 })
        end))

        setmetatable(Settings, BaseGroupbox)

        function Settings:Destroy()
            Settings.Destroyed = true

            for _, Connection in Settings.Connections do
                Connection:Disconnect()
            end

            for Index = #Settings.Elements, 1, -1 do
                local Element = Settings.Elements[Index]
                if Element and Element.Destroy then
                    Element:Destroy()
                end
            end

            for Index = #Settings.DependencyBoxes, 1, -1 do
                local SubDepbox = Settings.DependencyBoxes[Index]
                if SubDepbox and SubDepbox.Destroy then
                    SubDepbox:Destroy()
                end
            end

            SettingsMenu:Destroy()

            if ParentContainer and ParentContainer.Parent then
                ParentContainer.Size = UDim2.new(1, 0, 0, ParentContainer.Size.Y.Offset)
            end

            if Gear then
                Gear:Destroy()
            end

            if ParentObj.Addons then
                local AddonIdx = table.find(ParentObj.Addons, Settings)
                if AddonIdx then
                    table.remove(ParentObj.Addons, AddonIdx)
                end
            end

            if ParentObj.Settings == Settings then
                ParentObj.Settings = nil
            end
        end

        if not ParentObj.Addons then
            ParentObj.Addons = {}
        end

        table.insert(ParentObj.Addons, Settings)
        ParentObj.Settings = Settings

        Settings:Update()

        return Settings
    end

    BaseAddons.__index = Funcs
    BaseAddons.__namecall = function(_, Key, ...)
        return Funcs[Key](...)
    end
end

do
    local Funcs = {}

    function Funcs:AddDivider(...)
        if self.Destroyed then return nil end

        local Params = select(1, ...)
        local Text
        local MarginTop = 0
        local MarginBottom = 0

        if typeof(Params) == "table" then
            Text = Params.Text
            MarginTop = Params.MarginTop or Params.Margin or 0
            MarginBottom = Params.MarginBottom or Params.Margin or 0
        elseif typeof(Params) == "string" then
            Text = Params
        end

        local Groupbox = self
        local Container = Groupbox.Container

        local Holder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 6 + MarginTop + MarginBottom),
            Parent = Container,
        })

        local InnerHolder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Parent = Holder,
        })

        New("UIPadding", {
            PaddingTop = UDim.new(0, MarginTop),
            PaddingBottom = UDim.new(0, MarginBottom),
            Parent = Holder,
        })

        if Text then
            local TextLabel = New("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = Text,
                TextSize = 14,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Center,
                Parent = InnerHolder,
            })

            local X, _ = Library:GetTextBounds(Text, TextLabel.FontFace, TextLabel.TextSize, TextLabel.AbsoluteSize.X / Library.DPIScale)
            local SizeX = X // 2 + 10

            New("Frame", {
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.new(0.5, -SizeX, 0, 2),
                Parent = InnerHolder,
            })
            New("Frame", {
                AnchorPoint = Vector2.new(1, 0.5),
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.fromScale(1, 0.5),
                Size = UDim2.new(0.5, -SizeX, 0, 2),
                Parent = InnerHolder,
            })
        else
            New("Frame", {
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.new(1, 0, 0, 2),
                Parent = InnerHolder,
            })
        end

        QueueResize(Groupbox)

        local Divider = {
            Connections = {},
            Destroyed = false,

            Holder = Holder,
            Text = Text,
            MarginTop = MarginTop,
            MarginBottom = MarginBottom,
            Type = "Divider",

            Parent = Groupbox,
        }

        function Divider:SetVisible(Value)
            Holder.Visible = Value == true
            QueueResize(Groupbox)
        end

        function Divider:Destroy()
            Divider.Destroyed = true

            if Divider.Connections then
                for _, Connection in Divider.Connections do
                    Connection:Disconnect()
                end
            end

            if Holder then
                Holder:Destroy()
            end

            local ElemIdx = table.find(Groupbox.Elements, Divider)
            if ElemIdx then
                table.remove(Groupbox.Elements, ElemIdx)
            end

            QueueResize(Groupbox)
        end

        table.insert(Groupbox.Elements, Divider)
        return Divider
    end

    function Funcs:AddLabel(...)
        if self.Destroyed then return nil end

        local Data = {}
        local Addons = {}

        local First = select(1, ...)
        local Second = select(2, ...)

        if typeof(First) == "table" or typeof(Second) == "table" then
            local Params = typeof(First) == "table" and First or Second

            Data.Text = Params.Text or ""
            Data.DoesWrap = Params.DoesWrap or false
            Data.Size = Params.Size or 14
            Data.Visible = if typeof(Params.Visible) == "boolean" then Params.Visible else true
            Data.Idx = typeof(Second) == "table" and First or nil
        else
            Data.Text = First or ""
            Data.DoesWrap = Second or false
            Data.Size = 14
            Data.Visible = true
            Data.Idx = select(3, ...) or nil
        end

        local Groupbox = self
        local Container = Groupbox.Container

        local Label = {
            Connections = {},
            Destroyed = false,

            Text = Data.Text,
            DoesWrap = Data.DoesWrap,

            Addons = Addons,

            Visible = Data.Visible,
            Type = "Label",

            Parent = Groupbox,
        }

        local TextLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            Text = Label.Text,
            TextSize = Data.Size,
            TextWrapped = Label.DoesWrap,
            TextXAlignment = Groupbox.IsKeyTab and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
            Visible = Label.Visible,
            Parent = Container,
        })

        function Label:Display()
            if not Label.DoesWrap then
                return
            end

            local Width = TextLabel.AbsoluteSize.X / Library.DPIScale
            if Width <= 0 then return end

            local _, Y = Library:GetTextBounds(Label.Text, TextLabel.FontFace, TextLabel.TextSize, Width)
            TextLabel.Size = UDim2.new(1, 0, 0, Y + 4)
        end

        function Label:SetVisible(Visible: boolean)
            Label.Visible = Visible

            TextLabel.Visible = Label.Visible
            QueueResize(Groupbox)
        end

        function Label:SetText(Text: string)
            Label.Text = Text
            TextLabel.Text = Text

            Label:Display()
            QueueResize(Groupbox)
        end

        if Label.DoesWrap then
            Label:Display()

            local Last = TextLabel.AbsoluteSize
            table.insert(Label.Connections, TextLabel:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                if TextLabel.AbsoluteSize == Last then
                    return
                end

                Label:Display()
                Last = TextLabel.AbsoluteSize

                QueueResize(Groupbox)
            end))
        else
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 6),
                Parent = TextLabel,
            })
        end

        QueueResize(Groupbox)

        Label.TextLabel = TextLabel
        Label.Container = Container
        if not Data.DoesWrap then
            setmetatable(Label, BaseAddons)
        end

        Label.Holder = TextLabel
        table.insert(Groupbox.Elements, Label)

        if Data.Idx then
            Labels[Data.Idx] = Label
        else
            table.insert(Labels, Label)
        end

        function Label:Destroy()
            Label.Destroyed = true

            if Label.Connections then
                for _, Connection in Label.Connections do
                    Connection:Disconnect()
                end
            end

            if Label.Addons then
                for Index = #Label.Addons, 1, -1 do
                    local Addon = table.remove(Label.Addons, Index)
                    if Addon and Addon.Destroy then
                        Addon:Destroy()
                    end
                end
            end

            if TextLabel then
                TextLabel:Destroy()
            end

            local ElemIdx = table.find(Groupbox.Elements, Label)
            if ElemIdx then
                table.remove(Groupbox.Elements, ElemIdx)
            end

            QueueResize(Groupbox)

            if Data.Idx then
                Labels[Data.Idx] = nil
            else
                local LblIdx = table.find(Labels, Label)

                if LblIdx then
                    table.remove(Labels, LblIdx)
                end
            end
        end

        return Label
    end

    function Funcs:AddButton(...)
        if self.Destroyed then return nil end

        local function GetInfo(...)
            local Info = {}

            local First = select(1, ...)
            local Second = select(2, ...)

            if typeof(First) == "table" or typeof(Second) == "table" then
                local Params = typeof(First) == "table" and First or Second

                Info.Text = Params.Text or ""
                Info.Func = Params.Func or Params.Callback or function() end
                Info.DoubleClick = Params.DoubleClick
                Info.Icon = Params.Icon or Params.IconName

                Info.Tooltip = Params.Tooltip
                Info.DisabledTooltip = Params.DisabledTooltip

                Info.Risky = Params.Risky or false
                Info.Disabled = Params.Disabled or false
                Info.Visible = if typeof(Params.Visible) == "boolean" then Params.Visible else true
                Info.Idx = typeof(Second) == "table" and First or nil
            else
                Info.Text = First or ""
                Info.Func = Second or function() end
                Info.DoubleClick = false
                Info.Icon = nil

                Info.Tooltip = nil
                Info.DisabledTooltip = nil

                Info.Risky = false
                Info.Disabled = false
                Info.Visible = true
                Info.Idx = select(3, ...) or nil
            end

            return Info
        end
        local Info = GetInfo(...)

        local Groupbox = self
        local Container = Groupbox.Container

        local Button = {
            Connections = {},
            Destroyed = false,

            Text = Info.Text,
            Func = Info.Func,
            DoubleClick = Info.DoubleClick,
            Icon = Info.Icon,

            Tooltip = Info.Tooltip,
            DisabledTooltip = Info.DisabledTooltip,
            TooltipTable = nil,

            Risky = Info.Risky,
            Disabled = Info.Disabled,
            Visible = Info.Visible,
            Locked = false,

            Base = nil,
            Stroke = nil,
            Content = nil,
            Label = nil,
            IconImage = nil,

            Addons = {},

            Tween = nil,
            Type = "Button",

            Parent = Groupbox,
        }

        local Holder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 21),
            Parent = Container,
        })

        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            Padding = UDim.new(0, 6),
            Parent = Holder,
        })

        local function ApplyButtonIcon(Button, IconName)
            local Content = Button.Content
            if not Content then
                return
            end

            local ParsedIcon = Library:GetCustomIcon(IconName)
            if ParsedIcon then
                Button.IconImage = if Button.IconImage then Library:ApplyIcon(Button.IconImage, ParsedIcon) else Library:CreateIcon(ParsedIcon, {
                    LayoutOrder = 0,
                    Size = UDim2.fromOffset(14, 14),
                    Parent = Content,
                })

                Button.IconImage.Visible = true
                SetIconProperties(Button.IconImage, {
                    ImageColor3 = if Button.Risky then "RedColor" elseif ParsedIcon.Custom then "WhiteColor" else "FontColor",
                    ImageTransparency = Button.Disabled and 0.8 or 0.4,
                })
            elseif Button.IconImage then
                Button.IconImage.Visible = false
            end
        end

        local function CreateButton(Button)
            local Base = New("TextButton", {
                Active = not Button.Disabled,
                BackgroundColor3 = Button.Disabled and "BackgroundColor" or "MainColor",
                LayoutOrder = Button.Type == "SubButton" and 2 or 0,
                Size = UDim2.fromScale(1, 1),
                Text = "",
                Visible = Button.Visible,
                Parent = Holder,
            })

            local Stroke = New("UIStroke", {
                Color = "OutlineColor",
                Transparency = Button.Disabled and 0.5 or 0,
                Parent = Base,
            })

            table.insert(
                Library.Corners,
                New("UICorner", {
                    CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                    Parent = Base,
                })
            )

            local Content = New("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(0, 16),
                Parent = Base,
            })
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 6),
                Parent = Content,
            })
            New("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
                Parent = Content,
            })

            Button.Content = Content
            Button.Label = New("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromOffset(0, 16),
                Text = Button.Text,
                TextSize = 14,
                TextTransparency = Button.Disabled and 0.8 or 0.4,
                Visible = Button.Text ~= "",
                Parent = Content,
            })

            if Button.Risky then
                Button.Label.TextColor3 = Library.Scheme.RedColor
                Library.Registry[Button.Label].TextColor3 = "RedColor"
            end

            ApplyButtonIcon(Button, Button.Icon)

            return Base, Stroke
        end

        local function InitEvents(Button)
            table.insert(Button.Connections, Button.Base.MouseEnter:Connect(function()
                if Button.Disabled then
                    return
                end

                Button.Tween = TweenService:Create(Button.Label, Library.TweenInfo, {
                    TextTransparency = 0,
                })
                Button.Tween:Play()

                if Button.IconImage and Button.IconImage.Visible then
                    TweenIcon(Button.IconImage, { ImageTransparency = 0 })
                end
            end))
            table.insert(Button.Connections, Button.Base.MouseLeave:Connect(function()
                if Button.Disabled then
                    return
                end

                Button.Tween = TweenService:Create(Button.Label, Library.TweenInfo, {
                    TextTransparency = 0.4,
                })
                Button.Tween:Play()

                if Button.IconImage and Button.IconImage.Visible then
                    TweenIcon(Button.IconImage, { ImageTransparency = 0.4 })
                end
            end))

            table.insert(Button.Connections, Button.Base.MouseButton1Click:Connect(function()
                if Button.Disabled or Button.Locked then
                    return
                end

                if Button.DoubleClick then
                    Button.Locked = true

                    local IconWasVisible = false
                    if Button.IconImage then
                        IconWasVisible = Button.IconImage.Visible
                        Button.IconImage.Visible = false
                    end

                    Button.Label.Text = "Are you sure?"
                    Button.Label.Visible = true
                    Button.Label.TextColor3 = Library.Scheme.AccentColor
                    Library.Registry[Button.Label].TextColor3 = "AccentColor"

                    local Clicked = WaitForEvent(Button.Base.MouseButton1Click, 0.5)

                    Button.Label.Text = Button.Text
                    Button.Label.Visible = Button.Text ~= ""
                    Button.Label.TextColor3 = Button.Risky and Library.Scheme.RedColor or Library.Scheme.FontColor
                    Library.Registry[Button.Label].TextColor3 = Button.Risky and "RedColor" or "FontColor"

                    if Button.IconImage then
                        Button.IconImage.Visible = IconWasVisible
                    end

                    if Clicked then
                        Library:SafeCallback(Button.Func)
                    end

                    RunService.RenderStepped:Wait()
                    Button.Locked = false
                    return
                end

                Library:SafeCallback(Button.Func)
            end))
        end

        Button.Base, Button.Stroke = CreateButton(Button)
        InitEvents(Button)

        function Button:AddButton(...)
            local Info = GetInfo(...)

            local SubButton = {
                Connections = {},
                Destroyed = false,

                Text = Info.Text,
                Func = Info.Func,
                DoubleClick = Info.DoubleClick,
                Icon = Info.Icon,

                Tooltip = Info.Tooltip,
                DisabledTooltip = Info.DisabledTooltip,
                TooltipTable = nil,

                Risky = Info.Risky,
                Disabled = Info.Disabled,
                Visible = Info.Visible,
                Locked = false,

                Base = nil,
                Stroke = nil,
                Content = nil,
                Label = nil,
                IconImage = nil,

                Addons = {},

                Tween = nil,
                Type = "SubButton",
            }

            Button.SubButton = SubButton
            SubButton.Base, SubButton.Stroke = CreateButton(SubButton)
            InitEvents(SubButton)

            function SubButton:UpdateColors()
                if Library.Unloaded then
                    return
                end

                StopTween(SubButton.Tween)

                SubButton.Base.BackgroundColor3 = SubButton.Disabled and Library.Scheme.BackgroundColor or Library.Scheme.MainColor
                SubButton.Label.TextTransparency = SubButton.Disabled and 0.8 or 0.4
                SubButton.Stroke.Transparency = SubButton.Disabled and 0.5 or 0

                if SubButton.IconImage and SubButton.IconImage.Visible then
                    SetIconProperties(SubButton.IconImage, { ImageTransparency = SubButton.Disabled and 0.8 or 0.4 })
                end

                Library.Registry[SubButton.Base].BackgroundColor3 = SubButton.Disabled and "BackgroundColor"
                    or "MainColor"
            end

            function SubButton:SetDisabled(Disabled: boolean)
                SubButton.Disabled = Disabled

                if SubButton.TooltipTable then
                    SubButton.TooltipTable.Disabled = SubButton.Disabled
                end

                SubButton.Base.Active = not SubButton.Disabled
                SubButton:UpdateColors()
                Library:UpdateAddons(SubButton)
            end

            function SubButton:SetVisible(Visible: boolean)
                SubButton.Visible = Visible

                SubButton.Base.Visible = SubButton.Visible
                QueueResize(Groupbox)
            end

            function SubButton:SetText(Text: string)
                SubButton.Text = Text
                SubButton.Label.Text = Text
                SubButton.Label.Visible = Text ~= ""
            end

            function SubButton:SetIcon(Icon: string?)
                SubButton.Icon = Icon
                ApplyButtonIcon(SubButton, Icon)
            end

            if typeof(SubButton.Tooltip) == "string" or typeof(SubButton.DisabledTooltip) == "string" then
                SubButton.TooltipTable =
                    Library:AddTooltip(SubButton.Tooltip, SubButton.DisabledTooltip, SubButton.Base)
                SubButton.TooltipTable.Disabled = SubButton.Disabled
            end

            SubButton:UpdateColors()

            if Info.Idx then
                Buttons[Info.Idx] = SubButton
            else
                table.insert(Buttons, SubButton)
            end

            SubButton.AddKeyPicker = BaseAddons.__index.AddKeyPicker
            SubButton.AddSettings = BaseAddons.__index.AddSettings

            function SubButton:Destroy()
                SubButton.Destroyed = true

                if SubButton.Connections then
                    for _, Connection in SubButton.Connections do
                        Connection:Disconnect()
                    end
                end

                if SubButton.Addons then
                    for Index = #SubButton.Addons, 1, -1 do
                        local Addon = table.remove(SubButton.Addons, Index)
                        if Addon and Addon.Destroy then
                            Addon:Destroy()
                        end
                    end
                end

                if SubButton.TooltipTable then
                    SubButton.TooltipTable:Destroy()
                end

                if SubButton.Tween then
                    SubButton.Tween:Destroy()
                end

                if SubButton.Base then
                    SubButton.Base:Destroy()
                end

                if Info.Idx then
                    Buttons[Info.Idx] = nil
                else
                    local BIdx = table.find(Buttons, SubButton)

                    if BIdx then
                        table.remove(Buttons, BIdx)
                    end
                end
            end

            return SubButton
        end

        function Button:UpdateColors()
            if Library.Unloaded then
                return
            end

            StopTween(Button.Tween)

            Button.Base.BackgroundColor3 = Button.Disabled and Library.Scheme.BackgroundColor or Library.Scheme.MainColor
            Button.Label.TextTransparency = Button.Disabled and 0.8 or 0.4
            Button.Stroke.Transparency = Button.Disabled and 0.5 or 0

            if Button.IconImage and Button.IconImage.Visible then
                SetIconProperties(Button.IconImage, { ImageTransparency = Button.Disabled and 0.8 or 0.4 })
            end

            Library.Registry[Button.Base].BackgroundColor3 = Button.Disabled and "BackgroundColor" or "MainColor"
        end

        function Button:SetDisabled(Disabled: boolean)
            Button.Disabled = Disabled

            if Button.TooltipTable then
                Button.TooltipTable.Disabled = Button.Disabled
            end

            Button.Base.Active = not Button.Disabled
            Button:UpdateColors()
            Library:UpdateAddons(Button)
        end

        function Button:SetVisible(Visible: boolean)
            Button.Visible = Visible

            Holder.Visible = Button.Visible
            QueueResize(Groupbox)
        end

        function Button:SetText(Text: string)
            Button.Text = Text
            Button.Label.Text = Text
            Button.Label.Visible = Text ~= ""
        end

        function Button:SetIcon(Icon: string?)
            Button.Icon = Icon
            ApplyButtonIcon(Button, Icon)
        end

        if typeof(Button.Tooltip) == "string" or typeof(Button.DisabledTooltip) == "string" then
            Button.TooltipTable = Library:AddTooltip(Button.Tooltip, Button.DisabledTooltip, Button.Base)
            Button.TooltipTable.Disabled = Button.Disabled
        end

        Button:UpdateColors()
        QueueResize(Groupbox)

        Button.Holder = Holder
        table.insert(Groupbox.Elements, Button)

        if Info.Idx then
            Buttons[Info.Idx] = Button
        else
            table.insert(Buttons, Button)
        end

        Button.AddKeyPicker = BaseAddons.__index.AddKeyPicker
        Button.AddSettings = BaseAddons.__index.AddSettings

        function Button:Destroy()
            Button.Destroyed = true

            if Button.Connections then
                for _, Connection in Button.Connections do
                    Connection:Disconnect()
                end
            end

            if Button.Addons then
                for Index = #Button.Addons, 1, -1 do
                    local Addon = table.remove(Button.Addons, Index)
                    if Addon and Addon.Destroy then
                        Addon:Destroy()
                    end
                end
            end

            if Button.TooltipTable then
                Button.TooltipTable:Destroy()
            end

            if Button.Tween then
                Button.Tween:Destroy()
            end

            if Button.SubButton then
                Button.SubButton:Destroy()
            end

            if Holder then
                Holder:Destroy()
            end

            local ElemIdx = table.find(Groupbox.Elements, Button)
            if ElemIdx then
                table.remove(Groupbox.Elements, ElemIdx)
            end

            QueueResize(Groupbox)

            if Info.Idx then
                Buttons[Info.Idx] = nil
            else
                local BIdx = table.find(Buttons, Button)

                if BIdx then
                    table.remove(Buttons, BIdx)
                end
            end
        end

        return Button
    end

    function Funcs:AddCheckbox(Idx, Info)
        if self.Destroyed then return nil end

        Info = Library:Validate(Info, Templates.Toggle)

        local Groupbox = self
        local Container = Groupbox.Container

        local Toggle = {
            Connections = {},
            Destroyed = false,

            Text = Info.Text,
            Value = Info.Default,

            Tooltip = Info.Tooltip,
            DisabledTooltip = Info.DisabledTooltip,
            TooltipTable = nil,

            Callback = Info.Callback,
            Changed = Info.Changed,

            Risky = Info.Risky,
            Disabled = Info.Disabled,
            Visible = Info.Visible,

            Addons = {},
            AnyKeyPickerPicking = false,

            Variant = "Checkbox",
            Type = "Toggle",

            Parent = Groupbox,
        }

        local Button = New("TextButton", {
            Active = not Toggle.Disabled,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            Text = "",
            Visible = Toggle.Visible,
            Parent = Container,
        })

        local Label = New("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(26, 0),
            Size = UDim2.new(1, -26, 1, 0),
            Text = Toggle.Text,
            TextSize = 14,
            TextTransparency = 0.4,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Button,
        })

        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            Parent = Label,
        })

        local Checkbox = New("Frame", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Parent = Button,
        })
        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = Checkbox,
            })
        )

        local CheckboxStroke = New("UIStroke", {
            Color = "OutlineColor",
            Parent = Checkbox,
        })

        local CheckImage = Library:CreateIcon(CheckIcon, {
            ImageColor3 = "FontColor",
            ImageTransparency = 1,
            Position = UDim2.fromOffset(2, 2),
            Size = UDim2.new(1, -4, 1, -4),
            Parent = Checkbox,
        })

        function Toggle:UpdateColors()
            Toggle:Display()
        end

        function Toggle:Display()
            if Library.Unloaded then
                return
            end

            CheckboxStroke.Transparency = Toggle.Disabled and 0.5 or 0

            if Toggle.Disabled then
                Label.TextTransparency = 0.8
                SetIconProperties(CheckImage, { ImageTransparency = Toggle.Value and 0.8 or 1 })

                Checkbox.BackgroundColor3 = Library.Scheme.BackgroundColor
                Library.Registry[Checkbox].BackgroundColor3 = "BackgroundColor"

                return
            end

            TweenService:Create(Label, Library.TweenInfo, {
                TextTransparency = Toggle.Value and 0 or 0.4,
            }):Play()
            TweenIcon(CheckImage, { ImageTransparency = Toggle.Value and 0 or 1 })

            Checkbox.BackgroundColor3 = Library.Scheme.MainColor
            Library.Registry[Checkbox].BackgroundColor3 = "MainColor"
        end

        function Toggle:OnChanged(Func)
            Toggle.Changed = Func
        end

        function Toggle:RunChanged()
            if Toggle.Disabled then
                return
            end

            Library:SafeCallback(Toggle.Callback, Toggle.Value)
            Library:SafeCallback(Toggle.Changed, Toggle.Value)
        end

        function Toggle:SetValue(Value)
            Toggle.Value = Value
            Toggle:Display()

            for _, Addon in Toggle.Addons do
                if Addon.Type == "KeyPicker" and Addon.SyncToggleState then
                    Addon.Toggled = Toggle.Value
                    Addon:Update()
                end
            end

            if not Toggle.Disabled then
                Library:UpdateDependencyBoxes()
            end

            if not Toggle.AnyKeyPickerPicking then
                Toggle:RunChanged()
            end
        end

        function Toggle:SetDisabled(Disabled: boolean)
            Toggle.Disabled = Disabled

            if Toggle.TooltipTable then
                Toggle.TooltipTable.Disabled = Toggle.Disabled
            end

            Library:UpdateAddons(Toggle)

            Button.Active = not Toggle.Disabled
            Toggle:Display()

            Library:UpdateDependencyBoxes()
        end

        function Toggle:SetVisible(Visible: boolean)
            Toggle.Visible = Visible

            Button.Visible = Toggle.Visible
            QueueResize(Groupbox)
        end

        function Toggle:SetText(Text: string)
            Toggle.Text = Text
            Label.Text = Text
        end

        table.insert(Toggle.Connections, Button.MouseButton1Click:Connect(function()
            if Toggle.Disabled then
                return
            end

            Toggle:SetValue(not Toggle.Value)
        end))

        if typeof(Toggle.Tooltip) == "string" or typeof(Toggle.DisabledTooltip) == "string" then
            Toggle.TooltipTable = Library:AddTooltip(Toggle.Tooltip, Toggle.DisabledTooltip, Button)
            Toggle.TooltipTable.Disabled = Toggle.Disabled
        end

        if Toggle.Risky then
            Label.TextColor3 = Library.Scheme.RedColor
            Library.Registry[Label].TextColor3 = "RedColor"
        end

        Toggle:Display()
        QueueResize(Groupbox)

        Toggle.TextLabel = Label
        Toggle.Container = Container
        setmetatable(Toggle, BaseAddons)

        Toggle.Holder = Button
        table.insert(Groupbox.Elements, Toggle)

        Toggle.Default = Toggle.Value

        Toggles[Idx] = Toggle

        function Toggle:Destroy()
            Toggle.Destroyed = true

            if Toggle.Connections then
                for _, Connection in Toggle.Connections do
                    Connection:Disconnect()
                end
            end

            if Toggle.TooltipTable then
                Toggle.TooltipTable:Destroy()
            end

            if Button then
                Button:Destroy()
            end

            if Toggle.Addons then
                for Index = #Toggle.Addons, 1, -1 do
                    local Addon = table.remove(Toggle.Addons, Index)
                    if Addon and Addon.Destroy then
                        Addon:Destroy()
                    end
                end
            end

            local ElemIdx = table.find(Groupbox.Elements, Toggle)
            if ElemIdx then
                table.remove(Groupbox.Elements, ElemIdx)
            end

            QueueResize(Groupbox)
            Toggles[Idx] = nil
        end

        return Toggle
    end

    function Funcs:AddToggle(Idx, Info)
        if self.Destroyed then return nil end

        if Library.ForceCheckbox then
            return Funcs.AddCheckbox(self, Idx, Info)
        end

        Info = Library:Validate(Info, Templates.Toggle)

        local Groupbox = self
        local Container = Groupbox.Container

        local Toggle = {
            Connections = {},
            Destroyed = false,

            Text = Info.Text,
            Value = Info.Default,

            Tooltip = Info.Tooltip,
            DisabledTooltip = Info.DisabledTooltip,
            TooltipTable = nil,

            Callback = Info.Callback,
            Changed = Info.Changed,

            Risky = Info.Risky,
            Disabled = Info.Disabled,
            Visible = Info.Visible,

            Addons = {},
            AnyKeyPickerPicking = false,

            Variant = "Switch",
            Type = "Toggle",

            Parent = Groupbox,
        }

        local Button = New("TextButton", {
            Active = not Toggle.Disabled,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            Text = "",
            Visible = Toggle.Visible,
            Parent = Container,
        })

        local Label = New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, -38, 1, 0),
            Text = Toggle.Text,
            TextSize = 14,
            TextTransparency = 0.4,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Button,
        })

        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            Parent = Label,
        })

        local Switch = New("Frame", {
            AnchorPoint = Vector2.new(1, 0),
            BackgroundColor3 = "MainColor",
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromOffset(32, 18),
            Parent = Button,
        })
        New("UICorner", {
            CornerRadius = UDim.new(1, 0),
            Parent = Switch,
        })
        New("UIPadding", {
            PaddingBottom = UDim.new(0, 2),
            PaddingLeft = UDim.new(0, 2),
            PaddingRight = UDim.new(0, 2),
            PaddingTop = UDim.new(0, 2),
            Parent = Switch,
        })
        local SwitchStroke = New("UIStroke", {
            Color = "OutlineColor",
            Parent = Switch,
        })

        local Ball = New("Frame", {
            BackgroundColor3 = "FontColor",
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Parent = Switch,
        })
        New("UICorner", {
            CornerRadius = UDim.new(1, 0),
            Parent = Ball,
        })

        function Toggle:UpdateColors()
            Toggle:Display()
        end

        function Toggle:Display()
            if Library.Unloaded then
                return
            end

            local Offset = Toggle.Value and 1 or 0

            Switch.BackgroundTransparency = Toggle.Disabled and 0.75 or 0
            SwitchStroke.Transparency = Toggle.Disabled and 0.75 or 0

            Switch.BackgroundColor3 = Toggle.Value and Library.Scheme.AccentColor or Library.Scheme.MainColor
            SwitchStroke.Color = Toggle.Value and Library.Scheme.AccentColor or Library.Scheme.OutlineColor

            Library.Registry[Switch].BackgroundColor3 = Toggle.Value and "AccentColor" or "MainColor"
            Library.Registry[SwitchStroke].Color = Toggle.Value and "AccentColor" or "OutlineColor"

            if Toggle.Disabled then
                Label.TextTransparency = 0.8
                Ball.AnchorPoint = Vector2.new(Offset, 0)
                Ball.Position = UDim2.fromScale(Offset, 0)

                Ball.BackgroundColor3 = Library:GetDarkerColor(Library.Scheme.FontColor)
                Library.Registry[Ball].BackgroundColor3 = function()
                    return Library:GetDarkerColor(Library.Scheme.FontColor)
                end

                return
            end

            TweenService:Create(Label, Library.TweenInfo, {
                TextTransparency = Toggle.Value and 0 or 0.4,
            }):Play()
            TweenService:Create(Ball, Library.TweenInfo, {
                AnchorPoint = Vector2.new(Offset, 0),
                Position = UDim2.fromScale(Offset, 0),
            }):Play()

            Ball.BackgroundColor3 = Library.Scheme.FontColor
            Library.Registry[Ball].BackgroundColor3 = "FontColor"
        end

        function Toggle:OnChanged(Func)
            Toggle.Changed = Func
        end

        function Toggle:RunChanged()
            if Toggle.Disabled then
                return
            end

            Library:SafeCallback(Toggle.Callback, Toggle.Value)
            Library:SafeCallback(Toggle.Changed, Toggle.Value)
        end

        function Toggle:SetValue(Value)
            Toggle.Value = Value
            Toggle:Display()

            for _, Addon in Toggle.Addons do
                if Addon.Type == "KeyPicker" and Addon.SyncToggleState then
                    Addon.Toggled = Toggle.Value
                    Addon:Update()
                end
            end

            if not Toggle.Disabled then
                Library:UpdateDependencyBoxes()
            end

            if not Toggle.AnyKeyPickerPicking then
                Toggle:RunChanged()
            end
        end

        function Toggle:SetDisabled(Disabled: boolean)
            Toggle.Disabled = Disabled

            if Toggle.TooltipTable then
                Toggle.TooltipTable.Disabled = Toggle.Disabled
            end

            Library:UpdateAddons(Toggle)

            Button.Active = not Toggle.Disabled
            Toggle:Display()

            Library:UpdateDependencyBoxes()
        end

        function Toggle:SetVisible(Visible: boolean)
            Toggle.Visible = Visible

            Button.Visible = Toggle.Visible
            QueueResize(Groupbox)
        end

        function Toggle:SetText(Text: string)
            Toggle.Text = Text
            Label.Text = Text
        end

        table.insert(Toggle.Connections, Button.MouseButton1Click:Connect(function()
            if Toggle.Disabled then
                return
            end

            Toggle:SetValue(not Toggle.Value)
        end))

        if typeof(Toggle.Tooltip) == "string" or typeof(Toggle.DisabledTooltip) == "string" then
            Toggle.TooltipTable = Library:AddTooltip(Toggle.Tooltip, Toggle.DisabledTooltip, Button)
            Toggle.TooltipTable.Disabled = Toggle.Disabled
        end

        if Toggle.Risky then
            Label.TextColor3 = Library.Scheme.RedColor
            Library.Registry[Label].TextColor3 = "RedColor"
        end

        Toggle:Display()
        QueueResize(Groupbox)

        Toggle.TextLabel = Label
        Toggle.Container = Container
        setmetatable(Toggle, BaseAddons)

        Toggle.Holder = Button
        table.insert(Groupbox.Elements, Toggle)

        Toggle.Default = Toggle.Value

        Toggles[Idx] = Toggle

        function Toggle:Destroy()
            Toggle.Destroyed = true

            if Toggle.Connections then
                for _, Connection in Toggle.Connections do
                    Connection:Disconnect()
                end
            end

            if Toggle.TooltipTable then
                Toggle.TooltipTable:Destroy()
            end

            if Button then
                Button:Destroy()
            end

            if Toggle.Addons then
                for Index = #Toggle.Addons, 1, -1 do
                    local Addon = table.remove(Toggle.Addons, Index)
                    if Addon and Addon.Destroy then
                        Addon:Destroy()
                    end
                end
            end

            local ElemIdx = table.find(Groupbox.Elements, Toggle)
            if ElemIdx then
                table.remove(Groupbox.Elements, ElemIdx)
            end

            QueueResize(Groupbox)
            Toggles[Idx] = nil
        end

        return Toggle
    end

    function Funcs:AddInput(Idx, Info)
        if self.Destroyed then return nil end

        if typeof(Info) == "table" and (typeof(Info.VerifyValue) == "function" and Info.Finished ~= true) then
            Info.Finished = true
        end

        Info = Library:Validate(Info, Templates.Input)

        local Groupbox = self
        local Container = Groupbox.Container

        local Input = {
            Connections = {},
            Destroyed = false,

            Text = Info.Text,
            Value = Info.Default,

            Finished = Info.Finished,
            Numeric = Info.Numeric,
            ClearTextOnFocus = Info.ClearTextOnFocus,
            ClearTextOnBlur = Info.ClearTextOnBlur,
            Placeholder = Info.Placeholder,
            AllowEmpty = Info.AllowEmpty,
            EmptyReset = Info.EmptyReset,

            Tooltip = Info.Tooltip,
            DisabledTooltip = Info.DisabledTooltip,
            TooltipTable = nil,

            Callback = Info.Callback,
            Changed = Info.Changed,
            VerifyValue = Info.VerifyValue,

            Disabled = Info.Disabled,
            Visible = Info.Visible,

            Addons = {},

            Holder = nil,
            Label = nil,
            Container = nil,

            Type = "Input",
        }

        local Holder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 39),
            Visible = Input.Visible,
            Parent = Container,
        })

        local Label = New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 14),
            Text = Input.Text,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Holder,
        })

        local Box = New("TextBox", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            ClearTextOnFocus = not Input.Disabled and Input.ClearTextOnFocus,
            PlaceholderText = Input.Placeholder,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 21),
            Text = Input.Value,
            TextEditable = not Input.Disabled,
            TextScaled = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Holder,
        })

        New("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 4),
            Parent = Box,
        })

        local BoxStroke = New("UIStroke", {
            Color = "OutlineColor",
            Parent = Box,
        })

        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = Box,
            })
        )

        function Input:UpdateColors()
            if Library.Unloaded then
                return
            end

            Label.TextTransparency = Input.Disabled and 0.8 or 0
            Box.TextTransparency = Input.Disabled and 0.8 or 0
            BoxStroke.Transparency = Input.Disabled and 0.5 or 0

            Box.BackgroundColor3 = Input.Disabled and Library.Scheme.BackgroundColor or Library.Scheme.MainColor
            Library.Registry[Box].BackgroundColor3 = Input.Disabled and "BackgroundColor" or "MainColor"
        end

        function Input:OnChanged(Func)
            Input.Changed = Func
        end

        function Input:RunChanged()
            if Input.Disabled then
                return
            end

            Library:SafeCallback(Input.Callback, Input.Value)
            Library:SafeCallback(Input.Changed, Input.Value)
        end

        function Input:SetValue(Text)
            if not Input.AllowEmpty and Trim(Text) == "" then
                Text = Input.EmptyReset
            end

            if Info.MaxLength and #Text > Info.MaxLength then
                Text = Text:sub(1, Info.MaxLength)
            end

            if Input.Numeric then
                if #tostring(Text) > 0 and not tonumber(Text) then
                    Text = Input.Value
                end
            end

            if typeof(Info.VerifyValue) == "function" and (Text ~= Input.EmptyReset and Info.VerifyValue(Text) ~= true) then
                Text = Input.EmptyReset
            end

            Input.Value = Text
            Box.Text = Text

            Input:RunChanged()
        end

        function Input:SetDisabled(Disabled: boolean)
            Input.Disabled = Disabled

            if Input.TooltipTable then
                Input.TooltipTable.Disabled = Input.Disabled
            end

            Box.ClearTextOnFocus = not Input.Disabled and Input.ClearTextOnFocus
            Box.TextEditable = not Input.Disabled
            Input:UpdateColors()

            Library:UpdateAddons(Input)
        end

        function Input:SetVisible(Visible: boolean)
            Input.Visible = Visible

            Holder.Visible = Input.Visible
            QueueResize(Groupbox)
        end

        function Input:SetText(Text: string)
            Input.Text = Text
            Label.Text = Text
        end

        if Input.Finished then
            table.insert(Input.Connections, Box.FocusLost:Connect(function(Enter)
                if not Enter then
                    if Input.ClearTextOnBlur then
                        Box.Text = Input.Value
                    end

                    return
                end

                Input:SetValue(Box.Text)
            end))
        else
            table.insert(Input.Connections, Box:GetPropertyChangedSignal("Text"):Connect(function()
                if Box.Text == Input.Value then return end

                Input:SetValue(Box.Text)
            end))
        end

        table.insert(Input.Connections, Box.Focused:Connect(function()
            if Input.Disabled then
                return
            end

            Library.Registry[BoxStroke].Color = "AccentColor"
            TweenService:Create(BoxStroke, Library.TweenInfo, {
                Color = Library.Scheme.AccentColor,
            }):Play()
        end))

        table.insert(Input.Connections, Box.FocusLost:Connect(function()
            if Input.Disabled then
                return
            end

            Library.Registry[BoxStroke].Color = "OutlineColor"
            TweenService:Create(BoxStroke, Library.TweenInfo, {
                Color = Library.Scheme.OutlineColor,
            }):Play()
        end))

        if typeof(Input.Tooltip) == "string" or typeof(Input.DisabledTooltip) == "string" then
            Input.TooltipTable = Library:AddTooltip(Input.Tooltip, Input.DisabledTooltip, Box)
            Input.TooltipTable.Disabled = Input.Disabled
        end

        QueueResize(Groupbox)

        Input.Holder = Holder
        Input.Label = Label
        Input.Container = Box

        Input.AddSettings = BaseAddons.__index.AddSettings
        table.insert(Groupbox.Elements, Input)

        Input.Default = Input.Value
        if typeof(Info.VerifyValue) == "function" and (Input.Default ~= Input.EmptyReset and Info.VerifyValue(Input.Default) ~= true) then
            Input:SetValue(Input.EmptyReset)
            Input.Default = Input.EmptyReset
        end

        Input:UpdateColors()
        Options[Idx] = Input

        function Input:Destroy()
            Input.Destroyed = true

            if Input.Connections then
                for _, Connection in Input.Connections do
                    Connection:Disconnect()
                end
            end

            if Input.Addons then
                for Index = #Input.Addons, 1, -1 do
                    local Addon = table.remove(Input.Addons, Index)
                    if Addon and Addon.Destroy then
                        Addon:Destroy()
                    end
                end
            end

            if Input.TooltipTable then
                Input.TooltipTable:Destroy()
            end

            if Holder then
                Holder:Destroy()
            end

            local ElemIdx = table.find(Groupbox.Elements, Input)
            if ElemIdx then
                table.remove(Groupbox.Elements, ElemIdx)
            end

            QueueResize(Groupbox)
            Options[Idx] = nil
        end

        return Input
    end

    function Funcs:AddSlider(Idx, Info)
        if self.Destroyed then return nil end

        Info = Library:Validate(Info, Templates.Slider)

        local Groupbox = self
        local Container = Groupbox.Container

        local Slider = {
            Connections = {},
            Destroyed = false,

            Text = Info.Text,
            Value = Info.Default,

            Min = Info.Min,
            Max = Info.Max,

            Prefix = Info.Prefix,
            Suffix = Info.Suffix,
            Compact = Info.Compact,
            Rounding = Info.Rounding,
            HideMax = Info.HideMax,

            Tooltip = Info.Tooltip,
            DisabledTooltip = Info.DisabledTooltip,
            TooltipTable = nil,

            Callback = Info.Callback,
            Changed = Info.Changed,

            Disabled = Info.Disabled,
            Visible = Info.Visible,

            AllowRightClickInput = Info.AllowRightClickInput,

            Type = "Slider",
        }

        local Holder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, Info.Compact and 15 or 33),
            Visible = Slider.Visible,
            Parent = Container,
        })

        local SliderLabel
        if not Info.Compact then
            SliderLabel = New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 14),
                Text = Slider.Text,
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Holder,
            })
        end

        local Bar = New("TextButton", {
            Active = not Slider.Disabled,
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 15),
            Text = "",
            Parent = Holder,
        })

        New("UIStroke", {
            Color = "OutlineColor",
            Parent = Bar,
        })

        local DisplayLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            TextSize = 14,
            ZIndex = Bar.ZIndex + 2,
            Parent = Bar,
        })
        New("UIStroke", {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
            Color = GetTextStrokeColor,
            LineJoinMode = Enum.LineJoinMode.Miter,
            Parent = DisplayLabel,
        })

        local InputTextBox
        if Info.AllowRightClickInput then
            InputTextBox = New("TextBox", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = "",
                TextSize = 14,
                ZIndex = Bar.ZIndex + 3,
                Visible = false,
                ClearTextOnFocus = false,
                Parent = Bar,
            })
            New("UIStroke", {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
                Color = GetTextStrokeColor,
                LineJoinMode = Enum.LineJoinMode.Miter,
                Parent = InputTextBox,
            })
        end

        local Fill = New("Frame", {
            BackgroundColor3 = "AccentColor",
            Size = UDim2.fromScale(0.5, 1),
            ZIndex = Bar.ZIndex + 1,
            Parent = Bar,
        })

        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = Bar,
            })
        )

        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = Fill,
            })
        )

        function Slider:UpdateColors()
            if Library.Unloaded then
                return
            end

            if SliderLabel then
                SliderLabel.TextTransparency = Slider.Disabled and 0.8 or 0
            end
            DisplayLabel.TextTransparency = Slider.Disabled and 0.8 or 0

            if Info.AllowRightClickInput then
                InputTextBox.TextTransparency = Slider.Disabled and 0.8 or 0
            end

            Fill.BackgroundColor3 = Slider.Disabled and Library.Scheme.OutlineColor or Library.Scheme.AccentColor
            Library.Registry[Fill].BackgroundColor3 = Slider.Disabled and "OutlineColor" or "AccentColor"
        end

        function Slider:Display()
            if Library.Unloaded then
                return
            end

            local CustomDisplayText = nil
            if Info.FormatDisplayValue then
                CustomDisplayText = Info.FormatDisplayValue(Slider, Slider.Value)
            end

            if CustomDisplayText then
                DisplayLabel.Text = tostring(CustomDisplayText)
            else
                if Info.Compact then
                    DisplayLabel.Text =
                        string.format("%s: %s%s%s", Slider.Text, Slider.Prefix, Slider.Value, Slider.Suffix)
                elseif Info.HideMax then
                    DisplayLabel.Text = string.format("%s%s%s", Slider.Prefix, Slider.Value, Slider.Suffix)
                else
                    DisplayLabel.Text = string.format(
                        "%s%s%s/%s%s%s",
                        Slider.Prefix,
                        Slider.Value,
                        Slider.Suffix,
                        Slider.Prefix,
                        Slider.Max,
                        Slider.Suffix
                    )
                end
            end

            local X = (Slider.Value - Slider.Min) / (Slider.Max - Slider.Min)
            Fill.Size = UDim2.fromScale(X, 1)
        end

        function Slider:OnChanged(Func)
            Slider.Changed = Func
        end

        function Slider:SetMax(Value)
            assert(Value > Slider.Min, "Max value cannot be less than the current min value.")

            Slider:SetValue(math.clamp(Slider.Value, Slider.Min, Value))
            Slider.Max = Value
            Slider:Display()
        end

        function Slider:SetMin(Value)
            assert(Value < Slider.Max, "Min value cannot be greater than the current max value.")

            Slider:SetValue(math.clamp(Slider.Value, Value, Slider.Max))
            Slider.Min = Value
            Slider:Display()
        end

        function Slider:RunChanged()
            if Slider.Disabled then
                return
            end

            Library:SafeCallback(Slider.Callback, Slider.Value)
            Library:SafeCallback(Slider.Changed, Slider.Value)
        end

        function Slider:SetValue(Str)
            local Num = tonumber(Str)
            if not Num or Num == Slider.Value then
                return
            end

            Num = math.clamp(Num, Slider.Min, Slider.Max)

            Slider.Value = Num
            Slider:Display()

            Slider:RunChanged()
        end

        function Slider:SetDisabled(Disabled: boolean)
            Slider.Disabled = Disabled

            if Slider.TooltipTable then
                Slider.TooltipTable.Disabled = Slider.Disabled
            end

            Bar.Active = not Slider.Disabled
            Slider:UpdateColors()
        end

        function Slider:SetVisible(Visible: boolean)
            Slider.Visible = Visible

            Holder.Visible = Slider.Visible
            QueueResize(Groupbox)
        end

        function Slider:SetText(Text: string)
            Slider.Text = Text
            if SliderLabel then
                SliderLabel.Text = Text
                return
            end
            Slider:Display()
        end

        function Slider:SetPrefix(Prefix: string)
            Slider.Prefix = Prefix
            Slider:Display()
        end

        function Slider:SetSuffix(Suffix: string)
            Slider.Suffix = Suffix
            Slider:Display()
        end

        if Info.AllowRightClickInput then
            local LastValidText = ""
            table.insert(Slider.Connections, InputTextBox:GetPropertyChangedSignal("Text"):Connect(function()
                local Text = InputTextBox.Text
                local AsNum = tonumber(Text)

                if #tostring(Text) > 0 and not AsNum and Text ~= "-" then
                    InputTextBox.Text = LastValidText
                else
                    if Slider.Rounding == 0 and Text:find("%.") then
                        InputTextBox.Text = LastValidText
                        return
                    end

                    local DecimalPos = Text:find("%.")
                    if DecimalPos and Slider.Rounding > 0 then
                        local Decimals = #Text - DecimalPos
                        if Decimals > Slider.Rounding then
                            InputTextBox.Text = LastValidText
                            return
                        end
                    end

                    LastValidText = Text
                end
            end))

            table.insert(Slider.Connections, InputTextBox.FocusLost:Connect(function()
                InputTextBox.Visible = false
                DisplayLabel.Visible = true

                local Num = tonumber(InputTextBox.Text)
                if not Num then
                    return
                end

                Num = Round(Num, Slider.Rounding)
                Slider:SetValue(Num)
            end))
        end

        local LastTap = 0
        table.insert(Slider.Connections, Bar.InputBegan:Connect(function(Input: InputObject)
            local ValidInput = IsClickInput(Input) or Input.UserInputType == Enum.UserInputType.MouseButton2
            if not ValidInput or Slider.Disabled then
                return
            end

            if Info.AllowRightClickInput then
                local IsRightClick = Input.UserInputType == Enum.UserInputType.MouseButton2
                local IsDoubleTap = false

                if Library.IsMobile and Input.UserInputType == Enum.UserInputType.Touch then
                    if tick() - LastTap < 0.3 then
                        IsDoubleTap = true
                    end

                    LastTap = tick()
                end

                if IsRightClick or IsDoubleTap then
                    InputTextBox.Text = tostring(Slider.Value)
                    InputTextBox.Visible = true
                    DisplayLabel.Visible = false

                    task.spawn(InputTextBox.CaptureFocus, InputTextBox)
                    return
                end
            end

            if not IsClickInput(Input) then
                return
            end

            Library.SliderScrollLocks = Library.SliderScrollLocks or {}
            local LockedScrolls = {}
            local function LockScroll(Container)
                if not Container or LockedScrolls[Container] then return end
                local Lock = Library.SliderScrollLocks[Container]
                if not Lock then
                    Lock = { Count = 0, Original = Container.ScrollingEnabled }
                    Library.SliderScrollLocks[Container] = Lock
                    Container.ScrollingEnabled = false
                end
                Lock.Count += 1
                LockedScrolls[Container] = Lock
            end
            if Library.ActiveTab then
                for _, Side in Library.ActiveTab.Sides do
                    LockScroll(Side)
                end
            end
            if Library.ActiveLoading and Library.ActiveLoading.Sidebar then
                LockScroll(Library.ActiveLoading.Sidebar.Container)
            end

            local SliderEpoch = Library.SliderInputEpoch or 0
            while IsDragInput(Input) and not Slider.Destroyed and not Library.Unloaded and (Library.Toggled or Library.ActiveLoading) and SliderEpoch == (Library.SliderInputEpoch or 0) do
                local Location = Input.UserInputType == Enum.UserInputType.Touch and Input.Position.X or Mouse.X
                local Scale = math.clamp((Location - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)

                local OldValue = Slider.Value
                Slider.Value = Round(Slider.Min + ((Slider.Max - Slider.Min) * Scale), Slider.Rounding)

                Slider:Display()
                if Slider.Value ~= OldValue then
                    Slider:RunChanged()
                end

                RunService.RenderStepped:Wait()
            end

            for Container, Lock in LockedScrolls do
                if Library.SliderScrollLocks[Container] == Lock then
                    Lock.Count -= 1
                    if Lock.Count == 0 then
                        Library.SliderScrollLocks[Container] = nil
                        Container.ScrollingEnabled = Lock.Original
                    end
                end
            end
        end))

        if typeof(Slider.Tooltip) == "string" or typeof(Slider.DisabledTooltip) == "string" then
            Slider.TooltipTable = Library:AddTooltip(Slider.Tooltip, Slider.DisabledTooltip, Bar)
            Slider.TooltipTable.Disabled = Slider.Disabled
        end

        Slider:UpdateColors()
        Slider:Display()
        QueueResize(Groupbox)

        Slider.Holder = Holder
        table.insert(Groupbox.Elements, Slider)

        Slider.Default = Slider.Value

        Options[Idx] = Slider

        function Slider:Destroy()
            Slider.Destroyed = true

            if Slider.Connections then
                for _, Connection in Slider.Connections do
                    Connection:Disconnect()
                end
            end

            if Slider.TooltipTable then
                Slider.TooltipTable:Destroy()
            end

            if Holder then
                Holder:Destroy()
            end

            local ElemIdx = table.find(Groupbox.Elements, Slider)
            if ElemIdx then
                table.remove(Groupbox.Elements, ElemIdx)
            end

            QueueResize(Groupbox)
            Options[Idx] = nil
        end

        return Slider
    end

    function Funcs:AddDropdown(Idx, Info)
        if self.Destroyed then return nil end

        Info = Library:Validate(Info, Templates.Dropdown)

        local Groupbox = self
        local Container = Groupbox.Container

        if Info.SpecialType == "Player" then
            Info.Values = GetPlayers(Info.ExcludeLocalPlayer)
            Info.AllowNull = true
        elseif Info.SpecialType == "Team" then
            Info.Values = GetTeams()
            Info.AllowNull = true
        end

        local Dropdown = {
            Connections = {},
            Destroyed = false,

            Text = typeof(Info.Text) == "string" and Info.Text or nil,

            Value = Info.Multi and {} or nil,
            Values = Info.Values,
            DisabledValues = Info.DisabledValues,
            ValueImages = Info.ValueImages,
            FormatValue = Info.FormatValue,
            FormatDisplayValue = Info.FormatDisplayValue,
            FormatListValue = Info.FormatListValue,

            Multi = Info.Multi,
            DragSelect = Info.Multi and not Library.IsMobile and Info.DragSelect == true,
            KeepDisabledValuePosition = Info.KeepDisabledValuePosition == true,

            SpecialType = Info.SpecialType,
            ExcludeLocalPlayer = Info.ExcludeLocalPlayer,
            EnablePlayerImages = Info.EnablePlayerImages,

            Tooltip = Info.Tooltip,
            DisabledTooltip = Info.DisabledTooltip,
            TooltipTable = nil,

            Callback = Info.Callback,
            Changed = Info.Changed,

            Disabled = Info.Disabled,
            Visible = Info.Visible,

            Addons = {},

            Holder = nil,
            Label = nil,
            Container = nil,

            Type = "Dropdown",
        }

        local Holder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, Dropdown.Text and 39 or 21),
            Visible = Dropdown.Visible,
            Parent = Container,
        })

        local Label = New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 14),
            Text = Dropdown.Text,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            Visible = not not Info.Text,
            ZIndex = 3,
            Parent = Holder,
        })

        local DisplayContainer = New("TextButton", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 21),
            Text = "",
            TextTransparency = 1,
            ZIndex = 2,
            Parent = Holder,
        })

        New("UIPadding", {
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 4),
            Parent = DisplayContainer,
        })

        local DisplayStroke = New("UIStroke", {
            Color = "OutlineColor",
            Parent = DisplayContainer,
        })

        local DropdownCorner = New("UICorner", {
            TopLeftRadius = UDim.new(0, Library.CornerRadius / 2),
            TopRightRadius = UDim.new(0, Library.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, Library.CornerRadius / 2),
            BottomLeftRadius = UDim.new(0, Library.CornerRadius / 2),
            Parent = DisplayContainer,
        }); table.insert(Library.SpecificCorners, DropdownCorner)

        local DisplayImage = Library:CreateIcon(nil, {
            Position = UDim2.fromOffset(-4, 3),
            Size = UDim2.fromOffset(16, 16),
            ImageTransparency = 1,
            ZIndex = 2,
            Parent = DisplayContainer,
        })

        local DisplayButton = New("TextButton", {
            Active = not Dropdown.Disabled,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 21),
            Text = "---",
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 2,
            Parent = DisplayContainer,
        })

        local ArrowImage = Library:CreateIcon(ArrowIcon, {
            AnchorPoint = Vector2.new(1, 0.5),
            ImageColor3 = "FontColor",
            ImageTransparency = 0.5,
            Position = UDim2.fromScale(1, 0.5),
            Size = UDim2.fromOffset(16, 16),
            Parent = DisplayContainer,
        })

        local SearchBox
        if Info.Searchable then
            SearchBox = New("TextBox", {
                BackgroundTransparency = 1,
                PlaceholderText = "Search...",
                Position = UDim2.fromOffset(-8, 0),
                Size = UDim2.new(1, -12, 1, 0),
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Visible = false,
                Parent = DisplayButton,
            })
            New("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                Parent = SearchBox,
            })

            table.insert(Dropdown.Connections, SearchBox.Focused:Connect(function()
                Library.Registry[DisplayStroke].Color = "AccentColor"
                TweenService:Create(DisplayStroke, Library.TweenInfo, {
                    Color = Library.Scheme.AccentColor,
                }):Play()
            end))

            table.insert(Dropdown.Connections, SearchBox.FocusLost:Connect(function()
                Library.Registry[DisplayStroke].Color = "OutlineColor"
                TweenService:Create(DisplayStroke, Library.TweenInfo, {
                    Color = Library.Scheme.OutlineColor,
                }):Play()
            end))
        end

        local GetValueImage = function(Value, RawValue)
            if not Value then
                return nil
            end

            local ValueImage = nil
            if Dropdown.SpecialType == "Player" and Dropdown.EnablePlayerImages == true then
                local PlayerValue = Value
                if typeof(PlayerValue) ~= "Instance" and RawValue ~= nil then
                    PlayerValue = RawValue
                end

                if typeof(PlayerValue) == "Instance" and PlayerValue:IsA("Player") then
                    ValueImage = { Url = string.format("rbxthumb://type=AvatarHeadShot&id=%s&w=48&h=48", tostring(PlayerValue.UserId)) }
                end
            end

            if Dropdown.ValueImages then
                local IconRef = Dropdown.ValueImages[Value]
                if IconRef == nil and RawValue ~= nil then
                    IconRef = Dropdown.ValueImages[RawValue]
                end

                if IconRef then
                    ValueImage = Library:GetCustomIcon(IconRef)
                end
            end

            return ValueImage
        end

        local TouchSessionClass = (function()
-- Isolated dropdown touch-session state machine. No Roblox connections or
-- scrolling changes are made here; the eventual GUI bridge owns both.
local TouchSession = {}

function TouchSession.new(selectRow, inBounds)
    local self = { touches = {}, active = nil, dead = false }
    local function invalidate()
        if self.active then self.active.valid = false end
    end
    function self:GlobalBegan(input)
        if self.dead or self.touches[input] then return end
        self.touches[input] = true
        if self.active and self.active.input ~= input then invalidate() end
    end
    function self:RowBegan(input, row, x, y)
        if self.dead or self.active then return end
        for other in self.touches do
            if other ~= input then return end
        end
        self.active = {input=input, row=row, x=x, y=y, valid=true}
    end
    function self:Changed(input, x, y)
        local active = self.active
        if active and active.input == input and (math.abs(x-active.x)>8 or math.abs(y-active.y)>8) then
            active.valid = false
        end
    end
    function self:Invalidate()
        invalidate()
    end
    function self:Ended(input, x, y, ended)
        if self.dead then return end
        self.touches[input] = nil
        local active = self.active
        if not active or active.input ~= input then return end
        self.active = nil
        if active.valid and ended and math.abs(x-active.x)<=8 and math.abs(y-active.y)<=8 and inBounds(active.row,x,y) then
            selectRow(active.row)
        end
    end
    function self:Destroy()
        if self.dead then return end
        self.dead = true
        self.active = nil
        table.clear(self.touches)
    end
    return self
end
return TouchSession

        end)()
        local TouchTracker
        local MenuTable
        MenuTable = Library:AddContextMenu(
            DisplayContainer,
            function()
                return UDim2.fromOffset((DisplayContainer.AbsoluteSize.X / Library.DPIScale), 0)
            end,
            function()
                return { 0.5, DisplayContainer.AbsoluteSize.Y + 1.5 }
            end,
            2,
            function(Active: boolean)
                if TouchTracker then TouchTracker:Invalidate() end
                DisplayButton.TextTransparency = (Active and SearchBox) and 1 or 0

                SetIconProperties(ArrowImage, { ImageTransparency = Active and 0 or 0.5, Rotation = Active and 180 or 0 })

                if SearchBox then
                    SearchBox.Text = ""
                    SearchBox.Visible = Active
                end

                local Half = UDim.new(0, Library.CornerRadius / 2)
                local Zero = UDim.new(0, 0)

                DropdownCorner.TopLeftRadius = Half
                DropdownCorner.TopRightRadius = Half
                DropdownCorner.BottomRightRadius = Active and Zero or Half
                DropdownCorner.BottomLeftRadius = Active and Zero or Half

                local MenuCorner = MenuTable and MenuTable.Corner
                if MenuCorner then
                    MenuCorner.TopLeftRadius = Zero
                    MenuCorner.TopRightRadius = Zero
                    MenuCorner.BottomRightRadius = Half
                    MenuCorner.BottomLeftRadius = Half
                end
            end,
            false,
            "bottom",
            "Dropdown"
        )
        Dropdown.Menu = MenuTable
        TouchTracker = TouchSessionClass.new(function(Selection)
            if Selection.Row.Entry == Selection.Entry then Selection.Select() end
        end, function(Selection, X, Y)
            local Point = Vector2.new(X, Y)
            return not Dropdown.Destroyed and Dropdown.Visible ~= false and MenuTable.Active
                and MenuTable.Menu.Visible and MenuTable.Menu.Parent ~= nil
                and Library:MouseIsOverFrame(MenuTable.Menu, Point)
                and Library:MouseIsOverFrame(Selection.Row.Button, Point)
        end)
        table.insert(Dropdown.Connections, UserInputService.InputBegan:Connect(function(Input)
            if Input.UserInputType == Enum.UserInputType.Touch then TouchTracker:GlobalBegan(Input) end
        end))
        table.insert(Dropdown.Connections, UserInputService.InputChanged:Connect(function(Input)
            if Input.UserInputType == Enum.UserInputType.Touch then TouchTracker:Changed(Input, Input.Position.X, Input.Position.Y) end
        end))
        table.insert(Dropdown.Connections, UserInputService.InputEnded:Connect(function(Input)
            if Input.UserInputType == Enum.UserInputType.Touch then
                TouchTracker:Ended(Input, Input.Position.X, Input.Position.Y, Input.UserInputState == Enum.UserInputState.End)
            end
        end))
        table.insert(Dropdown.Connections, MenuTable.Menu:GetPropertyChangedSignal("Visible"):Connect(function() TouchTracker:Invalidate() end))
        table.insert(Dropdown.Connections, MenuTable.Menu:GetPropertyChangedSignal("Parent"):Connect(function() TouchTracker:Invalidate() end))

        local ItemHeight = 21
        local PoolSize = math.max(1, Info.MaxVisibleDropdownItems + 2)
        local Pool = {}
        local FilteredEntries = {}
        local TextWidths = {}

        local function GetListWidth()
            local Width = DisplayContainer.AbsoluteSize.X / Library.DPIScale
            if not Info.AutoWidth then
                return Width
            end

            for _, Entry in FilteredEntries do
                local TextWidth = TextWidths[Entry.FormattedValue]
                if not TextWidth then
                    TextWidth = Library:GetTextBounds(Entry.FormattedValue, Library.Scheme.Font, 14)
                    TextWidths[Entry.FormattedValue] = TextWidth
                end

                local Extra = 16
                if Entry.ValueImage then
                    Extra += 18
                end

                if Entry.IsDivider and Entry.Title then
                    Extra += 40
                end

                Width = math.max(Width, TextWidth + Extra)
            end

            return math.ceil(Width)
        end

        function Dropdown:RecalculateListSize(Count)
            local ItemCount = Count or #FilteredEntries
            local Y = math.clamp(ItemCount * ItemHeight, 0, Info.MaxVisibleDropdownItems * ItemHeight)

            MenuTable.Menu.CanvasSize = UDim2.fromOffset(0, ItemCount * ItemHeight)

            MenuTable:SetSize(function()
                return UDim2.fromOffset(GetListWidth(), Y)
            end)
        end

        function Dropdown:UpdateColors()
            if Library.Unloaded then
                return
            end

            Label.TextTransparency = Dropdown.Disabled and 0.8 or 0
            DisplayButton.TextTransparency = Dropdown.Disabled and 0.8 or 0
            SetIconProperties(DisplayImage, { ImageTransparency = Dropdown.Disabled and 0.8 or 0 })
            SetIconProperties(ArrowImage, { ImageTransparency = Dropdown.Disabled and 0.8 or MenuTable.Active and 0 or 0.5 })
        end

        function Dropdown:Display()
            if Library.Unloaded then
                return
            end

            local Str = ""
            local ValueImage = nil
            local IsDictionary = not IsSequentialArray(Dropdown.Values)
            local FormatDisplayValue = Dropdown.FormatDisplayValue or Dropdown.FormatValue

            if Info.Multi then
                for Key, RawValue in Dropdown.Values do
                    local Value = IsDictionary and Key or RawValue

                    if not IsDropdownDivider(RawValue) and Dropdown.Value[Value] then
                        if not ValueImage then
                            ValueImage = GetValueImage(Value, RawValue)
                        end

                        Str = Str
                            .. (FormatDisplayValue and tostring(FormatDisplayValue(RawValue)) or tostring(RawValue))
                            .. ", "
                    end
                end

                Str = Str:sub(1, #Str - 2)
            else
                local DisplayValue = Dropdown.Value
                if IsDictionary and Dropdown.Value ~= nil then
                    DisplayValue = Dropdown.Values[Dropdown.Value]
                end

                ValueImage = GetValueImage(Dropdown.Value, DisplayValue)
                Str = DisplayValue and tostring(DisplayValue) or ""

                if Str ~= "" and FormatDisplayValue then
                    Str = tostring(FormatDisplayValue(Str))
                end
            end

            local PlainStr = Str:gsub("<[^>]*>", "")
            if utf8.len(PlainStr) and utf8.len(PlainStr) > 25 then
                Str = PlainStr:sub(1, utf8.offset(PlainStr, 23) - 1) .. "..."
            end

            DisplayButton.Text = (Str == "" and "---" or Str)

            DisplayImage = Library:ApplyIcon(DisplayImage, ValueImage)
            SetIconProperties(DisplayImage, { ImageTransparency = if ValueImage then 0 else 1 })

            DisplayButton.Size = ValueImage and UDim2.new(1, -8, 0, 21) or UDim2.new(1, 0, 0, 21)
            DisplayButton.Position = ValueImage and UDim2.fromOffset(14, 0) or UDim2.fromOffset(0, 0)
        end

        function Dropdown:OnChanged(Func)
            Dropdown.Changed = Func
        end

        function Dropdown:GetActiveValues(ReturnCount)
            local Table = {}

            if Info.Multi then
                for Value, _ in Dropdown.Value do
                    table.insert(Table, Value)
                end
            else
                if Dropdown.Value then
                    table.insert(Table, Dropdown.Value)
                end
            end

            return ReturnCount == true and GetTableSize(Table) or Table
        end

        local DragSelecting = false
        local DragStartIndex = nil
        local DragPrevMin = nil
        local DragPrevMax = nil
        local DragLastIndex = nil
        local DragInitialValues = {}
        local DragInputEndedConn = nil
        local DragInputChangedConn = nil

        local function RecomputeFilteredEntries()
            local Values = Dropdown.Values
            local DisabledValues = Dropdown.DisabledValues
            local IsDictionary = not IsSequentialArray(Values)
            local FormatListValue = Dropdown.FormatListValue or Dropdown.FormatValue

            --// Fuzzy-match dropdown values the same way the sidebar search
            --// does, so e.g. "clr" can find "Clear Inventory" in a list \\--
            local SearchQuery = SearchBox and NormalizeSearch(LowerText(SearchBox.Text)) or ""
            local IsSearching = SearchQuery ~= ""

            local Keys = {}
            for Key in Values do
                table.insert(Keys, Key)
            end

            if not IsDictionary then
                table.sort(Keys)
            end

            local Groups = { { Items = {} } }
            local Count = 0

            for _, Key in Keys do
                local RawValue = Values[Key]

                if IsDropdownDivider(RawValue) then
                    if not IsDictionary then
                        local Title = RawValue.Title and tostring(RawValue.Title) or nil

                        table.insert(Groups, {
                            Divider = {
                                IsDivider = true,
                                Title = Title,
                                FormattedValue = Title or "",
                            },
                            Items = {},
                        })
                    end

                    continue
                end

                local Value = IsDictionary and Key or RawValue
                local FormattedValue = tostring(FormatListValue and FormatListValue(RawValue) or RawValue)

                local MatchScore = 0
                if IsSearching then
                    local Matched, Score = FuzzyScore(LowerText((FormattedValue:gsub("<[^>]*>", ""))), SearchQuery)
                    if not Matched then
                        continue
                    end
                    MatchScore = Score
                end

                local IsDisabled = table.find(DisabledValues, Value) ~= nil
                    or (RawValue ~= nil and RawValue ~= Value and table.find(DisabledValues, RawValue) ~= nil)

                local Entry = {
                    Value = Value,
                    RawValue = RawValue,
                    FormattedValue = FormattedValue,
                    IsDisabled = IsDisabled,
                    ValueImage = GetValueImage(Value, RawValue),
                    MatchScore = MatchScore,
                    Order = Count + 1,
                }

                Count += 1
                table.insert(Groups[#Groups].Items, Entry)
            end

            table.clear(FilteredEntries)

            for _, Group in Groups do
                local Items = Group.Items
                if IsSearching then
                    if #Items == 0 then
                        continue
                    end

                    --// Best matches first; ties fall back to original order \\--
                    table.sort(Items, function(A, B)
                        if A.MatchScore ~= B.MatchScore then
                            return A.MatchScore > B.MatchScore
                        end
                        return A.Order < B.Order
                    end)
                end

                if Group.Divider then
                    table.insert(FilteredEntries, Group.Divider)
                end

                if Dropdown.KeepDisabledValuePosition then
                    for _, Entry in Items do
                        table.insert(FilteredEntries, Entry)
                    end

                    continue
                end

                for _, Entry in Items do
                    if not Entry.IsDisabled then
                        table.insert(FilteredEntries, Entry)
                    end
                end

                for _, Entry in Items do
                    if Entry.IsDisabled then
                        table.insert(FilteredEntries, Entry)
                    end
                end
            end
        end

        local function GetFirstVisibleIndex()
            local Total = #FilteredEntries
            if Total <= PoolSize then
                return 1
            end

            local MaxFirst = Total - PoolSize + 1
            local ScrollY = MenuTable.Menu.CanvasPosition.Y / Library.DPIScale
            local Index = math.floor(ScrollY / ItemHeight) + 1
            return math.clamp(Index, 1, MaxFirst)
        end

        function Dropdown:RefreshPool()
            local Total = #FilteredEntries
            local First = GetFirstVisibleIndex()

            for SlotIndex, Row in Pool do
                local DataIndex = First + SlotIndex - 1
                local Entry = FilteredEntries[DataIndex]

                Row.Entry = Entry
                Row.Index = Entry and DataIndex or nil

                if not Entry then
                    Row.Container.Visible = false
                    continue
                end

                Row.Container.Visible = true
                Row.Container.Position = UDim2.fromOffset(0, (DataIndex - 1) * ItemHeight)

                local IsLast = DataIndex == Total
                Row.Corner.BottomRightRadius = IsLast and UDim.new(0, Library.CornerRadius / 2) or UDim.new(0, 0)
                Row.Corner.BottomLeftRadius = IsLast and UDim.new(0, Library.CornerRadius / 2) or UDim.new(0, 0)

                Row.Button.Text = Entry.FormattedValue
                Row.Button.TextXAlignment = Entry.IsDivider and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
                Row.LeftLine.Visible = Entry.IsDivider == true
                Row.RightLine.Visible = Entry.IsDivider == true and Entry.Title ~= nil

                if Entry.IsDivider then
                    Row.Image.Visible = false
                    Row.Button.Size = UDim2.new(1, 0, 0, ItemHeight - 1)
                    Row.Button.Position = UDim2.fromOffset(0, 0)

                    if Entry.Title then
                        local TitleWidth = Library:GetTextBounds(Entry.Title, Library.Scheme.Font, 14)
                        local HalfWidth = TitleWidth // 2 + 10

                        Row.LeftLine.Size = UDim2.new(0.5, -7 - HalfWidth, 0, 2)
                        Row.RightLine.Size = UDim2.new(0.5, -7 - HalfWidth, 0, 2)
                    else
                        Row.LeftLine.Size = UDim2.new(1, -14, 0, 2)
                    end

                    Row:UpdateButton()
                    continue
                end

                if Entry.ValueImage then
                    Row.Image = Library:ApplyIcon(Row.Image, Entry.ValueImage)
                    Row.Image.Visible = true
                    Row.Button.Size = UDim2.new(1, -18, 0, ItemHeight)
                    Row.Button.Position = UDim2.fromOffset(18, 0)
                else
                    Row.Image.Visible = false
                    Row.Button.Size = UDim2.new(1, 0, 0, ItemHeight)
                    Row.Button.Position = UDim2.fromOffset(0, 0)
                end

                Row:UpdateButton()
            end
        end

        function Dropdown:RunChanged()
            if Dropdown.Disabled then
                return
            end

            Library:SafeCallback(Dropdown.Callback, Dropdown.Value)
            Library:SafeCallback(Dropdown.Changed, Dropdown.Value)
        end

        local function StopDragSelect()
            DragSelecting = false
            DragStartIndex = nil
            DragPrevMin = nil
            DragPrevMax = nil
            DragLastIndex = nil
            table.clear(DragInitialValues)

            if DragInputEndedConn then
                DragInputEndedConn:Disconnect()
                DragInputEndedConn = nil
            end

            if DragInputChangedConn then
                DragInputChangedConn:Disconnect()
                DragInputChangedConn = nil
            end
        end

        local DragActiveCount = 0

        local function ApplyDragIndex(Index, InRange)
            local Entry = FilteredEntries[Index]
            if not Entry or Entry.IsDisabled or Entry.IsDivider then
                return
            end

            local Try = DragInitialValues[Entry.Value]
            if InRange then
                Try = not Try
            end

            local WantActive = Try and true or false
            local IsActive = Dropdown.Value[Entry.Value] and true or false
            if WantActive == IsActive then
                return
            end

            if not WantActive and DragActiveCount == 1 and not Info.AllowNull then
                return
            end

            Dropdown.Value[Entry.Value] = WantActive and true or nil
            DragActiveCount += WantActive and 1 or -1
        end

        local function ApplyDragRange(From, To, InRange)
            for Index = From, To do
                ApplyDragIndex(Index, InRange)
            end
        end

        local function UpdateDrag(CurrentIndex)
            if CurrentIndex == nil or CurrentIndex == DragLastIndex then
                return
            end

            DragLastIndex = CurrentIndex

            local Min = math.min(DragStartIndex, CurrentIndex)
            local Max = math.max(DragStartIndex, CurrentIndex)
            DragActiveCount = Dropdown:GetActiveValues(true)

            if DragPrevMin == nil then
                ApplyDragRange(Min, Max, true)
            else
                if DragPrevMin < Min then
                    ApplyDragRange(DragPrevMin, Min - 1, false)
                end
                if DragPrevMax > Max then
                    ApplyDragRange(Max + 1, DragPrevMax, false)
                end
                if Min < DragPrevMin then
                    ApplyDragRange(Min, DragPrevMin - 1, true)
                end
                if Max > DragPrevMax then
                    ApplyDragRange(DragPrevMax + 1, Max, true)
                end
            end

            DragPrevMin = Min
            DragPrevMax = Max

            for _, OtherRow in Pool do
                OtherRow:UpdateButton()
            end
        end

        local function CreatePoolRow()
            local Row = {
                Entry = nil,
                Index = nil
            }

            local Container = New("Frame", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, ItemHeight),
                Visible = false,
                Parent = MenuTable.Menu,
            })

            local Corner = New("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, 0),
                BottomRightRadius = UDim.new(0, 0),
                BottomLeftRadius = UDim.new(0, 0),
                Parent = Container,
            }); table.insert(Library.SpecificCorners, Corner)

            local Image = Library:CreateIcon(nil, {
                ImageTransparency = 0.5,
                Size = UDim2.fromOffset(16, 16),
                Position = UDim2.fromOffset(4, 3),
                Visible = false,
                Parent = Container,
            })

            local Button = New("TextButton", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, ItemHeight),
                RichText = true,
                Text = "",
                TextSize = 14,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Container,
            })
            New("UIPadding", {
                PaddingLeft = UDim.new(0, 7),
                PaddingRight = UDim.new(0, 7),
                Parent = Button,
            })

            local LeftLine = New("Frame", {
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.fromOffset(7, (ItemHeight - 1) / 2 - 1),
                Visible = false,
                Parent = Container,
            })

            local RightLine = New("Frame", {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.new(1, -7, 0, (ItemHeight - 1) / 2 - 1),
                Visible = false,
                Parent = Container,
            })

            Row.Container = Container
            Row.Corner = Corner
            Row.Image = Image
            Row.Button = Button
            Row.LeftLine = LeftLine
            Row.RightLine = RightLine

            function Row:UpdateButton()
                local Entry = Row.Entry
                if not Entry then
                    return
                end

                if Entry.IsDivider then
                    Row.Selected = false
                    Container.BackgroundTransparency = 1
                    Button.TextTransparency = 0.5
                    return
                end

                local Selected
                if Info.Multi then
                    Selected = Dropdown.Value[Entry.Value]
                else
                    Selected = Dropdown.Value == Entry.Value
                end

                Row.Selected = Selected and true or false

                Container.BackgroundTransparency = Selected and 0 or 1
                Button.TextTransparency = Entry.IsDisabled and 0.8 or Selected and 0 or 0.5

                if Entry.ValueImage then
                    SetIconProperties(Row.Image, { ImageTransparency = Entry.IsDisabled and 0.8 or Selected and 0 or 0.5 })
                end
            end

            local function SelectRow()
                local Entry = Row.Entry
                if Dropdown.Destroyed or Dropdown.Visible == false or not MenuTable.Active or not Entry or Entry.IsDisabled or Entry.IsDivider or DragSelecting then
                    return
                end

                local Selected
                if Info.Multi then
                    Selected = Dropdown.Value[Entry.Value]
                else
                    Selected = Dropdown.Value == Entry.Value
                end

                local Try = not Selected
                if not (Dropdown:GetActiveValues(true) == 1 and not Try and not Info.AllowNull) then
                    Selected = Try
                    if Info.Multi then
                        Dropdown.Value[Entry.Value] = Selected and true or nil
                    else
                        Dropdown.Value = Selected and Entry.Value or nil
                    end

                    for _, OtherRow in Pool do
                        OtherRow:UpdateButton()
                    end
                end

                Row:UpdateButton()
                Dropdown:Display()

                Library:UpdateDependencyBoxes()
                Dropdown:RunChanged()
                if not Info.Multi then MenuTable:Close() end
            end
            table.insert(Dropdown.Connections, Button.InputBegan:Connect(function(Input)
                if Input.UserInputType ~= Enum.UserInputType.Touch or not MenuTable.Active or Dropdown.Destroyed or Dropdown.Visible == false then return end
                TouchTracker:RowBegan(Input, {Row = Row, Entry = Row.Entry, Select = SelectRow}, Input.Position.X, Input.Position.Y)
            end))
            table.insert(Dropdown.Connections, Button.MouseButton1Click:Connect(function()
                if UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then SelectRow() end
            end))

            table.insert(Dropdown.Connections, Button.MouseEnter:Connect(function()
                local Entry = Row.Entry
                if not Entry or Entry.IsDisabled or Entry.IsDivider then
                    return
                end

                if Row.Selected then
                    return
                end

                TweenService:Create(Container, Library.TweenInfo, {
                    BackgroundTransparency = 0.85,
                }):Play()
                TweenService:Create(Button, Library.TweenInfo, {
                    TextTransparency = 0.25,
                }):Play()

                TweenIcon(Row.Image, { ImageTransparency = 0.25 })
            end))

            table.insert(Dropdown.Connections, Button.MouseLeave:Connect(function()
                local Entry = Row.Entry
                if not Entry or Entry.IsDisabled or Entry.IsDivider then
                    return
                end

                if Row.Selected then
                    return
                end

                TweenService:Create(Container, Library.TweenInfo, {
                    BackgroundTransparency = 1,
                }):Play()
                TweenService:Create(Button, Library.TweenInfo, {
                    TextTransparency = 0.5,
                }):Play()

                TweenIcon(Row.Image, { ImageTransparency = 0.5 })
            end))

            table.insert(Dropdown.Connections, Button.InputBegan:Connect(function(StartInput)
                if not (Info.Multi and Dropdown.DragSelect and not Library.IsMobile) then
                    return
                end

                local Entry = Row.Entry
                if not Entry or Entry.IsDisabled or Entry.IsDivider then
                    return
                end

                if not IsMouseInput(StartInput) then
                    return
                end

                DragSelecting = true
                DragStartIndex = Row.Index
                table.clear(DragInitialValues)

                for _, FilteredEntry in FilteredEntries do
                    if FilteredEntry.IsDivider then continue end
                    DragInitialValues[FilteredEntry.Value] = Dropdown.Value[FilteredEntry.Value]
                end

                UpdateDrag(Row.Index)

                if DragInputEndedConn then DragInputEndedConn:Disconnect() end
                if DragInputChangedConn then DragInputChangedConn:Disconnect() end

                DragInputChangedConn = Library:GiveSignal(UserInputService.InputChanged:Connect(function(ChangeInput)
                    if not IsMovementInput(ChangeInput) and ChangeInput ~= StartInput then
                        return
                    end

                    local Pos = ChangeInput.Position
                    for _, OtherRow in Pool do
                        if OtherRow.Entry and Library:MouseIsOverFrame(OtherRow.Button, Pos) then
                            UpdateDrag(OtherRow.Index)
                            break
                        end
                    end
                end))

                DragInputEndedConn = Library:GiveSignal(UserInputService.InputEnded:Connect(function(EndInput)
                    if EndInput ~= StartInput and not (IsMouseInput(EndInput) and EndInput.UserInputType == StartInput.UserInputType) then
                        return
                    end

                    Dropdown:Display()
                    Library:UpdateDependencyBoxes()
                    Dropdown:RunChanged()

                    StopDragSelect()
                end))

                table.insert(Dropdown.Connections, DragInputEndedConn)
                table.insert(Dropdown.Connections, DragInputChangedConn)
            end))

            return Row
        end

        function Dropdown:BuildDropdownList()
            TouchTracker:Invalidate()
            StopDragSelect()

            RecomputeFilteredEntries()

            if MenuTable.Menu.CanvasPosition ~= Vector2.zero then
                MenuTable.Menu.CanvasPosition = Vector2.zero
            end

            Dropdown:RefreshPool()
            Dropdown:RecalculateListSize(#FilteredEntries)
        end

        local EnsurePool = function()
            if #Pool > 0 then
                return
            end

            for _ = 1, PoolSize do
                table.insert(Pool, CreatePoolRow())
            end

            Dropdown:RefreshPool()
        end

        table.insert(Dropdown.Connections, MenuTable.Menu:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
            TouchTracker:Invalidate()
            Dropdown:RefreshPool()
        end))

        local function ValueExists(Val)
            if IsDropdownDivider(Val) then
                return false
            end

            if IsSequentialArray(Dropdown.Values) then
                for _, Existing in Dropdown.Values do
                    if Existing == Val then
                        return true
                    end
                end

                return false
            end

            return Dropdown.Values[Val] ~= nil
        end

        function Dropdown:SetValue(Value)
            if Info.Multi then
                if typeof(Value) == "string" then
                    Value = if Value == "" then {} else { [Value] = true }
                end

                local Table = {}

                for Val, Active in Value or {} do
                    if typeof(Active) ~= "boolean" then
                        Table[Active] = true
                    elseif Active and ValueExists(Val) then
                        Table[Val] = true
                    end
                end

                Dropdown.Value = Table
            else
                if ValueExists(Value) then
                    Dropdown.Value = Value
                elseif not Value then
                    Dropdown.Value = nil
                end
            end

            Dropdown:Display()
            for _, Row in Pool do
                Row:UpdateButton()
            end

            if not Dropdown.Disabled then
                Library:UpdateDependencyBoxes()
            end

            Dropdown:RunChanged()
        end

        function Dropdown:SetValues(Values)
            Dropdown.Values = Values

            local Changed = false
            if Info.Multi then
                for Val in Dropdown.Value do
                    if not ValueExists(Val) then
                        Dropdown.Value[Val] = nil
                        Changed = true
                    end
                end

            elseif Dropdown.Value ~= nil and not ValueExists(Dropdown.Value) then
                Dropdown.Value = nil
                Changed = true
            end

            Dropdown:BuildDropdownList()
            Dropdown:Display()

            if Changed and not Dropdown.Disabled then
                Library:UpdateDependencyBoxes()
            end

            if Changed then
                Dropdown:RunChanged()
            end
        end

        function Dropdown:AddValues(Values)
            if typeof(Values) ~= "table" and typeof(Values) ~= "string" then
                return
            end

            local IsDictionary = not IsSequentialArray(Dropdown.Values)
            if IsDictionary then
                if typeof(Values) == "string" then
                    Dropdown.Values[Values] = Values

                elseif IsSequentialArray(Values) then
                    for _, Val in Values do
                        Dropdown.Values[Val] = Val
                    end

                else
                    for Key, Val in Values do
                        Dropdown.Values[Key] = Val
                    end
                end
            else
                if typeof(Values) == "table" then
                    for _, Val in Values do
                        table.insert(Dropdown.Values, Val)
                    end
                else
                    table.insert(Dropdown.Values, Values)
                end
            end

            Dropdown:BuildDropdownList()
        end

        function Dropdown:SetDisabledValues(DisabledValues)
            Dropdown.DisabledValues = DisabledValues
            Dropdown:BuildDropdownList()
        end

        function Dropdown:AddDisabledValues(DisabledValues)
            if typeof(DisabledValues) == "table" then
                for _, val in DisabledValues do
                    table.insert(Dropdown.DisabledValues, val)
                end
            elseif typeof(DisabledValues) == "string" then
                table.insert(Dropdown.DisabledValues, DisabledValues)
            else
                return
            end

            Dropdown:BuildDropdownList()
        end

        function Dropdown:SetValueImages(ValueImages)
            if typeof(ValueImages) ~= "table" then
                return
            end

            Dropdown.ValueImages = ValueImages
            Dropdown:BuildDropdownList()
        end

        function Dropdown:AddValueImages(ValueImages)
            if typeof(ValueImages) ~= "table" then
                return
            end

            for key, val in ValueImages do
                Dropdown.ValueImages[key] = val
            end

            Dropdown:BuildDropdownList()
        end

        function Dropdown:SetDisabled(Disabled: boolean)
            Dropdown.Disabled = Disabled

            if Dropdown.TooltipTable then
                Dropdown.TooltipTable.Disabled = Dropdown.Disabled
            end

            MenuTable:Close()
            DisplayButton.Active = not Dropdown.Disabled
            Dropdown:UpdateColors()
            Library:UpdateAddons(Dropdown)

            Library:UpdateDependencyBoxes()
        end

        function Dropdown:SetVisible(Visible: boolean)
            Dropdown.Visible = Visible
            if not Visible then MenuTable:Close() end

            Holder.Visible = Dropdown.Visible
            QueueResize(Groupbox)
        end

        function Dropdown:SetText(Text: string)
            Dropdown.Text = Text
            Holder.Size = UDim2.new(1, 0, 0, Text and 39 or 21)

            Label.Text = Text and Text or ""
            Label.Visible = not not Text
        end

        function Dropdown:SetDragSelect(Value: boolean)
            if not Info.Multi or Library.IsMobile then
                Value = false
            end

            Dropdown.DragSelect = Value == true
            Dropdown:BuildDropdownList()
        end

        local ToggleDropdown = function()
            if Dropdown.Disabled then
                return
            end

            EnsurePool()
            MenuTable:Toggle()
        end

        table.insert(Dropdown.Connections, DisplayContainer.MouseButton1Click:Connect(ToggleDropdown))
        table.insert(Dropdown.Connections, DisplayButton.MouseButton1Click:Connect(ToggleDropdown))

        if SearchBox then
            table.insert(Dropdown.Connections, SearchBox:GetPropertyChangedSignal("Text"):Connect(Dropdown.BuildDropdownList))
        end

        local Defaults = (function()
            local Resolved = {}
            local Default = Info.Default
            if Default == nil then
                return Resolved
            end

            local IsDictionary = not IsSequentialArray(Dropdown.Values)
            local function ResolveOne(Candidate)
                if IsDictionary then
                    return Dropdown.Values[Candidate] ~= nil and Candidate or nil
                end

                for _, Existing in Dropdown.Values do
                    if Existing == Candidate then
                        return Existing
                    end
                end

                return nil
            end

            local DefaultType = typeof(Default)
            if DefaultType == "string" then
                local Value = ResolveOne(Default)
                if Value ~= nil then
                    table.insert(Resolved, Value)
                end

            elseif DefaultType == "table" then
                for _, Candidate in Default do
                    local Value = ResolveOne(Candidate)
                    if Value ~= nil then
                        table.insert(Resolved, Value)
                    end
                end

            elseif Dropdown.Values[Default] ~= nil and not IsDropdownDivider(Dropdown.Values[Default]) then
                table.insert(Resolved, IsDictionary and Default or Dropdown.Values[Default])
            end

            return Resolved
        end)()

        for _, SelectValue in Defaults do
            if Info.Multi then
                Dropdown.Value[SelectValue] = true
            else
                Dropdown.Value = SelectValue
                break
            end
        end

        if typeof(Dropdown.Tooltip) == "string" or typeof(Dropdown.DisabledTooltip) == "string" then
            Dropdown.TooltipTable = Library:AddTooltip(Dropdown.Tooltip, Dropdown.DisabledTooltip, DisplayContainer)
            Dropdown.TooltipTable.Disabled = Dropdown.Disabled
        end

        Dropdown:UpdateColors()
        Dropdown:Display()
        Dropdown:BuildDropdownList()
        QueueResize(Groupbox)

        Dropdown.Holder = Holder
        Dropdown.Label = Label
        Dropdown.Container = DisplayContainer

        Dropdown.AddSettings = BaseAddons.__index.AddSettings
        table.insert(Groupbox.Elements, Dropdown)

        Dropdown.Default = Defaults
        Dropdown.DefaultValues = Dropdown.Values

        Options[Idx] = Dropdown

        function Dropdown:Destroy()
            Dropdown.Destroyed = true
            TouchTracker:Destroy()

            StopDragSelect()

            if Dropdown.Connections then
                for _, Connection in Dropdown.Connections do
                    Connection:Disconnect()
                end
            end

            if Dropdown.Addons then
                for Index = #Dropdown.Addons, 1, -1 do
                    local Addon = table.remove(Dropdown.Addons, Index)
                    if Addon and Addon.Destroy then
                        Addon:Destroy()
                    end
                end
            end

            if Dropdown.TooltipTable then
                Dropdown.TooltipTable:Destroy()
            end

            if MenuTable then
                MenuTable:Destroy()
            end

            if Holder then
                Holder:Destroy()
            end

            local ElemIdx = table.find(Groupbox.Elements, Dropdown)
            if ElemIdx then
                table.remove(Groupbox.Elements, ElemIdx)
            end

            QueueResize(Groupbox)
            Options[Idx] = nil
        end

        return Dropdown
    end

    function Funcs:AddViewport(Idx, Info)
        if self.Destroyed then return nil end

        Info = Library:Validate(Info, Templates.Viewport)

        local Groupbox = self
        local Container = Groupbox.Container

        local Dragging, Pinching = false, false
        local LastMousePos, LastPinchDist = nil, 0

        local ViewportObject = Info.Object
        if Info.Clone and typeof(Info.Object) == "Instance" then
            if Info.Object.Archivable then
                ViewportObject = ViewportObject:Clone()
            else
                Info.Object.Archivable = true
                ViewportObject = ViewportObject:Clone()
                Info.Object.Archivable = false
            end
        end

        local Viewport = {
            Connections = {},
            Destroyed = false,

            Object = ViewportObject :: PVInstance,
            Camera = if not Info.Camera then Instance.new("Camera") else Info.Camera,
            Interactive = Info.Interactive,
            AutoFocus = Info.AutoFocus,
            Visible = Info.Visible,
            Type = "Viewport",
        }

        assert(
            typeof(Viewport.Object) == "Instance" and (Viewport.Object:IsA("BasePart") or Viewport.Object:IsA("Model")),
            "Instance must be a BasePart or Model."
        )

        assert(
            typeof(Viewport.Camera) == "Instance" and Viewport.Camera:IsA("Camera"),
            "Camera must be a valid Camera instance."
        )

        local function GetModelSize(model)
            if model:IsA("BasePart") then
                return model.Size
            end

            return select(2, model:GetBoundingBox())
        end

        local function FocusCamera()
            local ModelSize = GetModelSize(Viewport.Object)
            local MaxExtent = math.max(ModelSize.X, ModelSize.Y, ModelSize.Z)
            local CameraDistance = MaxExtent * 2
            local ModelPosition = (Viewport.Object :: PVInstance):GetPivot().Position

            Viewport.Camera.CFrame = CFrame.new(ModelPosition + Vector3.new(0, MaxExtent / 2, CameraDistance), ModelPosition)
        end

        local function GetPivotPosition()
            return (Viewport.Object :: PVInstance):GetPivot().Position
        end

        local function OrbitCamera(Yaw: number, Pitch: number)
            local Position = GetPivotPosition()
            local Camera = Viewport.Camera

            local RotationY = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), Yaw)
            Camera.CFrame = CFrame.new(Position) * RotationY * CFrame.new(-Position) * Camera.CFrame

            local RotationX = CFrame.fromAxisAngle(Camera.CFrame.RightVector, Pitch)
            local PitchedCFrame = CFrame.new(Position) * RotationX * CFrame.new(-Position) * Camera.CFrame

            if PitchedCFrame.UpVector.Y > 0.1 then
                Camera.CFrame = PitchedCFrame
            end
        end

        local function ZoomCamera(Amount: number)
            Viewport.Camera.CFrame += Viewport.Camera.CFrame.LookVector * Amount
        end

        local Holder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, Info.Height),
            Visible = Viewport.Visible,
            Parent = Container,
        })

        local Box = New("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            BorderColor3 = "OutlineColor",
            BorderSizePixel = 1,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 1),
            Parent = Holder,
        })

        New("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 4),
            Parent = Box,
        })

        local ViewportFrame = New("ViewportFrame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Parent = Box,
            CurrentCamera = Viewport.Camera,
            Active = Viewport.Interactive,
        })

        table.insert(Viewport.Connections, ViewportFrame.MouseEnter:Connect(function()
            if not Viewport.Interactive then
                return
            end

            for _, Side in Groupbox.Tab.Sides do
                Side.ScrollingEnabled = false
            end
        end))

        table.insert(Viewport.Connections, ViewportFrame.MouseLeave:Connect(function()
            if not Viewport.Interactive then
                return
            end

            for _, Side in Groupbox.Tab.Sides do
                Side.ScrollingEnabled = true
            end
        end))

        table.insert(Viewport.Connections, ViewportFrame.InputBegan:Connect(function(input)
            if not Viewport.Interactive then
                return
            end

            if input.UserInputType == Enum.UserInputType.MouseButton2 or (input.UserInputType == Enum.UserInputType.Touch and not Pinching) then
                Dragging = true
                LastMousePos = input.Position
            end
        end))

        table.insert(Viewport.Connections, UserInputService.InputEnded:Connect(function(input)
            if Library.Unloaded then
                return
            end

            if not Viewport.Interactive then
                return
            end

            if input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.Touch then
                Dragging = false
            end
        end))

        table.insert(Viewport.Connections, UserInputService.InputChanged:Connect(function(input)
            if Library.Unloaded then
                return
            end

            if not Viewport.Interactive or not Dragging or Pinching then
                return
            end

            if
                input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch
            then
                local MouseDelta = input.Position - LastMousePos
                LastMousePos = input.Position

                OrbitCamera(-MouseDelta.X * 0.01, -MouseDelta.Y * 0.01)
            end
        end))

        table.insert(Viewport.Connections, ViewportFrame.InputChanged:Connect(function(input)
            if not Viewport.Interactive then
                return
            end

            if input.UserInputType == Enum.UserInputType.MouseWheel then
                ZoomCamera(input.Position.Z * 2)
            end
        end))

        table.insert(Viewport.Connections, UserInputService.TouchPinch:Connect(function(touchPositions, _, _, state)
            if Library.Unloaded then
                return
            end

            if not Viewport.Interactive or not Library:MouseIsOverFrame(ViewportFrame, touchPositions[1]) then
                return
            end

            if state == Enum.UserInputState.Begin then
                Pinching = true
                Dragging = false
                LastPinchDist = (touchPositions[1] - touchPositions[2]).Magnitude
            elseif state == Enum.UserInputState.Change then
                local currentDist = (touchPositions[1] - touchPositions[2]).Magnitude
                local delta = (currentDist - LastPinchDist) * 0.1
                LastPinchDist = currentDist
                ZoomCamera(delta)
            elseif state == Enum.UserInputState.End or state == Enum.UserInputState.Cancel then
                Pinching = false
            end
        end))

        ;(Viewport.Object :: PVInstance).Parent = ViewportFrame
        if Viewport.AutoFocus then
            FocusCamera()
        end

        function Viewport:SetObject(Object: Instance, Clone: boolean?)
            assert(Object, "Object cannot be nil.")

            if Clone then
                Object = Object:Clone()
            end

            if Viewport.Object then
                Viewport.Object:Destroy()
            end

            Viewport.Object = Object
            ;(Viewport.Object :: PVInstance).Parent = ViewportFrame

            QueueResize(Groupbox)
        end

        function Viewport:SetHeight(Height: number)
            assert(Height > 0, "Height must be greater than 0.")

            Holder.Size = UDim2.new(1, 0, 0, Height)
            QueueResize(Groupbox)
        end

        function Viewport:Focus()
            if not Viewport.Object then
                return
            end

            FocusCamera()
        end

        function Viewport:SetCamera(Camera: Instance)
            assert(
                Camera and typeof(Camera) == "Instance" and Camera:IsA("Camera"),
                "Camera must be a valid Camera instance."
            )

            Viewport.Camera = Camera
            ViewportFrame.CurrentCamera = Camera
        end

        function Viewport:SetCameraCFrame(NewCFrame: CFrame)
            assert(typeof(NewCFrame) == "CFrame", "CFrame must be a valid CFrame.")

            Viewport.Camera.CFrame = NewCFrame
        end

        function Viewport:GetCameraCFrame(): CFrame
            return Viewport.Camera.CFrame
        end

        function Viewport:Rotate(Yaw: number, Pitch: number?)
            if not Viewport.Object then
                return
            end

            OrbitCamera(math.rad(Yaw or 0), math.rad(Pitch or 0))
        end

        function Viewport:Zoom(Amount: number)
            assert(typeof(Amount) == "number", "Amount must be a number.")

            ZoomCamera(Amount)
        end

        function Viewport:LookAt(Target: Vector3?)
            if not Target and not Viewport.Object then
                return
            end

            Viewport.Camera.CFrame = CFrame.lookAt(Viewport.Camera.CFrame.Position, Target or GetPivotPosition())
        end

        function Viewport:SetDistance(Distance: number)
            assert(typeof(Distance) == "number" and Distance > 0, "Distance must be greater than 0.")
            if not Viewport.Object then
                return
            end

            local Position = GetPivotPosition()
            local Offset = Viewport.Camera.CFrame.Position - Position
            local Direction = Offset.Magnitude > 0 and Offset.Unit or -Viewport.Camera.CFrame.LookVector

            Viewport.Camera.CFrame = CFrame.lookAt(Position + Direction * Distance, Position)
        end

        function Viewport:GetDistance(): number
            if not Viewport.Object then
                return 0
            end

            return (Viewport.Camera.CFrame.Position - GetPivotPosition()).Magnitude
        end

        function Viewport:SetFieldOfView(FieldOfView: number)
            assert(typeof(FieldOfView) == "number", "FieldOfView must be a number.")

            Viewport.Camera.FieldOfView = math.clamp(FieldOfView, 1, 120)
        end

        function Viewport:SetInteractive(Interactive: boolean)
            Viewport.Interactive = Interactive
            ViewportFrame.Active = Interactive
        end

        function Viewport:SetVisible(Visible: boolean)
            Viewport.Visible = Visible

            Holder.Visible = Viewport.Visible
            QueueResize(Groupbox)
        end

        QueueResize(Groupbox)

        Viewport.Holder = Holder
        table.insert(Groupbox.Elements, Viewport)

        Options[Idx] = Viewport

        function Viewport:Destroy()
            Viewport.Destroyed = true

            if Viewport.Connections then
                for _, Connection in Viewport.Connections do
                    Connection:Disconnect()
                end
            end

            if Holder then
                Holder:Destroy()
            end

            local ElemIdx = table.find(Groupbox.Elements, Viewport)
            if ElemIdx then
                table.remove(Groupbox.Elements, ElemIdx)
            end

            QueueResize(Groupbox)
            Options[Idx] = nil
        end

        return Viewport
    end

    function Funcs:AddImage(Idx, Info)
        if self.Destroyed then return nil end

        Info = Library:Validate(Info, Templates.Image)

        local Groupbox = self
        local Container = Groupbox.Container

        local Image = {
            Connections = {},
            Destroyed = false,

            Image = Info.Image,
            Color = Info.Color,
            RectOffset = Info.RectOffset,
            RectSize = Info.RectSize,
            Height = Info.Height,
            ScaleType = Info.ScaleType,
            Transparency = Info.Transparency,
            BackgroundTransparency = Info.BackgroundTransparency,

            Visible = Info.Visible,
            Type = "Image",
        }

        local Holder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, Info.Height),
            Visible = Image.Visible,
            Parent = Container,
        })

        local Box = New("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            BackgroundTransparency = Image.BackgroundTransparency,
            ClipsDescendants = true,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 1),
            Parent = Holder,
        })
        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                Parent = Box,
            })
        )
        New("UIStroke", {
            Color = "OutlineColor",
            Parent = Box,
        })

        New("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 4),
            Parent = Box,
        })

        local Icon = Library:GetCustomIcon(Image.Image)
        assert(Icon, "Image must be a valid Roblox asset or a valid URL or a valid lucide icon.")

        local ImageLabel = New("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ImageTransparency = Image.Transparency,
            ImageColor3 = Image.Color,
            ScaleType = Image.ScaleType,
            Parent = Box,
        })
        FillInstance(ImageContent(Icon), ImageLabel)

        function Image:SetHeight(Height: number)
            assert(Height > 0, "Height must be greater than 0.")

            Image.Height = Height
            Holder.Size = UDim2.new(1, 0, 0, Height)
            QueueResize(Groupbox)
        end

        function Image:SetImage(NewImage: string)
            assert(typeof(NewImage) == "string", "Image must be a string.")

            local Icon = Library:GetCustomIcon(NewImage)
            assert(Icon, "Image must be a valid Roblox asset or a valid URL or a valid lucide icon.")

            Image.RectOffset = Icon.ImageRectOffset
            Image.RectSize = Icon.ImageRectSize

            FillInstance(ImageContent(Icon), ImageLabel)
            Image.Image = Icon.Url
        end

        function Image:SetColor(Color: Color3)
            assert(typeof(Color) == "Color3", "Color must be a Color3 value.")

            ImageLabel.ImageColor3 = Color
            Image.Color = Color
        end

        function Image:SetRectOffset(RectOffset: Vector2)
            assert(typeof(RectOffset) == "Vector2", "RectOffset must be a Vector2 value.")

            ImageLabel.ImageRectOffset = RectOffset
            Image.RectOffset = RectOffset
        end

        function Image:SetRectSize(RectSize: Vector2)
            assert(typeof(RectSize) == "Vector2", "RectSize must be a Vector2 value.")

            ImageLabel.ImageRectSize = RectSize
            Image.RectSize = RectSize
        end

        function Image:SetScaleType(ScaleType: Enum.ScaleType)
            assert(
                typeof(ScaleType) == "EnumItem" and ScaleType:IsA("ScaleType"),
                "ScaleType must be a valid Enum.ScaleType."
            )

            ImageLabel.ScaleType = ScaleType
            Image.ScaleType = ScaleType
        end

        function Image:SetTransparency(Transparency: number)
            assert(typeof(Transparency) == "number", "Transparency must be a number between 0 and 1.")
            assert(Transparency >= 0 and Transparency <= 1, "Transparency must be between 0 and 1.")

            ImageLabel.ImageTransparency = Transparency
            Image.Transparency = Transparency
        end

        function Image:SetVisible(Visible: boolean)
            Image.Visible = Visible

            Holder.Visible = Image.Visible
            QueueResize(Groupbox)
        end

        QueueResize(Groupbox)

        Image.Holder = Holder
        table.insert(Groupbox.Elements, Image)

        Options[Idx] = Image

        function Image:Destroy()
            Image.Destroyed = true

            if Holder then
                Holder:Destroy()
            end

            local ElemIdx = table.find(Groupbox.Elements, Image)
            if ElemIdx then
                table.remove(Groupbox.Elements, ElemIdx)
            end

            QueueResize(Groupbox)
            Options[Idx] = nil
        end

        return Image
    end

    function Funcs:AddVideo(Idx, Info)
        if self.Destroyed then return nil end

        Info = Library:Validate(Info, Templates.Video)

        local Groupbox = self
        local Container = Groupbox.Container

        local Video = {
            Connections = {},
            Destroyed = false,

            Video = Info.Video,
            Looped = Info.Looped,
            Playing = Info.Playing,
            Volume = Info.Volume,
            Height = Info.Height,
            Visible = Info.Visible,

            Type = "Video",
        }

        local Holder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, Info.Height),
            Visible = Video.Visible,
            Parent = Container,
        })

        local Box = New("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            BorderColor3 = "OutlineColor",
            BorderSizePixel = 1,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 1),
            Parent = Holder,
        })

        New("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 4),
            Parent = Box,
        })

        local VideoFrameInstance = New("VideoFrame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Video = Video.Video,
            Looped = Video.Looped,
            Volume = Video.Volume,
            Parent = Box,
        })

        VideoFrameInstance.Playing = Video.Playing

        function Video:SetHeight(Height: number)
            assert(Height > 0, "Height must be greater than 0.")

            Video.Height = Height
            Holder.Size = UDim2.new(1, 0, 0, Height)
            QueueResize(Groupbox)
        end

        function Video:SetVideo(NewVideo: string)
            assert(typeof(NewVideo) == "string", "Video must be a string.")

            VideoFrameInstance.Video = NewVideo
            Video.Video = NewVideo
        end

        function Video:SetLooped(Looped: boolean)
            assert(typeof(Looped) == "boolean", "Looped must be a boolean.")

            VideoFrameInstance.Looped = Looped
            Video.Looped = Looped
        end

        function Video:SetVolume(Volume: number)
            assert(typeof(Volume) == "number", "Volume must be a number between 0 and 10.")

            VideoFrameInstance.Volume = Volume
            Video.Volume = Volume
        end

        function Video:SetPlaying(Playing: boolean)
            assert(typeof(Playing) == "boolean", "Playing must be a boolean.")

            VideoFrameInstance.Playing = Playing
            Video.Playing = Playing
        end

        function Video:Play()
            VideoFrameInstance.Playing = true
            Video.Playing = true
        end

        function Video:Pause()
            VideoFrameInstance.Playing = false
            Video.Playing = false
        end

        function Video:SetVisible(Visible: boolean)
            Video.Visible = Visible

            Holder.Visible = Video.Visible
            QueueResize(Groupbox)
        end

        QueueResize(Groupbox)

        Video.Holder = Holder
        Video.VideoFrame = VideoFrameInstance
        table.insert(Groupbox.Elements, Video)

        Options[Idx] = Video

        function Video:Destroy()
            Video.Destroyed = true

            if Video.Connections then
                for _, Connection in Video.Connections do
                    Connection:Disconnect()
                end
            end

            if Holder then
                Holder:Destroy()
            end

            local ElemIdx = table.find(Groupbox.Elements, Video)
            if ElemIdx then
                table.remove(Groupbox.Elements, ElemIdx)
            end

            QueueResize(Groupbox)
            Options[Idx] = nil
        end

        return Video
    end

    function Funcs:AddUIPassthrough(Idx, Info)
        if self.Destroyed then return nil end

        Info = Library:Validate(Info, Templates.UIPassthrough)

        local Groupbox = self
        local Container = Groupbox.Container

        assert(Info.Instance, "Instance must be provided.")
        assert(
            typeof(Info.Instance) == "Instance" and Info.Instance:IsA("GuiBase2d"),
            "Instance must inherit from GuiBase2d."
        )
        assert(typeof(Info.Height) == "number" and Info.Height > 0, "Height must be a number greater than 0.")

        local Passthrough = {
            Connections = {},
            Destroyed = false,

            Instance = Info.Instance,
            Height = Info.Height,
            Visible = Info.Visible,

            Type = "UIPassthrough",
        }

        local Holder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, Info.Height),
            Visible = Passthrough.Visible,
            Parent = Container,
        })

        Passthrough.Instance.Parent = Holder

        QueueResize(Groupbox)

        function Passthrough:SetHeight(Height: number)
            assert(typeof(Height) == "number" and Height > 0, "Height must be a number greater than 0.")

            Passthrough.Height = Height
            Holder.Size = UDim2.new(1, 0, 0, Height)
            QueueResize(Groupbox)
        end

        function Passthrough:SetInstance(Instance: Instance)
            assert(Instance, "Instance must be provided.")
            assert(
                typeof(Instance) == "Instance" and Instance:IsA("GuiBase2d"),
                "Instance must inherit from GuiBase2d."
            )

            if Passthrough.Instance then
                Passthrough.Instance.Parent = nil
            end

            Passthrough.Instance = Instance
            Passthrough.Instance.Parent = Holder
        end

        function Passthrough:SetVisible(Visible: boolean)
            Passthrough.Visible = Visible

            Holder.Visible = Passthrough.Visible
            QueueResize(Groupbox)
        end

        Passthrough.Holder = Holder
        table.insert(Groupbox.Elements, Passthrough)

        Options[Idx] = Passthrough

        function Passthrough:Destroy()
            Passthrough.Destroyed = true

            if Passthrough.Connections then
                for _, Connection in Passthrough.Connections do
                    Connection:Disconnect()
                end
            end

            if Holder then
                Holder:Destroy()
            end

            local ElemIdx = table.find(Groupbox.Elements, Passthrough)
            if ElemIdx then
                table.remove(Groupbox.Elements, ElemIdx)
            end

            QueueResize(Groupbox)
            Options[Idx] = nil
        end

        return Passthrough
    end

    function Funcs:AddDependencyBox()
        if self.Destroyed then return nil end

        local Groupbox = self
        local Container = Groupbox.Container

        local DepboxContainer
        local DepboxList

        do
            DepboxContainer = New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Visible = false,
                Parent = Container,
            })

            DepboxList = New("UIListLayout", {
                Padding = UDim.new(0, 8),
                Parent = DepboxContainer,
            })
        end

        local Depbox = {
            Connections = {},
            Destroyed = false,

            Visible = false,
            Dependencies = {},

            Holder = DepboxContainer,
            Container = DepboxContainer,

            Elements = {},
            DependencyBoxes = {}
        }

        function Depbox:Resize()
            DepboxContainer.Size = UDim2.new(1, 0, 0, DepboxList.AbsoluteContentSize.Y / Library.DPIScale)
            QueueResize(Groupbox)
        end

        function Depbox:Update(CancelSearch)
            for _, Dependency in Depbox.Dependencies do
                local Element = Dependency[1]
                local Value = Dependency[2]

                if Element.Disabled then
                    DepboxContainer.Visible = false
                    Depbox.Visible = false
                    return
                end

                if Element.Type == "Toggle" and Element.Value ~= Value then
                    DepboxContainer.Visible = false
                    Depbox.Visible = false
                    return
                elseif Element.Type == "Dropdown" then
                    if typeof(Element.Value) == "table" then
                        if not Element.Value[Value] then
                            DepboxContainer.Visible = false
                            Depbox.Visible = false
                            return
                        end
                    else
                        if Element.Value ~= Value then
                            DepboxContainer.Visible = false
                            Depbox.Visible = false
                            return
                        end
                    end
                end
            end

            Depbox.Visible = true
            DepboxContainer.Visible = true
            if not Library.Searching then
                QueueResize(Depbox)
            elseif not CancelSearch then
                QueueSearchUpdate()
            end
        end

        table.insert(Depbox.Connections, DepboxList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            if not Depbox.Visible then
                return
            end

            QueueResize(Depbox)
        end))

        function Depbox:SetupDependencies(Dependencies)
            for _, Dependency in Dependencies do
                assert(typeof(Dependency) == "table", "Dependency should be a table.")
                assert(Dependency[1] ~= nil, "Dependency is missing element.")
                assert(Dependency[2] ~= nil, "Dependency is missing expected value.")
            end

            Depbox.Dependencies = Dependencies
            Depbox:Update()
        end

        table.insert(Depbox.Connections, DepboxContainer:GetPropertyChangedSignal("Visible"):Connect(function()
            QueueResize(Depbox)
        end))

        setmetatable(Depbox, BaseGroupbox)

        table.insert(Groupbox.DependencyBoxes, Depbox)
        table.insert(Library.DependencyBoxes, Depbox)

        function Depbox:Destroy()
            Depbox.Destroyed = true

            if Depbox.Connections then
                for _, Connection in Depbox.Connections do
                    Connection:Disconnect()
                end
            end

            for _, Element in table.clone(Depbox.Elements) do
                if Element.Destroy then
                    Element:Destroy()
                end
            end

            for _, SubDepbox in Depbox.DependencyBoxes do
                if SubDepbox.Destroy then
                    SubDepbox:Destroy()
                end
            end

            if DepboxContainer then
                DepboxContainer:Destroy()
            end

            local ElemIdx = table.find(Groupbox.DependencyBoxes, Depbox)
            if ElemIdx then
                table.remove(Groupbox.DependencyBoxes, ElemIdx)
            end

            local LibIdx = table.find(Library.DependencyBoxes, Depbox)
            if LibIdx then
                table.remove(Library.DependencyBoxes, LibIdx)
            end
        end

        return Depbox
    end

    function Funcs:AddDependencyGroupbox()
        if self.Destroyed then return nil end

        local Groupbox = self
        local Tab = Groupbox.Tab
        local BoxHolder = Groupbox.BoxHolder

        local DepGroupboxContainer
        local DepGroupboxList

        do
            DepGroupboxContainer = New("Frame", {
                BackgroundColor3 = "BackgroundColor",
                Size = UDim2.fromScale(1, 0),
                Visible = false,
                Parent = BoxHolder,
            })
            table.insert(
                Library.Corners,
                New("UICorner", {
                    CornerRadius = UDim.new(0, Library.CornerRadius),
                    Parent = DepGroupboxContainer,
                })
            )
            Library:AddOutline(DepGroupboxContainer)

            DepGroupboxList = New("UIListLayout", {
                Padding = UDim.new(0, 8),
                Parent = DepGroupboxContainer,
            })
            New("UIPadding", {
                PaddingBottom = UDim.new(0, 7),
                PaddingLeft = UDim.new(0, 7),
                PaddingRight = UDim.new(0, 7),
                PaddingTop = UDim.new(0, 7),
                Parent = DepGroupboxContainer,
            })
        end

        local DepGroupbox = {
            Connections = {},
            Destroyed = false,

            Visible = false,
            Dependencies = {},

            BoxHolder = BoxHolder,
            Holder = DepGroupboxContainer,
            Container = DepGroupboxContainer,

            Tab = Tab,
            Elements = {},
            DependencyBoxes = {},
        }

        function DepGroupbox:Resize()
            DepGroupboxContainer.Size = UDim2.new(1, 0, 0, (DepGroupboxList.AbsoluteContentSize.Y / Library.DPIScale) + 18)
            if Groupbox.RefreshBoxHolderLayout then
                Groupbox.RefreshBoxHolderLayout()
            end
        end

        function DepGroupbox:Update(CancelSearch)
            for _, Dependency in DepGroupbox.Dependencies do
                local Element = Dependency[1]
                local Value = Dependency[2]

                if Element.Disabled then
                    DepGroupboxContainer.Visible = false
                    DepGroupbox.Visible = false
                    return
                end

                if Element.Type == "Toggle" and Element.Value ~= Value then
                    DepGroupboxContainer.Visible = false
                    DepGroupbox.Visible = false
                    return
                elseif Element.Type == "Dropdown" then
                    if typeof(Element.Value) == "table" then
                        if not Element.Value[Value] then
                            DepGroupboxContainer.Visible = false
                            DepGroupbox.Visible = false
                            return
                        end
                    else
                        if Element.Value ~= Value then
                            DepGroupboxContainer.Visible = false
                            DepGroupbox.Visible = false
                            return
                        end
                    end
                end
            end

            DepGroupbox.Visible = true
            if not Library.Searching then
                DepGroupboxContainer.Visible = true
                DepGroupbox:Resize()
            elseif not CancelSearch then
                QueueSearchUpdate()
            end
        end

        function DepGroupbox:SetupDependencies(Dependencies)
            for _, Dependency in Dependencies do
                assert(typeof(Dependency) == "table", "Dependency should be a table.")
                assert(Dependency[1] ~= nil, "Dependency is missing element.")
                assert(Dependency[2] ~= nil, "Dependency is missing expected value.")
            end

            DepGroupbox.Dependencies = Dependencies
            DepGroupbox:Update()
        end

        setmetatable(DepGroupbox, BaseGroupbox)

        table.insert(Tab.DependencyGroupboxes, DepGroupbox)
        table.insert(Library.DependencyBoxes, DepGroupbox :: any)

        function DepGroupbox:Destroy()
            DepGroupbox.Destroyed = true

            if DepGroupbox.Connections then
                for _, Connection in DepGroupbox.Connections do
                    Connection:Disconnect()
                end
            end

            for _, Element in table.clone(DepGroupbox.Elements) do
                if Element.Destroy then
                    Element:Destroy()
                end
            end

            for _, SubDepbox in DepGroupbox.DependencyBoxes do
                if SubDepbox.Destroy then
                    SubDepbox:Destroy()
                end
            end

            if DepGroupboxContainer then
                DepGroupboxContainer:Destroy()
            end

            local ElemIdx = table.find(Tab.DependencyGroupboxes, DepGroupbox)
            if ElemIdx then
                table.remove(Tab.DependencyGroupboxes, ElemIdx)
            end

            local LibIdx = table.find(Library.DependencyBoxes, DepGroupbox)
            if LibIdx then
                table.remove(Library.DependencyBoxes, LibIdx)
            end
        end

        return DepGroupbox
    end

    BaseGroupbox.__index = Funcs
    BaseGroupbox.__namecall = function(_, Key, ...)
        return Funcs[Key](...)
    end
end

function Library:SetFont(FontFace)
    if typeof(FontFace) == "EnumItem" then
        FontFace = Font.fromEnum(FontFace :: any)
    end

    Library.Scheme.Font = FontFace
    Library:UpdateColorsUsingRegistry()

    for _, Label in Labels do
        if Label.DoesWrap then
            Label:Display()
            Label.Parent:Resize()
        end
    end

    if Library.Window and Library.Window.RefreshTitleSize then
        Library.Window:RefreshTitleSize()
    end
end

function Library:SetBackgroundImage(Image: string | number)
    assert(typeof(Image) == "string" or typeof(Image) == "number", "Expected string/number got " .. typeof(Image))

    Library.Scheme.BackgroundImage = Image
    if Library.Window then
        Library.Window:SetBackgroundImage(Image)
    end

    Library:UpdateColorsUsingRegistry()
end

local function GetNotifySide(): (boolean, boolean)
    local Side = tostring(Library.NotifySide):lower()
    return Side:find("left") ~= nil, Side:find("bottom") ~= nil
end

function Library:UpdateNotificationPositions(Snap: boolean?)
    local IsLeft, IsBottom = GetNotifySide()
    local XScale, YScale, YSign = IsLeft and 0 or 1, IsBottom and 1 or 0, IsBottom and -1 or 1
    local RunningY = 0

    for _, FakeBackground in NotifyOrder do
        local Data = Library.Notifications[FakeBackground]
        if not (Data and FakeBackground.Parent) then continue end

        local Target = UDim2.new(XScale, 0, YScale, RunningY * YSign)
        if Snap or not Data.PositionInitialized then
            FakeBackground.Position = Target
            Data.PositionInitialized = true

        elseif FakeBackground.Position ~= Target then
            TweenService:Create(FakeBackground, Library.NotifyTweenInfo, {
                Position = Target,
            }):Play()
        end

        RunningY = RunningY + FakeBackground.AbsoluteSize.Y / Library.DPIScale + 8
    end
end

function Library:SetNotifySide(Side: "Left" | "Right" | "TopLeft" | "TopRight" | "BottomLeft" | "BottomRight" | string)
    Library.NotifySide = Side

    local IsLeft, IsBottom = GetNotifySide()
    local Anchor = Vector2.new(IsLeft and 0 or 1, IsBottom and 1 or 0)
    NotificationArea.AnchorPoint = Anchor
    NotificationArea.Position = UDim2.new(Anchor.X, IsLeft and 6 or -6, Anchor.Y, IsBottom and -6 or 6)

    for FakeBackground in Library.Notifications do
        if not (FakeBackground and FakeBackground.Parent) then continue end
        FakeBackground.AnchorPoint = Anchor
    end

    if Library.UpdateNotificationPositions then
        Library:UpdateNotificationPositions(true)
    end
end

function Library:Notify(...)
    local Data = {}
    local Info = select(1, ...)

    if typeof(Info) == "table" then
        Data.Title = tostring(Info.Title)
        Data.TitleColor = Info.TitleColor

        Data.Description = tostring(Info.Description)
        Data.DescriptionColor = Info.DescriptionColor

        Data.Time = Info.Time or 5
        Data.SoundId = Info.SoundId
        Data.Steps = Info.Steps
        Data.Persist = Info.Persist

        Data.Callback = typeof(Info.Callback) == "function" and Info.Callback or nil
        Data.Closable = Info.Closable == true

        Data.Icon = Info.Icon
        Data.BigIcon = Info.BigIcon
        Data.IconColor = Info.IconColor

        Data.Volume = tonumber(Info.Volume) or 3
    else
        Data.Description = tostring(Info)
        Data.Time = select(2, ...) or 5
        Data.SoundId = select(3, ...)
        Data.Volume = select(4, ...) or 3
    end
    Data.Destroyed = false

    local DeletedInstance = false
    local DeleteConnection = nil
    if typeof(Data.Time) == "Instance" then
        DeleteConnection = Data.Time.Destroying:Connect(function()
            DeletedInstance = true

            DeleteConnection:Disconnect()
            DeleteConnection = nil
        end)
    end

    local IsLeft, IsBottom = GetNotifySide()
    local FakeBackground = New("Frame", {
        AnchorPoint = Vector2.new(IsLeft and 0 or 1, IsBottom and 1 or 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(0, 0),
        Visible = false,
        Parent = NotificationArea,
    })

    local Holder = New("Frame", {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = "MainColor",
        Position = IsLeft and UDim2.new(-1, -8, 0, 0) or UDim2.new(1, 8, 0, 0),
        Size = UDim2.new(1, 0, 0, 0),
        ZIndex = 5,
        Parent = FakeBackground,
    })
    table.insert(
        Library.Corners,
        New("UICorner", {
            CornerRadius = UDim.new(0, Library.CornerRadius),
            Parent = Holder,
        })
    )
    Library:AddOutline(Holder)

    local ContentHolder = New("Frame", {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = Holder,
    })
    New("UIListLayout", {
        Padding = UDim.new(0, 4),
        Parent = ContentHolder,
    })
    New("UIPadding", {
        PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8),
        PaddingTop = UDim.new(0, 8),
        Parent = ContentHolder,
    })

    local CloseButton
    if Data.Closable then
        CloseButton = Library:CreateIcon(CloseIcon, {
            AnchorPoint = Vector2.new(1, 0),
            ImageColor3 = "FontColor",
            ImageTransparency = 0.5,
            Position = UDim2.new(1, -8, 0, 8),
            Size = UDim2.fromOffset(14, 14),
            ZIndex = 6,
            Parent = Holder,
        }, true)

        CloseButton.MouseEnter:Connect(function()
            TweenIcon(CloseButton, { ImageTransparency = 0 })
        end)
        CloseButton.MouseLeave:Connect(function()
            TweenIcon(CloseButton, { ImageTransparency = 0.5 })
        end)
        CloseButton.MouseButton1Click:Connect(function()
            Data:Destroy("user")
        end)
    end

    local ContentContainer = New("Frame", {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.fromOffset(0, 0),
        Parent = ContentHolder,
    })

    if Data.BigIcon then
        New("UIListLayout", {
            Padding = UDim.new(0, 8),
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Parent = ContentContainer,
        })
    end

    local BigIconLabel
    if Data.BigIcon then
        local ParsedIcon = Library:GetCustomIcon(Data.BigIcon)
        if ParsedIcon then
            BigIconLabel = Library:CreateIcon(ParsedIcon, {
                Size = UDim2.fromOffset(24, 24),
                ImageColor3 = Data.IconColor or "AccentColor",
                Parent = ContentContainer,
            })
        end
    end

    local TextContainer = New("Frame", {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.fromOffset(0, 0),
        Parent = ContentContainer,
    })
    New("UIListLayout", {
        Padding = UDim.new(0, 4),
        Parent = TextContainer,
    })

    local TitleContainer
    if Data.Title then
        TitleContainer = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(0, 0),
            Parent = TextContainer,
        })
    end

    local IconLabel
    if Data.Icon and TitleContainer then
        local ParsedIcon = Library:GetCustomIcon(Data.Icon)
        if ParsedIcon then
            IconLabel = Library:CreateIcon(ParsedIcon, {
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 0, 0.5, 1),
                Size = UDim2.fromOffset(15, 15),
                ImageColor3 = Data.IconColor or "FontColor",
                Parent = TitleContainer,
            })
        end
    end

    local Title
    local Desc
    local TitleX = 0
    local DescX = 0

    local TimerFill

    if Data.Title then
        Title = New("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.None,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, (IconLabel and 21 or 0), 0.5, 0),
            Size = UDim2.fromScale(0, 0),
            Text = Data.Title,
            TextColor3 = Data.TitleColor or "FontColor",
            TextSize = 15,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextWrapped = true,
            Parent = TitleContainer,
        })
    end

    if Data.Description then
        Desc = New("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.None,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0, 0),
            Text = Data.Description,
            TextColor3 = Data.DescriptionColor or "FontColor",
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = true,
            Parent = TextContainer,
        })
    end

    function Data:Resize()
        local ExtraWidth = BigIconLabel and 32 or 0
        local IconWidth = IconLabel and 21 or 0
        local CloseWidth = Data.Closable and 20 or 0
        local MaxTextWidth = math.max(
            40,
            (NotificationArea.AbsoluteSize.X / Library.DPIScale) - 24 - ExtraWidth - CloseWidth
        )

        if Title then
            local X, Y = Library:GetTextBounds(Title.Text, Title.FontFace, Title.TextSize, MaxTextWidth - IconWidth)
            Title.Size = UDim2.fromOffset(X, Y)
            TitleX = X + IconWidth
            TitleContainer.Size = UDim2.fromOffset(TitleX, math.max(Y, IconLabel and 16 or 0))
        end

        if Desc then
            local X, Y = Library:GetTextBounds(Desc.Text, Desc.FontFace, Desc.TextSize, MaxTextWidth)
            Desc.Size = UDim2.fromOffset(X, Y)
            DescX = X
        end

        FakeBackground.Size = UDim2.fromOffset(math.max(TitleX, DescX) + 24 + ExtraWidth + CloseWidth, 0)

        if Library.Notifications[FakeBackground] then
            task.defer(function()
                if Data.Destroyed or not FakeBackground.Parent then
                    return
                end

                if FakeBackground.AbsoluteSize.Y <= 0 then
                    task.defer(function()
                        if Data.Destroyed or not FakeBackground.Parent then
                            return
                        end

                        Library:UpdateNotificationPositions(true)
                    end)
                    return
                end

                Library:UpdateNotificationPositions(true)
            end)
        end
    end

    function Data:ChangeTitle(Text)
        if Title then
            Data.Title = tostring(Text)
            Title.Text = Data.Title
            Data:Resize()
        end
    end

    function Data:ChangeDescription(Text)
        if Desc then
            Data.Description = tostring(Text)
            Desc.Text = Data.Description
            Data:Resize()
        end
    end

    function Data:ChangeStep(NewStep)
        if TimerFill and Data.Steps then
            NewStep = math.clamp(NewStep or 0, 0, Data.Steps)
            TimerFill.Size = UDim2.fromScale(NewStep / Data.Steps, 1)
        end
    end

    function Data:Destroy(Reason)
        if Data.Destroyed then
            return
        end

        Reason = Reason or "script"
        Data.Destroyed = true

        if Data.Callback then
            pcall(Data.Callback, Reason)
        end

        if typeof(Data.Time) == "Instance" then
            pcall(Data.Time.Destroy, Data.Time)
        end

        if DeleteConnection then
            DeleteConnection:Disconnect()
        end

        if FakeBackground then
            local Idx = table.find(NotifyOrder, FakeBackground)
            if Idx then
                table.remove(NotifyOrder, Idx)
            end
        end

        Library:UpdateNotificationPositions()

        TweenService
            :Create(Holder, Library.NotifyTweenInfo, {
                Position = GetNotifySide() and UDim2.new(-1, -8, 0, -2) or UDim2.new(1, 8, 0, -2),
            })
            :Play()

        task.delay(Library.NotifyTweenInfo.Time, function()
            Library.Notifications[FakeBackground] = nil
            FakeBackground:Destroy()
        end)
    end

    local TimerHolder = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 7),
        Visible = (Data.Persist ~= true and typeof(Data.Time) ~= "Instance") or typeof(Data.Steps) == "number",
        Parent = ContentHolder,
    })
    local TimerBar = New("Frame", {
        BackgroundColor3 = "BackgroundColor",
        BorderColor3 = "OutlineColor",
        BorderSizePixel = 1,
        Position = UDim2.fromOffset(0, 3),
        Size = UDim2.new(1, 0, 0, 2),
        Parent = TimerHolder,
    })
    TimerFill = New("Frame", {
        BackgroundColor3 = "AccentColor",
        Size = UDim2.fromScale(1, 1),
        Parent = TimerBar,
    })

    if typeof(Data.Time) == "Instance" then
        TimerFill.Size = UDim2.fromScale(0, 1)
    end
    if Data.SoundId then
        local SoundId = Data.SoundId
        if typeof(SoundId) == "number" then
            SoundId = string.format("rbxassetid://%d", SoundId)
        end

        New("Sound", {
            SoundId = SoundId,
            Volume = tonumber(Data.Volume) or 3,
            PlayOnRemove = true,
            Parent = SoundService,
        }):Destroy()
    end

    Data.Holder = Holder

    table.insert(NotifyOrder, FakeBackground)
    Library.Notifications[FakeBackground] = Data

    Data:Resize()

    FakeBackground.Visible = true
    TweenService:Create(Holder, Library.NotifyTweenInfo, {
        Position = UDim2.fromOffset(0, 0),
    }):Play()

    task.defer(function()
        if not Data.Destroyed then
            Library:UpdateNotificationPositions(true)
        end
    end)

    task.delay(Library.NotifyTweenInfo.Time, function()
        if Data.Persist then
            return
        elseif typeof(Data.Time) == "Instance" then
            repeat
                task.wait()
            until DeletedInstance or Data.Destroyed
        else
            TweenService
                :Create(TimerFill, TweenInfo.new(Data.Time, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                    Size = UDim2.fromScale(0, 1),
                })
                :Play()
            task.wait(Data.Time)
        end

        Data:Destroy("timer")
    end)

    return Data
end

function Library:CreateWindow(WindowInfo)
    WindowInfo = Library:Validate(WindowInfo, Templates.Window)
    local ViewportSize: Vector2 = workspace.CurrentCamera.ViewportSize
    if RunService:IsStudio() and ViewportSize.X <= 5 and ViewportSize.Y <= 5 then
        repeat
            ViewportSize = workspace.CurrentCamera.ViewportSize
            task.wait()
        until ViewportSize.X > 5 and ViewportSize.Y > 5
    end

    local MaxX = ViewportSize.X - 64
    local MaxY = ViewportSize.Y - 64

    Library.OriginalMinSize =
        Vector2.new(math.min(Library.OriginalMinSize.X, MaxX), math.min(Library.OriginalMinSize.Y, MaxY))
    Library.MinSize = Vector2.new(math.min(WindowInfo.MinContainerWidth, MaxX), Library.OriginalMinSize.Y)

    WindowInfo.Size = UDim2.fromOffset(
        math.clamp(WindowInfo.Size.X.Offset, Library.MinSize.X, MaxX),
        math.clamp(WindowInfo.Size.Y.Offset, Library.MinSize.Y, MaxY)
    )
    if typeof(WindowInfo.Font) == "EnumItem" then
        WindowInfo.Font = Font.fromEnum(WindowInfo.Font :: any)
    end
    WindowInfo.CornerRadius = math.min(WindowInfo.CornerRadius, 20)

    local TabButtonsStyle = WindowInfo.TabButtonsStyle

    --// Old Naming \\--
    if WindowInfo.Compact ~= nil then
        WindowInfo.SidebarCompacted = WindowInfo.Compact
    end
    if WindowInfo.SidebarMinWidth ~= nil then
        WindowInfo.MinSidebarWidth = WindowInfo.SidebarMinWidth
    end
    WindowInfo.MinSidebarWidth = math.max(64 + TabButtonsStyle.Padding * 2, WindowInfo.MinSidebarWidth)
    WindowInfo.SidebarCompactWidth = math.max(40 + TabButtonsStyle.Padding * 2, WindowInfo.SidebarCompactWidth)
    WindowInfo.SidebarCollapseThreshold = math.clamp(WindowInfo.SidebarCollapseThreshold, 0.1, 0.9)
    WindowInfo.CompactWidthActivation = math.max(40 + TabButtonsStyle.Padding * 2, WindowInfo.CompactWidthActivation)
    WindowInfo.SnapDistance = math.max(0, WindowInfo.SnapDistance)
    WindowInfo.SnapMargin = math.max(0, WindowInfo.SnapMargin)

    Library.CornerRadius = WindowInfo.CornerRadius
    Library:SetNotifySide(WindowInfo.NotifySide)
    Library.ShowCustomCursor = WindowInfo.ShowCustomCursor
    Library.Scheme.Font = WindowInfo.Font
    Library.ToggleKeybind = WindowInfo.ToggleKeybind
    Library.GlobalSearch = WindowInfo.GlobalSearch

    Library.Animations = WindowInfo.Animations
    Library.TabTransitionInfo = TweenInfo.new(
        math.max(0, WindowInfo.TabTransitionTime or 0.22),
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )
    Library.TabSwipeOffset = math.max(1, WindowInfo.TabSwipeOffset or 26)
    Library.TabSwipeFrom = WindowInfo.TabSwipeFrom or "right"

    local IsDefaultSearchbarSize = WindowInfo.SearchbarSize == UDim2.fromScale(1, 1)
    local MainFrame
    local DividerLine
    local TitleHolder
    local WindowTitle
    local WindowIcon
    local RightWrapper
    local SearchBox
    local CurrentTabInfo
    local CurrentTabLabel
    local CurrentTabDescription
    local ResizeButton
    local Tabs
    local Container
    local BackgroundImage
    local HasBackgroundImage = false
    local BottomBackground
    local BottomBackgroundCorner
    local FooterLabel
    local TopBar
    local WindowSnapConfig = {
        Enabled = WindowInfo.Snapping,
        Distance = WindowInfo.SnapDistance,
        Margin = WindowInfo.SnapMargin,
        AvoidCoreGui = WindowInfo.SnapAvoidCoreGui,
    }

    local InitialLeftWidth = math.ceil(WindowInfo.Size.X.Offset * 0.3)
    local IsCompact = WindowInfo.SidebarCompacted
    local LastExpandedWidth = InitialLeftWidth
    local RefreshWindowTitleSize

    do
        local KeybindFrame, KeybindContainer, _, KeybindDivider, KeybindLabelPadding = Library:AddDraggableMenu("Keybinds")
        KeybindFrame.AnchorPoint = Vector2.new(0, 0.5)
        KeybindFrame.Position = UDim2.new(0, 6, 0.5, 0)
        KeybindFrame.Visible = false
        KeybindLabelPadding.PaddingRight = UDim.new(0, 34)

        local HeaderButtons = New("Frame", {
            AnchorPoint = Vector2.new(1, 0.5),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -8, 0, 17),
            Size = UDim2.fromOffset(0, 22),
            ZIndex = 2,
            Parent = KeybindFrame,
        })
        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 4),
            Parent = HeaderButtons,
        })

        local SettingsButton = Library:CreateIcon(SettingsIcon, {
            ImageColor3 = "FontColor",
            LayoutOrder = 1,
            Size = UDim2.fromOffset(18, 18),
            Visible = false,
            ZIndex = 2,
            Parent = HeaderButtons,
        }, true)

        local CollapseButton = Library:CreateIcon(ArrowIcon, {
            ImageColor3 = "FontColor",
            LayoutOrder = 2,
            Rotation = 180,
            Size = UDim2.fromOffset(18, 18),
            ZIndex = 2,
            Parent = HeaderButtons,
        }, true)

        local SettingsFrame, SettingsContainer, _, _, SettingsLabelPadding = Library:AddDraggableMenu("Visible Keybinds")
        SettingsFrame.Visible = false
        SettingsLabelPadding.PaddingRight = UDim.new(0, 34)

        local CloseSettingsButton = Library:CreateIcon(CloseIcon, {
            AnchorPoint = Vector2.new(1, 0.5),
            ImageColor3 = "FontColor",
            Position = UDim2.new(1, -8, 0, 17),
            Size = UDim2.fromOffset(18, 18),
            ZIndex = 2,
            Parent = SettingsFrame,
        }, true)

        local KeybindMenu = {
            VisibilityControl = false,
            Collapsed = false,
            SettingsOpen = false,
            Frame = KeybindFrame,
            Container = KeybindContainer,
            SettingsFrame = SettingsFrame,
            SettingsContainer = SettingsContainer,
        }

        function KeybindMenu:RefreshSettings()
            for _, Child in SettingsContainer:GetChildren() do
                if Child:IsA("GuiObject") and not Child:IsA("UIListLayout") and not Child:IsA("UIPadding") then
                    Child:Destroy()
                end
            end

            for Idx, Option in Options do
                if Option.Type ~= "KeyPicker" or Option.NoUI == true then
                    continue
                end

                local Holder = New("TextButton", {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 16),
                    Text = "",
                    Parent = SettingsContainer,
                })

                local Visible = Option.MenuVisible ~= false
                New("TextLabel", {
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(22, 0),
                    Size = UDim2.fromScale(0, 1),
                    Text = ("[%s] %s (%s)"):format(
                        Option.DisplayValue or Option.Value or "None",
                        Option.Text or tostring(Idx),
                        Option.Mode or "Toggle"
                    ),
                    TextSize = 14,
                    TextTransparency = Visible and 0 or 0.5,
                    Parent = Holder,
                })

                local Checkbox = New("Frame", {
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundColor3 = "MainColor",
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.fromOffset(14, 14),
                    Parent = Holder,
                })
                table.insert(
                    Library.Corners,
                    New("UICorner", {
                        CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                        Parent = Checkbox,
                    })
                )
                New("UIStroke", {
                    Color = "OutlineColor",
                    Parent = Checkbox,
                })

                Library:CreateIcon(CheckIcon, {
                    ImageColor3 = "FontColor",
                    ImageTransparency = Visible and 0 or 1,
                    Position = UDim2.fromOffset(2, 2),
                    Size = UDim2.new(1, -4, 1, -4),
                    Parent = Checkbox,
                })

                Holder.MouseButton1Click:Connect(function()
                    local Picker = Options[Idx]
                    if not (Picker and Picker.Type == "KeyPicker" and Picker.SetMenuVisibility) then
                        return
                    end

                    Picker:SetMenuVisibility(Picker.MenuVisible == false)
                end)
            end
        end

        function KeybindMenu:SetCollapsed(Collapsed: boolean)
            Collapsed = Collapsed == true
            KeybindMenu.Collapsed = Collapsed

            KeybindContainer.Visible = not Collapsed
            KeybindDivider.Visible = not Collapsed

            if Collapsed then
                local Width = math.max(160, KeybindFrame.AbsoluteSize.X / Library.DPIScale)
                KeybindFrame.AutomaticSize = Enum.AutomaticSize.None
                KeybindFrame.Size = UDim2.fromOffset(Width, 34)
                CollapseButton.Rotation = 0
            else
                KeybindFrame.AutomaticSize = Enum.AutomaticSize.XY
                KeybindFrame.Size = UDim2.fromOffset(0, 0)
                CollapseButton.Rotation = 180
            end
        end

        function KeybindMenu:ToggleCollapsed()
            KeybindMenu:SetCollapsed(not KeybindMenu.Collapsed)
        end

        function KeybindMenu:SetSettingsOpen(Open: boolean)
            Open = Open == true
            if Open and not KeybindMenu.VisibilityControl then
                return
            end

            KeybindMenu.SettingsOpen = Open
            SettingsFrame.Visible = Open

            if Open then
                KeybindMenu:RefreshSettings()

                local Bounds = Floats.AbsoluteSize
                local Pos = KeybindFrame.AbsolutePosition - Floats.AbsolutePosition
                local Size = KeybindFrame.AbsoluteSize
                local SettingsSize = SettingsFrame.AbsoluteSize

                local X = Pos.X + Size.X + 8
                if X + SettingsSize.X > Bounds.X then
                    X = Pos.X - SettingsSize.X - 8
                end

                SettingsFrame.Position = UDim2.fromOffset(
                    math.clamp(X, 0, math.max(0, Bounds.X - SettingsSize.X)),
                    math.clamp(Pos.Y, 0, math.max(0, Bounds.Y - SettingsSize.Y))
                )
            end
        end

        function KeybindMenu:ToggleSettings()
            KeybindMenu:SetSettingsOpen(not KeybindMenu.SettingsOpen)
        end

        function KeybindMenu:SetVisibilityControl(Enabled: boolean)
            Enabled = Enabled == true
            KeybindMenu.VisibilityControl = Enabled
            SettingsButton.Visible = Enabled
            KeybindLabelPadding.PaddingRight = UDim.new(0, Enabled and 56 or 34)

            if not Enabled then
                KeybindMenu:SetSettingsOpen(false)
            end
        end

        function KeybindMenu:Destroy()
            local DraggableIndex = table.find(Library.DraggableElements, SettingsFrame)
            if DraggableIndex then
                table.remove(Library.DraggableElements, DraggableIndex)
            end

            SettingsFrame:Destroy()
            KeybindMenu.SettingsFrame = nil
            KeybindMenu.SettingsContainer = nil
            KeybindMenu.SettingsOpen = false
            Library.KeybindMenu = nil
        end

        SettingsButton.MouseButton1Click:Connect(function()
            KeybindMenu:ToggleSettings()
        end)
        CollapseButton.MouseButton1Click:Connect(function()
            KeybindMenu:ToggleCollapsed()
        end)
        CloseSettingsButton.MouseButton1Click:Connect(function()
            KeybindMenu:SetSettingsOpen(false)
        end)

        Library.KeybindFrame = KeybindFrame
        Library.KeybindContainer = KeybindContainer
        Library.KeybindMenu = KeybindMenu

        MainFrame = New("TextButton", {
            BackgroundColor3 = function()
                return Library:GetBetterColor(Library.Scheme.BackgroundColor, -1)
            end,
            Name = "Main",
            Text = "",
            Position = WindowInfo.Position,
            Size = WindowInfo.Size,
            Visible = false,
            Parent = ScreenGui,
        })
        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, WindowInfo.CornerRadius),
                Parent = MainFrame,
            })
        )
        table.insert(
            Library.Scales,
            New("UIScale", {
                Parent = MainFrame,
            })
        )
        Library:AddOutline(MainFrame)
        Library:MakeLine(MainFrame, {
            Position = UDim2.fromOffset(0, 48),
            Size = UDim2.new(1, 0, 0, 1),
        })

        DividerLine = New("Frame", {
            BackgroundColor3 = "OutlineColor",
            Position = UDim2.fromOffset(InitialLeftWidth, 0),
            Size = UDim2.new(0, 1, 1, -21),
            Parent = MainFrame,
            ZIndex = 2
        })

        local BackgroundIcon = Library:GetCustomIcon(WindowInfo.BackgroundImage)
        HasBackgroundImage = BackgroundIcon ~= nil
        BackgroundImage = New("ImageLabel", {
            Active = false,
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.fromScale(1, 1),
            ScaleType = Enum.ScaleType.Stretch,
            ZIndex = Overlay.ZIndex + 1,
            BackgroundTransparency = 1,
            ImageTransparency = 0.75,
            Visible = false,
            Parent = ScreenGui,
        })
        FillInstance(ImageContent(BackgroundIcon), BackgroundImage)

        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, WindowInfo.CornerRadius),
                Parent = BackgroundImage,
            })
        )

        Library:GiveSignal(RunService.RenderStepped:Connect(function()
            if not (BackgroundImage and MainFrame) then
                return
            end

            local ShouldShow = HasBackgroundImage and MainFrame.Visible
            BackgroundImage.Visible = ShouldShow

            if not ShouldShow then
                return
            end

            BackgroundImage.Position = UDim2.fromOffset(
                MainFrame.AbsolutePosition.X,
                MainFrame.AbsolutePosition.Y
            )
            BackgroundImage.Size = UDim2.fromOffset(
                MainFrame.AbsoluteSize.X,
                MainFrame.AbsoluteSize.Y
            )
        end))

        if WindowInfo.Center then
            MainFrame.Position = UDim2.new(0.5, -MainFrame.Size.X.Offset / 2, 0.5, -MainFrame.Size.Y.Offset / 2)
        end

        --// Top Bar \\-
        TopBar = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 48),
            Parent = MainFrame,
        })
        Library:MakeDraggable(MainFrame, TopBar, false, true, WindowSnapConfig)

        --// Title \\--
        TitleHolder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, InitialLeftWidth, 1, 0),
            Parent = TopBar,
        })
        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            Parent = TitleHolder,
        })

        if WindowInfo.Icon then
            WindowIcon = Library:CreateIcon(Library:GetCustomIcon(WindowInfo.Icon), {
                Size = WindowInfo.IconSize,
                Parent = TitleHolder,
            })
        else
            WindowIcon = New("TextLabel", {
                BackgroundTransparency = 1,
                Size = WindowInfo.IconSize,
                Text = WindowInfo.Title:sub(1, 1),
                TextScaled = true,
                Visible = false,
                Parent = TitleHolder,
            })
        end

        WindowTitle = New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(0, 0),
            Text = WindowInfo.Title,
            TextSize = 20,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            Parent = TitleHolder,
        })

        RefreshWindowTitleSize = function()
            local IconWidth = 0
            if WindowIcon and WindowIcon.Visible then
                IconWidth = WindowIcon.Size.X.Offset + 6
            end

            local MaxWidth = math.max(0, (TitleHolder.AbsoluteSize.X / Library.DPIScale) - IconWidth - 12)
            local NaturalWidth = Library:GetTextBounds(WindowTitle.Text, Library.Scheme.Font, WindowTitle.TextSize)
            WindowTitle.Size = UDim2.new(0, math.min(NaturalWidth, MaxWidth), 1, 0)
        end
        RefreshWindowTitleSize()

        --// Top Right Bar \\--
        RightWrapper = New("Frame", {
            AnchorPoint = Vector2.new(1, 0.5),
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -49, 0.5, 0),
            Size = UDim2.new(1, -InitialLeftWidth - 57 - 1, 1, -16),
            Parent = TopBar,
        })

        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8),
            Parent = RightWrapper,
        })

        CurrentTabInfo = New("Frame", {
            Size = UDim2.fromScale(WindowInfo.DisableSearch and 1 or 0.5, 1),
            Visible = false,
            BackgroundTransparency = 1,
            Parent = RightWrapper,
        })

        New("UIFlexItem", {
            FlexMode = Enum.UIFlexMode.Grow,
            Parent = CurrentTabInfo,
        })

        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Parent = CurrentTabInfo,
        })

        New("UIPadding", {
            PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 8),
            Parent = CurrentTabInfo,
        })

        CurrentTabLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = "",
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = CurrentTabInfo,
        })

        CurrentTabDescription = New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = "",
            TextWrapped = true,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTransparency = 0.5,
            Parent = CurrentTabInfo,
        })

        SearchBox = New("TextBox", {
            BackgroundColor3 = "MainColor",
            PlaceholderText = "Search",
            Size = WindowInfo.SearchbarSize,
            TextScaled = true,
            Visible = not (WindowInfo.DisableSearch or false),
            Parent = RightWrapper,
        })
        New("UIFlexItem", {
            FlexMode = Enum.UIFlexMode.Shrink,
            Parent = SearchBox,
        })
        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, WindowInfo.CornerRadius),
                Parent = SearchBox,
            })
        )
        New("UIPadding", {
            PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 8),
            Parent = SearchBox,
        })
        local SearchBoxStroke = New("UIStroke", {
            Color = "OutlineColor",
            Parent = SearchBox,
        })

        Library:GiveSignal(SearchBox.Focused:Connect(function()
            Library.Registry[SearchBoxStroke].Color = "AccentColor"
            TweenService:Create(SearchBoxStroke, Library.TweenInfo, {
                Color = Library.Scheme.AccentColor,
            }):Play()
        end))

        Library:GiveSignal(SearchBox.FocusLost:Connect(function()
            Library.Registry[SearchBoxStroke].Color = "OutlineColor"
            TweenService:Create(SearchBoxStroke, Library.TweenInfo, {
                Color = Library.Scheme.OutlineColor,
            }):Play()
        end))

        local SearchIcon = Library:GetIcon("search")
        if SearchIcon then
            Library:CreateIcon(SearchIcon, {
                ImageColor3 = "FontColor",
                ImageTransparency = 0.5,
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Parent = SearchBox,
            })
        end

        if MoveIcon then
            Library:CreateIcon(MoveIcon, {
                AnchorPoint = Vector2.new(1, 0.5),
                ImageColor3 = "OutlineColor",
                Position = UDim2.new(1, -10, 0.5, 0),
                Size = UDim2.fromOffset(28, 28),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Parent = TopBar,
            })
        end

        --// Bottom Bar \\--
        local BottomClip = New("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 20),
            ZIndex = 3,
            Parent = MainFrame,
        })

        BottomBackground = New("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = function()
                return Library:GetBetterColor(Library.Scheme.BackgroundColor, 4)
            end,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, math.max(20, WindowInfo.CornerRadius * 2)),
            ZIndex = 3,
            Parent = BottomClip,
        })
        Library:MakeLine(MainFrame, {
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, -20),
            Size = UDim2.new(1, 0, 0, 1),
            ZIndex = 3,
        })

        local BottomBar = New("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 20),
            ZIndex = 4,
            Parent = MainFrame,
        })
        BottomBackgroundCorner = New("UICorner", {
            TopLeftRadius = UDim.new(0, 0),
            TopRightRadius = UDim.new(0, 0),
            BottomLeftRadius = UDim.new(0, WindowInfo.CornerRadius),
            BottomRightRadius = UDim.new(0, WindowInfo.CornerRadius),
            Parent = BottomBackground,
        })

        --// Footer \\-
        FooterLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = WindowInfo.Footer,
            TextSize = 14,
            TextTransparency = 0.5,
            Parent = BottomBar,
        })

        --// Resize Button \\--
        if WindowInfo.Resizable then
            ResizeButton = New("TextButton", {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -WindowInfo.CornerRadius / 4, 0, 0),
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Text = "",
                Parent = BottomBar,
            })

            Library:MakeResizable(MainFrame, ResizeButton, function()
                for _, Tab in Library.Tabs do
                    Tab:Resize(true)
                end
            end)
        end

        Library:CreateIcon(ResizeIcon, {
            ImageColor3 = "FontColor",
            ImageTransparency = 0.5,
            Position = UDim2.fromOffset(2, 2),
            Size = UDim2.new(1, -4, 1, -4),
            Parent = ResizeButton,
        })

        --// Tabs \\--
        Tabs = New("ScrollingFrame", {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = "BackgroundColor",
            CanvasSize = UDim2.fromScale(0, 0),
            Position = UDim2.fromOffset(0, 49),
            ScrollBarImageTransparency = 1,
            ScrollBarThickness = 0,
            Size = UDim2.new(0, InitialLeftWidth, 1, -70),
            Parent = MainFrame,
        })
        New("UIListLayout", {
            Padding = UDim.new(0, TabButtonsStyle.Gap),
            Parent = Tabs,
        })
        New("UIPadding", {
            PaddingBottom = UDim.new(0, TabButtonsStyle.Padding),
            PaddingLeft = UDim.new(0, TabButtonsStyle.Padding),
            PaddingRight = UDim.new(0, TabButtonsStyle.Padding),
            PaddingTop = UDim.new(0, TabButtonsStyle.Padding),
            Parent = Tabs,
        })

        --// Container \\--
        Container = New("Frame", {
            AnchorPoint = Vector2.new(1, 0),
            BackgroundColor3 = function()
                return Library:GetBetterColor(Library.Scheme.BackgroundColor, 1)
            end,
            ClipsDescendants = true,
            Name = "Container",
            Position = UDim2.new(1, 0, 0, 49),
            Size = UDim2.new(1, -InitialLeftWidth - 1, 1, -70),
            Parent = MainFrame,
        })
        New("UIPadding", {
            PaddingBottom = UDim.new(0, 0),
            PaddingLeft = UDim.new(0, 6),
            PaddingRight = UDim.new(0, 6),
            PaddingTop = UDim.new(0, 0),
            Parent = Container,
        })

        Library.WindowContainer = Container
    end

    --// Window Table \\--
    local Window = {}
    local Fading = false

    local function SetUICorner(UICorner, Corner, HalfValue)
        local Current = UICorner[Corner]
        if Current.Offset == 0 and Current.Scale == 0 then
            return
        end

        UICorner[Corner] = HalfValue
    end

    function Window:ChangeTitle(title)
        assert(typeof(title) == "string", "Expected string for title got: " .. typeof(title))

        WindowTitle.Text = title
        WindowInfo.Title = title
        RefreshWindowTitleSize()
    end

    function Window:RefreshTitleSize()
        RefreshWindowTitleSize()
    end

    function Window:SetBackgroundImage(Image: string)
        local ValidIcon = false

        if typeof(Image) == "string" then
            local BackgroundIcon = Library:GetCustomIcon(Image)

            if BackgroundIcon then
                ValidIcon = true

                FillInstance(ImageContent(BackgroundIcon), BackgroundImage)
            elseif Image:match("http://") or Image:match("https://") then
                local RawFileName = Image:match("(.+)%..+$")
                local _, Domain = Image:match("^(https?://)([^/]+)");

                if RawFileName and Domain then
                    local Extention = string.sub(Image, #RawFileName + 1, #Image)
                    local FileNamePos = RawFileName:gsub("\\", "/"):find("/[^/]*$")
                    local FileName = FileNamePos and Image:sub(FileNamePos + 1) or nil

                    if FileName then
                        ValidIcon = true

                        local AssetName = Domain .. FileName
                        if #AssetName > 255 then
                            local NewLength = 255 - #Domain - #Extention
                            if NewLength < 0 then
                                AssetName = Domain .. Extention
                            else
                                AssetName = Domain .. string.sub(FileName:sub(1, #FileName - #Extention), 1, NewLength) .. Extention
                            end
                        end

                        if CustomImageManagerAssets[FileName] == nil then
                            CustomImageManager.AddAsset(FileName, 0, Image)
                        else
                            CustomImageManager.DownloadAsset(FileName, true)
                        end

                        FillInstance(ImageContent({ Url = CustomImageManager.GetAsset(FileName) }), BackgroundImage)
                    end
                end
            end
        end

        if not ValidIcon then
            FillInstance(ImageContent(nil), BackgroundImage)
        end

        HasBackgroundImage = ValidIcon
        WindowInfo.BackgroundImage = Image
    end

    function Window:SetFooter(Footer: string)
        assert(typeof(Footer) == "string", "Expected string for footer got: " .. typeof(Footer))

        FooterLabel.Text = Footer
        WindowInfo.Footer = Footer
    end

    function Window:SetAlwaysOnTop(Enabled: boolean)
        WindowInfo.AlwaysOnTop = Enabled == true
        SetAlwaysOnTop(Library.ScreenGui, WindowInfo.AlwaysOnTop)
    end

    function Window:SetSnapping(Enabled: boolean, Distance: number?, Margin: number?, AvoidCoreGui: boolean?)
        WindowInfo.Snapping = Enabled == true
        WindowSnapConfig.Enabled = WindowInfo.Snapping

        if Distance then
            WindowInfo.SnapDistance = math.max(0, Distance)
            WindowSnapConfig.Distance = WindowInfo.SnapDistance
        end

        if Margin then
            WindowInfo.SnapMargin = math.max(0, Margin)
            WindowSnapConfig.Margin = WindowInfo.SnapMargin
        end

        if AvoidCoreGui ~= nil then
            WindowInfo.SnapAvoidCoreGui = AvoidCoreGui == true
            WindowSnapConfig.AvoidCoreGui = WindowInfo.SnapAvoidCoreGui
        end
    end

    function Window:SetCornerRadius(Radius: number)
        assert(typeof(Radius) == "number", "Expected number for Radius got: " .. typeof(Radius))
        Radius = math.min(Radius, 20)

        local RadiusHalf = UDim.new(0, Radius / 2)
        local RadiusUDim = UDim.new(0, Radius)
        local HalfCurrent = Library.CornerRadius / 2

        for _, UICorner in Library.Corners do
            if math.abs(UICorner.CornerRadius.Offset - HalfCurrent) < 0.001 then
                UICorner.CornerRadius = RadiusHalf
            else
                UICorner.CornerRadius = RadiusUDim
            end
        end

        for _, UICorner in Library.SpecificCorners do
            SetUICorner(UICorner, "TopRightRadius", RadiusHalf)
            SetUICorner(UICorner, "TopLeftRadius", RadiusHalf)
            SetUICorner(UICorner, "BottomRightRadius", RadiusHalf)
            SetUICorner(UICorner, "BottomLeftRadius", RadiusHalf)
        end

        Library.CornerRadius = Radius
        WindowInfo.CornerRadius = Radius

        if ResizeButton then
            ResizeButton.Position = UDim2.new(1, -Radius / 4, 0, 0)
        end
        if BottomBackgroundCorner then
            BottomBackground.Size = UDim2.new(1, 0, 0, math.max(20, Radius * 2))
            BottomBackgroundCorner.BottomLeftRadius = RadiusUDim
            BottomBackgroundCorner.BottomRightRadius = RadiusUDim
        end

        for _, Menu in Library.ContextMenus do
            if Menu.Destroyed then
                continue
            end

            if typeof(Menu.ActiveCallback) ~= "function" then
                continue
            end

            if not Menu.Active then
                local HolderActive = false
                for _, Other in Library.ContextMenus do
                    if Other == Menu then 
                        continue
                    end
   
                    if Other.Active and Other.Holder == Menu.Holder then
                        HolderActive = true
                        break
                    end
                end

                if HolderActive then
                    continue
                end

                Menu.ActiveCallback(false)
                continue
            end

            Menu.ActiveCallback(true)
        end

        for _, Option in Options do
            if Option.Type == "Dropdown" and Option.RefreshPool then
                Option:RefreshPool()
            end
        end

        for _, Tab in Library.Tabs do
            if Tab.IsKeyTab then
                continue
            end

            for _, Tabbox in Tab.Tabboxes do
                Tabbox:UpdateCorners()
            end
        end
    end

    function Window:SetAnimations(Animations: { [string]: boolean }?, TabTransitionTime: number?, TabSwipeOffset: number?, TabSwipeFrom: ("left" | "right" | "top" | "bottom" | string)?)
        if typeof(Animations) == "table" then
            WindowInfo.Animations = Animations
            Library.Animations = Animations
        end

        if typeof(TabTransitionTime) == "number" then
            local TweenInfo = TweenInfo.new(
                math.max(0, TabTransitionTime or 0.22),
                Enum.EasingStyle.Quad,
                Enum.EasingDirection.Out
            )

            WindowInfo.TabTransitionInfo = TweenInfo
            Library.TabTransitionInfo = TweenInfo
        end

        if typeof(TabSwipeOffset) == "number" then
            TabSwipeOffset = math.max(1, TabSwipeOffset)

            WindowInfo.TabSwipeOffset = TabSwipeOffset
            Library.TabSwipeOffset = TabSwipeOffset
        end

        if typeof(TabSwipeFrom) == "string" then
            TabSwipeFrom = string.lower(TabSwipeFrom)

            WindowInfo.TabSwipeFrom = TabSwipeFrom
            Library.TabSwipeFrom = TabSwipeFrom
        end
    end

    local function ApplyCompact()
        IsCompact = Window:GetSidebarWidth() == WindowInfo.SidebarCompactWidth
        if WindowInfo.DisableCompactingSnap then
            IsCompact = Window:GetSidebarWidth() <= WindowInfo.CompactWidthActivation
        end

        WindowTitle.Visible = not IsCompact
        if not WindowInfo.Icon then
            WindowIcon.Visible = IsCompact
        end

        for _, Button in Library.TabButtons do
            if not Button.Icon then
                continue
            end

            Button.Label.Visible = not IsCompact
            Button.Padding.PaddingBottom = UDim.new(0, IsCompact and 6 or 11)
            Button.Padding.PaddingLeft = UDim.new(0, IsCompact and 6 or 12)
            Button.Padding.PaddingRight = UDim.new(0, IsCompact and 6 or 12)
            Button.Padding.PaddingTop = UDim.new(0, IsCompact and 6 or 11)
            Button.Icon.SizeConstraint = IsCompact and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY
        end
    end

    function Window:IsSidebarCompacted()
        return IsCompact
    end

    function Window:SetCompact(State)
        Window:SetSidebarWidth(State and WindowInfo.SidebarCompactWidth or LastExpandedWidth)
    end

    function Window:GetSidebarWidth()
        return Tabs.Size.X.Offset
    end

    function Window:SetSidebarWidth(Width)
        Width = math.clamp(Width, 48, MainFrame.Size.X.Offset - WindowInfo.MinContainerWidth - 1)

        DividerLine.Position = UDim2.fromOffset(Width, 0)

        TitleHolder.Size = UDim2.new(0, Width, 1, 0)
        RightWrapper.Size = UDim2.new(1, -Width - 57 - 1, 1, -16)
        Tabs.Size = UDim2.new(0, Width, 1, -70)
        Container.Size = UDim2.new(1, -Width - 1, 1, -70)

        if WindowInfo.EnableCompacting then
            ApplyCompact()
        end
    
        RefreshWindowTitleSize()
        if not IsCompact then
            LastExpandedWidth = Width
        end
    end

    function Window:ShowTabInfo(Name, Description)
        CurrentTabLabel.Text = Name
        CurrentTabDescription.Text = Description or ""
        CurrentTabDescription.Visible = typeof(Description) == "string" and Description ~= ""

        if IsDefaultSearchbarSize then
            SearchBox.Size = UDim2.fromScale(0.5, 1)
        end
        CurrentTabInfo.Visible = true
    end

    function Window:HideTabInfo()
        CurrentTabInfo.Visible = false
        if IsDefaultSearchbarSize then
            SearchBox.Size = UDim2.fromScale(1, 1)
        end
    end

    local function CreateTab(ParentTab, ...)
        local Name = nil
        local Icon = nil
        local Description = nil
        local Tooltip = nil
        local Order = nil
        local HasSubTabs = false

        if select("#", ...) == 1 and typeof(...) == "table" then
            local Info = select(1, ...)
            Name = Info.Name or "Tab"
            Icon = Info.Icon
            Description = Info.Description
            Tooltip = Info.Tooltip
            Order = Info.Order
            HasSubTabs = Info.SubTabs == true and ParentTab == nil
        else
            Name = select(1, ...)
            Icon = select(2, ...)
            Description = select(3, ...)
            Order = select(4, ...)
        end

        if not tonumber(Order) then
            Order = if ParentTab then ParentTab.SubTabCount + 1 else #Tabs:GetChildren()
        end

        local TabKey = if ParentTab then ParentTab.Name .. "/" .. Name else Name

        local TabButton: TextButton
        local TabIndicator
        local TabStroke
        local TabLabel
        local TabIcon

        local TabContainer
        local TabLeft
        local TabRight

        local SubTabBar
        local SubTabHolder

        Icon = Library:GetCustomIcon(Icon)
        if ParentTab then
            TabButton = New("TextButton", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundColor3 = "MainColor",
                LayoutOrder = Order,
                Size = UDim2.fromScale(0, 1),
                Text = "",
                Parent = ParentTab.SubTabBar,
            })
            table.insert(
                Library.Corners,
                New("UICorner", {
                    CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                    Parent = TabButton,
                })
            )

            TabStroke = New("UIStroke", {
                Color = "OutlineColor",
                Parent = TabButton,
            })
            Library:AddToRegistry(TabStroke, {
                Color = function()
                    return if ParentTab.ActiveSubTab and ParentTab.ActiveSubTab.Button == TabButton then Library.Scheme.AccentColor else Library.Scheme.OutlineColor
                end,
            })

            New("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
                Parent = TabButton,
            })
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 6),
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Parent = TabButton,
            })

            if Icon then
                TabIcon = Library:CreateIcon(Icon, {
                    ImageColor3 = Icon.Custom and "WhiteColor" or "AccentColor",
                    ImageTransparency = 0.5,
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(16, 16),
                    Parent = TabButton,
                })
            end

            TabLabel = New("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromOffset(0, 16),
                Text = Name,
                TextSize = 14,
                TextTransparency = 0.5,
                Parent = TabButton,
            })
        else
            TabButton = New("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 40),
                Text = "",
                LayoutOrder = Order,
                Parent = Tabs,
            })
            New("UICorner", {
                CornerRadius = UDim.new(0, TabButtonsStyle.CornerRadius),
                Parent = TabButton,
            })

            if TabButtonsStyle.Indicator then
                TabIndicator = New("Frame", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundColor3 = "AccentColor",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, -2, 0.5, 0),
                    Size = UDim2.fromOffset(TabButtonsStyle.IndicatorWidth, TabButtonsStyle.IndicatorHeight),
                    Parent = TabButton,
                })

                New("UICorner", {
                    CornerRadius = UDim.new(1, 0),
                    Parent = TabIndicator,
                })
            end

            local ButtonHolder = New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Parent = TabButton,
            })
            local ButtonPadding = New("UIPadding", {
                PaddingBottom = UDim.new(0, IsCompact and 6 or 11),
                PaddingLeft = UDim.new(0, IsCompact and 6 or 12),
                PaddingRight = UDim.new(0, IsCompact and 6 or 12),
                PaddingTop = UDim.new(0, IsCompact and 6 or 11),
                Parent = ButtonHolder,
            })
            TabLabel = New("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(30, 0),
                Size = UDim2.new(1, -30, 1, 0),
                Text = Name,
                TextSize = 16,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Visible = not IsCompact,
                Parent = ButtonHolder,
            })

            if Icon then
                TabIcon = Library:CreateIcon(Icon, {
                    ImageColor3 = Icon.Custom and "WhiteColor" or "AccentColor",
                    ImageTransparency = 0.5,
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = IsCompact and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY,
                    Parent = ButtonHolder,
                })
            end

            table.insert(Library.TabButtons, {
                Label = TabLabel,
                Padding = ButtonPadding,
                Icon = TabIcon,
            })
        end

        --// Tab Container \\--
        TabContainer = New("Frame", {
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.fromScale(1, 1),
            Visible = false,
            Parent = if ParentTab then ParentTab.SubTabHolder else Container,
        })

        if HasSubTabs then
            SubTabBar = New("ScrollingFrame", {
                AutomaticCanvasSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                CanvasSize = UDim2.fromScale(0, 0),
                Position = UDim2.fromOffset(2, 5),
                ScrollBarThickness = 0,
                ScrollingDirection = Enum.ScrollingDirection.X,
                Size = UDim2.new(1, -4, 0, 30),
                Parent = TabContainer,
            })
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 8),
                SortOrder = Enum.SortOrder.LayoutOrder,
                Parent = SubTabBar,
            })
            New("UIPadding", {
                PaddingBottom = UDim.new(0, 3),
                PaddingLeft = UDim.new(0, 1),
                PaddingRight = UDim.new(0, 1),
                PaddingTop = UDim.new(0, 3),
                Parent = SubTabBar,
            })

            Library:MakeLine(TabContainer, {
                Position = UDim2.fromOffset(-6, 40),
                Size = UDim2.new(1, 12, 0, 1),
            })

            SubTabHolder = New("Frame", {
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                Position = UDim2.fromOffset(0, 41),
                Size = UDim2.new(1, 0, 1, -41),
                Parent = TabContainer,
            })
        else
            TabLeft = New("ScrollingFrame", {
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                CanvasSize = UDim2.fromScale(0, 0),
                ScrollBarImageTransparency = 1,
                ScrollBarThickness = 0,
                Size = UDim2.new(0.5, -3, 1, 0),
                Parent = TabContainer,
            })
            New("UIListLayout", {
                Padding = UDim.new(0, 2),
                SortOrder = Enum.SortOrder.LayoutOrder,
                Parent = TabLeft,
            })
            New("UIPadding", {
                PaddingBottom = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 2),
                PaddingRight = UDim.new(0, 2),
                PaddingTop = UDim.new(0, 2),
                Parent = TabLeft,
            })
            do
                New("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = -1,
                    Parent = TabLeft,
                })
                New("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Parent = TabLeft,
                })
            end

            TabRight = New("ScrollingFrame", {
                AnchorPoint = Vector2.new(1, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                CanvasSize = UDim2.fromScale(0, 0),
                Position = UDim2.fromScale(1, 0),
                ScrollBarImageTransparency = 1,
                ScrollBarThickness = 0,
                Size = UDim2.new(0.5, -3, 1, 0),
                Parent = TabContainer,
            })
            New("UIListLayout", {
                Padding = UDim.new(0, 2),
                SortOrder = Enum.SortOrder.LayoutOrder,
                Parent = TabRight,
            })
            New("UIPadding", {
                PaddingBottom = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 2),
                PaddingRight = UDim.new(0, 2),
                PaddingTop = UDim.new(0, 2),
                Parent = TabRight,
            })
            do
                New("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = -1,
                    Parent = TabRight,
                })
                New("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Parent = TabRight,
                })
            end
        end

        --// Tab Table \\--
        local Tab = {
            Name = Name,
            Description = Description,

            Tooltip = Tooltip,
            TooltipTable = nil,

            Connections = {},
            Destroyed = false,

            Window = Window,
            ParentTab = ParentTab,
            IsSubTab = ParentTab ~= nil,

            Button = TabButton,
            Container = TabContainer,
            Sides = {
                TabLeft,
                TabRight,
            },
            WarningBox = {
                IsNormal = false,
                LockSize = false,
                Visible = false,
                Title = "WARNING",
                Text = "",
            },

            Groupboxes = {},
            Tabboxes = {},
            DependencyGroupboxes = {},

            --// Sub Tabs \\--
            HasSubTabs = HasSubTabs,
            SubTabBar = SubTabBar,
            SubTabHolder = SubTabHolder,

            SubTabs = {},
            SubTabCount = 0,
            ActiveSubTab = nil,
            PreviousSubTab = nil,
        }

        --// Warning Box \\--
        local WarningBoxHolder = New("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 7),
            Size = UDim2.fromScale(1, 0),
            Visible = false,
            Parent = TabContainer,
        })

        local WarningBox
        local WarningBoxOutline
        local WarningBoxShadowOutline
        local WarningBoxScrollingFrame
        local WarningTitle
        local WarningStroke
        local WarningText
        do
            WarningBox = New("Frame", {
                BackgroundColor3 = Color3.fromRGB(127, 0, 0),
                Position = UDim2.fromOffset(2, 0),
                Size = UDim2.new(1, -5, 0, 0),
                Parent = WarningBoxHolder,
            })
            Library:AddToRegistry(WarningBox, {
                BackgroundColor3 = function()
                    return Tab.WarningBox.IsNormal == true and Library.Scheme.BackgroundColor or Color3.fromRGB(127, 0, 0)
                end
            })
            table.insert(
                Library.Corners,
                New("UICorner", {
                    CornerRadius = UDim.new(0, WindowInfo.CornerRadius),
                    Parent = WarningBox,
                })
            )
            WarningBoxOutline, WarningBoxShadowOutline = Library:AddOutline(WarningBox)
            Library:AddToRegistry(WarningBoxOutline, {
                Color = function()
                    return Tab.WarningBox.IsNormal == true and Library.Scheme.OutlineColor or Color3.fromRGB(255, 50, 50)
                end
            })
            Library:AddToRegistry(WarningBoxShadowOutline, {
                Color = function()
                    return Tab.WarningBox.IsNormal == true and Library.Scheme.DarkColor or Color3.fromRGB(85, 0, 0)
                end
            })

            WarningBoxScrollingFrame = New("ScrollingFrame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                CanvasSize = UDim2.new(0, 0, 0, 0),
                ScrollBarThickness = 3,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                Parent = WarningBox,
            })
            New("UIPadding", {
                PaddingBottom = UDim.new(0, 4),
                PaddingLeft = UDim.new(0, 6),
                PaddingRight = UDim.new(0, 6),
                PaddingTop = UDim.new(0, 4),
                Parent = WarningBoxScrollingFrame,
            })

            WarningTitle = New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -4, 0, 14),
                Text = "",
                TextColor3 = Color3.fromRGB(255, 50, 50),
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = WarningBoxScrollingFrame,
            })
            Library:AddToRegistry(WarningTitle, {
                TextColor3 = function()
                    return Tab.WarningBox.IsNormal == true and Library.Scheme.FontColor or Color3.fromRGB(255, 50, 50)
                end
            })

            WarningStroke = New("UIStroke", {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
                Color = Color3.fromRGB(169, 0, 0),
                LineJoinMode = Enum.LineJoinMode.Miter,
                Parent = WarningTitle,
            })
            Library:AddToRegistry(WarningStroke, {
                Color = function()
                    return Tab.WarningBox.IsNormal == true and Library.Scheme.OutlineColor or Color3.fromRGB(169, 0, 0)
                end
            })

            WarningText = New("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(0, 16),
                Size = UDim2.new(1, -4, 0, 0),
                Text = "",
                TextSize = 14,
                TextWrapped = true,
                Parent = WarningBoxScrollingFrame,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
            })

            New("UIStroke", {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
                Color = GetTextStrokeColor,
                LineJoinMode = Enum.LineJoinMode.Miter,
                Parent = WarningText,
            })
        end

        --// Tab Handlers \\--
        function Tab:UpdateWarningBox(Info)
            if HasSubTabs then
                error(string.format("Tab '%s' uses SubTabs, update the warning box of a subtab instead", Name))
            end

            if typeof(Info.IsNormal) == "boolean" then
                Tab.WarningBox.IsNormal = Info.IsNormal
            end
            if typeof(Info.LockSize) == "boolean" then
                Tab.WarningBox.LockSize = Info.LockSize
            end
            if typeof(Info.Visible) == "boolean" then
                Tab.WarningBox.Visible = Info.Visible
            end
            if typeof(Info.Title) == "string" then
                Tab.WarningBox.Title = Info.Title
            end
            if typeof(Info.Text) == "string" then
                Tab.WarningBox.Text = Info.Text
            end

            WarningBoxHolder.Visible = Tab.WarningBox.Visible
            WarningTitle.Text = Tab.WarningBox.Title
            WarningText.Text = Tab.WarningBox.Text
            Tab:Resize(true)

            WarningBox.BackgroundColor3 = Library.Registry[WarningBox].BackgroundColor3()
            WarningBoxShadowOutline.Color = Library.Registry[WarningBoxShadowOutline].Color()
            WarningBoxOutline.Color = Library.Registry[WarningBoxOutline].Color()
            WarningTitle.TextColor3 = Library.Registry[WarningTitle].TextColor3()
            WarningStroke.Color = Library.Registry[WarningStroke].Color()
        end

        function Tab:RefreshSides()
            if HasSubTabs then
                if Tab.ActiveSubTab then
                    Tab.ActiveSubTab:RefreshSides()
                end

                return
            end

            local Offset = WarningBoxHolder.Visible and WarningBox.Size.Y.Offset + 8 or 0
            if Tab.SingleColumn then
                TabLeft.Position = UDim2.fromOffset(0, Offset)
                TabLeft.Size = UDim2.new(1, 0, 1, -Offset)
                TabRight.Visible = false
                return
            end
            TabRight.Visible = true
            TabLeft.Position = UDim2.fromOffset(0, Offset)
            TabLeft.Size = UDim2.new(0.5, -3, 1, -Offset)

            TabRight.Position = UDim2.new(1, 0, 0, Offset)
            TabRight.Size = UDim2.new(0.5, -3, 1, -Offset)
        end
        table.insert(Tab.Connections, TabContainer:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() Tab:RefreshSides() end))

        function Tab:Resize(ResizeWarningBox: boolean?)
            if ResizeWarningBox then
                local MaximumSize = math.floor((TabContainer.AbsoluteSize.Y / Library.DPIScale) / 3.25)
                local _, YText = Library:GetTextBounds(
                    WarningText.Text,
                    Library.Scheme.Font,
                    WarningText.TextSize,
                    WarningText.AbsoluteSize.X / Library.DPIScale
                )

                local YBox = 24 + YText
                if Tab.WarningBox.LockSize == true and YBox >= MaximumSize then
                    WarningBoxScrollingFrame.CanvasSize = UDim2.fromOffset(0, YBox)
                    YBox = MaximumSize
                else
                    WarningBoxScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0)
                end

                WarningText.Size = UDim2.new(1, -4, 0, YText)
                WarningBox.Size = UDim2.new(1, -5, 0, YBox + 4)
            end

            Tab:RefreshSides()
        end

        local function AddTabbox(self, Info)
            Info = Library:Validate(Info, Templates.Tabbox)
            local ParentObj = self
            local IsNested = ParentObj.Type == "Groupbox" or ParentObj.Type == "SubTab"

            if typeof(Info.Side) == "string" then
                local lowerSide = string.lower(Info.Side)
                if not SideIndex[lowerSide] then
                    error(string.format("Invalid side: %s", Info.Side))
                end

                Info.Side = SideIndex[lowerSide]
            end

            local BoxHolder = New("Frame", {
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0),
                Parent = if IsNested then ParentObj.Container else (Info.Side == 1 and TabLeft or TabRight),
            })
            New("UIListLayout", {
                Padding = UDim.new(0, 6),
                Parent = BoxHolder,
            })
            New("UIPadding", {
                PaddingBottom = UDim.new(0, 4),
                PaddingTop = UDim.new(0, 4),
                Parent = BoxHolder,
            })

            local TabboxHolder
            local TabboxButtons

            do
                TabboxHolder = New("Frame", {
                    BackgroundColor3 = "BackgroundColor",
                    Size = UDim2.fromScale(1, 0),
                    Parent = BoxHolder,
                })
                table.insert(
                    Library.Corners,
                    New("UICorner", {
                        CornerRadius = UDim.new(0, WindowInfo.CornerRadius),
                        Parent = TabboxHolder,
                    })
                )
                Library:AddOutline(TabboxHolder)

                TabboxButtons = New("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 34),
                    Parent = TabboxHolder,
                })
                New("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                    Parent = TabboxButtons,
                })
            end

            local TotalTabs = 0
            local FirstTab
            local LastTab

            local Tabbox: any = {
                Type = "Tabbox",

                Connections = {},
                Destroyed = false,

                Visible = true,
                ActiveTab = nil,
                MaxHeight = Info.MaxHeight,

                BoxHolder = BoxHolder,
                Holder = TabboxHolder,
                Tabs = {},

                ParentBox = if IsNested then ParentObj else nil,
            }

            function Tabbox:UpdateCorners()
                for _, Tab in Tabbox.Tabs do
                    Tab:UpdateCorners()
                end
            end

            function Tabbox:Resize()
                if Tabbox.ActiveTab then
                    Tabbox.ActiveTab:Resize()
                end
            end

            function Tabbox:SetMaxHeight(MaxHeight: number?)
                if MaxHeight ~= nil then
                    assert(typeof(MaxHeight) == "number", "MaxHeight must be a number or nil")
                    assert(MaxHeight > 0, "MaxHeight must be higher than 0")
                end

                Tabbox.MaxHeight = MaxHeight
                Tabbox:Resize()
            end

            function Tabbox:AddTab(Name, IconName, MaxHeight)
                TotalTabs = TotalTabs + 1
                local TabIndex = TotalTabs

                LastTab = TabIndex
                if not FirstTab then
                    FirstTab = TabIndex
                end

                local IsNameEmpty = Name == nil or Trim(tostring(Name)) == ""
                local TabStoringIndex = IsNameEmpty and tostring(TabIndex) or Name

                local Button = New("TextButton", {
                    BackgroundColor3 = "MainColor",
                    BackgroundTransparency = 0,
                    Size = UDim2.fromOffset(0, 34),
                    Text = "",
                    Parent = TabboxButtons,
                })

                local ButtonCorner = New("UICorner", {
                    TopLeftRadius = UDim.new(0, WindowInfo.CornerRadius),
                    TopRightRadius = UDim.new(0, WindowInfo.CornerRadius),
                    BottomRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, 0),
                    Parent = Button,
                }); table.insert(Library.SpecificCorners, ButtonCorner)

                local ButtonContent = New("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(0, 16),
                    Parent = Button,
                })
                New("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 8),
                    Parent = ButtonContent,
                })

                local ButtonIcon
                local BoxIcon = Library:GetCustomIcon(IconName)
                if BoxIcon then
                    ButtonIcon = Library:CreateIcon(BoxIcon, {
                        ImageColor3 = BoxIcon.Custom and "WhiteColor" or "AccentColor",
                        ImageTransparency = 0.5,
                        Size = IsNameEmpty and UDim2.fromOffset(16, 16) or UDim2.fromOffset(18, 18),
                        Parent = ButtonContent,
                    })
                end

                local ButtonLabel
                if not IsNameEmpty then
                    ButtonLabel = New("TextLabel", {
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(0, 16),
                        Text = Name,
                        TextSize = 15,
                        TextTransparency = 0.5,
                        Parent = ButtonContent,
                    })
                end

                local Line = Library:MakeLine(Button, {
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                })

                local Container = New("ScrollingFrame", {
                    AutomaticCanvasSize = Enum.AutomaticSize.None,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.fromOffset(0, 0),
                    Position = UDim2.fromOffset(0, 35),
                    ScrollBarImageTransparency = 1,
                    ScrollBarThickness = 0,
                    ScrollingEnabled = false,
                    Size = UDim2.new(1, 0, 1, -35),
                    Visible = false,
                    Parent = TabboxHolder,
                })
                local List = New("UIListLayout", {
                    Padding = UDim.new(0, 8),
                    Parent = Container,
                })
                New("UIPadding", {
                    PaddingBottom = UDim.new(0, 7),
                    PaddingLeft = UDim.new(0, 7),
                    PaddingRight = UDim.new(0, 7),
                    PaddingTop = UDim.new(0, 7),
                    Parent = Container,
                })

                local Tab = {
                    Type = "SubTab",
                    Name = Name,
                    MaxHeight = MaxHeight,

                    Connections = {},
                    Destroyed = false,

                    ButtonHolder = Button,
                    Container = Container,
                    ButtonCorner = ButtonCorner,

                    Tab = Tab,
                    Tabbox = Tabbox,

                    Elements = {},
                    DependencyBoxes = {},
                }

                function Tab:Show()
                    if Tabbox.ActiveTab then
                        Tabbox.ActiveTab:Hide()
                    end

                    Button.BackgroundTransparency = 1

                    if ButtonLabel then
                        ButtonLabel.TextTransparency = 0
                    end
                    if ButtonIcon then
                        SetIconProperties(ButtonIcon, { ImageTransparency = 0 })
                    end

                    Line.Visible = false

                    Container.Visible = true

                    Tabbox.ActiveTab = Tab
                    Tab:Resize()
                    Tabbox:RefreshPopOutPlaceholder()
                end

                function Tab:Hide()
                    Button.BackgroundTransparency = 0

                    if ButtonLabel then
                        ButtonLabel.TextTransparency = 0.5
                    end
                    if ButtonIcon then
                        SetIconProperties(ButtonIcon, { ImageTransparency = 0.5 })
                    end
                    Line.Visible = true
                    Container.Visible = false

                    Tabbox.ActiveTab = nil
                end

                function Tab:Resize()
                    if Tabbox.ActiveTab ~= Tab then
                        return
                    end

                    local ContentSize = (List.AbsoluteContentSize.Y / Library.DPIScale) + 14
                    local FrameSize = ContentSize
                    local TabMaxHeight = Tab.MaxHeight or Tabbox.MaxHeight
                    if Tabbox.PoppedOut then
                        FrameSize = math.min(ContentSize, GetPopOutBodyMaxHeight(Tabbox, 35))
                    elseif typeof(TabMaxHeight) == "number" then
                        FrameSize = math.min(ContentSize, math.max(TabMaxHeight - 35, 0))
                    end

                    local NeedsScroll = ContentSize > FrameSize + 1
                    Container.CanvasSize = UDim2.fromOffset(0, if NeedsScroll then ContentSize else 0)
                    Container.ScrollingEnabled = NeedsScroll
                    TabboxHolder.Size = UDim2.new(1, 0, 0, FrameSize + 35)

                    if IsNested then
                        ParentObj:Resize()
                    end
                end

                function Tab:SetMaxHeight(NewMaxHeight: number?)
                    if NewMaxHeight ~= nil then
                        assert(typeof(NewMaxHeight) == "number", "MaxHeight must be a number or nil")
                        assert(NewMaxHeight > 0, "MaxHeight must be higher than 0")
                    end

                    Tab.MaxHeight = NewMaxHeight
                    Tab:Resize()
                end

                function Tab:UpdateCorners()
                    local Radius = WindowInfo.CornerRadius

                    ButtonCorner.TopLeftRadius = UDim.new(0, TabIndex == FirstTab and Radius or 0)
                    ButtonCorner.TopRightRadius = UDim.new(0, TabIndex == LastTab and Radius or 0)
                end

                function Tab:Destroy()
                    Tab.Destroyed = true

                    if Tab.Connections then
                        for _, Connection in Tab.Connections do
                            Connection:Disconnect()
                        end
                    end

                    for _, Element in table.clone(Tab.Elements) do
                        if Element.Destroy then
                            Element:Destroy()
                        end
                    end

                    for _, SubDepbox in Tab.DependencyBoxes do
                        if SubDepbox.Destroy then
                            SubDepbox:Destroy()
                        end
                    end

                    if Container then
                        Container:Destroy()
                    end

                    if Button then
                        Button:Destroy()
                    end
                end

                --// Execution \\--
                if not Tabbox.ActiveTab then
                    Tab:Show()
                end

                Button.MouseButton1Click:Connect(Tab.Show)

                Tab.AddTabbox = AddTabbox
                setmetatable(Tab, BaseGroupbox)

                Tabbox.Tabs[TabStoringIndex] = Tab
                Tabbox:UpdateCorners()

                return Tab, TabStoringIndex
            end

            Library:MakeBoxPopOut(Tabbox, {
                Enabled = Info.PopOut ~= false,
                MaxPopOutHeight = Info.MaxPopOutHeight,
                PopOutWidth = Info.PopOutWidth,

                Header = TabboxButtons,
                Children = function()
                    return { TabboxHolder }
                end,

                After = function()
                    if Tabbox.ActiveTab then
                        Tabbox.ActiveTab:Resize()
                    end
                    if IsNested then
                        ParentObj:Resize()
                    end
                end,
            })

            function Tabbox:Destroy()
                if Tabbox.PoppedOut then
                    Tabbox:SetPoppedOut(false)
                end

                Tabbox.Destroyed = true

                if Tabbox.Connections then
                    for _, Connection in Tabbox.Connections do
                        Connection:Disconnect()
                    end
                end

                for _, Tab in Tabbox.Tabs do
                    if Tab.Destroy then
                        Tab:Destroy()
                    end
                end

                if TabboxHolder then
                    TabboxHolder:Destroy()
                end

                if BoxHolder then
                    BoxHolder:Destroy()
                end
            end

            if Info.Name then
                Tab.Tabboxes[Info.Name] = Tabbox
            else
                table.insert(Tab.Tabboxes, Tabbox)
            end

            return Tabbox
        end

        Tab.AddTabbox = function(self, Info)
            if HasSubTabs then
                error(string.format("Tab '%s' uses SubTabs, add tabboxes to a subtab instead", Name))
            end

            return AddTabbox(self, Info)
        end

        --// Deprecated - Use Tab:AddTabbox instead.
        function Tab:AddLeftTabbox(Name)
            return Tab:AddTabbox({ Side = 1, Name = Name })
        end

        --// Deprecated - Use Tab:AddTabbox instead.
        function Tab:AddRightTabbox(Name)
            return Tab:AddTabbox({ Side = 2, Name = Name })
        end

        function Tab:AddGroupbox(Info)
            if HasSubTabs then
                error(string.format("Tab '%s' uses SubTabs, add groupboxes to a subtab instead", Name))
            end

            Info = Library:Validate(Info, Templates.Groupbox)

            if typeof(Info.Side) == "string" then
                local lowerSide = string.lower(Info.Side)
                if not SideIndex[lowerSide] then
                    error(string.format("Invalid side: %s", Info.Side))
                end

                Info.Side = SideIndex[lowerSide]
            end

            local BoxHolder = New("Frame", {
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0),
                Parent = (Info.Side == 1) and TabLeft or TabRight,
            })
            local BoxHolderList = New("UIListLayout", {
                Padding = UDim.new(0, 6),
                Parent = BoxHolder,
            })
            New("UIPadding", {
                PaddingBottom = UDim.new(0, 4),
                PaddingTop = UDim.new(0, 4),
                Parent = BoxHolder,
            })

            local GroupboxHolder

            local GroupboxTop
            local GroupboxLabel
            local GroupboxDescription

            local GroupboxContainer
            local GroupboxList

            local GroupboxCollapseArrow
            local GroupboxLine

            do
                GroupboxHolder = New("Frame", {
                    BackgroundColor3 = "BackgroundColor",
                    Size = UDim2.fromScale(1, 0),
                    Parent = BoxHolder,
                })
                table.insert(
                    Library.Corners,
                    New("UICorner", {
                        CornerRadius = UDim.new(0, WindowInfo.CornerRadius),
                        Parent = GroupboxHolder,
                    })
                )
                New("UIListLayout", {
                    Parent = GroupboxHolder,
                })
                Library:AddOutline(GroupboxHolder)

                GroupboxTop = New("Frame", {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    Parent = GroupboxHolder,
                })
                New("UIPadding", {
                    PaddingBottom = UDim.new(0, 6),
                    PaddingLeft = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 6),
                    PaddingTop = UDim.new(0, 6),
                    Parent = GroupboxTop,
                })

                local BoxIcon = Library:GetCustomIcon(Info.IconName)
                if BoxIcon then
                    Library:CreateIcon(BoxIcon, {
                        AnchorPoint = Vector2.new(0, 0.5),
                        ImageColor3 = BoxIcon.Custom and "WhiteColor" or "AccentColor",
                        Position = UDim2.fromScale(0, 0.5),
                        Size = UDim2.fromOffset(22, 22),
                        Parent = GroupboxTop,
                    })
                end

                local RightInset = if Info.DisableCollapsing ~= true then 22 else 0
                local TextsFrame = New("Frame", {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(BoxIcon and 24 or 0, 0),
                    Size = UDim2.new(1, -RightInset - (BoxIcon and 24 or 0), 0, 0),
                    Parent = GroupboxTop,
                })
                New("UIListLayout", {
                    Parent = TextsFrame,
                })
                New("UIPadding", {
                    PaddingBottom = UDim.new(0, 3),
                    PaddingLeft = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 6),
                    PaddingTop = UDim.new(0, 3),
                    Parent = TextsFrame,
                })

                GroupboxLabel = New("TextLabel", {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    Text = Info.Name,
                    TextSize = 15,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = TextsFrame,
                })
                New("UIPadding", {
                    PaddingBottom = UDim.new(0, 1),
                    Parent = GroupboxLabel,
                })

                GroupboxDescription = New("TextLabel", {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    Text = Info.Description or "",
                    TextSize = 14,
                    TextTransparency = 0.5,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Visible = (Info.Description ~= nil),
                    Parent = TextsFrame,
                })

                GroupboxCollapseArrow = Library:CreateIcon(ArrowIcon, {
                    Visible = Info.DisableCollapsing ~= true,
                    AnchorPoint = Vector2.new(1, 0.5),
                    ImageColor3 = "WhiteColor",
                    Position = UDim2.fromScale(1, 0.5),
                    Rotation = 180,
                    Size = UDim2.fromOffset(22, 22),
                    Parent = GroupboxTop,
                }, true)

                GroupboxLine = Library:MakeLine(GroupboxHolder, {
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, 1),
                })

                GroupboxContainer = New("ScrollingFrame", {
                    AutomaticCanvasSize = Enum.AutomaticSize.None,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.fromOffset(0, 0),
                    LayoutOrder = 2,
                    ScrollBarImageTransparency = 1,
                    ScrollBarThickness = 0,
                    ScrollingEnabled = false,
                    Size = UDim2.fromScale(1, 0),
                    Parent = GroupboxHolder,
                })

                GroupboxList = New("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 8),
                    Parent = GroupboxContainer,
                })
                New("UIPadding", {
                    PaddingBottom = UDim.new(0, 7),
                    PaddingLeft = UDim.new(0, 7),
                    PaddingRight = UDim.new(0, 7),
                    PaddingTop = UDim.new(0, 7),
                    Parent = GroupboxContainer,
                })
            end

            local Groupbox: any = {
                Type = "Groupbox",

                Name = Info.Name,
                Description = Info.Description,

                Connections = {},
                Destroyed = false,

                Visible = true,
                Collapsed = false,
                MaxHeight = Info.MaxHeight,

                BoxHolder = BoxHolder,
                Holder = GroupboxHolder,
                Container = GroupboxContainer,

                Tab = Tab,
                DependencyBoxes = {},
                Elements = {}
            }

            local ResizeTween
            local CollapseArrowTween

            local function RefreshBoxHolderLayout()
                BoxHolder.AutomaticSize = Enum.AutomaticSize.None
                BoxHolder.Size = UDim2.new(1, 0, 0, BoxHolderList.AbsoluteContentSize.Y / Library.DPIScale + 8)
                BoxHolder.AutomaticSize = Enum.AutomaticSize.Y
            end
            Groupbox.RefreshBoxHolderLayout = RefreshBoxHolderLayout

            function Groupbox:Resize(Instant: boolean?)
                if ResizeTween then
                    StopTween(ResizeTween, true)
                    ResizeTween = nil
                end

                local CanAnimate = not Instant and Groupbox.LaidOut and (Groupbox.PoppedOut or IsTabShown(Tab))
                Groupbox.LaidOut = true

                local TopSize = (GroupboxTop.AbsoluteSize.Y / Library.DPIScale)
                local ContentSize = (GroupboxList.AbsoluteContentSize.Y / Library.DPIScale) + 14
                local ContainerSize = ContentSize
                if Groupbox.PoppedOut then
                    ContainerSize = math.min(ContainerSize, GetPopOutBodyMaxHeight(Groupbox, TopSize + 1))
                elseif typeof(Groupbox.MaxHeight) == "number" then
                    ContainerSize = math.min(ContainerSize, math.max(Groupbox.MaxHeight - TopSize - 1, 0))
                end

                local NeedsScroll = ContentSize > ContainerSize + 1
                GroupboxContainer.CanvasSize = UDim2.fromOffset(0, if NeedsScroll then ContentSize else 0)
                GroupboxContainer.ScrollingEnabled = NeedsScroll

                local TargetSize = UDim2.new(1, 0, 0, if Groupbox.Collapsed then TopSize else (TopSize + 1 + ContainerSize))
                GroupboxContainer.Size = UDim2.new(1, 0, 0, ContainerSize)
                GroupboxLine.Visible = not Groupbox.Collapsed

                if CanAnimate and Library.Animations and Library.Animations.Groupbox and GroupboxHolder.Size ~= TargetSize then
                    local TweenInfo = Library.GroupboxTweenInfo or TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                    local Tween = TweenService:Create(GroupboxHolder, TweenInfo, { Size = TargetSize })
                    ResizeTween = Tween

                    Tween.Completed:Once(function()
                        if ResizeTween == Tween then
                            StopTween(ResizeTween, true)
                            ResizeTween = nil
                        end

                        RefreshBoxHolderLayout()
                    end)

                    Tween:Play()
                else
                    GroupboxHolder.Size = TargetSize
                    RefreshBoxHolderLayout()
                end
            end

            table.insert(Groupbox.Connections, GroupboxList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                if Groupbox.Visible == false or Groupbox.Destroyed then
                    return
                end

                QueueResize(Groupbox)
            end))

            function Groupbox:SetDescription(Description: string | nil)
                Groupbox.Description = Description
                GroupboxDescription.Text = Description or ""
                GroupboxDescription.Visible = (Description ~= nil)

                QueueResize(Groupbox)
            end

            function Groupbox:SetCollapsed(Collapsed: boolean)
                if Info.DisableCollapsing == true then return end
                Groupbox.Collapsed = Collapsed

                if CollapseArrowTween then
                    StopTween(CollapseArrowTween, true)
                    CollapseArrowTween = nil
                end

                local TargetRotation = if Collapsed then 0 else 180

                GroupboxContainer.Visible = not Collapsed
                if Library.Animations and Library.Animations.Groupbox then
                    local TweenInfo = Library.GroupboxTweenInfo or TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    local Tween = TweenService:Create(GroupboxCollapseArrow, TweenInfo, { Rotation = TargetRotation })
                    CollapseArrowTween = Tween

                    Tween.Completed:Once(function()
                        if CollapseArrowTween == Tween then
                            StopTween(CollapseArrowTween, true)
                            CollapseArrowTween = nil
                        end
                    end)

                    Tween:Play()
                else
                    GroupboxCollapseArrow.Rotation = TargetRotation
                end

                QueueResize(Groupbox)
            end

            function Groupbox:ToggleCollapsed()
                if Info.DisableCollapsing == true then return end
                Groupbox:SetCollapsed(not Groupbox.Collapsed)
            end

            function Groupbox:SetMaxHeight(MaxHeight: number?)
                if MaxHeight ~= nil then
                    assert(typeof(MaxHeight) == "number", "MaxHeight must be a number or nil")
                    assert(MaxHeight > 0, "MaxHeight must be higher than 0")
                end

                Groupbox.MaxHeight = MaxHeight
                QueueResize(Groupbox)
            end

            Library:MakeBoxPopOut(Groupbox, {
                Enabled = Info.PopOut ~= false,
                MaxPopOutHeight = Info.MaxPopOutHeight,
                PopOutWidth = Info.PopOutWidth,

                Header = GroupboxTop,
                Children = function()
                    local Children = {}
                    for _, Child in BoxHolder:GetChildren() do
                        if Child:IsA("GuiObject") and Child ~= Groupbox.PopOutPlaceholder then
                            table.insert(Children, Child)
                        end
                    end
                    return Children
                end,

                Before = function()
                    GroupboxCollapseArrow.Visible = false
                end,
                After = function()
                    GroupboxCollapseArrow.Visible = Info.DisableCollapsing ~= true
                    QueueResize(Groupbox)
                end
            })

            function Groupbox:Destroy()
                if Groupbox.PoppedOut then
                    Groupbox:SetPoppedOut(false)
                end

                Groupbox.Destroyed = true

                if ResizeTween then
                    StopTween(ResizeTween, true)
                    ResizeTween = nil
                end

                if CollapseArrowTween then
                    StopTween(CollapseArrowTween, true)
                    CollapseArrowTween = nil
                end

                if Groupbox.Connections then
                    for _, Connection in Groupbox.Connections do
                        Connection:Disconnect()
                    end
                end

                for _, Element in table.clone(Groupbox.Elements) do
                    if Element.Destroy then
                        Element:Destroy()
                    end
                end
                table.clear(Groupbox.Elements)

                for _, SubDepbox in Groupbox.DependencyBoxes do
                    if SubDepbox.Destroy then
                        SubDepbox:Destroy()
                    end
                end
                table.clear(Groupbox.DependencyBoxes)

                if GroupboxHolder then
                    GroupboxHolder:Destroy()
                end

                if BoxHolder then
                    BoxHolder:Destroy()
                end
            end

            function Groupbox:SetVisible(Visible: boolean)
                Groupbox.Visible = Visible
                BoxHolder.Visible = Visible
                SyncPopOutVisibility(Groupbox)

                if Visible == true and Library.Searching then
                    QueueSearchUpdate()
                end
            end

            function Groupbox:Show()
                Groupbox:SetVisible(true)
            end

            function Groupbox:Hide()
                Groupbox:SetVisible(false)
            end

            if Info.DisableCollapsing ~= true then
                GroupboxCollapseArrow.MouseButton1Click:Connect(function()
                    Groupbox:ToggleCollapsed()
                end)
            end

            Groupbox.AddTabbox = AddTabbox
            setmetatable(Groupbox, BaseGroupbox)

            QueueResize(Groupbox)
            Tab.Groupboxes[Info.Name] = Groupbox

            if Info.Visible == false then
                Groupbox:Hide()
            end

            if Info.DisableCollapsing ~= true and Info.Collapsed == true then
                Groupbox:SetCollapsed(true)
            end

            return Groupbox
        end

        --// Deprecated - Use Tab:AddGroupbox instead.
        function Tab:AddLeftGroupbox(Name, IconName, Visible, Collapsed, DisableCollapsing)
            return Tab:AddGroupbox({ Side = 1, Name = Name, IconName = IconName, Visible = Visible, Collapsed = Collapsed, DisableCollapsing = DisableCollapsing })
        end

        --// Deprecated - Use Tab:AddGroupbox instead.
        function Tab:AddRightGroupbox(Name, IconName, Visible, Collapsed, DisableCollapsing)
            return Tab:AddGroupbox({ Side = 2, Name = Name, IconName = IconName, Visible = Visible, Collapsed = Collapsed, DisableCollapsing = DisableCollapsing })
        end

        local function IsActive()
            if ParentTab then
                return ParentTab.ActiveSubTab == Tab
            end

            return Library.ActiveTab == Tab
        end

        function Tab:Hover(Hovering)
            if IsActive() then
                return
            end

            TweenService:Create(TabLabel, Library.TweenInfo, {
                TextTransparency = Hovering and 0.25 or 0.5,
            }):Play()
            if TabIcon then
                TweenIcon(TabIcon, { ImageTransparency = Hovering and 0.25 or 0.5 })
            end
        end

        function Tab:UpdateTabInfo()
            local SubTab = Tab.ActiveSubTab
            if SubTab then
                local Title = string.format('<font transparency="0.5">%s /</font> <b>%s</b>', Name, SubTab.Name)
                Window:ShowTabInfo(Title, SubTab.Description or Description)
            elseif Description then
                Window:ShowTabInfo(Name, Description)
            else
                Window:HideTabInfo()
            end
        end

        local function SetButtonActive(Active: boolean)
            if TabStroke then
                local StrokeTween = TweenService:Create(TabStroke, Library.TweenInfo, {
                    Color = Active and Library.Scheme.AccentColor or Library.Scheme.OutlineColor,
                })

                local Connection; Connection = StrokeTween.Completed:Connect(function(PlaybackState)
                    Connection:Disconnect()
                    if PlaybackState ~= Enum.PlaybackState.Completed or not Library.Registry[TabStroke] then
                        return
                    end

                    TabStroke.Color = Library.Registry[TabStroke].Color()
                end)

                StrokeTween:Play()
            else
                TweenService:Create(TabButton, Library.TweenInfo, {
                    BackgroundTransparency = Active and 0 or 1,
                }):Play()
            end
            if TabIndicator then
                TweenService:Create(TabIndicator, Library.TweenInfo, {
                    BackgroundTransparency = Active and 0 or 1,
                }):Play()
            end
            TweenService:Create(TabLabel, Library.TweenInfo, {
                TextTransparency = Active and 0 or 0.5,
            }):Play()
            if TabIcon then
                TweenIcon(TabIcon, { ImageTransparency = Active and 0 or 0.5 })
            end
        end

        function Tab:Show(KeepParent: boolean?)
            if ParentTab then
                if ParentTab.ActiveSubTab == Tab then
                    if not KeepParent and Library.ActiveTab ~= ParentTab then
                        ParentTab:Show()
                    end

                    return
                end

                local ParentActive = Library.ActiveTab == ParentTab
                if ParentTab.ActiveSubTab then
                    ParentTab.ActiveSubTab:Hide()
                end

                ParentTab.ActiveSubTab = Tab
                ParentTab.Sides = Tab.Sides
                SetButtonActive(true)

                if ParentActive then
                    FlushTabLayout(Tab)
                    Library:PlayTabAnimation(Tab, true, nil, ParentTab.PreviousSubTab)
                    Tab:RefreshSides()
                    ParentTab:UpdateTabInfo()

                    if Library.Searching then
                        Library:UpdateSearch(Library.SearchText)
                    end
                else
                    TabContainer.Position = UDim2.fromScale(0, 0)
                    TabContainer.Visible = true
                    Tab:RefreshSides()

                    if not KeepParent then
                        ParentTab:Show()
                    end
                end

                return
            end

            if Library.ActiveTab == Tab then
                return
            end

            if Library.ActiveTab then
                Library.ActiveTab:Hide()
            end

            SetButtonActive(true)
            Tab:UpdateTabInfo()

            Library.ActiveTab = Tab
            FlushTabLayout(Tab)

            Library:PlayTabAnimation(Tab, true)
            Tab:RefreshSides()

            if Library.Searching then
                Library:UpdateSearch(Library.SearchText)
            end
        end

        function Tab:Hide()
            SetButtonActive(false)

            if ParentTab then
                Library:PlayTabAnimation(Tab, false)

                ParentTab.PreviousSubTab = Tab
                if ParentTab.ActiveSubTab == Tab then
                    ParentTab.ActiveSubTab = nil
                    ParentTab.Sides = {}
                end

                return
            end

            Library:PlayTabAnimation(Tab, false)
            Window:HideTabInfo()

            Library.PreviousTab = Tab
            Library.ActiveTab = nil
        end

        function Tab:SetVisible(Visible: boolean)
            TabButton.Visible = Visible

            if Visible or not IsActive() then
                return
            end

            Tab:Hide()

            if ParentTab then
                for _, SubTab in ParentTab.SubTabs do
                    if SubTab ~= Tab and SubTab.Button.Visible then
                        SubTab:Show()
                        break
                    end
                end
            end
        end

        function Tab:AddSubTab(...)
            if not HasSubTabs then
                error(string.format("Tab '%s' was not created with SubTabs = true", Name))
            end

            local SubTab = CreateTab(Tab, ...)
            Tab.SubTabCount += 1
            table.insert(Tab.SubTabs, SubTab)

            if not Tab.ActiveSubTab then
                SubTab:Show(true)
            end

            return SubTab
        end

        function Tab:SetOrder(NewOrder: number)
            Order = NewOrder
            TabButton.LayoutOrder = Order
        end

        function Tab:SetTooltip(Text: string?)
            Tab.Tooltip = Text

            if Tab.TooltipTable then
                Tab.TooltipTable:Destroy()
                Tab.TooltipTable = nil
            end

            if typeof(Text) == "string" then
                Tab.TooltipTable = Library:AddTooltip(Text, nil, TabButton)
            end
        end

        function Tab:Destroy()
            Tab.Destroyed = true

            if Tab.Connections then
                for _, Connection in Tab.Connections do
                    Connection:Disconnect()
                end
            end

            if Tab.TooltipTable then
                Tab.TooltipTable:Destroy()
                Tab.TooltipTable = nil
            end

            for _, Groupbox in Tab.Groupboxes do
                if Groupbox.Destroy then
                    Groupbox:Destroy()
                end
            end
            table.clear(Tab.Groupboxes)

            for _, Tabbox in Tab.Tabboxes do
                if Tabbox.Destroy then
                    Tabbox:Destroy()
                end
            end
            table.clear(Tab.Tabboxes)

            for _, DepGroupbox in Tab.DependencyGroupboxes do
                if DepGroupbox.Destroy then
                    DepGroupbox:Destroy()
                end
            end

            for Index = #Tab.SubTabs, 1, -1 do
                local SubTab = Tab.SubTabs[Index]
                if SubTab and not SubTab.Destroyed then
                    SubTab:Destroy()
                end
            end
            table.clear(Tab.SubTabs)

            if ParentTab then
                local SubIndex = table.find(ParentTab.SubTabs, Tab)
                if SubIndex then
                    table.remove(ParentTab.SubTabs, SubIndex)
                end

                if ParentTab.ActiveSubTab == Tab then
                    ParentTab.ActiveSubTab = nil
                    ParentTab.Sides = {}

                    local NextSubTab = ParentTab.SubTabs[1]
                    if NextSubTab then
                        NextSubTab:Show(true)
                    end

                    if Library.ActiveTab == ParentTab then
                        ParentTab:UpdateTabInfo()
                    end
                end
            end

            if TabContainer then
                TabContainer:Destroy()
            end

            if TabButton then
                for Index, Entry in Library.TabButtons do
                    if typeof(Entry) == "table" and Entry.Button == TabButton then
                        table.remove(Library.TabButtons, Index)
                        break
                    end
                end

                TabButton:Destroy()
            end

            Library.Tabs[TabKey] = nil
        end

        --// Execution \\--
        if typeof(Tooltip) == "string" then
            Tab.TooltipTable = Library:AddTooltip(Tooltip, nil, TabButton)
        end

        if not ParentTab and not Library.ActiveTab then
            Tab:Show()
        end

        TabButton.MouseEnter:Connect(function()
            Tab:Hover(true)
        end)
        TabButton.MouseLeave:Connect(function()
            Tab:Hover(false)
        end)
        TabButton.MouseButton1Click:Connect(function()
            Tab:Show()
        end)

        Library.Tabs[TabKey] = Tab

        return Tab
    end

    function Window:AddTab(...)
        return CreateTab(nil, ...)
    end

    function Window:AddKeyTab(...)
        local Name = nil
        local Icon = nil
        local Description = nil
        local Tooltip = nil
        local Order = nil

        if select("#", ...) == 1 and typeof(...) == "table" then
            local Info = select(1, ...)
            Name = Info.Name or "Tab"
            Icon = Info.Icon
            Description = Info.Description
            Tooltip = Info.Tooltip
            Order = Info.Order
        else
            Name = select(1, ...) or "Tab"
            Icon = select(2, ...)
            Description = select(3, ...)
            Order = select(4, ...)
        end

        if not tonumber(Order) then
            Order = #Tabs:GetChildren()
        end

        Icon = Icon or "key"

        local TabButton: TextButton
        local TabIndicator
        local TabLabel
        local TabIcon

        local TabContainer

        Icon = if Icon == "key" then KeyIcon else Library:GetCustomIcon(Icon)
        do
            TabButton = New("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 40),
                Text = "",
                LayoutOrder = Order,
                Parent = Tabs,
            })
            New("UICorner", {
                CornerRadius = UDim.new(0, TabButtonsStyle.CornerRadius),
                Parent = TabButton,
            })

            if TabButtonsStyle.Indicator then
                TabIndicator = New("Frame", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundColor3 = "AccentColor",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, -2, 0.5, 0),
                    Size = UDim2.fromOffset(TabButtonsStyle.IndicatorWidth, TabButtonsStyle.IndicatorHeight),
                    Parent = TabButton,
                })

                New("UICorner", {
                    CornerRadius = UDim.new(1, 0),
                    Parent = TabIndicator,
                })
            end

            local ButtonHolder = New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Parent = TabButton,
            })
            local ButtonPadding = New("UIPadding", {
                PaddingBottom = UDim.new(0, IsCompact and 6 or 11),
                PaddingLeft = UDim.new(0, IsCompact and 6 or 12),
                PaddingRight = UDim.new(0, IsCompact and 6 or 12),
                PaddingTop = UDim.new(0, IsCompact and 6 or 11),
                Parent = ButtonHolder,
            })

            TabLabel = New("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(30, 0),
                Size = UDim2.new(1, -30, 1, 0),
                Text = Name,
                TextSize = 16,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Visible = not IsCompact,
                Parent = ButtonHolder,
            })

            if Icon then
                TabIcon = Library:CreateIcon(Icon, {
                    ImageColor3 = Icon.Custom and "WhiteColor" or "AccentColor",
                    ImageTransparency = 0.5,
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = IsCompact and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY,
                    Parent = ButtonHolder,
                })
            end

            table.insert(Library.TabButtons, {
                Label = TabLabel,
                Padding = ButtonPadding,
                Icon = TabIcon,
            })

            --// Tab Container \\--
            TabContainer = New("ScrollingFrame", {
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                CanvasSize = UDim2.fromScale(0, 0),
                ScrollBarThickness = 0,
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(1, 1),
                Visible = false,
                Parent = Container,
            })
            New("UIListLayout", {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 8),
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Parent = TabContainer,
            })
            New("UIPadding", {
                PaddingLeft = UDim.new(0, 1),
                PaddingRight = UDim.new(0, 1),
                Parent = TabContainer,
            })
        end

        --// Tab Table \\--
        local Tab = {
            Description = Description,
            IsKeyTab = true,

            Tooltip = Tooltip,
            TooltipTable = nil,

            Elements = {},

            Window = Window,
            Button = TabButton,
            Container = TabContainer
        }

        function Tab:AddKeyBox(Callback)
            assert(typeof(Callback) == "function", "Callback must be a function")

            local Holder = New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.new(0.75, 0, 0, 21),
                Parent = TabContainer,
            })

            local Box = New("TextBox", {
                BackgroundColor3 = "MainColor",
                PlaceholderText = "Key",
                Size = UDim2.new(1, -71, 1, 0),
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Holder,
            })
            New("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
                Parent = Box,
            })
            local BoxStroke = New("UIStroke", {
                Color = "OutlineColor",
                Parent = Box,
            })
            table.insert(
                Library.Corners,
                New("UICorner", {
                    CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                    Parent = Box,
                })
            )

            Box.Focused:Connect(function()
                Library.Registry[BoxStroke].Color = "AccentColor"
                TweenService:Create(BoxStroke, Library.TweenInfo, {
                    Color = Library.Scheme.AccentColor,
                }):Play()
            end)

            Box.FocusLost:Connect(function()
                Library.Registry[BoxStroke].Color = "OutlineColor"
                TweenService:Create(BoxStroke, Library.TweenInfo, {
                    Color = Library.Scheme.OutlineColor,
                }):Play()
            end)

            local Button = New("TextButton", {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundColor3 = "MainColor",
                Position = UDim2.fromScale(1, 0),
                Size = UDim2.new(0, 63, 1, 0),
                Text = "Execute",
                TextSize = 14,
                TextTransparency = 0.4,
                Parent = Holder,
            })
            New("UIStroke", {
                Color = "OutlineColor",
                Parent = Button,
            })
            table.insert(
                Library.Corners,
                New("UICorner", {
                    CornerRadius = UDim.new(0, Library.CornerRadius / 2),
                    Parent = Button,
                })
            )

            Button.MouseEnter:Connect(function()
                TweenService:Create(Button, Library.TweenInfo, {
                    TextTransparency = 0,
                }):Play()
            end)

            Button.MouseLeave:Connect(function()
                TweenService:Create(Button, Library.TweenInfo, {
                    TextTransparency = 0.4,
                }):Play()
            end)

            Button.InputBegan:Connect(function(Input)
                if not IsClickInput(Input) then
                    return
                end

                if not Library:MouseIsOverFrame(Button, Input.Position) then
                    return
                end

                Callback(Box.Text)
            end)
        end

        function Tab:Destroy()
            if TabContainer then
                TabContainer:Destroy()
            end

            if TabButton then
                for Index, Entry in Library.TabButtons do
                    if typeof(Entry) == "table" and Entry.Button == TabButton then
                        table.remove(Library.TabButtons, Index)
                        break
                    end
                end

                TabButton:Destroy()
            end

            Library.Tabs[Name] = nil
        end

        function Tab:SetOrder(NewOrder: number)
            Order = NewOrder
            TabButton.LayoutOrder = Order
        end

        function Tab:RefreshSides() end
        function Tab:Resize() end
        function Tab:UpdateCorners() end

        function Tab:Hover(Hovering)
            if Library.ActiveTab == Tab then
                return
            end

            TweenService:Create(TabLabel, Library.TweenInfo, {
                TextTransparency = Hovering and 0.25 or 0.5,
            }):Play()
            if TabIcon then
                TweenIcon(TabIcon, { ImageTransparency = Hovering and 0.25 or 0.5 })
            end
        end

        function Tab:Show()
            if Library.ActiveTab == Tab then
                return
            end

            if Library.ActiveTab then
                Library.ActiveTab:Hide()
            end

            TweenService:Create(TabButton, Library.TweenInfo, {
                BackgroundTransparency = 0,
            }):Play()

            if TabIndicator then
                TweenService:Create(TabIndicator, Library.TweenInfo, {
                    BackgroundTransparency = 0,
                }):Play()
            end

            TweenService:Create(TabLabel, Library.TweenInfo, {
                TextTransparency = 0,
            }):Play()

            if TabIcon then
                TweenIcon(TabIcon, { ImageTransparency = 0 })
            end

            Library:PlayTabAnimation(Tab, true)

            if Description then
                Window:ShowTabInfo(Name, Description)
            end

            Tab:RefreshSides()

            Library.ActiveTab = Tab

            if Library.Searching then
                Library:UpdateSearch(Library.SearchText)
            end
        end

        function Tab:Hide()
            TweenService:Create(TabButton, Library.TweenInfo, {
                BackgroundTransparency = 1,
            }):Play()

            if TabIndicator then
                TweenService:Create(TabIndicator, Library.TweenInfo, {
                    BackgroundTransparency = 1,
                }):Play()
            end

            TweenService:Create(TabLabel, Library.TweenInfo, {
                TextTransparency = 0.5,
            }):Play()

            if TabIcon then
                TweenIcon(TabIcon, { ImageTransparency = 0.5 })
            end

            Library:PlayTabAnimation(Tab, false)
            Window:HideTabInfo()

            Library.PreviousTab = Tab
            Library.ActiveTab = nil
        end

        function Tab:SetVisible(Visible: boolean)
            TabButton.Visible = Visible

            if not Visible and Library.ActiveTab == Tab then
                Tab:Hide()
            end
        end

        function Tab:SetTooltip(Text: string?)
            Tab.Tooltip = Text

            if Tab.TooltipTable then
                Tab.TooltipTable:Destroy()
                Tab.TooltipTable = nil
            end

            if typeof(Text) == "string" then
                Tab.TooltipTable = Library:AddTooltip(Text, nil, TabButton)
            end
        end

        --// Execution \\--
        if typeof(Tooltip) == "string" then
            Tab.TooltipTable = Library:AddTooltip(Tooltip, nil, TabButton)
        end

        if not Library.ActiveTab then
            Tab:Show()
        end

        TabButton.MouseEnter:Connect(function()
            Tab:Hover(true)
        end)
        TabButton.MouseLeave:Connect(function()
            Tab:Hover(false)
        end)
        TabButton.MouseButton1Click:Connect(Tab.Show)

        Tab.Container = TabContainer
        setmetatable(Tab, BaseGroupbox)

        Library.Tabs[Name] = Tab

        return Tab
    end

    function Window:AddCustomTab(...)
        local Name = nil
        local Icon = nil
        local Description = nil
        local Tooltip = nil
        local Order = nil

        if select("#", ...) == 1 and typeof(...) == "table" then
            local Info = select(1, ...)
            Name = Info.Name or "Tab"
            Icon = Info.Icon
            Description = Info.Description
            Tooltip = Info.Tooltip
            Order = Info.Order
        else
            Name = select(1, ...) or "Tab"
            Icon = select(2, ...)
            Description = select(3, ...)
            Order = select(4, ...)
        end

        if not tonumber(Order) then
            Order = #Tabs:GetChildren()
        end

        local TabButton: TextButton
        local TabIndicator
        local TabLabel
        local TabIcon

        local TabContainer

        Icon = Library:GetCustomIcon(Icon)
        do
            TabButton = New("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 40),
                Text = "",
                LayoutOrder = Order,
                Parent = Tabs,
            })
            New("UICorner", {
                CornerRadius = UDim.new(0, TabButtonsStyle.CornerRadius),
                Parent = TabButton,
            })

            if TabButtonsStyle.Indicator then
                TabIndicator = New("Frame", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundColor3 = "AccentColor",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, -2, 0.5, 0),
                    Size = UDim2.fromOffset(TabButtonsStyle.IndicatorWidth, TabButtonsStyle.IndicatorHeight),
                    Parent = TabButton,
                })

                New("UICorner", {
                    CornerRadius = UDim.new(1, 0),
                    Parent = TabIndicator,
                })
            end

            local ButtonHolder = New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Parent = TabButton,
            })
            local ButtonPadding = New("UIPadding", {
                PaddingBottom = UDim.new(0, IsCompact and 6 or 11),
                PaddingLeft = UDim.new(0, IsCompact and 6 or 12),
                PaddingRight = UDim.new(0, IsCompact and 6 or 12),
                PaddingTop = UDim.new(0, IsCompact and 6 or 11),
                Parent = ButtonHolder,
            })

            TabLabel = New("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(30, 0),
                Size = UDim2.new(1, -30, 1, 0),
                Text = Name,
                TextSize = 16,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Visible = not IsCompact,
                Parent = ButtonHolder,
            })

            if Icon then
                TabIcon = Library:CreateIcon(Icon, {
                    ImageColor3 = Icon.Custom and "WhiteColor" or "AccentColor",
                    ImageTransparency = 0.5,
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = IsCompact and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY,
                    Parent = ButtonHolder,
                })
            end

            table.insert(Library.TabButtons, {
                Label = TabLabel,
                Padding = ButtonPadding,
                Icon = TabIcon,
            })

            --// Tab Container \\--
            TabContainer = New("Frame", {
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(1, 1),
                Visible = false,
                Parent = Container,
            })
        end

        --// Tab Table \\--
        local Tab = {
            Name = Name,
            Description = Description,
            IsCustomTab = true,

            Tooltip = Tooltip,
            TooltipTable = nil,

            Connections = {},
            Destroyed = false,

            Window = Window,
            Button = TabButton,
            Container = TabContainer,
            Sides = {},

            Groupboxes = {},
            Tabboxes = {},
            DependencyGroupboxes = {},
        }

        function Tab:RefreshSides() end
        function Tab:Resize() end
        function Tab:UpdateCorners() end

        function Tab:Hover(Hovering)
            if Library.ActiveTab == Tab then
                return
            end

            TweenService:Create(TabLabel, Library.TweenInfo, {
                TextTransparency = Hovering and 0.25 or 0.5,
            }):Play()
            if TabIcon then
                TweenIcon(TabIcon, { ImageTransparency = Hovering and 0.25 or 0.5 })
            end
        end

        function Tab:Show()
            if Library.ActiveTab == Tab then
                return
            end

            if Library.ActiveTab then
                Library.ActiveTab:Hide()
            end

            TweenService:Create(TabButton, Library.TweenInfo, {
                BackgroundTransparency = 0,
            }):Play()

            if TabIndicator then
                TweenService:Create(TabIndicator, Library.TweenInfo, {
                    BackgroundTransparency = 0,
                }):Play()
            end

            TweenService:Create(TabLabel, Library.TweenInfo, {
                TextTransparency = 0,
            }):Play()

            if TabIcon then
                TweenIcon(TabIcon, { ImageTransparency = 0 })
            end

            Library:PlayTabAnimation(Tab, true)

            if Description then
                Window:ShowTabInfo(Name, Description)
            end

            Library.ActiveTab = Tab

            if Library.Searching then
                Library:UpdateSearch(Library.SearchText)
            end
        end

        function Tab:Hide()
            TweenService:Create(TabButton, Library.TweenInfo, {
                BackgroundTransparency = 1,
            }):Play()

            if TabIndicator then
                TweenService:Create(TabIndicator, Library.TweenInfo, {
                    BackgroundTransparency = 1,
                }):Play()
            end

            TweenService:Create(TabLabel, Library.TweenInfo, {
                TextTransparency = 0.5,
            }):Play()

            if TabIcon then
                TweenIcon(TabIcon, { ImageTransparency = 0.5 })
            end

            Library:PlayTabAnimation(Tab, false)
            Window:HideTabInfo()

            Library.PreviousTab = Tab
            Library.ActiveTab = nil
        end

        function Tab:SetVisible(Visible: boolean)
            TabButton.Visible = Visible

            if not Visible and Library.ActiveTab == Tab then
                Tab:Hide()
            end
        end

        function Tab:SetOrder(NewOrder: number)
            Order = NewOrder
            TabButton.LayoutOrder = Order
        end

        function Tab:SetTooltip(Text: string?)
            Tab.Tooltip = Text

            if Tab.TooltipTable then
                Tab.TooltipTable:Destroy()
                Tab.TooltipTable = nil
            end

            if typeof(Text) == "string" then
                Tab.TooltipTable = Library:AddTooltip(Text, nil, TabButton)
            end
        end

        function Tab:Destroy()
            Tab.Destroyed = true

            if Tab.Connections then
                for _, Connection in Tab.Connections do
                    Connection:Disconnect()
                end
            end

            if Tab.TooltipTable then
                Tab.TooltipTable:Destroy()
                Tab.TooltipTable = nil
            end

            if Library.ActiveTab == Tab then
                Tab:Hide()
            end

            if TabContainer then
                TabContainer:Destroy()
            end

            if TabButton then
                for Index, Entry in Library.TabButtons do
                    if typeof(Entry) == "table" and Entry.Button == TabButton then
                        table.remove(Library.TabButtons, Index)
                        break
                    end
                end

                TabButton:Destroy()
            end

            Library.Tabs[Name] = nil
        end

        --// Execution \\--
        if typeof(Tooltip) == "string" then
            Tab.TooltipTable = Library:AddTooltip(Tooltip, nil, TabButton)
        end

        if not Library.ActiveTab then
            Tab:Show()
        end

        table.insert(Tab.Connections, TabButton.MouseEnter:Connect(function()
            Tab:Hover(true)
        end))
        table.insert(Tab.Connections, TabButton.MouseLeave:Connect(function()
            Tab:Hover(false)
        end))
        table.insert(Tab.Connections, TabButton.MouseButton1Click:Connect(Tab.Show))

        Library.Tabs[Name] = Tab

        return TabContainer, Tab
    end

    function Window:AddDialog(Idx, Info)
        Info = Library:Validate(Info, Templates.Dialog)

        local DialogFrame
        local DialogOverlay
        local DialogContainer
        local ButtonsHolder
        local FooterButtonsList = {}

        DialogOverlay = New("TextButton", {
            AutoButtonColor = false,
            BackgroundColor3 = "DarkColor",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            Active = false,
            ZIndex = 9000,
            Visible = true,
            Parent = MainFrame,
        })
        TweenService:Create(DialogOverlay, Library.TweenInfo, {
            BackgroundTransparency = 0.5,
        }):Play()

        DialogFrame = New("TextButton", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = "BackgroundColor",
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(300, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 1,
            Parent = DialogOverlay,
        })
        table.insert(
            Library.Corners,
            New("UICorner", {
                CornerRadius = UDim.new(0, WindowInfo.CornerRadius),
                Parent = DialogFrame,
            })
        )
        Library:AddOutline(DialogFrame)

        local InnerContainer = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ZIndex = 2,
            Parent = DialogFrame,
        })
        local DialogScale = New("UIScale", {
            Scale = 0.95,
            Parent = DialogFrame,
        })
        TweenService:Create(DialogScale, Library.TweenInfo, {
            Scale = 1
        }):Play()
        local _InnerPadding = New("UIPadding", {
            PaddingBottom = UDim.new(0, 15),
            PaddingLeft = UDim.new(0, 15),
            PaddingRight = UDim.new(0, 15),
            PaddingTop = UDim.new(0, 15),
            Parent = InnerContainer,
        })
        local _InnerLayout = New("UIListLayout", {
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = InnerContainer,
        })

        local HeaderContainer = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 1,
            ZIndex = 2,
            Parent = InnerContainer,
        })
        New("UIListLayout", {
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = HeaderContainer,
        })
        New("UIPadding", {
            PaddingBottom = UDim.new(0, 5),
            Parent = HeaderContainer,
        })

        local TitleRow = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 20),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 1,
            ZIndex = 2,
            Parent = HeaderContainer,
        })
        New("UIListLayout", {
            Padding = UDim.new(0, 6),
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = TitleRow,
        })

        if Info.Icon then
            local ParsedIcon = Library:GetCustomIcon(Info.Icon)
            if ParsedIcon then
                Library:CreateIcon(ParsedIcon, {
                    Size = UDim2.fromOffset(16, 16),
                    ImageColor3 = Info.TitleColor or "FontColor",
                    LayoutOrder = 1,
                    ZIndex = 2,
                    Parent = TitleRow,
                })
            end
        end

        local TitleLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = Info.Title,
            TextSize = 18,
            TextColor3 = Info.TitleColor or "FontColor",
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = 2,
            ZIndex = 2,
            Parent = TitleRow,
        })

        local DescriptionLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 14),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = Info.Description,
            TextSize = 14,
            TextTransparency = Info.DescriptionColor and 0 or 0.2,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = Info.DescriptionColor or "FontColor",
            TextWrapped = true,
            LayoutOrder = 2,
            ZIndex = 2,
            Parent = HeaderContainer,
        })

        DialogContainer = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 4,
            ZIndex = 2,
            Parent = InnerContainer,
        })
        local _DialogContainerLayout = New("UIListLayout", {
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = DialogContainer,
        })
        New("UIPadding", {
            PaddingBottom = UDim.new(0, 5),
            Parent = DialogContainer,
        })

        local _Sep2 = New("Frame", {
            BackgroundColor3 = "OutlineColor",
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 1),
            LayoutOrder = 5,
            ZIndex = 2,
            Parent = InnerContainer,
        })

        ButtonsHolder = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 6,
            ZIndex = 2,
            Parent = InnerContainer,
        })
        New("UIListLayout", {
            Padding = UDim.new(0, 8),
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            Wraps = true,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = ButtonsHolder,
        })
        New("UIPadding", {
            PaddingTop = UDim.new(0, 5),
            Parent = ButtonsHolder,
        })

        local Dialog = {
            Destroyed = false,
            Elements = {},
            Container = DialogContainer,
            OutsideClickDismiss = Info.OutsideClickDismiss,
        }

        function Dialog:Resize()
            local MaxWidth = (MainFrame.AbsoluteSize.X / Library.DPIScale) * 0.75
            local MinWidth = 400

            local TotalButtonWidth = 0
            local ButtonCount = 0
            local HasButtons = false

            for _, BtnWrap in FooterButtonsList do
                HasButtons = true
                ButtonCount = ButtonCount + 1
                TotalButtonWidth = TotalButtonWidth + BtnWrap.Container.Size.X.Offset
            end

            local TargetWidth = MinWidth
            if HasButtons then
                local RequiredWidth = TotalButtonWidth + ((ButtonCount - 1) * 8) + 30
                TargetWidth = math.max(MinWidth, math.min(RequiredWidth, MaxWidth))
            end

            DialogFrame.Size = UDim2.fromOffset(TargetWidth, 0)

            local _DescX, DescY = Library:GetTextBounds(DescriptionLabel.Text, Library.Scheme.Font, 14, TargetWidth - 30)
            DescriptionLabel.Size = UDim2.new(1, 0, 0, DescY)

            local HasElements = false
            for _, v in DialogContainer:GetChildren() do
                if not v:IsA("UIListLayout") and not v:IsA("UIPadding") then
                    HasElements = true
                    break
                end
            end
            DialogContainer.Visible = HasElements

            ButtonsHolder.Visible = HasButtons
            _Sep2.Visible = HasButtons
        end

        function Dialog:SetTitle(Title)
            TitleLabel.Text = Title
            Dialog:Resize()
        end

        function Dialog:SetDescription(Description)
            DescriptionLabel.Text = Description
            Dialog:Resize()
        end

        function Dialog:Dismiss()
            if Dialog.Destroyed then
                return
            end

            Dialog.Destroyed = true

            if Library.ActiveDialog == Dialog then
                Library.ActiveDialog = nil
            end

            for Index = #Dialog.Elements, 1, -1 do
                local Element = Dialog.Elements[Index]
                if Element and Element.Destroy then
                    Element:Destroy()
                end
            end
            table.clear(Dialog.Elements)

            local CloseTween = TweenService:Create(DialogScale, Library.TweenInfo, { Scale = 0.95 })
            TweenService:Create(DialogOverlay, Library.TweenInfo, { BackgroundTransparency = 1 }):Play()
            CloseTween:Play()

            task.delay(Library.TweenInfo.Time, function()
                DialogOverlay:Destroy()
            end)
            Library.Dialogues[Idx] = nil
        end

        DialogOverlay.MouseButton1Click:Connect(function()
            if Info.OutsideClickDismiss then
                Dialog:Dismiss()
            end
        end)

        function Dialog:RemoveFooterButton(ButtonIdx)
            if FooterButtonsList[ButtonIdx] then
                FooterButtonsList[ButtonIdx].Container:Destroy()
                FooterButtonsList[ButtonIdx] = nil
            end
        end

        function Dialog:SetButtonDisabled(ButtonIdx, Disabled)
            if FooterButtonsList[ButtonIdx] and type(FooterButtonsList[ButtonIdx].SetDisabled) == "function" then
                FooterButtonsList[ButtonIdx]:SetDisabled(Disabled)
            end
        end

        function Dialog:SetButtonOrder(ButtonIdx, Order)
            if FooterButtonsList[ButtonIdx] and FooterButtonsList[ButtonIdx].Container then
                FooterButtonsList[ButtonIdx].Container.LayoutOrder = Order
            end
        end

        function Dialog:AddFooterButton(ButtonIdx, ButtonInfo)
            Dialog:RemoveFooterButton(ButtonIdx)

            local WaitTime = ButtonInfo.WaitTime or 0

            local ButtonContainer = New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(0, 26),
                LayoutOrder = ButtonInfo.Order or 0,
                ZIndex = 2,
                Parent = ButtonsHolder,
            })

            local BtnColor = "MainColor"
            local BtnOutline = "OutlineColor"
            local Variant = ButtonInfo.Variant or "Primary"

            if Variant == "Primary" then
                BtnColor = "FontColor"
                BtnOutline = "FontColor"
            elseif Variant == "Secondary" then
                BtnColor = "MainColor"
                BtnOutline = "OutlineColor"
            elseif Variant == "Destructive" then
                BtnColor = "DestructiveColor"
                BtnOutline = "DestructiveColor"
            elseif Variant == "Ghost" then
                BtnColor = "BackgroundColor"
                BtnOutline = "BackgroundColor"
            end

            local TextBtn = New("TextButton", {
                BackgroundColor3 = BtnColor,
                BorderColor3 = BtnOutline,
                BackgroundTransparency = WaitTime > 0 and 0.5 or 0,
                Size = UDim2.fromOffset(0, 26),
                Text = "",
                AutoButtonColor = false,
                ZIndex = 2,
                Parent = ButtonContainer,
            })
            Library:AddOutline(TextBtn)
            table.insert(
                Library.Corners,
                New("UICorner", {
                    CornerRadius = UDim.new(0, Library.CornerRadius),
                    Parent = TextBtn
                })
            )

            local _BtnPadding = New("UIPadding", {
                PaddingLeft = UDim.new(0, 15),
                PaddingRight = UDim.new(0, 15),
                Parent = TextBtn,
            })

            local TextColor = Library.Scheme.FontColor
            if Variant == "Primary" then
                TextColor = Library.Scheme.BackgroundColor
            elseif Variant == "Destructive" then
                TextColor = Color3.new(1, 1, 1)
            end

            local BtnLabel = New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = ButtonInfo.Title or ButtonIdx,
                TextColor3 = TextColor,
                TextTransparency = WaitTime > 0 and 0.5 or 0,
                TextSize = 14,
                ZIndex = 2,
                Parent = TextBtn,
            })

            local LabelX, _ = Library:GetTextBounds(BtnLabel.Text, Library.Scheme.Font, 14, 250)
            ButtonContainer.Size = UDim2.fromOffset(LabelX + 30, 26)
            TextBtn.Size = UDim2.fromOffset(LabelX + 30, 26)

            local ProgressBar
            if WaitTime > 0 then
                ProgressBar = New("Frame", {
                    BackgroundColor3 = "AccentColor",
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 0, 1, -2),
                    Size = UDim2.new(0, 0, 0, 2),
                    ZIndex = 2,
                    Parent = TextBtn,
                })
                table.insert(
                    Library.Corners,
                    New("UICorner", {
                        CornerRadius = UDim.new(0, Library.CornerRadius),
                        Parent = ProgressBar
                    })
                )
            end

            local IsActive = WaitTime <= 0

            local ButtonWrap = {
                Container = ButtonContainer,
                SetDisabled = function(self, Disabled)
                    IsActive = not Disabled
                    if Disabled then
                        TweenService:Create(TextBtn, Library.TweenInfo, { BackgroundTransparency = 0.5 }):Play()
                        TweenService:Create(BtnLabel, Library.TweenInfo, { TextTransparency = 0.5 }):Play()
                    else
                        TweenService:Create(TextBtn, Library.TweenInfo, { BackgroundTransparency = 0 }):Play()
                        TweenService:Create(BtnLabel, Library.TweenInfo, { TextTransparency = 0 }):Play()
                    end
                end
            }

            local ActiveColor = typeof(BtnColor) == "Color3" and BtnColor or Library.Scheme[BtnColor]
            local HoverColor = Variant == "Ghost" and Library.Scheme.MainColor or Library:GetBetterColor(ActiveColor, 10)

            TextBtn.MouseEnter:Connect(function()
                if not IsActive then return end
                TweenService:Create(TextBtn, Library.TweenInfo, {
                    BackgroundColor3 = HoverColor
                }):Play()
            end)
            TextBtn.MouseLeave:Connect(function()
                if not IsActive then return end
                TweenService:Create(TextBtn, Library.TweenInfo, {
                    BackgroundColor3 = ActiveColor
                }):Play()
            end)

            TextBtn.MouseButton1Click:Connect(function()
                if not IsActive then return end
                if ButtonInfo.Callback then
                    ButtonInfo.Callback(Dialog)
                end
                if Info.AutoDismiss then
                    Dialog:Dismiss()
                end
            end)

            if WaitTime > 0 then
                TweenService:Create(ProgressBar, TweenInfo.new(WaitTime, Enum.EasingStyle.Linear), {
                    Size = UDim2.new(1, 0, 0, 2)
                }):Play()

                task.delay(WaitTime, function()
                    ButtonWrap:SetDisabled(false)
                    if ProgressBar then
                        TweenService:Create(ProgressBar, Library.TweenInfo, {
                            BackgroundTransparency = 1
                        }):Play()
                    end
                end)
            end

            FooterButtonsList[ButtonIdx] = ButtonWrap
        end

        for BIdx, BInfo in Info.FooterButtons do
            if type(BIdx) == "number" and BInfo.Id then BIdx = BInfo.Id end
            Dialog:AddFooterButton(BIdx, BInfo)
        end

        setmetatable(Dialog, BaseGroupbox)
        Library.Dialogues[Idx] = Dialog

        Dialog:Resize()

        Library.ActiveDialog = Dialog
        return Dialog
    end

    function Window:Toggle(Value: boolean?)
        if Fading then
            return
        end

        if Library.ActiveLoading then
            if Value == true then
                return
            end

            if not Library.Toggled then
                return
            end
        end

        if typeof(Value) == "boolean" then
            Library.Toggled = Value
        else
            Library.Toggled = not Library.Toggled
        end

        if not Library.Toggled then
            Library.SliderInputEpoch = (Library.SliderInputEpoch or 0) + 1
            if Library.SliderScrollLocks then
                for Container, Lock in Library.SliderScrollLocks do
                    Library.SliderScrollLocks[Container] = nil
                    pcall(function() Container.ScrollingEnabled = Lock.Original end)
                end
            end
        end

        if Library.Animations and Library.Animations.ToggleWindow == true then
            local Toggled = Library.Toggled
            Fading = true

            local FadeGroup = New("CanvasGroup", {
                BackgroundTransparency = 1,
                GroupTransparency = Toggled and 1 or 0,
                Name = "MainFade",
                Size = UDim2.fromScale(1, 1),
                ZIndex = MainFrame.ZIndex,
                Parent = ScreenGui,
            })

            MainFrame.Visible = true
            MainFrame.Parent = FadeGroup

            task.spawn(function()
                RunService.Heartbeat:Wait()
                RunService.Heartbeat:Wait()

                TweenService:Create(FadeGroup, Library.WindowAnimationInfo, { GroupTransparency = Toggled and 0 or 1 }):Play()
                task.wait(Library.WindowAnimationInfo.Time)

                Fading = false
                if Library.Unloaded then
                    return
                end

                MainFrame.Visible = Library.Toggled
                MainFrame.Parent = ScreenGui
                FadeGroup:Destroy()
            end)
        else
            MainFrame.Visible = Library.Toggled
        end

        if WindowInfo.UnlockMouseWhileOpen then
            ModalElement.Modal = Library.Toggled
        end

        if Library.Toggled and not Library.IsMobile then
            local ShowCursorBinding = Library.ShowCursorBinding
            Library.OriginalMouseIconEnabled = UserInputService.MouseIconEnabled

            pcall(function() RunService:UnbindFromRenderStep(ShowCursorBinding) end)
            RunService:BindToRenderStep(ShowCursorBinding, Enum.RenderPriority.Last.Value, function()
                UserInputService.MouseIconEnabled = not Library.ShowCustomCursor

                Cursor.Position = UDim2.fromOffset(Mouse.X, Mouse.Y)
                Cursor.Visible = Library.ShowCustomCursor

                if Library.Unloaded == true or not (Library.Toggled and ScreenGui and ScreenGui.Parent) then
                    RestoreMouseIcon()
                end
            end)
        elseif not Library.Toggled then
            RestoreMouseIcon()
            TooltipLabel.Visible = false

            CloseMenus()
        end
    end

    function Library:Toggle(Value: boolean?)
        return Window:Toggle(Value)
    end

    if WindowInfo.EnableSidebarResize then
        local Threshold = (WindowInfo.MinSidebarWidth + WindowInfo.SidebarCompactWidth) * WindowInfo.SidebarCollapseThreshold
        local StartPos, StartWidth
        local Dragging = false
        local Changed

        local SidebarGrabber = New("TextButton", {
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0.5, 0),
            Size = UDim2.new(0, 8, 1, 0),
            Text = "",
            Parent = DividerLine,
        })
        SidebarGrabber.MouseEnter:Connect(function()
            TweenService:Create(DividerLine, Library.TweenInfo, {
                BackgroundColor3 = Library:GetLighterColor(Library.Scheme.OutlineColor),
            }):Play()
        end)
        SidebarGrabber.MouseLeave:Connect(function()
            if Dragging then
                return
            end
            TweenService:Create(DividerLine, Library.TweenInfo, {
                BackgroundColor3 = Library.Scheme.OutlineColor,
            }):Play()
        end)

        SidebarGrabber.InputBegan:Connect(function(Input: InputObject)
            if not IsClickInput(Input) then
                return
            end

            Library.CantDragForced = true

            StartPos = Input.Position
            StartWidth = Window:GetSidebarWidth()
            Dragging = true

            Changed = Input.Changed:Connect(function()
                if Input.UserInputState ~= Enum.UserInputState.End then
                    return
                end

                Library.CantDragForced = false
                TweenService:Create(DividerLine, Library.TweenInfo, {
                    BackgroundColor3 = Library.Scheme.OutlineColor,
                }):Play()

                Dragging = false
                if Changed and Changed.Connected then
                    Changed:Disconnect()
                    Changed = nil
                end
            end)
        end)

        Library:GiveSignal(UserInputService.InputChanged:Connect(function(Input: InputObject)
            if not Library.Toggled or not (ScreenGui and ScreenGui.Parent) then
                Dragging = false
                if Changed and Changed.Connected then
                    Changed:Disconnect()
                    Changed = nil
                end

                return
            end

            if Dragging and IsHoverInput(Input) then
                local Delta = Input.Position - StartPos
                local Width = StartWidth + Delta.X

                if WindowInfo.DisableCompactingSnap then
                    Window:SetSidebarWidth(Width)
                    return
                end

                if Width > Threshold then
                    Window:SetSidebarWidth(math.max(Width, WindowInfo.MinSidebarWidth))
                else
                    Window:SetSidebarWidth(WindowInfo.SidebarCompactWidth)
                end
            end
        end))
    end

    Window:SetAlwaysOnTop(WindowInfo.AlwaysOnTop)
    if WindowInfo.EnableCompacting and WindowInfo.SidebarCompacted then
        Window:SetSidebarWidth(WindowInfo.SidebarCompactWidth)
    end
    if WindowInfo.AutoShow and not Library.ActiveLoading then
        task.spawn(Library.Toggle)
    end

    if Library.IsMobile then
        local ToggleButton = Library:AddDraggableButton("Toggle", function()
            Library:Toggle()
        end, true)

        local LockButton = Library:AddDraggableButton("Lock", function(self)
            Library.CantDragForced = not Library.CantDragForced
            self:SetText(Library.CantDragForced and "Unlock" or "Lock")
        end, true)

        if WindowInfo.MobileButtonsSide == "Right" then
            ToggleButton.Button.AnchorPoint = Vector2.new(1, 0)
            ToggleButton.Button.Position = UDim2.new(1, -6, 0, 6)

            LockButton.Button.AnchorPoint = Vector2.new(1, 0)
            LockButton.Button.Position = UDim2.new(1, -(ToggleButton.Button.Size.X.Offset + 12), 0, 6)
        else
            ToggleButton.Button.AnchorPoint = Vector2.new(0, 0)
            ToggleButton.Button.Position = UDim2.fromOffset(6, 6)

            LockButton.Button.AnchorPoint = Vector2.new(0, 0)
            LockButton.Button.Position = UDim2.fromOffset(ToggleButton.Button.Size.X.Offset + 12, 6)
        end

        if WindowInfo.ShowMobileButtons == false then
            ToggleButton.Button.Visible = false
            LockButton.Button.Visible = false
        end
    end

    --// Execution \\--
    Library:GiveSignal(SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        Library:UpdateSearch(SearchBox.Text)
    end))

    Library:GiveSignal(UserInputService.InputBegan:Connect(function(Input: InputObject)
        if Library.Unloaded then
            return
        end

        if Input.KeyCode == Enum.KeyCode.Escape then
            -- Releasing focus from a text input takes priority and never toggles the window --
            local FocusedBox = UserInputService:GetFocusedTextBox()
            if FocusedBox then
                FocusedBox:ReleaseFocus()
                return
            end

            -- Dismiss the topmost dialog before closing any open menu --
            if Library.ActiveDialog and Library.ActiveDialog.OutsideClickDismiss ~= false then
                Library.ActiveDialog:Dismiss()
                return
            end

            if CurrentMenu then
                CurrentMenu:Close()
                return
            end

            return
        end

        if UserInputService:GetFocusedTextBox() then
            return
        end

        if Input.KeyCode == Library.ToggleKeybind then
            Library:Toggle()
        end
    end))

    Library:GiveSignal(UserInputService.WindowFocused:Connect(function()
        Library.IsRobloxFocused = true
    end))
    Library:GiveSignal(UserInputService.WindowFocusReleased:Connect(function()
        Library.IsRobloxFocused = false
    end))

    Window.MainFrame = MainFrame
    Library.Window = Window

    return Window
end

function Library:CreateLoading(LoadingInfo)
    if Library.ActiveLoading then
        return Library.ActiveLoading
    end

    LoadingInfo = Library:Validate(LoadingInfo, Templates.Loading)

    local Loading = {
        CurrentStep = LoadingInfo.CurrentStep,
        TotalSteps = LoadingInfo.TotalSteps,

        ShowSidebar = LoadingInfo.ShowSidebar,
        AutoResizeHeight = LoadingInfo.AutoResizeHeight,
        AlwaysOnTop = LoadingInfo.AlwaysOnTop,

        IsError = false,
        Destroyed = false,

        WindowWidth = LoadingInfo.WindowWidth,
        WindowHeight = LoadingInfo.WindowHeight,
        BaseWindowHeight = LoadingInfo.WindowHeight,
        WindowErrorHeight = LoadingInfo.WindowHeight,

        ContentWidth = LoadingInfo.ContentWidth,
        SidebarWidth = LoadingInfo.SidebarWidth,
    }

    --// ScreenGui \\--
    local ScreenGui = New("ScreenGui", {
        Name = "ObsidianLoading",
        DisplayOrder = 999,
        ResetOnSpawn = false
    })
    ParentUI(ScreenGui)
    Loading.ScreenGui = ScreenGui
    SetAlwaysOnTop(ScreenGui, LoadingInfo.AlwaysOnTop)

    ScreenGui.DescendantRemoving:Connect(function(Instance)
        task.defer(function()
            if Instance.Parent and Instance:IsDescendantOf(ScreenGui) then
                return
            end

            Library:RemoveFromRegistry(Instance)
        end)
    end)

    --// Main Frame \\--
    local MainFrame = New("TextButton", {
        Name = "Main",
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = function()
            return Library:GetBetterColor(Library.Scheme.BackgroundColor, -1)
        end,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(Loading.ShowSidebar and (Loading.ContentWidth + Loading.SidebarWidth) or Loading.WindowWidth, Loading.WindowHeight),
        ClipsDescendants = true,
        Text = "",
        AutoButtonColor = false,
        Parent = ScreenGui,
    })
    Library:AddOutline(MainFrame)
    table.insert(Library.Corners, New("UICorner", { CornerRadius = UDim.new(0, Library.CornerRadius), Parent = MainFrame }))

    local MainScale = New("UIScale", {
        Scale = Library.IsMobile and 0.8 or 1,
        Parent = MainFrame
    })
    table.insert(Library.Scales, MainScale)
    Library.ScalesOffset[MainScale] = Library.IsMobile and 0.2 or 0

    --// Layout Containers \\--
    local Container = New("Frame", {
        Name = "Content",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, Loading.ContentWidth, 1, 0),
        Parent = MainFrame,
    })

    local SideBar = New("Frame", {
        Name = "SideBar",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(Loading.ContentWidth, 0),
        Size = UDim2.new(0, Loading.ShowSidebar and Loading.SidebarWidth or 0, 1, 0),
        ClipsDescendants = true,
        Visible = Loading.ShowSidebar,
        Parent = MainFrame,
    })
    local SidebarCorner = New("UICorner", { CornerRadius = UDim.new(0, Library.CornerRadius), Parent = SideBar })
    table.insert(Library.Corners, SidebarCorner)

    Library:AddOutline(SideBar)

    local SidebarDivider = New("Frame", {
        BackgroundColor3 = "OutlineColor",
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, 1, 1, 0),
        Visible = Loading.ShowSidebar,
        Parent = SideBar,
    })

    --// Top Bar \\--
    local TopBar = New("Frame", {
        Name = "TopBar",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 48),
        ZIndex = 2,
        Parent = Container,
    })
    Library:MakeDraggable(MainFrame, TopBar, true, true)

    local TitleHolder = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Parent = TopBar,
    })
    New("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 6),
        Parent = TitleHolder,
    })
    New("UIPadding", {
        PaddingLeft = UDim.new(0, 12),
        Parent = TitleHolder,
    })

    if LoadingInfo.Icon then
        Library:CreateIcon(Library:GetCustomIcon(LoadingInfo.Icon), {
            Size = LoadingInfo.IconSize,
            Parent = TitleHolder,
        })
    else
        New("TextLabel", {
            BackgroundTransparency = 1,
            Size = LoadingInfo.IconSize,
            Text = LoadingInfo.Title:sub(1, 1),
            TextScaled = true,
            Visible = false,
            Parent = TitleHolder,
        })
    end

    local LoadingIconWidth = LoadingInfo.Icon and (LoadingInfo.IconSize.X.Offset + 6) or 0
    local LoadingMaxWidth = math.max(0, (TitleHolder.AbsoluteSize.X / Library.DPIScale) - LoadingIconWidth - 12)
    local LoadingTitleWidth = math.min(
        Library:GetTextBounds(LoadingInfo.Title, Library.Scheme.Font, 20),
        LoadingMaxWidth
    )
    local _WindowTitle = New("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, LoadingTitleWidth, 1, 0),
        Text = LoadingInfo.Title,
        TextSize = 20,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Parent = TitleHolder,
    })

    Library:MakeLine(Container, {
        Position = UDim2.fromOffset(0, 48),
        Size = UDim2.new(1, 0, 0, 1),
    })

    --// Loading Content Elements \\--
    local InnerContent = New("Frame", {
        Name = "InnerContent",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 49),
        Size = UDim2.new(1, 0, 1, -49),
        Parent = Container,
    })

    New("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 12),
        Parent = InnerContent,
    })

    local IconHolder = New("Frame", {
        Name = "IconHolder",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(64, 64),
        Parent = InnerContent,
    })

    local LoadingIcon = Library:CreateIcon(Library:GetCustomIcon(LoadingInfo.LoadingIcon), {
        Name = "LoaderIcon",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        ImageColor3 = LoadingInfo.LoadingIconColor or ((LoadingInfo.LoadingIcon == Templates.Loading.LoadingIcon) and "AccentColor" or "WhiteColor"),
        Parent = IconHolder,
    })

    local RotationTween
    if LoadingInfo.LoadingIconTweenTime > 0 then
        RotationTween = TweenService:Create(
            LoadingIcon,
            TweenInfo.new(LoadingInfo.LoadingIconTweenTime, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
            { Rotation = 360 }
        )
        RotationTween:Play()
    end

    local MessageLabel = New("TextLabel", {
        BackgroundTransparency = 1,
        AutomaticSize = Loading.AutoResizeHeight and Enum.AutomaticSize.Y or Enum.AutomaticSize.XY,
        Size = Loading.AutoResizeHeight and UDim2.new(1, -60, 0, 0) or UDim2.fromOffset(0, 0),
        Text = "",
        TextSize = 18,
        TextWrapped = Loading.AutoResizeHeight,
        Parent = InnerContent,
    })

    local DescriptionLabel = New("TextLabel", {
        BackgroundTransparency = 1,
        AutomaticSize = Loading.AutoResizeHeight and Enum.AutomaticSize.Y or Enum.AutomaticSize.XY,
        Size = Loading.AutoResizeHeight and UDim2.new(1, -60, 0, 0) or UDim2.fromOffset(0, 0),
        Text = "",
        TextSize = 14,
        TextTransparency = 0.5,
        TextWrapped = Loading.AutoResizeHeight,
        Parent = InnerContent,
    })

    --// Progress Bar \\--
    local SliderBar = New("Frame", {
        BackgroundColor3 = "MainColor",
        Size = UDim2.new(0.7, 0, 0, 15),
        Parent = InnerContent,
    })
    Library:AddOutline(SliderBar)
    table.insert(Library.Corners, New("UICorner", { CornerRadius = UDim.new(0, Library.CornerRadius / 2), Parent = SliderBar }))

    local SliderFill = New("Frame", {
        BackgroundColor3 = "AccentColor",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0, 1),
        Parent = SliderBar,
    })
    table.insert(Library.Corners, New("UICorner", { CornerRadius = UDim.new(0, Library.CornerRadius / 2), Parent = SliderFill }))

    local ProgressLabel = New("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Text = "",
        TextSize = 14,
        ZIndex = 2,
        Parent = SliderBar,
    })
    New("UIStroke", {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
        Color = GetTextStrokeColor,
        LineJoinMode = Enum.LineJoinMode.Miter,
        Parent = ProgressLabel,
    })

    --// Sidebar Object \\--
    local SidebarScrolling = New("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Size = UDim2.fromScale(1, 1),
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = "OutlineColor",
        Parent = SideBar,
    })
    local SidebarList = New("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = SidebarScrolling,
    })
    New("UIPadding", {
        PaddingBottom = UDim.new(0, 12),
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12),
        PaddingTop = UDim.new(0, 12),
        Parent = SidebarScrolling,
    })

    local SidebarObject = {
        Elements = {},
        DependencyBoxes = {},
        Tabboxes = {},

        BoxHolder = SidebarScrolling,
        Container = SidebarScrolling,

        Resize = function(self)
            SidebarScrolling.CanvasSize = UDim2.fromOffset(0, SidebarList.AbsoluteContentSize.Y + 24)
        end,
        Tab = {
            Elements = {},
            DependencyBoxes = {},
            DependencyGroupboxes = {},
            Tabboxes = {},
        },
    }

    SidebarList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        SidebarObject:Resize()
    end)

    setmetatable(SidebarObject, BaseGroupbox)
    Loading.Sidebar = SidebarObject

    --// Error Frame \\--
    local ErrorFrame = New("Frame", {
        Name = "Error",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 49),
        Size = UDim2.new(1, 0, 1, -49),
        ClipsDescendants = true,
        Visible = false,
        Parent = Container,
    })

    local _ErrorTitle = New("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(15, 15),
        Size = UDim2.new(1, -30, 0, 18),
        Text = "Error",
        TextColor3 = "RedColor",
        TextSize = 18,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = ErrorFrame,
    })

    local ErrorLabel = New("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(15, 39),
        Size = UDim2.new(1, -30, 1, -90),
        Text = "Error Message",
        TextSize = 14,
        TextTransparency = 0.2,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        Parent = ErrorFrame,
    })

    local ErrorButtonsDivider = New("Frame", {
        BackgroundColor3 = "OutlineColor",
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 1, -48),
        Size = UDim2.new(1, -30, 0, 1),
        Visible = false,
        Parent = ErrorFrame,
    })

    local ErrorButtonsHolder = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 1),
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 42),
        Visible = false,
        Parent = ErrorFrame,
    })
    New("UIListLayout", {
        Padding = UDim.new(0, 8),
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = ErrorButtonsHolder,
    })
    New("UIPadding", {
        PaddingTop = UDim.new(0, 5),
        PaddingBottom = UDim.new(0, 15),
        PaddingRight = UDim.new(0, 15),
        Parent = ErrorButtonsHolder,
    })

    function Loading:UpdateLayout()
        if Loading.IsError then
            Loading:RecalculateErrorHeight()
        end

        local ShowSidebar = Loading.ShowSidebar
        local FinalWidth = ShowSidebar and (Loading.ContentWidth + Loading.SidebarWidth) or Loading.WindowWidth
        local FinalHeight = Loading.IsError and Loading.WindowErrorHeight or Loading.WindowHeight

        if ShowSidebar then
            SideBar.Visible = true
            SidebarDivider.Visible = true
        end

        TweenService:Create(MainFrame, Library.TweenInfo, { Size = UDim2.fromOffset(FinalWidth, FinalHeight) }):Play()
        TweenService:Create(SideBar, Library.TweenInfo, { Position = UDim2.fromOffset(Loading.ContentWidth, 0), Size = UDim2.new(0, ShowSidebar and Loading.SidebarWidth or 0, 1, 0) }):Play()
        TweenService:Create(Container, Library.TweenInfo, { Size = UDim2.new(0, ShowSidebar and Loading.ContentWidth or Loading.WindowWidth, 1, 0) }):Play()

        if not ShowSidebar then
            task.delay(Library.TweenInfo.Time, function()
                if not Loading.ShowSidebar then
                    SideBar.Visible = false
                    SidebarDivider.Visible = false
                end
            end)
        end
    end

    --// Content Page \\--
    function Loading:RecalculateLoadingHeight()
        if not Loading.AutoResizeHeight then
            return
        end

        local RequiredHeight =
              49 -- TopBar
            + 48 -- Padding
            + InnerContent.UIListLayout.AbsoluteContentSize.Y

        Loading.WindowHeight = math.max(Loading.BaseWindowHeight, RequiredHeight)
    end

    function Loading:SetMessage(Text)
        MessageLabel.Text = Text

        if Loading.AutoResizeHeight then
            Loading:RecalculateLoadingHeight()
            Loading:UpdateLayout()
        end
    end

    function Loading:SetDescription(Text)
        DescriptionLabel.Text = Text

        if Loading.AutoResizeHeight then
            Loading:RecalculateLoadingHeight()
            Loading:UpdateLayout()
        end
    end

    function Loading:SetLoadingIcon(Icon)
        local IconData = Library:GetCustomIcon(Icon)
        assert(IconData, "Image must be a valid Roblox asset or a valid URL or a valid lucide icon.")

        local Replacement = Library:ApplyIcon(LoadingIcon, IconData)
        if Replacement ~= LoadingIcon then
            LoadingIcon = Replacement
            Loading:SetLoadingIconTweenTime(LoadingInfo.LoadingIconTweenTime)
        end
    end

    function Loading:SetLoadingIconTweenTime(TweenTime)
        LoadingInfo.LoadingIconTweenTime = TweenTime

        if RotationTween then
            StopTween(RotationTween, true)
            RotationTween = nil
        end

        if TweenTime > 0 then
            RotationTween = TweenService:Create(
                LoadingIcon,
                TweenInfo.new(TweenTime, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
                { Rotation = 360 }
            )
            RotationTween:Play()
        else
            LoadingIcon.Rotation = 0
        end
    end

    function Loading:SetLoadingIconColor(Color)
        SetIconProperties(LoadingIcon, { ImageColor3 = Color })
    end

    function Loading:SetCurrentStep(Step)
        Loading.CurrentStep = math.clamp(Step, 0, Loading.TotalSteps)

        local Progress = Loading.CurrentStep / Loading.TotalSteps
        TweenService:Create(SliderFill, Library.TweenInfo, { Size = UDim2.fromScale(Progress, 1) }):Play()

        ProgressLabel.Text = string.format("%d/%d", Loading.CurrentStep, Loading.TotalSteps)
    end

    function Loading:SetTotalSteps(Steps)
        Loading.TotalSteps = Steps
        Loading:SetCurrentStep(Loading.CurrentStep)
    end

    --// Size \\--
    function Loading:SetWindowHeight(Height)
        Loading.WindowHeight = Height
        Loading:UpdateLayout()
    end

    function Loading:SetWindowWidth(Width)
        Loading.WindowWidth = Width
        Loading:UpdateLayout()
    end

    function Loading:SetContentWidth(Width)
        Loading.ContentWidth = Width
        Loading:UpdateLayout()
    end

    function Loading:SetSidebarWidth(Width)
        Loading.SidebarWidth = Width
        Loading:UpdateLayout()
    end

    --// Sidebar \\--
    function Loading:ShowSidebarPage(Bool)
        Loading.ShowSidebar = Bool
        Loading:UpdateLayout()
    end

    --// Error Page \\--
    function Loading:ShowErrorPage(Enabled)
        Loading.IsError = Enabled
        InnerContent.Visible = not Enabled
        ErrorFrame.Visible = Enabled

        if Loading.ShowSidebar then
            Loading:ShowSidebarPage(not Enabled)
        else
            Loading:UpdateLayout()
        end
    end

    function Loading:RecalculateErrorHeight()
        local TargetWidth = (Loading.ShowSidebar and Loading.ContentWidth or Loading.WindowWidth) - 30
        local _, ErrorY = Library:GetTextBounds(ErrorLabel.Text, Library.Scheme.Font, 14, TargetWidth)

        ErrorLabel.Size = UDim2.new(1, -30, 0, ErrorY)

        local HasButtons = ErrorButtonsHolder.Visible
        local RequiredHeight =
              49                        -- TopBar
            + 15                        -- Padding Top
            + 18                        -- Title Height
            + 6                         -- Padding between Title and Label
            + ErrorY                    -- Label Height
            + 15                        -- Padding between Label and Buttons
            + (HasButtons and 48 or 0)  -- Buttons Area

        Loading.WindowErrorHeight = RequiredHeight -- math.max(Loading.WindowHeight, RequiredHeight)
    end

    function Loading:SetErrorMessage(Text)
        ErrorLabel.Text = Text
        Loading:UpdateLayout()
    end

    function Loading:SetErrorButtons(Buttons)
        assert(typeof(Buttons) == "table", "Buttons must be a table")

        for _, button in ErrorButtonsHolder:GetChildren() do
            if button:IsA("Frame") then
                button:Destroy()
            end
        end

        local HasButtons = GetTableSize(Buttons) > 0
        ErrorButtonsHolder.Visible = HasButtons
        ErrorButtonsDivider.Visible = HasButtons

        for Idx, ButtonInfo in Buttons do
            local ButtonContainer = New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(0, 26),
                Parent = ErrorButtonsHolder,
            })

            local BtnColor = "MainColor"
            local BtnOutline = "OutlineColor"
            local Variant = ButtonInfo.Variant or "Primary"

            if Variant == "Primary" then
                BtnColor = "FontColor"
                BtnOutline = "FontColor"
            elseif Variant == "Secondary" then
                BtnColor = "MainColor"
                BtnOutline = "OutlineColor"
            elseif Variant == "Destructive" then
                BtnColor = "DestructiveColor"
                BtnOutline = "DestructiveColor"
            elseif Variant == "Ghost" then
                BtnColor = "BackgroundColor"
                BtnOutline = "BackgroundColor"
            end

            local TextBtn = New("TextButton", {
                BackgroundColor3 = BtnColor,
                BorderColor3 = BtnOutline,
                Size = UDim2.fromOffset(0, 26),
                Text = "",
                AutoButtonColor = false,
                Parent = ButtonContainer,
            })
            Library:AddOutline(TextBtn)
            table.insert(
                Library.Corners,
                New("UICorner", {
                    CornerRadius = UDim.new(0, Library.CornerRadius),
                    Parent = TextBtn
                })
            )

            New("UIPadding", {
                PaddingLeft = UDim.new(0, 15),
                PaddingRight = UDim.new(0, 15),
                Parent = TextBtn,
            })

            local TextColor = Library.Scheme.FontColor
            if Variant == "Primary" then
                TextColor = Library.Scheme.BackgroundColor
            elseif Variant == "Destructive" then
                TextColor = Color3.new(1, 1, 1)
            end

            local BtnLabel = New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = ButtonInfo.Title or Idx,
                TextColor3 = TextColor,
                TextSize = 14,
                Parent = TextBtn,
            })

            local LabelX, _ = Library:GetTextBounds(BtnLabel.Text, Library.Scheme.Font, 14, 250)
            ButtonContainer.Size = UDim2.fromOffset(LabelX + 30, 26)
            TextBtn.Size = UDim2.fromOffset(LabelX + 30, 26)

            local ActiveColor = typeof(BtnColor) == "Color3" and BtnColor or Library.Scheme[BtnColor]
            local HoverColor = Variant == "Ghost" and Library.Scheme.MainColor or Library:GetBetterColor(ActiveColor, 10)

            TextBtn.MouseEnter:Connect(function()
                TweenService:Create(TextBtn, Library.TweenInfo, {
                    BackgroundColor3 = HoverColor
                }):Play()
            end)
            TextBtn.MouseLeave:Connect(function()
                TweenService:Create(TextBtn, Library.TweenInfo, {
                    BackgroundColor3 = ActiveColor
                }):Play()
            end)

            TextBtn.MouseButton1Click:Connect(function()
                if ButtonInfo.Callback then
                    ButtonInfo.Callback(Loading)
                end
            end)
        end

        Loading:UpdateLayout()
    end

    --// Destroy/Continue \\--
    function Loading:Destroy()
        if RotationTween then
            StopTween(RotationTween, true)
            RotationTween = nil
        end

        ScreenGui:Destroy()
        Loading.Destroyed = true
        Library.ActiveLoading = nil

        if Library.Toggle and Library.Toggled == false and Library.Unloaded ~= true then
            Library:Toggle(true)
        end
    end

    Loading.Continue = Loading.Destroy;

    if Library.Toggle and Library.Toggled and Library.Unloaded ~= true then
        Library:Toggle(false)
    end

    Loading:SetCurrentStep(Loading.CurrentStep)

    Library.ActiveLoading = Loading
    return Loading
end

local function OnPlayerChange()
    if Library.Unloaded then
        return
    end

    local PlayerList, ExcludedPlayerList = GetPlayers(), GetPlayers(true)
    for _, Dropdown in Options do
        if Dropdown.Type == "Dropdown" and Dropdown.SpecialType == "Player" then
            Dropdown:SetValues(Dropdown.ExcludeLocalPlayer and ExcludedPlayerList or PlayerList)
        end
    end
end

local function OnTeamChange()
    if Library.Unloaded then
        return
    end

    local TeamList = GetTeams()
    for _, Dropdown in Options do
        if Dropdown.Type == "Dropdown" and Dropdown.SpecialType == "Team" then
            Dropdown:SetValues(TeamList)
        end
    end
end

Library:GiveSignal(Players.PlayerAdded:Connect(OnPlayerChange))
Library:GiveSignal(Players.PlayerRemoving:Connect(OnPlayerChange))

Library:GiveSignal(Teams.ChildAdded:Connect(OnTeamChange))
Library:GiveSignal(Teams.ChildRemoved:Connect(OnTeamChange))

function Library:Unload()
    if Library.Unloaded then return end
    Library.Unloaded = true
    Library.SliderInputEpoch = (Library.SliderInputEpoch or 0) + 1
    if Library.SliderScrollLocks then
        for Container, Lock in Library.SliderScrollLocks do
            Library.SliderScrollLocks[Container] = nil
            pcall(function() Container.ScrollingEnabled = Lock.Original end)
        end
    end

    --// Disconnect connections
    for Index = #Library.Signals, 1, -1 do
        local Connection = table.remove(Library.Signals, Index)

        if Connection and Connection.Connected then
            Connection:Disconnect()
        end
    end

    --// Run Unload Callbacks
    for _ = 1, #Library.UnloadSignals do
        local Callback = table.remove(Library.UnloadSignals, 1)

        if Callback then
            Library:SafeCallback(Callback)
        end
    end

    --// Destroy elements
    for _, Tab in table.clone(Library.Tabs) do
        if Tab and Tab.Destroy and not Tab.Destroyed then
            Library:SafeCallback(Tab.Destroy, Tab)
        end
    end

    for Index = #Tooltips, 1, -1 do
        local Tooltip = table.remove(Tooltips, Index)

        if Tooltip and Tooltip.Destroy then
            Library:SafeCallback(Tooltip.Destroy, Tooltip)
        end
    end

    if Library.ActiveLoading then
        Library.ActiveLoading:Destroy()
    end

    if Library.KeybindMenu then
        Library.KeybindMenu:Destroy()
    end

    if ScreenGui then
        ScreenGui:Destroy()
    end

    --// Clear tables
    table.clear(Library.Registry)

    table.clear(Options)
    table.clear(Toggles)
    table.clear(Buttons)
    table.clear(Labels)
    table.clear(Tooltips)

    table.clear(Library.Tabs)
    table.clear(Library.TabButtons)

    table.clear(Library.Scales)
    table.clear(Library.ScalesOffset)

    table.clear(Library.Corners)
    table.clear(Library.SpecificCorners)
    table.clear(Library.ContextMenus)

    table.clear(Library.Notifications)
    table.clear(Library.Dialogues)
    table.clear(Library.DraggableElements)
    table.clear(Library.KeybindToggles)
    table.clear(Library.DependencyBoxes)

    table.clear(ActiveTabTweens)

    Library.Toggle = function(...) end
    Library.ScreenGui = nil
    Library.Floats = nil
    Library.Overlay = nil
    Library.WindowContainer = nil
    Library.KeybindFrame = nil
    Library.KeybindContainer = nil
    Library.KeybindMenu = nil

    if getgenv().Library == Library then getgenv().Library = nil end
end

getgenv().Library = Library
return Library

end)()
local Adapter = (function()
local UserInputService = game:GetService("UserInputService")
-- Isolated Fluent-compatibility adapter prototype for pinned Obsidian.
-- Not integrated into the application; UI ownership remains with the caller.
local Adapter = {}
local function roundFluent(value, digits)
    if digits == 0 then return math.floor(value) end
    local text = tostring(value)
    local dot = string.find(text, '.', 1, true)
    return dot and tonumber(string.sub(text, 1, dot + digits)) or value
end
local function find(values, value)
    for _, item in ipairs(values or {}) do if item == value then return true end end
    return false
end
function Adapter.new(group, library)
    local self = { group = group, dead = false, owned = {} }
    local function fire(el)
        if self.dead then return end
        local ok = true
        if el.callback then
            local called, result = pcall(el.callback, el.Value)
            ok = ok and called and result ~= false
        end
        if el.changed then
            local called, result = pcall(el.changed, el.Value)
            ok = ok and called and result ~= false
        end
        return ok
    end
    local function add(kind, id, cfg)
        assert(not self.dead, 'group adapter is destroyed')
        local default = cfg.Default
        local values = cfg.Values or {}
        if kind == 'Toggle' then default = not not default end
        if kind == 'Slider' then default = roundFluent(math.clamp(default, cfg.Min, cfg.Max), cfg.Rounding) end
        if kind == 'Dropdown' then
            if cfg.Multi then
                local selected = {}
                if type(default) == 'table' then
                    for key, value in pairs(default) do
                        local choice = type(key) == 'number' and value or key
                        if (type(key) == 'number' or value == true) and find(values, choice) then selected[choice] = true end
                    end
                end
                default = selected
            else
                if type(default) == 'number' then default = values[default] end
                if default ~= nil and not find(values, default) then default = nil end
            end
        end
        if kind == 'Input' and default == nil then default = '' end
        local el = {Value = default, callback = cfg.Callback, kind = kind, Values = values, muted = false}
        local nativeDefault = default
        if kind == 'Dropdown' and cfg.Multi then
            nativeDefault = {}
            for _, choice in ipairs(values) do if default[choice] then table.insert(nativeDefault, choice) end end
        end
        local info = {Text = cfg.Title, Default = nativeDefault, Min = cfg.Min, Max = cfg.Max,
            Rounding = cfg.Rounding, Values = values, Multi = cfg.Multi, AllowNull = cfg.AllowNull,
            Placeholder = cfg.Placeholder, Numeric = cfg.Numeric, Finished = cfg.Finished,
            AllowEmpty = true, ClearTextOnFocus = false, AllowRightClickInput = false}
        local raw = assert(group['Add' .. kind](group, id, info), 'missing Obsidian element')
        el.raw = raw
        function el:OnChanged(fn)
            if self.owner.dead then return end
            self.changed = fn
            fn(self.Value) -- Fluent calls this synchronously, without SafeCallback.
        end
        function el:SetValue(v)
            if self.dead or self.owner.dead then return end
            if kind == 'Toggle' then v = not not v end
            if kind == 'Slider' then v = roundFluent(math.clamp(v, cfg.Min, cfg.Max), cfg.Rounding) end
            if kind == 'Dropdown' and cfg.Multi then
                local selected = {}
                if type(v) == 'table' then
                    for key, value in pairs(v) do
                        local choice = type(key) == 'number' and value or key
                        if (type(key) == 'number' or value == true) and find(self.Values, choice) then selected[choice] = true end
                    end
                end
                v = selected
            elseif kind == 'Dropdown' and v and not find(self.Values, v) then v = self.Value end
            self.Value = v
            self.muted = true
            raw:SetValue(v)
            self.muted = false
            fire(self)
        end
        function el:SetValues(v)
            assert(kind == 'Dropdown', 'SetValues only supported for dropdowns')
            self.Values = v or self.Values
            self.muted = true
            raw:SetValues(self.Values)
            raw.Value = self.Value
            if raw.RefreshPool then raw:RefreshPool() end
            if raw.Display then raw:Display() end
            self.muted = false
        end
        function el:SetTitle(v) if raw.SetText then raw:SetText(v) end end
        el.owner = self
        raw:OnChanged(function(v)
            if self.dead or el.muted then return end
            if kind == 'Slider' then
                v = roundFluent(math.clamp(v, cfg.Min, cfg.Max), cfg.Rounding)
                if raw.Value ~= v then
                    el.muted = true
                    raw:SetValue(v)
                    el.muted = false
                end
            end
            local previous = el.Value
            local noticeSerial = library and (library.AdapterNoticeSerial or 0) or 0
            el.Value = v
            local ok = fire(el)
            -- Only native interaction, not initialization or wrapper SetValue.
            -- Existing callbacks can supply their own success or error message.
            if ok and not self.dead and el.Value == v and library and not library.AdapterInitializing and (library.AdapterNoticeSerial or 0) == noticeSerial then
                local description
                if kind == 'Toggle' and v ~= previous then
                    description = v and 'On' or 'Off'
                elseif kind == 'Dropdown' and type(v) == 'string' then
                    description = 'Selected: ' .. v
                end
                if description then
                    pcall(function() library:Notify({Title=cfg.Title, Description=description, Time=1.5}) end)
                end
            end
        end)
        -- Fluent calls SetValue during toggle/slider construction; dropdown
        -- default assignment and input initialization do not call Callback.
        if kind == 'Toggle' or kind == 'Slider' then
            if el.callback then pcall(el.callback, el.Value) end
        end
        return el
    end
    for _, kind in ipairs({'Toggle', 'Slider', 'Dropdown', 'Input'}) do
        self['Add' .. kind] = function(_, id, cfg) return add(kind, id, cfg) end
    end
    function self:Notify(cfg)
        if self.dead or not library then return end
        library:Notify({Title = cfg.Title, Description = cfg.Content, Time = cfg.Duration})
    end
    function self:AddLabel(text)
        local raw=assert(group:AddLabel(text))
        return {SetText=function(_, value) if not self.dead then raw:SetText(value) end end}
    end
    function self:AddButton(cfg)
        assert(not self.dead, 'group adapter is destroyed')
        local raw = assert(group:AddButton({Text = cfg.Title, Func = function(...)
            if not self.dead and cfg.Callback then cfg.Callback(...) end
        end}))
        return {SetTitle = function(_, value) raw:SetText(value) end}
    end
    -- Abstract input session; bridge to Roblox events must be separately
    -- validated. It deliberately owns only its own three connections.
    function self:BindSliderInput(el, signals, bounds)
        local tracker = {connections = {}, active = nil, dead = false}
        local function update(x)
            local left, width = bounds()
            if type(x) ~= 'number' or width <= 0 then return end
            local alpha = math.clamp((x - left) / width, 0, 1)
            el:SetValue(el.raw.Min and (el.raw.Min + (el.raw.Max - el.raw.Min) * alpha)
                or (el.min + (el.max - el.min) * alpha))
        end
        -- Slider bounds retained in wrapper, independently of UI internals.
        table.insert(tracker.connections, signals.began:Connect(function(input)
            if not tracker.dead and not tracker.active and (input.kind == 'touch' or input.kind == 'mouse') then
                tracker.active = input
                update(input.x)
            end
        end))
        table.insert(tracker.connections, signals.changed:Connect(function(input)
            local a = tracker.active
            if not tracker.dead and a and (input == a or (a.kind == 'mouse' and input.kind == 'mouseMove')) then update(input.x) end
        end))
        table.insert(tracker.connections, signals.ended:Connect(function(input)
            if tracker.active == input then tracker.active = nil end
        end))
        function tracker:Cancel()
            self.active = nil
        end
        function tracker:Destroy()
            if self.dead then return end
            self.dead = true; self.active = nil
            for _, c in ipairs(self.connections) do c:Disconnect() end
            table.clear(self.connections)
        end
        table.insert(self.owned, tracker)
        return tracker
    end
    function self:Destroy()
        if self.dead then return end
        self.dead = true
        for _, resource in ipairs(self.owned) do resource:Destroy() end
        table.clear(self.owned)
    end
    -- Store logical slider bounds without relying on native Obsidian internals.
    local baseSlider = self.AddSlider
    function self:AddSlider(id, cfg)
        local result = baseSlider(self, id, cfg)
        result.min, result.max = cfg.Min, cfg.Max
        return result
    end
    return self
end
-- A Fluent tab hosts controls directly; Obsidian hosts them in groupboxes.
-- The caller owns library/window lifetime and must destroy this wrapper first.
function Adapter.wrapTab(tab, library)
    local mobile=library.IsMobile == true or (UserInputService.TouchEnabled and not UserInputService.MouseEnabled)
    tab.SingleColumn = mobile
    if tab.Sides and tab.Sides[1] then
        tab.Sides[1].ScrollBarThickness = 3
        tab.Sides[1].ScrollBarImageTransparency = 0.45
    end
    if tab.RefreshSides then tab:RefreshSides() end
    local wrapper = {tab = tab, library = library, groups = {}, active = nil, dead = false}
    function wrapper:AddSection(title, preferredSide)
        assert(not self.dead, 'tab adapter is destroyed')
        local index=#self.groups+1
        local side=mobile and 'Left' or (preferredSide or (index%2==1 and 'Left' or 'Right'))
        local group = assert(self.tab:AddGroupbox({Name = title, Side = side, PopOut = false, DisableCollapsing = true}))
        if group.BoxHolder then group.BoxHolder.LayoutOrder=index end
        local mapped = Adapter.new(group, self.library)
        table.insert(self.groups, mapped)
        self.active = mapped
        return mapped
    end
    local function active(self)
        assert(not self.dead, 'tab adapter is destroyed')
        if not self.active then self:AddSection('') end
        return self.active
    end
    for _, kind in ipairs({'Toggle', 'Slider', 'Dropdown', 'Input'}) do
        wrapper['Add' .. kind] = function(self, id, cfg)
            return active(self)['Add' .. kind](active(self), id, cfg)
        end
    end
    function wrapper:AddButton(cfg) return active(self):AddButton(cfg) end
    function wrapper:AddLabel(text) return active(self):AddLabel(text) end
    function wrapper:Destroy()
        if self.dead then return end
        self.dead = true
        for _, group in ipairs(self.groups) do group:Destroy() end
        table.clear(self.groups)
    end
    return wrapper
end
-- Window methods used by the existing UI; library still owns native teardown.
function Adapter.wrapWindow(window, library)
    local wrapper = {raw = window, library = library, tabs = {}, dead = false}
    setmetatable(wrapper, {__index = function(self, key)
        if key == 'Minimized' then return not self.library.Toggled end
        return nil
    end})
    function wrapper:AddTab(cfg)
        assert(not self.dead, 'window adapter is destroyed')
        local title = type(cfg) == 'table' and cfg.Title or cfg
        local icon = type(cfg) == 'table' and cfg.Icon or nil
        if icon == '' then icon = nil end
        local native = assert(self.raw:AddTab(title, icon))
        local tab = Adapter.wrapTab(native, self.library)
        table.insert(self.tabs, tab)
        return tab
    end
    function wrapper:Minimize()
        if not self.dead then self.library:Toggle() end
    end
    function wrapper:SelectTab(index)
        local tab = self.tabs[index]
        if not self.dead and tab then tab.tab:Show() end
    end
    function wrapper:Destroy()
        if self.dead then return end
        self.dead = true
        for _, tab in ipairs(self.tabs) do tab:Destroy() end
        table.clear(self.tabs)
    end
    return wrapper
end
-- Exact built-in palettes from pinned Obsidian ThemeManager (MIT).
local THEME_COLORS = {
    ['Default'] = {{15,15,15},{25,25,25},{125,85,255},{40,40,40},{255,255,255}},
    ['BBot'] = {{35,35,35},{30,30,30},{126,72,163},{20,20,20},{255,255,255}},
    ['Fatality'] = {{25,19,53},{30,24,66},{197,7,84},{60,53,93},{255,255,255}},
    ['Jester'] = {{28,28,28},{36,36,36},{219,68,103},{55,55,55},{255,255,255}},
    ['Mint'] = {{28,28,28},{36,36,36},{61,180,136},{55,55,55},{255,255,255}},
    ['Tokyo Night'] = {{22,22,31},{25,25,37},{103,89,179},{50,50,50},{255,255,255}},
    ['Ubuntu'] = {{50,50,50},{62,62,62},{226,88,30},{25,25,25},{255,255,255}},
    ['Quartz'] = {{29,27,38},{35,35,48},{66,110,135},{39,35,47},{255,255,255}},
    ['Nord'] = {{46,52,64},{59,66,82},{136,192,208},{76,86,106},{236,239,244}},
    ['Dracula'] = {{40,42,54},{68,71,90},{255,121,198},{98,114,164},{248,248,242}},
    ['Monokai'] = {{30,31,28},{39,40,34},{249,38,114},{73,72,62},{248,248,242}},
    ['Gruvbox'] = {{40,40,40},{60,56,54},{251,73,52},{80,73,69},{235,219,178}},
    ['Solarized'] = {{0,43,54},{7,54,66},{203,75,22},{88,110,117},{131,148,150}},
    ['Catppuccin'] = {{30,30,46},{48,45,65},{245,194,231},{87,82,104},{217,224,238}},
    ['One Dark'] = {{33,37,43},{40,44,52},{198,120,221},{92,99,112},{171,178,191}},
    ['Cyberpunk'] = {{26,26,46},{38,35,53},{0,255,159},{65,60,94},{249,249,249}},
    ['Oceanic Next'] = {{22,35,42},{27,43,52},{102,153,204},{52,61,70},{216,222,233}},
    ['Material'] = {{21,21,21},{33,33,33},{130,170,255},{66,66,66},{238,255,255}},
}
function Adapter.wrapLibrary(library)
    local facade = {native=library, GUI=library.ScreenGui, dead=false}
    function facade:SetTheme(name)
        local theme = assert(THEME_COLORS[name], 'unsupported saved theme')
        local keys = {'BackgroundColor','MainColor','AccentColor','OutlineColor','FontColor'}
        for i,key in ipairs(keys) do
            local color=theme[i]; self.native.Scheme[key]=Color3.fromRGB(color[1],color[2],color[3])
        end
        self.native.IsLightTheme=false
        self.native:UpdateColorsUsingRegistry()
        self.Theme=name
    end
    function facade:CreateWindow(cfg)
        assert(not self.dead, 'library adapter is destroyed')
        local window=assert(self.native:CreateWindow({Title=cfg.Title, Footer=cfg.Footer, Size=cfg.Size,
            ToggleKeybind=cfg.MinimizeKey, AutoShow=cfg.AutoShow ~= false, ShowCustomCursor=false, ShowMobileButtons=false}))
        self.window=Adapter.wrapWindow(window,self.native)
        self:SetTheme(cfg.Theme or 'Default')
        return self.window
    end
    function facade:Notify(cfg)
        if self.dead then return end
        self.native.AdapterNoticeSerial = (self.native.AdapterNoticeSerial or 0) + 1
        pcall(function() self.native:Notify({Title=cfg.Title,Description=cfg.Content,Time=cfg.Duration}) end)
    end
    function facade:CloseDropdowns()
        for _,menu in table.clone(self.native.ContextMenus) do
            if menu.Active then menu:Close() end
        end
    end
    function facade:Destroy()
        if self.dead then return end
        self.dead=true
        if self.window then self.window:Destroy() end
        self.native:Unload()
    end
    return facade
end
return Adapter

end)()
return {Library = Library, Adapter = Adapter}


]====]))()
    return F.Adapter.wrapLibrary(F.Library)
  end)
  if not zv or type(iv) ~= "table" then
    o = true
    e = false
    wv.stopStartupBackground()
    wv.reportStartupFailure("Fluent", zv and "invalid library result" or iv)
    return
  end
  wv.fluent = iv
  if iv.native then
    iv.native.AdapterInitializing = true
  end
  f.SilentAimStartupError = nil
  local uv = RaycastParams.new()
  uv.FilterType = Enum.RaycastFilterType.Exclude
  local hv, Lv = pcall(V.IsCollisionGroupRegistered, V, "Bullets")
  if hv and Lv then
    uv.CollisionGroup = "Bullets"
  end
  local yv = false
  local Cv, Uv, qv = nil, nil, nil
  local function Zv()
    local k = workspace.CurrentCamera
    local F = J.Character
    local d = workspace:FindFirstChild("ZY_Effects")
    if yv and (k == Cv and (F == Uv and d == qv)) then
      return
    end
    Cv, Uv, qv = k, F, d
    local B = {k}
    if F then
      table.insert(B, F)
    end
    if d then
      table.insert(B, d)
    end
    uv.FilterDescendantsInstances = B
    yv = true
  end
  local function Sv(k, F, d)
    local B = d and d.cfg
    local X = type(B) == "table" and ((B.Drawer == "MutantPod" or B.Name == "MutantPod"))
    if not a.WallCheck and not X then
      return true
    end
    Zv()
    local j = workspace:Raycast(k, F.Position - k, uv)
    if not j then
      return not X
    end
    if X then
      local k = wv.modules.zr
      if type(k) == "table" and type(k.identify) == "function" then
        local F, B = pcall(k.identify, j.Instance)
        return F and B == d
      end
    end
    local V = d.model or (d.body and d.body.model) or F.Parent
    return j.Instance == F or (V ~= nil and j.Instance:IsDescendantOf(V))
  end
  local function nv(k)
    if B.MouseBehavior == Enum.MouseBehavior.LockCenter or (B.TouchEnabled and not B.MouseEnabled) then
      local F = k.ViewportSize
      return Vector2.new(F.X / 2, F.Y / 2)
    end
    return B:GetMouseLocation()
  end
  local function Pv(k)
    local F = k and k.cfg
    if type(F) ~= "table" then
      return 2
    end
    if F.Boss == true or F.Drawer ~= nil then
      return 0
    end
    if F.Storm ~= nil or F.Leap ~= nil or F.Spit ~= nil or F.Lance ~= nil or F.Burst ~= nil then
      return 1
    end
    return 2
  end
  wv.zeroDamageBoss = function (k)
    local F = k and k.cfg
    local d = wv.modules.zr
    if type(F) ~= "table" or (F.Boss ~= true and F.Drawer == nil) then
      return false
    end
    local B = k.body and k.body.boss
    if type(B) == "table" and B.shield ~= nil then
      return true
    end
    if k.id == nil or type(d) ~= "table" then
      return false
    end
    if type(d.weak) == "function" then
      local F, B = pcall(d.weak, k.id, "Head")
      if F and (type(B) == "number" and B <= 0) then
        return true
      end
    end
    if type(d.vulnerability) == "function" then
      local F, B = pcall(d.vulnerability, k.id)
      if F and (type(B) == "number" and B <= 0) then
        return true
      end
    end
    return false
  end
  wv.aimPart = function (k)
    local F = k and (k.body and k.body.parts)
    if type(F) ~= "table" then
      return nil
    end
    local d = k.cfg
    local B = type(d) == "table" and ((d.Drawer == "MutantPod" or d.Name == "MutantPod"))
    local X
    if B then
      X = F.Torso
    else
      X = F.Head
    end
    if typeof(X) ~= "Instance" or not X:IsA("BasePart") or not X.Parent or not X:IsDescendantOf(workspace) then
      return nil
    end
    if B and X.CanQuery ~= true then
      return nil
    end
    return X
  end
  wv.validAimRecord = function (k)
    if type(k) ~= "table" or k.thrall == true then
      return false
    end
    if type(k.health) == "number" and k.health <= 0 then
      return false
    end
    local F = k.body and k.body.parts
    local d = wv.aimPart(k)
    if not d then
      return false
    end
    if typeof(k.position) == "Vector3" and ((d.Position - k.position)).Magnitude > 40 then
      return false
    end
    local B = F.Torso
    if typeof(B) == "Instance" and (B:IsA("BasePart") and (B.Parent and ((d.Position - B.Position)).Magnitude > 40)) then
      return false
    end
    return not wv.zeroDamageBoss(k)
  end
  local function Nv(k)
    table.clear(Q)
    local F = wv.modules.zr
    if type(F) ~= "table" or type(F.targets) ~= "function" then
      return nil
    end
    local d = F.targets(Q)
    local B = workspace.CurrentCamera
    if not B then
      return nil
    end
    local X = J.Character
    local j = X and X:FindFirstChild("HumanoidRootPart")
    local V = j and j.Position
    local w = X and X:FindFirstChild("Head")
    local s = B.CFrame
    local f = s.Position
    local M = s.LookVector
    local t = V ~= nil and ((f - V)).Magnitude > 2
    local z = k or (w and w.Position) or f
    local i = V or f
    local u = wv.farmTrigger == true
    local h = not u and (a.FOVEnabled and a.Mode == "Low Health")
    local L = not u and (a.FOVEnabled and a.BossPriority == true)
    local y = not u and (a.FOVEnabled and nv(B)) or nil
    local C = a.FOVRadius
    local U, q, Z, S = nil, nil, nil, nil
    for k, F in ipairs(d) do
      local d = wv.aimPart(F)
      if d and wv.validAimRecord(F) then
        local k = d.Position
        local X = true
        local j = ((k - i)).Magnitude
        if y then
          X = false
          if not t or ((k - V)):Dot(M) >= 0 then
            local F, d = B:WorldToViewportPoint(k)
            if d and F.Z > 0 then
              j = ((Vector2.new(F.X, F.Y) - y)).Magnitude
              X = j <= C
            end
          end
        end
        if u and j > 400 then
          X = false
        end
        if X then
          local k = tonumber(F.health) or math.huge
          local B = u and (((Pv(F) == 0 and 1) or (j <= 20 and 0 or 2))) or (L and Pv(F) or 0)
          local X
          if not U then
            X = true
          elseif u or L then
            X = B < S or (B == S and j < Z)
          elseif h then
            X = k < q or (k == q and j < Z)
          else
            X = j < Z
          end
          if X and Sv(z, d, F) then
            U, q, Z, S = F, k, j, B
          end
        end
      end
    end
    return U
  end
  local vv = {}
  local function ev(k)
    local F = workspace.CurrentCamera
    if not F then
      return false
    end
    local d = J.Character
    local B = d and d:FindFirstChild("HumanoidRootPart")
    local X = B and B.Position
    local j = d and d:FindFirstChild("Head")
    local V = (j and j.Position) or F.CFrame.Position
    local w = X or F.CFrame.Position
    if a.FOVEnabled or wv.farmTrigger == true then
      local F, d = pcall(Nv, V)
      if not F or not d then
        return false
      end
      if type(k) == "number" then
        local F = wv.aimPart(d)
        if not F or ((F.Position - w)).Magnitude > k then
          return false
        end
      end
      return true
    end
    table.clear(Q)
    local s = wv.modules.zr
    if type(s) ~= "table" or type(s.targets) ~= "function" then
      return false
    end
    local f, M = pcall(s.targets, Q)
    if not f then
      return false
    end
    local t = (type(M) == "table" and M) or Q
    table.clear(vv)
    local z = 0
    for F, d in ipairs(t) do
      local B = wv.aimPart(d)
      if B and wv.validAimRecord(d) then
        local F = ((B.Position - w)).Magnitude
        if type(k) ~= "number" or F <= k then
          z += 1
          vv[z] = {d = F; head = B; rec = d}
        end
      end
    end
    if z == 0 then
      return false
    end
    if z > 1 then
      table.sort(vv, function (k, F)
        return k.d < F.d
      end)
    end
    for k = 1, z, 1 do
      local F = vv[k]
      if Sv(V, F.head, F.rec) then
        return true
      end
    end
    return false
  end
  local function ov()
    return e and ((a.Enabled or wv.farmTrigger == true))
  end
  local bv, av = nil, 0
  local function rv(k, F)
    if not wv.validAimRecord(k) then
      return false
    end
    local d = wv.aimPart(k)
    if not d then
      return false
    end
    local B = wv.modules.zr
    if k.id ~= nil and (type(B) == "table" and type(B.find) == "function") then
      local F, d = pcall(B.find, k.id)
      if F and d ~= k then
        return false
      end
    end
    local X = k.cfg
    local j = type(X) == "table" and ((X.Drawer == "MutantPod" or X.Name == "MutantPod"))
    if F and ((a.WallCheck or j)) then
      return Sv(F, d, k)
    end
    return true
  end
  local function Qv(k)
    local F = os.clock()
    if (F - av) < .05 and rv(bv, k) then
      return bv
    end
    local d, B = pcall(Nv, k)
    if d then
      bv, av = B, F
      return B
    end
    return nil
  end
  local Gv = wv.modules.bullets and wv.modules.bullets.fire
  local Yv = nil
  local Iv = nil
  local mv = nil
  local function Hv()
    if Yv then
      return true
    end
    local k, F = pcall(wv.discoverWeaponController)
    if not k or type(F) ~= "table" or type(F.gesture) ~= "function" then
      return false
    end
    Yv = F.gesture
    Iv = F
    F.gesture = function (...)
      if fv.active then
        return
      end
      return Yv(...)
    end
    return true
  end
  local function Av()
    if Hv() or o then
      return
    end
    if mv then
      return
    end
    mv = task.spawn(function ()
      for k = 1, 20, 1 do
        task.wait(3)
        if o or Hv() then
          mv = nil
          return
        end
      end
      mv = nil
    end)
  end
  Av()
  sv = function (k)
    if not Gv or not ov() then
      return Gv and Gv(k) or nil
    end
    local F = k.origin or k.muzzle
    local d = Qv(F)
    if d then
      local B = wv.aimPart(d)
      if B and (B.Parent and F) then
        local d = B.Position - F
        if d.Magnitude > .01 then
          k.direction = d.Unit
          k.target = nil
          return Gv(k)
        end
      end
    end
    return Gv(k)
  end
  do
    local k = wv.modules.bullets
    if k and type(k.fire) == "function" then
      k.fire = sv
    end
  end
  local gv
  local Kv
  local Wv = false
  if Vv and (type(hookmetamethod) == "function" and (type(newcclosure) == "function" and type(getnamecallmethod) == "function")) then
    local k = pcall(function ()
      Kv = newcclosure(function (k, ...)
        if k ~= Vv or not ov() then
          return gv(k, ...)
        end
        if checkcaller and checkcaller() then
          return gv(k, ...)
        end
        local F = getnamecallmethod()
        if F == "FireServer" then
          local d = {...}
          local B = d[1]
          if typeof(B) == "table" and (typeof(B.o) == "Vector3" and typeof(B.d) == "Vector3") then
            local X = B.o
            local j = Qv(X)
            local V = wv.aimPart(j)
            if V and V.Parent then
              local j = V.Position - X
              if j.Magnitude > .01 then
                local X = j.Unit
                B.d = X
                if typeof(B.e) == "Vector3" then
                  B.e = V.Position
                end
                if type(B.p) == "table" then
                  for k = 1, #B.p, 1 do
                    B.p[k] = X
                  end
                end
                if setnamecallmethod then
                  setnamecallmethod(F)
                end
                return gv(k, table.unpack(d))
              end
            end
          end
          if setnamecallmethod then
            setnamecallmethod(F)
          end
          return gv(k, table.unpack(d))
        end
        return gv(k, ...)
      end)
      gv = hookmetamethod(game, "__namecall", Kv)
    end)
    Wv = k and gv ~= nil
  end
  if Vv and not Wv then
  end
  local function Ev(k)
    pcall(function ()
      local F = (syn and syn.protect_gui) or protect_gui
      if F then
        F(k)
      end
    end)
    local F = false
    if type(gethui) == "function" then
      F = pcall(function ()
        k.Parent = gethui()
      end) and k.Parent ~= nil
    end
    if not F then
      F = pcall(function ()
        k.Parent = game:GetService("CoreGui")
      end) and k.Parent ~= nil
    end
    if not F then
      k.Parent = J:WaitForChild("PlayerGui")
    end
    return k.Parent
  end
  local function cv()
    local k = Instance.new("ScreenGui")
    k.Name = X:GenerateGUID(false)
    k.ResetOnSpawn = false
    k.IgnoreGuiInset = true
    k.DisplayOrder = 999
    k.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local F = Instance.new("Frame")
    F.AnchorPoint = Vector2.new(.5, .5)
    F.BackgroundTransparency = 1
    F.BorderSizePixel = 0
    F.Visible = false
    F.Parent = k
    local d = Instance.new("UICorner")
    d.CornerRadius = UDim.new(1, 0)
    d.Parent = F
    local B = Instance.new("UIStroke")
    B.Thickness = 1
    B.Color = Color3.fromRGB(255, 255, 255)
    B.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    B.Parent = F
    local j = Ev(k)
    local V = {}
    local w = {}
    setmetatable(w, {__newindex = function (k, d, X)
      if V[d] == X then
        return
      end
      V[d] = X
      if d == "Visible" then
        F.Visible = X
      elseif d == "Position" then
        F.Position = UDim2.fromOffset(X.X, X.Y)
      elseif d == "Radius" then
        F.Size = UDim2.fromOffset(X * 2, X * 2)
      elseif d == "Color" then
        B.Color = X
      end
    end;
    __index = {Remove = function ()
      k:Destroy()
    end
    }})
    return w
  end
  local Tv = cv()
  local lv = Color3.fromRGB(255, 255, 255)
  local Rv = Color3.fromRGB(80, 220, 120)
  Tv.Visible = false
  Tv.Radius = a.FOVRadius
  Tv.Color = lv
  local Dv = false
  local xv = a.FOVRadius
  local OK = false
  G(d.RenderStepped, function ()
    local k = workspace.CurrentCamera
    if not k or not a.FOVVisible or not a.FOVEnabled then
      if Dv then
        Dv = false
        Tv.Visible = false
      end
      return
    end
    if not Dv then
      Dv = true
      Tv.Visible = true
    end
    Tv.Position = nv(k)
    local F = a.FOVRadius
    if F ~= xv then
      xv = F
      Tv.Radius = F
    end
    local d = a.Enabled
    if d ~= OK then
      OK = d
      Tv.Color = d and Rv or lv
    end
  end)
  local function pK(k)
    if k.UserInputType == Enum.UserInputType.Keyboard then
      if k.KeyCode ~= Enum.KeyCode.Unknown then
        return k.KeyCode.Name
      end
      return nil
    end
    if k.UserInputType == Enum.UserInputType.MouseButton1 or k.UserInputType == Enum.UserInputType.MouseButton2 or k.UserInputType == Enum.UserInputType.MouseButton3 then
      return k.UserInputType.Name
    end
    return nil
  end
  local kK = {}
  local FK = {}
  local dK = nil
  local BK = 0
  local XK = {ParticleEmitter = true, Trail = true; Beam = true; Fire = true; Smoke = true, Sparkles = true}
  local jK = {BloomEffect = true; BlurEffect = true, ColorCorrectionEffect = true, SunRaysEffect = true; DepthOfFieldEffect = true}
  local function VK()
    BK = BK + 1
    local k = BK
    task.delay(.4, function ()
      if k == BK and not o then
        dv()
      end
    end)
  end
  local function wK(k, F, d, B)
    local X = kK[k]
    if not X then
      X = setmetatable({}, {__mode = "k"})
      kK[k] = X
    end
    local j = X[F]
    if not j then
      j = {}
      X[F] = j
    end
    if j[d] == nil then
      local O, p = pcall(function ()
        return F[d]
      end)
      if not O or p == nil then
        return
      end
      j[d] = p
    end
    pcall(function ()
      F[d] = B
    end)
  end
  local function sK(k, F)
    if not FK[k] then
      FK[k] = {}
    end
    table.insert(FK[k], F)
    table.insert(r, F)
  end
  local function fK(k, F, d)
    local B, X = pcall(function ()
      return F:GetDescendants()
    end)
    if B and type(X) == "table" then
      for O, p in ipairs(X) do
        d(p)
      end
    end
    pcall(function ()
      sK(k, F.DescendantAdded:Connect(d))
    end)
  end
  local function JK(O)
    local p = kK[O]
    if p then
      for O, p in pairs(p) do
        for p, k in pairs(p) do
          pcall(function ()
            O[p] = k
          end)
        end
      end
    end
    kK[O] = nil
    for O, p in ipairs(FK[O] or {}) do
      pcall(function ()
        p:Disconnect()
      end)
    end
    FK[O] = nil
  end
  local function MK(k)
    local F, d = pcall(function ()
      return Enum.QualityLevel["Level" .. string.format("%02d", k)]
    end)
    return F and d or nil
  end
  local function tK()
    local k, F = pcall(function ()
      return (settings()).Rendering
    end)
    if not k or not F then
      return
    end
    if dK == nil then
      local k, d = pcall(function ()
        return F.QualityLevel
      end)
      if k and d then
        dK = d
      end
    end
    local d = MK(Fv.opt.qualityLevel)
    if d then
      pcall(function ()
        F.QualityLevel = d
      end)
    end
  end
  local function zK()
    if dK ~= nil then
      local k = dK
      dK = nil
      pcall(function ()
        (settings()).Rendering.QualityLevel = k
      end)
    end
  end
  local function iK(k)
    if k == "shadows" then
      wK(k, w, "GlobalShadows", false)
    elseif k == "postfx" then
      fK(k, w, function (F)
        if jK[F.ClassName] then
          wK(k, F, "Enabled", false)
        end
      end)
    elseif k == "effects" then
      fK(k, workspace, function (F)
        if XK[F.ClassName] then
          wK(k, F, "Enabled", false)
        end
      end)
    elseif k == "meshLow" then
      fK(k, workspace, function (F)
        if F:IsA("MeshPart") then
          wK(k, F, "RenderFidelity", Enum.RenderFidelity.Performance)
        end
      end)
    elseif k == "smoothPlastic" then
      fK(k, workspace, function (F)
        if F:IsA("BasePart") and not F:IsA("Terrain") then
          wK(k, F, "Material", Enum.Material.SmoothPlastic)
        end
      end)
    elseif k == "hideDecals" then
      fK(k, workspace, function (F)
        if F:IsA("Decal") or F:IsA("Texture") then
          wK(k, F, "Transparency", 1)
        end
      end)
    elseif k == "water" then
      local F = workspace.Terrain
      wK(k, F, "WaterWaveSize", 0)
      wK(k, F, "WaterWaveSpeed", 0)
      wK(k, F, "WaterReflectance", 0)
      wK(k, F, "Decoration", false)
    end
  end
  local function uK(k, F)
    if k == "quality" then
      zK()
      if F then
        tK()
      end
      return
    end
    JK(k)
    if F then
      iK(k)
    end
  end
  local function hK()
    for O, p in ipairs(U) do
      uK(p, false)
    end
  end
  local function LK(k, F, d)
    if wv.initializing then
      return
    end
    pcall(function ()
      iv:Notify({Title = d or "XGOD Hub"; Content = k, SubContent = ""; Duration = F or 2})
    end)
  end
  local yK = {}
  yK.toggles = {}
  do
    local k = "ZombieESP_" .. X:GenerateGUID(false)
    local F = 2
    local B = 1.5
    local j = 80
    local V = 40
    local w = Color3.fromRGB(255, 70, 70)
    local s = Color3.fromRGB(255, 170, 0)
    local f = Color3.fromRGB(70, 230, 90)
    local J = {{"Head"; 0, "Torso", 1}; {"Torso"; 1, "Torso"; - 1}, {"Torso"; 1; "Left Arm", 1}; {"Left Arm"; 1, "Left Arm", - 1}, {"Torso", 1, "Right Arm", 1}, {"Right Arm", 1, "Right Arm"; - 1}, {"Torso"; - 1, "Left Leg"; 1}; {"Left Leg", 1, "Left Leg"; - 1}, {"Torso"; - 1, "Right Leg", 1}; {"Right Leg"; 1; "Right Leg", - 1}}
    local M = nil
    local t = nil
    local z = {}
    local i = {}
    local u = {}
    local h = false
    local L = false
    local y = nil
    local function C(k)
      k = math.clamp(k or 0, 0, 1)
      local F = Color3.fromRGB(70, 230, 90)
      local d = Color3.fromRGB(255, 150, 40)
      local B = Color3.fromRGB(255, 50, 50)
      if k >= .8 then
        return F
      elseif k >= .5 then
        return F:Lerp(d, ((.8 - k)) / .3)
      elseif k >= .2 then
        return d:Lerp(B, ((.5 - k)) / .3)
      end
      return B
    end
    local function U(O, p)
      for O, k in ipairs(O) do
        if k == p then
          return O
        end
      end
      return 1
    end
    local function q(O)
    end
    local function n()
      local k = {lines = {}}
      local d = Instance.new("Frame")
      d.BackgroundTransparency = 1
      d.BorderSizePixel = 0
      d.Visible = false
      d.Parent = t
      local B = Instance.new("UIStroke")
      B.Thickness = F
      B.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
      B.Parent = d
      local X = Instance.new("TextLabel")
      X.BackgroundTransparency = 1
      X.AnchorPoint = Vector2.new(.5, 1)
      X.Size = UDim2.fromOffset(300, 16)
      X.Font = Enum.Font.GothamBold
      X.TextSize = 12
      X.TextColor3 = Color3.new(1, 1, 1)
      X.TextStrokeTransparency = .4
      X.Visible = false
      X.Parent = t
      local j = Instance.new("TextLabel")
      j.BackgroundTransparency = 1
      j.AnchorPoint = Vector2.new(.5, 0)
      j.Size = UDim2.fromOffset(160, 14)
      j.Font = Enum.Font.GothamBold
      j.TextSize = 12
      j.TextColor3 = f
      j.TextStrokeTransparency = .4
      j.Visible = false
      j.Parent = t
      local V = Instance.new("Frame")
      V.BackgroundColor3 = Color3.new(0, 0, 0)
      V.BackgroundTransparency = .4
      V.BorderSizePixel = 0
      V.Visible = false
      V.Parent = t
      local w = Instance.new("Frame")
      w.BorderSizePixel = 0
      w.Size = UDim2.new(1, 0, 1, 0)
      w.Parent = V
      k.box, k.stroke, k.label, k.hpLabel, k.hpBack, k.hpFill = d, B, X, j, V, w
      return k
    end
    local function P(k, F)
      local d = k.lines[F]
      if not d then
        d = Instance.new("Frame")
        d.AnchorPoint = Vector2.new(.5, .5)
        d.BorderSizePixel = 0
        d.Visible = false
        d.Parent = t
        k.lines[F] = d
      end
      return d
    end
    local function N(k, F, d, X, j, V)
      local w, s = X - F, j - d
      k.Size = UDim2.fromOffset(math.sqrt(w * w + s * s), B)
      k.Position = UDim2.fromOffset(((F + X)) / 2, ((d + j)) / 2)
      k.Rotation = math.deg(math.atan2(s, w))
      k.BackgroundColor3 = V
      k.Visible = true
    end
    local function v(k)
      if not k.hl then
        local F = Instance.new("Highlight")
        F.FillTransparency = .5
        F.OutlineTransparency = 0
        F.OutlineColor = Color3.new(1, 1, 1)
        F.Enabled = false
        F.Parent = t
        k.hl = F
      end
      return k.hl
    end
    local function e(k)
      k.box.Visible = false
      k.label.Visible = false
      k.hpLabel.Visible = false
      k.hpBack.Visible = false
      for k, F in ipairs(k.lines) do
        F.Visible = false
      end
      if k.hl then
        k.hl.Enabled = false
      end
    end
    local function o(k)
      pcall(function ()
        k.box:Destroy()
        k.label:Destroy()
        k.hpLabel:Destroy()
        k.hpBack:Destroy()
        for O, p in ipairs(k.lines) do
          p:Destroy()
        end
        if k.hl then
          k.hl:Destroy()
        end
      end)
    end
    local function b(k, F, d, B, X, j)
      local w = k.body
      local s = w and w.parts
      if type(s) ~= "table" then
        return "bad"
      end
      local f = s.Torso
      if typeof(f) ~= "Instance" or not f.Parent or typeof(k.position) ~= "Vector3" then
        return "bad"
      end
      if ((k.position - f.Position)).Magnitude > V then
        return "bad"
      end
      local J = ((f.Position - d)).Magnitude
      if J > j then
        return "far", 0, 0, 0, 0, J
      end
      local M, t, z, i = math.huge, math.huge, - math.huge, - math.huge
      local u = false
      for k, d in pairs(s) do
        if typeof(d) == "Instance" and (d:IsA("BasePart") and d.Parent) then
          local k = d.CFrame
          local B, X, j = d.Size.X * .5, d.Size.Y * .5, d.Size.Z * .5
          for d = - 1, 1, 2 do
            for V = - 1, 1, 2 do
              for w = - 1, 1, 2 do
                local s = F:WorldToViewportPoint(k * Vector3.new(d * B, V * X, w * j))
                if s.Z > 0 then
                  u = true
                  if s.X < M then
                    M = s.X
                  end
                  if s.X > z then
                    z = s.X
                  end
                  if s.Y < t then
                    t = s.Y
                  end
                  if s.Y > i then
                    i = s.Y
                  end
                end
              end
            end
          end
        end
      end
      if not u or z < 0 or i < 0 or M > B or t > X then
        return "behind", 0, 0, 0, 0, J
      end
      return "ok", M, t, z, i, J
    end
    local function a(k, F, d, B, X, j, V, f, M, t)
      local z = F.body
      local i = z.parts
      local u, h = V - X, f - j
      local L = F.cfg and F.cfg.Boss
      local y = L and s or w
      if d.box then
        k.box.Visible = true
        k.box.Position = UDim2.fromOffset(X, j)
        k.box.Size = UDim2.fromOffset(u, h)
        k.stroke.Color = y
      else
        k.box.Visible = false
      end
      local U = tonumber(F.health) or 1
      local q, Z
      if U <= 1 then
        q = math.clamp(U, 0, 1)
        Z = math.floor(q * 100 + .5) .. "%"
      else
        q = math.clamp(U / 100, 0, 1)
        Z = "HP " .. math.floor(U + .5)
      end
      if d.hpBar then
        k.hpBack.Visible = true
        k.hpBack.Position = UDim2.fromOffset(X - 6, j)
        k.hpBack.Size = UDim2.fromOffset(4, h)
        k.hpFill.Position = UDim2.new(0, 0, 1 - q, 0)
        k.hpFill.Size = UDim2.new(1, 0, q, 0)
        k.hpFill.BackgroundColor3 = C(q)
      else
        k.hpBack.Visible = false
      end
      if d.hpText then
        k.hpLabel.Text = Z
        k.hpLabel.Position = UDim2.fromOffset(((X + V)) / 2, f + 2)
        k.hpLabel.Visible = true
      else
        k.hpLabel.Visible = false
      end
      local S = {}
      if d.name then
        local k = (F.cfg and F.cfg.Name) or "Zombie"
        if type(F.tier) == "number" and F.tier > 1 then
          k = k .. (" T" .. F.tier)
        end
        table.insert(S, tostring(k))
      end
      if d.distance then
        table.insert(S, string.format("%dm", math.floor(M + .5)))
      end
      if #S > 0 then
        k.label.Text = table.concat(S, " | ")
        k.label.Position = UDim2.fromOffset(((X + V)) / 2, j - 2)
        k.label.Visible = true
      else
        k.label.Visible = false
      end
      local n = 0
      if d.skeleton then
        for F, d in ipairs(J) do
          local X, j = i[d[1]], i[d[3]]
          if typeof(X) == "Instance" and (typeof(j) == "Instance" and (X:IsA("BasePart") and j:IsA("BasePart"))) then
            local F = X.CFrame * Vector3.new(0, (d[2] * X.Size.Y) * .5, 0)
            local V = j.CFrame * Vector3.new(0, (d[4] * j.Size.Y) * .5, 0)
            local w = B:WorldToViewportPoint(F)
            local s = B:WorldToViewportPoint(V)
            if w.Z > 0 and s.Z > 0 then
              n = n + 1
              N(P(k, n), w.X, w.Y, s.X, s.Y, y)
            end
          end
        end
      end
      for F = n + 1, #k.lines, 1 do
        k.lines[F].Visible = false
      end
      if d.highlight then
        local d = v(k)
        local B = F.model
        if typeof(B) ~= "Instance" then
          B = z.model
        end
        d.Adornee = B
        d.FillColor = t
        d.Enabled = true
      elseif k.hl then
        k.hl.Enabled = false
      end
    end
    local function r()
      local k = Fv.visual.esp
      local F = workspace.CurrentCamera
      if not t or not F or not M then
        return
      end
      if not k.enabled then
        for O, p in pairs(z) do
          e(p)
        end
        return
      end
      table.clear(u)
      local d, B = pcall(M.targets, u)
      local X = u
      if d and type(B) == "table" then
        X = B
      elseif not d then
        q("ZR.targets: " .. tostring(B))
      end
      local V = F.CFrame.Position
      local w = F.ViewportSize
      local s, f = w.X, w.Y
      local J = k.maxDistance
      local h
      if k.highlightColor == "Rainbow" then
        h = Color3.fromHSV(((os.clock() * .25)) % 1, 1, 1)
      else
        h = Z(k.highlightColor)
      end
      table.clear(i)
      local L = 0
      for d = 1, #X, 1 do
        local B = X[d]
        i[B] = true
        local w, M, t, u, y, C = b(B, F, V, s, f, J)
        if w == "ok" and L >= j then
          w = "far"
        end
        if w == "ok" then
          L = L + 1
          local O = z[B]
          if not O then
            O = n()
            z[B] = O
          end
          a(O, B, k, F, M, t, u, y, C, h)
        else
          local O = z[B]
          if O then
            e(O)
          end
        end
      end
      for O, p in pairs(z) do
        if not i[O] then
          o(p)
          z[O] = nil
        end
      end
    end
    local function Q()
      local O, p = pcall(r)
      if not O then
        q(p)
      end
    end
    local function G()
      local F = pcall(function ()
        d:BindToRenderStep(k, Enum.RenderPriority.Last.Value, Q)
      end)
      if F then
        L = true
        return
      end
      y = d.RenderStepped:Connect(Q)
    end
    local function Y()
      if L then
        L = false
        pcall(function ()
          d:UnbindFromRenderStep(k)
        end)
      end
      if y then
        pcall(function ()
          y:Disconnect()
        end)
        y = nil
      end
    end
    function yK.Build(k, F, d)
      if h then
        return
      end
      h = true
      M = F
      t = Instance.new("ScreenGui")
      t.Name = X:GenerateGUID(false)
      t.ResetOnSpawn = false
      t.IgnoreGuiInset = true
      t.DisplayOrder = 900
      Ev(t)
      local function B(F, d, B)
        local X = k:AddToggle("ESP_" .. F, {Title = d, Default = Fv.visual.esp[F]})
        yK.toggles[F] = X
        X:OnChanged(function (k)
          if Fv.visual.esp[F] == k then
            return
          end
          Fv.visual.esp[F] = k
          VK()
          LK(k and "On" or "Off", 1.5, "ESP: " .. d)
        end)
      end
      k:AddSection("Zombie ESP")
      B("enabled", "ESP Enabled")
      if d then
        d(k)
      end
      B("box", "Box")
      B("skeleton", "Skeleton", "Costs more FPS with many zombies")
      B("name", "Name")
      B("hpBar", "Health Bar")
      B("hpText", "Health Text")
      B("distance", "Distance")
      B("highlight", "Highlight")
      k:AddSection("ESP Display")
      local j = k:AddSlider("ESP_MaxDistance", {Title = "Max Distance"; Default = Fv.visual.esp.maxDistance; Min = 50; Max = 1000, Rounding = 0})
      j:OnChanged(function (k)
        k = tonumber(k)
        if not k then
          return
        end
        k = math.clamp(math.floor(k + .5), 50, 1000)
        if Fv.visual.esp.maxDistance == k then
          return
        end
        Fv.visual.esp.maxDistance = k
        VK()
      end)
      local V = k:AddDropdown("ESP_HighlightColor", {Title = "Highlight Color", Values = S; Multi = false, Default = U(S, Fv.visual.esp.highlightColor)})
      V:OnChanged(function (k)
        if type(k) ~= "string" or not table.find(S, k) then
          return
        end
        if Fv.visual.esp.highlightColor == k then
          return
        end
        Fv.visual.esp.highlightColor = k
        VK()
      end)
      G()
    end
    function yK.Unload()
      Y()
      for O, p in pairs(z) do
        o(p)
        z[O] = nil
      end
      table.clear(i)
      if t then
        pcall(function ()
          t:Destroy()
        end)
      end
      t = nil
      M = nil
      h = false
    end
  end
  local CK
  do
    local k = "SilentAimStretch_" .. X:GenerateGUID(false)
    local F = false
    local B = nil
    local j = nil
    local function V()
      local k = workspace.CurrentCamera
      if not k then
        return
      end
      local F = k.CFrame
      if not ((j and (B and F == j))) then
        B = F
      end
      local d = Fv.visual.amount / 100
      local X = B * CFrame.new(0, 0, 0, 1, 0, 0, 0, d, 0, 0, 0, 1)
      k.CFrame = X
      j = X
    end
    local function w()
      if F then
        return
      end
      local B = pcall(function ()
        d:BindToRenderStep(k, Enum.RenderPriority.Camera.Value + 1, V)
      end)
      F = B
    end
    local function s()
      if not F then
        return
      end
      F = false
      pcall(function ()
        d:UnbindFromRenderStep(k)
      end)
      local X = workspace.CurrentCamera
      if X and (B and (j and X.CFrame == j)) then
        X.CFrame = B
      end
      B = nil
      j = nil
    end
    function CK()
      if Fv.visual.stretch then
        w()
      else
        s()
      end
    end
    wv.stopStretch = s
  end
  function wv.screenInfo()
    local k = workspace.CurrentCamera
    local F = k and k.ViewportSize
    local d, X = 0, 0
    if F then
      d, X = math.floor(F.X + .5), math.floor(F.Y + .5)
    end
    if d < 50 or X < 50 then
      d, X = 0, 0
    end
    local j = false
    pcall(function ()
      j = B.TouchEnabled == true and B.KeyboardEnabled == false
    end)
    local V = wv.windowFrame
    local w, s = L, y
    if V then
      pcall(function ()
        if V.AbsoluteSize.X > 1 and V.AbsoluteSize.Y > 1 then
          w, s = V.AbsoluteSize.X, V.AbsoluteSize.Y
        end
      end)
    end
    return {x = d; y = X; w = w, h = s; touch = j; sig = string.format("%s_%d_%d", j and "t" or "d", d >= 1 and math.floor(d / 120) or 0, X >= 1 and math.floor(X / 120) or 0), scale = math.clamp(math.min(((d - 16)) / L, ((X - 32)) / y), .45, 1)}
  end
  function wv.fitWindowToScreen()
    local k = wv.windowFrame
    if not k then
      return false
    end
    local F = wv.screenInfo()
    local d, B = F.x, F.y
    if d < 50 or B < 50 then
      return false
    end
    local X = false
    local function j()
      local F, d = 0, 0
      pcall(function ()
        F, d = k.AbsoluteSize.X, k.AbsoluteSize.Y
      end)
      if F <= 1 or d <= 1 then
        pcall(function ()
          F = k.Size.X.Offset
          d = k.Size.Y.Offset
        end)
      end
      return F, d
    end
    local V, w = j()
    if V > d - 8 or w > B - 8 then
      local F = math.min(((d - 8)) / V, ((B - 8)) / w)
      local j, s = math.max(200, math.floor(V * F)), math.max(150, math.floor(w * F))
      pcall(function ()
        k.Size = UDim2.fromOffset(j, s)
      end)
      pcall(function ()
        k.AbsoluteSize = Vector2.new(j, s)
      end)
      X = true
    end
    local s, f = 0, 0
    pcall(function ()
      s, f = k.AbsolutePosition.X, k.AbsolutePosition.Y
    end)
    if s ~= s or f ~= f then
      s, f = 0, 0
    end
    local J, M = j()
    if J <= 1 or M <= 1 then
      J, M = L, y
    end
    local t = math.max(0, d - J)
    local z = math.max(0, B - M)
    local i = math.clamp(s, 0, t)
    local u = math.clamp(f, 0, z)
    if math.abs(i - s) > .5 or math.abs(u - f) > .5 then
      pcall(function ()
        local F = k.Position
        k.Position = UDim2.new(F.X.Scale, F.X.Offset + ((i - s)), F.Y.Scale, F.Y.Offset + ((u - f)))
      end)
      X = true
    end
    return X
  end
  function wv.applyScreenLayout()
    local k = wv.windowFrame
    if not k then
      return
    end
    local F = wv.screenInfo()
    local d = Fv.window
    local B = d ~= nil
    if B then
      local X, j = L, y
      pcall(function ()
        if k.AbsoluteSize.X > 1 then
          X, j = k.AbsoluteSize.X, k.AbsoluteSize.Y
        end
      end)
      B = d.xo >= 0 and (d.yo >= 0 and (d.xo + X <= F.x and d.yo + j <= F.y))
    end
    if not B then
      Fv.window = nil
      Fv.screen = F.sig
      dv()
    elseif Fv.screen == nil then
      Fv.screen = F.sig
      dv()
    elseif Fv.screen ~= F.sig then
      Fv.window = nil
      Fv.screen = F.sig
      dv()
    end
    local X = math.floor(L * F.scale)
    local j = math.floor(y * F.scale)
    if type(Fv.window) == "table" and (Fv.window.wo and (Fv.window.ho and (Fv.window.wo <= F.x - 4 and Fv.window.ho <= F.y - 4))) then
      X, j = Fv.window.wo, Fv.window.ho
    end
    pcall(function ()
      k.Size = UDim2.fromOffset(X, j)
    end)
    if type(Fv.window) == "table" then
      pcall(function ()
        local F = Fv.window
        k.Position = UDim2.new(F.xs, F.xo, F.ys, F.yo)
      end)
    else
      pcall(function ()
        k.Position = UDim2.fromOffset(math.floor(math.max(0, ((F.x - X)) / 2)), math.floor(math.max(0, ((F.y - j)) / 2)))
      end)
    end
    wv.fitWindowToScreen()
  end
  f.SilentAimFitWindow = function ()
    return wv.fitWindowToScreen()
  end
  f.SilentAimScreenSig = function ()
    return (wv.screenInfo()).sig
  end
  f.SilentAimResetWindow = function ()
    Fv.window = nil
    pcall(function ()
      Fv.screen = (wv.screenInfo()).sig
    end)
    dv()
    pcall(wv.applyScreenLayout)
    return true
  end
  local UK = false
  local qK = 0
  local function ZK()
    local k = wv.windowFrame
    if not k then
      return
    end
    pcall(function ()
      local F = k.Position
      Fv.window = {xs = F.X.Scale; xo = F.X.Offset, ys = F.Y.Scale; yo = F.Y.Offset}
      pcall(function ()
        if k.AbsoluteSize.X > 120 and k.AbsoluteSize.Y > 100 then
          Fv.window.wo = math.floor(k.AbsoluteSize.X)
          Fv.window.ho = math.floor(k.AbsoluteSize.Y)
        end
      end)
      pcall(function ()
        Fv.screen = (wv.screenInfo()).sig
      end)
    end)
  end
  local function SK()
    qK = os.clock()
    if UK then
      return
    end
    UK = true
    task.spawn(function ()
      while not o do
        local k = .5 - ((os.clock() - qK))
        if k <= 0 then
          break
        end
        task.wait(k)
      end
      UK = false
      if not o then
        ZK()
        dv()
      end
    end)
  end
  local nK = nil
  local PK = nil
  local NK = false
  local vK = "SilentAimMenuCursor"
  local function eK(k)
    local F, d = pcall(wv.discoverWeaponController)
    if not F or type(d) ~= "table" then
      wv.weaponController = nil
      local k, F = pcall(wv.discoverWeaponController)
      if not k or type(F) ~= "table" then
        return false
      end
      d = F
    end
    local B = k == true
    pcall(function ()
      d.blocked = B
    end)
    return true
  end
  wv.menuFireBlock = fv
  f.SilentAimFireBlock = fv
  f.SilentAimWindowFrame = wv.windowFrame
  f.SilentAimReleaseFire = function ()
    fv.active, fv.dragging, fv.since = false, false, nil
    return eK(false)
  end
  f.SilentAimDebugDiscover = function ()
    local k, F = pcall(wv.discoverWeaponController)
    return k and type(F) == "table", F
  end
  f.SilentAimAmmo = wv.ammo
  fv.onWindow = function (k)
    local F = wv.windowFrame
    if not F or not k then
      return true
    end
    if not F.Visible or (wv.windowGui and wv.windowGui.Enabled == false) then
      return false
    end
    local d, B = F.AbsolutePosition, F.AbsoluteSize
    return k.X >= d.X and (k.X <= d.X + B.X and (k.Y >= d.Y and k.Y <= d.Y + B.Y))
  end
  function wv.isTouchOnly()
    local k = false
    pcall(function ()
      k = B.TouchEnabled == true and ((B.KeyboardEnabled == false or B.MouseEnabled == false))
    end)
    return k
  end
  function wv.canControlMouse()
    local k = false
    pcall(function ()
      k = B.MouseEnabled == true
    end)
    return k
  end
  function wv.canSendKeyboard()
    local k = false
    pcall(function ()
      k = B.KeyboardEnabled == true
    end)
    if not k then
      return false
    end
    local F, d = pcall(function ()
      return B.PreferredInput
    end)
    if F and (d ~= nil and Enum.PreferredInput) then
      return d == Enum.PreferredInput.KeyboardAndMouse
    end
    local X = false
    pcall(function ()
      X = B.MouseEnabled == true
    end)
    return X
  end
  local function oK()
    if o or not NK then
      return
    end
    if B:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
      return
    end
    if wv.canControlMouse() then
      if B.MouseBehavior ~= Enum.MouseBehavior.Default then
        pcall(function ()
          B.MouseBehavior = Enum.MouseBehavior.Default
        end)
      end
      if not B.MouseIconEnabled then
        pcall(function ()
          B.MouseIconEnabled = true
        end)
      end
    end
    eK(fv.active or fv.dragging)
    local k = os.clock()
    if ((fv.active or fv.dragging)) and (fv.since and (k - fv.since) > 3) then
      fv.active, fv.dragging = false, false
      eK(false)
    end
  end
  local function bK(k)
    if k == NK then
      return
    end
    NK = k
    pcall(function ()
      if k then
        if wv.canControlMouse() then
          nK = B.MouseBehavior
          PK = B.MouseIconEnabled
        end
        oK()
        pcall(function ()
          d:BindToRenderStep(vK, Enum.RenderPriority.Last.Value, oK)
        end)
      else
        pcall(function ()
          d:UnbindFromRenderStep(vK)
        end)
        if wv.canControlMouse() then
          if nK ~= nil then
            B.MouseBehavior = nK
          end
          if PK ~= nil then
            B.MouseIconEnabled = PK
          end
        end
        nK = nil
        PK = nil
      end
    end)
  end
  local function aK()
    if not Wv or type(getrawmetatable) ~= "function" then
      return false
    end
    local k, F = pcall(getrawmetatable, game)
    if not k or type(F) ~= "table" then
      return false
    end
    local d, B = pcall(function ()
      return rawget(F, "__namecall")
    end)
    if not d or B ~= Kv then
      return false
    end
    return (pcall(hookmetamethod, game, "__namecall", gv))
  end
  local rK
  local QK
  local GK
  local function YK(k)
    if o then
      return
    end
    o = true
    e = false
    fv.active, fv.dragging, fv.since = false, false, nil
    pcall(wv.stopStartupBackground)
    pcall(eK, false)
    pcall(wv.stopSprint)
    if wv.stopAutoAbilityGadgets then
      pcall(wv.stopAutoAbilityGadgets)
    end
    if wv.stopAutoFarm then
      pcall(wv.stopAutoFarm)
    end
    if wv.stopInstantInteract then
      pcall(wv.stopInstantInteract)
    end
    if wv.stopPublicQueue then
      pcall(wv.stopPublicQueue)
    end
    if f.SilentAimCleanup == YK then
      f.SilentAimCleanup = nil
      f.SilentAimFitWindow = nil
      f.SilentAimScreenSig = nil
      f.SilentAimResetWindow = nil
      f.SilentAimFireBlock = nil
      f.SilentAimWindowFrame = nil
      f.SilentAimReleaseFire = nil
      f.SilentAimDebugDiscover = nil
      f.SilentAimAmmo = nil
      f.SilentAimQueueStatus = nil
      f.SilentAimMobileError = nil
    end
    local F = wv.modules.bullets
    pcall(function ()
      if F and F.fire == sv then
        F.fire = Gv
      end
    end)
    pcall(aK)
    pcall(wv.stopStretch)
    if rK then
      pcall(rK)
    end
    if QK then
      pcall(QK)
    end
    if GK then
      pcall(GK)
    end
    if Yv and (Iv and Iv.gesture ~= Yv) then
      pcall(function ()
        Iv.gesture = Yv
      end)
    end
    pcall(hK)
    pcall(bK, false)
    if s then
      pcall(function ()
        s:Disconnect()
      end)
      s = nil
    end
    if f.SilentAimMobileCleanup then
      pcall(f.SilentAimMobileCleanup)
    end
    if wv.executor and f.SilentAimExecutorStatus == wv.executor.status then
      f.SilentAimExecutorStatus = nil
    end
    pcall(yK.Unload)
    if wv.snapKeepAliveConn then
      pcall(function ()
        wv.snapKeepAliveConn:Disconnect()
      end)
      wv.snapKeepAliveConn = nil
    end
    if not k then
      pcall(ZK)
      pcall(dv)
    end
    for O, p in ipairs(r) do
      pcall(function ()
        p:Disconnect()
      end)
    end
    table.clear(r)
    pcall(function ()
      Tv:Remove()
    end)
    pcall(function ()
      iv:Destroy()
    end)
  end
  f.SilentAimCleanup = YK
  local IK
  local mK
  local HK
  local AK
  local gK
  local KK = nil
  local WK = nil
  local EK = {}
  local cK = {ToggleKey = "Toggle Key", FOVKey = "FOV Circle Key", GuiKey = "GUI Show/Hide Key", stretch = "Stretch Mode", esp = "ESP"}
  local function TK(k)
    if k == "stretch" or k == "esp" then
      return Fv.binds[k]
    end
    return a[k]
  end
  local function lK(k, F)
    if k == "stretch" or k == "esp" then
      Fv.binds[k] = F
    else
      a[k] = F
    end
  end
  local function RK(k, F)
    if F == "None" then
      return nil
    end
    for O, p in ipairs(N) do
      if p ~= k and TK(p) == F then
        return cK[p]
      end
    end
    return nil
  end
  local function DK(k)
    if k == "stretch" or k == "esp" then
      VK()
    else
      jv()
    end
  end
  local function xK(k, F)
    if F then
      return cK[k] .. ": press a key... (Esc = cancel)"
    end
    return cK[k] .. (": " .. tostring(TK(k)))
  end
  local function O9(O, p)
    local k = EK[O]
    if k then
      pcall(function ()
        k:SetTitle(xK(O, p))
      end)
    end
  end
  do
    local k = iv.Notify
    if type(k) == "function" then
      pcall(function ()
        iv.Notify = function (F, d, ...)
          if type(d) == "table" then
            local k = tostring(d.Title or "") .. (" " .. (tostring(d.Content or "") .. (" " .. tostring(d.SubContent or ""))))
            if k:find("F15", 1, true) then
              return
            end
          end
          return k(F, d, ...)
        end
      end)
    end
  end
  wv.windowInitOk, wv.windowInitResult = pcall(function ()
    return iv:CreateWindow({Title = "XGOD Hub"; Footer = "1.0.87", SubTitle = "", TabWidth = 140; Size = UDim2.fromOffset(L, y); Acrylic = false; Theme = Fv.theme; MinimizeKey = Enum.KeyCode.F15, AutoShow = not Fv.startHidden})
  end)
  if not wv.windowInitOk or not wv.windowInitResult then
    local k = wv.windowInitOk and "window was not created" or wv.windowInitResult
    pcall(YK, true)
    pcall(function ()
      if iv.GUI then
        iv.GUI:Destroy()
      end
    end)
    wv.reportStartupFailure("CreateWindow", k)
    return
  end
  local p9 = wv.windowInitResult
  wv.windowInitResult = nil
  do
    local k = {}
    for F in pairs(Jv()) do
      if not tv[F] then
        table.insert(k, F)
      end
    end
    for k, F in ipairs(k) do
      local d = Mv(F, L, y)
      if d then
        wv.windowGui, wv.windowFrame = F, d
        break
      end
    end
    if not wv.windowGui and #k > 0 then
      wv.windowGui = k[1]
    end
    wv.windowGui = iv.GUI
    wv.windowFrame = p9.raw.MainFrame
    if wv.windowGui then
      G(B.InputBegan, function (k, F)
        if F then
          return
        end
        if k.UserInputType == Enum.UserInputType.MouseButton1 or k.UserInputType == Enum.UserInputType.Touch then
          if fv.onWindow(k.Position) then
            fv.active = true
            fv.dragging = true
            fv.since = os.clock()
          end
        end
      end)
      local function k()
        if not fv.active then
          return
        end
        pcall(eK)
        task.delay(.05, function ()
          if o then
            return
          end
          fv.active = false
          fv.since = nil
          pcall(eK)
        end)
        task.delay(.12, function ()
          if o then
            return
          end
          fv.dragging = false
          pcall(eK, false)
        end)
      end
      G(B.InputEnded, function (F)
        if F.UserInputType == Enum.UserInputType.MouseButton1 or F.UserInputType == Enum.UserInputType.Touch then
          k()
        end
      end)
      G(wv.windowGui.Destroying, function ()
        pcall(eK, false)
        YK()
      end)
      G(wv.windowGui.AncestryChanged, function (O, p)
        if p == nil then
          pcall(eK, false)
          YK()
        end
      end)
    else
    end
    local F = wv.windowFrame
    if F then
      pcall(wv.applyScreenLayout)
      G(F:GetPropertyChangedSignal("AbsolutePosition"), function ()
        pcall(wv.fitWindowToScreen)
      end)
      pcall(function ()
        local k = workspace.CurrentCamera
        if k then
          G(k:GetPropertyChangedSignal("ViewportSize"), function ()
            pcall(wv.fitWindowToScreen)
          end)
        end
      end)
      G(F:GetPropertyChangedSignal("Position"), SK)
      G(F:GetPropertyChangedSignal("Visible"), function ()
        bK(F.Visible)
        if not F.Visible and ((fv.active or fv.dragging)) then
          fv.active, fv.dragging, fv.since = false, false, nil
          pcall(eK, false)
        end
        fv.menuOpen = F.Visible
      end)
      bK(F.Visible)
      fv.menuOpen = F.Visible
      f.SilentAimWindowFrame = F
    else
      if wv.windowGui then
        G(wv.windowGui:GetPropertyChangedSignal("Enabled"), function ()
          bK(wv.windowGui.Enabled)
        end)
        bK(wv.windowGui.Enabled)
      end
    end
  end
  local function k9(O, p)
    for O, k in ipairs(O) do
      if k == p then
        return O
      end
    end
    return 1
  end
  local function F9(k, F)
    EK[F] = k:AddButton({Title = xK(F, false), Callback = function ()
      if WK and WK ~= F then
        O9(WK, false)
      end
      WK = F
      O9(F, true)
      LK(cK[F] .. ": press a key; Esc cancels", 3)
    end
    })
  end
  local function d9()
    pcall(function ()
      iv:CloseDropdowns()
    end)
  end
  wv.profileControls = {}
  wv.profileRestoring = true
  function wv.profileValue(k)
    if type(k) == "table" then
      local F = {}
      for k, d in pairs(k) do
        if type(k) == "string" and d == true then
          F[k] = true
        end
      end
      return F
    end
    if type(k) == "boolean" or type(k) == "number" or type(k) == "string" then
      return k
    end
  end
  function wv.profileSync()
    local k = type(a.controls) == "table" and a.controls or {}
    wv.profileRestoring = true
    for F, d in ipairs(wv.profileControls) do
      if d.kind ~= "Toggle" and k[d.id] ~= nil then
        pcall(function ()
          d.object:SetValue(k[d.id])
        end)
      end
    end
    for F, d in ipairs(wv.profileControls) do
      if d.kind == "Toggle" and k[d.id] ~= nil then
        pcall(function ()
          d.object:SetValue(k[d.id])
        end)
      end
    end
    wv.profileRestoring = false
  end
  local function B9(k)
    local F, d = pcall(function ()
      return p9:AddTab({Title = k; Icon = ""})
    end)
    if F and d then
      pcall(function ()
        wv.mobileSliders = wv.mobileSliders or {}
        wv.mobileToggles = wv.mobileToggles or {}
        if type(d.AddSlider) == "function" and not d._saMobileSliders then
          d._saMobileSliders = true
          local k = d.AddSlider
          d.AddSlider = function (F, ...)
            local d = k(F, ...)
            if type(d) == "table" then
              table.insert(wv.mobileSliders, d)
            end
            return d
          end
        end
        if type(d.AddToggle) == "function" and not d._saMobileToggles then
          d._saMobileToggles = true
          local k = d.AddToggle
          d.AddToggle = function (F, ...)
            local d = k(F, ...)
            if type(d) == "table" then
              table.insert(wv.mobileToggles, d)
            end
            return d
          end
        end
      end)
      if k ~= "Config" then
        for k, F in ipairs({"Toggle", "Slider", "Dropdown", "Input"}) do
          local B = d["Add" .. F]
          if type(B) == "function" then
            d["Add" .. F] = function (k, d, X)
              local j = X.Callback
              local V = type(a.controls) == "table" and a.controls[d]
              if V ~= nil then
                if F == "Toggle" and type(V) == "boolean" then
                  X.Default = V
                elseif F == "Slider" and (type(V) == "number" and V == V) then
                  X.Default = math.clamp(V, X.Min, X.Max)
                elseif F == "Dropdown" and (((X.Multi and type(V) == "table") or (not X.Multi and (type(V) == "string" and table.find(X.Values or {}, V))))) then
                  X.Default = V
                elseif F == "Input" and type(V) == "string" then
                  X.Default = V
                end
              end
              X.Callback = function (k)
                if j then
                  j(k)
                end
                local F = wv.profileValue(k)
                if F ~= nil then
                  a.controls = type(a.controls) == "table" and a.controls or {}
                  a.controls[d] = F
                  if not wv.profileRestoring then
                    jv()
                  end
                end
              end
              local w = B(k, d, X)
              table.insert(wv.profileControls, {id = d; kind = F; object = w})
              local s = wv.profileValue(w.Value)
              if s ~= nil and ((V == nil or F ~= "Dropdown" or X.Multi or table.find(X.Values or {}, V))) then
                a.controls = type(a.controls) == "table" and a.controls or {}
                a.controls[d] = s
              end
              return w
            end
          end
        end
      end
      return d
    end
    local B = {}
    function B.AddSection(O)
    end
    function B.AddParagraph(O)
    end
    function B.AddLabel(k)
      return {SetText = function ()
      end
      }
    end
    function B.AddButton(k, F)
      return {SetTitle = function ()
      end; Callback = F and F.Callback}
    end
    function B.AddToggle(k, F)
      return {OnChanged = function ()
      end; SetValue = function ()
      end, cfg = F}
    end
    function B.AddSlider(k, F)
      return {OnChanged = function ()
      end; SetValue = function ()
      end, cfg = F}
    end
    function B.AddDropdown(k, F)
      return {OnChanged = function ()
      end; SetValue = function ()
      end; SetValues = function ()
      end; cfg = F}
    end
    function B.AddInput(k, F)
      return {OnChanged = function ()
      end, SetValue = function ()
      end; cfg = F}
    end
    return B
  end
  local X9 = B9("Combat")
  wv.farmTab = B9("Auto Farm")
  wv.visualTab = B9("Visual")
  wv.miscTab = B9("Misc")
  wv.miscTab:AddSection("Automation", "Left")
  wv.evacToggle = wv.miscTab:AddToggle("SilentAimAutoEvac", {Title = "Auto Evac", Default = false})
  wv.reviveToggle = wv.miscTab:AddToggle("SilentAimAutoRevive", {Title = "Auto Revive", Default = false})
  wv.grabToggle = wv.miscTab:AddToggle("SilentAimAutoGrab", {Title = "Auto Collect Crates"; Default = false})
  wv.grabDropdown = wv.miscTab:AddDropdown("SilentAimGrabKind", {Title = "Crates Types"; Values = {"Standard"; "Military", "Prototype"; "Mutagen", "Mythic"}, Multi = true, AllowNull = true, Default = {"Standard", "Military"; "Prototype"; "Mutagen"; "Mythic"}})
  if not Wv then
    LK("Silent Aim may not deal damage on this executor.", 6, "Silent Aim")
  end
  X9:AddSection("Aim")
  wv.ui = {}
  wv.ui.enabled = X9:AddToggle("SilentAimEnabled", {Title = "Silent Aim Enabled", Default = a.Enabled})
  wv.ui.enabled:OnChanged(function (k)
    if a.Enabled == k then
      return
    end
    a.Enabled = k
    jv()
    LK(k and "Enabled" or "Disabled", 2, "Silent Aim")
  end)
  IK = function ()
    pcall(function ()
      wv.ui.enabled:SetValue(a.Enabled)
    end)
  end
  F9(X9, "ToggleKey")
  wv.ui.wallCheck = X9:AddToggle("SilentAimWallCheck", {Title = "Wall Check"; Default = a.WallCheck})
  wv.ui.wallCheck:OnChanged(function (k)
    if a.WallCheck == k then
      return
    end
    a.WallCheck = k
    bv = nil
    jv()
    LK(k and "On" or "Off", 1.5, "Wall Check")
  end)
  wv.ui.targetMode = X9:AddDropdown("SilentAimTargetMode", {Title = "Target Mode", Values = v; Multi = false, AllowNull = false, Default = k9(v, a.Mode)})
  wv.ui.targetMode:OnChanged(function (k)
    d9()
    if (k ~= "Nearest" and k ~= "Low Health") or a.Mode == k then
      return
    end
    a.Mode = k
    bv = nil
    jv()
    LK("Target mode: " .. k, 1.5, "Target Mode")
  end)
  wv.ui.bossPriority = X9:AddToggle("BossPriority", {Title = "Boss/Special Priority", Default = a.BossPriority})
  wv.ui.bossPriority:OnChanged(function (k)
    if a.BossPriority == k then
      return
    end
    a.BossPriority = k == true
    bv = nil
    jv()
    LK(k and "Bosses and specials first" or "Nearest target", 2, "Boss/Special Priority")
  end);
  ((function ()
    local k = {enabled = false; attempted = {}; last = 0; nextLookup = 0}
    local function F()
      k.enabled = false
      if k.connection then
        k.connection:Disconnect()
        k.connection = nil
      end
      k.attempted = {}
    end
    wv.stopAutoAbilityGadgets = F
    local function X()
      if k.modules then
        return k.modules
      end
      if os.clock() < k.nextLookup then
        return
      end
      k.nextLookup = os.clock() + 3
      local F, d = pcall(function ()
        local k = j:FindFirstChild("Shared")
        local F = k and k:FindFirstChild("Config")
        local d = F and F:FindFirstChild("Abilities")
        local B = J:FindFirstChild("PlayerScripts")
        local X = B and B:FindFirstChild("Client")
        local V = X and X:FindFirstChild("CameraController")
        local w = X and X:FindFirstChild("WeaponController")
        local s = X and X:FindFirstChild("Mission")
        local f = X and X:FindFirstChild("VirtualInput")
        if not ((d and (V and (w and s)))) then
          return
        end
        local M, t, z, i = require(d), require(V), require(w), require(s)
        local u
        if f and f:IsA("ModuleScript") then
          local O, p = pcall(require, f)
          if O then
            u = p
          end
        end
        if type(M) == "table" and (type(t) == "table" and (type(z) == "table" and type(i) == "table")) then
          return {defs = M; camera = t, weapon = z, mission = i; virtual = u}
        end
      end)
      if F then
        k.modules = d
      end
      return k.modules
    end
    local function V()
      local F = os.clock()
      if not k.enabled or o or F - k.last < .6 then
        return
      end
      local d = X()
      if not d or d.camera.lobby or d.weapon.blocked or d.weapon.readying then
        return
      end
      if B:GetFocusedTextBox() or J:GetAttribute("Downed") or J:GetAttribute("Floored") then
        return
      end
      local V = J.Character
      local w = V and V:FindFirstChild("HumanoidRootPart")
      local s = V and V:FindFirstChildOfClass("Humanoid")
      if not w or not s or not s.Health or s.Health <= 0 then
        return
      end
      local f = d.camera.aimCFrame
      if not f then
        return
      end
      local M = w.Position + Vector3.new(0, 1.5, 0)
      local t = f.LookVector
      local z = RaycastParams.new()
      z.FilterType = Enum.RaycastFilterType.Exclude
      z.FilterDescendantsInstances = {V; workspace:FindFirstChild("ZY_Effects")}
      local i = ((f.Position + t) + f.RightVector * .45) - f.UpVector * .3
      if not workspace:Raycast(M, i - M, z) then
        M = i
      end
      local u = j:FindFirstChild("Remotes")
      local h = u and u:FindFirstChild("Ability")
      for B, X in ipairs({"Q"; "E"}) do
        local j = J:GetAttribute("Ability" .. X)
        local V = type(j) == "string" and d.defs[j]
        local s = false
        if type(V) == "table" then
          if X == "Q" then
            s = workspace:GetServerTimeNow() >= ((J:GetAttribute("AbilityQReady") or 0))
          elseif type(V.Charge) == "number" then
            s = ((J:GetAttribute("AbilityCharge") or 0)) >= V.Charge
          end
        end
        if X == "E" and ((d.mission.boardable or d.mission.restKey == Enum.KeyCode.E)) then
          s = false
        end
        local i = k.attempted[X]
        if i and ((i.id ~= j or not s)) then
          k.attempted[X] = nil
          i = nil
        end
        if s and (h and (h:IsA("RemoteEvent") and ((not i or F - i.at >= 5)))) then
          local d
          if V.Aimed then
            if type(V.Range) ~= "number" or V.Range <= 0 then
              continue
            end
            local k = workspace:Raycast(f.Position, t * ((V.Range + 40)), z)
            local F = k and (k.Position + k.Normal * .5) or (f.Position + t * ((V.Range + 40)))
            local B = w.Position + Vector3.new(0, 1.5, 0)
            if ((F - B)).Magnitude > V.Range then
              F = B + ((F - B)).Unit * V.Range
            end
            local X = workspace:Raycast(F + Vector3.new(0, 3, 0), Vector3.new(0, - 40, 0), z)
            if not X or ((X.Position - B)).Magnitude > V.Range + 4 or workspace:Raycast(B, (X.Position + Vector3.new(0, 1.5, 0)) - B, z) then
              continue
            end
            d = X.Position
          end
          k.last = F
          k.attempted[X] = {id = j; at = F}
          local B = pcall(function ()
            if V.Aimed then
              h:FireServer(X, M, t, d)
            else
              h:FireServer(X, M, t)
            end
          end)
          return
        end
      end
      local L = J:GetAttribute("Gadget")
      local y = J:GetAttribute("GadgetCharges") or 0
      local C = J:GetAttribute("GadgetArmed") == true
      local U = k.attempted.G
      if U and ((U.id ~= L or U.charges ~= y or U.armed ~= C)) then
        k.attempted.G = nil
        U = nil
      end
      if type(L) == "string" and (((C or (type(y) == "number" and y > 0))) and ((not U or F - U.at >= 5))) then
        local B, X = pcall(d.weapon.able)
        if not B or not X then
          return
        end
        local j = d.virtual
        if not j and F >= ((k.nextVirtual or 0)) then
          k.nextVirtual = F + 3
          local B = J:FindFirstChild("PlayerScripts")
          local X = B and B:FindFirstChild("Client")
          local V = X and X:FindFirstChild("VirtualInput")
          if V and V:IsA("ModuleScript") then
            local k, F = pcall(require, V)
            if k and type(F) == "table" then
              d.virtual = F
              j = F
            end
          end
        end
        if type(j) == "table" and (type(j.press) == "function" and type(j.release) == "function") then
          local d = pcall(j.press, Enum.KeyCode.G)
          if d then
            k.last = F
            k.attempted.G = {id = L; charges = y; armed = C; at = F}
            task.delay(.2, function ()
              pcall(j.release, Enum.KeyCode.G)
            end)
          end
        end
      end
    end
    local w = X9:AddToggle("SilentAimAutoAbilityGadgets", {Title = "Auto Use Ability/Gadgets", Default = false})
    w:OnChanged(function (B)
      F()
      if B and not o then
        k.enabled = true
        k.connection = d.Heartbeat:Connect(function ()
          pcall(V)
        end)
      end
    end)
  end))()
  X9:AddSection("Fire Controls")
  do
    local k = {enabled = false; prompts = {}}
    local function F(F, d)
      local B = k.prompts[F]
      if not B then
        return
      end
      k.prompts[F] = nil
      if B.conn then
        B.conn:Disconnect()
      end
      if d then
        pcall(function ()
          if F.HoldDuration == 0 then
            F.HoldDuration = B.duration
          end
        end)
      end
    end
    local function d(F)
      if not k.enabled or not F:IsA("ProximityPrompt") or k.prompts[F] then
        return
      end
      pcall(function ()
        local d = F.HoldDuration
        if F.Name == "Revive" and type(F:GetAttribute("ZY_Hold")) ~= "number" then
          F:SetAttribute("ZY_Hold", d)
        end
        local B = {duration = d}
        k.prompts[F] = B
        B.conn = (F:GetPropertyChangedSignal("HoldDuration")):Connect(function ()
          if not k.enabled or k.prompts[F] ~= B then
            return
          end
          pcall(function ()
            local k = F.HoldDuration
            if k ~= 0 then
              B.duration = k
              F.HoldDuration = 0
            end
          end)
        end)
        if d ~= 0 then
          F.HoldDuration = 0
        end
      end)
    end
    local function B()
      k.enabled = false
      if k.addConn then
        k.addConn:Disconnect()
        k.addConn = nil
      end
      if k.removeConn then
        k.removeConn:Disconnect()
        k.removeConn = nil
      end
      for O in pairs(k.prompts) do
        F(O, true)
      end
    end
    wv.stopInstantInteract = B
    local X = wv.miscTab:AddToggle("MiscInstantInteract", {Title = "Instant Interact", Default = false})
    X:OnChanged(function (X)
      B()
      if X and not o then
        k.enabled = true
        k.addConn = workspace.DescendantAdded:Connect(d)
        k.removeConn = workspace.DescendantRemoving:Connect(function (O)
          F(O, true)
        end)
        for O, p in ipairs(workspace:GetDescendants()) do
          d(p)
        end
      end
    end)
  end
  local function j9()
    if Fv.autoSave then
      jv()
    else
      LK("Saved in memory only - Auto Save is off", 2, "Config")
    end
  end;
  ((function ()
    local k = "RecoilMul"
    local F, X = false, false
    local V = nil
    local w = nil
    local s = {}
    local f = {}
    local M = {"Hip", "Aim", "Move"; "Air", "PerShot", "Max"}
    local t = {"Climb"; "Side"; "Punch"; "Kick"; "Rise", "Roll"; "Shake"}
    local function z()
      if w then
        return w
      end
      pcall(function ()
        local k = j:FindFirstChild("Shared") or j:WaitForChild("Shared", 5)
        local F = k and ((k:FindFirstChild("Config") or k:WaitForChild("Config", 5)))
        local d = F and ((F:FindFirstChild("Weapons") or F:WaitForChild("Weapons", 5)))
        if d then
          local k = require(d)
          if type(k) == "table" then
            w = k
          end
        end
      end)
      return w
    end
    local function i()
      local k = z()
      if not k or o or not F then
        return
      end
      for k, F in pairs(k) do
        if type(F) == "table" then
          if type(F.Spread) == "table" and not s[F.Spread] then
            local k = {}
            for d, B in ipairs(M) do
              if type(F.Spread[B]) == "number" then
                k[B] = F.Spread[B]
                pcall(function ()
                  F.Spread[B] = 0
                end)
              end
            end
            s[F.Spread] = k
          end
          if type(F.PelletSpread) == "number" and s[F] == nil then
            s[F] = F.PelletSpread
            pcall(function ()
              F.PelletSpread = 0
            end)
          end
        end
      end
    end
    local function u()
      if not F and not next(s) then
        return
      end
      F = false
      for k, F in pairs(s) do
        if type(F) == "table" then
          for O, p in pairs(F) do
            pcall(function ()
              k[O] = p
            end)
          end
        elseif type(F) == "number" then
          pcall(function ()
            k.PelletSpread = F
          end)
        end
      end
      table.clear(s)
    end
    local function h()
      if o or not X then
        return
      end
      if J:GetAttribute(k) ~= 0 then
        pcall(function ()
          J:SetAttribute(k, 0)
        end)
      end
      local F = z()
      if not F or o or not X then
        return
      end
      for k, F in pairs(F) do
        if type(F) == "table" and (type(F.Recoil) == "table" and not f[F.Recoil]) then
          local k = {}
          for d, B in ipairs(t) do
            if type(F.Recoil[B]) == "number" then
              k[B] = F.Recoil[B]
              pcall(function ()
                F.Recoil[B] = 0
              end)
            end
          end
          f[F.Recoil] = k
        end
      end
    end
    local function L()
      if not X and not next(f) then
        return
      end
      X = false
      if J:GetAttribute(k) == 0 then
        pcall(function ()
          J:SetAttribute(k, V)
        end)
      end
      V = nil
      for O, p in pairs(f) do
        for p, k in pairs(p) do
          pcall(function ()
            O[p] = k
          end)
        end
      end
      table.clear(f)
    end
    local y = nil
    local C = Fv.combat.autoShoot == true
    local U = false
    local q = nil
    local Z, S, n, P
    local function N()
      if Z and n then
        pcall(function ()
          if Z.update == n then
            Z.update = S
          end
        end)
      end
      Z, S, n, P = nil, nil, nil, nil
    end
    local function v(k)
      if n and Z == k then
        return
      end
      N()
      local F = J:FindFirstChild("PlayerScripts")
      local d = F and F:FindFirstChild("Client")
      local B = d and d:FindFirstChild("CameraController")
      if not B or not B:IsA("ModuleScript") then
        return
      end
      local X, j = pcall(require, B)
      if not X or type(j) ~= "table" or type(k.update) ~= "function" then
        return
      end
      local V = k.update
      local w = function (...)
        if not o and (C and (k.autoFire and (not k.blocked and (not fv.active and (not fv.dragging and (not j.lobby and (not j.cursor and (not j.picking and (not j.watching and j.mouseFree == true))))))))) then
          j.mouseFree = false
          local k = table.pack(pcall(V, ...))
          j.mouseFree = true
          if not k[1] then
            error(k[2], 0)
          end
          return table.unpack(k, 2, k.n)
        end
        return V(...)
      end
      local s = pcall(function ()
        k.update = w
      end)
      if s and k.update == w then
        Z, S, n, P = k, V, w, j
      end
    end
    local function e(k)
      local F = wv.discoverWeaponController()
      if not F or o then
        return
      end
      if k then
        v(F)
      end
      if F.autoFire ~= k then
        pcall(function ()
          F.autoFire = k
        end)
      end
      U = k
    end
    local b = "QuickReload"
    local a = .05
    local r = false
    local Q = nil
    local Y = nil
    local function I(O)
      if J:GetAttribute(b) == O then
        return
      end
      pcall(function ()
        J:SetAttribute(b, O)
      end)
    end
    local m = .16
    local function H()
      local k = wv.ammo
      local F = a
      local d = type(Q) == "number" and Q or 1
      if d <= F then
        return F
      end
      local B = k.serverRefill
      local X, j = k.clientAnim, k.animMul
      if type(B) == "number" and (B > .3 and (type(X) == "number" and (X > .02 and (type(j) == "number" and j > 0)))) then
        local k = B * .95 - m
        if k > X then
          return math.min(d, (j * k) / X)
        end
        return F
      end
      return F
    end
    local function A()
      if o or not r then
        return
      end
      local k = H()
      if k >= .8 and not wv.ammo.toldSlow then
        wv.ammo.toldSlow = true
        LK(string.format("This server refills in about %.1f s; a shorter animation would only delay your shots", wv.ammo.serverRefill or 0), 5, "Fast Reload")
      end
      Y = k
      wv.ammo.animMul = k
      I(k)
    end
    local function g()
      local O = Y
      if O ~= nil and J:GetAttribute(b) == O then
        Y = nil
        pcall(function ()
          J:SetAttribute(b, Q)
        end)
      end
      Y = nil
    end
    local function K()
      if not r and (Q == nil and Y == nil) then
        return
      end
      r = false
      g()
      Q = nil
    end
    local function W()
      local k = wv.ammo
      local F, d = k.mag, k.capacity
      if type(F) ~= "number" or type(d) ~= "number" or d <= 0 then
        return true
      end
      return F < d or k.reloading
    end
    local E = nil
    local function c()
      if o or not r then
        return
      end
      if wv.hookAmmo() and not W() then
        g()
        return
      end
      A()
    end
    local function T()
      if E then
        return
      end
      E = d.Heartbeat:Connect(function ()
        pcall(c)
      end)
    end
    local function l()
      if E then
        pcall(function ()
          E:Disconnect()
        end)
        E = nil
      end
    end
    G(J:GetAttributeChangedSignal(b), function ()
      if o or not r then
        return
      end
      local k = J:GetAttribute(b)
      if Y ~= nil and k == Y then
        return
      end
      if wv.ammo.hooked and not W() then
        return
      end
      Q = k
      A()
    end)
    local function R(k)
      if k == r then
        if k then
          A()
          T()
        end
        return
      end
      if k then
        Q = J:GetAttribute(b)
        r = true
        A()
        T()
      else
        l()
        K()
      end
      Fv.combat.fastReload = r
      j9()
      LK(k and "Enabled" or "Disabled", 1.5, "Fast Reload")
    end
    local D = false
    local x = false
    local Ov = 0
    local pv = nil
    local function kv(k)
      local F
      local d, B = pcall(function ()
        return game:GetService("VirtualInputManager")
      end)
      if d then
        F = B
      end
      if not F then
        return false
      end
      if k and not wv.canSendKeyboard() then
        return false
      end
      local X
      local j = nil
      local V, w = pcall(wv.discoverWeaponController)
      if V and type(w) == "table" then
        X = w
        j = X.blocked
        if j then
          pcall(function ()
            X.blocked = false
          end)
        end
      end
      local s = pcall(function ()
        F:SendKeyEvent(k, Enum.KeyCode.LeftShift, false, game, Enum.UserInputType.Keyboard)
      end)
      if X and j then
        task.delay(0, function ()
          if o then
            return
          end
          pcall(function ()
            X.blocked = j
          end)
        end)
      end
      if s then
        x = k
      end
      return s
    end
    local function dv()
      if not D and not x then
        return
      end
      D = false
      if pv then
        pcall(function ()
          pv:Disconnect()
        end)
        pv = nil
      end
      if x then
        kv(false)
      end
      x = false
      Ov = 0
    end
    local function Bv()
      if pv then
        return
      end
      pv = d.Heartbeat:Connect(function ()
        if o or not D then
          return
        end
        pcall(function ()
          local k = os.clock()
          if k < Ov then
            return
          end
          kv(true)
          Ov = k + .5
        end)
      end)
    end
    local function Xv()
      if o or not D then
        return
      end
      Ov = 0
    end
    local function Vv(k)
      if k == D then
        if k then
          Ov = 0
        end
        return
      end
      if k then
        D = true
        Ov = 0
        kv(true)
        Bv()
      else
        dv()
      end
      Fv.combat.autoSprint = k
      j9()
      LK(k and "Enabled" or "Disabled", 1.5, "Auto Sprint")
    end
    G(B.InputBegan, function (k)
      if k.KeyCode == Enum.KeyCode.LeftShift then
        Xv()
      end
    end)
    G(B.InputEnded, function (k)
      if k.KeyCode == Enum.KeyCode.LeftShift then
        Xv()
      end
    end)
    local sv = false
    local Jv = 0
    local Mv = false
    local tv = nil
    local zv = nil
    local iv = true
    local uv = 0
    local function hv()
      if not Mv then
        return
      end
      Mv = false
      pcall(function ()
        tv = tv or game:GetService("VirtualInputManager")
        tv:SendKeyEvent(false, Enum.KeyCode.R, false, game)
      end)
    end
    local function Lv()
      if o or Mv or not wv.canSendKeyboard() then
        return
      end
      if B:GetFocusedTextBox() then
        return
      end
      if B:IsKeyDown(Enum.KeyCode.R) then
        return
      end
      local k = pcall(function ()
        tv = tv or game:GetService("VirtualInputManager")
        tv:SendKeyEvent(true, Enum.KeyCode.R, false, game)
      end)
      if not k then
        if not sv then
          return
        end
        sv = false
        Fv.combat.autoReload = false
        LK("This executor cannot send key presses; Auto Reload is off", 4, "Auto Reload")
        return
      end
      Mv = true
      task.delay(.03, hv)
    end
    local yv = 6
    local Cv = 10
    local function Uv()
      local k = wv.ammo
      local F = os.clock()
      local d = k.mag
      if wv.hookAmmo() and (type(d) == "number" and F - k.at <= 1.5) then
        if k.reloading and F - k.reloadAt > yv then
          k.reloading = false
        end
        return d, k.reserve, k.reloading
      end
      if wv.hookWeaponState() and (type(k.serverMag) == "number" and F - k.serverAt <= Cv) then
        return k.serverMag, k.serverReserve, false
      end
      return nil
    end
    local function qv()
      if o or not sv then
        return
      end
      local k = os.clock()
      local F, d, B = Uv()
      if F == nil then
        return
      end
      if F > 0 then
        iv = true
        uv = k
        return
      end
      if B then
        uv = k
        return
      end
      if not iv then
        if k - uv < 1.5 then
          return
        end
      elseif k - Jv < .5 then
        return
      end
      if type(d) == "number" and (d <= 0 and not wv.ammo.endless) then
        uv = k
        return
      end
      iv = false
      uv = k
      Jv = k
      Lv()
    end
    local Zv = nil
    local function Sv()
      if Zv then
        return
      end
      Zv = d.Heartbeat:Connect(function ()
        pcall(qv)
      end)
    end
    local function nv()
      if Zv then
        pcall(function ()
          Zv:Disconnect()
        end)
        Zv = nil
      end
      hv()
    end
    local function Pv(k)
      if k == sv then
        if k then
          Sv()
        end
        return
      end
      sv = k
      Fv.combat.autoReload = k
      iv = true
      uv = os.clock()
      if k then
        zv = wv.hookAmmo() or wv.hookWeaponState()
      end
      j9()
      if k then
        Sv()
        if not zv then
          LK("Auto Reload could not read the magazine yet; it will start by itself", 4, "Auto Reload")
        end
      else
        nv()
      end
      LK(k and "Enabled" or "Disabled", 1.5, "Auto Reload")
    end
    local function Nv()
      C = false
      if q then
        pcall(function ()
          q:Disconnect()
        end)
        q = nil
      end
      if U then
        e(false)
      end
      U = false
      N()
    end
    local function vv()
      if o or not C or not ov() then
        if U then
          e(false)
        end
        return
      end
      local k = ev(400)
      if k ~= U then
        e(k)
      elseif k then
        local k = wv.discoverWeaponController()
        if k then
          v(k)
        end
      end
    end
    local function bv()
      if q then
        return
      end
      q = d.Heartbeat:Connect(function ()
        if not pcall(vv) then
          Nv()
        end
      end)
    end
    local function av(k)
      if k == C then
        if k then
          bv()
        end
        return
      end
      C = k
      Fv.combat.autoShoot = k
      j9()
      if k then
        bv()
      else
        Nv()
      end
      LK(k and "Enabled" or "Disabled", 1.5, "Auto Shoot")
    end
    local rv = {enabled = false; conn = nil, weapon = nil; blocked = {}}
    local function Qv()
      local k, F, d = rv.weapon, rv.before, rv.written
      rv.weapon, rv.before, rv.written = nil, nil, nil
      if k and k.RPM == d then
        pcall(function ()
          k.RPM = F
        end)
      end
    end
    local function Gv(k)
      if type(k) ~= "table" or k.BoltAction or k.Pump or k.Spin or k.Heat or k.Power or k.ShellTime or k.Break or k.Revolver then
        return false
      end
      if k.Mode == "Auto" or k.Mode == "Semi" then
        return not ((k.Burst or k.BurstDelay))
      end
      if k.Mode == "Burst" then
        local F, d = k.Burst, k.BurstDelay
        return type(F) == "number" and (F >= 1 and (F <= 100 and (F == math.floor(F) and (type(d) == "number" and (d >= 0 and d < math.huge)))))
      end
      return false
    end
    local function Yv()
      if o or not rv.enabled then
        return
      end
      local k, F = pcall(wv.discoverWeaponController)
      local d, B = false, nil
      if k and (type(F) == "table" and type(F.weapon) == "function") then
        d, B = pcall(F.weapon)
      end
      if not d or F.sheathed == true or not Gv(B) then
        B = nil
      end
      if rv.weapon and ((rv.weapon ~= B or rv.weapon.RPM ~= rv.written)) then
        if rv.weapon.RPM ~= rv.written then
          rv.blocked[rv.weapon] = true
        end
        Qv()
      end
      if not B or rv.weapon or rv.blocked[B] then
        return
      end
      local X = B.RPM
      if type(X) ~= "number" or X ~= X or X <= 0 or X > 10000 then
        return
      end
      local j = X * 2
      local V = pcall(function ()
        B.RPM = j
      end)
      if V and B.RPM == j then
        rv.weapon, rv.before, rv.written = B, X, j
      else
        rv.blocked[B] = true
      end
    end
    local function Iv()
      rv.enabled = false
      if rv.conn then
        pcall(function ()
          rv.conn:Disconnect()
        end)
        rv.conn = nil
      end
      Qv()
      table.clear(rv.blocked)
    end
    local function mv(k)
      k = k == true
      if k ~= rv.enabled then
        if k then
          rv.enabled = true
          pcall(Yv)
          rv.conn = d.Heartbeat:Connect(function ()
            if not pcall(Yv) then
              Iv()
            end
          end)
        else
          Iv()
        end
      end
      Fv.combat.rapidFire = k
      if Fv.autoSave then
        jv()
      end
    end
    rK = function ()
      for O, p in ipairs({Iv, u; L; Nv, K; l, nv; dv}) do
        pcall(p)
      end
    end
    wv.stopSprint = dv
    G(J:GetAttributeChangedSignal(k), function ()
      if o or not X then
        return
      end
      local O = J:GetAttribute(k)
      if O ~= 0 then
        V = O
        pcall(function ()
          J:SetAttribute(k, 0)
        end)
      end
    end)
    local Hv = X9:AddToggle("SilentAimRapidFire", {Title = "Rapid Fire"; Default = Fv.combat.rapidFire == true})
    Hv:OnChanged(function (O)
      if not o then
        mv(O)
      end
    end)
    local Av = X9:AddToggle("SilentAimAutoShoot", {Title = "Auto Shoot", Default = Fv.combat.autoShoot})
    wv.ui.autoShoot = Av
    Av:OnChanged(function (O)
      if o then
        return
      end
      av(O)
    end)
    local gv = X9:AddToggle("SilentAimNoSpread", {Title = "No Spread", Default = Fv.combat.noSpread == true})
    gv:OnChanged(function (k)
      if o then
        return
      end
      if k and not F then
        F = true
        task.spawn(i)
      elseif not k then
        u()
      end
      Fv.combat.noSpread = F
      j9()
      LK(F and "Enabled" or "Disabled", 1.5, "No Spread")
    end)
    local Kv = X9:AddToggle("SilentAimNoRecoil", {Title = "No Recoil"; Default = Fv.combat.noRecoil == true})
    Kv:OnChanged(function (F)
      if o then
        return
      end
      if F and not X then
        V = J:GetAttribute(k)
        X = true
        task.spawn(h)
      elseif not F then
        L()
      end
      Fv.combat.noRecoil = X
      j9()
      LK(X and "Enabled" or "Disabled", 1.5, "No Recoil")
    end)
    local Wv = X9:AddToggle("SilentAimAutoSprint", {Title = "Auto Sprint", Default = Fv.combat.autoSprint})
    Wv:OnChanged(function (O)
      if o then
        return
      end
      Vv(O)
    end)
    local Ev = X9:AddToggle("SilentAimFastReload", {Title = "Fast Reload"; Default = Fv.combat.fastReload})
    Ev:OnChanged(function (O)
      if o then
        return
      end
      R(O)
    end)
    local cv = X9:AddToggle("SilentAimAutoReload", {Title = "Auto Reload"; Default = Fv.combat.autoReload})
    cv:OnChanged(function (O)
      if o then
        return
      end
      Pv(O)
    end)
    if Fv.combat.rapidFire then
      mv(true)
    end
    if Fv.combat.noSpread and not F then
      F = true
      task.spawn(i)
    end
    if Fv.combat.noRecoil and not X then
      V = J:GetAttribute(k)
      X = true
      task.spawn(h)
    end
    if Fv.combat.autoShoot then
      bv()
    end
    if Fv.combat.autoSprint then
      D = true
      Ov = 0
      kv(true)
      Bv()
    end
    if Fv.combat.fastReload then
      Q = J:GetAttribute(b)
      r = true
      A()
      T()
    end
    if Fv.combat.autoReload then
      sv = true
      Sv()
    end
  end))()
  X9:AddSection("FOV")
  wv.ui.fovEnabled = X9:AddToggle("SilentAimFOVEnabled", {Title = "Enable FOV", Default = a.FOVEnabled})
  wv.ui.fovEnabled:OnChanged(function (k)
    if a.FOVEnabled == k then
      return
    end
    a.FOVEnabled = k
    bv = nil
    jv()
    if not k then
      Dv = false
      Tv.Visible = false
    end
    LK(k and "On" or "Off", 1.5, "Enable FOV")
  end)
  wv.ui.fovVisible = X9:AddToggle("SilentAimFOVVisible", {Title = "Show FOV Circle"; Default = a.FOVVisible})
  wv.ui.fovVisible:OnChanged(function (k)
    if a.FOVVisible == k then
      return
    end
    a.FOVVisible = k
    jv()
    LK(k and "Enabled" or "Disabled", 2, "FOV Circle")
  end)
  mK = function ()
    pcall(function ()
      wv.ui.fovVisible:SetValue(a.FOVVisible)
    end)
  end
  F9(X9, "FOVKey")
  wv.ui.fovRadius = X9:AddSlider("SilentAimFOVRadius", {Title = "FOV Radius"; Default = a.FOVRadius, Min = u; Max = h; Rounding = 0})
  wv.ui.fovRadius:OnChanged(function (k)
    k = tonumber(k)
    if not k then
      return
    end
    k = math.clamp(math.floor(k + .5), u, h)
    if a.FOVRadius == k then
      return
    end
    a.FOVRadius = k
    bv = nil
    jv()
  end)
  do
    local k = {order = {}; rows = {}; observed = Fv.upgradeSeenRarity; nextScan = 0, signature = nil}
    wv.upgradePriority = k
    wv.miscTab:AddSection("Cache Card Priority", "Right")
    wv.cacheToggle = wv.miscTab:AddToggle("SilentAimAutoUpgradeCache", {Title = "Auto Cache", Default = false})
    local F = wv.miscTab.active and wv.miscTab.active.group
    if F and F.BoxHolder then
      F.BoxHolder.LayoutOrder = 10000
    end
    local B
    if F and F.Container then
      B = Instance.new("ScrollingFrame")
      B.Name = "UpgradePriorityList"
      B.LayoutOrder = 1
      B.BackgroundTransparency = 1
      B.BorderSizePixel = 0
      B.Size = UDim2.new(1, 0, 0, 264)
      B.CanvasSize = UDim2.new(0, 0, 0, 0)
      B.AutomaticCanvasSize = Enum.AutomaticSize.Y
      B.ScrollBarThickness = 4
      B.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 88)
      B.ScrollingDirection = Enum.ScrollingDirection.Y
      B.Parent = F.Container
      local k = Instance.new("UIListLayout")
      k.SortOrder = Enum.SortOrder.LayoutOrder
      k.Padding = UDim.new(0, 4)
      k.Parent = B
      task.defer(function ()
        if not o and not F.Destroyed then
          F:Resize()
        end
      end)
    end
    local X = {common = Color3.fromRGB(205, 205, 210); uncommon = Color3.fromRGB(99, 200, 120); rare = Color3.fromRGB(85, 161, 255), epic = Color3.fromRGB(190, 105, 255); legendary = Color3.fromRGB(255, 162, 58), mythic = Color3.fromRGB(255, 85, 95)}
    local function V(k, F, d)
      local B = Instance.new(k)
      B.Name = F
      B.Parent = d
      return B
    end
    local function w(k, F, d, B, X, j)
      local w = V("TextLabel", F, k)
      w.Position = d
      w.Size = B
      w.BackgroundTransparency = 1
      w.Text = X
      w.TextSize = j
      w.Font = Enum.Font.GothamSemibold
      w.TextXAlignment = Enum.TextXAlignment.Left
      w.TextTruncate = Enum.TextTruncate.AtEnd
      return w
    end
    function k.makeRow(F)
      if not B then
        return nil
      end
      local d = V("Frame", "CardRow_" .. F, B)
      d.Size = UDim2.new(1, - 4, 0, 32)
      d.BackgroundColor3 = Color3.fromRGB(19, 19, 22)
      d.BorderSizePixel = 0
      local X = V("UICorner", "Corner", d)
      X.CornerRadius = UDim.new(0, 4)
      local j = V("UIStroke", "Outline", d)
      j.Color = Color3.fromRGB(42, 42, 48)
      j.Thickness = 1
      local s = w(d, "Grip", UDim2.new(0, 9, 0, 0), UDim2.new(0, 12, 1, 0), "⋮", 15)
      s.TextColor3 = Color3.fromRGB(84, 84, 92)
      local f = w(d, "Rank", UDim2.new(0, 24, 0, 0), UDim2.new(0, 26, 1, 0), "", 12)
      f.TextColor3 = Color3.fromRGB(135, 135, 142)
      local J = w(d, "CardName", UDim2.new(0, 49, 0, 0), UDim2.new(1, - 128, 1, 0), F, 13)
      local function M(B, X, j)
        local w = V("TextButton", B, d)
        w.Position = UDim2.new(1, X, 0, 2)
        w.Size = UDim2.new(0, 34, 1, - 4)
        w.BackgroundTransparency = 1
        w.Text = ""
        w.AutoButtonColor = false
        local s = {}
        for k = 1, 2, 1 do
          local F = V("Frame", k == 1 and "LeftStroke" or "RightStroke", w)
          F.AnchorPoint = Vector2.new(.5, .5)
          F.Size = UDim2.new(0, 9, 0, 2)
          F.Position = UDim2.new(.5, k == 1 and - 3 or 3, .5, 0)
          F.Rotation = ((k == 1 and - 45 or 45)) * ((j == - 1 and 1 or - 1))
          F.BorderSizePixel = 0
          F.BackgroundColor3 = Color3.fromRGB(190, 190, 198)
          table.insert(s, F)
        end
        local f = w.Activated:Connect(function ()
          if not o then
            k.move(F, j)
          end
        end)
        return w, f, s
      end
      local t, z, i = M("MoveUp", - 72, - 1)
      local u, h, L = M("MoveDown", - 37, 1)
      return {frame = d; rank = f; name = J, up = t, down = u, upStrokes = i; downStrokes = L, connections = {z, h}}
    end
    function k.refresh()
      local F = j:FindFirstChild("Shared")
      local d = F and F:FindFirstChild("Config")
      local B = d and d:FindFirstChild("Upgrades")
      if not B or not B:IsA("ModuleScript") then
        return
      end
      local V, w = pcall(require, B)
      if not V or type(w) ~= "table" or type(w.Cards) ~= "table" then
        return
      end
      local s = {}
      local f = {}
      for k, F in pairs(w.Cards) do
        if type(k) == "string" and (#k > 0 and (#k <= 100 and type(F) == "table")) then
          s[k] = F
        end
      end
      local J = {}
      local M = {}
      for k, F in ipairs(Fv.upgradeOrder) do
        if s[F] and not M[F] then
          table.insert(J, F)
          M[F] = true
        end
      end
      for k in pairs(s) do
        if not M[k] then
          table.insert(f, k)
        end
      end
      table.sort(f, function (F, d)
        local function B(F)
          local d = s[F]
          local B = d.Legendary == true and "Legendary" or k.observed[F] or d.Rarity
          local X = type(w.Rarities) == "table" and w.Rarities[B or ""]
          return type(X) == "table" and tonumber(X.Order) or 0
        end
        local X, j = B(F), B(d)
        return X == j and F < d or X > j
      end)
      for k, F in ipairs(f) do
        table.insert(J, F)
      end
      k.order = J
      for F, d in pairs(k.rows) do
        if not s[F] then
          for O, p in ipairs(d.connections) do
            p:Disconnect()
          end
          d.frame:Destroy()
          k.rows[F] = nil
        end
      end
      for F, d in ipairs(J) do
        local B = s[d]
        local j = k.rows[d] or k.makeRow(d)
        if j then
          k.rows[d] = j
          j.frame.LayoutOrder = F
          j.rank.Text = tostring(F)
          j.name.Text = type(B.DisplayName) == "string" and B.DisplayName or (type(B.Name) == "string" and B.Name or (type(B.Title) == "string" and B.Title or ((d:gsub("(%l)(%u)", "%1 %2")):gsub("_", " "))))
          local V = B.Legendary == true and "Legendary" or k.observed[d] or (type(B.Rarity) == "string" and B.Rarity)
          local s = type(w.Rarities) == "table" and w.Rarities[V or ""]
          local f = type(s) == "table" and s.Color
          j.name.TextColor3 = typeof(f) == "Color3" and f or (type(V) == "string" and X[string.lower(V)]) or Color3.fromRGB(205, 205, 210)
          for k, d in ipairs(j.upStrokes) do
            d.BackgroundTransparency = F == 1 and .7 or .1
          end
          for k, d in ipairs(j.downStrokes) do
            d.BackgroundTransparency = F == #J and .7 or .1
          end
        end
      end
    end
    function k.move(F, d)
      local B = table.find(k.order, F)
      if not B then
        return
      end
      local X = B + d
      if X < 1 or X > #k.order then
        return
      end
      local j = table.clone(k.order)
      j[B], j[X] = j[X], j[B]
      local V = {}
      for O, p in ipairs(j) do
        V[p] = true
      end
      for k, F in ipairs(Fv.upgradeOrder) do
        if not V[F] then
          table.insert(j, F)
          V[F] = true
        end
      end
      Fv.upgradeOrder = j
      k.refresh()
      dv()
    end
    function k.observe(F)
      local d = false
      for F, B in ipairs(F) do
        if type(B) == "table" and (type(B[1]) == "string" and (#B[1] > 0 and (#B[1] <= 100 and (type(B[2]) == "string" and (#B[2] > 0 and (#B[2] <= 40 and k.observed[B[1]] ~= B[2])))))) then
          k.observed[B[1]] = B[2]
          d = true
        end
      end
      if d then
        dv()
        k.refresh()
      end
    end
    k.refresh()
    G(d.Heartbeat, function ()
      local F = os.clock()
      if F >= k.nextScan then
        k.nextScan = F + 3
        pcall(k.refresh)
      end
    end)
    table.insert(r, {Disconnect = function ()
      for k, F in pairs(k.rows) do
        for O, p in ipairs(F.connections) do
          p:Disconnect()
        end
      end
      table.clear(k.rows)
      if B then
        B:Destroy()
      end
    end
    })
  end;
  ((function ()
    local k = wv.farmTab
    k:AddSection("Auto Farm")
    local B = {enabled = false; heartbeat = nil, character = nil; root = nil; attempted = false, attachment = nil; align = nil}
    local X = k:AddToggle("SilentAimAutoFarm", {Title = "Auto Farm"; Default = false})
    local V = wv.cacheToggle
    local w = wv.grabToggle
    local s = wv.grabDropdown
    k:AddSection("Mission", "Right")
    local f = k:AddToggle("SilentAimFarmContinue", {Title = "Auto Replay"; Default = Fv.farmContinue})
    local M = k:AddToggle("SilentAimWaveContinue", {Title = "Auto Continue", Default = false})
    local t = k:AddToggle("SilentAimFastForward", {Title = "Auto Fast Forward"; Default = false})
    local z, i
    B.diag = {stage = "waiting", error = nil}
    function B.clearLanding(k, F)
      local d
      local B, X = pcall(function ()
        d = Instance.new("Part")
        d.Name = "XGOD_LandingProbe"
        d.Anchored = true
        d.CanCollide = false
        d.CanTouch = false
        d.CanQuery = false
        d.Transparency = 1
        d.Size = Vector3.new(2, 3, 2)
        d.CFrame = CFrame.new(k)
        d.Parent = workspace
        return workspace:GetPartsInPart(d, F)
      end)
      if d then
        pcall(function ()
          d:Destroy()
        end)
      end
      if not B or type(X) ~= "table" then
        B, X = pcall(function ()
          return workspace:GetPartBoundsInBox(CFrame.new(k), Vector3.new(2, 3, 2), F)
        end)
      end
      if not B or type(X) ~= "table" then
        return false
      end
      for k, F in ipairs(X) do
        if F.CanCollide then
          return false
        end
      end
      return true
    end
    function B.moveRejected(k, F, d, B, X)
      local j = X
      local V = d and d.MoveDirection
      local w = typeof(V) == "Vector3" and V.Magnitude > .05
      if w or k.moving then
        local F = tonumber(d and d.WalkSpeed) or 16
        F = math.clamp(F, 0, 100)
        local X = math.clamp(B - ((k.at or B)), 0, 1.5)
        j = math.max(j, F * X + 3)
      end
      return ((F - k.destination)).Magnitude > j
    end
    function B.moveRecord(k, F, d, B)
      local X = d and d.MoveDirection
      return {destination = k; at = F; checkAt = F + B, moving = typeof(X) == "Vector3" and X.Magnitude > .05}
    end
    local u = {hazards = {}, lances = {}, pending = nil; failures = 0, nextMove = 0, nextScan = 0, nextDanger = 0, nextWalk = 0}
    local function h()
      if u.module and u.wrapper then
        pcall(function ()
          if u.module.add == u.wrapper then
            u.module.add = u.original
          end
        end)
      end
      if u.module and u.removeWrapper then
        pcall(function ()
          if u.module.remove == u.removeWrapper then
            u.module.remove = u.removeOriginal
          end
        end)
      end
      if u.telegraph then
        for k, F in pairs(u.telegraphWrappers or {}) do
          pcall(function ()
            if u.telegraph[k] == F then
              u.telegraph[k] = u.telegraphOriginals[k]
            end
          end)
        end
      end
      u.module, u.original, u.wrapper, u.removeOriginal, u.removeWrapper = nil, nil, nil, nil, nil
      u.telegraph, u.telegraphWrappers, u.telegraphOriginals = nil, nil, nil
      u.nextTelegraph = 0
      u.hazards = {}
      u.lances = {}
      if u.lanceConn then
        u.lanceConn:Disconnect()
        u.lanceConn = nil
      end
    end
    local function L()
      if u.wrapper then
        return
      end
      local k = J:FindFirstChild("PlayerScripts")
      local F = k and k:FindFirstChild("Client")
      local d = F and F:FindFirstChild("Danger")
      if not d or not d:IsA("ModuleScript") then
        return
      end
      local X, j = pcall(require, d)
      if not X or type(j) ~= "table" or type(j.add) ~= "function" then
        return
      end
      local V = j.add
      local w = function (k, F, d, X, j, ...)
        local w = V(k, F, d, X, j, ...)
        if k ~= "Lance" and (B.enabled and (typeof(F) == "Vector3" and (type(d) == "number" and (d > 0 and d <= 250)))) then
          local B = os.clock()
          local V = type(j) == "number" and j or (type(X) == "number" and X + .15 or B + 10)
          local s = u.shapeCalling == true
          for X, j in ipairs(u.hazards) do
            if j.shape == "field" and (j.ends > B and (k == "Blast" and (math.abs(j.radius - d) < .01 and ((Vector3.new(j.position.X - F.X, 0, j.position.Z - F.Z)).Magnitude < 2 and math.abs(j.position.Y - F.Y) < 40)))) then
              s = true
              break
            end
          end
          if not s and (V > B and V <= B + 30) then
            table.insert(u.hazards, {position = F; radius = d, ends = V; token = w})
            if #u.hazards > 128 then
              table.remove(u.hazards, 1)
            end
          end
        end
        return w
      end
      local s = pcall(function ()
        j.add = w
      end)
      if s and j.add == w then
        u.module, u.original, u.wrapper = j, V, w
        if type(j.remove) == "function" then
          local k = j.remove
          local F = function (F, ...)
            for k = #u.hazards, 1, - 1 do
              if u.hazards[k].token == F and F ~= nil then
                table.remove(u.hazards, k)
              end
            end
            return k(F, ...)
          end
          if pcall(function ()
            j.remove = F
          end) and j.remove == F then
            u.removeOriginal, u.removeWrapper = k, F
          end
        end
      end
    end
    local function y()
      if u.telegraph then
        return
      end
      local k = J:FindFirstChild("PlayerScripts")
      local F = k and k:FindFirstChild("Client")
      local d = F and F:FindFirstChild("Telegraph")
      if not d or not d:IsA("ModuleScript") then
        return
      end
      local X, j = pcall(require, d)
      if not X or type(j) ~= "table" then
        return
      end
      local V, w = {}, {}
      if type(j.wave) == "function" then
        V.wave = j.wave
        w.wave = function (k, F, d, X, j, w, ...)
          if B.enabled and (typeof(k) == "Vector3" and (type(F) == "number" and (F > 0 and (type(d) == "number" and (d > 0 and (type(X) == "number" and (X > 0 and (X <= 250 and (type(j) == "number" and (j >= 0 and j <= 30)))))))))) then
            local B = os.clock() + j
            table.insert(u.hazards, {shape = "wave", position = k; radius = X, speed = F; width = d; start = B, ends = (B + X / F) + .2, owner = w})
            if #u.hazards > 128 then
              table.remove(u.hazards, 1)
            end
          end
          return V.wave(k, F, d, X, j, w, ...)
        end
      end
      for k, F in ipairs({"lane", "cone"}) do
        if type(j[F]) == "function" then
          V[F] = j[F]
          w[F] = function (k, d, X, j, w, s, ...)
            local f
            if B.enabled and (typeof(k) == "Vector3" and (typeof(d) == "Vector3" and (type(X) == "number" and (X > 0 and (X <= 250 and type(j) == "number"))))) then
              if F == "lane" and (j >= 0 and j <= 30) then
                local F = (Vector3.new(d.X - k.X, 0, d.Z - k.Z)).Magnitude
                if F > .01 and F <= 500 then
                  f = {shape = "lane", position = k; endpoint = d; radius = F; width = X, ends = (os.clock() + j) + .3; owner = w}
                end
              elseif F == "cone" and (type(w) == "number" and (j > 0 and (j <= 360 and (w >= 0 and w <= 30)))) then
                local F = (Vector3.new(d.X, 0, d.Z)).Magnitude
                if F > .01 then
                  f = {shape = "cone"; position = k, direction = d, radius = X; angle = j, ends = (os.clock() + w) + .3; owner = s}
                end
              end
            end
            if f then
              table.insert(u.hazards, f)
              if #u.hazards > 128 then
                table.remove(u.hazards, 1)
              end
            end
            u.shapeCalling = f ~= nil
            local J = table.pack(pcall(V[F], k, d, X, j, w, s, ...))
            u.shapeCalling = false
            if not J[1] then
              if f then
                local k = table.find(u.hazards, f)
                if k then
                  table.remove(u.hazards, k)
                end
              end
              error(J[2], 0)
            end
            return table.unpack(J, 2, J.n)
          end
        end
      end
      if type(j.field) == "function" then
        V.field = j.field
        w.field = function (k, F, d, X, j, w, ...)
          local s
          if B.enabled and (typeof(k) == "Vector3" and (type(F) == "number" and (F > 0 and (F <= 250 and (type(d) == "table" and (type(X) == "number" and (X > 0 and (type(j) == "number" and (j >= 0 and j <= 30))))))))) then
            s = {shape = "field", position = k; radius = F; safe = d; safeRadius = X, ends = (os.clock() + j) + .3; owner = w}
            table.insert(u.hazards, s)
            if #u.hazards > 128 then
              table.remove(u.hazards, 1)
            end
          end
          local f = table.pack(pcall(V.field, k, F, d, X, j, w, ...))
          if not f[1] then
            if s then
              local k = table.find(u.hazards, s)
              if k then
                table.remove(u.hazards, k)
              end
            end
            error(f[2], 0)
          end
          return table.unpack(f, 2, f.n)
        end
      end
      if not next(w) then
        return
      end
      for O, p in pairs(w) do
        local k = pcall(function ()
          j[O] = p
        end)
        if not k or j[O] ~= p then
          w[O] = nil
          V[O] = nil
        end
      end
      if next(w) then
        u.telegraph, u.telegraphWrappers, u.telegraphOriginals = j, w, V
      end
    end
    local function C()
      if z then
        z(false)
      end
      B.lastY, B.verticalDirection, B.oscillations, B.oscillationStart = nil, nil, 0, nil
      if B.hover then
        pcall(function ()
          B.hover:Destroy()
        end)
        B.hover = nil
      end
      B.align = nil
      if B.attachment then
        pcall(function ()
          B.attachment:Destroy()
        end)
        B.attachment = nil
      end
    end
    local function U()
      if B.cradle then
        B.cradle.resetMovement()
      end
      if B.ownedAutoShoot and (wv.ui.autoShoot and wv.ui.autoShoot.Value) then
        wv.ui.autoShoot:SetValue(false)
      end
      B.ownedAutoShoot = false
      if B.revive then
        B.revive.cancel()
      end
      if B.stats then
        pcall(B.stats.stop)
      end
      B.enabled = false
      wv.farmTrigger = false
      if B.heartbeat then
        B.heartbeat:Disconnect()
        B.heartbeat = nil
      end
      if B.resultsConn then
        B.resultsConn:Disconnect()
        B.resultsConn = nil
      end
      B.pendingResult = false
      h()
      if B.root and (B.root.Parent and B.character) then
        local k = B.character:FindFirstChildOfClass("Humanoid")
        if k then
          pcall(function ()
            k:MoveTo(B.root.Position)
          end)
        end
      end
      u.pending, u.failures, u.nextMove, u.nextScan, u.nextDanger, u.nextWalk = nil, 0, 0, 0, 0, 0
      u.warnDanger, u.warnEnemies = false, false
      C()
      B.character = nil
      B.root = nil
      B.attempted = false
    end
    wv.stopAutoFarm = U
    local function q()
      local k = workspace:GetAttribute("ZY_Phase")
      if B.lastPhase == "Over" and k ~= "Over" then
        B.replayAttempted, B.pendingResult = false, false
      end
      B.lastPhase = k
      local F = j:FindFirstChild("Remotes")
      if not B.resultsConn then
        local k = F and F:FindFirstChild("MissionResult")
        if k and (k:IsA("RemoteEvent") and k.OnClientEvent) then
          B.resultsConn = k.OnClientEvent:Connect(function (k)
            if B.stats then
              pcall(B.stats.result, k)
            end
            if B.enabled and (Fv.farmContinue and (type(k) == "table" and (k.Replay == true and not B.replayAttempted))) then
              B.pendingResult = true
            end
          end)
        end
      end
      if B.pendingResult and (Fv.farmContinue and (k == "Over" and not B.replayAttempted)) then
        local k = F and F:FindFirstChild("Replay")
        if k and (k:IsA("RemoteEvent") and J:GetAttribute("Replay") ~= "Going") then
          B.replayAttempted, B.pendingResult = true, false
          pcall(function ()
            k:FireServer()
          end)
        end
      end
    end
    local Z
    local S, n, P = false, false, {}
    local N = setmetatable({}, {__mode = "k"})
    local v, e, b, r
    local Q
    local Y, I
    local m
    local H = 0
    local function A(k)
      local F = k:GetAttribute("Taken")
      if type(F) ~= "string" then
        return false
      end
      for k in string.gmatch(F, "[^,]+") do
        if k == tostring(J.UserId) then
          return true
        end
      end
      return false
    end
    z = function (k)
      H += 1
      if m then
        N[m.model] = nil
        m = nil
      end
      Q = nil
      if v and v.holding then
        pcall(function ()
          v.prompt:InputHoldEnd()
        end)
      end
      if B.hover then
        pcall(function ()
          B.hover:Destroy()
        end)
        B.hover = nil
      end
      if B.attachment then
        pcall(function ()
          B.attachment:Destroy()
        end)
        B.attachment = nil
      end
      if v and not k then
        N[v.model] = nil
      end
      if v and (k and B.align) then
        B.align.Position = v.home
        e = {home = v.home; deadline = os.clock() + 60}
        B.lastY, B.verticalDirection, B.oscillations = nil, nil, 0
      elseif not k then
        e = nil
      end
      v = nil
    end
    local function g(k)
      local F = v and v.model
      if v and not Y then
        Y = v.home
      end
      z(false)
      if F then
        N[F] = k and true or (os.clock() + 5)
      end
      if B.align and B.root then
        B.align.Position = B.root.Position
      end
      b = 0
      I = os.clock()
    end
    local function E(k, F)
      if not k or not k:IsA("ProximityPrompt") or not k.Enabled then
        return false
      end
      if F and (F:IsA("Model") and (F:GetAttribute("Cache") == true and k:IsDescendantOf(F))) then
        return true
      end
      return k.KeyboardKeyCode == Enum.KeyCode.F and (type(k.ObjectText) == "string" and (string.lower(k.ObjectText) == "upgrade cache" and k.ActionText == "Open"))
    end
    i = function (k, F, d)
      if not B.align then
        return
      end
      local X = os.clock()
      if v then
        if not v.model.Parent or A(v.model) or (v.prompt and v.model:GetAttribute("Opened") == true) then
          g(true)
          return
        end
        if X > v.deadline or (v.prompt and ((not v.prompt.Parent or not E(v.prompt, v.model)))) then
          g(false)
          return
        end
        local k = ((F.Position - v.destination)).Magnitude <= 4
        if v.prompt and v.prompt.Parent then
          local d = v.prompt.Parent
          local B = d:IsA("Attachment") and d.WorldPosition or (d:IsA("BasePart") and d.Position)
          if typeof(B) == "Vector3" and type(v.prompt.MaxActivationDistance) == "number" then
            k = ((F.Position - B)).Magnitude <= v.prompt.MaxActivationDistance
          end
        end
        if not k then
          if v.holding then
            z(true)
          end
          return
        end
        if not v.prompt then
          v.arrived = v.arrived or X
          if X - v.arrived >= 2 then
            g(A(v.model))
          end
          return
        end
        if v.holding then
          if X >= v.holdUntil then
            pcall(function ()
              v.prompt:InputHoldEnd()
            end)
            v.holding, v.holdDone = false, true
            v.confirmUntil = X + 2
          end
          return
        end
        if v.holdDone then
          if X >= v.confirmUntil then
            g(v.model:GetAttribute("Opened") == true)
          end
          return
        end
        local d = v.prompt.HoldDuration
        local B = v.prompt.MaxActivationDistance
        local j = v.prompt.Parent
        local V = j:IsA("Attachment") and j.WorldPosition or (j:IsA("BasePart") and j.Position)
        if type(d) ~= "number" or d < 0 or d > 10 or type(B) ~= "number" or B <= 0 or not V or ((F.Position - V)).Magnitude > B then
          z(true)
          return
        end
        v.holding = true
        local w = pcall(function ()
          v.prompt:InputHoldBegin()
        end)
        if not w then
          v.holding = false
          z(true)
          return
        end
        v.holdUntil = (X + d) + .1
        return
      end
      if e then
        if ((F.Position - e.home)).Magnitude <= 4 then
          e = nil
          Y = nil
          I = nil
        elseif X > e.deadline then
          e, Y, I = nil, nil, nil
        elseif X < ((b or 0)) then
          return
        end
      end
      if m or (not S and not n) or r or X < ((b or 0)) then
        return
      end
      b = X + .25
      local V, w
      local function s(d, j, s)
        local f = N[d]
        if f == true or (type(f) == "number" and f > X) or A(d) then
          return
        end
        if type(f) == "number" then
          N[d] = nil
        end
        local J = d:GetAttribute("Land")
        if type(J) == "number" and workspace:GetServerTimeNow() < J then
          return
        end
        local M = RaycastParams.new()
        M.FilterType = Enum.RaycastFilterType.Exclude
        M.RespectCanCollide = true
        M.FilterDescendantsInstances = {k; d}
        local t = k:FindFirstChildOfClass("Humanoid")
        if not t then
          return
        end
        local z = j and (type(j.MaxActivationDistance) == "number" and j.MaxActivationDistance) or 5
        local i = j and math.clamp(z + 6, 12, 40) or 12
        local u = j and {Vector3.new(0, 0, 0); Vector3.new(3, 0, 0); Vector3.new(- 3, 0, 0), Vector3.new(0, 0, 3); Vector3.new(0, 0, - 3); Vector3.new(5, 0, 0), Vector3.new(- 5, 0, 0); Vector3.new(0, 0, 5), Vector3.new(0, 0, - 5)} or {Vector3.new(0, 0, 0)}
        local h = OverlapParams.new()
        h.FilterType = Enum.RaycastFilterType.Exclude
        h.FilterDescendantsInstances = j and {k} or {k; d}
        for k, X in ipairs(u) do
          local f = s + X
          local J = workspace:Raycast(f + Vector3.new(0, 4, 0), Vector3.new(0, - i, 0), M)
          if J and (J.Instance and (J.Instance.CanCollide and J.Normal.Y >= .7)) then
            local k = Vector3.new(f.X, (J.Position.Y + t.HipHeight) + F.Size.Y / 2, f.Z)
            local X = ((k - F.Position)).Magnitude
            if ((k - s)).Magnitude <= z and (X <= 1000 and (((not w or X < w)) and ((not j or j.RequiresLineOfSight ~= true or ((k - s)).Magnitude <= .1 or not workspace:Raycast(k, s - k, M))))) then
              local F = B.clearLanding(k, h)
              if F then
                V, w = {model = d, prompt = j; destination = k}, X
                break
              end
            end
          end
        end
      end
      if n then
        local F, d, j = {}, {}, {}
        local function V(k)
          if k and not d[k] then
            d[k] = true
            table.insert(F, k)
          end
        end
        local w = workspace:FindFirstChild("ZY_Supply")
        if w then
          for O, p in ipairs(w:GetChildren()) do
            V(p)
          end
        end
        local f, J = pcall(function ()
          return (game:GetService("CollectionService")):GetTagged("SupplyDrop")
        end)
        if f and type(J) == "table" then
          for O, p in ipairs(J) do
            V(p)
          end
        end
        if X >= ((B.cachePromptScan or 0)) then
          B.cachePromptScan = X + 2
          B.cachePrompts = {}
          for F, d in ipairs(workspace:GetDescendants()) do
            if E(d) and (d:IsDescendantOf(workspace) and not d:IsDescendantOf(k)) then
              local k = d.Parent
              local F = k and ((k:IsA("BasePart") and k or (k:IsA("Attachment") and k.Parent)))
              local X = k
              while X and (X ~= workspace and not X:IsA("Model")) do
                X = X.Parent
              end
              if not X or X == workspace or X:GetAttribute("Cache") ~= true then
                X = F
              end
              if X and ((X:IsA("Model") or X:IsA("BasePart"))) then
                table.insert(B.cachePrompts, {model = X; prompt = d})
              end
            end
          end
        end
        for k, F in ipairs(B.cachePrompts or {}) do
          if F.model.Parent and (F.prompt.Parent and (F.prompt:IsDescendantOf(workspace) and E(F.prompt))) then
            j[F.model] = F.prompt
            V(F.model)
          end
        end
        for k, F in ipairs(F) do
          if ((j[F] or (F:IsA("Model") and ((F:GetAttribute("Cache") == true or F.Name == "UpgradeCache"))))) and F:GetAttribute("Opened") ~= true then
            local k = j[F] or F:FindFirstChildWhichIsA("ProximityPrompt", true)
            local d = k and k.Parent
            if E(k, F) and d then
              local B = d:IsA("Attachment") and d.WorldPosition or (d:IsA("BasePart") and d.Position)
              if B then
                s(F, k, B)
              end
            end
          end
        end
      end
      if S and not d then
        local k = workspace:FindFirstChild("ZY_Loot")
        local F = j:FindFirstChild("Shared")
        local d = F and F:FindFirstChild("Config")
        local B = d and d:FindFirstChild("Loot")
        local X, V = false, nil
        if B and B:IsA("ModuleScript") then
          X, V = pcall(require, B)
        end
        if k and (X and (type(V) == "table" and type(V.Crates) == "table")) then
          for k, F in ipairs(k:GetChildren()) do
            local d = F:GetAttribute("Kind")
            if F:IsA("Model") and (type(d) == "string" and (type(V.Crates[d]) == "table" and (P[d] == true and ((F.PrimaryPart or F:FindFirstChild("Root")))))) then
              s(F, nil, (F:GetPivot()).Position)
            end
          end
        end
      end
      if V then
        B.diag.stage = V.prompt and "cache target" or "crate target"
        B.diag.error = nil
        N[V.model] = true
        V.home, V.deadline = Y or F.Position, X + math.min(90, 20 + w * .25)
        e = nil
        I = nil
        v = V
        B.align.Position = V.destination
      elseif not e then
        B.diag.stage = r and "collection blocked" or "scanning collection"
        if Y and (I and X - I >= 2) then
          e = {home = Y, deadline = X + 60}
          B.align.Position = Y
        end
      end
    end
    s:OnChanged(function (k)
      P = type(k) == "table" and k or {}
      if v and (not v.prompt and not P[v.model:GetAttribute("Kind")]) then
        z(true)
      end
    end)
    w:OnChanged(function (k)
      S = k == true
      if not S and (v and not v.prompt) then
        z(true)
      end
      if S then
        r, b = false, 0
        N = setmetatable({}, {__mode = "k"})
      end
      if B.cacheUpdate then
        B.cacheUpdate()
      end
    end)
    V:OnChanged(function (k)
      n = k == true
      if Z then
        Z(n)
      end
      if not n and (v and v.prompt) then
        z(true)
      end
      if n then
        r, b = false, 0
        N = setmetatable({}, {__mode = "k"})
      end
      if B.cacheUpdate then
        B.cacheUpdate()
      end
    end)
    local function c(k, F)
      local d = k - F
      return (Vector3.new(d.X, 0, d.Z)).Magnitude
    end
    local function T(k, F, d, X, j, V)
      if m then
        return
      end
      if v and (v.route and not Q) then
        while v.routeIndex <= #v.route and ((F.Position - v.route[v.routeIndex])).Magnitude <= 4 do
          v.routeIndex += 1
        end
        B.align.Position = v.route[v.routeIndex] or v.destination
      end
      if not Q then
        local d, X = pcall(i, k, F, V)
        if not d then
          z(false)
          r = true
          B.diag.stage = "collection error"
          B.diag.error = tostring(X)
          LK("Collection could not continue. Try again.", 6, "Collection")
        end
      end
      if Q then
        if X < Q.checkAt then
          return
        end
        if B.moveRejected(Q, F.Position, d, X, 2.5) then
          local k = v and v.model
          z(false)
          if k then
            N[k] = os.clock() + 5
          end
          r = true
          B.align.Position = F.Position
          B.diag.stage = "collection: server correction"
          LK("Grab movement was not held; toggle Auto Grab or Cache to retry.", 6, "Auto Grab")
          return
        end
        Q = nil
      end
      local w = B.align.Position
      local s = w - F.Position
      local f = ((v or e)) and s.Magnitude > 3
      if f and (v and (v.prompt and v.prompt.Parent)) then
        local k = v.prompt.Parent
        local d = k:IsA("Attachment") and k.WorldPosition or (k:IsA("BasePart") and k.Position)
        if typeof(d) == "Vector3" and (type(v.prompt.MaxActivationDistance) == "number" and ((F.Position - d)).Magnitude <= v.prompt.MaxActivationDistance) then
          f = false
        end
      end
      if f then
        local V = RaycastParams.new()
        V.FilterType = Enum.RaycastFilterType.Exclude
        V.RespectCanCollide = true
        V.FilterDescendantsInstances = v and {k; v.model} or {k}
        local f = OverlapParams.new()
        f.FilterType = Enum.RaycastFilterType.Exclude
        f.FilterDescendantsInstances = ((v and v.prompt)) and {k} or V.FilterDescendantsInstances
        local J = workspace:Raycast(w + Vector3.new(0, 3, 0), Vector3.new(0, - 9, 0), V)
        local M = J and (J.Instance and (J.Instance.CanCollide and (J.Normal.Y >= .7 and s.Magnitude <= 1000)))
        local t
        if M then
          t = Vector3.new(w.X, (J.Position.Y + d.HipHeight) + F.Size.Y / 2, w.Z)
          M = math.abs(t.Y - w.Y) <= 3 and j(t) >= 0
        end
        if M then
          M = B.clearLanding(t, f)
        end
        if not M then
          local k = v and v.model
          z(false)
          if k then
            N[k] = os.clock() + 5
          end
          B.align.Position = F.Position
          return
        end
        F.CFrame = F.CFrame + ((t - F.Position))
        Q = B.moveRecord(t, X, d, .35)
      end
    end
    function B.evacOwnsMovement(k)
      return B.cradle and (((B.cradle.evacEnabled or B.enabled)) and ((k == "Escape" or k == "Inbound" or k == "Board")))
    end
    function B.cacheUpdate()
      if B.cacheWatcher then
        B.cacheWatcher:Disconnect()
        B.cacheWatcher = nil
      end
      if (not n and not S) or o then
        if not B.enabled then
          z(false)
          Y = nil
          I = nil
        end
        return
      end
      B.cacheWatcher = d.Heartbeat:Connect(function ()
        if o or B.enabled then
          return
        end
        local k = workspace:GetAttribute("ZY_Map")
        if B.collectionMap ~= k then
          z(false)
          e = nil
          Y = nil
          I = nil
          B.collectionMap = k
          r = false
          b = 0
          N = setmetatable({}, {__mode = "k"})
          B.diag.stage = "map changed: collection reset"
          B.diag.error = nil
        end
        local F = workspace:GetAttribute("ZY_Phase")
        if B.evacOwnsMovement(F) or (B.revive and B.revive.player) or J:GetAttribute("Downed") or J:GetAttribute("Extracted") then
          if v or e then
            z(false)
            Y = nil
            I = nil
          end
          return
        end
        local d = J.Character
        local X = d and d:FindFirstChild("HumanoidRootPart")
        local j = d and d:FindFirstChildOfClass("Humanoid")
        if not X or not X.Parent or X.Anchored or not j or type(j.Health) ~= "number" or j.Health <= 0 then
          z(false)
          return
        end
        if B.character ~= d or B.root ~= X then
          z(false)
          Y = nil
          I = nil
          B.character = d
          B.root = X
          B.align = nil
        end
        if not B.align then
          B.align = {Position = X.Position}
        end
        local V, s = pcall(T, d, X, j, os.clock(), function ()
          return math.huge
        end, false)
        if not V then
          B.diag.stage = "collection error"
          B.diag.error = tostring(s)
          if n then
            wv.cacheToggle:SetValue(false)
          end
          if S then
            w:SetValue(false)
          end
          LK("Auto Cache / Collect Crates stopped after an error.", 6, "Collection")
        end
      end)
    end
    B.cacheUpdate()
    local function l()
      if not B.enabled or o then
        return
      end
      if B.stats then
        pcall(B.stats.step)
      end
      pcall(q)
      local k = J.Character
      local F = k and k:FindFirstChild("HumanoidRootPart")
      local d = k and k:FindFirstChildOfClass("Humanoid")
      if k ~= B.character or F ~= B.root then
        C()
        u.pending = nil
        u.failures = 0
        if B.cradle then
          B.cradle.resetMovement()
        end
        r = false
        b = 0
        Y = nil
        I = nil
        B.character, B.root = k, F
      end
      if not k or not F or not F.Parent or not d or type(d.Health) ~= "number" or d.Health <= 0 then
        C()
        u.pending = nil
        return
      end
      if F.Anchored then
        return
      end
      local V = os.clock()
      local w = workspace:GetAttribute("ZY_Phase")
      local s = workspace:GetAttribute("ZY_Map")
      if B.collectionMap ~= s then
        z(false)
        e = nil
        Y = nil
        I = nil
        B.collectionMap = s
        r = false
        b = 0
        N = setmetatable({}, {__mode = "k"})
        if B.revive then
          B.revive.cancel()
          B.revive.blocked = false
          B.revive.nextTry = 0
        end
      end
      if B.grabPhase == "Break" and w ~= "Break" then
        r = false
        b = 0
      end
      B.grabPhase = w
      if B.cradle and B.evacOwnsMovement(w) then
        local X, j = pcall(B.cradle.step, k, F, d, V, function ()
          return math.huge
        end)
        if not X then
          B.diag.stage = "evac error"
          B.diag.error = tostring(j)
        elseif j then
          u.pending = nil
          return
        end
      elseif B.revive and B.revive.enabled then
        local X, j = pcall(B.revive.step, k, F, d, V, function ()
          return math.huge
        end)
        if not X then
          B.diag.stage = "revive error"
          B.diag.error = tostring(j)
        elseif j then
          u.pending = nil
          return
        end
      end
      if not u.wrapper and V >= u.nextDanger then
        u.nextDanger = V + 3
        L()
        if not u.wrapper and not u.warnDanger then
          u.warnDanger = true
        end
      end
      if not u.telegraph and V >= ((u.nextTelegraph or 0)) then
        u.nextTelegraph = V + 3
        y()
      end
      if not u.lanceConn then
        local k = j:FindFirstChild("Remotes")
        local F = k and k:FindFirstChild("ZombieEvent")
        if F and F:IsA("RemoteEvent") then
          u.lanceConn = F.OnClientEvent:Connect(function (k, F, d, B)
            if F == nil then
              return
            end
            if k == "Die" or k == "Blast" then
              for k = #u.hazards, 1, - 1 do
                if u.hazards[k].owner == F then
                  table.remove(u.hazards, k)
                end
              end
            end
            if k == "Lance" and d == J.Character then
              u.lances[F] = {ends = (os.clock() + math.clamp(tonumber(B) or 2, .1, 10)) + .5, handled = false}
            elseif k == "Lock" and (u.lances[F] and typeof(d) == "Vector3") then
              u.lances[F].target = d
              u.lances[F].handled = false
            elseif k == "Spike" or k == "Struck" then
              u.lances[F] = nil
            end
          end)
        end
      end
      if u.pending and V >= u.pending.checkAt then
        if B.moveRejected(u.pending, F.Position, d, V, 4) then
          u.failures += 1
          if u.failures >= 2 then
            U()
            if X then
              X:SetValue(false)
            end
            LK("Ground dodge stopped: movement was not held.", 7, "Auto Farm")
            return
          end
        else
          u.failures = 0
        end
        u.pending = nil
      end
      if V < u.nextScan then
        return
      end
      u.nextScan = V + .1 for k = #u.hazards, 1, - 1 do
        if u.hazards[k].ends <= V then
          table.remove(u.hazards, k)
        end
      end
      local f, M = {}, wv.modules.zr if ((type(M) ~= "table" or type(M.targets) ~= "function")) and not u.warnEnemies then
        u.warnEnemies = true
      end
      if type(M) == "table" and type(M.targets) == "function" then
        u.warnEnemies = false
        local k = {}
        local d, B = pcall(M.targets, k)
        if d then
          for k, d in ipairs(type(B) == "table" and B or k) do
            local B = d.position
            if typeof(B) ~= "Vector3" then
              local k = d.body and (d.body.parts and d.body.parts.Head)
              B = k and (k.Parent and k.Position)
            end
            if typeof(B) == "Vector3" and math.abs(B.Y - F.Position.Y) <= 12 then
              table.insert(f, B)
            end
          end
        end
      end
      local t = {} for k, d in pairs(u.lances) do
        if d.ends <= V then
          u.lances[k] = nil
        elseif not d.handled and (M and type(M.find) == "function") then
          local B, X = pcall(M.find, k)
          local j = B and (X and (X.body and (X.body.lance and X.body.lance.tip)))
          local V = j and j.WorldPosition
          local w = d.target or F.Position
          if typeof(V) == "Vector3" and typeof(w) == "Vector3" then
            table.insert(t, {from = V; target = w, entry = d})
          end
        end
      end
      local function i(k, F)
        local d, B = F.from.X, F.from.Z
        local X, j = F.target.X - d, F.target.Z - B
        local V = X * X + j * j
        local w = V > 0 and math.clamp(((((k.X - d)) * X + ((k.Z - B)) * j)) / V, 0, 1 + 20 / math.sqrt(V)) or 0
        local s, f = k.X - ((d + X * w)), k.Z - ((B + j * w))
        return math.sqrt(s * s + f * f)
      end
      local function h(k)
        local F = math.huge
        for d, B in ipairs(f) do
          F = math.min(F, c(k, B) - 12)
        end
        for d, B in ipairs(u.hazards) do
          if math.abs(k.Y - B.position.Y) <= math.max(12, B.radius * 1.3 + 2.5) then
            local d = c(k, B.position)
            local X = (d - B.radius) - 2
            if B.shape == "field" then
              for F, d in ipairs(B.safe) do
                if typeof(d) == "Vector3" and math.abs(k.Y - d.Y) < 8 then
                  X = math.max(X, (B.safeRadius - 2) - c(k, d))
                end
              end
            elseif B.shape == "lane" or B.shape == "cone" then
              local F, j
              if B.shape == "lane" then
                F, j = B.endpoint.X - B.position.X, B.endpoint.Z - B.position.Z
              else
                F, j = B.direction.X, B.direction.Z
              end
              local V = math.sqrt(F * F + j * j)
              local w, s = k.X - B.position.X, k.Z - B.position.Z
              local f = ((w * F + s * j)) / V
              local J = math.abs(w * j - s * F) / V
              if B.shape == "lane" then
                X = math.max(- f - 2, (f - V) - 2, (J - B.width / 2) - 2)
              elseif B.angle < 180 then
                X = math.max(- f - 2, (d - B.radius) - 2, (J - f * math.tan(math.rad(B.angle / 2))) - 2)
              else
                X = (d - B.radius) - 2
              end
            elseif B.shape == "wave" then
              local k = math.min(B.radius, math.max(0, (((V - B.start) + .65)) * B.speed))
              local F = (((V - B.start)) * B.speed - B.width) - 2
              if V + .65 < B.start or F > B.radius then
                X = math.huge
              else
                X = math.max(F - d, (d - k) - 2)
              end
            end
            F = math.min(F, X)
          end
        end
        for d, B in ipairs(t) do
          F = math.min(F, i(k, B) - 5)
        end
        return F
      end
      local Z = h(F.Position)
      if Z < 0 and B.revive then
        B.revive.cancel()
      end
      if Z < 0 and ((v or e or m)) then
        z(false)
        e = nil
        Y = nil
        I = nil
        B.align = {Position = F.Position}
        pcall(function ()
          d:MoveTo(F.Position)
        end)
      end
      if Z < 0 and (V >= u.nextMove and not u.pending) then
        local X = F.Position
        local j = RaycastParams.new()
        j.FilterType = Enum.RaycastFilterType.Exclude
        j.FilterDescendantsInstances = {k}
        j.RespectCanCollide = true
        local w, s, f
        local J = 6
        for k, F in ipairs(u.hazards) do
          if math.abs(X.Y - F.position.Y) <= math.max(12, F.radius * 1.3 + 2.5) and c(X, F.position) < F.radius + 2 then
            J = math.max(J, math.min(64, (F.radius + 4) + c(X, F.position)))
          end
        end
        local M = {6; 12; 24; 40, 64}
        if J > 6 then
          table.insert(M, J)
        end
        for k, B in ipairs(M) do
          for k = 0, 15, 1 do
            local V = (k * math.pi) / 8
            local J = Vector3.new(math.cos(V) * B, 0, math.sin(V) * B)
            local M = workspace:Raycast((X + J) + Vector3.new(0, 3, 0), Vector3.new(0, - 9, 0), j)
            if M and (M.Instance and (M.Instance.CanCollide and M.Normal.Y >= .7)) then
              local k = (M.Position.Y + ((d.HipHeight or 2))) + F.Size.Y / 2
              local B = Vector3.new(X.X + J.X, k, X.Z + J.Z)
              local V = B - X
              if math.abs(V.Y) <= 3 and (not workspace:Raycast(X, V, j) and not workspace:Raycast(B, Vector3.new(0, 3, 0), j)) then
                local k = h(B)
                if k > Z + .5 and ((not s or (k >= 0 and s < 0) or (k >= 0 and (s >= 0 and V.Magnitude < f)) or (k < 0 and (s < 0 and k > s)))) then
                  w, s, f = B, k, V.Magnitude
                end
              end
            end
          end
        end
        if w then
          if v then
            z(false)
          end
          e = nil
          B.align = {Position = w}
          pcall(function ()
            d:MoveTo(X)
          end)
          F.CFrame = F.CFrame + ((w - X))
          if B.cradle then
            B.cradle.dodged(V)
          end
          if B.revive then
            B.revive.cancel()
          end
          for k, F in ipairs(t) do
            if i(X, F) < 5 and i(w, F) >= 5 then
              F.entry.handled = true
            end
          end
          u.nextMove = V + .45
          u.pending = B.moveRecord(w, V, d, .35)
          return
        end
        u.nextMove = V + .4
        return
      end
      if u.pending or Z < 0 then
        return
      end
      if B.revive and not B.evacOwnsMovement(w) then
        local X, j = pcall(B.revive.step, k, F, d, V, h)
        if not X then
          wv.reviveToggle:SetValue(false)
          LK("Auto Revive stopped after an error.", 6, "Auto Revive")
        elseif j then
          return
        end
      elseif B.revive then
        B.revive.cancel()
      end
      if B.cradle then
        local j, w = pcall(B.cradle.step, k, F, d, V, h)
        if not j then
          U()
          X:SetValue(false)
          LK("Auto Farm stopped after a mission error.", 6, "Auto Farm")
        elseif w then
          return
        end
      end
      if not B.align then
        B.align = {Position = F.Position}
      end
      T(k, F, d, V, h, false)
    end
    do
      local k = {evacEnabled = false; nextMove = 0, attempts = 0}
      B.cradle = k
      local F = {Advance = true, Fight = true; Plant = true; Override = true; Hive = true, Boss = true; Assault = true, Defend = true, Sneak = true}
      local function X()
        if k.hold then
          pcall(function ()
            k.hold:InputHoldEnd()
          end)
          k.hold = nil
        end
        k.holdUntil = nil
      end
      function k.resetMovement()
        X()
        k.pending = nil
        k.nextMove = 0
        k.attempts = 0
        k.blocked = false
        k.lastGoal = nil
        k.lastPhase = nil
        k.boardTries = 0
        k.entranceDirection = nil
        k.entranceDone = false
        k.exitClearAt = nil
        k.missingExitAt = nil
      end
      function k.cancel()
        X()
        k.pending = nil
      end
      function k.dodged(F)
        X()
        k.pending = nil
        k.nextMove = F + 2
      end
      local function V()
        local k = J:FindFirstChild("PlayerScripts")
        local F = k and k:FindFirstChild("Client")
        local d = F and F:FindFirstChild("Mission")
        if not d or not d:IsA("ModuleScript") then
          return nil
        end
        local B, X = pcall(require, d)
        return B and (type(X) == "table" and X) or nil
      end
      local function w()
        local k = workspace:GetAttribute("ZY_Map")
        local F = type(k) == "string" and workspace:FindFirstChild(k)
        local d = F and ((F:FindFirstChild("LandingZone") or F:FindFirstChild("LandingZone", true)))
        return d and (d:IsA("BasePart") and d) or nil
      end
      local function s(k, F)
        if not k then
          return nil
        end
        local d, B = pcall(function ()
          local d = 10
          local B = j:FindFirstChild("Shared")
          local X = B and B:FindFirstChild("Config")
          local V = X and X:FindFirstChild("Missions")
          if V and V:IsA("ModuleScript") then
            local k, F = pcall(require, V)
            local B = k and (type(F) == "table" and F[workspace:GetAttribute("ZY_Mission") or ""])
            if type(B) == "table" and type(B.BoardReach) == "number" then
              d = B.BoardReach
            end
          end
          local w = k.CFrame:PointToObjectSpace(F)
          local s = k.Size / 2
          return math.abs(w.X) <= s.X + d and (math.abs(w.Z) <= s.Z + d and (w.Y >= - s.Y - 4 and w.Y <= s.Y + d))
        end)
        if d then
          return B
        end
        return nil
      end
      local function f()
        return workspace:FindFirstChild("Island")
      end
      local function M(k, F)
        if F ~= "Override" then
          return k
        end
        local d = f()
        local B = d and d:FindFirstChild("Objectives")
        local X = B and B:FindFirstChild("Samples")
        local j = X and X:FindFirstChild("Switch")
        if j and (j:IsA("BasePart") and (typeof(k) == "Vector3" and ((j.Position - k)).Magnitude <= 25)) then
          return j.Position
        end
        return k
      end
      local function t(k, F, d)
        if d ~= "Advance" or typeof(F) ~= "Vector3" then
          return F
        end
        local B = workspace:GetAttribute("ZY_Map")
        local X = type(B) == "string" and workspace:FindFirstChild(B)
        local j = X and X:FindFirstChild("Route")
        if not j then
          return F
        end
        local V = {}
        for k, F in ipairs(j:GetChildren()) do
          local d = tonumber(F.Name)
          if d and F:IsA("BasePart") then
            table.insert(V, {index = d; position = F.Position})
          end
        end
        table.sort(V, function (k, F)
          return k.index < F.index
        end)
        if #V < 2 then
          return F
        end
        local w, s, f, J = nil, nil, math.huge, math.huge
        for d, B in ipairs(V) do
          local X = ((B.position - k.Position)).Magnitude
          local j = ((B.position - F)).Magnitude
          if X < f then
            w, f = d, X
          end
          if j < J then
            s, J = d, j
          end
        end
        if not w or not s or J > 45 or f > 80 or w >= s then
          return F
        end
        return V[w + 1].position
      end
      local function i(k, F, d, X, j, V, w, f)
        local J = V and {Vector3.new(24, 0, 0), Vector3.new(- 24, 0, 0); Vector3.new(0, 0, 24); Vector3.new(0, 0, - 24)} or {Vector3.new(0, 0, 0), Vector3.new(6, 0, 0); Vector3.new(- 6, 0, 0); Vector3.new(0, 0, 6); Vector3.new(0, 0, - 6), Vector3.new(12, 0, 0); Vector3.new(- 12, 0, 0), Vector3.new(0, 0, 12), Vector3.new(0, 0, - 12)}
        local M = RaycastParams.new()
        M.FilterType = Enum.RaycastFilterType.Exclude
        M.FilterDescendantsInstances = {d}
        M.RespectCanCollide = true
        local t = OverlapParams.new()
        t.FilterType = Enum.RaycastFilterType.Exclude
        t.FilterDescendantsInstances = {d}
        for d, V in ipairs(J) do
          local J = k + V
          local z = workspace:Raycast(J + Vector3.new(0, f and 2 or 40, 0), Vector3.new(0, f and - 20 or - 100, 0), M)
          if z and (z.Instance and (z.Instance.CanCollide and (z.Normal.Y >= .7 and math.abs(z.Position.Y - k.Y) <= ((f and 14 or 40))))) then
            local k = Vector3.new(J.X, (z.Position.Y + ((X.HipHeight or 2))) + F.Size.Y / 2, J.Z)
            local d = B.clearLanding(k, t)
            if d and (j(k) >= 0 and ((not w or s(w, k) ~= false))) then
              return k
            end
          end
        end
      end
      local function u(F, d, B, j, V)
        if F ~= "Plant" and F ~= "Override" then
          X()
          return
        end
        if k.hold then
          if j >= k.holdUntil then
            X()
          end
          return
        end
        if j < ((k.nextPrompt or 0)) or ((k.promptAttempts or 0)) >= 2 then
          return
        end
        k.nextPrompt = j + .5
        local w = workspace:GetDescendants()
        for X, w in ipairs(w) do
          if w:IsA("ProximityPrompt") and (w.Enabled and w.KeyboardKeyCode == Enum.KeyCode.F) then
            local X = string.lower(tostring(w.ActionText or ""))
            local s = (F == "Plant" and X:find("plant", 1, true)) or (F == "Override" and X:find("override", 1, true))
            if V and F == "Override" then
              local k = f()
              local F = k and k:FindFirstChild("Objectives")
              local d = F and F:FindFirstChild("Samples")
              if X:find("sample", 1, true) or (d and w:IsDescendantOf(d)) then
                s = true
              end
            end
            local J = w.Parent
            local M = J and (((J:IsA("Attachment") and J.WorldPosition) or (J:IsA("BasePart") and J.Position)))
            local t = w.MaxActivationDistance
            local z = w.HoldDuration
            if s and (typeof(M) == "Vector3" and (((M - d)).Magnitude <= 20 and (type(t) == "number" and (t > 0 and (((M - B.Position)).Magnitude <= t and (type(z) == "number" and (z >= 0 and z <= 10))))))) then
              local F = pcall(function ()
                w:InputHoldBegin()
              end)
              if F then
                k.hold = w
                k.holdUntil = (j + z) + .1
                k.promptAttempts = ((k.promptAttempts or 0)) + 1
                k.nextPrompt = (j + z) + 2
              end
              return
            end
          end
        end
      end
      function k.step(d, j, f, h, L)
        local y = workspace:GetAttribute("ZY_Phase")
        local C = y == "Escape" or y == "Inbound" or y == "Board"
        local U = workspace:GetAttribute("ZY_Mission")
        local q = B.enabled and (type(U) == "string" and (U ~= "" and U ~= "Lobby"))
        local Z = q and U == "Cradle"
        local S = q and U == "Island"
        local n = workspace:GetAttribute("ZY_Map")
        if U ~= k.lastMission or n ~= k.lastMap then
          k.resetMovement()
          k.warnZone = false
          k.lastMission = U
          k.lastMap = n
        end
        if o or not ((q or (k.evacEnabled and C))) then
          k.cancel()
          k.lastPhase = nil
          k.lastGoal = nil
          k.blocked = false
          return false
        end
        if J:GetAttribute("Downed") or J:GetAttribute("Extracted") then
          k.cancel()
          return false
        end
        local P = workspace:GetAttribute("ZY_Phase")
        local N = ((P == "Inbound" or P == "Board")) and w() or nil
        if C then
          B.diag.stage = N and "evac zone found" or "evac waiting for zone/objective"
        end
        local v = N and N.Position or (((P == "Escape" or F[P] or (q and ((P == "Hold" or P == "Fuse"))))) and workspace:GetAttribute("ZY_ObjectivePos"))
        if U == "Cradle" and (C and (typeof(v) == "Vector3" and (((not N or s(N, j.Position) ~= true)) and ((v - j.Position)).Magnitude > 7))) then
          local F = workspace:FindFirstChild("Cradle")
          local d = F and F:FindFirstChild("Objectives")
          local B = d and d:FindFirstChild("ExitDoors")
          local X = false
          if B then
            local F = RaycastParams.new()
            F.FilterType = Enum.RaycastFilterType.Include
            F.FilterDescendantsInstances = {B}
            F.RespectCanCollide = true
            local d, j = pcall(function ()
              return workspace:Raycast(Vector3.new(- 70, 3, 3908), Vector3.new(- 16, 0, 0), F) or workspace:Raycast(Vector3.new(- 70, 3, 3912), Vector3.new(- 16, 0, 0), F)
            end)
            X = d and not j
            k.missingExitAt = nil
          else
            k.missingExitAt = k.missingExitAt or h
            X = h - k.missingExitAt >= 5
          end
          if not X then
            k.exitClearAt = nil
            k.cancel()
            return true
          end
          if not k.exitClearAt then
            k.exitClearAt = h
            k.cancel()
            return true
          end
          if h - k.exitClearAt < 1 then
            k.cancel()
            return true
          end
        else
          k.exitClearAt = nil
          k.missingExitAt = nil
        end
        if S and typeof(v) == "Vector3" then
          v = M(v, P)
        end
        if P == "Boss" and (typeof(v) ~= "Vector3" and (wv.modules.zr and type(wv.modules.zr.targets) == "function")) then
          local k = {}
          local F, d = pcall(wv.modules.zr.targets, k)
          if F then
            for k, F in ipairs(type(d) == "table" and d or k) do
              if type(F.cfg) == "table" and (((F.cfg.Boss == true or F.cfg.Drawer ~= nil)) and typeof(F.position) == "Vector3") then
                v = F.position
                break
              end
            end
          end
        end
        if P ~= k.lastPhase or (typeof(v) == "Vector3" and (k.lastGoal and ((v - k.lastGoal)).Magnitude > 16)) then
          X()
          k.pending = nil
          k.blocked = false
          k.nextMove = 0
          k.promptAttempts = 0
          k.nextPrompt = 0
          k.boardTries = 0
          k.entranceDirection = nil
          k.entranceDone = false
          k.lastPhase = P
          k.lastGoal = typeof(v) == "Vector3" and v or nil
        elseif not k.lastGoal and typeof(v) == "Vector3" then
          k.lastGoal = v
        end
        if k.pending then
          if h < k.pending.checkAt then
            return true
          end
          if B.moveRejected(k.pending, j.Position, f, h, 6) then
            k.pending = nil
            k.blocked = true
            B.diag.stage = "evac/objective: server correction"
            LK("Objective teleport was not held; toggle the mission automation to retry.", 6, "Mission automation")
            return true
          end
          k.pending = nil
        end
        if k.blocked then
          return true
        end
        if typeof(v) ~= "Vector3" then
          X()
          if ((P == "Inbound" or P == "Board")) and (not N and not k.warnZone) then
            k.warnZone = true
            LK("Landing zone unavailable; waiting for the map to provide it.", 6, "Auto Evac")
          end
          return false
        end
        k.warnZone = false
        if q and not Z then
          v = t(j, v, P)
        end
        if P == "Board" and N then
          local F = V()
          if F and (F.boardable == true and (h >= ((k.nextBoard or 0)) and ((k.boardTries or 0)) < 3)) then
            local F = wv.netRemote("Board")
            if F and F:IsA("RemoteEvent") then
              k.boardTries = ((k.boardTries or 0)) + 1
              k.nextBoard = h + 2
              pcall(function ()
                F:FireServer()
              end)
            end
          end
          if F and F.boardable == true then
            return true
          end
        end
        local b = workspace:GetAttribute("ZY_Objective")
        local a = Z and (type(b) == "string" and string.find(string.lower(b), "get into the containment dome", 1, true) ~= nil)
        if a and not k.entranceDirection then
          local F = v - j.Position
          local d = Vector3.new(F.X, 0, F.Z)
          if d.Magnitude > 3 then
            k.entranceDirection = d.Unit
          end
        end
        if a and (not k.entranceDone and ((j.Position - v)).Magnitude <= 12) then
          if h < k.nextMove then
            return true
          end
          local F = k.entranceDirection
          if not F then
            local k = j.CFrame.LookVector
            local d = k and Vector3.new(k.X, 0, k.Z)
            if d and d.Magnitude > .5 then
              F = d.Unit
            end
          end
          if F then
            local X = i(v + F * 24, j, d, f, L, false)
            local V = RaycastParams.new()
            V.FilterType = Enum.RaycastFilterType.Exclude
            V.FilterDescendantsInstances = {d}
            V.RespectCanCollide = true
            if X and (((X - j.Position)).Magnitude > 4 and (math.abs(X.Y - j.Position.Y) <= 4 and (not workspace:Raycast(j.Position, X - j.Position, V) and not workspace:Raycast(j.Position + Vector3.new(0, 2, 0), X - j.Position, V)))) then
              z(false)
              e = nil
              Y = nil
              I = nil
              B.align = {Position = X}
              pcall(function ()
                f:MoveTo(j.Position)
              end)
              j.CFrame = j.CFrame + ((X - j.Position))
              k.pending = B.moveRecord(X, h, f, .65)
              k.nextMove = h + 3
              k.entranceDone = true
              return true
            end
          end
          k.nextMove = h + 2
          return true
        end
        if a and k.entranceDone then
          return true
        end
        local r = a and 9 or (P == "Boss" and 38 or (((P == "Inbound" or P == "Board")) and 7 or (S and (((P == "Override" or P == "Advance")) and 4) or 9)))
        local Q = N and s(N, j.Position)
        local G = Q == false or (Q == nil and ((j.Position - v)).Magnitude > r)
        if G and h >= k.nextMove then
          local F = i(v, j, d, f, L, P == "Boss" and not a, N, N ~= nil or (S and (P ~= "Inbound" and P ~= "Board")))
          if not F then
            B.diag.stage = "evac/objective: no safe landing"
          end
          if F and ((F - j.Position)).Magnitude > ((N and 1 or 4)) then
            B.diag.stage = "evac/objective teleport"
            B.diag.error = nil
            z(false)
            e = nil
            Y = nil
            I = nil
            B.align = {Position = F}
            pcall(function ()
              f:MoveTo(j.Position)
            end)
            j.CFrame = j.CFrame + ((F - j.Position))
            k.pending = B.moveRecord(F, h, f, .65)
            k.nextMove = h + 3
            return true
          end
          k.nextMove = h + 2
        end
        u(P, v, j, h, S)
        return P == "Escape" or P == "Inbound" or P == "Board" or k.hold ~= nil
      end
      function k.shutdown()
        k.resetMovement()
      end
      wv.evacToggle:OnChanged(function (F)
        k.evacEnabled = F == true
        if k.evacWatcher then
          k.evacWatcher:Disconnect()
          k.evacWatcher = nil
        end
        if not k.evacEnabled then
          if not B.enabled then
            k.resetMovement()
          end
          return
        end
        if not o then
          k.evacWatcher = d.Heartbeat:Connect(function ()
            if o or B.enabled then
              return
            end
            local F = workspace:GetAttribute("ZY_Phase")
            if F ~= "Escape" and (F ~= "Inbound" and F ~= "Board") then
              return
            end
            local d = J.Character
            local X = d and d:FindFirstChild("HumanoidRootPart")
            local j = d and d:FindFirstChildOfClass("Humanoid")
            if not X or not X.Parent or X.Anchored or not j or type(j.Health) ~= "number" or j.Health <= 0 then
              return
            end
            local V = pcall(k.step, d, X, j, os.clock(), function ()
              return math.huge
            end)
            if not V then
              wv.evacToggle:SetValue(false)
              LK("Auto Evac stopped after an error.", 6, "Auto Evac")
            end
          end)
        end
      end)
    end
    do
      local k = {enabled = false; nextScan = 0; nextTry = 0}
      B.revive = k
      function k.cancel()
        if k.hold and k.started then
          pcall(function ()
            k.hold:InputHoldEnd()
          end)
        end
        k.started = false
        k.hold = nil
        k.player = nil
        k.pending = nil
        k.untilTime = nil
      end
      function k.shutdown()
        k.cancel()
        k.enabled = false
        if k.conn then
          k.conn:Disconnect()
          k.conn = nil
        end
      end
      function k.step(d, X, j, V, w)
        if not k.enabled or o or k.blocked or J:GetAttribute("Downed") or J:GetAttribute("Extracted") then
          k.cancel()
          return false
        end
        if k.player then
          local F = k.player
          local d = k.hold
          if not F.Parent or F:GetAttribute("Downed") ~= true or not F.Character or not d or not d.Parent or not d.Enabled then
            k.cancel()
            k.nextTry = V + 1
            return false
          end
          if k.pending then
            if V < k.pending.checkAt then
              return true
            end
            if B.moveRejected(k.pending, X.Position, j, V, 6) then
              k.cancel()
              k.blocked = true
              B.diag.stage = "revive: server correction"
              LK("Revive teleport was not held; toggle Auto Revive to retry.", 6, "Auto Revive")
              return false
            end
            k.pending = nil
          end
          local w = d.Parent
          local s = w:IsA("Attachment") and w.WorldPosition or (w:IsA("BasePart") and w.Position)
          if typeof(s) ~= "Vector3" or ((X.Position - s)).Magnitude > d.MaxActivationDistance then
            k.cancel()
            k.nextTry = V + 2
            return false
          end
          if not k.untilTime then
            local F = d.HoldDuration
            if type(F) ~= "number" or F < 0 or F > 30 then
              k.cancel()
              k.nextTry = V + 2
              return false
            end
            local B = pcall(function ()
              d:InputHoldBegin()
            end)
            if not B then
              k.cancel()
              k.nextTry = V + 2
              return false
            end
            k.untilTime = (V + F) + .1
            k.started = true
          elseif V >= k.untilTime then
            pcall(function ()
              d:InputHoldEnd()
            end)
            k.started = false
            k.hold = nil
            k.player = nil
            k.untilTime = nil
            k.nextTry = V + 3
            return false
          end
          return true
        end
        if V < k.nextTry or V < k.nextScan then
          return false
        end
        k.nextScan = V + .5
        local s, f, M, t
        for k, F in ipairs(F:GetPlayers()) do
          local d = F.Character
          if F ~= J and (F:GetAttribute("Downed") == true and (d and d.Parent)) then
            local k = d:FindFirstChild("Revive", true)
            local B = k and k.Parent
            local j = B and (((B:IsA("Attachment") and B.WorldPosition) or (B:IsA("BasePart") and B.Position)))
            local V = k and k.MaxActivationDistance
            if k and (k:IsA("ProximityPrompt") and (k.Enabled and (typeof(j) == "Vector3" and (type(V) == "number" and V >= 3)))) then
              local d = ((X.Position - j)).Magnitude
              if d <= 1000 and ((not t or d < t)) then
                s, f, M, t = F, k, j, d
              end
            end
          end
        end
        if not s then
          return false
        end
        B.diag.stage = "revive target"
        B.diag.error = nil
        local i = X.Position
        if t > f.MaxActivationDistance - 1 then
          local F = RaycastParams.new()
          F.FilterType = Enum.RaycastFilterType.Exclude
          F.FilterDescendantsInstances = {d; s.Character}
          F.RespectCanCollide = true
          local J = OverlapParams.new()
          J.FilterType = Enum.RaycastFilterType.Exclude
          J.FilterDescendantsInstances = F.FilterDescendantsInstances
          i = nil
          for k, d in ipairs({Vector3.new(3, 0, 0); Vector3.new(- 3, 0, 0), Vector3.new(0, 0, 3), Vector3.new(0, 0, - 3), Vector3.new(5, 0, 0), Vector3.new(- 5, 0, 0); Vector3.new(0, 0, 5), Vector3.new(0, 0, - 5); Vector3.new(3, 0, 3); Vector3.new(- 3, 0, 3), Vector3.new(3, 0, - 3); Vector3.new(- 3, 0, - 3)}) do
            local V = M + d
            local s = workspace:Raycast(V + Vector3.new(0, 5, 0), Vector3.new(0, - 14, 0), F)
            if s and (s.Instance and (s.Instance.CanCollide and s.Normal.Y >= .7)) then
              local k = Vector3.new(V.X, (s.Position.Y + ((j.HipHeight or 2))) + X.Size.Y / 2, V.Z)
              local F = B.clearLanding(k, J)
              if F and (((k - M)).Magnitude <= f.MaxActivationDistance - .5 and w(k) >= 0) then
                i = k
                break
              end
            end
          end
          if not i then
            B.diag.stage = "revive: no safe landing"
            k.nextTry = V + 2
            return false
          end
        end
        z(false)
        e = nil
        Y = nil
        I = nil
        if B.cradle then
          B.cradle.cancel()
        end
        B.align = {Position = i}
        pcall(function ()
          j:MoveTo(X.Position)
        end)
        k.player = s
        k.hold = f
        k.started = false
        if ((i - X.Position)).Magnitude > 1 then
          X.CFrame = X.CFrame + ((i - X.Position))
          k.pending = B.moveRecord(i, V, j, .65)
        end
        return true
      end
      wv.reviveToggle:OnChanged(function (F)
        k.shutdown()
        k.nextTry = 0
        k.nextScan = 0
        k.blocked = false
        if F and not o then
          k.enabled = true
          k.conn = d.Heartbeat:Connect(function ()
            if B.enabled or o then
              return
            end
            local F = workspace:GetAttribute("ZY_Map")
            if k.lastMap ~= F then
              k.cancel()
              k.blocked = false
              k.nextTry = 0
              k.nextScan = 0
              k.lastMap = F
            end
            local d = workspace:GetAttribute("ZY_Phase")
            if B.evacOwnsMovement(d) then
              k.cancel()
              return
            end
            local X = J.Character
            local j = X and X:FindFirstChild("HumanoidRootPart")
            local V = X and X:FindFirstChildOfClass("Humanoid")
            if not j or not j.Parent or j.Anchored or not V or V.Health <= 0 then
              k.cancel()
              return
            end
            local w = pcall(k.step, X, j, V, os.clock(), function ()
              return math.huge
            end)
            if not w then
              wv.reviveToggle:SetValue(false)
              LK("Auto Revive stopped after an error.", 6, "Auto Revive")
            end
          end)
        end
      end)
    end
    X:OnChanged(function (k)
      if o then
        return
      end
      if k then
        if B.enabled then
          return
        end
        B.enabled = true
        if B.cradle then
          B.cradle.resetMovement()
        end
        if wv.ui.autoShoot and not wv.ui.autoShoot.Value then
          B.ownedAutoShoot = true
          wv.ui.autoShoot:SetValue(true)
        end
        wv.farmTrigger = true
        if B.stats then
          pcall(B.stats.start)
        end
        B.heartbeat = d.Heartbeat:Connect(function ()
          local k, F = pcall(l)
          if not k then
            U()
            if X then
              X:SetValue(false)
            end
            LK("Auto Farm stopped after an error.", 6, "Auto Farm")
          end
        end)
      else
        U()
      end
    end)
    f:OnChanged(function (k)
      if Fv.farmContinue == ((k == true)) then
        return
      end
      Fv.farmContinue = k == true
      if not k then
        B.pendingResult = false
      end
      dv()
    end)
    local R = {enabled = false, pending = nil, last = nil}
    local function D(k)
      R.enabled, R.pending, R.last = false, nil, nil
      if R.heartbeat then
        R.heartbeat:Disconnect()
        R.heartbeat = nil
      end
      if k then
        if R.conn then
          R.conn:Disconnect()
          R.conn = nil
          R.remote = nil
        end
        if R.observer then
          R.observer:Disconnect()
          R.observer = nil
        end
      end
    end
    local function x()
      local k = j:FindFirstChild("Remotes")
      local F = k and k:FindFirstChild("UpgradeDraft")
      if R.conn and R.remote ~= F then
        R.conn:Disconnect()
        R.conn = nil
        R.remote = nil
      end
      if not R.conn and (F and F:IsA("RemoteEvent")) then
        R.remote = F
        R.conn = F.OnClientEvent:Connect(function (k, F, d)
          if type(F) == "table" and wv.upgradePriority then
            pcall(wv.upgradePriority.observe, F)
          end
          if not R.enabled then
            return
          end
          if k == nil then
            R.pending = nil
            R.last = nil
            return
          end
          if type(F) ~= "table" then
            return
          end
          if R.last == k then
            return
          end
          local B = R.pending and (R.pending.id == k and R.pending.when) or os.clock()
          local X = R.pending and (R.pending.id == k and R.pending.nextTry) or 0
          R.pending = {id = k, choices = F; only = d; when = B; nextTry = X}
        end)
      end
    end
    local function Ov()
      if not R.enabled or o then
        return
      end
      x()
      local k = R.pending
      if not k or os.clock() - k.when < .95 or os.clock() < k.nextTry then
        return
      end
      if os.clock() - k.when > 5 then
        R.last, R.pending = k.id, nil
        return
      end
      local F = J:FindFirstChildOfClass("PlayerGui")
      local d = F and F:FindFirstChild("ZY_Upgrades")
      if not d or not d.Enabled then
        return
      end
      local B = j:FindFirstChild("Shared")
      local X = B and B:FindFirstChild("Config")
      local V = X and X:FindFirstChild("Upgrades")
      local w = J:FindFirstChild("PlayerScripts")
      local s = w and w:FindFirstChild("Client")
      local f = s and s:FindFirstChild("Upgrades")
      if not V or not V:IsA("ModuleScript") or not f or not f:IsA("ModuleScript") then
        return
      end
      local M, t = pcall(require, V)
      local z, i = pcall(require, f)
      if not M or type(t) ~= "table" or type(t.Rarities) ~= "table" or type(t.Cards) ~= "table" or not z or type(i) ~= "table" or type(i.choose) ~= "function" then
        return
      end
      if wv.upgradePriority then
        wv.upgradePriority.refresh()
      end
      local u, h, L
      local y = wv.upgradePriority and wv.upgradePriority.order or {}
      for F, d in ipairs(k.choices) do
        local B = type(d) == "table" and t.Rarities[d[2]]
        local X = type(B) == "table" and B.Order
        local j = type(d) == "table" and table.find(y, d[1]) or nil
        if type(d) == "table" and (type(t.Cards[d[1]]) == "table" and (type(X) == "number" and ((k.only == nil or k.only == F)))) then
          j = j or math.huge
          if not u or (#Fv.upgradeOrder == 0 and ((X > L or (X == L and j < h)))) or (#Fv.upgradeOrder > 0 and ((j < h or (j == h and X > L)))) then
            u, h, L = F, j, X
          end
        end
      end
      if not u then
        return
      end
      k.nextTry = os.clock() + .12
      local C = pcall(i.choose, u)
      if not C then
        R.last, R.pending = k.id, nil
        LK("Upgrade selection failed; choose manually.", 6, "Auto Upgrade")
      end
    end
    Z = function (k)
      if R.enabled == ((k == true)) then
        return
      end
      D()
      if k then
        R.enabled = true
        x()
        R.heartbeat = d.Heartbeat:Connect(function ()
          pcall(Ov)
        end)
      end
    end
    x()
    R.observer = d.Heartbeat:Connect(function ()
      local k = os.clock()
      if not o and k >= ((R.nextConnect or 0)) then
        R.nextConnect = k + 3
        pcall(x)
      end
    end)
    if n and Z then
      Z(true)
    end
    local pv = {enabled = false; sent = false}
    local function kv()
      pv.enabled, pv.sent = false, false
      if pv.heartbeat then
        pv.heartbeat:Disconnect()
        pv.heartbeat = nil
      end
    end
    local function Bv()
      if not pv.enabled or o then
        return
      end
      if workspace:GetAttribute("ZY_Rest") ~= true or workspace:GetAttribute("ZY_Phase") ~= "Break" then
        pv.sent = false
        return
      end
      if pv.sent then
        return
      end
      local k = J:FindFirstChildOfClass("PlayerGui")
      local F = k and k:FindFirstChild("ZY_Rest")
      if not F or not F.Enabled then
        return
      end
      local d = F:FindFirstChild("Continue", true)
      if not d or not d:IsA("GuiButton") or d.BackgroundTransparency ~= 0 then
        return
      end
      local B = d
      while B and B ~= F do
        if B:IsA("GuiObject") and not B.Visible then
          return
        end
        B = B.Parent
      end
      if B ~= F then
        return
      end
      local X = j:FindFirstChild("Remotes")
      local V = X and X:FindFirstChild("Continue")
      if not V or not V:IsA("RemoteEvent") then
        return
      end
      pv.sent = true
      pcall(function ()
        V:FireServer()
      end)
    end
    M:OnChanged(function (k)
      kv()
      if k and not o then
        pv.enabled = true
        pv.heartbeat = d.Heartbeat:Connect(function ()
          pcall(Bv)
        end)
      end
    end)
    local Xv = {enabled = false, sent = false}
    local function jv()
      Xv.enabled = false
      Xv.sent = false
      if Xv.heartbeat then
        Xv.heartbeat:Disconnect()
        Xv.heartbeat = nil
      end
    end
    local function Vv()
      if not Xv.enabled or o then
        return
      end
      local k = workspace:GetAttribute("ZY_FastForward")
      if k ~= false then
        Xv.sent = false
        return
      end
      if Xv.sent then
        return
      end
      local F = j:FindFirstChild("Shared")
      local d = F and F:FindFirstChild("Config")
      local B = d and d:FindFirstChild("Missions")
      if not B or not B:IsA("ModuleScript") then
        return
      end
      local X, V = pcall(require, B)
      local w = workspace:GetAttribute("ZY_Mission")
      local s = X and (type(V) == "table" and V[w or ""])
      if type(s) ~= "table" or s.Trials ~= true then
        return
      end
      local f = j:FindFirstChild("Remotes")
      local J = f and f:FindFirstChild("FastForward")
      if not J or not J:IsA("RemoteEvent") then
        return
      end
      Xv.sent = true
      pcall(function ()
        J:FireServer()
      end)
    end
    t:OnChanged(function (k)
      jv()
      if k and not o then
        Xv.enabled = true
        Xv.heartbeat = d.Heartbeat:Connect(function ()
          pcall(Vv)
        end)
      end
    end)
    wv.stopAutoFarm = function ()
      if B.cacheWatcher then
        B.cacheWatcher:Disconnect()
        B.cacheWatcher = nil
      end
      if B.revive then
        B.revive.shutdown()
      end
      if B.cradle then
        B.cradle.shutdown()
        B.cradle.evacEnabled = false
        if B.cradle.evacWatcher then
          B.cradle.evacWatcher:Disconnect()
          B.cradle.evacWatcher = nil
        end
      end
      U()
      D(true)
      kv()
      jv()
    end;
    ((function ()
      local F = {enabled = false; seenMatch = false, armed = false, result = false; busy = false, done = false; opened = false, hubClicked = false}
      local B
      local function X(k)
        if F.lastDiagnostic ~= k then
          F.lastDiagnostic = k
        end
      end
      local function V()
        F.enabled = false
        for O, p in ipairs({"heartbeat"; "resultConn"; "statusConn"}) do
          if F[p] then
            F[p]:Disconnect()
            F[p] = nil
          end
        end
        F.result, F.armed, F.sentAt = false, false, nil
        F.manual = false
      end
      wv.stopPublicQueue = V
      local function w(k)
        local F = J:FindFirstChild("PlayerScripts")
        local d = F and F:FindFirstChild("Client")
        local B = d and d:FindFirstChild(k)
        if not B or not B:IsA("ModuleScript") then
          return nil
        end
        local X, j = pcall(require, B)
        return X and (type(j) == "table" and j) or nil
      end
      local function s()
        local k = j:FindFirstChild("Shared")
        local F = k and k:FindFirstChild("World")
        if not F or not F:IsA("ModuleScript") then
          return nil
        end
        local d, B = pcall(require, F)
        return d and (type(B) == "table" and B) or nil
      end
      local function f(k, F)
        if not k or not k:IsA("GuiButton") or not k.Active or not F or not F.Enabled then
          return false
        end
        local d = k
        while d and d ~= F do
          if d:IsA("GuiObject") and not d.Visible then
            return false
          end
          d = d.Parent
        end
        return d == F
      end
      local function M(k)
        for k, F in ipairs(k:GetDescendants()) do
          if F:IsA("TextLabel") and (F.Visible and F.Text == "JOIN QUEUE") then
            return true
          end
        end
        return false
      end
      local function t(k, F)
        if not f(k, F) then
          return false
        end
        if type(firesignal) == "function" then
          local F = pcall(firesignal, k.Activated)
          if F then
            return true
          end
        end
        if type(getconnections) ~= "function" then
          return false
        end
        local d, B = pcall(getconnections, k.Activated)
        if not d or type(B) ~= "table" or #B == 0 then
          return false
        end
        local X = false
        for k, F in ipairs(B) do
          if F.Enabled ~= false and F.Connected ~= false then
            local k = pcall(function ()
              if type(F.Fire) == "function" then
                F:Fire()
              elseif type(F.Function) == "function" then
                F.Function()
              else
                error("connection cannot be invoked")
              end
            end)
            X = X or k
          end
        end
        return X
      end
      local z = {mission = nil; level = nil; mode = "Squad"; missions = {}, levels = {}} local function i(k)
        local F = j:FindFirstChild("Shared")
        local d = F and F:FindFirstChild("Config")
        local B = d and d:FindFirstChild(k)
        if not B or not B:IsA("ModuleScript") then
          return nil
        end
        local X, V = pcall(require, B)
        return X and (type(V) == "table" and V) or nil
      end
      local function u()
        local k, F = i("Missions"), i("Difficulty")
        local d, B = {}, {}
        z.missions, z.levels = {}, {}
        local X = j:FindFirstChild("Shared")
        local V = X and X:FindFirstChild("Rotation")
        local w, s = false, nil
        if V and V:IsA("ModuleScript") then
          w, s = pcall(require, V)
        end
        local f, J = false, nil
        if w and (type(s) == "table" and type(s.current) == "function") then
          f, J = pcall(s.current)
        end
        if k and (f and type(J) == "table") then
          for F, B in ipairs(J) do
            local X = k[B]
            if type(B) == "string" and (type(X) == "table" and (type(X.Name) == "string" and type(X.Squad) == "number")) then
              local k = X.Name .. (" [" .. (B .. "]"))
              z.missions[k] = {id = B, name = X.Name}
              table.insert(d, k)
            end
          end
        end
        if k then
          local F, B, X = nil, nil, 0
          for k, d in pairs(k) do
            if type(k) == "string" and (type(d) == "table" and (d.Trials == true and (not d.Off and (not d.Soon and type(d.Name) == "string")))) then
              F, B, X = k, d, X + 1
            end
          end
          if X == 1 then
            local k = B.Name .. (" [" .. (F .. "]"))
            z.missions[k] = {id = F; name = B.Name, trials = true}
            table.insert(d, k)
          end
        end
        if F and type(F.Levels) == "table" then
          for k, F in ipairs(F.Levels) do
            if type(F) == "table" and type(F.Name) == "string" then
              local d = F.Name .. (" [" .. (k .. "]"))
              z.levels[d] = {index = k; name = F.Name}
              table.insert(B, d)
            end
          end
        end
        table.sort(d)
        if #d == 0 then
          d = {"Unavailable"}
        end
        if #B == 0 then
          B = {"Unavailable"}
        end
        return d, B
      end
      local h, L = u() B = k:AddToggle("SilentAimAutoQueue", {Title = "Auto Queue", Default = false}) local y z.mission, z.level = h[1], L[1] local C = k:AddDropdown("SilentAimQueueMission", {Title = "Mission", Values = h, Multi = false; AllowNull = false, Default = 1}) local U = k:AddDropdown("SilentAimQueueLevel", {Title = "Mission level", Values = L, Multi = false; AllowNull = false, Default = 1}) local q = k:AddDropdown("SilentAimQueueMode", {Title = "Queue mode", Values = {"Squad", "Solo"}, Multi = false; AllowNull = false; Default = 1}) local function Z()
        if F.enabled then
          F.done, F.armed = true, false
          LK("Selection changed; toggle Auto Queue off/on to retry.", 6, "Auto Queue")
        end
      end
      C:OnChanged(function (k)
        d9()
        if k ~= z.mission then
          z.mission = k
          Z()
        end
      end) U:OnChanged(function (k)
        d9()
        if k ~= z.level then
          z.level = k
          Z()
        end
      end) q:OnChanged(function (k)
        d9()
        if k ~= z.mode then
          z.mode = k
          Z()
        end
      end) local S = a.controls or {} if type(S.SilentAimQueueMission) == "string" and not z.missions[S.SilentAimQueueMission] then
        z.mission = S.SilentAimQueueMission
      end
      if type(S.SilentAimQueueLevel) == "string" and not z.levels[S.SilentAimQueueLevel] then
        z.level = S.SilentAimQueueLevel
      end
      k:AddButton({Title = "Join Now", Callback = function ()
        if y then
          y()
        end
      end
      }) local n = 0 G(d.Heartbeat, function ()
        if os.clock() < n then
          return
        end
        n = os.clock() + 5
        pcall(function ()
          local k, F = u()
          local function d(O, p)
            if #O ~= #p then
              return true
            end
            for p, k in ipairs(p) do
              if O[p] ~= k then
                return true
              end
            end
            return false
          end
          if d(C.Values or {}, k) then
            C:SetValues(k)
            if z.mission == "Unavailable" then
              z.mission = k[1]
            end
            if table.find(k, z.mission) then
              C:SetValue(z.mission)
            end
          end
          if d(U.Values or {}, F) then
            U:SetValues(F)
            if z.level == "Unavailable" then
              z.level = F[1]
            end
            if table.find(F, z.level) then
              U:SetValue(z.level)
            end
          end
        end)
      end) local function P(k, F)
        local d
        for B, X in ipairs(k:GetDescendants()) do
          if X:IsA("TextLabel") and (X.Text == F and X.Visible) then
            local F = X.Parent
            while F and (F ~= k and not F:IsA("GuiButton")) do
              F = F.Parent
            end
            if F and (F ~= k and f(F, k)) then
              if d and d ~= F then
                return nil
              end
              d = F
            end
          end
        end
        return d
      end
      local function N(k, F, d)
        if not k then
          return false
        end
        for k, B in ipairs(k:GetChildren()) do
          if B:IsA("UIStroke") and (B.Transparency == F and ((not d or B.Thickness == d))) then
            return true
          end
        end
        return false
      end
      local function v(k, F, d, B)
        if not k then
          return nil, 0
        end
        local X, j = nil, 0
        local V = {}
        for w, s in ipairs(k:GetDescendants()) do
          if s:IsA("TextLabel") and (s.Text == F and s.Visible) then
            local F = s.Parent
            while F and (F ~= k and not F:IsA("GuiButton")) do
              F = F.Parent
            end
            if F and (F ~= k and (not V[F] and (f(F, k) and N(F, d, B)))) then
              V[F] = true
              X, j = F, j + 1
            end
          end
        end
        if j ~= 1 then
          return nil, j
        end
        return X, j
      end
      local function e()
        local k = j:FindFirstChild("Remotes")
        local d = k and k:FindFirstChild("MissionResult")
        local B = k and k:FindFirstChild("Play")
        if not F.resultConn and (d and d:IsA("RemoteEvent")) then
          F.resultConn = d.OnClientEvent:Connect(function (k)
            if F.enabled and (F.seenMatch and (workspace:GetAttribute("ZY_Phase") == "Over" and type(k) == "table")) then
              F.result = true
            end
          end)
        end
        if not F.statusConn and (B and B:IsA("RemoteEvent")) then
          F.statusConn = B.OnClientEvent:Connect(function (k, d)
            if not F.enabled or k ~= "Status" then
              return
            end
            F.sentAt = nil
            F.manual = false
            if d == "Finding" or d == "Joining" or d == "Waiting" then
              F.busy = true
            elseif d == "Failed" or d == "Cancelled" or d == "Locked" or d == "Shut" then
              F.busy, F.done, F.armed = false, true, false
            end
          end)
        end
      end
      local function b()
        if o or not F.enabled then
          return
        end
        if F.manual and os.clock() - ((F.manualStarted or 0)) > 15 then
          F.manual = false
          if not F.auto then
            V()
          end
          LK("Join Now could not complete in the lobby.", 5, "Queue")
          return
        end
        e()
        if F.sentAt and os.clock() - F.sentAt > 8 then
          F.sentAt = nil
          X("No Play status after callback; input or game validation may have failed")
          LK("Queue could not start. Please try again.", 7, "Auto Queue")
        end
        local k, d = workspace:GetAttribute("ZY_Phase"), workspace:GetAttribute("ZY_Mission")
        if d ~= nil and (k ~= nil and k ~= "Over") then
          if not F.seenMatch then
            F.done, F.busy, F.opened, F.hubClicked, F.picked = false, false, false, false, false
          end
          F.seenMatch = true
          if not F.auto then
            F.busy = false
            F.manual = false
          end
          F.result, F.armed = false, false
          return
        end
        local B = J:FindFirstChildOfClass("PlayerGui")
        local j = B and B:FindFirstChild("ZY_Mission")
        local i = j and j:FindFirstChild("Results")
        if k == "Over" and (F.result and (i and i.Visible)) then
          F.armed = true
        end
        if not F.statusConn or (k == "Over" and not F.resultConn) then
          X("Waiting for Play/mission remotes")
          return
        end
        if not F.armed and (not F.seenMatch and (not F.done and (not F.busy and (((k == nil or k == "Lobby")) and d == nil)))) then
          F.armed = true
        end
        if not F.armed or F.done or F.busy then
          X("Not armed or queue busy/done")
          return
        end
        if (k == "Over" and Fv.farmContinue) or J:GetAttribute("Replay") == "Ready" or J:GetAttribute("Replay") == "Going" then
          X("Replay has priority")
          return
        end
        local h = J.Character
        local L = h and h:FindFirstChildOfClass("Humanoid")
        local y = h and h:FindFirstChild("HumanoidRootPart")
        if not L or L.Health <= 0 or not y or not y.Parent then
          X("Character unavailable")
          return
        end
        local C = s()
        if not C or type(C.hq) ~= "function" or type(C.name) ~= "function" then
          X("World module unavailable")
          return
        end
        if not C.hq(J) or C.name() ~= "Lobby" then
          X("Waiting for lobby HQ")
          return
        end
        local U = w("Play")
        local q = w("Menu")
        if not U or type(U.isOpen) ~= "function" or type(U.open) ~= "function" or type(U.target) ~= "function" or not q or type(q.isOpen) ~= "function" then
          X("Play or Menu module unavailable")
          return
        end
        if not U.isOpen() then
          if F.opened then
            F.done, F.armed = true, false
            X("Play did not open; toggle off/on to retry")
            return
          end
          if q.isOpen() then
            X("Close the game menu first")
            return
          end
          F.opened = true
          X("Opening Play")
          U.open()
          return
        end
        F.opened = true
        local Z = B and B:FindFirstChild("ZY_Play")
        if not F.picked then
          u()
        end
        local S = z.missions[z.mission]
        local n = z.levels[z.level]
        if not S or not n or type(U.pick) ~= "function" then
          F.done, F.armed = true, false
          X("Mission not in current rotation or level unavailable; refresh the lists")
          LK("Mission not in current rotation or level unavailable; refresh the lists.", 6, "Auto Queue")
          return
        end
        if not F.picked then
          F.picked = true
          X("Selecting " .. (S.id .. ((S.trials and " (Gauntlet fixed level 1)" or (" level " .. n.index)))))
          if S.trials then
            U.pick("Trials")
          else
            U.pick(S.id, n.index)
          end
          return
        end
        if S.trials then
          local k = z.mode == "Solo" and "PLAY SOLO" or "JOIN QUEUE"
          local d = P(Z, k)
          if not d or not f(d, Z) then
            X("Gauntlet button unavailable, locked, or hidden")
            return
          end
          F.done, F.armed, F.seenMatch = true, false, false
          if t(d, Z) then
            F.sentAt = os.clock()
            X("Activated Gauntlet " .. (z.mode .. " callback; waiting for Play status"))
          else
            LK("Queue could not start. Please try again.", 5, "Auto Queue")
          end
          return
        end
        local N = U.target("Queue")
        if not f(N, Z) then
          X("Queue button unavailable or hidden")
          return
        end
        local b, a = v(Z, S.name, 0, 3)
        local r, Q = v(Z, n.name, 1)
        if not b or not r then
          F.done, F.armed = true, false
          X("Selected mission/level not verified: mission matches=" .. (a .. (" level matches=" .. Q)))
          LK("Mission or level unavailable.", 7, "Auto Queue")
          return
        end
        local G = z.mode == "Solo" and P(Z, "PLAY SOLO") or N
        local Y = z.mode == "Solo" and "PLAY SOLO" or "JOIN QUEUE"
        if not G or not f(G, Z) or not P(Z, Y) then
          X("Selected mode button unavailable or hidden")
          return
        end
        if z.mode == "Squad" and not M(N) then
          X("Queue button is not JOIN QUEUE")
          return
        end
        F.done, F.armed, F.seenMatch = true, false, false
        if t(G, Z) then
          F.sentAt = os.clock()
          X("Activated " .. (z.mode .. " callback; waiting for Play status"))
        else
          LK("Queue could not start. Please try again.", 5, "Auto Queue")
        end
      end
      local function r()
        local k, d = pcall(b)
        if not k then
          X("Error: " .. tostring(d))
          if F.manual then
            F.manual = false
          end
        end
        if F.manual and (F.done and not F.sentAt) then
          F.manual = false
        end
        if not F.auto and (not F.manual and not F.busy) then
          V()
        end
      end
      local function Q()
        if not F.enabled then
          F.enabled = true
          F.heartbeat = d.Heartbeat:Connect(r)
        end
        r()
      end
      y = function ()
        if o then
          return
        end
        if F.busy or F.sentAt then
          LK("A queue request is already in progress.", 4, "Queue")
          return
        end
        F.done, F.picked, F.armed, F.opened, F.hubClicked, F.seenMatch = false, false, false, false, false, false
        F.manual = true
        F.manualStarted = os.clock()
        Q()
      end
      B:OnChanged(function (k)
        if o then
          return
        end
        F.auto = k == true
        if F.auto then
          F.done, F.picked, F.armed, F.opened, F.hubClicked = false, false, false, false, false
          Q()
        elseif not F.manual and not F.busy then
          V()
        end
      end)
    end))()
    do
      k:AddSection("Farm Statistics")
      local F = {matches = k:AddLabel("Matches completed: 0"); replays = k:AddLabel("Replays confirmed: 0"); crates = k:AddLabel("Crates collected: 0"); kills = k:AddLabel("Kills: 0"); wave = k:AddLabel("Current wave: -")}
      local d = {active = false, matches = 0, replays = 0, crates = 0; kills = 0; conns = {}; watched = {}; dirty = false}
      B.stats = d
      local X = "XGOD_FarmStats.json"
      local function V()
        F.matches:SetText("Matches completed: " .. d.matches)
        F.replays:SetText("Replays confirmed: " .. d.replays)
        F.crates:SetText("Crates collected: " .. d.crates)
        F.kills:SetText("Kills: " .. (d.kills .. ((d.killsAvailable and "" or " (unavailable)"))))
        local k = workspace:GetAttribute("ZY_Wave")
        F.wave:SetText("Current wave: " .. ((type(k) == "number" and tostring(k) or "-")))
      end
      local function w()
        W(X, {active = d.active; matches = d.matches; replays = d.replays, crates = d.crates; kills = d.kills})
        d.dirty = false
        d.savedAt = os.clock()
      end
      local function s()
        d.dirty = true
        V()
      end
      local function f()
        if not d.active then
          return
        end
        local k = J:GetAttribute("Kills")
        if type(k) ~= "number" or k < 0 then
          return
        end
        if d.lastKills ~= nil then
          local F = k >= d.lastKills and k - d.lastKills or k
          if F > 0 then
            d.kills += F
            d.dirty = true
          end
        end
        d.lastKills = k
        d.killsAvailable = true
      end
      local function M()
        if not d.active then
          return
        end
        local k = J:GetAttribute("Replay") == "Going"
        if k and not d.going then
          d.replays += 1
          s()
          w()
        end
        d.going = k
      end
      local function t(k)
        local F = k:GetAttribute("Taken")
        if type(F) ~= "string" then
          return false
        end
        for k in string.gmatch(F, "[^,]+") do
          if k == tostring(J.UserId) then
            return true
          end
        end
        return false
      end
      local function z(k)
        if not d.active or not k:IsA("Model") or d.watched[k] then
          return
        end
        local F = {seen = t(k)}
        d.watched[k] = F
        F.conn = (k:GetAttributeChangedSignal("Taken")):Connect(function ()
          if not d.active or F.seen or not t(k) then
            return
          end
          local B = j:FindFirstChild("Shared")
          local X = B and B:FindFirstChild("Config")
          local V = X and X:FindFirstChild("Loot")
          local w, f = pcall(function ()
            return V and require(V)
          end)
          local J = k:GetAttribute("Kind")
          if w and (type(f) == "table" and (type(f.Crates) == "table" and type(f.Crates[J or ""]) == "table")) then
            F.seen = true
            d.crates += 1
            s()
          end
        end)
      end
      local function i()
        if d.added then
          d.added:Disconnect()
          d.added = nil
        end
        if d.removing then
          d.removing:Disconnect()
          d.removing = nil
        end
        for k, F in pairs(d.watched) do
          if F.conn then
            F.conn:Disconnect()
          end
          d.watched[k] = nil
        end
        d.folder = nil
      end
      local function u()
        local k = workspace:FindFirstChild("ZY_Loot")
        if k ~= d.folder then
          i()
          d.folder = k
          if k then
            d.added = k.ChildAdded:Connect(z)
            d.removing = k.ChildRemoved:Connect(function (k)
              local F = d.watched[k]
              if F and F.conn then
                F.conn:Disconnect()
              end
              d.watched[k] = nil
            end)
          end
        end
        if k then
          for O, p in ipairs(k:GetChildren()) do
            z(p)
          end
        end
      end
      function d.start()
        if d.active then
          return
        end
        local k = wv.profileRestoring and (Fv.autoExecute and K(X)) or nil
        for F, B in ipairs({"matches"; "replays", "crates", "kills"}) do
          local X = k and (k.active and k[B])
          d[B] = type(X) == "number" and (X >= 0 and (X < 1000000000 and math.floor(X))) or 0
        end
        d.active = true
        d.lastKills = nil
        d.killsAvailable = false
        d.going = J:GetAttribute("Replay") == "Going"
        d.resultSeen = false
        d.matchActive = false
        d.lastPhase = nil
        d.overObserved = false
        f()
        u()
        d.conns = {(J:GetAttributeChangedSignal("Kills")):Connect(function ()
          f()
          s()
        end); (J:GetAttributeChangedSignal("Replay")):Connect(M)}
        d.nextScan = 0
        V()
        w()
      end
      function d.stop()
        if not d.active then
          return
        end
        f()
        d.active = false
        i()
        for O, p in ipairs(d.conns) do
          p:Disconnect()
        end
        d.conns = {}
        V()
        w()
      end
      function d.result(k)
        if not d.active or not d.matchActive or d.resultSeen or type(k) ~= "table" then
          return
        end
        f()
        d.resultSeen = true
        if workspace:GetAttribute("ZY_Phase") == "Over" then
          d.overObserved = true
        end
        d.matches += 1
        s()
        w()
      end
      function d.step()
        if not d.active then
          return
        end
        local k = workspace:GetAttribute("ZY_Phase")
        if k and (k ~= "Lobby" and k ~= "Over") then
          if d.overObserved then
            d.resultSeen = false
            d.overObserved = false
          end
          d.matchActive = true
        elseif k == "Over" then
          d.overObserved = true
        elseif k == "Lobby" then
          d.matchActive = false
        end
        d.lastPhase = k
        f()
        M()
        local F = os.clock()
        if F >= ((d.nextScan or 0)) then
          d.nextScan = F + 1
          u()
          V()
        end
        if d.dirty and F - ((d.savedAt or 0)) >= 1 then
          w()
        end
      end
      if B.enabled then
        d.start()
      else
        V()
      end
    end
  end))()
  local V9 = wv.visualTab
  local function w9()
    if not wv.modules.zr then
      return false
    end
    yK.Build(V9, wv.modules.zr, function (k)
      F9(k, "esp")
    end)
    return true
  end
  w9()
  wv.onModulesLoaded = w9
  local s9 = wv.miscTab
  s9:AddSection("Training")
  wv.gym = {remote = nil; cfg = nil; clicksCap = 10; trainOn = Fv.misc.autoTrain, rebirthOn = Fv.misc.autoRebirth; afkOn = Fv.misc.antiAfk; nextClickAt = 0; nextRebirthAt = 0; lastAwake = 0}
  do
    local k = wv.gym
    local function F()
      if k.remote then
        return k.remote
      end
      local F = j:FindFirstChild("Remotes")
      k.remote = F and F:FindFirstChild("Gym")
      return k.remote
    end
    local function X()
      if k.cfg then
        return k.cfg
      end
      pcall(function ()
        local F = j:FindFirstChild("Shared")
        local d = F and F:FindFirstChild("Config")
        local B = d and d:FindFirstChild("Strength")
        if B then
          k.cfg = require(B)
          local F = k.cfg.Clicks
          if type(F) == "number" and F > 0 then
            k.clicksCap = F
          end
        end
      end)
      return k.cfg
    end
    local function V()
      if Fv.autoSave then
        jv()
      else
        LK("Saved in memory only - Auto Save is off", 2, "Config")
      end
    end
    G(d.Heartbeat, function ()
      if o or not ((k.trainOn or k.rebirthOn or k.afkOn)) then
        return
      end
      local d = os.clock()
      if k.trainOn and d >= k.nextClickAt then
        local j = J.Character
        if j and (j:GetAttribute("Curling") == true and not B:GetFocusedTextBox()) then
          local B = F()
          if B then
            X()
            k.nextClickAt = d + 1 / k.clicksCap
            pcall(function ()
              B:FireServer("Click")
            end)
          end
        end
      end
      if k.afkOn and d - k.lastAwake >= 30 then
        k.lastAwake = d
        if wv.canControlMouse() then
          pcall(function ()
            local k = game:GetService("VirtualInputManager")
            local F = B:GetMouseLocation()
            k:SendMouseMoveEvent(F.X, F.Y, game)
          end)
        end
      end
      if k.rebirthOn and d >= k.nextRebirthAt then
        k.nextRebirthAt = d + .5
        local B = J:GetAttribute("StrengthLevel")
        local j = X()
        if type(B) ~= "number" then
          local k = J:GetAttribute("Strength") or 0
          if j and type(j.level) == "function" then
            local F, d = pcall(j.level, k)
            if F then
              B = d
            end
          end
        end
        local V = J:GetAttribute("RebirthAt")
        if type(V) ~= "number" and j then
          V = j.First
        end
        local w = true
        if j and type(j.canRebirth) == "function" then
          local k, F = pcall(j.canRebirth, J:GetAttribute("Rebirths") or 0)
          if k then
            w = F == true
          end
        end
        if type(B) == "number" and (type(V) == "number" and (B >= V and w)) then
          local B = F()
          if B then
            k.nextRebirthAt = d + 3
            pcall(function ()
              B:FireServer("Rebirth")
            end)
          end
        end
      end
    end);
    (s9:AddToggle("MiscAutoTrain", {Title = "Auto Train", Default = Fv.misc.autoTrain})):OnChanged(function (F)
      if o then
        return
      end
      k.trainOn = F == true
      Fv.misc.autoTrain = k.trainOn
      k.nextClickAt = 0
      V()
      LK(k.trainOn and "Enabled" or "Disabled", 1.5, "Auto Train")
    end);
    (s9:AddToggle("MiscAutoRebirth", {Title = "Auto Rebirth"; Default = Fv.misc.autoRebirth})):OnChanged(function (F)
      if o then
        return
      end
      k.rebirthOn = F == true
      Fv.misc.autoRebirth = k.rebirthOn
      k.nextRebirthAt = 0
      V()
      LK(k.rebirthOn and "Enabled" or "Disabled", 1.5, "Auto Rebirth")
    end);
    (s9:AddToggle("MiscAntiAfk", {Title = "Anti AFK", Default = Fv.misc.antiAfk})):OnChanged(function (F)
      if o then
        return
      end
      k.afkOn = F == true
      Fv.misc.antiAfk = k.afkOn
      k.lastAwake = 0
      V()
      LK(k.afkOn and "Enabled" or "Disabled", 1.5, "Anti AFK")
    end)
  end
  s9:AddSection("Stretch")
  do
    local k = s9:AddToggle("VisualStretch", {Title = "Stretch Mode"; Default = Fv.visual.stretch})
    k:OnChanged(function (k)
      if Fv.visual.stretch == k then
        return
      end
      Fv.visual.stretch = k
      dv()
      CK()
      LK(k and "Enabled" or "Disabled", 2, "Stretch Mode")
    end)
    F9(s9, "stretch")
    local F = s9:AddSlider("VisualStretchAmount", {Title = "Stretch Amount"; Default = Fv.visual.amount; Min = 30; Max = 100, Rounding = 0})
    F:OnChanged(function (k)
      k = tonumber(k)
      if not k then
        return
      end
      k = math.clamp(math.floor(k + .5), 30, 100)
      if Fv.visual.amount == k then
        return
      end
      Fv.visual.amount = k
      VK()
    end)
    function wv.toggleStretch()
      Fv.visual.stretch = not Fv.visual.stretch
      dv()
      CK()
      pcall(function ()
        k:SetValue(Fv.visual.stretch)
      end)
      LK(Fv.visual.stretch and "Enabled" or "Disabled", 2, "Stretch Mode")
    end
  end
  do
    local k = B9("Skin Changer")
    k:AddSection("Wrap")
    local B = {"Olive", "Woodland"; "Desert", "Urban", "Tiger"; "Carbon"; "Gold", "Platinum", "Arctic"; "Autumn"; "Cobra", "Dragon"; "Neon"; "Storm"; "Toxic"; "Void", "Galaxy", "Molten"; "Headhunter"; "Guardian", "Apex", "Conqueror", "Nightmare", "Ascendant", "Spectre"; "BlackIce"; "Aurora"; "Eclipse", "Holo", "Diamond"; "Ironclad", "Centurion", "Stormbreaker"; "Warbringer"; "Titan"; "Immortal"}
    pcall(function ()
      local k = j:FindFirstChild("Shared")
      local F = k and k:FindFirstChild("Config")
      local d = F and F:FindFirstChild("Cosmetics")
      if d then
        local k = require(d)
        if type(k) == "table" and type(k.Wraps) == "table" then
          local F = {}
          for k in pairs(k.Wraps) do
            if type(k) == "string" then
              table.insert(F, k)
            end
          end
          if #F > 0 then
            table.sort(F)
            B = F
          end
        end
      end
    end)
    local X = table.find(B, Fv.skin.wrap) and Fv.skin.wrap or B[1]
    local V, w, s, f = false, X, nil, nil
    local function M()
      local k = "*=" .. w
      s = k
      if J:GetAttribute("Wraps") ~= k then
        pcall(function ()
          J:SetAttribute("Wraps", k)
        end)
      end
    end
    local function t()
      if not V then
        return
      end
      V = false
      if s and J:GetAttribute("Wraps") == s then
        pcall(function ()
          J:SetAttribute("Wraps", f)
        end)
      end
      s, f = nil, nil
    end
    QK = t
    G(J:GetAttributeChangedSignal("Wraps"), function ()
      if o or not V then
        return
      end
      if J:GetAttribute("Wraps") ~= s then
        M()
      end
    end)
    local z = k:AddToggle("SkinWrapChanger", {Title = "Wrap Changer", Default = Fv.skin.enabled})
    z:OnChanged(function (k)
      if o then
        return
      end
      if k and not V then
        f = J:GetAttribute("Wraps")
        V = true
        M()
      elseif not k then
        t()
      end
      Fv.skin.enabled = V
      dv()
      LK(V and "Wrap: " .. w or "Wrap Changer off", 2, "Wrap Changer")
    end)
    local i = k:AddDropdown("SkinWrapList", {Title = "Wrap", Values = B, Multi = false; AllowNull = false, Default = table.find(B, X) or 1})
    i:OnChanged(function (k)
      d9()
      if type(k) ~= "string" or not table.find(B, k) then
        return
      end
      w = k
      Fv.skin.wrap = k
      dv()
      if V then
        M()
      end
      LK("Wrap: " .. k, 1.5, "Wrap Changer")
    end)
    if Fv.skin.enabled and not V then
      f = J:GetAttribute("Wraps")
      V = true
      M()
    end
    do
      k:AddSection("Operator Skin")
      local F = k:AddLabel("Local visual skin only; other players do not see it")
      local B = k:AddDropdown("LocalOperatorSkinChoice", {Title = "Operator Skin"; Values = {"Default"}, Multi = false, AllowNull = false; Default = 1})
      local X = "Default"
      local V = {saved = setmetatable({}, {__mode = "k"}); original = nil; written = nil; nextRefresh = 0, applying = false}
      local function w()
        local k = j:FindFirstChild("Shared")
        local F = k and k:FindFirstChild("Config")
        local d = F and F:FindFirstChild("Skins")
        if not d or not d:IsA("ModuleScript") then
          return
        end
        local B, X = pcall(require, d)
        if B and (type(X) == "table" and (type(X.Skins) == "table" and type(X.Order) == "table")) then
          return X
        end
      end
      local function s()
        for O, p in ipairs(V.clones or {}) do
          pcall(function ()
            p:Destroy()
          end)
        end
        V.clones = nil
        V.modelCharacter = nil
        V.modelSelection = nil
        for k, F in pairs(V.saved) do
          for F, d in pairs(F) do
            pcall(function ()
              if k[F] == d.written then
                k[F] = d.before
              end
            end)
          end
        end
        V.saved = setmetatable({}, {__mode = "k"})
      end
      local function f(k, F, d)
        if d == nil then
          return
        end
        pcall(function ()
          local B = V.saved[k]
          if not B then
            B = {}
            V.saved[k] = B
          end
          local X = B[F]
          if not X then
            X = {before = k[F]}
            B[F] = X
          end
          X.written = d
          k[F] = d
        end)
      end
      local function M()
        if V.written ~= nil then
          local k = V.written
          V.written = nil
          pcall(function ()
            if J:GetAttribute("OperatorSkin") == k then
              J:SetAttribute("OperatorSkin", V.original)
            end
          end)
        end
        V.original = nil
      end
      local function t(k, F)
        local d = j:FindFirstChild("Shared")
        local B = d and d:FindFirstChild("Config")
        local w = B and B:FindFirstChild("Operator")
        local f = d and d:FindFirstChild("Outfit")
        local J = j:FindFirstChild("Assets")
        local M = J and J:FindFirstChild("Gear")
        local t = k:FindFirstChildOfClass("Humanoid")
        if not ((w and (f and (M and t)))) then
          return false
        end
        local z, i = pcall(require, w)
        local u, h = pcall(require, f)
        local L = z and (type(i) == "table" and (i.Classes and i.Classes[F.Class]))
        if not ((u and (type(h) == "table" and (type(L) == "table" and type(L.Wear) == "table")))) then
          return false
        end
        local y = {}
        for k, d in ipairs(L.Wear) do
          local B = M:FindFirstChild(d)
          if not ((B and B:IsA("Accessory"))) then
            for O, p in ipairs(y) do
              p:Destroy()
            end
            return false
          end
          local X, j = pcall(function ()
            return B:Clone()
          end)
          if not X or not j then
            for O, p in ipairs(y) do
              p:Destroy()
            end
            return false
          end
          table.insert(y, j)
          X = pcall(function ()
            h.recolor(j, L)
            h.skin(j, F)
            h.fit(j, L)
          end)
          if not X then
            for O, p in ipairs(y) do
              p:Destroy()
            end
            return false
          end
        end
        V.clones = y
        V.modelCharacter = k
        V.modelSelection = X
        for F, d in ipairs(y) do
          local B = pcall(function ()
            t:AddAccessory(d)
          end)
          if not B or d.Parent ~= k then
            s()
            return false
          end
        end
        return true, i, L
      end
      local function z()
        if o or V.applying then
          return
        end
        local k = w()
        local d = J:GetAttribute("Class")
        local B = k and k.Skins[X]
        if X == "Default" or type(B) ~= "table" or B.Class ~= d then
          return
        end
        local z = J.Character
        if not z then
          return
        end
        if V.currentCharacter and ((V.currentCharacter ~= z or V.currentClass ~= d)) then
          s()
          M()
        end
        V.currentCharacter = z
        V.currentClass = d
        V.applying = true
        local i = B.Class ~= d
        local u, h
        if i then
          if V.clones then
            for k, F in ipairs(V.clones) do
              if F.Parent ~= z then
                s()
                break
              end
            end
          end
          if V.modelCharacter ~= z or V.modelSelection ~= X then
            local k
            k, h, u = t(z, B)
            if not k then
              V.applying = false
              F:SetText("Operator model assets unavailable; waiting for gear")
              return
            end
          else
            local k = j:FindFirstChild("Shared")
            local F = k and k:FindFirstChild("Config")
            local d = F and F:FindFirstChild("Operator")
            local X, V = pcall(require, d)
            if X and type(V) == "table" then
              h = V
              u = V.Classes and V.Classes[B.Class]
            end
          end
          local k = {}
          for O, p in ipairs(V.clones or {}) do
            k[p] = true
          end
          for F, d in ipairs(z:GetChildren()) do
            if d:IsA("Accessory") and not k[d] then
              for k, F in ipairs(d:GetDescendants()) do
                if F:IsA("BasePart") or F:IsA("Decal") then
                  f(F, "LocalTransparencyModifier", 1)
                end
              end
            end
          end
        else
          local k = J:GetAttribute("OperatorSkin")
          if V.written == nil or k ~= V.written then
            V.original = k
          end
          if k ~= X then
            V.written = X
            pcall(function ()
              J:SetAttribute("OperatorSkin", X)
            end)
          else
            V.written = X
          end
        end
        for k, F in ipairs(z:GetDescendants()) do
          if F:IsA("BasePart") then
            if i and (F.Parent == z and (u and h)) then
              if F.Name == "Head" or F.Name:find("Arm") or F.Name:find("Hand") then
                f(F, "Color", u.Skin or h.Skin)
              elseif F.Name == "UpperTorso" or F.Name == "LowerTorso" then
                local k = u.Frame and (h.Frames and h.Frames[u.Frame])
                f(F, "Color", k and (k.Neck and ((u.Skin or h.Skin))) or h.Sleeve)
              end
            end
            local k = type(B.Palettes) == "table" and B.Palettes[F.Name:match("_(%w+)$") or ""]
            local d = type(B.Pieces) == "table" and B.Pieces[F.Name]
            local X = d or k
            if type(X) == "table" then
              f(F, "Color", X.color)
              f(F, "Material", X.material)
              f(F, "Transparency", X.transparency)
              f(F, "Reflectance", X.reflectance)
            end
          elseif F:IsA("Shirt") then
            f(F, "ShirtTemplate", B.Shirt or (i and (u and ((u.Shirt or h.ShirtTemplate)))))
          elseif F:IsA("Pants") then
            f(F, "PantsTemplate", B.Pants or (i and (u and ((u.Pants or h.PantsTemplate)))))
          elseif i and (F:IsA("Decal") and F.Name == "face") then
            f(F, "Texture", B.Face or (u and ((u.Face or h.Face))))
          end
        end
        V.applying = false
      end
      local function i()
        local k = w()
        if not k then
          return
        end
        local d = J:GetAttribute("Class")
        local j = {"Default"}
        local V = {}
        for F, B in ipairs(k.Order) do
          local X = k.Skins[B]
          if type(B) == "string" and (type(X) == "table" and (X.Class == d and not V[B])) then
            V[B] = true
            table.insert(j, B)
          end
        end
        local f = {}
        for k, F in pairs(k.Skins) do
          if type(k) == "string" and (type(F) == "table" and (F.Class == d and not V[k])) then
            table.insert(f, k)
          end
        end
        table.sort(f)
        for k, F in ipairs(f) do
          table.insert(j, F)
        end
        local t = B.Values or {}
        local i = #t ~= #j
        if not i then
          for O, p in ipairs(j) do
            if t[O] ~= p then
              i = true
              break
            end
          end
        end
        if i then
          B:SetValues(j)
        end
        if not table.find(j, X) then
          s()
          M()
          X = "Default"
          B:SetValue(X)
        end
        local u = k.Skins[X]
        if X ~= "Default" and (type(u) == "table" and u.Class ~= d) then
          F:SetText("Visual model: " .. (tostring(u.Class) .. " • Local only; abilities unchanged"))
        else
          F:SetText("Operator: " .. (tostring(d or "unknown") .. " • Local only"))
        end
        z()
      end
      B:OnChanged(function (k)
        if type(k) ~= "string" then
          return
        end
        s()
        M()
        X = k
        z()
        d9()
      end)
      pcall(i)
      G(d.Heartbeat, function ()
        if os.clock() >= V.nextRefresh then
          V.nextRefresh = os.clock() + 1
          pcall(i)
        end
      end)
      table.insert(r, {Disconnect = function ()
        s()
        M()
      end
      })
    end
    k:AddSection("Avatar")
    local u = false
    local h = false
    local L = false
    local y = 0
    local C = 0
    local U = nil
    local q = {}
    local Z = {}
    local S = {}
    local n = {}
    local P = {}
    local N = setmetatable({}, {__mode = "k"})
    local function v(k, F, d)
      if not k or not k.Parent then
        return
      end
      local B = S[k]
      if B and (B[F] ~= nil and not d) then
        return
      end
      local X, j = pcall(function ()
        return k[F]
      end)
      if X then
        if not B then
          B = {}
          S[k] = B
        end
        B[F] = j
      end
    end
    local function e(O, p, k)
      local F, d = pcall(function ()
        return O[p]
      end)
      if not F or d == k then
        return
      end
      v(O, p)
      L = true
      pcall(function ()
        O[p] = k
      end)
      L = false
    end
    local function b(k)
      for O = 1, #k, 1 do
        pcall(function ()
          k[O]:Disconnect()
        end)
      end
      table.clear(k)
    end
    local function a()
      b(n)
      b(P)
      table.clear(N)
      for k = 1, #q, 1 do
        local F = q[k]
        if F and F.Parent then
          pcall(function ()
            F:Destroy()
          end)
        end
      end
      table.clear(q)
      table.clear(Z)
      for k, F in pairs(S) do
        if k and (k.Parent and k:IsA("BodyColors")) then
          for O, p in pairs(F) do
            pcall(function ()
              k[O] = p
            end)
          end
        end
      end
      for k, F in pairs(S) do
        if k and (k.Parent and not k:IsA("BodyColors")) then
          for O, p in pairs(F) do
            pcall(function ()
              k[O] = p
            end)
          end
        end
      end
      table.clear(S)
    end
    local Q = {"HeadColor3", "LeftArmColor3"; "LeftLegColor3"; "RightArmColor3", "RightLegColor3"; "TorsoColor3"}
    local Y = {"Head"; "Torso", "Left Arm", "Right Arm"; "Left Leg", "Right Leg", "UpperTorso"; "LowerTorso", "LeftUpperArm"; "LeftLowerArm"; "LeftHand"; "RightUpperArm"; "RightLowerArm", "RightHand"; "LeftUpperLeg", "LeftLowerLeg"; "LeftFoot"; "RightUpperLeg", "RightLowerLeg"; "RightFoot"}
    local function I(k)
      if U and U.rigType == k then
        return U
      end
      local d, B = pcall(function ()
        return F:GetCharacterAppearanceAsync(J.UserId)
      end)
      local X = nil
      local j, V = pcall(function ()
        return F:GetHumanoidDescriptionFromUserId(J.UserId)
      end)
      if j and V then
        local O, p = pcall(function ()
          return F:CreateHumanoidModelFromDescription(V, k)
        end)
        if O and p then
          X = p
        end
      end
      local w = X or (d and B) or nil
      if not w then
        if d and B then
          pcall(function ()
            B:Destroy()
          end)
        end
        return nil
      end
      local s = {}
      local f = {}
      local function M(k)
        if not k then
          return
        end
        for k, F in ipairs(k:GetChildren()) do
          if F:IsA("Accessory") and not f[F.Name] then
            f[F.Name] = true
            local k = F:Clone()
            local d = k:FindFirstChild("Handle")
            if d and d:IsA("BasePart") then
              for k, F in ipairs(d:GetChildren()) do
                if F:IsA("Weld") or F:IsA("WeldConstraint") or F:IsA("Motor6D") then
                  F:Destroy()
                end
              end
              d.Anchored = false
              d.CanCollide = false
              d.Massless = true
              if d.Transparency >= 1 then
                d.Transparency = 0
              end
              table.insert(s, k)
            else
              k:Destroy()
            end
          end
        end
      end
      M(X)
      if d and B then
        M(B)
      end
      local t = w:FindFirstChildOfClass("Shirt")
      local z = w:FindFirstChildOfClass("Pants")
      local i = w:FindFirstChildOfClass("ShirtGraphic")
      local u = w:FindFirstChild("Head")
      local h = u and u:FindFirstChildOfClass("Decal")
      local L = w:FindFirstChildOfClass("BodyColors")
      local y = {}
      if L then
        for O, p in ipairs(Q) do
          y[p] = L[p]
        end
      end
      local C = {}
      for k, F in ipairs(Y) do
        local d = w:FindFirstChild(F)
        if d and d:IsA("BasePart") then
          C[F] = d.Color
        end
      end
      local q = {rigType = k, shirtTemplate = t and t.ShirtTemplate or "", pantsTemplate = z and z.PantsTemplate or "", graphic = i and i.Graphic or "", faceTexture = h and h.Texture or nil, headTransparency = (u and (u:IsA("BasePart") and u.Transparency)) or 0, bodyColors = y; partColors = C; accessories = s}
      if #s > 0 or (d and j) then
        U = q
      end
      if d and B then
        pcall(function ()
          B:Destroy()
        end)
      end
      if X then
        pcall(function ()
          X:Destroy()
        end)
      end
      return q
    end
    local function m(k)
      if o or not u or not k or not k.Parent or not U then
        return
      end
      local F = k:FindFirstChild("Arms")
      if not F then
        return
      end
      local d = U.shirtTemplate
      local B = U.bodyColors.LeftArmColor3
      local X = U.bodyColors.RightArmColor3
      for k, F in ipairs(F:GetChildren()) do
        if F:IsA("Shirt") then
          e(F, "ShirtTemplate", d)
          if not N[F] then
            N[F] = true
            table.insert(n, (F:GetPropertyChangedSignal("ShirtTemplate")):Connect(function ()
              if not o and (u and (F.Parent and F.ShirtTemplate ~= d)) then
                task.defer(function ()
                  if not o and (u and (F.Parent and F.ShirtTemplate ~= d)) then
                    v(F, "ShirtTemplate")
                    F.ShirtTemplate = d
                  end
                end)
              end
            end))
          end
        elseif F:IsA("BodyColors") then
          if B then
            e(F, "LeftArmColor3", B)
          end
          if X then
            e(F, "RightArmColor3", X)
          end
        elseif F:IsA("BasePart") then
          local k = string.lower(F.Name)
          if k:find("left") and (((k:find("arm") or k:find("hand"))) and B) then
            e(F, "Color", B)
          elseif k:find("right") and (((k:find("arm") or k:find("hand"))) and X) then
            e(F, "Color", X)
          end
        elseif F:IsA("Accessory") then
          for k, F in ipairs(F:GetDescendants()) do
            if F:IsA("BasePart") or F:IsA("Decal") or F:IsA("Texture") then
              e(F, "Transparency", 1)
            end
          end
        end
      end
    end
    local function H(k)
      if o or not u or not k or not k.Parent then
        return
      end
      if k.Name ~= "ZY_Viewmodel" and not k:FindFirstChild("Arms") then
        return
      end
      m(k)
      if not N[k] then
        N[k] = true
        table.insert(n, k.ChildAdded:Connect(function (F)
          if not o and (u and F.Name == "Arms") then
            task.defer(function ()
              m(k)
            end)
          end
        end))
      end
    end
    local function A()
      if o or not u or h then
        return
      end
      local k = J.Character
      local F = k and k:FindFirstChildOfClass("Humanoid")
      if not k or not F then
        return
      end
      h = true
      local d = os.clock()
      while not o and (u and (J.Character == k and (k.Parent and os.clock() - d < 3.5))) do
        local F = k:FindFirstChild("Head")
        if F and ((F:FindFirstChild("HairAttachment") or F:FindFirstChild("HatAttachment") or F:FindFirstChildOfClass("Attachment"))) then
          break
        end
        task.wait(.1)
      end
      if o or not u or J.Character ~= k or not k.Parent then
        h = false
        return
      end
      local B = y
      local X = I(F.RigType)
      if o or not u or B ~= y or not X then
        h = false
        return
      end
      if J.Character ~= k or not k.Parent then
        h = false
        return
      end
      a()
      local function j(k)
        if not k:IsA("Model") then
          return false
        end
        local F = string.lower(k.Name)
        return ((F:find("helmet") or F:find("vest") or F:find("armor") or F:find("gear") or F:find("rig") or F:find("hat") or F:find("backpack") or F:find("bag") or F:find("pad") or F:find("mask") or F:find("cap") or F:find("hood"))) ~= nil
      end
      local function V(k)
        if Z[k] then
          return
        end
        if k:IsA("Accessory") or j(k) then
          for k, F in ipairs(k:GetDescendants()) do
            if F:IsA("BasePart") or F:IsA("Decal") or F:IsA("Texture") then
              e(F, "Transparency", 1)
            end
          end
        end
      end
      for O, p in ipairs(k:GetChildren()) do
        V(p)
      end
      local w = k:FindFirstChildOfClass("BodyColors")
      if next(X.bodyColors) then
        if w then
          for O, p in pairs(X.bodyColors) do
            e(w, O, p)
          end
        else
          local F = Instance.new("BodyColors")
          for O, p in pairs(X.bodyColors) do
            F[O] = p
          end
          F.Parent = k
          Z[F] = true
          table.insert(q, F)
        end
      end
      for F, d in pairs(X.partColors) do
        local B = k:FindFirstChild(F)
        if B and B:IsA("BasePart") then
          e(B, "Color", d)
        end
      end
      local s = k:FindFirstChildOfClass("Shirt")
      if s then
        e(s, "ShirtTemplate", X.shirtTemplate)
      elseif X.shirtTemplate ~= "" then
        local F = Instance.new("Shirt")
        F.ShirtTemplate = X.shirtTemplate
        F.Parent = k
        Z[F] = true
        table.insert(q, F)
      end
      local f = k:FindFirstChildOfClass("Pants")
      if f then
        e(f, "PantsTemplate", X.pantsTemplate)
      elseif X.pantsTemplate ~= "" then
        local F = Instance.new("Pants")
        F.PantsTemplate = X.pantsTemplate
        F.Parent = k
        Z[F] = true
        table.insert(q, F)
      end
      local M = k:FindFirstChildOfClass("ShirtGraphic")
      if M then
        e(M, "Graphic", X.graphic)
      elseif X.graphic ~= "" then
        local F = Instance.new("ShirtGraphic")
        F.Graphic = X.graphic
        F.Parent = k
        Z[F] = true
        table.insert(q, F)
      end
      local t = k:FindFirstChild("Head")
      if t and t:IsA("BasePart") then
        if X.headTransparency < 1 and t.Transparency > 0 then
          e(t, "Transparency", 0)
        end
        if X.faceTexture then
          local k = t:FindFirstChildOfClass("Decal")
          if k then
            e(k, "Texture", X.faceTexture)
            if k.Transparency > 0 then
              e(k, "Transparency", 0)
            end
          else
            local k = Instance.new("Decal")
            k.Name = "face"
            k.Face = Enum.NormalId.Front
            k.Texture = X.faceTexture
            k.Parent = t
            Z[k] = true
            table.insert(q, k)
          end
        end
      end
      if #X.accessories > 0 then
        local F = {}
        for k, d in ipairs(k:GetDescendants()) do
          if d:IsA("Attachment") and (d.Parent and (d.Parent:IsA("BasePart") and not F[d.Name])) then
            F[d.Name] = d
          end
        end
        for d, B in ipairs(X.accessories) do
          local X = B:Clone()
          local j = X:FindFirstChild("Handle")
          if j and j:IsA("BasePart") then
            local d, B = nil, nil
            for k, X in ipairs(j:GetChildren()) do
              if X:IsA("Attachment") and F[X.Name] then
                d = X
                B = F[X.Name]
                break
              end
            end
            if B and d then
              j.CFrame = B.WorldCFrame * d.CFrame:Inverse()
              local k = Instance.new("Weld")
              k.Name = "AccessoryWeld"
              k.Part0 = B.Parent
              k.Part1 = j
              k.C0 = B.CFrame
              k.C1 = d.CFrame
              k.Parent = j
            elseif t and t:IsA("BasePart") then
              j.CFrame = t.CFrame
              local k = Instance.new("Weld")
              k.Name = "AccessoryWeld"
              k.Part0 = t
              k.Part1 = j
              k.Parent = j
            end
            Z[X] = true
            table.insert(q, X)
            X.Parent = k
          else
            X:Destroy()
          end
        end
      end
      local z = workspace.CurrentCamera
      if z then
        local k = z:FindFirstChild("ZY_Viewmodel")
        if k then
          H(k)
        end
      end
      local function i()
        C = C + 1
        local F = C
        task.delay(.08, function ()
          if o or not u or F ~= C then
            return
          end
          if J.Character ~= k or not k.Parent then
            return
          end
          A()
        end)
      end
      table.insert(P, k.ChildAdded:Connect(function (F)
        if o or not u or h or Z[F] then
          return
        end
        if F:IsA("Accessory") or j(F) then
          V(F)
          task.defer(function ()
            if not o and (u and F.Parent == k) then
              V(F)
            end
          end)
        elseif F:IsA("Shirt") or F:IsA("Pants") or F:IsA("ShirtGraphic") or F:IsA("BodyColors") then
          i()
        end
      end))
      table.insert(P, k.ChildRemoved:Connect(function (O)
        if o or not u or h then
          return
        end
        if Z[O] then
          i()
        end
      end))
      local function U(k, F, d)
        if not k or not k.Parent then
          return
        end
        table.insert(P, (k:GetPropertyChangedSignal(F)):Connect(function ()
          if o or not u or h or L then
            return
          end
          local O, p = pcall(function ()
            return k[F]
          end)
          if O and p ~= d then
            v(k, F, true)
            i()
          end
        end))
      end
      if s then
        U(s, "ShirtTemplate", X.shirtTemplate)
      end
      if f then
        U(f, "PantsTemplate", X.pantsTemplate)
      end
      if t and X.partColors.Head then
        U(t, "Color", X.partColors.Head)
      end
      if t and X.faceTexture then
        local k = t:FindFirstChildOfClass("Decal")
        if k then
          U(k, "Texture", X.faceTexture)
        end
      end
      h = false
    end
    local function g()
      if not u and (not next(S) and #q == 0) then
        return
      end
      u = false
      y = y + 1
      C = C + 1
      a()
    end
    GK = g G(J.CharacterAdded, function (k)
      if o or not u then
        return
      end
      k:WaitForChild("Head", 5)
      task.wait(.9)
      if not o and (u and J.Character == k) then
        y = y + 1
        A()
      end
    end) local K = workspace.CurrentCamera if K then
      G(K.ChildAdded, function (k)
        if o or not u then
          return
        end
        if k.Name == "ZY_Viewmodel" or (k:IsA("Model") and k:FindFirstChild("Arms")) then
          task.defer(function ()
            H(k)
          end)
        end
      end)
    end
    local W = k:AddToggle("SkinPlayAsAvatar", {Title = "Play as your avatar"; Default = Fv.skin.avatar}) W:OnChanged(function (k)
      if o then
        return
      end
      if k and not u then
        u = true
        y = y + 1
        task.spawn(A)
      elseif not k then
        g()
      end
      Fv.skin.avatar = u
      dv()
      LK(u and "Avatar look applied" or "Original look restored", 2, "Play as your avatar")
    end)
    if Fv.skin.avatar and not u then
      u = true
      y = y + 1
      task.spawn(function ()
        local k = J.Character or J.CharacterAdded:Wait()
        if k then
          k:WaitForChild("Head", 5)
        end
        task.wait(1)
        if not o and u then
          A()
        end
      end)
    end
  end
  local f9 = B9("Optimization") local J9 = {} local function M9(k, F, d)
    J9[k] = f9:AddToggle("Opt_" .. k, {Title = F; Default = Fv.opt[k]})
    J9[k]:OnChanged(function (d)
      if Fv.opt[k] == d then
        return
      end
      Fv.opt[k] = d
      dv()
      uK(k, d)
      LK(d and "On" or "Off", 1.5, F)
    end)
  end
  f9:AddSection("Graphics") M9("shadows", "Disable Shadows", "Turns off global shadows") M9("postfx", "Disable Post-Processing", "Bloom, blur, color correction, sun rays, depth of field") M9("quality", "Force Quality Level", "Uses the Quality Level slider below. Off = game default") local t9 = f9:AddSlider("OptQualityLevel", {Title = "Quality Level", Default = Fv.opt.qualityLevel; Min = 1; Max = 21; Rounding = 0}) t9:OnChanged(function (k)
    k = tonumber(k)
    if not k then
      return
    end
    k = math.clamp(math.floor(k + .5), 1, 21)
    if Fv.opt.qualityLevel == k then
      return
    end
    Fv.opt.qualityLevel = k
    VK()
    if Fv.opt.quality then
      tK()
    end
  end) f9:AddSection("Effects & Meshes") M9("effects", "Disable Effects", "Particles, trails, beams, fire, smoke, sparkles") M9("meshLow", "Low Mesh Detail", "Sets mesh render fidelity to Performance (if supported)") M9("smoothPlastic", "Smooth Plastic Materials", "Makes all parts plain SmoothPlastic. Changes the look.") M9("hideDecals", "Hide Decals & Textures", "Makes decals and textures transparent. Changes the look.") M9("water", "Simplify Terrain", "No grass decoration, no water waves or reflections") f9:AddButton({Title = "Restore All Defaults", Callback = function ()
    local k = 0
    for F, d in ipairs(U) do
      Fv.opt[d] = false
      local B = pcall(uK, d, false)
      if not B then
        k = k + 1
      end
      local X = J9[d]
      if X then
        pcall(function ()
          X:SetValue(false)
        end)
      end
    end
    Fv.opt.qualityLevel = 1
    if t9 then
      pcall(function ()
        t9:SetValue(1)
      end)
    end
    pcall(zK)
    dv()
    if k > 0 then
      LK("Some settings could not be restored", 3, "Optimization")
    else
      LK("All optimization settings restored", 2, "Optimization")
    end
  end
  }) do
    local k = C
    local F = (B9("Theme")):AddDropdown("SilentAimTheme", {Title = "Theme", Values = k; Multi = false; AllowNull = false, Default = k9(k, Fv.theme)})
    F:OnChanged(function (F)
      if not table.find(k, F) or Fv.theme == F then
        return
      end
      Fv.theme = F
      dv()
      local d = pcall(function ()
        iv:SetTheme(F)
      end)
      if d then
        LK("Theme: " .. F, 2)
      else
        LK("Could not change the theme.", 3)
      end
      d9()
    end)
  end
  local z9 = B9("Config") local i9 = z9:AddToggle("SilentAimAutoSave", {Title = "Auto Save"; Default = Fv.autoSave}) i9:OnChanged(function (k)
    if Fv.autoSave == k then
      return
    end
    Fv.autoSave = k
    dv()
    if k then
      T(Fv.lastConfig)
      LK("Auto save on", 2)
    else
      LK("Auto save off", 2)
    end
  end) do
    local k = z9:AddToggle("SilentAimAutoExecute", {Title = "Auto Execute Re-Hopping", Default = Fv.autoExecute})
    k:OnChanged(function (k)
      if Fv.autoExecute == k then
        return
      end
      Fv.autoExecute = k
      dv()
      if not k then
        LK("Auto execute off", 2, "Auto Execute")
        return
      end
      local F = type(getgenv) == "function" and type((getgenv()).SilentAimQueueStatus) == "function"
      local d, B = nil, nil
      if F then
        local k, F, X = pcall((getgenv()).SilentAimQueueStatus)
        if k then
          d, B = F, X
        end
      end
      if d == "unsupported" then
        LK("Auto Execute is unavailable.", 4, "Auto Execute")
      elseif d == "nosource" then
        LK("Auto Execute is unavailable.", 5, "Auto Execute")
      else
        LK("On: runs again after a teleport", 2, "Auto Execute")
      end
    end)
  end; (z9:AddToggle("SilentAimStartHidden", {Title = "Start Menu Hidden"; Default = Fv.startHidden})):OnChanged(function (k)
    if Fv.startHidden == ((k == true)) then
      return
    end
    Fv.startHidden = k == true
    dv()
  end) F9(z9, "GuiKey") z9:AddSection("Profiles") local u9 = Fv.lastConfig z9:AddInput("SilentAimConfigName", {Title = "Config name", Default = u9, Placeholder = "e.g. legit"; Numeric = false; Finished = false; Callback = function (O)
    u9 = O
  end
  }) local h9 = c() AK = z9:AddDropdown("SilentAimConfigList", {Title = "Config list", Values = h9; Multi = false, AllowNull = false}) AK:OnChanged(function (k)
    if type(k) == "string" then
      KK = k
    end
    d9()
  end) if Fv.lastConfig and table.find(h9, Fv.lastConfig) then
    KK = Fv.lastConfig
    pcall(function ()
      AK:SetValue(Fv.lastConfig)
    end)
  end
  gK = function (k)
    local F = c()
    local d = pcall(function ()
      AK:SetValues(F)
    end)
    if not d then
      LK("Could not refresh the config list.", 3)
    end
    if k and table.find(F, k) then
      KK = k
      pcall(function ()
        AK:SetValue(k)
      end)
    end
  end
  z9:AddButton({Title = "Save As", Callback = function ()
    local k = I(u9)
    if not k then
      LK("Use up to 32 letters, numbers, spaces, underscores or hyphens.", 3)
      return
    end
    local F = T(k)
    if not F then
      LK("Could not write config " .. k, 3)
      return
    end
    Fv.lastConfig = k
    dv()
    gK(k)
    LK("Saved: " .. k, 2)
  end
  }) z9:AddButton({Title = "Save Selected"; Callback = function ()
    if not KK then
      LK("Select a config first", 2)
      return
    end
    local k = T(KK)
    if not k then
      LK("Could not write config " .. KK, 3)
      return
    end
    Fv.lastConfig = KK
    dv()
    LK("Saved: " .. KK, 2)
  end
  }) z9:AddButton({Title = "Load Selected"; Callback = function ()
    if not KK then
      LK("Select a config first", 2)
      return
    end
    local k = i.fallback[g(KK)] or K(g(KK))
    if not k then
      LK("Config not found: " .. KK, 3)
      return
    end
    A(H(k))
    Fv.lastConfig = KK
    dv()
    for k, F in ipairs(U) do
      pcall(uK, F, Fv.opt[F] == true)
    end
    local F = {}
    for k, d in pairs(a.controls or {}) do
      F[k] = wv.profileValue(d)
    end
    wv.profileRestoring = true
    HK()
    a.controls = F
    wv.profileSync()
    LK("Loaded: " .. KK, 2)
  end
  }) local L9 = nil local y9 = 0 z9:AddButton({Title = "Delete Selected", Callback = function ()
    if not KK then
      LK("Select a config first", 2)
      return
    end
    if L9 ~= KK or os.clock() - y9 > 3 then
      L9 = KK
      y9 = os.clock()
      LK("Click Delete again within 3s to delete " .. KK, 3)
      return
    end
    L9 = nil
    if type(delfile) ~= "function" then
      LK("Could not delete this config.", 3)
      return
    end
    local k = pcall(delfile, g(KK))
    if not k then
      LK("Could not delete " .. KK, 3)
      return
    end
    if Fv.lastConfig == KK then
      Fv.lastConfig = "default"
      dv()
    end
    local F = KK
    KK = nil
    gK(nil)
    LK("Deleted: " .. F, 2)
  end
  }) do
    local k = false
    local function F(d)
      local B = iv.native and iv.native.Window
      if not B or type(B.AddDialog) ~= "function" then
        k = false
        LK("Confirmation dialog unavailable; script was not unloaded.", 4, "Unload Script")
        return
      end
      local X
      X = B:AddDialog("UnloadConfirm" .. d, {Title = d == 1 and "Unload Script?" or "Final confirmation", Description = d == 1 and "Do you want to unload the script?" or "Are you sure? This stops all features."; AutoDismiss = false, OutsideClickDismiss = false; FooterButtons = {Cancel = {Title = "Cancel"; Order = 1; Variant = "Secondary", Callback = function (O)
        O:Dismiss()
        k = false
      end
      }, Confirm = {Title = d == 1 and "Continue" or "Unload", Order = 2, Variant = "Destructive", Callback = function (B)
        B:Dismiss()
        if d == 1 then
          task.defer(function ()
            if not o and k then
              F(2)
            end
          end)
        else
          k = false
          YK()
          pcall(function ()
            (game:GetService("StarterGui")):SetCore("SendNotification", {Title = "XGOD Hub"; Text = "Script unload completed"; Duration = 5})
          end)
        end
      end
      }}})
    end
    z9:AddButton({Title = "Unload Script", Callback = function ()
      if o or k then
        return
      end
      k = true
      local d = pcall(F, 1)
      if not d then
        k = false
        LK("Confirmation dialog unavailable; script was not unloaded.", 4, "Unload Script")
      end
    end
    })
  end
  HK = function ()
    pcall(function ()
      wv.ui.enabled:SetValue(a.Enabled)
    end)
    pcall(function ()
      wv.ui.wallCheck:SetValue(a.WallCheck)
    end)
    for k, F in pairs(J9) do
      pcall(function ()
        F:SetValue(Fv.opt[k] == true)
      end)
    end
    pcall(function ()
      t9:SetValue(Fv.opt.qualityLevel)
    end)
    pcall(function ()
      wv.ui.fovEnabled:SetValue(a.FOVEnabled)
    end)
    pcall(function ()
      wv.ui.fovVisible:SetValue(a.FOVVisible)
    end)
    pcall(function ()
      wv.ui.fovRadius:SetValue(a.FOVRadius)
    end)
    pcall(function ()
      wv.ui.targetMode:SetValue(a.Mode)
    end)
    pcall(function ()
      wv.ui.bossPriority:SetValue(a.BossPriority)
    end)
    for O, p in ipairs({"ToggleKey"; "FOVKey", "GuiKey"}) do
      O9(p, false)
    end
    bv = nil
  end
  G(B.InputBegan, function (k)
    if B:GetFocusedTextBox() then
      return
    end
    local F = pK(k)
    if not F then
      return
    end
    if WK then
      local k = WK
      if F == "Escape" then
        WK = nil
        O9(k, false)
      elseif F == "MouseButton1" then
        return
      elseif F == "Backspace" or F == "Delete" then
        WK = nil
        lK(k, "None")
        DK(k)
        O9(k, false)
        LK(cK[k] .. " cleared", 2)
      else
        local d = RK(k, F)
        WK = nil
        if d then
          O9(k, false)
          LK(F .. (" is already used by " .. d), 3)
        else
          lK(k, F)
          DK(k)
          O9(k, false)
          LK(cK[k] .. (" set to " .. F), 2)
        end
      end
      return
    end
    if F == a.ToggleKey then
      a.Enabled = not a.Enabled
      jv()
      if IK then
        IK()
      end
      LK(a.Enabled and "Enabled" or "Disabled", 2, "Silent Aim")
    elseif F == a.FOVKey then
      a.FOVVisible = not a.FOVVisible
      jv()
      if mK then
        mK()
      end
      LK(a.FOVVisible and "Enabled" or "Disabled", 2, "FOV Circle")
    elseif F == a.GuiKey then
      pcall(function ()
        p9:Minimize()
      end)
    elseif F == Fv.binds.stretch then
      wv.toggleStretch()
    elseif F == Fv.binds.esp then
      local k = Fv.visual.esp
      k.enabled = not k.enabled
      VK()
      pcall(function ()
        yK.toggles.enabled:SetValue(k.enabled)
      end)
      LK(k.enabled and "Enabled" or "Disabled", 2, "ESP")
    end
  end)
  for k, F in ipairs(U) do
    if Fv.opt[F] then
      uK(F, true)
    end
  end
  wv.executor = ((function ()
    local k = {isfile = isfile, readfile = readfile, writefile = writefile; listfiles = listfiles; loadfile = loadfile, makefolder = makefolder, isfolder = isfolder, getcustomasset = getcustomasset, getsynasset = getsynasset}
    local F = {}
    local function d(k, d)
      if type(d) == "function" then
        table.insert(F, {name = k; fn = d})
      end
    end
    d("request", request)
    d("http_request", http_request)
    if type(syn) == "table" then
      d("syn.request", syn.request)
    end
    if type(http) == "table" then
      d("http.request", http.request)
    end
    local B = {}
    for F, d in ipairs({"isfile", "readfile", "writefile", "listfiles", "loadfile"; "makefolder", "isfolder"; "getcustomasset"; "getsynasset"}) do
      B[d] = type(k[d]) == "function"
    end
    local X, j = pcall(function ()
      return game.HttpGet
    end)
    B.httpGet = X and type(j) == "function"
    B.request = #F > 0
    local V = {image = "not attempted"; http = "not attempted"}
    local w = {api = k}
    function w.status()
      local k = {image = V.image, http = V.http}
      for O, p in pairs(B) do
        k[O] = p
      end
      return k
    end
    function w.imageStatus(k)
      V.image = k
    end
    function w.fetch(k, d)
      if B.httpGet then
        local F, B = pcall(j, game, k)
        if F and (type(B) == "string" and ((not d or d(B)))) then
          V.http = "HttpGet ok"
          return B
        end
      end
      for F, B in ipairs(F) do
        local X, j = pcall(B.fn, {Url = k; Method = "GET"})
        if X and type(j) == "table" then
          local k = j.StatusCode or j.Status
          local F = j.Body
          if type(k) == "number" and (k >= 200 and (k < 300 and (type(F) == "string" and ((not d or d(F)))))) then
            V.http = B.name .. " ok"
            return F
          end
        end
      end
      V.http = ((not B.httpGet and not B.request)) and "unavailable" or "failed"
      return nil
    end
    function w.logoFile(F)
      if not B.writefile then
        V.image = "filesystem unavailable"
        return nil
      end
      local d = w.fetch(F, function (k)
        return #k >= 4 and (#k <= 2097152 and (k:sub(1, 3) == "���" and k:sub(- 2) == "��"))
      end)
      if not d then
        V.image = "image download failed"
        return nil
      end
      local X = "hushus-menu-logo-2d263b49.jpg"
      local j, s = false, nil
      if B.readfile then
        j, s = pcall(k.readfile, X)
      end
      if not j or s ~= d then
        local F = pcall(k.writefile, X, d)
        if not F then
          V.image = "file write failed"
          return nil
        end
        if B.readfile then
          j, s = pcall(k.readfile, X)
          if not j or s ~= d then
            V.image = "file mismatch"
            return nil
          end
        end
      end
      return X
    end
    function w.asset(F, d)
      local B = {"getcustomasset"; "getsynasset"}
      while d <= #B do
        local X = B[d]
        local j = k[X]
        d = d + 1
        if type(j) == "function" then
          local k, B = pcall(j, F)
          if k and (type(B) == "string" and B ~= "") then
            return B, d, X
          end
        end
      end
      return nil, d
    end
    return w
  end))()
  f.SilentAimExecutorStatus = wv.executor.status
  wv.teleportBootstrap = [====[
if not game:IsLoaded() then game.Loaded:Wait() end
task.wait(1)
local SA = {}
-- ===== EXECUTOR COMPATIBILITY ADAPTER =====
-- Presence is not proof of working support: calls remain protected.
SA.executor = (function()
    local api = {
        isfile = isfile, readfile = readfile, writefile = writefile,
        listfiles = listfiles, loadfile = loadfile, makefolder = makefolder, isfolder = isfolder,
        getcustomasset = getcustomasset, getsynasset = getsynasset,
    }
    local requests = {}
    local function addRequest(name, fn)
        if type(fn) == "function" then table.insert(requests, {name = name, fn = fn}) end
    end
    addRequest("request", request)
    addRequest("http_request", http_request)
    if type(syn) == "table" then addRequest("syn.request", syn.request) end
    if type(http) == "table" then addRequest("http.request", http.request) end
    local caps = {}
    for _, name in ipairs({"isfile", "readfile", "writefile", "listfiles", "loadfile", "makefolder", "isfolder", "getcustomasset", "getsynasset"}) do
        caps[name] = type(api[name]) == "function"
    end
    local okGet, getMethod = pcall(function() return game.HttpGet end)
    caps.httpGet = okGet and type(getMethod) == "function"
    caps.request = #requests > 0
    local state = {image = "not attempted", http = "not attempted"}
    local adapter = {api = api}
    function adapter.status()
        local out = {image = state.image, http = state.http}
        for k, v in pairs(caps) do out[k] = v end
        return out
    end
    function adapter.imageStatus(value) state.image = value end
    function adapter.fetch(url, valid)
        if caps.httpGet then
            local ok, data = pcall(getMethod, game, url)
            if ok and type(data) == "string" and (not valid or valid(data)) then
                state.http = "HttpGet ok"
                return data
            end
        end
        for _, entry in ipairs(requests) do
            local ok, response = pcall(entry.fn, {Url = url, Method = "GET"})
            if ok and type(response) == "table" then
                local code = response.StatusCode or response.Status
                local data = response.Body
                if type(code) == "number" and code >= 200 and code < 300
                    and type(data) == "string" and (not valid or valid(data)) then
                    state.http = entry.name .. " ok"
                    return data
                end
            end
        end
        state.http = (not caps.httpGet and not caps.request) and "unavailable" or "failed"
        return nil
    end
    function adapter.logoFile(url)
        if not (caps.isfile and caps.readfile and caps.writefile) then
            state.image = "filesystem unavailable"
            return nil
        end
        local data = adapter.fetch(url, function(value)
            return #value == 43022 and value:sub(1, 3) == "\255\216\255" and value:sub(-2) == "\255\217"
        end)
        if not data then state.image = "image download failed"; return nil end
        local path = "hushus-menu-logo-dfdc575b.jpg"
        local ok, exists = pcall(api.isfile, path)
        if not ok then state.image = "file check failed"; return nil end
        if not exists then
            local written = pcall(api.writefile, path, data)
            if not written then state.image = "file write failed"; return nil end
        end
        local readOk, saved = pcall(api.readfile, path)
        if not readOk or saved ~= data then state.image = "file mismatch"; return nil end
        return path
    end
    function adapter.asset(path, index)
        local names = {"getcustomasset", "getsynasset"}
        while index <= #names do
            local name = names[index]
            local fn = api[name]
            index = index + 1
            if type(fn) == "function" then
                local ok, value = pcall(fn, path)
                if ok and type(value) == "string" and value ~= "" then
                    return value, index, name
                end
            end
        end
        return nil, index
    end
    return adapter
end)()
-- ===== /EXECUTOR COMPATIBILITY ADAPTER =====
-- Teleport bootstrap. Prefer Loader.lua in the executor workspace root.
-- Source version marker for packaging only, not validation: XGOD_RELEASE_SHA256=84497e2b0e8adb7b52528bc3c97486dd9b0af0f27394e72cc95d75cd5f15eea9
local api = SA.executor.api
local source, selected
local knownExists = false
local knownMissing = false
if type(api.isfile) == "function" then
    local ok, exists = pcall(api.isfile, "Loader.lua")
    if ok and exists == true then knownExists = true end
    if ok and exists == false then knownMissing = true end
end
if not knownMissing then
    if type(api.readfile) == "function" then
        local ok, text = pcall(api.readfile, "Loader.lua")
        if ok then
            if type(text) ~= "string" or not text:match("%S") then
                error("SilentAim Auto Execute: local Loader.lua is empty or unreadable", 0)
            end
            source, selected = text, "local"
        elseif knownExists then
            error("SilentAim Auto Execute: local Loader.lua is unreadable", 0)
        end
    elseif knownExists then
        error("SilentAim Auto Execute: local Loader.lua exists but readfile is unavailable", 0)
    end
end
if not source then
    local url = "https://raw.githubusercontent.com/matiasxgod/xgodhub/refs/heads/main/Loader.lua"
    source = SA.executor.fetch(url, function(text)
        return type(text) == "string" and text:match("%S") ~= nil
    end)
    selected = "public"
end
if not source then
    error("SilentAim Auto Execute: public Loader.lua unavailable", 0)
end
if type(loadstring) ~= "function" then error("SilentAim Auto Execute: loadstring unavailable", 0) end
local chunk, problem = loadstring(source, "SilentAimAutoExecute")
if not chunk then error("SilentAim Auto Execute: invalid " .. selected .. " source: " .. tostring(problem), 0) end
return chunk()

]====]
  do
    local k = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
    local F = 0
    local function d()
      if type(k) ~= "function" then
        return "unsupported", "Auto Execute is unavailable."
      end
      return "ok", "destination will try workspace Loader.lua, then the fixed public loader"
    end
    f.SilentAimQueueStatus = d
    if type(k) == "function" then
      s = J.OnTeleport:Connect(function (d)
        if o or not Fv.autoExecute or d == Enum.TeleportState.Failed then
          return
        end
        local B = os.clock()
        if B - F < 5 then
          return
        end
        if type(dv) == "function" then
          pcall(dv)
        end
        local X = pcall(k, wv.teleportBootstrap)
        if X then
          F = B
        end
      end)
    end
  end
  function wv.fixScrollFrames()
  end
  wv.fixScrollFrames()
  function wv.installScrollWheel()
    if wv.scrollWheelInstalled then
      return
    end
    wv.scrollWheelInstalled = true
    local k = 64
    local function F(k, d, B)
      if not k or B > 8 then
        return
      end
      for k, X in ipairs(k:GetChildren()) do
        if X:IsA("ScrollingFrame") and (X.Visible ~= false and (X.ScrollingEnabled ~= false and X.ScrollingDirection ~= Enum.ScrollingDirection.X)) then
          table.insert(d, X)
        end
        F(X, d, B + 1)
      end
    end
    local function d()
      local k = {}
      local d = wv.windowGui or wv.windowFrame
      if d then
        pcall(function ()
          F(d, k, 0)
        end)
      end
      return k
    end
    local function X(k, F)
      local d, B = pcall(k)
      if d and (type(B) == "number" and B == B) then
        return B
      end
      return F
    end
    local function j(k)
      return X(function ()
        return k.CanvasPosition.Y
      end, 0)
    end
    local function V(k)
      return X(function ()
        return k.AbsoluteSize.Y
      end, 0)
    end
    local function w(k)
      local F = X(function ()
        return k.CanvasSize.Y.Offset
      end, 0)
      for O, p in ipairs({function ()
        return k.AbsoluteCanvasSize.Y
      end; function ()
        return k.AbsoluteContentSize.Y
      end
      }) do
        local k = X(p, 0)
        if k > F then
          F = k
        end
      end
      if F <= 0 then
        local d = k:FindFirstChildOfClass("UIListLayout")
        if d then
          F = X(function ()
            return d.AbsoluteContentSize.Y
          end, 0) + 12
        end
      end
      return F
    end
    local function s(O)
      return w(O) > V(O) + 1
    end
    local function f(k, F, d)
      local B = k
      while B and B ~= wv.windowGui do
        if B:IsA("GuiObject") then
          if B.Visible == false then
            return false
          end
          if B.ClipsDescendants then
            local k, X = B.AbsolutePosition, B.AbsoluteSize
            if not k or not X or F < k.X or F > k.X + X.X or d < k.Y or d > k.Y + X.Y then
              return false
            end
          end
        end
        B = B.Parent
      end
      return true
    end
    local function J()
      local k
      pcall(function ()
        k = B:GetMouseLocation()
      end)
      if not k or not k.X then
        return nil
      end
      local function F(k, F)
        local B, X = nil, math.huge
        for d, j in ipairs(d()) do
          local V, w
          pcall(function ()
            V, w = j.AbsolutePosition, j.AbsoluteSize
          end)
          if V and (w and (V.X and (w.X and (w.X > 1 and (w.Y > 1 and (k >= V.X and (k <= V.X + w.X and (F >= V.Y and (F <= V.Y + w.Y and (f(j, k, F) and s(j))))))))))) then
            local k = w.X * w.Y
            if k < X then
              B, X = j, k
            end
          end
        end
        return B
      end
      local X = F(k.X, k.Y)
      if X then
        return X
      end
      local j = 0
      pcall(function ()
        local k = (game:GetService("GuiService")):GetGuiInset()
        j = k.Y or 0
      end)
      if j > 0 then
        X = F(k.X, k.Y - j) or F(k.X, k.Y + j)
      end
      return X
    end
    local function M(F, d)
      if not F then
        return false
      end
      local B, X = V(F), w(F)
      if X <= B + 1 then
        return false
      end
      local s = X - B
      local f = math.clamp(j(F) - d * k, 0, s)
      F.CanvasPosition = Vector2.new(0, f)
      return true
    end
    local function t()
      local k = wv.windowFrame
      if not k then
        return false
      end
      local F = true
      pcall(function ()
        F = k.Visible
      end)
      if F == false then
        return false
      end
      if wv.windowGui then
        local k = true
        pcall(function ()
          k = wv.windowGui.Enabled
        end)
        if k == false then
          return false
        end
      end
      return true
    end
    local z = false
    local i = {}
    local function u(k, F)
      local d = i[k]
      if d then
        d.delta = d.delta + F
        return
      end
      d = {before = j(k), delta = F}
      i[k] = d
      task.delay(.02, function ()
        i[k] = nil
        if o or not k.Parent or not t() or k.ScrollingEnabled == false or k.Visible == false then
          return
        end
        if math.abs(j(k) - d.before) < 1 then
          M(k, d.delta)
        end
      end)
    end
    local function h(k)
      if o or not k then
        return
      end
      if k.UserInputType ~= Enum.UserInputType.MouseWheel then
        return
      end
      if not t() then
        return
      end
      local F = 0
      pcall(function ()
        F = k.Position.Z
      end)
      if F == 0 then
        return
      end
      local d
      pcall(function ()
        d = B:GetFocusedTextBox()
      end)
      if d then
        return
      end
      local X = J()
      if not X then
        return
      end
      u(X, F)
    end
    pcall(function ()
      G(B.InputChanged, function (k, F)
        if k and k.UserInputType == Enum.UserInputType.MouseWheel then
          z = true
        end
        h(k)
      end)
    end)
    pcall(function ()
      G(B.InputBegan, function (O, p)
        if z then
          return
        end
        h(O)
      end)
    end)
  end
  wv.installScrollWheel()
  function wv.fixTabStrip()
    local k, F = pcall(function ()
      return p9.TabHolder
    end)
    if not k or not F then
      return
    end
    pcall(function ()
      F.ScrollingEnabled = true
      F.ScrollingDirection = Enum.ScrollingDirection.Y
      F.ScrollBarThickness = 3
      F.ScrollBarImageTransparency = .6
      F.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
    end)
    local d = F:FindFirstChildOfClass("UIListLayout")
    local function B()
      local k = 0
      if d then
        k = d.AbsoluteContentSize.Y
      end
      local B = F.AbsoluteSize.Y or 0
      local X = math.max(56, B * .3)
      F.CanvasSize = UDim2.fromOffset(0, math.max(k + X, B))
    end
    B()
    if d then
      pcall(function ()
        (d:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(B)
      end)
    end
    pcall(function ()
      (F:GetPropertyChangedSignal("AbsoluteSize")):Connect(B)
    end)
    local function X(k)
      if not k or not k.Parent then
        return
      end
      local d = k.AbsolutePosition.Y - F.AbsolutePosition.Y
      local B = F.AbsoluteSize.Y
      local X = F.CanvasPosition.Y
      if d < 0 then
        F.CanvasPosition = Vector2.new(0, math.max(0, (X + d) - 6))
      elseif d + k.AbsoluteSize.Y > B then
        F.CanvasPosition = Vector2.new(0, (((X + d) + k.AbsoluteSize.Y) - B) + 6)
      end
    end
    local j = setmetatable({}, {__mode = "k"})
    local function V(k)
      if j[k] then
        return
      end
      j[k] = true
      pcall(function ()
        k.MouseButton1Click:Connect(function ()
          task.defer(function ()
            B()
            X(k)
          end)
        end)
      end)
    end
    for k, F in ipairs(F:GetChildren()) do
      if F:IsA("TextButton") then
        V(F)
      end
    end
    pcall(function ()
      F.ChildAdded:Connect(function (k)
        if k:IsA("TextButton") then
          V(k)
        end
        task.defer(B)
      end)
    end)
    local w = p9.SelectTab
    if type(w) == "function" then
      p9.SelectTab = function (k, d)
        local j = w(k, d)
        task.defer(function ()
          B()
          local k = {}
          for F, d in ipairs(F:GetChildren()) do
            if d:IsA("TextButton") then
              table.insert(k, d)
            end
          end
          table.sort(k, function (k, F)
            return k.AbsolutePosition.Y < F.AbsolutePosition.Y
          end)
          X(k[d or 1])
        end)
        return j
      end
    end
  end
  wv.fixTabStrip()
  CK()
  pcall(function ()
    p9:SelectTab(1)
  end)
  task.delay(.5, function ()
    if not o then
      pcall(wv.fixScrollFrames)
    end
  end)
  wv.mobileError = select(2, pcall(function ()
    local F = false
    pcall(function ()
      F = B.TouchEnabled == true
      if not F and B.KeyboardEnabled == false then
        F = true
      end
    end)
    if not F then
      pcall(function ()
        local k = workspace.CurrentCamera
        local d = k and k.ViewportSize
        if d and (d.X and (d.Y and d.Y > d.X)) then
          F = true
        end
      end)
    end
    if not F then
      return
    end
    if f.SilentAimMobileCleanup then
      pcall(f.SilentAimMobileCleanup)
    end
    if o then
      return
    end
    local d = B
    local X = wv.mobileState or {}
    wv.mobileState = X
    X.connections = X.connections or {}
    X.openWanted = not Fv.startHidden
    X.fromButton = false
    X.wiredSliders = 0
    X.wiredToggles = 0
    local function j(k)
      if k then
        table.insert(X.connections, k)
      end
      return k
    end
    local function V(O, p)
      if not O then
        return nil
      end
      return j(O:Connect(p))
    end
    local function w()
      local k = workspace.CurrentCamera
      local F = k and k.ViewportSize
      return (F and F.X) or 0, (F and F.Y) or 0
    end
    local function s()
      return wv.mobileSliders or {}
    end
    local function M()
      return wv.mobileToggles or {}
    end
    local t = wv.windowFrame
    local function z(k, F)
      local d, B = w()
      local X, j = 0, 0
      pcall(function ()
        X, j = t.AbsoluteSize.X, t.AbsoluteSize.Y
      end)
      if X <= 1 or j <= 1 then
        pcall(function ()
          X, j = t.Size.X.Offset, t.Size.Y.Offset
        end)
      end
      if X <= 1 or j <= 1 then
        X, j = L, y
      end
      return math.clamp(k, 0, math.max(0, d - X)), math.clamp(F, 0, math.max(0, B - j))
    end
    local function i(k)
      X.openWanted = k
      pcall(function ()
        if X.button then
          X.button.Text = k and "X" or "SA"
        end
      end)
      pcall(function ()
        if type(p9.Minimize) == "function" then
          if p9.Minimized == nil or p9.Minimized == k then
            p9:Minimize()
          end
        end
      end)
    end
    X.setMenuOpen = i
    do
      local F = 44
      local B = {}
      pcall(function ()
        table.insert(B, gethui and gethui() or game:GetService("CoreGui"))
      end)
      pcall(function ()
        local k = game:GetService("CoreGui")
        local F = false
        for O, p in ipairs(B) do
          if p == k then
            F = true
          end
        end
        if not F then
          table.insert(B, k)
        end
      end)
      local j = {}
      do
        local k, F = pcall(function ()
          return gethui and gethui() or nil
        end)
        if k and F then
          table.insert(j, F)
        end
        for k, F in ipairs(B) do
          local d = false
          for O, p in ipairs(j) do
            if p == F then
              d = true
            end
          end
          if not d then
            table.insert(j, F)
          end
        end
      end
      local s = nil
      for k, F in ipairs(j) do
        if not s then
          pcall(function ()
            for k, F in ipairs(F:GetChildren()) do
              if F:IsA("ScreenGui") and F.Name == "SilentAimMobileGui" then
                F:Destroy()
              end
            end
            local k = Instance.new("ScreenGui")
            k.Name = "SilentAimMobileGui"
            k.ResetOnSpawn = false
            k.IgnoreGuiInset = true
            k.DisplayOrder = 9999
            k.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            k.Parent = F
            if k.Parent == nil then
              k = nil
            end
            s = k
          end)
        end
      end
      X.gui = s
      local f = J:FindFirstChildOfClass("PlayerGui")
      local M = Instance.new("TextButton")
      M.Name = "SilentAimMenuButton"
      M.AnchorPoint = Vector2.new(1, 0)
      M.Position = UDim2.new(1, - 12, 0, 8)
      M.Size = UDim2.fromOffset(F, F)
      M.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
      M.BackgroundTransparency = .1
      M.BorderSizePixel = 0
      M.Text = X.openWanted and "X" or "SA"
      M.TextColor3 = Color3.fromRGB(235, 235, 240)
      M.TextSize = 15
      M.Font = Enum.Font.GothamBold
      M.ZIndex = 999
      pcall(function ()
        M.Active = true
      end)
      M.Parent = s or f
      pcall(function ()
        local k = Instance.new("UICorner")
        k.CornerRadius = UDim.new(1, 0)
        k.Parent = M
      end)
      X.button = M
      local t, z
      local u = pcall(function ()
        local F = "9882b265598278496e31467174354f4b345731335822314f5823353826402728432520341b263f182035181d33121d3027162514152511192b1013220d16260c13220b12200c101d0c0b1508101d070d1a070b17050a16060913040813020610"
        local d = [====[
1f1f1f1f1e1e1c1c191515120d0c0d1919120c0f0c03070e0e100810181818151f1e1c1e1e1d1b1b1a15140d07060c1212140f0d03030c0b1008100b11170f131c1c19191a1e1d1b1a19120e07030905090b0c06030a0b04040809090e11131a1a1916120f0f141a1712120d0805000408040501030605041010090e13171b1c1a19150f0d0306160e0c12120a05050404080501010502080b0a1113171b17151c1a160d0703060f1212120e0b0802010101030002020409050b1117170d0f151e1c1a140f0a06070a0d0f0e0902000200010000000209030a12120f120f12191f1e1c1a150e0e0c06060603030301040600000000010303070c070d121515191c1d1c1b1a16110e0a06060100000203010100010503070d0d0d120c0c0f14191b1916141111110b0909040000040603030603060a0d0e0e120f0c070d15161a1c1b17130b0b0b09090402020509090a0703030c0b0c0c0a0a070c12161a1c1e1d1b1a17110b0a0504020202050400020200050504080f121515191a1c1e1e1e1d1d1818171008040202010106050505050a05060b0511120d0f191c1e1e1c1b1d1d181810080804040906070a07030307030c0d060a120c0c0f15191a1c1e1e1717131008101009090b0a071211121214161319171714121a1c19191c1e1f1f1a171708080b09090b0b0c0e14161617160f0c0d0d12151a1a1c1e1f1e1f1f1f18181008100e0a13131717171a17161514121212121519191a1c1e1e1f1f1f1f1d180810180e0c1717171b1a19151415161619191a1b1b1c1d1e1e1f1f1f1f1f
]====]
        z = Instance.new("Frame")
        z.Name = "SilentAimLogoPreview"
        local B = z
        B.Size = UDim2.new(1, 0, .5625, 0)
        B.Position = UDim2.new(0, 0, .21875, 0)
        B.BackgroundTransparency = 1
        B.BorderSizePixel = 0
        B.ZIndex = M.ZIndex + 1
        local X = {}
        for k = 1, #F, 6 do
          X[#X + 1] = Color3.fromRGB(tonumber(F:sub(k, k + 1), 16), tonumber(F:sub(k + 2, k + 3), 16), tonumber(F:sub(k + 4, k + 5), 16))
        end
        for k = 0, 17, 1 do
          local F = 0
          while F < 32 do
            local j = ((k * 32 + F)) * 2 + 1
            local V = d:sub(j, j + 1)
            local w = F + 1
            while w < 32 and d:sub(((k * 32 + w)) * 2 + 1, ((k * 32 + w)) * 2 + 2) == V do
              w += 1
            end
            local s = Instance.new("Frame")
            s.Name = "Pixel"
            s.BorderSizePixel = 0
            s.Position = UDim2.fromScale(F / 32, k / 18)
            s.Size = UDim2.fromScale(((w - F)) / 32, .055555555555555552)
            s.BackgroundColor3 = X[tonumber(V, 16) + 1]
            s.ZIndex = M.ZIndex + 2
            s.Parent = B
            F = w
          end
        end
        B.Parent = M
      end)
      if u and (z and z.Parent == M) then
        t = z
        M.TextTransparency = 1
      elseif z then
        pcall(function ()
          z:Destroy()
        end)
      end
      task.spawn(function ()
        pcall(function ()
          if o or X.button ~= M or not M.Parent then
            return
          end
          local k = "https://raw.githubusercontent.com/matiasxgod/xgodhub/main/SilentAimMenuButton.jpg"
          local F = Instance.new("ImageLabel")
          F.Name = "SilentAimMenuLogo"
          F.BackgroundTransparency = 1
          F.Size = UDim2.new(1, 0, 1, 0)
          F.ScaleType = Enum.ScaleType.Fit
          F.ZIndex = M.ZIndex + 3
          F.Visible = false
          F.Parent = M
          local d = Instance.new("UICorner")
          d.CornerRadius = UDim.new(1, 0)
          d.Parent = F
          local B, j = 0, "direct URL"
          local function w()
            return not o and (X.button == M and M.Parent ~= nil)
          end
          local function s()
            if not w() then
              return
            end
            F.Visible = F.IsLoaded == true
            if t then
              t.Visible = not F.Visible
            end
            M.TextTransparency = ((F.Visible or t ~= nil)) and 1 or 0
            if F.Visible then
              wv.executor.imageStatus(j .. " loaded")
            end
          end
          V(F:GetPropertyChangedSignal("IsLoaded"), s)
          local f
          local function J(k, d, X)
            if not w() then
              return
            end
            B = B + 1
            local V = B
            j = d
            F.Visible = false
            M.TextTransparency = t and 1 or 0
            wv.executor.imageStatus(d .. " pending")
            local f = pcall(function ()
              F.Image = k
            end)
            if f then
              s()
            end
            if f and F.IsLoaded then
              return
            end
            if not f then
              X()
              return
            end
            task.delay(5, function ()
              if w() and (B == V and not F.IsLoaded) then
                X()
              end
            end)
          end
          f = function (k, F)
            if not w() then
              return
            end
            local d, B, X = wv.executor.asset(k, F)
            if not d then
              wv.executor.imageStatus("asset unavailable or image failed")
              return
            end
            J(d, X, function ()
              f(k, B)
            end)
          end
          J(k, "direct URL", function ()
            if not w() then
              return
            end
            local F = wv.executor.logoFile(k)
            if F and w() then
              f(F, 1)
            end
          end)
        end)
      end)
      local h, L, y = nil, nil, false
      local C = nil
      local function U(k, d)
        local B, X = w()
        M.Position = UDim2.new(1, math.clamp(k, math.min(0, F - B), 0), 0, math.clamp(d, 0, math.max(0, (X - F) - 8)))
      end
      local function q(k)
        if not k then
          return false
        end
        local F, d = M.AbsolutePosition, M.AbsoluteSize
        if not F or not d or d.X < 1 then
          return false
        end
        local B = 10
        return k.X >= F.X - B and (k.X <= (F.X + d.X) + B and (k.Y >= F.Y - B and k.Y <= (F.Y + d.Y) + B))
      end
      local function Z()
        h, C, y = nil, nil, false
      end
      local function S(k, F)
        if not k then
          return
        end
        if h then
          if F == C then
            return
          end
          Z()
        end
        h = k
        C = F
        local d = M.Position
        L = {x = d.X.Offset; y = d.Y.Offset}
        y = false
      end
      local function n(k)
        if not h or not k then
          return
        end
        local F = k - h
        if math.abs(F.X) > 6 or math.abs(F.Y) > 6 then
          y = true
        end
        if y then
          U(L.x + F.X, L.y + F.Y)
        end
      end
      local function P()
        if not h then
          return
        end
        local k = y
        Z()
        if not k then
          X.fromButton = true
          i(not X.openWanted)
          X.fromButton = false
        end
      end
      V(M.InputBegan, function (k)
        if k.UserInputType == Enum.UserInputType.Touch or k.UserInputType == Enum.UserInputType.MouseButton1 then
          S(k.Position, k)
          V(k.Changed, function ()
            if C ~= k then
              return
            end
            local F = k.UserInputState
            if F == Enum.UserInputState.Change then
              n(k.Position)
            elseif F == Enum.UserInputState.End then
              P()
            elseif F == Enum.UserInputState.Cancel then
              Z()
            end
          end)
        end
      end)
      V(d.InputBegan, function (k)
        local F = k.UserInputType
        if F ~= Enum.UserInputType.Touch and F ~= Enum.UserInputType.MouseButton1 then
          return
        end
        if h then
          if k == C or not q(k.Position) then
            return
          end
          Z()
        end
        if not q(k.Position) then
          return
        end
        S(k.Position, k)
      end)
      V(d.InputChanged, function (k)
        if not h then
          return
        end
        local F = k.UserInputType
        if (F == Enum.UserInputType.Touch and k == C) or (F == Enum.UserInputType.MouseMovement and (C and C.UserInputType == Enum.UserInputType.MouseButton1)) then
          n(k.Position)
        end
      end)
      V(d.InputEnded, function (k)
        local F = k.UserInputType
        if k == C and ((F == Enum.UserInputType.Touch or F == Enum.UserInputType.MouseButton1)) then
          if k.UserInputState == Enum.UserInputState.Cancel then
            Z()
          else
            P()
          end
        end
      end)
      local N
      local function v()
        local k, d = w()
        if k <= 0 or d <= 0 then
          return
        end
        local B = math.max(1, math.min(44, k, d))
        if B ~= F then
          F = B
          M.Size = UDim2.fromOffset(F, F)
        end
        local X = M.Position
        M.Position = UDim2.new(1, math.clamp(X.X.Offset, math.min(0, F - k), 0), 0, math.clamp(X.Y.Offset, 0, math.max(0, (d - F) - 8)))
      end
      local function e()
        if N then
          pcall(function ()
            N:Disconnect()
          end)
        end
        local k = workspace.CurrentCamera
        N = k and V(k:GetPropertyChangedSignal("ViewportSize"), v) or nil
        v()
      end
      pcall(function ()
        V(workspace:GetPropertyChangedSignal("CurrentCamera"), e)
      end)
      e()
    end
    local function u(k, F, d)
      local B = nil
      local function X(k, F)
        if F > ((d or 4)) or B then
          return
        end
        for k, d in ipairs(k:GetChildren()) do
          local j = false
          pcall(function ()
            j = d:IsA("GuiObject")
          end)
          if j then
            if d.Name == "SliderRail" then
              B = d
              return
            end
            X(d, F + 1)
          end
        end
      end
      pcall(function ()
        X(k, 0)
      end)
      if B then
        return B
      end
      if F then
        local k, d
        pcall(function ()
          k, d = F.AbsolutePosition, F.AbsoluteSize
        end)
        if k and d then
          return {AbsolutePosition = k + Vector2.new(7, 0), AbsoluteSize = Vector2.new(math.max(1, d.X - 14), d.Y)}
        end
      end
      return nil
    end
    local function h(k)
      if type(k) ~= "table" or type(k.SetValue) ~= "function" then
        return false
      end
      local F = tonumber(k.Min)
      local B = tonumber(k.Max)
      if not F or not B or B <= F then
        return false
      end
      local j = nil
      pcall(function ()
        j = k.Frame
      end)
      if not j then
        return false
      end
      local w = false
      pcall(function ()
        j:GetChildren()
        w = true
      end)
      if not w or k._saMobileWired then
        return false
      end
      k._saMobileWired = true
      local s = nil
      for k, F in ipairs(j:GetChildren()) do
        local d = false
        pcall(function ()
          d = F:IsA("GuiObject")
        end)
        if d and (F.Size and (F.Size.Y and F.Size.Y.Offset == 4)) then
          s = F
          break
        end
      end
      local f = s or j
      local J = u(j, f, 4)
      local function M(d)
        local X, V = nil, nil
        if J then
          pcall(function ()
            X, V = J.AbsolutePosition, J.AbsoluteSize
          end)
        end
        if not X or not V or V.X <= 0 then
          pcall(function ()
            X, V = f.AbsolutePosition, f.AbsoluteSize
          end)
        end
        if not X or not V or V.X <= 0 then
          pcall(function ()
            X, V = j.AbsolutePosition, j.AbsoluteSize
          end)
        end
        if not X or not V or V.X <= 0 then
          return false
        end
        local w = math.clamp(((d - X.X)) / V.X, 0, 1)
        pcall(function ()
          k:SetValue(F + ((B - F)) * w)
        end)
        return true
      end
      local t = j:FindFirstChild("SilentAimSliderHit") or f:FindFirstChild("SilentAimSliderHit")
      if not t then
        t = Instance.new("TextButton")
        t.Name = "SilentAimSliderHit"
        t.BackgroundTransparency = 1
        t.BorderSizePixel = 0
        t.Text = ""
        t.AnchorPoint = Vector2.new(0, 0)
        t.Position = UDim2.fromScale(0, .5)
        t.Size = UDim2.new(1, 0, 0, 28)
        t.ZIndex = 20
        t.Parent = f
      end
      local z, i = false, nil
      local h = nil
      local function L()
        z = false
        i = nil
        if h then
          pcall(h)
        end
        if X.slideOwner == L then
          X.slideOwner = nil
        end
      end
      local function y(k)
        if not k then
          return
        end
        if i and math.abs(k.X - i) < .5 then
          return
        end
        i = k.X
        M(k.X)
      end
      local function C(k, F)
        pcall(function ()
          V(k.InputBegan, function (k)
            if k.UserInputType ~= Enum.UserInputType.Touch and k.UserInputType ~= Enum.UserInputType.MouseButton1 then
              return
            end
            if X.slideOwner and X.slideOwner ~= L then
              pcall(X.slideOwner)
            end
            z = true
            i = nil
            X.slideOwner = L
            if F and k.Position then
              y(k.Position)
            end
            V(k.Changed, function (k)
              local F = k.UserInputState
              if F == Enum.UserInputState.Change or F == Enum.UserInputState.Begin then
                if z then
                  y(k.Position)
                end
              elseif F == Enum.UserInputState.End or F == Enum.UserInputState.Cancel then
                L()
              end
            end)
          end)
        end)
      end
      C(t, true) C(f, false) V(d.InputChanged, function (k)
        if not z or not k.Position then
          return
        end
        local F = k.UserInputType
        if F == Enum.UserInputType.Touch or F == Enum.UserInputType.MouseMovement then
          y(k.Position)
        end
      end) V(d.InputEnded, function (k)
        if z and ((k.UserInputType == Enum.UserInputType.Touch or k.UserInputType == Enum.UserInputType.MouseButton1)) then
          L()
        end
      end) local U = nil pcall(function ()
        local k = f.Parent
        while k do
          local F = false
          pcall(function ()
            F = k:IsA("ScrollingFrame")
          end)
          if F then
            U = k
            break
          end
          k = k.Parent
        end
      end) if U then
        local k = true
        local function F()
          if k then
            k = false
            pcall(function ()
              U.ScrollingEnabled = false
            end)
          end
        end
        local function B()
          if not k then
            k = true
            pcall(function ()
              U.ScrollingEnabled = true
            end)
          end
        end
        h = B
        local X = {t, f}
        for k, d in ipairs(X) do
          pcall(function ()
            V(d.InputBegan, function (k)
              if k.UserInputType == Enum.UserInputType.Touch or k.UserInputType == Enum.UserInputType.MouseButton1 then
                F()
              end
            end)
          end)
        end
        V(d.InputEnded, B)
        V(d.TouchEnded, B)
      end
      return true
    end
    local function C(k)
      if type(k) ~= "table" or type(k.SetValue) ~= "function" then
        return false
      end
      local F = nil
      pcall(function ()
        F = k.Frame
      end)
      if not F or k._saMobileWired then
        return false
      end
      k._saMobileWired = true
      local d = 0
      local B, X = nil, nil
      local j = - 1
      local function w(O)
        pcall(function ()
          k:SetValue(O)
        end)
      end
      local function s(F)
        if F.UserInputType ~= Enum.UserInputType.Touch and F.UserInputType ~= Enum.UserInputType.MouseButton1 then
          return
        end
        if B then
          return
        end
        local s = k.Value
        local f = {startX = F.Position and F.Position.X or 0; startY = F.Position and F.Position.Y or 0; startValue = s; target = not s, moved = false}
        d = d + 1
        f.seq = d
        B, X = f, f
        pcall(function ()
          V(F.Changed, function (F)
            local d = F.UserInputState
            if d == Enum.UserInputState.Change then
              if F.Position then
                local k = F.Position.X - f.startX
                local d = F.Position.Y - f.startY
                if math.abs(k) > 8 or math.abs(d) > 8 then
                  if not f.moved then
                    f.moved = true
                    w(f.startValue)
                  end
                end
              end
            elseif d == Enum.UserInputState.End then
              B = nil
              if f.moved then
                if k.Value ~= f.startValue then
                  w(f.startValue)
                end
              elseif j ~= f.seq then
                if k.Value == f.startValue then
                  j = f.seq
                  w(f.target)
                end
                f.done = true
              end
            end
          end)
        end)
      end
      pcall(function ()
        V(F.MouseButton1Click, function ()
          local F = B or X
          if not F or F.moved then
            return
          end
          if k.Value == F.startValue then
            w(F.target)
          end
          j = F.seq
        end)
      end) pcall(function ()
        V(F.InputBegan, s)
      end) return true
    end
    local function U()
      if not t then
        return false
      end
      local k = nil
      pcall(function ()
        for F, d in ipairs(t:GetChildren()) do
          if d:IsA("GuiObject") and (d.AbsoluteSize.Y >= 30 and (d.AbsoluteSize.Y <= 56 and d.Size.X.Scale > .5)) then
            k = d
            break
          end
        end
      end)
      if not k then
        return false
      end
      local F = nil
      local function B(k)
        if not F or not k then
          return
        end
        local d, B = z(F.frameX + ((k.X - F.startX)), F.frameY + ((k.Y - F.startY)))
        t.Position = UDim2.fromOffset(math.floor(d), math.floor(B))
      end
      V(k.InputBegan, function (k)
        if k.UserInputType ~= Enum.UserInputType.Touch and k.UserInputType ~= Enum.UserInputType.MouseButton1 then
          return
        end
        F = {startX = k.Position and k.Position.X or 0; startY = k.Position and k.Position.Y or 0; frameX = t.AbsolutePosition.X, frameY = t.AbsolutePosition.Y}
        V(k.Changed, function (k)
          local d = k.UserInputState
          if d == Enum.UserInputState.Change then
            B(k.Position)
          elseif d == Enum.UserInputState.End or d == Enum.UserInputState.Cancel then
            F = nil
          end
        end)
      end)
      V(d.InputChanged, function (k)
        if not F then
          return
        end
        local d = k.UserInputType
        if d == Enum.UserInputType.Touch or d == Enum.UserInputType.MouseMovement then
          B(k.Position)
        end
      end)
      V(d.InputEnded, function (k)
        local d = k.UserInputType
        if d == Enum.UserInputType.Touch or d == Enum.UserInputType.MouseButton1 then
          F = nil
        end
      end)
      return true
    end
    if t then
      V(t:GetPropertyChangedSignal("Visible"), function ()
        if X.fromButton then
          return
        end
        X.openWanted = t.Visible
        pcall(function ()
          if X.button then
            X.button.Text = X.openWanted and "X" or "SA"
          end
        end)
      end)
    end
    f.SilentAimMobile = true f.SilentAimMobileSelfTest = function ()
      return {sliders = X.wiredSliders, toggles = X.wiredToggles; button = X.button ~= nil and X.button.Parent ~= nil; menu = t ~= nil and t.Visible == true}
    end
    f.SilentAimMobileCleanup = function ()
      for O, p in ipairs(X.connections) do
        pcall(function ()
          p:Disconnect()
        end)
      end
      X.connections = {}
      pcall(function ()
        if X.slideOwner then
          X.slideOwner()
        end
      end)
      pcall(function ()
        if X.gui then
          X.gui:Destroy()
        end
      end)
      X.gui, X.button = nil, nil
      f.SilentAimMobile = nil
      f.SilentAimMobileSelfTest = nil
      f.SilentAimMobileCleanup = nil
    end
  end))
  f.SilentAimMobileError = wv.mobileError
  wv.profileRestoring = false
  wv.initializing = false
  if iv.native then
    iv.native.AdapterInitializing = false
  end
  task.delay(1.5, function ()
    if o then
      return
    end
    local k = a.GuiKey
    if type(k) == "string" and k ~= "None" then
      LK("Press " .. (k .. " to show/hide the menu"), 5)
    else
      LK("Menu key is not set. Set one in the Config tab", 5)
    end
  end)
end)(...)

-- ===================================================================
-- WZT Formelrechner – Kern (Engine + Oberfläche), Lua 5.1 / TI-Nspire
-- ===================================================================
local W, H = 318, 212
local SIG = 3                    -- signifikante Stellen (Einstellung)
local STACK = {}                 -- Bildschirm-Stapel
local CS = {}                    -- Rechner-Zustand pro Thema

-- ---------------------------------------------------------- Helfer
local function log10(x) return math.log(x) / math.log(10) end
local function ubs(s)            -- letztes UTF-8 Zeichen löschen
  local i = #s
  while i > 0 do
    local c = s:byte(i)
    if c < 0x80 or c >= 0xC0 then return s:sub(1, i - 1) end
    i = i - 1
  end
  return ""
end
local function norm(s)
  s = s:lower()
  s = s:gsub("ä", "a"):gsub("ö", "o"):gsub("ü", "u"):gsub("Ä", "a"):gsub("Ö", "o"):gsub("Ü", "u")
  return s
end
local function isnum(x) return type(x) == "number" and x == x and x ~= math.huge and x ~= -math.huge end

function fmtsig(x, n)
  if x ~= x then return "n.def." end
  if x == math.huge then return "∞" elseif x == -math.huge then return "-∞" end
  if x == 0 then return "0" end
  local sg = ""
  if x < 0 then sg = "-"; x = -x end
  local e = math.floor(log10(x) + 1e-12)
  local p = 10 ^ (n - 1)
  local m = math.floor(x / 10 ^ e * p + 0.5) / p
  if m >= 10 then m = m / 10; e = e + 1 end
  if e >= -3 and e <= 5 then
    local dec = n - 1 - e
    if dec < 0 then dec = 0 end
    return sg .. string.format("%." .. dec .. "f", m * 10 ^ e)
  end
  return sg .. string.format("%." .. (n - 1) .. "f", m) .. "E" .. e
end
function fmtin(x)                -- Eingabewerte ohne Präzisionsverlust
  local s = string.format("%.6g", x)
  s = s:gsub("e([%+%-])0*(%d+)", function(sg, d) return "E" .. (sg == "-" and "-" or "") .. d end)
  return s
end

-- ---------------------------------------------------------- Zahlen-Parser
function parseNum(s)
  s = s:gsub("ᴇ", "E"):gsub("−", "-"):gsub("·", "*"):gsub("²", "^2"):gsub("³", "^3"):gsub(",", "."):gsub("π", "p"):gsub("×", "*"):gsub("÷", "/"):gsub("%s", "")
  s = s:gsub("pi", "p")
  if s == "" then return nil end
  local pos = 1
  local expr
  local function pk() return s:sub(pos, pos) end
  local function number()
    local a, b = s:find("^%d*%.?%d*", pos)
    local str = s:sub(a, b)
    if str == "" or str == "." then error("zahl") end
    pos = b + 1
    local a2, b2 = s:find("^[Ee][%+%-]?%d+", pos)
    if a2 then str = str .. s:sub(a2, b2); pos = b2 + 1 end
    return tonumber(str)
  end
  local unary
  local function primary()
    local c = pk()
    if c == "(" then
      pos = pos + 1
      local v = expr()
      if pk() ~= ")" then error("klammer") end
      pos = pos + 1
      return v
    elseif c == "p" then pos = pos + 1; return math.pi
    elseif s:sub(pos, pos + 4) == "sqrt(" then
      pos = pos + 5
      local v = expr()
      if pk() ~= ")" then error("klammer") end
      pos = pos + 1
      return math.sqrt(v)
    end
    return number()
  end
  local function power()
    local b = primary()
    if pk() == "^" then pos = pos + 1; return b ^ unary() end
    return b
  end
  unary = function()
    if pk() == "-" then pos = pos + 1; return -unary() end
    if pk() == "+" then pos = pos + 1; return unary() end
    return power()
  end
  local function term()
    local v = unary()
    while true do
      local c = pk()
      if c == "*" then pos = pos + 1; v = v * unary()
      elseif c == "/" then pos = pos + 1; v = v / unary()
      elseif c == "(" or c == "p" then v = v * unary()
      else break end
    end
    return v
  end
  expr = function()
    local v = term()
    while true do
      local c = pk()
      if c == "+" then pos = pos + 1; v = v + term()
      elseif c == "-" then pos = pos + 1; v = v - term()
      else break end
    end
    return v
  end
  local ok, v = pcall(expr)
  if not ok or pos <= #s or not isnum(v) then return nil end
  return v
end

-- ---------------------------------------------------------- Themen-Index
local VARS = {}
for _, t in ipairs(TOPICS) do
  VARS[t.key] = {}
  for i, v in ipairs(t.vars) do VARS[t.key][v.key] = v; v.idx = i end
end
local function bu(v)             -- Basiseinheit (leer für dimensionslos)
  local u = v.units[1][1]
  if u == "1" then return "" end
  return u
end

-- ---------------------------------------------------------- Formel-Darstellung
local function dispOps(tpl)
  local s = tpl
  s = s:gsub("%*", "·"):gsub("%+", " + "):gsub("%-", " - ")
  s = s:gsub("%^2", "²"):gsub("%^3", "³")
  s = s:gsub("sqrt%(", "√("):gsub("log%(", "ln(")
  s = s:gsub("([A-Za-z]+)", function(w) if w == "pi" then return "π" end end)
  s = s:gsub("%( %- ", "(-")
  return s
end
function disp(tpl, t)
  local s = dispOps(tpl)
  s = s:gsub("{(%w+)}", function(k) return VARS[t.key][k].sym end)
  return s
end
local function subst(tpl, t, K, given)
  local s = tpl:gsub("{(%w+)}(%^?)", function(k, c)
    return "\1" .. k .. (c ~= "" and "!" or "") .. "\2" .. c
  end)
  s = dispOps(s)
  s = s:gsub("\1(%w+)(!?)\2", function(k, pw)
    local v = VARS[t.key][k]
    local x = K[k]
    local num = given[k] and fmtin(x) or fmtsig(x, SIG + 2)
    local u = bu(v)
    local txt = num
    if u ~= "" then txt = num .. " " .. u end
    if x < 0 or (pw == "!" and u ~= "") then txt = "(" .. txt .. ")" end
    return txt
  end)
  return s
end

-- ---------------------------------------------------------- Numerischer Löser
local function numsolve(f, u, K)
  local V = {}
  for k, x in pairs(K) do V[k] = x end
  local target = K[f.main]
  local function r(x)
    V[u] = x
    local ok, y = pcall(f.rhs, V)
    if not ok or not isnum(y) then return nil end
    return (target - y) / (math.abs(target) + 1e-300)
  end
  for _, sgn in ipairs({1, -1}) do
    local px, pr = nil, nil
    for e = -15, 15, 0.125 do
      local x = sgn * 10 ^ e
      local y = r(x)
      if y then
        if y == 0 then return x end
        if pr and ((pr < 0) ~= (y < 0)) then
          local a, b, ra = px, x, pr
          for i = 1, 200 do
            local m = (a + b) / 2
            local rm = r(m)
            if not rm then break end
            if (rm < 0) == (ra < 0) then a, ra = m, rm else b = m end
          end
          local root = (a + b) / 2
          local chk = r(root)
          if chk and math.abs(chk) < 1e-6 then return root end
        end
        px, pr = x, y
      else
        px, pr = nil, nil
      end
    end
  end
  return nil
end

-- ---------------------------------------------------------- Lösungsketten-Engine
function solveChain(t, known, target)
  local K = {}
  for k, x in pairs(known) do K[k] = x end
  K[target] = nil
  local steps = {}
  local changed = true
  while K[target] == nil and changed do
    changed = false
    for _, f in ipairs(t.formulas) do
      local unk, cnt = nil, 0
      for _, k in ipairs(f.vars) do
        if K[k] == nil then cnt = cnt + 1; unk = k end
      end
      if cnt == 1 then
        local val, numeric
        local s = f.sols[unk]
        if s then
          local ok, rv = pcall(s.f, K)
          if ok then val = rv end
        else
          val = numsolve(f, unk, K); numeric = true
        end
        if isnum(val) then
          K[unk] = val
          steps[#steps + 1] = {f = f, var = unk, val = val, numeric = numeric}
          changed = true
          if unk == target then break end
        end
      end
    end
  end
  if K[target] == nil then return nil, K end
  local need, used = {[target] = true}, {}
  for i = #steps, 1, -1 do
    local st = steps[i]
    if need[st.var] then
      used[i] = true
      for _, k in ipairs(st.f.vars) do if k ~= st.var then need[k] = true end end
    end
  end
  local out = {}
  for i = 1, #steps do if used[i] then out[#out + 1] = steps[i] end end
  return out, K
end

-- ---------------------------------------------------------- Nachbemerkungen
local POST = {}
NEGOK = {U = true, phiK = true, phiA = true, dev = true, T1 = true, T2 = true, dT = true, sig = true}
POST.elkorr = function(K, tgt, L)
  if tgt == "U" or (K.U and K.phiK and K.phiA) then
    if K.U > 0 then
      L[#L + 1] = {"n", "U > 0: Metall mit φA (unedler) ist Anode und korrodiert; Bauteil mit φK geschützt. Als Opferanode GEEIGNET."}
    else
      L[#L + 1] = {"w", "U < 0: 'Opfermetall' ist edler als das Bauteil -> UNGEEIGNET (Bauteil würde korrodieren)."}
    end
  end
end
POST.brinell = function(K, tgt, L)
  if K.d and K.D then
    local q = K.d / K.D
    local ok = (q >= 0.24 and q <= 0.6)
    L[#L + 1] = {ok and "n" or "w", "Gültigkeit EN ISO 6506: d/D = " .. fmtsig(q, 3) .. (ok and " (ok, 0.24..0.6)" or " -> AUSSERHALB 0.24..0.6!")}
  end
  if K.F and K.D then
    L[#L + 1] = {"n", "Beanspruchungsgrad 0.102·F/D² = " .. fmtsig(0.102 * K.F / K.D ^ 2, 3)}
  end
end
POST.rockwell = function(K, tgt, L)
  if K.HRB and K.HRB > 100 then L[#L + 1] = {"w", "HRB > 100 -> auf HRC wechseln."} end
  if K.tb then L[#L + 1] = {"n", "Mindestdicke Probe/Schicht: 10·tb = " .. fmtsig(10 * K.tb, SIG) .. " mm (ISO Kugel 15·tb = " .. fmtsig(15 * K.tb, SIG) .. " mm)"} end
end
POST.poisson = function(K, tgt, L)
  if K.d then L[#L + 1] = {"n", "Genau: d = " .. fmtsig(K.d, 6) .. " mm (Durchmesser nimmt um Δd ab)"} end
  if K.dd and tgt ~= "d" then L[#L + 1] = {"n", "Δd = " .. fmtsig(K.dd * 1000, SIG) .. " µm (Abnahme)"} end
end
POST.waerme = function(K, tgt, L)
  if K.sig then L[#L + 1] = {"n", "Hinweis: σθ ist unabhängig von Länge und Querschnitt (l0 kürzt sich)."} end
end

-- ---------------------------------------------------------- Rechner-Zustand
function getCS(t)
  local c = CS[t.key]
  if not c then
    c = {vals = {}, target = nil, sel = 1, top = 1, last = {}}
    for _, v in ipairs(t.vars) do
      c.vals[v.key] = {txt = v.default and fmtin(v.default) or "", u = v.du, pre = nil}
    end
    CS[t.key] = c
  end
  return c
end

-- Ergebnis-Text erzeugen. Rückgabe: Liste {stil, text}
function buildSolution(t, c)
  local L = {}
  local known, given = {}, {}
  local bad = {}
  for _, v in ipairs(t.vars) do
    local f = c.vals[v.key]
    if v.key ~= c.target and f.txt ~= "" then
      local x = parseNum(f.txt)
      if x then known[v.key] = x * v.units[f.u][2]; given[v.key] = true
      else bad[#bad + 1] = v.sym end
    end
  end
  if not c.target then
    L[#L + 1] = {"w", "Kein Feld als GESUCHT markiert."}
    L[#L + 1] = {"n", "Feld mit Pfeiltasten wählen und Enter drücken (es erscheint ?). Dann = drücken."}
    return L
  end
  if #bad > 0 then
    L[#L + 1] = {"w", "Ungültige Eingabe bei: " .. table.concat(bad, ", ")}
  end
  local tv = VARS[t.key][c.target]
  local tu = tv.units[c.vals[c.target].u]
  L[#L + 1] = {"h", "Gegeben:"}
  for _, v in ipairs(t.vars) do
    if known[v.key] then
      local f = c.vals[v.key]
      local u = v.units[f.u]
      local line = v.sym .. " = " .. f.txt .. (u[1] ~= "1" and (" " .. u[1]) or "")
      if f.u ~= 1 then line = line .. "  = " .. fmtin(known[v.key]) .. (bu(v) ~= "" and (" " .. bu(v)) or "") end
      if f.pre then line = line .. "  (" .. f.pre .. ")" end
      L[#L + 1] = {"n", line}
    end
  end
  L[#L + 1] = {"h", "Gesucht: " .. tv.sym .. " (" .. tv.name .. ")" .. (tu[1] ~= "1" and (" in " .. tu[1]) or "")}
  local steps, K = solveChain(t, known, c.target)
  if not steps then
    L[#L + 1] = {"w", "Nicht lösbar - es fehlen Angaben."}
    L[#L + 1] = {"n", "Formeln mit " .. tv.sym .. " und was dafür noch fehlt:"}
    for _, f in ipairs(t.formulas) do
      local has = false
      for _, k in ipairs(f.vars) do if k == c.target then has = true end end
      if has then
        local miss = {}
        for _, k in ipairs(f.vars) do
          if k ~= c.target and K[k] == nil then miss[#miss + 1] = VARS[t.key][k].sym end
        end
        L[#L + 1] = {"f", VARS[t.key][f.main].sym .. " = " .. disp(f.sols[f.main].t, t)}
        L[#L + 1] = {"g", "   fehlt: " .. (#miss > 0 and table.concat(miss, ", ") or "-")}
      end
    end
    return L
  end
  c.last = K
  for i, st in ipairs(steps) do
    local f = st.f
    local ms = VARS[t.key][f.main].sym
    local vs = VARS[t.key][st.var]
    L[#L + 1] = {"h", "Schritt " .. i .. ": " .. f.name}
    L[#L + 1] = {"f", "Formel: " .. ms .. " = " .. disp(f.sols[f.main].t, t)}
    if st.var ~= f.main then
      if st.numeric then
        L[#L + 1] = {"f", "Nach " .. vs.sym .. " aufgelöst: numerisch (keine einfache Umstellung)"}
        L[#L + 1] = {"n", "Eingesetzt: " .. subst("{" .. f.main .. "}", t, K, given) .. " = " .. subst(f.sols[f.main].t, t, K, given)}
      else
        L[#L + 1] = {"f", "Umgestellt: " .. vs.sym .. " = " .. disp(f.sols[st.var].t, t)}
        L[#L + 1] = {"n", "Eingesetzt: " .. vs.sym .. " = " .. subst(f.sols[st.var].t, t, K, given)}
      end
    else
      L[#L + 1] = {"n", "Eingesetzt: " .. vs.sym .. " = " .. subst(f.sols[f.main].t, t, K, given)}
    end
    local u = bu(vs)
    L[#L + 1] = {st.var == c.target and "r" or "n", "=> " .. vs.sym .. " = " .. fmtsig(st.val, st.var == c.target and SIG or SIG + 1) .. (u ~= "" and (" " .. u) or "")}
  end
  local x = K[c.target]
  L[#L + 1] = {"h", "RESULTAT (" .. SIG .. " sig. Stellen):"}
  L[#L + 1] = {"r", tv.sym .. " = " .. fmtsig(x / tu[2], SIG) .. (tu[1] ~= "1" and (" " .. tu[1]) or "")}
  local others = {}
  for i, u in ipairs(tv.units) do
    if u ~= tu and #others < 4 then others[#others + 1] = fmtsig(x / u[2], SIG) .. (u[1] ~= "1" and (" " .. u[1]) or "") end
  end
  if #others > 0 then L[#L + 1] = {"g", "= " .. table.concat(others, " = ")} end
  local KU = {}
  for k, xx in pairs(known) do KU[k] = xx end
  for _, st in ipairs(steps) do KU[st.var] = st.val end
  if POST[t.key] then POST[t.key](KU, c.target, L) end
  if x < 0 and not NEGOK[c.target] then L[#L + 1] = {"w", "Achtung: negatives Resultat - Eingaben/Vorzeichen prüfen."} end
  return L
end

-- ===================================================================
-- Oberfläche
-- ===================================================================
local C_BG = {255, 255, 255}
local C_TITLE = {20, 60, 120}
local C_SEL = {200, 225, 255}
local C_HEAD = {20, 70, 160}
local C_RES = {225, 245, 225}
local C_WARN = {190, 30, 30}
local C_GREY = {110, 110, 110}
local C_TGT = {255, 220, 150}

local function col(gc, c) gc:setColorRGB(c[1], c[2], c[3]) end
local function font(gc, st, sz) gc:setFont("sansserif", st, sz) end

local function push(s) STACK[#STACK + 1] = s; platform.window:invalidate() end
local function pop() if #STACK > 1 then STACK[#STACK] = nil end; platform.window:invalidate() end
local function cur() return STACK[#STACK] end

local function fitText(gc, s, maxw)
  if gc:getStringWidth(s) <= maxw then return s end
  while #s > 0 and gc:getStringWidth(s .. "..") > maxw do s = ubs(s) end
  return s .. ".."
end

local function drawTitle(gc, txt, right)
  col(gc, C_TITLE); gc:fillRect(0, 0, W, 18)
  gc:setColorRGB(255, 255, 255)
  local rw = 0
  if right then
    font(gc, "r", 9)
    rw = gc:getStringWidth(right) + 8
    gc:drawString(right, W - rw + 4, 2, "top")
  end
  font(gc, "b", 10)
  gc:drawString(fitText(gc, txt, W - rw - 8), 4, 1, "top")
end
local function drawFooter(gc, l1, l2)
  local y = H - (l2 and 26 or 14)
  gc:setColorRGB(235, 235, 235); gc:fillRect(0, y, W, H - y)
  gc:setColorRGB(160, 160, 160); gc:drawLine(0, y, W, y)
  gc:setColorRGB(40, 40, 40); font(gc, "r", 7)
  gc:drawString(l1, 3, y + 1, "top")
  if l2 then gc:drawString(l2, 3, y + 13, "top") end
end
-- Wortumbruch
local function wrap(gc, text, maxw)
  local lines, curl = {}, ""
  for word in text:gmatch("%S+") do
    local cand = (curl == "") and word or (curl .. " " .. word)
    if gc:getStringWidth(cand) <= maxw then
      curl = cand
    else
      if curl ~= "" then lines[#lines + 1] = curl end
      while gc:getStringWidth(word) > maxw do
        local cut = word
        while #cut > 1 and gc:getStringWidth(cut) > maxw do cut = ubs(cut) end
        lines[#lines + 1] = cut
        word = word:sub(#cut + 1)
      end
      curl = word
    end
  end
  if curl ~= "" then lines[#lines + 1] = curl end
  if #lines == 0 then lines[1] = "" end
  return lines
end

-- ---------------------------------------------------------- Ziffernwahl in Listen
-- Kurze Listen (<= 9): Ziffer wählt und öffnet sofort.
-- Lange Listen: Ziffern innerhalb von 1.5 s werden zusammengesetzt (1, 1 -> 11),
-- ausgewählt wird nur, Enter bestätigt. Ungültige Nummern werden ignoriert.
local NUM_TIMEOUT = 1500
local function nowms()
  if timer and timer.getMilliSecCounter then return timer.getMilliSecCounter() end
  return os.clock() * 1000
end
local function armRepaint()
  if timer and timer.start then pcall(timer.start, NUM_TIMEOUT / 1000 + 0.1) end
end
function numberKey(s, ch, count)
  if not ch:match("^%d$") or count < 1 then return false end
  local t = nowms()
  local buf = ch
  if s.nbuf and (t - (s.nbufT or 0)) < NUM_TIMEOUT then buf = s.nbuf .. ch end
  local n = tonumber(buf)
  if not n or n < 1 or n > count then          -- ungültig: Ziffer allein neu versuchen
    buf = ch; n = tonumber(ch)
  end
  if n < 1 or n > count then s.nbuf = nil; return true end
  s.sel = n
  if count <= 9 then
    s.nbuf = nil
    s.enter()
  else
    s.nbuf, s.nbufT = buf, t
    armRepaint()
  end
  return true
end
local function nbufActive(s) return s.nbuf and (nowms() - (s.nbufT or 0)) < NUM_TIMEOUT end

-- ---------------------------------------------------------- Liste
local function ListScreen(title, items, onEnter, opts)
  opts = opts or {}
  local s = {sel = 1, top = 1, items = items}
  local RH = 18
  function s.rows() return math.floor((H - 18 - 14) / RH) end
  function s.paint(gc)
    col(gc, C_BG); gc:fillRect(0, 0, W, H)
    local rt = opts.right and opts.right() or nil
    if opts.numbers and nbufActive(s) then rt = "Nr " .. s.nbuf .. "_" end
    drawTitle(gc, title, rt)
    local n = s.rows()
    if s.sel < s.top then s.top = s.sel end
    if s.sel > s.top + n - 1 then s.top = s.sel - n + 1 end
    for i = s.top, math.min(#items, s.top + n - 1) do
      local y = 18 + (i - s.top) * RH
      if i == s.sel then col(gc, C_SEL); gc:fillRect(0, y, W - 6, RH) end
      local it = items[i]
      gc:setColorRGB(0, 0, 0); font(gc, it.b and "b" or "r", 10)
      local txt = it.t
      if opts.numbers then txt = i .. ". " .. txt end
      gc:drawString(fitText(gc, txt, W - 14), 5, y + 1, "top")
    end
    if #items > n then
      gc:setColorRGB(180, 180, 180); gc:fillRect(W - 5, 18, 5, n * RH)
      local hh = math.max(8, n * RH * n / #items)
      local yy = 18 + (n * RH - hh) * (s.top - 1) / math.max(1, #items - n)
      col(gc, C_TITLE); gc:fillRect(W - 5, yy, 5, hh)
    end
    local foot = opts.foot or "Pfeile: wählen   Enter: öffnen   Esc: zurück"
    if opts.numbers then
      foot = (#items <= 9) and ("Ziffer 1-" .. #items .. ": direkt öffnen   " .. foot)
                           or ("Ziffer: Nr. wählen (1,1=11)   " .. foot)
    end
    drawFooter(gc, foot)
  end
  function s.up() s.nbuf = nil; s.sel = s.sel > 1 and s.sel - 1 or #items end
  function s.down() s.nbuf = nil; s.sel = s.sel < #items and s.sel + 1 or 1 end
  function s.left() s.nbuf = nil; s.sel = math.max(1, s.sel - s.rows()) end
  function s.right() s.nbuf = nil; s.sel = math.min(#items, s.sel + s.rows()) end
  function s.enter() s.nbuf = nil; if items[s.sel] then onEnter(items[s.sel], s.sel) end end
  function s.char(ch)
    if opts.numbers and numberKey(s, ch, #items) then return end
    if opts.char then opts.char(ch) end
  end
  return s
end

-- ---------------------------------------------------------- Textansicht (scrollbar)
function TextScreen(title, lines, foot)
  local s = {top = 1, lines = lines, cache = nil, cw = nil}
  local LH = 15
  local function layout(gc)
    if s.cache and s.cw == W then return s.cache end
    local out = {}
    for _, ln in ipairs(s.lines) do
      local st, txt = ln[1], ln[2]
      local ind = 4
      if st == "b" then ind = 12 end
      if st == "f" then font(gc, "b", 10) elseif st == "h" or st == "r" then font(gc, "b", 10) else font(gc, "r", 10) end
      local maxw = W - ind - 10
      local wl = wrap(gc, txt, maxw)
      for i, w in ipairs(wl) do
        out[#out + 1] = {st = st, t = w, x = (i == 1) and ind or ind + 10, first = (i == 1)}
      end
    end
    s.cache, s.cw = out, W
    return out
  end
  function s.rows() return math.floor((H - 18 - 14) / LH) end
  function s.paint(gc)
    col(gc, C_BG); gc:fillRect(0, 0, W, H)
    font(gc, "b", 10)
    LH = math.max(15, gc:getStringHeight("Ågjy") + 2)
    local out = layout(gc)
    local n = s.rows()
    local maxtop = math.max(1, #out - n + 1)
    if s.top > maxtop then s.top = maxtop end
    if s.top < 1 then s.top = 1 end
    for i = s.top, math.min(#out, s.top + n - 1) do
      local ln = out[i]
      local y = 18 + (i - s.top) * LH
      local st = ln.st
      if st == "r" then col(gc, C_RES); gc:fillRect(0, y + 1, W - 6, LH - 1) end
      if st == "h" then col(gc, C_HEAD); font(gc, "b", 10)
      elseif st == "f" then gc:setColorRGB(0, 0, 0); font(gc, "b", 10)
      elseif st == "r" then gc:setColorRGB(0, 100, 0); font(gc, "b", 10)
      elseif st == "w" then col(gc, C_WARN); font(gc, "b", 10)
      elseif st == "g" then col(gc, C_GREY); font(gc, "r", 10)
      else gc:setColorRGB(0, 0, 0); font(gc, "r", 10) end
      if st == "b" and ln.first then gc:drawString("-", 4, y, "top") end
      gc:drawString(ln.t, ln.x, y, "top")
    end
    drawTitle(gc, title, #out > n and (math.min(#out, s.top + n - 1) .. "/" .. #out) or nil)
    if #out > n then
      gc:setColorRGB(180, 180, 180); gc:fillRect(W - 5, 18, 5, n * LH)
      local hh = math.max(8, n * LH * n / #out)
      local yy = 18 + (n * LH - hh) * (s.top - 1) / math.max(1, #out - n)
      col(gc, C_TITLE); gc:fillRect(W - 5, yy, 5, hh)
    end
    drawFooter(gc, foot or "Pfeil auf/ab: Zeile   links/rechts: Seite   Esc: zurück")
  end
  function s.up() s.top = s.top - 1 end
  function s.down() s.top = s.top + 1 end
  function s.left() s.top = s.top - (s.rows() - 1) end
  function s.right() s.top = s.top + (s.rows() - 1) end
  return s
end

local function theoryLines(txt)
  local L = {}
  for line in (txt .. "\n"):gmatch("(.-)\n") do
    if line:sub(1, 2) == "# " then L[#L + 1] = {"h", line:sub(3)}
    elseif line:sub(1, 2) == "- " then L[#L + 1] = {"b", line:sub(3)}
    elseif line ~= "" then L[#L + 1] = {"n", line} end
  end
  return L
end

local function formulaLines(t)
  local L = {}
  for i, f in ipairs(t.formulas) do
    L[#L + 1] = {"h", i .. ") " .. f.name}
    L[#L + 1] = {"f", VARS[t.key][f.main].sym .. " = " .. disp(f.sols[f.main].t, t)}
    for _, k in ipairs(f.vars) do
      if k ~= f.main then
        local v = VARS[t.key][k]
        if f.sols[k] then L[#L + 1] = {"n", "   " .. v.sym .. " = " .. disp(f.sols[k].t, t)}
        else L[#L + 1] = {"g", "   " .. v.sym .. ": nur numerisch (im Rechner automatisch)"} end
      end
    end
  end
  L[#L + 1] = {"h", "Grössen, Einheiten, Werte"}
  for _, v in ipairs(t.vars) do
    local us = {}
    for _, u in ipairs(v.units) do us[#us + 1] = u[1] end
    local line = v.sym .. ": " .. v.name .. "  [" .. table.concat(us, ", ") .. "]"
    if v.default then line = line .. "  Std: " .. fmtin(v.default) end
    L[#L + 1] = {"n", line}
    if #v.presets > 0 then
      local ps = {}
      for _, p in ipairs(v.presets) do ps[#ps + 1] = p[1] .. "=" .. fmtin(p[2]) end
      L[#L + 1] = {"g", "   Tab: " .. table.concat(ps, "; ")}
    end
  end
  return L
end

-- Dropdown (Popup über dem aktuellen Bildschirm)
function PopupScreen(parent, title, items, cursel, onSelect)
  local s = {sel = cursel or 1, top = 1, popup = true}
  local RH = 16
  local function geom()
    local n = math.min(#items, 9)
    local h = 20 + n * RH + 4
    local w = 220
    return (W - w) / 2, math.max(20, (H - h) / 2), w, h, n
  end
  function s.paint(gc)
    parent.paint(gc)
    local x, y, w, h, n = geom()
    gc:setColorRGB(60, 60, 60); gc:fillRect(x + 3, y + 3, w, h)
    gc:setColorRGB(255, 255, 255); gc:fillRect(x, y, w, h)
    col(gc, C_TITLE); gc:fillRect(x, y, w, 18)
    gc:setColorRGB(255, 255, 255); font(gc, "b", 10)
    gc:drawString(fitText(gc, title .. (nbufActive(s) and ("   Nr " .. s.nbuf .. "_") or ""), w - 8), x + 4, y + 1, "top")
    if s.sel < s.top then s.top = s.sel end
    if s.sel > s.top + n - 1 then s.top = s.sel - n + 1 end
    for i = s.top, math.min(#items, s.top + n - 1) do
      local yy = y + 20 + (i - s.top) * RH
      if i == s.sel then col(gc, C_SEL); gc:fillRect(x + 2, yy, w - 4, RH) end
      gc:setColorRGB(0, 0, 0); font(gc, i == s.sel and "b" or "r", 10)
      gc:drawString(fitText(gc, i .. ". " .. items[i], w - 14), x + 6, yy, "top")
    end
    if #items > n then
      gc:setColorRGB(180, 180, 180); gc:fillRect(x + w - 5, y + 20, 4, n * RH)
      local hh = math.max(6, n * RH * n / #items)
      local yy = y + 20 + (n * RH - hh) * (s.top - 1) / math.max(1, #items - n)
      col(gc, C_TITLE); gc:fillRect(x + w - 5, yy, 4, hh)
    end
    gc:setColorRGB(0, 0, 0); gc:drawRect(x, y, w, h)
  end
  function s.up() s.sel = s.sel > 1 and s.sel - 1 or #items end
  function s.down() s.sel = s.sel < #items and s.sel + 1 or 1 end
  function s.left() s.sel = math.max(1, s.sel - 8) end
  function s.right() s.sel = math.min(#items, s.sel + 8) end
  function s.enter() STACK[#STACK] = nil; onSelect(s.sel) end
  function s.tab() s.down() end
  function s.char(ch) numberKey(s, ch, #items) end
  return s
end

local function drawArrowDown(gc, x, y)
  for i = 0, 3 do gc:drawLine(x + i, y + i, x + 6 - i, y + i) end
end

-- ---------------------------------------------------------- Rechner
-- Spalten: 1 = gesucht-Kästchen, 2 = Wert, 3 = Einheit (Dropdown)
function CalcScreen(t)
  local c = getCS(t)
  c.colf = c.colf or 2
  local s = {calc = true, topic = t}
  local RH = 17
  local NV = #t.vars
  local NR = NV + 1                 -- letzte Zeile = BERECHNEN-Knopf
  local XB, XS, XV, WV = 3, 19, 62, 150
  local XU = XV + WV + 4
  function s.rows() return math.floor((H - 18 - 26) / RH) end
  function s.paint(gc)
    col(gc, C_BG); gc:fillRect(0, 0, W, H)
    drawTitle(gc, t.name, "sig " .. SIG)
    local n = s.rows()
    if c.sel < c.top then c.top = c.sel end
    if c.sel > c.top + n - 1 then c.top = c.sel - n + 1 end
    for i = c.top, math.min(NR, c.top + n - 1) do
      local y = 18 + (i - c.top) * RH
      if i == NR then
        -- BERECHNEN-Knopf
        local bw = 160
        local bx = (W - bw) / 2
        if c.sel == NR then gc:setColorRGB(0, 120, 0) else gc:setColorRGB(60, 150, 60) end
        gc:fillRect(bx, y + 1, bw, RH - 2)
        if c.sel == NR then gc:setColorRGB(0, 0, 0); gc:drawRect(bx - 1, y, bw + 2, RH) end
        gc:setColorRGB(255, 255, 255); font(gc, "b", 10)
        local lbl = "BERECHNEN  (=)"
        gc:drawString(lbl, bx + (bw - gc:getStringWidth(lbl)) / 2, y + 1, "top")
      else
        local v = t.vars[i]
        local f = c.vals[v.key]
        local isSel = (i == c.sel)
        local isT = (c.target == v.key)
        if isSel then col(gc, C_SEL); gc:fillRect(0, y, W - 6, RH) end
        -- gesucht-Kästchen
        gc:setColorRGB(255, 255, 255); gc:fillRect(XB, y + 3, 12, 11)
        gc:setColorRGB(90, 90, 90); gc:drawRect(XB, y + 3, 12, 11)
        if isT then
          gc:setColorRGB(200, 90, 0); gc:fillRect(XB + 2, y + 5, 9, 8)
        end
        if isSel and c.colf == 1 then gc:setColorRGB(0, 0, 255); gc:drawRect(XB - 2, y + 1, 16, 15) end
        -- Symbol
        gc:setColorRGB(0, 0, 0); font(gc, "b", 10)
        gc:drawString(fitText(gc, v.sym, XV - XS - 2), XS, y + 1, "top")
        -- Wertfeld
        if isT then col(gc, C_TGT) else gc:setColorRGB(255, 255, 255) end
        gc:fillRect(XV, y + 1, WV, RH - 2)
        gc:setColorRGB(120, 120, 120); gc:drawRect(XV, y + 1, WV, RH - 2)
        if isSel and c.colf == 2 then gc:setColorRGB(0, 0, 255); gc:drawRect(XV - 1, y, WV + 2, RH) end
        if isT then
          gc:setColorRGB(150, 60, 0); font(gc, "b", 10)
          local txt = "? GESUCHT"
          if c.last[v.key] then txt = "? = " .. fmtsig(c.last[v.key] / v.units[f.u][2], SIG) end
          gc:drawString(fitText(gc, txt, WV - 6), XV + 3, y + 1, "top")
        elseif f.txt ~= "" then
          gc:setColorRGB(0, 0, 0); font(gc, "r", 10)
          local txt = f.txt
          local tw = gc:getStringWidth(txt)
          while tw > WV - 10 and #txt > 1 do txt = txt:sub(2); tw = gc:getStringWidth(txt) end
          gc:drawString(txt, XV + 3, y + 1, "top")
          if isSel and c.colf == 2 then gc:fillRect(XV + 4 + tw, y + 3, 1, RH - 6) end
        else
          if c.last[v.key] then
            col(gc, C_GREY); font(gc, "r", 10)
            gc:drawString(fitText(gc, "=" .. fmtsig(c.last[v.key] / v.units[f.u][2], SIG), WV - 6), XV + 3, y + 1, "top")
          end
          if isSel and c.colf == 2 then gc:setColorRGB(0, 0, 0); gc:fillRect(XV + 3, y + 3, 1, RH - 6) end
        end
        -- Einheit (Dropdown)
        local uw = W - 8 - XU
        local u = v.units[f.u][1]
        if u == "1" then u = "-" end
        gc:setColorRGB(245, 245, 255); gc:fillRect(XU, y + 1, uw, RH - 2)
        gc:setColorRGB(120, 120, 160); gc:drawRect(XU, y + 1, uw, RH - 2)
        gc:setColorRGB(0, 0, 120); font(gc, "r", 10)
        gc:drawString(fitText(gc, u, uw - 14), XU + 3, y + 1, "top")
        if #v.units > 1 then gc:setColorRGB(0, 0, 120); drawArrowDown(gc, XU + uw - 10, y + 7) end
        if isSel and c.colf == 3 then gc:setColorRGB(0, 0, 255); gc:drawRect(XU - 1, y, uw + 2, RH) end
      end
    end
    if NR > n then
      gc:setColorRGB(180, 180, 180); gc:fillRect(W - 5, 18, 5, n * RH)
      local hh = math.max(8, n * RH * n / NR)
      local yy = 18 + (n * RH - hh) * (c.top - 1) / math.max(1, NR - n)
      col(gc, C_TITLE); gc:fillRect(W - 5, yy, 5, hh)
    end
    -- Fusszeile je nach Spalte
    local l1, l2
    if c.sel == NR then
      l1 = "Enter: Lösungsweg berechnen"
      l2 = c.target and ("Gesucht: " .. VARS[t.key][c.target].sym) or "Zuerst ein Feld als GESUCHT ankreuzen (Spalte links)!"
    else
      local v = t.vars[c.sel]
      local f = c.vals[v.key]
      l1 = v.sym .. ": " .. v.name .. (f.pre and (" (" .. f.pre .. ")") or "")
      if c.colf == 1 then l2 = "Enter: als GESUCHT an/aus   <>: Spalte   =: rechnen"
      elseif c.colf == 2 then l2 = "Zahl tippen" .. (#v.presets > 0 and "   Enter: Werteliste" or "") .. "   <>: Spalte   =: rechnen"
      else l2 = "Enter: Einheit wählen   <>: Spalte   =: rechnen" end
    end
    drawFooter(gc, fitText(gc, l1, W - 6), l2)
  end
  function s.up() c.sel = c.sel > 1 and c.sel - 1 or NR end
  function s.down() c.sel = c.sel < NR and c.sel + 1 or 1 end
  function s.left() if c.sel <= NV then c.colf = c.colf > 1 and c.colf - 1 or 3 end end
  function s.right() if c.sel <= NV then c.colf = c.colf < 3 and c.colf + 1 or 1 end end
  local function unitPopup()
    local v = t.vars[c.sel]; local f = c.vals[v.key]
    if #v.units < 2 then return end
    local it = {}
    for _, u in ipairs(v.units) do it[#it + 1] = (u[1] == "1" and "- (ohne Einheit)" or u[1]) end
    push(PopupScreen(s, "Einheit für " .. v.sym, it, f.u, function(k) f.u = k end))
  end
  local function presetPopup()
    local v = t.vars[c.sel]; local f = c.vals[v.key]
    if #v.presets == 0 then return end
    local it = {}
    for _, p in ipairs(v.presets) do
      it[#it + 1] = p[1] .. ":  " .. fmtin(p[2]) .. (bu(v) ~= "" and (" " .. bu(v)) or "")
    end
    push(PopupScreen(s, v.sym .. " – Werte", it, f.pi or 1, function(k)
      local p = v.presets[k]
      f.pi = k; f.u = 1; f.txt = fmtin(p[2]); f.pre = p[1]
      if c.target == v.key then c.target = nil end
      c.last = {}
    end))
  end
  local function toggleTarget()
    local v = t.vars[c.sel]
    if c.target == v.key then c.target = nil else c.target = v.key end
    c.last = {}
  end
  function s.enter()
    if c.sel == NR then s.compute(); return end
    if c.colf == 1 then toggleTarget()
    elseif c.colf == 3 then unitPopup()
    else
      if #t.vars[c.sel].presets > 0 then presetPopup() else c.colf = 1; toggleTarget(); c.colf = 2 end
    end
  end
  function s.tab() if c.sel <= NV then presetPopup() end end
  function s.backtab() s.tab() end
  function s.compute()
    c.last = {}
    local L = buildSolution(t, c)
    push(TextScreen("Lösungsweg: " .. t.name, L))
  end
  function s.backspace()
    if c.sel > NV then return end
    local f = c.vals[t.vars[c.sel].key]
    f.txt = ubs(f.txt); f.pre = nil
  end
  function s.clear()
    if c.sel > NV then return end
    local f = c.vals[t.vars[c.sel].key]
    f.txt = ""; f.pre = nil
  end
  function s.clearAll()
    for _, v in ipairs(t.vars) do
      c.vals[v.key] = {txt = v.default and fmtin(v.default) or "", u = v.du, pre = nil}
    end
    c.target = nil; c.last = {}
  end
  function s.char(ch)
    if ch == "=" then s.compute(); return end
    if c.sel > NV then return end
    if ch == "?" then toggleTarget(); return end
    if ch:match("^[%d%.%-%+%*/%^%(%)Ee,]$") or ch == "π" or ch == "ᴇ" or ch == "−" or ch == "×" or ch == "÷" or ch == "·" or ch == "²" or ch == "³" then
      local v = t.vars[c.sel]; local f = c.vals[v.key]
      if c.target == v.key then c.target = nil end
      c.colf = 2
      f.txt = f.txt .. ch; f.pre = nil
      c.last = {}
    end
  end
  return s
end

-- ---------------------------------------------------------- Beispiele
local function loadExample(t, ex)
  local c = getCS(t)
  for _, v in ipairs(t.vars) do
    c.vals[v.key] = {txt = v.default and fmtin(v.default) or "", u = v.du, pre = nil}
  end
  for _, it in ipairs(ex.vals) do
    c.vals[it[1]] = {txt = fmtin(it[2]), u = it[3], pre = nil}
  end
  c.target = ex.target
  if ex.tu and ex.tu > 0 then c.vals[ex.target].u = ex.tu end
  c.last = {}
  for i, v in ipairs(t.vars) do if v.key == ex.target then c.sel = i end end
end

local function TopicScreen(t)
  if #t.formulas == 0 then return TextScreen(t.name, theoryLines(t.theory)) end
  local items = {
    {t = "Rechner (Werte eingeben, Lösungsweg)", a = "calc"},
    {t = "Formeln mit allen Umstellungen", a = "form"},
    {t = "Beispielaufgaben (laden + rechnen)", a = "ex"},
    {t = "Theorie / Merkblatt / MC-Antworten", a = "th"},
  }
  return ListScreen(t.name, items, function(it)
    if it.a == "calc" then push(CalcScreen(t))
    elseif it.a == "form" then push(TextScreen("Formeln: " .. t.name, formulaLines(t)))
    elseif it.a == "th" then push(TextScreen("Theorie: " .. t.name, theoryLines(t.theory)))
    elseif it.a == "ex" then
      local ex = {}
      for _, e in ipairs(t.examples) do ex[#ex + 1] = {t = e.name, e = e} end
      push(ListScreen("Beispiele: " .. t.name, ex, function(it2)
        loadExample(t, it2.e)
        local cs = CalcScreen(t)
        push(cs)
        cs.compute()
      end, {foot = "Enter: Werte laden + Lösungsweg   Esc: zurück", numbers = true}))
    end
  end, {numbers = true})
end

-- ---------------------------------------------------------- Suche
local function SearchScreen(init)
  local s = {q = init or "", sel = 1, top = 1, res = {}}
  local RH = 28
  local function update()
    s.res = {}
    local words = {}
    for w in norm(s.q):gmatch("%S+") do words[#words + 1] = w end
    for _, t in ipairs(TOPICS) do
      for _, f in ipairs(t.formulas) do
        local hay = f.name .. " " .. f.kw .. " " .. t.name
        for _, k in ipairs(f.vars) do local v = VARS[t.key][k]; hay = hay .. " " .. v.sym .. " " .. v.name end
        hay = norm(hay)
        local ok = #words > 0
        for _, w in ipairs(words) do if not hay:find(w, 1, true) then ok = false end end
        if ok then s.res[#s.res + 1] = {t = t, f = f} end
      end
      if #words > 0 then
        local th = norm(t.theory)
        local ok = true
        for _, w in ipairs(words) do if not th:find(w, 1, true) then ok = false end end
        if ok then s.res[#s.res + 1] = {t = t, th = true} end
      end
    end
    if s.sel > #s.res then s.sel = math.max(1, #s.res) end
  end
  update()
  function s.rows() return math.floor((H - 18 - 20 - 14) / RH) end
  function s.paint(gc)
    col(gc, C_BG); gc:fillRect(0, 0, W, H)
    drawTitle(gc, "Suche (Stichwort tippen)", #s.res .. " Treffer")
    gc:setColorRGB(255, 255, 255); gc:fillRect(4, 20, W - 8, 17)
    gc:setColorRGB(0, 0, 0); gc:drawRect(4, 20, W - 8, 17)
    font(gc, "r", 10)
    gc:drawString(s.q, 7, 21, "top")
    gc:fillRect(8 + gc:getStringWidth(s.q), 23, 1, 12)
    local n = s.rows()
    if s.sel < s.top then s.top = s.sel end
    if s.sel > s.top + n - 1 then s.top = s.sel - n + 1 end
    for i = s.top, math.min(#s.res, s.top + n - 1) do
      local r = s.res[i]
      local y = 40 + (i - s.top) * RH
      if i == s.sel then col(gc, C_SEL); gc:fillRect(0, y, W, RH) end
      gc:setColorRGB(0, 0, 0); font(gc, "b", 10)
      local l1 = r.th and ("Theorie: " .. r.t.name) or r.f.name
      gc:drawString(fitText(gc, l1, W - 8), 4, y, "top")
      font(gc, "r", 9); col(gc, C_GREY)
      local l2 = r.th and "Merkblatt öffnen" or (VARS[r.t.key][r.f.main].sym .. " = " .. disp(r.f.sols[r.f.main].t, r.t) .. "   (" .. r.t.name .. ")")
      gc:drawString(fitText(gc, l2, W - 8), 4, y + 13, "top")
    end
    if s.q == "" then
      font(gc, "r", 9); col(gc, C_GREY)
      gc:drawString("z.B. reiss, poisson, brinell, schub, opfer, piezo, 136", 6, 44, "top")
    end
    drawFooter(gc, "Tippen: suchen   Pfeile: wählen   Enter: Rechner/Theorie   Esc")
  end
  function s.char(ch)
    if ch:match("^[%w%.%s]$") or ch:byte(1) >= 128 then s.q = s.q .. ch; update() end
  end
  function s.backspace() s.q = ubs(s.q); update() end
  function s.clear() s.q = ""; update() end
  function s.up() s.sel = math.max(1, s.sel - 1) end
  function s.down() s.sel = math.min(math.max(1, #s.res), s.sel + 1) end
  function s.enter()
    local r = s.res[s.sel]
    if not r then return end
    if r.th then push(TextScreen("Theorie: " .. r.t.name, theoryLines(r.t.theory))); return end
    local c = getCS(r.t)
    c.target = r.f.main; c.last = {}
    for i, v in ipairs(r.t.vars) do if v.key == r.f.main then c.sel = i end end
    push(CalcScreen(r.t))
  end
  return s
end

-- ---------------------------------------------------------- Einstellungen / Hilfe
local function SettingsScreen()
  local s = {}
  function s.paint(gc)
    col(gc, C_BG); gc:fillRect(0, 0, W, H)
    drawTitle(gc, "Einstellungen")
    gc:setColorRGB(0, 0, 0); font(gc, "r", 11)
    gc:drawString("Signifikante Stellen:", 20, 50, "top")
    font(gc, "b", 16)
    gc:drawString("<  " .. SIG .. "  >", 190, 45, "top")
    font(gc, "r", 10); col(gc, C_GREY)
    gc:drawString("Beispiel: " .. fmtsig(4836.92, SIG) .. " m   " .. fmtsig(0.0056897, SIG) .. " mm", 20, 90, "top")
    gc:drawString("Standard: 3. Zwischenwerte mit +1/+2 Stellen.", 20, 110, "top")
    drawFooter(gc, "links/rechts oder Ziffer 1-8: ändern   Esc/Enter: zurück")
  end
  function s.left() SIG = math.max(1, SIG - 1) end
  function s.right() SIG = math.min(8, SIG + 1) end
  function s.char(ch) local n = tonumber(ch); if n and n >= 1 and n <= 8 then SIG = n end end
  function s.enter() pop() end
  return s
end

local HELP = [[# Bedienung
- Hauptmenü: Thema mit Pfeilen wählen und Enter, ODER Nummer tippen: 1 springt zu 1, nochmals 1 (innert 1.5 s) springt zu 11, dann Enter. Buchstaben tippen startet die Suche.
- Kurze Listen (Themenmenü 1-4, Beispiele, Dropdowns): Ziffer tippen öffnet den Eintrag sofort.
- Thema: Rechner, Formeln (alle Umstellungen), Beispielaufgaben, Theorie/Merkblatt.
# Rechner
- Jede Zeile hat 3 Spalten: [Kästchen GESUCHT] [Wert] [Einheit mit Dropdown]. Pfeil links/rechts wechselt die Spalte (blauer Rahmen), Pfeil auf/ab die Zeile.
- Wert: Zahl tippen (auch 2.5E-3, 3*10^-6, Klammern, pi). Enter in der Wert-Spalte öffnet die Werteliste (Werkstoffe, Normkräfte, Potentiale), falls vorhanden. Tab öffnet sie ebenfalls.
- Einheit: Enter öffnet das Dropdown (mm, cm, m ...). Auf/ab wählen, Enter übernehmen, Esc abbrechen.
- GESUCHT: in der linken Spalte Enter drücken (Kästchen wird orange, Feld zeigt ? GESUCHT). Alle anderen Felder mit Wert gelten als gegeben.
- Rechnen: ganz unten den grünen Knopf BERECHNEN wählen und Enter - oder jederzeit die Taste = drücken. Dann erscheint die Seite mit dem Lösungsweg.
- Der Rechner verkettet Formeln automatisch (z.B. d -> A -> σ -> Δl).
- Zurückrechnen: Resultat als Wert eintippen, anderes Feld als gesucht ankreuzen.
- Del: Zeichen löschen, Clear: Feld leeren, Menu: Alles leeren / sig. Stellen.
- Graue Werte mit = sind Ergebnisse der letzten Rechnung.
# Lösungsweg
- Pfeil auf/ab: Zeile, links/rechts: Seite. Esc: zurück zum Rechner (Werte bleiben).
- Zwischenwerte mit mehr Stellen, Resultat mit eingestellten sig. Stellen (Standard 3) und in allen Einheiten.
]]

-- ---------------------------------------------------------- Hauptmenü
local function MainScreen()
  local items = {}
  for i, t in ipairs(TOPICS) do items[#items + 1] = {t = t.name, topic = t} end
  items[#items + 1] = {t = "Suche (Formel / Stichwort)", a = "search", b = true}
  items[#items + 1] = {t = "Einstellungen (sig. Stellen)", a = "set", b = true}
  items[#items + 1] = {t = "Hilfe / Tasten", a = "help", b = true}
  local s
  s = ListScreen("WZT Formelrechner", items, function(it)
    if it.topic then push(TopicScreen(it.topic))
    elseif it.a == "search" then push(SearchScreen())
    elseif it.a == "set" then push(SettingsScreen())
    elseif it.a == "help" then push(TextScreen("Hilfe", theoryLines(HELP))) end
  end, {numbers = true, right = function() return "sig " .. SIG end,
        char = function(ch) if ch:match("^%a$") then push(SearchScreen(ch)) end end,
        foot = "Enter: öffnen   Buchstabe: Suche"})
  return s
end

-- ---------------------------------------------------------- Ereignisse
function on.construction() STACK = {MainScreen()} end
STACK = {MainScreen()}
function on.resize(w, h) W, H = w, h; for _, s in ipairs(STACK) do s.cache = nil end end
function on.paint(gc)
  local s = cur()
  if s and s.paint then s.paint(gc) end
end
local function call(name, ...)
  local s = cur()
  if s and s[name] then s[name](...) end
  platform.window:invalidate()
end
function on.arrowUp() call("up") end
function on.arrowDown() call("down") end
function on.arrowLeft() call("left") end
function on.arrowRight() call("right") end
function on.enterKey() call("enter") end
function on.returnKey() call("enter") end
function on.tabKey() call("tab") end
function on.backtabKey() call("backtab") end
function on.backspaceKey() call("backspace") end
function on.deleteKey() call("backspace") end
function on.clearKey() call("clear") end
function on.escapeKey() pop() end
function on.charIn(ch) call("char", ch) end
function on.timer()
  if timer and timer.stop then timer.stop() end
  platform.window:invalidate()
end
function on.save() return {sig = SIG} end
function on.restore(t) if type(t) == "table" and tonumber(t.sig) then SIG = tonumber(t.sig) end end

-- Menü (Menu-Taste)
if toolpalette then
  toolpalette.register({
    {"Rechner",
      {"Berechnen (=)", function() local s = cur(); if s and s.compute then s.compute() end; platform.window:invalidate() end},
      {"Alle Felder leeren", function() local s = cur(); if s and s.clearAll then s.clearAll() end; platform.window:invalidate() end},
      {"Gesucht setzen (Enter)", function() local s = cur(); if s and s.calc then s.enter() end; platform.window:invalidate() end},
    },
    {"Navigation",
      {"Hauptmenü", function() while #STACK > 1 do STACK[#STACK] = nil end; platform.window:invalidate() end},
      {"Suche", function() push(SearchScreen()) end},
      {"Hilfe", function() push(TextScreen("Hilfe", theoryLines(HELP))) end},
    },
    {"Sig. Stellen",
      {"2", function() SIG = 2; platform.window:invalidate() end},
      {"3 (Standard)", function() SIG = 3; platform.window:invalidate() end},
      {"4", function() SIG = 4; platform.window:invalidate() end},
      {"5", function() SIG = 5; platform.window:invalidate() end},
      {"6", function() SIG = 6; platform.window:invalidate() end},
    },
  })
end

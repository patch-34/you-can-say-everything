-- @description Patch34 - Register JSFX in Developers
-- @version 1.0
-- @author Aleksei Vorobev / Patch34
-- Optional, run manually after installing JSFX. No SWS or startup hook required.
local r = reaper
local title = "Patch34 | Developers"
local function tell(msg) r.ShowMessageBox(msg, title, 0) end
if not r.EnumInstalledFX then return tell("Please use a recent version of REAPER.") end

-- REAPER associates JSFX developers with filenames, not entire relative paths.
local keys, other = {}, {}
local i = 0
while true do
  local ok, display, ident = r.EnumInstalledFX(i)
  if not ok then break end
  i = i + 1
  if display:match("^JS:") then
    local path = ident:gsub("\\", "/")
    local name = path:match("([^/]+)$") or ""
    local key = name:lower()
    local p = path:lower()
    if key:match("%.jsfx$") and not key:find("[=%c%[%]]") then
      if p:match("^patch34/") or p:match("^patch34 scripts/") or display:match("%(Patch34%)$")
        or p=="zhest/zhest.jsfx" or p:match("^bitreed/bitreed[_%a]*%.jsfx$") then
        keys[key] = name
      else
        other[key] = true
      end
    end
  end
end

local file = r.GetResourcePath() .. "/reaper-fxtags.ini"
local function read(path)
  local f, err, code = io.open(path,"rb")
  if not f then return nil,err,code end
  local bytes, reason = f:read("*a")
  f:close()
  return bytes,reason
end
local function write(path,bytes)
  local f,err = io.open(path,"wb")
  if not f then return nil,err end
  local ok, reason = f:write(bytes)
  local closed, status = f:close()
  if not ok or not closed or read(path)~=bytes then return nil,reason or status or "Verification failed." end
  return true
end
local original, err, code = read(file)
if not original and code~=2 then return tell(err or "Cannot read the FX tags file.") end
local data = original or ""
if data:find("%z") then return tell("Unsupported FX tags encoding. No changes made.") end
local nl = data:find("\r\n",1,true) and "\r\n" or "\n"
local existing, dev, insert = {}, false, nil
for line, pos in (data.."\n"):gmatch("([^\n]*)\n()") do
  local section = line:gsub("^\239\187\191",""):match("^%s*%[([^%]]+)%]")
  if section then
    dev = section:lower()=="developer"
    if dev then insert=pos end
  elseif dev then
    local k,v = line:match("^%s*([^=]-)%s*=%s*(.-)%s*$")
    if k then existing[k:lower()] = v end
  end
end
local add,skip={},{}
for k,name in pairs(keys) do
  if other[k] or (existing[k] and existing[k]~="Patch34") then
    skip[#skip+1]=name
  elseif not existing[k] then
    add[#add+1]=name
  end
end
table.sort(add)
local note = #skip>0 and ("\n\nSkipped conflicting names or existing assignments:\n"..table.concat(skip,"\n")) or ""
if #add==0 then
  return tell("No new Patch34 JSFX to register. If you just installed one, restart REAPER and try again."..note)
end
local lines={}
for j,name in ipairs(add) do lines[j]=name.."=Patch34" end
local change=table.concat(lines,nl)..nl
local updated
if insert and insert<=#data+1 then
  updated=data:sub(1,insert-1)..change..data:sub(insert)
elseif insert then
  updated=data..nl..change
else
  updated=data..(#data>0 and nl or "").."[developer]"..nl..change
end
local prompt="Add these effects to Developers > Patch34?\n\n"..table.concat(add,"\n")..note.."\n\n"..file
if original then prompt=prompt.."\nThe existing file will be backed up before editing." end
if r.ShowMessageBox(prompt,title,4)~=6 then return end
local current,_,why=read(file)
if current~=original or (not current and why~=2) then return tell("FX tags changed. Please retry.") end
local backup
if original then
  backup=file..".Patch34-"..os.date("%Y%m%d-%H%M%S")..".bak"
  local _,_,missing=read(backup)
  if missing~=2 then return tell("Backup path unavailable. No changes made.") end
  local ok, reason=write(backup,original)
  if not ok then return tell("Cannot create backup. "..tostring(reason)) end
end
local ok,reason=write(file,updated)
if not ok then
  if original then write(file,original) end
  return tell("Cannot save tags. "..tostring(reason)..(backup and "\nBackup: "..backup or ""))
end
tell("Restart REAPER, then open the FX browser and select Developers > Patch34."..(backup and "\n\nBackup: "..backup or ""))

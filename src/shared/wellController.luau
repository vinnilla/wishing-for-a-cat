local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");

local zoneData = require(ReplicatedStorage.scripts.zoneData);

local Wells = workspace:WaitForChild("Wells");
local Zones = workspace:WaitForChild("Zones");

local WellController = {};

local function spawnWell(player, index)
  local playerZoneData = zoneData.playerZones[index];
  local playerZone = Zones:FindFirstChild("P"..index);

  -- TODO: spawn appropriate well according to saved player data
  local well = Wells:FindFirstChild("Wooden"):Clone();
  if well.PrimaryPart == nil then
    warn(well, "well is missing a PrimaryPart!");
    return;
  end

  well:SetPrimaryPartCFrame(CFrame.new(playerZoneData.center));
  well.Name = "["..well.Name.."]".." Cat Wishing Well";
  well.Parent = playerZone;
end

WellController.spawnWell = spawnWell;

return WellController;
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");

local wellController = require(ReplicatedStorage.scripts.wellController);

Players.PlayerAdded:Connect(function(newPlayer)
  local userId = newPlayer.UserId;
  local playerIndex = nil;
  for i, player in Players:GetPlayers() do
    if player.UserId == userId then
      playerIndex = i;
    end
  end

  print("Player", newPlayer.Name, "joined as P", playerIndex);

  wellController.spawnWell(newPlayer, playerIndex);
  
  newPlayer.CharacterAdded:Connect(function()
  end)
end)
function applyNetworkConfiguration(nameValArgs)
% Apply selected network configuration to top level model

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.ModelName (1,1) string {mustBeNonempty}
    nameValArgs.NetworkConfig (1,1) string {mustBeNonempty,mustBeMember(nameValArgs.NetworkConfig,["IEEE9BusSystem","IEEE34BusSystem","IEEE123BusSystem"])}
end

open_system(nameValArgs.ModelName); % Open the model with charging loads connected to the selected network configuration

modelRefBlockPathCell = find_system(nameValArgs.ModelName,'LookUnderMasks','on','BlockType','ModelReference');
modelRefBlockPath = modelRefBlockPathCell{:};

busSelectorBlockPathCell = find_system(nameValArgs.ModelName,'LookUnderMasks','on','BlockType','BusSelector');
busSelectorBlockPath = busSelectorBlockPathCell{:};

set_param(modelRefBlockPath,"ModelName",nameValArgs.NetworkConfig); % Apply selected network configuration to the model

networkConfigblockPath = Simulink.BlockPath(modelRefBlockPath);
open(networkConfigblockPath); % To set the bus selector block with correct input signals

setBusSelectorBlockOutputSignals(NetworkConfig=nameValArgs.NetworkConfig,BusSelectorBlockPath=busSelectorBlockPath); % Set three-phase bus signal names for bus selector block
end


function setSimulationMode(nameValArgs)
% Set simulation mode for model reference

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.ModelName string
    nameValArgs.SimMode (1,1) string {mustBeNonempty,mustBeMember(nameValArgs.SimMode,["Normal","Accelerator"])}
end

open_system(nameValArgs.ModelName); % Open the model with charging loads connected to the selected network configuration

modelRefBlockPathCell = find_system(nameValArgs.ModelName,'LookUnderMasks','on','BlockType','ModelReference');
modelRefBlockPath = modelRefBlockPathCell{:};

set_param(modelRefBlockPath,"SimulationMode",nameValArgs.SimMode); % Apply simulation mode
save_system(nameValArgs.ModelName);

end
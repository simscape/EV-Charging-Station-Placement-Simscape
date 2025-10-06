function setupModelForSimulation(nameValArg)
% Create base workspace parameters to simulate the top level model

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArg.BusConfig (1,1) string {mustBeNonempty,mustBeMember(nameValArg.BusConfig,["9","34","123"])}
end

% Get the model name
modelName = gcs;

% Set the distribution network to selected bus system

modelRefBlockPathCell = find_system(modelName,'LookUnderMasks','on','BlockType','ModelReference');
modelRefBlockPath = modelRefBlockPathCell{:};

busSelectorBlockPathCell = find_system(modelName,'LookUnderMasks','on','BlockType','BusSelector');
busSelectorBlockPath = busSelectorBlockPathCell{:};

switch nameValArg.BusConfig
    case "9"
        % Assign parameter values used in the IEEE bus system
        IEEE9Bus.assignParameters;
        inputValues = setup9BusSystem(Ts=Ts); %#ok<*NASGU>

        set_param(modelRefBlockPath,"ModelName","IEEE9BusSystem"); % Apply selected network configuration to the model

        networkConfigblockPath = Simulink.BlockPath(modelRefBlockPath);
        open(networkConfigblockPath); % To set the bus selector block with correct input signals

        setBusSelectorBlockOutputSignals(NetworkConfig="IEEE9BusSystem",BusSelectorBlockPath=busSelectorBlockPath); % Set three-phase bus signal names for bus selector block
        threePhaseNodes = 9;

    case "34"
        open_system("IEEE34BusSystem");
        IEEE34Bus.assignParameters;
        inputValues = setup34BusSystem(Ts=Ts,LoadInputs=loadInputs); %#ok<*NASGU>
        close_system("IEEE34BusSystem");

        set_param(modelRefBlockPath,"ModelName","IEEE34BusSystem"); % Apply selected network configuration to the model

        networkConfigblockPath = Simulink.BlockPath(modelRefBlockPath);
        open(networkConfigblockPath); % To set the bus selector block with correct input signals

        setBusSelectorBlockOutputSignals(NetworkConfig="IEEE34BusSystem",BusSelectorBlockPath=busSelectorBlockPath); % Set three-phase bus signal names for bus selector block
        threePhaseNodes = 26;

    case "123"
        open_system("IEEE123BusSystem");
        IEEE123Bus.assignParameters;
        inputValues = setup123BusSystem(Ts=Ts,LoadInputs=loadInputs); %#ok<*NASGU>
        close_system("IEEE123BusSystem");

        set_param(modelRefBlockPath,"ModelName","IEEE123BusSystem"); % Apply selected network configuration to the model

        networkConfigblockPath = Simulink.BlockPath(modelRefBlockPath);
        open(networkConfigblockPath); % To set the bus selector block with correct input signals

        setBusSelectorBlockOutputSignals(NetworkConfig="IEEE123BusSystem",BusSelectorBlockPath=busSelectorBlockPath); % Set three-phase bus signal names for bus selector block
        threePhaseNodes = 70;

end

% Get the list of variables in the current workspace
vars = who;

% Assign each variable to the base workspace
for varIdx = 1:length(vars)
    assignin('base', vars{varIdx}, eval(vars{varIdx}));
end

set_param(strcat(modelName,"/EV charge point load","/P"),"Value",mat2str(zeros(threePhaseNodes*3,1)));
set_param(strcat(modelName,"/EV charge point load","/Q"),"Value",mat2str(zeros(threePhaseNodes*3,1)));
setSimulationMode(ModelName=modelName,SimMode="Normal");
set_param(modelName, 'FastRestart', 'off');
save_system(modelName);

end
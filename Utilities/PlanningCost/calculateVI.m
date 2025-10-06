function [nodeV,branchI] = calculateVI(nameValArgs)
% Calculate node voltages and branch currents from simulation output values
% for specifed network

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.SimOut
    nameValArgs.NetworkConfig (1,1) string {mustBeNonempty,mustBeMember(nameValArgs.NetworkConfig,["IEEE9BusSystem","IEEE34BusSystem","IEEE123BusSystem"])}
end

parpoolWorkers = length(nameValArgs.SimOut);

switch nameValArgs.NetworkConfig
    case "IEEE9BusSystem"
        Vref = [16.5;18;13.8;230;230;230;230;230;230]*1e3*sqrt(2/3);
     case "IEEE34BusSystem"
        Vref = 24.9e3*sqrt(2/3)*ones(26,1);   
        Vref(end-1:end) = 4.16e3*sqrt(2/3)*ones(2,1);
    case "IEEE123BusSystem"
        Vref = 4.16e3*sqrt(2/3);
end


nodeVoltages = zeros(height(fields(nameValArgs.SimOut(1).VBus)),3,parpoolWorkers);
branchCurrents = zeros(height(fields(nameValArgs.SimOut(1).IBranch)),3,parpoolWorkers);

for workerIdx=1:parpoolWorkers

    % Get node voltage for buses
    nodeVoltageFields = fields(nameValArgs.SimOut(workerIdx).VBus);
    for nodeIdx=1:3
    for busIdx = 1:height(nodeVoltageFields)
        if nodeIdx <= width(nameValArgs.SimOut(workerIdx).VBus.(nodeVoltageFields{busIdx}).Data)
        nodeVoltages(busIdx,nodeIdx,workerIdx) = abs(nameValArgs.SimOut(workerIdx).VBus.(nodeVoltageFields{busIdx}).Data(end,nodeIdx));
        end
    end
    end

    % Get branch currents
    branchCurrentFields = fields(nameValArgs.SimOut(workerIdx).IBranch);
    for nodeIdx=1:3
    for busIdx = 1:height(branchCurrentFields)
        if nodeIdx <= width(nameValArgs.SimOut(workerIdx).IBranch.(branchCurrentFields{busIdx}).Data)
        threePhCurrent = nameValArgs.SimOut(workerIdx).IBranch.(branchCurrentFields{busIdx}).Data(end-5:end,nodeIdx,:);
        branchCurrents(busIdx,nodeIdx,workerIdx) = rms(threePhCurrent);
        end
    end
    end
end

nodeVoltages = nodeVoltages./Vref;


% nodeV = nodeVoltages(:,1,:);
% branchI = branchCurrents(:,1,:);

nodeV = nodeVoltages;
branchI = branchCurrents;
end
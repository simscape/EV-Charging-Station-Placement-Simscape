function [nodeV,branchI] = simulateDistributionSystem(nameValArgs)
% Simulate the top model for selected network configuration to output node
% voltages and branch currents

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.ThreePhaseNodes 
    nameValArgs.ChargePointPVector double
    nameValArgs.ModelName string
    nameValArgs.PBlockName string
    nameValArgs.QBlockName string
    nameValArgs.SystemConfig (1,1) string {mustBeNonempty,mustBeMember(nameValArgs.SystemConfig,["IEEE9BusSystem","IEEE34BusSystem","IEEE123BusSystem"])}
end

[PValue,QValue] = calculatePQValues(ThreePhaseNodes=nameValArgs.ThreePhaseNodes,SpotPVector=nameValArgs.ChargePointPVector);

PBlockPathCell = find_system("DistributionSystemWithChargingLoads",'BlockType','Constant','Name',nameValArgs.PBlockName);
QBlockPathCell = find_system("DistributionSystemWithChargingLoads",'BlockType','Constant','Name',nameValArgs.QBlockName);

if ~isempty(PBlockPathCell)
    PBlockPath = PBlockPathCell{:};
end

if ~isempty(QBlockPathCell)
    QBlockPath = QBlockPathCell{:};
end

set_param(PBlockPath,"Value",PValue);
set_param(QBlockPath,"Value",QValue);
save_system(nameValArgs.ModelName);
simOut = sim(nameValArgs.ModelName);

[nodeV,branchI] = calculateVI(SimOut=simOut,NetworkConfig=nameValArgs.SystemConfig);

end
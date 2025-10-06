function objConstr = calculateObjectiveAndConstraints(nameValArgs)
% Calculate objective function value for each iteration based on specifed
% constraints

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.OptimVariables
    nameValArgs.Station struct
    nameValArgs.System struct
    nameValArgs.ChargePoint struct
    nameValArgs.Line struct
    nameValArgs.ParpoolWorkers (1,1) double
    nameValArgs.SubgraphObj

end

planningCost = zeros(nameValArgs.ParpoolWorkers,1);
% inequalityConstraint = zeros(parpoolWorkers,width(optimVariables));
spotVector = zeros(width(nameValArgs.OptimVariables)*3,nameValArgs.ParpoolWorkers);

if isequal(height(nameValArgs.OptimVariables),nameValArgs.ParpoolWorkers)
for workerIdx=1:nameValArgs.ParpoolWorkers
    spotVector(:,workerIdx) = repmat(nameValArgs.OptimVariables(workerIdx,:)'/3,3,1);
end



% Simulate the model
simIn(1:nameValArgs.ParpoolWorkers) = Simulink.SimulationInput(nameValArgs.System.modelName);

PBlockPathCell = find_system("DistributionSystemWithChargingLoads",'BlockType','Constant','Name',nameValArgs.System.PBlockName);
if ~isempty(PBlockPathCell)
    PBlockPath = PBlockPathCell{:};
end

for workerIdx = 1:nameValArgs.ParpoolWorkers    
    simIn(workerIdx) = simIn(workerIdx).setBlockParameter(PBlockPath, ...
    	'Value',mat2str(spotVector(:,workerIdx)*nameValArgs.ChargePoint.power.value));
end
simOut = parsim(simIn,"TransferBaseWorkspaceVariables","on",ShowProgress="off", ...
    UseFastRestart="on"); %#ok<*XFRWSP>

[nodeV,branchI] = calculateVI(SimOut=simOut,NetworkConfig=nameValArgs.System.configuration);
nodeV(nameValArgs.System.nodeIdxToExclude,:,:) = [];

for workerIdx=1:nameValArgs.ParpoolWorkers
    % Exclude specified nodes

    nodeVDeviation = nodeV(:,:,workerIdx)-nameValArgs.System.nodeVRef;

    cost = calculateTotalCost(Station=nameValArgs.Station,System=nameValArgs.System,...
        ChargePoint=nameValArgs.ChargePoint,Line=nameValArgs.Line,ChargePointVector=nameValArgs.OptimVariables(workerIdx,:),...
        NodeVDeviation=nodeVDeviation,BranchI=branchI(:,:,workerIdx));
    planningCost(workerIdx) = cost.station+cost.ChargePoint+cost.distribtionSystemUpgrade+...
        cost.VR+cost.protectionDevice;

    % inequalityConstraint(workerIdx,:) = -nodeVoltages(:,workerIdx)+0.7; %
end
objConstr.Fval = planningCost;
objConstr.nodeVDev = nodeV;
objConstr.branchI = branchI;

% Output structure can also include a field for inequality constraint,
% formulated as Ineq <= 0

% objConstr.Ineq = inequalityConstraint;

else
    objConstr = [];
    return
end
end


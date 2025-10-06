function sysConfig = load123BusSystem()
% Apply IEEE 123 bus network model parameters

% Copyright 2025 The MathWorks, Inc.

clear variables

% Estimate the charge point count depending on the vehicle flow and spot
% power
system.phaseA.P = 1.42; % in MW
system.phaseA.Q = 0.775; %in MVAr
system.phaseB.P = 0.915; % in MW
system.phaseB.Q = 0.515; %in MVAr
system.phaseC.P = 1.155; % in MW
system.phaseC.Q = 0.630; %in MVAr
system.totalP = simscape.Value(system.phaseA.P+system.phaseB.P+system.phaseC.P,"MW");

% Assign parameter values used in the IEEE 9 bus system
open_system("IEEE123BusSystem");
IEEE123Bus.assignParameters;
inputValues = setup123BusSystem(Ts=Ts,LoadInputs=loadInputs); %#ok<*NASGU>
close_system("IEEE123BusSystem");

system.nodeIdxToExclude = [19 25 30]; % Exclude terminal nodes

% Find the three-phase bus nodes to inject EV charging load
[system.threePhaseNodes,threePhNodeLabels] = findThreePhaseNodes(VMeasBus=VMeasBus);

% Create graph object and display graph
graphObj = createGraphObj(BusConfig="123");
threePhNodeLabels(system.nodeIdxToExclude)=[];
subgraphObj = subgraph(graphObj,threePhNodeLabels);
titleString = "Single line diagram of the network";
displayGraph(GraphObj=graphObj,NodesToHighlight=[],TitleString=titleString);
if ~isequal(height(graphObj.Nodes),height(subgraphObj.Nodes))
    titleString = "Sub graph of the network with three-phase nodes";
    displayGraph(GraphObj=subgraphObj,NodesToHighlight=[],TitleString=titleString);
end

% Get the list of variables in the current workspace
vars = who;

% Assign each variable to the base workspace
for varIdx = 1:length(vars)
    assignin('base', vars{varIdx}, eval(vars{varIdx}));
end

sysConfig = "IEEE123BusSystem";
warning('off','all')

% Create load table for display in the script
variableNames = {'Power','Phase A','Phase B','Phase C','Unit'};
powerVec = {'Active';'Reactive'};
phaseAVec = [system.phaseA.P;system.phaseA.Q];
phaseBVec = [system.phaseB.P;system.phaseB.Q];
phaseCVec = [system.phaseC.P;system.phaseC.Q];
unitVec = {'MW';'MVAr'};
loadTable = table(powerVec,phaseAVec,phaseBVec,phaseCVec,unitVec,'VariableNames',variableNames);
disp(loadTable)

end
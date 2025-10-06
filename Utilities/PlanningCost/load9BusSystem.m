function sysConfig = load9BusSystem()
% Apply IEEE 9 bus network model parameters

% Copyright 2025 The MathWorks, Inc.

clear variables

% Estimate the charge point count depending on the vehicle flow and spot
% power

system.totalPLoad = 315; % in MW
system.totalQLoad = 115; % in MVA
system.phaseA.P = system.totalPLoad/3; % in MW
system.phaseA.Q = system.totalQLoad/3; %in MVA
system.phaseB.P = system.totalPLoad/3; % in MW
system.phaseB.Q = system.totalQLoad/3; %in MVA
system.phaseC.P = system.totalPLoad/3; % in MW
system.phaseC.Q = system.totalQLoad/3; %in MVA
system.totalP = simscape.Value(system.phaseA.P+system.phaseB.P+system.phaseC.P,"MW");

% Assign parameter values used in the IEEE 9 bus system
open_system("IEEE9BusSystem");
IEEE9Bus.assignParameters;
inputValues = setup9BusSystem(Ts=Ts); %#ok<*NASGU>

system.nodeIdxToExclude = [];

% Find the three-phase bus nodes to inject EV charging load
[system.threePhaseNodes,threePhNodeLabels] = findThreePhaseNodes(VMeasBus=VMeasBus);

% Create graph object and display graph
graphObj = createGraphObj(BusConfig="9");
threePhNodeLabels(system.nodeIdxToExclude)=[];
subgraphObj = subgraph(graphObj,threePhNodeLabels);


titleString = "Single line diagram of the network";
displayGraph(GraphObj=graphObj,NodesToHighlight=[],TitleString=titleString);

if ~isequal(height(graphObj.Nodes),height(subgraphObj.Nodes))
    titleString = "Sub graph of the network with three phase nodes";
    displayGraph(GraphObj=subgraphObj,NodesToHighlight=[],TitleString=titleString);
end


% Get the list of variables in the current workspace
vars = who;

% Assign each variable to the base workspace
for varIdx = 1:length(vars)
    assignin('base', vars{varIdx}, eval(vars{varIdx}));
end

sysConfig = "IEEE9BusSystem";


% Create load table for display in the script
variableNames = {'Power','Phase A','Phase B','Phase C','Unit'};
powerVec = {'Active';'Reactive'};
phaseAVec = [system.phaseA.P;system.phaseA.Q];
phaseBVec = [system.phaseB.P;system.phaseB.Q];
phaseCVec = [system.phaseC.P;system.phaseC.Q];
unitVec = {'MW';'MVA'};
loadTable = table(powerVec,phaseAVec,phaseBVec,phaseCVec,unitVec,'VariableNames',variableNames);
disp(loadTable)

warning('off','all')
close_system("IEEE9BusSystem");

end
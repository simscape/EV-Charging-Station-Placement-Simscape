function graphObj = createGraphObj(nameValArg)
% Create a MATLAB graph of interconnected nodes for specifed network
% configuration

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArg.BusConfig (1,1) string {mustBeNonempty,mustBeMember(nameValArg.BusConfig,["9","34","123"])}
end

switch nameValArg.BusConfig
    case "9"
        lineData = readtable(strcat("IEEE9BusSystem",filesep,"lineData.xls"),"Range","A:B","VariableNamingRule","modify");
        sourceNodes = lineData.NodeA;
        targetNodes = lineData.NodeB;

        nodeLabels = unique([sourceNodes;targetNodes]);

     case "34"
        lineData = readtable(strcat("IEEE34BusSystem",filesep,"NetworkData",filesep,"lineData34Bus.xls"),"Range","A:B","VariableNamingRule","modify");
        sourceNodes = lineData.NodeA;
        targetNodes = lineData.NodeB;

        nodeLabels = unique([sourceNodes;targetNodes]);

    case "123"
        lineData = readtable(strcat("IEEE123BusSystem",filesep,"NetworkData",filesep,"lineData.xls"),"Range","A:B","VariableNamingRule","modify");
        switchData = readtable(strcat("IEEE123BusSystem",filesep,"NetworkData",filesep,"switchData.xls"),"Range","A:C","VariableNamingRule","modify");
        connectedLines = switchData{:,1:2};
        sourceNodes = [lineData.NodeA;connectedLines(:,1)];
        targetNodes = [lineData.NodeB;connectedLines(:,2)];

        nodeLabels = unique([sourceNodes;targetNodes;connectedLines(:)]);
end

for nodeIdx = 1:length(sourceNodes)
    sourceNodes(nodeIdx) = find(nodeLabels==sourceNodes(nodeIdx));
end

for nodeIdx = 1:length(targetNodes)
    targetNodes(nodeIdx) = find(nodeLabels==targetNodes(nodeIdx));
end

graphObj = graph(sourceNodes,targetNodes,[],string(nodeLabels)');

end
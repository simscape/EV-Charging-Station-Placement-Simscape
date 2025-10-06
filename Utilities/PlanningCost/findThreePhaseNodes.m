function [threePhaseNodes,threePhaseNodeLabels] = findThreePhaseNodes(nameValArg)
% Find the three phase nodes for selected network configuration

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArg.VMeasBus 
end

busElements = nameValArg.VMeasBus.Elements;
busElementsPhaseVector = [busElements.Dimensions];
busNames = {busElements.Name};
threePhaseNodeIdx = busElementsPhaseVector==3;
threePhaseNodes = busNames(threePhaseNodeIdx);
threePhaseNodeLabels = extractAfter(threePhaseNodes,"Vabc_");

end
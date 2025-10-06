function chargePointVector = generateChargePointPlacement(nameValArgs)
% Generate uniform charging point distribution among all three phase nodes
% to satisfy total charge point count

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.ThreePhaseNodes 
    nameValArgs.ChargePointCount (1,1) double
    nameValArgs.MaxSpotsPerNode (1,1) double
    nameValArgs.NodeIdxToExclude double
end

includeThreePhNodeIdx = true(1,length(nameValArgs.ThreePhaseNodes));

if ~isempty(nameValArgs.NodeIdxToExclude)
    includeThreePhNodeIdx(nameValArgs.NodeIdxToExclude) = false;
end

chargePointVector = zeros(1,length(nameValArgs.ThreePhaseNodes));

if nameValArgs.ChargePointCount < sum(includeThreePhNodeIdx) && ...
        nameValArgs.MaxSpotsPerNode > 1
    for nodeIdx = 1:length(nameValArgs.ThreePhaseNodes)
        if includeThreePhNodeIdx(nodeIdx)
            chargePointVector(:,nodeIdx) = 1;
        end
    end
else
    spotsPerNode = floor(nameValArgs.ChargePointCount/sum(includeThreePhNodeIdx));
    if spotsPerNode < nameValArgs.MaxSpotsPerNode
    for nodeIdx = 1:length(nameValArgs.ThreePhaseNodes)
        if includeThreePhNodeIdx(nodeIdx)
            chargePointVector(:,nodeIdx) = spotsPerNode;
        end
    end
        balanceSpots = nameValArgs.ChargePointCount - sum(chargePointVector);

        if balanceSpots>0
        nodeIdx = 1;
            while sum(chargePointVector) ~= nameValArgs.ChargePointCount
                if includeThreePhNodeIdx(nodeIdx+1)
                chargePointVector(nodeIdx+1) = chargePointVector(nodeIdx+1)+ceil(balanceSpots/length(nameValArgs.ThreePhaseNodes));
                balanceSpots = nameValArgs.ChargePointCount - sum(chargePointVector);
                end
                nodeIdx = nodeIdx+1;
            end
        end
    else
        errordlg("Number of charge points per node cannot be greater than maximum charge points per node. Increase the maximum charge points per node to satisfy the load.");
    end
end
end
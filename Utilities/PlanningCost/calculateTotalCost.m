function cost = calculateTotalCost(nameValArgs)
% Calculate EV installation cost as sum of different cost components

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.Station struct
    nameValArgs.System struct
    nameValArgs.ChargePoint struct
    nameValArgs.Line struct    
    nameValArgs.ChargePointVector double
    nameValArgs.NodeVDeviation double
    nameValArgs.BranchI double
end

cost.station = nameValArgs.Station.cost*sum(nameValArgs.ChargePointVector > 0);
cost.ChargePoint = nameValArgs.ChargePoint.cost*sum(nameValArgs.ChargePointVector);
cost.distribtionSystemUpgrade = nameValArgs.Line.cost*nameValArgs.Line.length*nameValArgs.ChargePoint.power.value*sum(nameValArgs.ChargePointVector)*1e-3;
cost.VR = nameValArgs.System.VRCostCoeff*sum(abs(nameValArgs.NodeVDeviation).^2,"all");
cost.protectionDevice = nameValArgs.System.protectionCostCoeff*sum(nameValArgs.BranchI,"all")+4000;

end


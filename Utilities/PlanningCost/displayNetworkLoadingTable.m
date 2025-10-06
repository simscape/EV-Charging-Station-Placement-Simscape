function displayNetworkLoadingTable(nameValArg)
% Display loading table in the script

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArg.System struct
end

chargeLoadinMW = convert(nameValArg.System.chargeLoad,"MW");
variableNames = {'Name','Value','Unit'};
NameVec = {'Network Load';'Aggregate EV Charge point Load';'Network loading %';'Charge point count'};
ValueVec = [ nameValArg.System.totalP.value;...
    chargeLoadinMW.value;...
    (chargeLoadinMW.value/nameValArg.System.totalP.value)*100;...
    nameValArg.System.chargePointCount];
UnitVec = {'MW';'MW';'%';'1'};
loadingTable = table(NameVec,ValueVec,UnitVec,'VariableNames',variableNames);
disp(loadingTable)

end
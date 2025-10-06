function chargePointCount = estimateChargePointCount(nameValArgs)
% Estimate number of EV charge points for specified parameters

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.Vehicle struct
    nameValArgs.ChargePoint struct
    nameValArgs.Station struct
    nameValArgs.System struct
end

chargeTime = (nameValArgs.Vehicle.chargeSpeed*nameValArgs.Vehicle.range)/(nameValArgs.ChargePoint.power*nameValArgs.Station.chargerEfficiency); % in hours
chargeCapacity = (chargeTime*nameValArgs.Station.chargerUtilizationFactor); % in EVs/hr
chargingStationSpotsSimscapeValue = convert((nameValArgs.System.vehicleFlow * chargeCapacity),"1");
chargePointCount = ceil(chargingStationSpotsSimscapeValue.value);

end
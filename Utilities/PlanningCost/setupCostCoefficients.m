function [station,spot,line,substation,system] = setupCostCoefficients()
% Assume various cost coeffients of cost components

% Copyright 2025 The MathWorks, Inc.

%% Charging station and charge point cost
% Sum of purchasing and installing cost of one charging station and addition of one charge point in the station

station.purchaseCost = 1e5; % in $
station.installationCost = 6000; % in $
station.cost = station.purchaseCost + station.installationCost; % in $

spot.cost = 100; % in $

%% Distribution network upgrade cost
% Sum of distribution line cost and substation expansion cost

line.cost = 2; % in $/(kVA*km)
line.length = 2; % Average distance between substation and charging station location in km

substation.upgradeCost = 15; % in $/kW

%% Voltage Regulation cost
% Cost incurred from impact of charging stations on distribution system voltage profile

system.VRCostCoeff = 1e6; % in $/p.u^2

%% Protection device upgrade cost
% Cost involved to upgrade protection devices due to additional load current flowing due to EV load

system.protectionCostCoeff = 3; % Linearized total cost function is assumed as 3*I + 4000
end
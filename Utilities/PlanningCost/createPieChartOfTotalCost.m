function createPieChartOfTotalCost(nameValArg)
% Display a pie chart of different cost components involved in EV station
% planning cost

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArg.Cost struct
end

newFig = figure('Name', 'newFig');
figure(newFig)
clf(newFig)

% Define data for the pie chart
data = zeros(1,4);
data(1) = nameValArg.Cost.station+nameValArg.Cost.ChargePoint;
data(2) = nameValArg.Cost.distribtionSystemUpgrade;
data(3) = nameValArg.Cost.VR;
data(4) = nameValArg.Cost.protectionDevice;

% Define labels for each slice
labels = cell(1,4);
labels{1} = 'Station and Charging Point Installation';
labels{2} = 'Distribution System Upgrade';
labels{3} = 'Voltage Regulation';
labels{4} = 'Protection Device Upgrade';

piechart(data,labels,"PositionConstraint","outerposition","LabelStyle","percent",...
    "LegendVisible","on","ExplodedWedges",[true true true true],"OuterPosition",[0.02 0.02 1 1]);
title("Total Cost of Installing EV Charging Stations")

end
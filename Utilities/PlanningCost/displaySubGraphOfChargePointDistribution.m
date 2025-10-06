function displaySubGraphOfChargePointDistribution(nameValArgs)
% Display the EV charge point distribution of three phase
% nodes of a network as a MATLAB graph

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.SubgraphObj
    nameValArgs.ChargePointCount double
end

% Create new figure
plotFigName = figure('Name', 'plotFigName');
figure(plotFigName)
clf(plotFigName)
ax= axes;

plot(ax,nameValArgs.SubgraphObj,"NodeCData",nameValArgs.ChargePointCount);
title("Charge Point Distribution for Three-Phase Network Nodes")
c = colorbar(ax);
c.Label.String = "Charge Points at Each Node";
minValue = ceil(min(clim)); % Minimum value of the color axis, rounded up
maxValue = floor(max(clim)); % Maximum value of the color axis, rounded down
tickRange = unique(round(linspace(minValue,maxValue,10)));
c.Ticks = tickRange; % Set ticks to integer values

end
function plotChargePointComparison(nameValArg)
% Compare charge point distribution among three phase nodes as a plot for two
% specifed charge point vector

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArg.System struct
end

% Create new figure
plotFigName = figure('Name', 'plotFigName');
figure(plotFigName)
clf(plotFigName)

plotFig = plot(1:length(nameValArg.System.threePhaseNodes),nameValArg.System.chargePointVector,...
    1:length(nameValArg.System.threePhaseNodes),nameValArg.System.optimumChargePointVector);

title('Initial Placement Vs Optimized Placement')
xlabel('Three-phase Node Number')
ylabel('Number of Charge Points')
legend('Initial Placement','Optimized Placement')

plotFig(1).LineWidth = 2;
plotFig(1).Marker = 'o';
plotFig(1).MarkerIndices = 1:1:length(nameValArg.System.threePhaseNodes);


plotFig(2).LineWidth = 2;
plotFig(2).Marker = '*';
plotFig(2).MarkerIndices = 1:1:length(nameValArg.System.threePhaseNodes);
end
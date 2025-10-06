function plotnodeVWithChargePointDistribution(nameValArgs)
% Compare node voltage profile for two charge point distribution as a plot

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.NodeVRef double
    nameValArgs.NodeV double
    nameValArgs.TitleString string
    nameValArgs.LengendLabel1 string
    nameValArgs.LegendLabel2 string
    nameValArgs.Phase (1,1) string {mustBeNonempty,mustBeMember(nameValArgs.Phase,["A","B","C","All"])}
end

switch nameValArgs.Phase
    case "A"
        phaseSelected = 1;
    case "B"
        phaseSelected = 2;
    case "C"
        phaseSelected = 3;
    case "All"
        phaseSelected = 1:3; % Select all phases
end

if isequal(length(phaseSelected),1)
    % Create new figure
    plotFigName = figure('Name', 'plotFigName');
    figure(plotFigName)
    clf(plotFigName)

    plotFig = plot(1:length(nameValArgs.NodeVRef),nameValArgs.NodeVRef(:,phaseSelected),...
        1:length(nameValArgs.NodeVRef),nameValArgs.NodeV(:,phaseSelected));

    title(strcat(nameValArgs.TitleString,nameValArgs.Phase))
    xlabel('Three-phase node number')
    ylabel('Node Voltage (p.u.)')
    legend(nameValArgs.LengendLabel1,nameValArgs.LegendLabel2, "Location", "best");

    plotFig(1).LineWidth = 2;
    plotFig(1).Marker = 'o';
    plotFig(1).MarkerIndices = 1:1:length(nameValArgs.NodeVRef);


    plotFig(2).LineWidth = 2;
    plotFig(2).Marker = '*';
    plotFig(2).MarkerIndices = 1:1:length(nameValArgs.NodeVRef);
else
    phases = ["A","B","C"];
    for phaseIdx = 1:3
        plotFigName = figure('Name', 'plotFigName');
        figure(plotFigName)
        clf(plotFigName)

        plotFig = plot(1:length(nameValArgs.NodeVRef),nameValArgs.NodeVRef(:,phaseIdx),...
            1:length(nameValArgs.NodeVRef),nameValArgs.NodeV(:,phaseIdx));

        title(strcat(nameValArgs.TitleString,phases(phaseIdx)))
        xlabel('Three-phase node number')
        ylabel('Node Voltage (p.u.)')
        legend(nameValArgs.LengendLabel1,nameValArgs.LegendLabel2, "Location", "best");

        plotFig(1).LineWidth = 2;
        plotFig(1).Marker = 'o';
        plotFig(1).MarkerIndices = 1:1:length(nameValArgs.NodeVRef);


        plotFig(2).LineWidth = 2;
        plotFig(2).Marker = '*';
        plotFig(2).MarkerIndices = 1:1:length(nameValArgs.NodeVRef);
    end
end

end
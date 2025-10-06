function displaySubGraph(nameValArgs)
% Display the voltage profile of three phase nodes of a network as a MATLAB graph

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.SubgraphObj
    nameValArgs.VVec double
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
    plotFigName = figure('Name', 'plotFigName');
    figure(plotFigName)
    clf(plotFigName)
    ax= axes;
    plot(ax,nameValArgs.SubgraphObj,"NodeCData",nameValArgs.VVec(:,phaseSelected));
    title(strcat("Voltage Profile of phase - ",nameValArgs.Phase," for Three-Phase Nodes"));
    c = colorbar(ax);
    c.Label.String = "Node Voltage (p.u.)";
else
    phases = ["A","B","C"];
    for phaseIdx = 1:3
        % Create new figure
        plotFigName = figure('Name', strcat('plotFigName',string(phaseIdx)));
        figure(plotFigName)
        clf(plotFigName)
        ax= axes;
        plot(ax,nameValArgs.SubgraphObj,"NodeCData",nameValArgs.VVec(:,phaseIdx));
        title(strcat("Voltage Profile of phase - ",phases(phaseIdx)," for Three-Phase Nodes"));
        c = colorbar(ax);
        c.Label.String = "Node Voltage (p.u.)";
    end
end

end
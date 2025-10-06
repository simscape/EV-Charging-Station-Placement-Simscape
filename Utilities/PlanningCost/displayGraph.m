function displayGraph(nameValArgs)
% Display interconnected nodes of specifed network as a MATLAB graph

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.GraphObj 
    nameValArgs.NodesToHighlight string
    nameValArgs.TitleString string
end

newFig = figure('Name', 'newFig');
figure(newFig)
clf(newFig)

plotFig = plot(nameValArgs.GraphObj,'Layout','force');
title(nameValArgs.TitleString);

if ~isempty(nameValArgs.GraphObj)
    highlight(plotFig,nameValArgs.GraphObj,'NodeColor','g');
end

end
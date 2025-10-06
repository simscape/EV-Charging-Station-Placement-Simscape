% This script creates animation GIFs used in README file and saves them at
% Overview/Images directory.

% Copyright 2025 The MathWorks, Inc.

%% Animation-1

screenSize = get(0, 'ScreenSize');

% Define the desired figure size
figWidth = 800;  % Example width
figHeight = 600; % Example height

% Calculate the position to center the figure
left = (screenSize(3) - figWidth) / 2;
bottom = (screenSize(4) - figHeight) / 2;

% Create a new figure with the calculated position
costFigHandle = figure('Name', 'Figure','Position', [left, bottom, figWidth, figHeight]);
axesHandle = axes(costFigHandle);

if ~isempty(system.nodeIdxToExclude) &&...
        ~isequal(width(trials.X),length(subgraphObj.Nodes.Name))
    trials.X(:,system.nodeIdxToExclude) = [];
end

for trialIdx = 1:length(trials.X)
    bestFVal = min(trials.Fval(1:trialIdx));
    initialVal = trials.Fval(1);
    normalizedCost = bestFVal/initialVal;
    % normalizedCost(normalizedCost<0) = 0;
    plot1Handle = plot(trialIdx,normalizedCost,'b.');
    grid on
    title(strcat("Normalized Minimum Cost : ",num2str(normalizedCost)))
        xlabel("Iterations");
        ylabel("Normalized Cost");
        legend('Current Minimum Cost/Initial Cost', AutoUpdate="off")
    ylim([0.8 1])
    
    xlim([1 length(trials.X)]);
    plot1Handle.Marker = "o";
    plot1Handle.MarkerSize = 6;
    plot1Handle.MarkerFaceColor = "b";
hold on
    recordAnimationData2(1,trialIdx) = getframe(gcf); %#ok<*SAGROW>
end

% Convert frames to GIF
projRootPath = matlab.project.rootProject;
cd(projRootPath.RootFolder);
cd('Overview')

if ~isfolder('Images')
    % If the cache folder does not exist, create it
    mkdir('Images');
end
cd('Images')
filename = 'costAnimation.gif';
for k = 1:length(trials.X)
    % Convert frame to image
    [imind, cm] = rgb2ind(frame2im(recordAnimationData2(1,k)), 256);

    % Write to the GIF File
    if k == 1
        imwrite(imind, cm, filename, 'gif', 'Loopcount', inf, 'DelayTime', 0.02);
    else
        imwrite(imind, cm, filename, 'gif', 'WriteMode', 'append', 'DelayTime', 0.02);
    end
end
hold off

%% Animation-2

screenSize = get(0, 'ScreenSize');

% Define the desired figure size
figWidth = 800;  % Example width
figHeight = 600; % Example height

% Calculate the position to center the figure
left = (screenSize(3) - figWidth) / 2;
bottom = (screenSize(4) - figHeight) / 2;

% Create a new figure with the calculated position
spotDistributionFigHandle = figure('Name', 'Figure','Position', [left, bottom, figWidth, figHeight]);
spotDistributionFigHandle.NextPlot='add';

if ~isempty(system.nodeIdxToExclude) &&...
        ~isequal(width(trials.X),length(subgraphObj.Nodes.Name))
    trials.X(:,system.nodeIdxToExclude) = [];
end

for trialIdx = 1:length(trials.X)

    if ~isempty(spotDistributionFigHandle.Children)
        delete(spotDistributionFigHandle.Children);
    end
    minValue = 0; % Minimum value of the color axis, rounded up
    maxValue = system.maxSpotsPerNode.value; % Maximum value of the color axis, rounded down

    plotHandle = plot(subgraphObj,...
        NodeLabel=[],MarkerSize=6,LineWidth=2,Layout="force");
    subGraphTitleString = sprintf("Distribution of %d EV Charge Points across %d Nodes",...
        system.chargePointCount,width(trials.X));
    title(subGraphTitleString);

    c = colorbar();
    clim([minValue maxValue]);

    tickRange = unique(round(linspace(minValue,maxValue,3)));
    c.Ticks = tickRange; % Set ticks to integer values
    c.TickLabels = num2cell(tickRange);
    set(plotHandle,'NodeCdata',trials.X(trialIdx,:))
    hold on
    recordAnimationData2(1,trialIdx) = getframe(gcf);

end

% Convert frames to GIF
projRootPath = matlab.project.rootProject;
cd(projRootPath.RootFolder);
cd('Overview')

if ~isfolder('Images')
    % If the cache folder does not exist, create it
    mkdir('Images');
end
cd('Images')
filename = 'placementAnimation.gif';
for k = 1:length(trials.X)
    % Convert frame to image
    [imind, cm] = rgb2ind(frame2im(recordAnimationData2(1,k)), 256);
    % Write to the GIF File
    if k == 1
        imwrite(imind, cm, filename, 'gif', 'Loopcount', inf, 'DelayTime', 0.02);
    else
        imwrite(imind, cm, filename, 'gif', 'WriteMode', 'append', 'DelayTime', 0.02);
    end
end
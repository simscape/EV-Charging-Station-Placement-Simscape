% Unit Test Driver Script for EV Charging Station Placement Repository

% Copyright 2025 The MathWorks, Inc.

relstr = matlabRelease().Release;
disp("This MATLAB Release: " + relstr)
prjRoot = currentProject().RootFolder;

%% Suite and Runner

stationPlacementWorkflowsuite = matlab.unittest.TestSuite.fromFile(fullfile(prjRoot, "Tests", "EVChargingStationPlacement.m"));
suite = stationPlacementWorkflowsuite;
runner = matlab.unittest.TestRunner.withTextOutput( ...
    OutputDetail = matlab.unittest.Verbosity.Detailed);

%% Code Coverage Report Plugin

coverageReportFolder = fullfile(prjRoot, "Tests", ("CodeCoverage_" + relstr));
if ~isfolder(coverageReportFolder)
    mkdir(coverageReportFolder)
end
coverageReport = matlab.unittest.plugins.codecoverage.CoverageReport(coverageReportFolder, MainFile = "EVChargingStationPlacement_" + relstr + ".html" );

%% Code Coverage Plugin

list1 = dir(fullfile(prjRoot, 'Utilities/PlanningCost'));
list1 = list1(~[list1.isdir] & endsWith({list1.name}, {'.m', '.mlx'}));
fileList = arrayfun(@(x)[x.folder, filesep, x.name], list1, 'UniformOutput', false);
codeCoveragePlugin = matlab.unittest.plugins.CodeCoveragePlugin.forFile(fileList, Producing = coverageReport );
addPlugin(runner, codeCoveragePlugin);

%% Run tests

results = run(runner, suite);
out = assertSuccess(results);
disp(out);
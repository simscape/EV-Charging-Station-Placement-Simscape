classdef EVChargingStationPlacement < matlab.unittest.TestCase
    %% Implementation of unit test framework for the repository

    % Copyright 2025 The MathWorks, Inc.

    properties
        openfigureListBefore;
    end

    methods(TestMethodSetup)
        function listOpenFigures(test)
            % List all open figures
            test.openfigureListBefore = findall(0,'Type','Figure');
        end

        function setupWorkingFolder(test)
            % Set up working folder
            import matlab.unittest.fixtures.WorkingFolderFixture;
            test.applyFixture(WorkingFolderFixture);
        end
    end

    methods (Test)
        function TestTopModel(testCase)
            % Test point to check if the model simulates

            mdl = "DistributionSystemWithChargingLoads";
            load_system(mdl)
            testCase.addTeardown(@()close_system(mdl,0));
            set_param(mdl,'StopTime','20');
            % setupModelForSimulation(BusConfig="9");
            sim(mdl);
            close all;
            bdclose all;
        end

        function TestinputFTCustomComponent(testCase)
            % Test point to check if the model simulates

            mdl = "inputFTTestHarness";
            load_system(mdl)
            testCase.addTeardown(@()close_system(mdl,0));
            set_param(mdl,'StopTime','1/10');
            sim(mdl);
            close all;
            bdclose all;
        end

        function TestThreePhMutualInductorCustomComponent(testCase)
            % Test point to check if the model simulates

            mdl = "threePhMutualInductorTestHarness";
            load_system(mdl)
            testCase.addTeardown(@()close_system(mdl,0));
            set_param(mdl,'StopTime','1/10');
            sim(mdl);
            close all;
            bdclose all;
        end

        function TestOptimizationWorkflowForWarnings(test)
            %The test runs the |.mlx| file and makes sure that there are
            %no errors or warning thrown.

            % Passes in local machine, throws warning online - Identifier: "MATLAB:hg:AutoSoftwareOpenGL"
            currWarnings = warning;
            warning("off","MATLAB:hg:AutoSoftwareOpenGL");
            test.addTeardown(@()warning(currWarnings));
            test.addTeardown(@()close("all"));
            test.addTeardown(@()close_system("DistributionSystemWithChargingLoads",0));
            test.verifyWarningFree(@()runEstimationWorkflow,...
                "'EstimateCostOfInstallingEVChargingStations & OptimizeEVChargerPlacement Live Script'  should execute wihtout any warning or error.");
        end
    end

end  % classdef

function runEstimationWorkflow()
% Function runs the |.mlx| script.

evalin('base','EstimateCostOfInstallingEVChargingStations');
close all;
% evalin('base','OptimizeEVChargerPlacement');

end
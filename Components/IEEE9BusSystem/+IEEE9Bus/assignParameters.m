% Creates structure for line, load, source and transformer data and creates
% bus objects for three phase nodes in the network

% Copyright 2025 The MathWorks, Inc.

%% Line data
lineData = struct;

% Line between bus 4 and 5
lineData.line45.length = 50; % line length in km
lineData.line45.R = 9.9667; % in ohm
lineData.line45.L = 0.1483; % in H
lineData.line45.M = 0.0290; % in H
lineData.line45.Cl = 1.6500e-07; % line-line capacitance in F
lineData.line45.Cg = 3.8755e-07; % line-ground capacitance in F
lineData.line45.Rm = 4.6767; % mutual resistance in ohm

% Line between bus 4 and 6
lineData.line46.length = 50; % line length in km
lineData.line46.R = 12.4353; % in ohm
lineData.line46.L = 0.154835; % in H
lineData.line46.M = 0.0257; % in H
lineData.line46.Cl = 1.3490e-07; % line-line capacitance in F
lineData.line46.Cg = 3.8755e-07; % line-ground capacitance in F
lineData.line46.Rm = 3.4424; % mutual resistance in ohm

% Line between bus 5 and 7
lineData.line57.length = 100; % line length in km
lineData.line57.R = 24.1650; % in ohm
lineData.line57.L = 0.0288; % in H
lineData.line57.M = 0.0622; % in H
lineData.line57.Cl = 2.531e-07; % line-line capacitance in F
lineData.line57.Cg = 7.751e-07; % line-ground capacitance in F
lineData.line57.Rm = 7.237; % mutual resistance in ohm

% Line between bus 6 and 9
lineData.line69.length = 100; % line length in km
lineData.line69.R = 26.634; % in ohm
lineData.line69.L = 0.29658; % in H
lineData.line69.M = 0.05803; % in H
lineData.line69.Cl = 3.4e-07; % line-line capacitance in F
lineData.line69.Cg = 7.751e-07; % line-ground capacitance in F
lineData.line69.Rm = 6.0030; % mutual resistance in ohm

% Line between bus 7 and 8
lineData.line78.length = 50; % line length in km
lineData.line78.R = 9.4375; % in ohm
lineData.line78.L = 0.1361; % in H
lineData.line78.M = 0.0351; % in H
lineData.line78.Cl = 1.3655e-07; % line-line capacitance in F
lineData.line78.Cg = 3.3755e-07; % line-ground capacitance in F
lineData.line78.Rm = 4.9410; % mutual resistance in ohm

% Line between bus 8 and 9
lineData.line89.length = 100; % line length in km
lineData.line89.R = 17.077; % in ohm
lineData.line89.L = 0.2318; % in H
lineData.line89.M = 0.0904; % in H
lineData.line89.Cl = 9.097e-08; % line-line capacitance in F
lineData.line89.Cg = 7.751e-07; % line-ground capacitance in F
lineData.line89.Rm = 10.782; % mutual resistance in ohm

%% Load data
loadData = struct;

% Load A
loadData.A.P  = 125e6; % Real power demand in W
loadData.A.Q = 50e6; % Reactive power demand in V*A
loadData.A.S = loadData.A.P + 1i*loadData.A.Q;

% Load B
loadData.B.P  = 90e6; % Real power demand in W
loadData.B.Q = 30e6; % Reactive power demand in V*A
loadData.B.S = loadData.B.P + 1i*loadData.B.Q;

% Load C
loadData.C.P  = 100e6; % Real power demand in W
loadData.C.Q = 35e6; % Reactive power demand in V*A
loadData.C.S = loadData.C.P + 1i*loadData.C.Q;

%% Source data
sourceData = struct;

% Source 1
sourceData.s1.VrmsPP = 16.5e3;

% Source 2
sourceData.s2.VrmsPP = 18e3;

% Source 3
sourceData.s3.VrmsPP = 13.8e3;

%% Transformer data
transformerData = struct;

% Transformer 1
transformerData.tf1.S = 100e6;
transformerData.tf1.Vp = 230e3;
transformerData.tf1.Vs = 16.5e3;

% Transformer 2
transformerData.tf2.S = 100e6;
transformerData.tf2.Vp = 230e3;
transformerData.tf2.Vs = 18e3;

% Transformer 3
transformerData.tf3.S = 100e6;
transformerData.tf3.Vp = 230e3;
transformerData.tf3.Vs = 13.8e3;

Ts = 1;
createBusObjectsIEEE9Bus;
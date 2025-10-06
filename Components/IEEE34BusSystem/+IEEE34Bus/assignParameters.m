% This script defines the network data for the IEEE 34 bus network

% Copyright 2025 The MathWorks, Inc.

Ts = 1;
N = 100;

% miles/km
mi2km = 1.609344;

% feet to km
ft2km = 0.0003048;

% microsiemens to Farads
ms2F = 1/2/pi/60*1e-6;

%% Configuration 300 - series reactance - ohm/mile

lineData.R_300 = [ 1.3368 0.2101 0.213
    0.2101 1.3238 0.2066
    0.213 0.2066 1.3294];

lineData.X_300 = [ 1.3343 0.5779 0.5015
    0.5779 1.3569 0.4591
    0.5015 0.4591 1.3471];

% charging susceptance - microsiemens/mile

lineData.B_300 = abs(([ 5.335 -1.5313 -0.9943
    -1.5313 5.0979 -0.6212
    -0.9943 -0.6212 4.888]));

lineData.R_300 = lineData.R_300/mi2km;
lineData.L_300 = lineData.X_300/mi2km/2/pi/60;
lineData.C_300 = lineData.B_300/mi2km*ms2F;

%% Configuration 301 - series reactance - ohm/mile

lineData.R_301 = abs([ 1.93 0.2327 0.2359
    0.2327 1.9157 0.2288
    0.2359 0.2288 1.9219]);

lineData.X_301 = [ 1.4115 0.6442 0.5691
    0.6442 1.4281 0.5238
    0.5691 0.5238 1.4209];

% charging susceptance - microsiemens/mile

lineData.B_301 = abs([ 5.1207 -1.4364 -0.9402
    -1.4364 4.9055 -0.5951
    -0.9402 -0.5951 4.7154]);

lineData.R_301 = lineData.R_301/mi2km;
lineData.L_301 = lineData.X_301/mi2km/2/pi/60;
lineData.C_301 = lineData.B_301/mi2km*ms2F;

%% Configuration 302 - series reactance - ohm/mile

lineData.R_302 =2.7995;

lineData.X_302 = 1.4855;

% charging susceptance - microsiemens/mile

lineData.B_302 = 4.2251;

lineData.R_302 = lineData.R_302/mi2km;
lineData.L_302 = lineData.X_302/mi2km/2/pi/60;
lineData.C_302 = lineData.B_302/mi2km*ms2F;

%% Configuration 303 - series reactance - ohm/mile

lineData.R_303 = 2.7995;

lineData.X_303 = 1.4855;

% charging susceptance - microsiemens/mile

lineData.B_303 = 4.2251;

lineData.R_303 = lineData.R_303/mi2km;
lineData.L_303 = lineData.X_303/mi2km/2/pi/60;
lineData.C_303 = lineData.B_303/mi2km*ms2F;

%% Configuration 304 - series reactance - ohm/mile

lineData.R_304 = 1.9217;

lineData.X_304 = 1.4212;

% charging susceptance - microsiemens/mile

lineData.B_304 = 4.3637;

lineData.R_304 = lineData.R_304/mi2km;
lineData.L_304 = lineData.X_304/mi2km/2/pi/60;
lineData.C_304 = lineData.B_304/mi2km*ms2F;

%% Loads

data.spotloads = readtable('spotLoadData34Bus.xls','Sheet','Sheet1','Range','A5:H10'); % read load data in to a table
data.spotloads.Properties.VariableNames = {'Bus_No','Load_Type','PA','QA','PB','QB','PC','QC'}; % rename variables
t = (Ts:Ts:N*Ts)';
nt = numel(t);

for l = 1:numel(data.spotloads.Bus_No) % assign load values to a data structure

    % if ~contains(data.spotloads.Load_Type{l},"-Z")
    nfb = data.spotloads.Bus_No(l);
    nodeNo = num2str(nfb);
    eval(['L',nodeNo,'_PA = data.spotloads.PA(l)*1e3*ones(nt,1);'])
    eval(['L',nodeNo,'_QA = data.spotloads.QA(l)*1e3*ones(nt,1);'])
    eval(['L',nodeNo,'_PB = data.spotloads.PB(l)*1e3*ones(nt,1);'])
    eval(['L',nodeNo,'_QB = data.spotloads.QB(l)*1e3*ones(nt,1);'])
    eval(['L',nodeNo,'_PC = data.spotloads.PC(l)*1e3*ones(nt,1);'])
    eval(['L',nodeNo,'_QC = data.spotloads.QC(l)*1e3*ones(nt,1);'])
    % end

end

data.distributedloads = readtable('distributedLoadData34Bus.xls','Sheet','Sheet1','Range','A5:I23'); % read load data in to a table
data.distributedloads.Properties.VariableNames = {'FromBus_No','ToBus_No','Load_Type','PA','QA','PB','QB','PC','QC'}; % rename variables
for l = 1:numel(data.distributedloads.FromBus_No) % assign load values to a data structure

    % if ~contains(data.distributedloads.Load_Type{l},"-Z")
    nfb = data.distributedloads.FromBus_No(l);
    ntb = data.distributedloads.ToBus_No(l);
    fromnodeNo = num2str(nfb);
    tonodeNo = num2str(ntb);
    eval(['L',fromnodeNo,'_',tonodeNo,'_PA = data.distributedloads.PA(l)*0.5*1e3*ones(nt,1);'])
    eval(['L',fromnodeNo,'_',tonodeNo,'_QA = data.distributedloads.QA(l)*0.25*1e3*ones(nt,1);'])
    eval(['L',fromnodeNo,'_',tonodeNo,'_PB = data.distributedloads.PB(l)*0.5*1e3*ones(nt,1);'])
    eval(['L',fromnodeNo,'_',tonodeNo,'_QB = data.distributedloads.QB(l)*0.25*1e3*ones(nt,1);'])
    eval(['L',fromnodeNo,'_',tonodeNo,'_PC = data.distributedloads.PC(l)*0.5*1e3*ones(nt,1);'])
    eval(['L',fromnodeNo,'_',tonodeNo,'_QC = data.distributedloads.QC(l)*0.25*1e3*ones(nt,1);'])

    eval(['L',tonodeNo,'_',fromnodeNo,'_PA = data.distributedloads.PA(l)*0.5*1e3*ones(nt,1);'])
    eval(['L',tonodeNo,'_',fromnodeNo,'_QA = data.distributedloads.QA(l)*0.25*1e3*ones(nt,1);'])
    eval(['L',tonodeNo,'_',fromnodeNo,'_PB = data.distributedloads.PB(l)*0.5*1e3*ones(nt,1);'])
    eval(['L',tonodeNo,'_',fromnodeNo,'_QB = data.distributedloads.QB(l)*0.25*1e3*ones(nt,1);'])
    eval(['L',tonodeNo,'_',fromnodeNo,'_PC = data.distributedloads.PC(l)*0.5*1e3*ones(nt,1);'])
    eval(['L',tonodeNo,'_',fromnodeNo,'_QC = data.distributedloads.QC(l)*0.25*1e3*ones(nt,1);'])  
    % end

end

IEEE34Bus.defineLoads;
IEEE34Bus.createBusObjects;
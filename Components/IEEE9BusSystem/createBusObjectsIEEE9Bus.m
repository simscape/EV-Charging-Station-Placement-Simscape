% This script creates bus object for three phase nodes and stores measured
% node voltages and branch currents for the IEEE 9 bus network

% Copyright 2025 The MathWorks, Inc.

VMeasElements = {'Vabc_1', 'Vabc_2', 'Vabc_3', 'Vabc_4', 'Vabc_5',...
    'Vabc_6', 'Vabc_7', 'Vabc_8', 'Vabc_9'};
VMeasBus = Simulink.Bus;

for elementIdx = 1 : length(VMeasElements)
    VMeasBus.Elements(elementIdx) = Simulink.BusElement;
    VMeasBus.Elements(elementIdx).Name = VMeasElements{elementIdx};
    VMeasBus.Elements(elementIdx).Complexity = 'complex';
    VMeasBus.Elements(elementIdx).Dimensions = 3;
    VMeasBus.Elements(elementIdx).DataType = 'double';
    VMeasBus.Elements(elementIdx).Min = [];
    VMeasBus.Elements(elementIdx).Max = [];
    VMeasBus.Elements(elementIdx).DimensionsMode = 'Fixed';
end


IMeasElements = {'Iabc_4_5', 'Iabc_4_6', 'Iabc_5_7', 'Iabc_6_9', 'Iabc_7_8',...
    'Iabc_8_9'};
IMeasBus = Simulink.Bus;
for elementIdx = 1 : length(IMeasElements)
    IMeasBus.Elements(elementIdx) = Simulink.BusElement;
    IMeasBus.Elements(elementIdx).Name = IMeasElements{elementIdx};
    IMeasBus.Elements(elementIdx).Complexity = 'complex';
    IMeasBus.Elements(elementIdx).Dimensions = 3;
    IMeasBus.Elements(elementIdx).DataType = 'double';
    IMeasBus.Elements(elementIdx).Min = [];
    IMeasBus.Elements(elementIdx).Max = [];
    IMeasBus.Elements(elementIdx).DimensionsMode = 'Fixed';
end
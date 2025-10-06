% This script creates bus object for three phase nodes and stores measured
% node voltages and branch currents for the IEEE 123 bus network

% Copyright 2025 The MathWorks, Inc.

VMeasElements = {'Vabc_800', 'Vabc_802', 'Vabc_806', 'Vabc_808','Vabc_810', 'Vabc_812',...
    'Vabc_814', 'Vabc_816', 'Vabc_818', 'Vabc_820', 'Vabc_822','Vabc_824','Vabc_826','Vabc_828','Vabc_830',  ...
     'Vabc_832','Vabc_834', 'Vabc_836', 'Vabc_840', 'Vabc_838','Vabc_842', 'Vabc_844', 'Vabc_846', 'Vabc_848',...
     'Vabc_850', 'Vabc_852','Vabc_854', 'Vabc_856', 'Vabc_858',...
    'Vabc_860', 'Vabc_862','Vabc_864','Vabc_888','Vabc_890',
    };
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

IMeasElements = {'Iabc_800_802', 'Iabc_802_806', 'Iabc_806_808', 'Iabc_808_810', 'Iabc_808_812',...
    'Iabc_812_814', 'Iabc_814_850', 'Iabc_850_816', 'Iabc_816_818', 'Iabc_818_820',...
    'Iabc_820_822', 'Iabc_816_824', 'Iabc_824_826', 'Iabc_824_828', 'Iabc_828_830',...
    'Iabc_830_854', 'Iabc_854_856', 'Iabc_854_852', 'Iabc_852_832', 'Iabc_832_858',...
    'Iabc_858_864', 'Iabc_888_890', 'Iabc_858_834', 'Iabc_834_842', 'Iabc_842_844',...
    'Iabc_844_846', 'Iabc_846_848', 'Iabc_834_860', 'Iabc_860_836', 'Iabc_836_862',...
    'Iabc_862_838', 'Iabc_836_840'};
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
IMeasBus.Elements(4).Dimensions = 1;
IMeasBus.Elements(9).Dimensions = 1;
IMeasBus.Elements(10).Dimensions = 1;
IMeasBus.Elements(11).Dimensions = 1; 
IMeasBus.Elements(13).Dimensions = 1;
IMeasBus.Elements(17).Dimensions = 1;
IMeasBus.Elements(21).Dimensions = 1; 
IMeasBus.Elements(31).Dimensions = 1;


VMeasBus.Elements(5).Dimensions = 1;
VMeasBus.Elements(9).Dimensions = 1;
VMeasBus.Elements(10).Dimensions = 1;
VMeasBus.Elements(11).Dimensions = 1;
VMeasBus.Elements(13).Dimensions = 1;
VMeasBus.Elements(28).Dimensions = 1;
VMeasBus.Elements(32).Dimensions = 1;
VMeasBus.Elements(20).Dimensions = 1;
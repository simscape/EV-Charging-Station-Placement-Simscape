% This script creates bus object for three phase nodes and stores measured
% node voltages and branch currents for the IEEE 123 bus network

% Copyright 2025 The MathWorks, Inc.

VMeasElements = {'Vabc_1', 'Vabc_10', 'Vabc_100', 'Vabc_101', 'Vabc_102',...
    'Vabc_103', 'Vabc_104', 'Vabc_105', 'Vabc_106', 'Vabc_107',...
    'Vabc_108', 'Vabc_109', 'Vabc_11', 'Vabc_110', 'Vabc_111',...
    'Vabc_112', 'Vabc_113', 'Vabc_114', 'Vabc_12', 'Vabc_13',...
    'Vabc_135', 'Vabc_14', 'Vabc_149', 'Vabc_15', 'Vabc_150',...
    'Vabc_151', 'Vabc_152', 'Vabc_16', 'Vabc_160', 'Vabc_17',...
    'Vabc_18', 'Vabc_19', 'Vabc_197', 'Vabc_2', 'Vabc_20',...
    'Vabc_21', 'Vabc_22', 'Vabc_23', 'Vabc_24', 'Vabc_25',...
    'Vabc_250', 'Vabc_251', 'Vabc_26', 'Vabc_27', 'Vabc_28',...
    'Vabc_29', 'Vabc_3', 'Vabc_30', 'Vabc_300', 'Vabc_31',...
    'Vabc_32', 'Vabc_33', 'Vabc_34', 'Vabc_35', 'Vabc_350',...
    'Vabc_36', 'Vabc_37', 'Vabc_38', 'Vabc_39', 'Vabc_4',...
    'Vabc_40', 'Vabc_41', 'Vabc_42', 'Vabc_43', 'Vabc_44',...
    'Vabc_45', 'Vabc_450', 'Vabc_451', 'Vabc_46', 'Vabc_47',...
    'Vabc_48', 'Vabc_49', 'Vabc_5', 'Vabc_50', 'Vabc_51',...
    'Vabc_52', 'Vabc_53', 'Vabc_54', 'Vabc_55', 'Vabc_56',...
    'Vabc_57', 'Vabc_58', 'Vabc_59', 'Vabc_6', 'Vabc_60',...
    'Vabc_61', 'Vabc_610', 'Vabc_62', 'Vabc_63', 'Vabc_64',...
    'Vabc_65', 'Vabc_66', 'Vabc_67', 'Vabc_68', 'Vabc_69',...
    'Vabc_7', 'Vabc_70', 'Vabc_71', 'Vabc_72', 'Vabc_73',...
    'Vabc_74', 'Vabc_75', 'Vabc_76', 'Vabc_77', 'Vabc_78',...
    'Vabc_79', 'Vabc_8', 'Vabc_80', 'Vabc_81', 'Vabc_82',...
    'Vabc_83', 'Vabc_84', 'Vabc_85', 'Vabc_86', 'Vabc_87',...
    'Vabc_88', 'Vabc_89', 'Vabc_9', 'Vabc_90', 'Vabc_91',...
    'Vabc_92', 'Vabc_93', 'Vabc_94', 'Vabc_95', 'Vabc_96',...
    'Vabc_97', 'Vabc_98', 'Vabc_99'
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

IMeasElements = {'Iabc_100_450', 'Iabc_101_102', 'Iabc_101_105', 'Iabc_101_197', 'Iabc_102_103',...
    'Iabc_103_104', 'Iabc_105_106', 'Iabc_105_108', 'Iabc_106_107', 'Iabc_108_109',...
    'Iabc_108_300', 'Iabc_109_110', 'Iabc_10_14', 'Iabc_110_111', 'Iabc_110_112',...
    'Iabc_112_113', 'Iabc_113_114', 'Iabc_11_14', 'Iabc_13_18', 'Iabc_13_34',...
    'Iabc_15_16', 'Iabc_15_17', 'Iabc_15_34', 'Iabc_18_19', 'Iabc_18_21',...
    'Iabc_19_20', 'Iabc_1_149', 'Iabc_1_2', 'Iabc_1_3', 'Iabc_1_7',...
    'Iabc_21_22', 'Iabc_21_23', 'Iabc_23_24', 'Iabc_23_25', 'Iabc_25_26',...
    'Iabc_25_28', 'Iabc_26_27', 'Iabc_26_31', 'Iabc_27_33', 'Iabc_28_29',...
    'Iabc_29_30', 'Iabc_30_250', 'Iabc_31_32', 'Iabc_35_135', 'Iabc_35_36',...
    'Iabc_35_40', 'Iabc_36_37', 'Iabc_36_38', 'Iabc_38_39', 'Iabc_3_4',...
    'Iabc_3_5', 'Iabc_40_41', 'Iabc_40_42', 'Iabc_42_43', 'Iabc_42_44',...
    'Iabc_44_45', 'Iabc_44_47', 'Iabc_45_46', 'Iabc_47_48', 'Iabc_47_49',...
    'Iabc_49_50', 'Iabc_50_51', 'Iabc_51_151', 'Iabc_52_152', 'Iabc_52_53',...
    'Iabc_53_54', 'Iabc_54_55', 'Iabc_54_57', 'Iabc_55_56', 'Iabc_57_58',...
    'Iabc_57_60', 'Iabc_58_59', 'Iabc_5_6', 'Iabc_60_61', 'Iabc_60_62',...
    'Iabc_62_63', 'Iabc_63_64', 'Iabc_64_65', 'Iabc_65_66', 'Iabc_67_160',...
    'Iabc_67_68', 'Iabc_67_72', 'Iabc_67_97', 'Iabc_68_69', 'Iabc_69_70',...
    'Iabc_70_71', 'Iabc_72_73', 'Iabc_72_76', 'Iabc_73_74', 'Iabc_74_75',...
    'Iabc_76_77', 'Iabc_76_86', 'Iabc_77_78', 'Iabc_78_79', 'Iabc_78_80',...
    'Iabc_7_8', 'Iabc_80_81', 'Iabc_81_82', 'Iabc_81_84', 'Iabc_82_83',...
    'Iabc_84_85', 'Iabc_86_87', 'Iabc_87_88', 'Iabc_87_89', 'Iabc_89_90',...
    'Iabc_89_91', 'Iabc_8_12', 'Iabc_8_13', 'Iabc_8_9', 'Iabc_91_92',...
    'Iabc_91_93', 'Iabc_93_94', 'Iabc_93_95', 'Iabc_95_96', 'Iabc_97_98',...
    'Iabc_98_99', 'Iabc_99_100', 'Iabc_9_14'
    };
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
IMeasBus.Elements(2).Dimensions = 1;
IMeasBus.Elements(5).Dimensions = 1;
IMeasBus.Elements(6).Dimensions = 1;
IMeasBus.Elements(7).Dimensions = 1; % 105_106
IMeasBus.Elements(9).Dimensions = 1;
IMeasBus.Elements(10).Dimensions = 1;
IMeasBus.Elements(12).Dimensions = 1; % 109_110
IMeasBus.Elements(13).Dimensions = 1;
IMeasBus.Elements(14).Dimensions = 1; % 110_111
IMeasBus.Elements(15).Dimensions = 1;
IMeasBus.Elements(16).Dimensions = 1;
IMeasBus.Elements(17).Dimensions = 1; % 113_114
IMeasBus.Elements(18).Dimensions = 1; % 11_14
IMeasBus.Elements(20).Dimensions = 1;
IMeasBus.Elements(21).Dimensions = 1; % 15_16
IMeasBus.Elements(22).Dimensions = 1;
IMeasBus.Elements(23).Dimensions = 1;
IMeasBus.Elements(24).Dimensions = 1; % 18_19
IMeasBus.Elements(26).Dimensions = 1;
IMeasBus.Elements(28).Dimensions = 1; % 1_2
IMeasBus.Elements(29).Dimensions = 1;
IMeasBus.Elements(31).Dimensions = 1; % 21_22
IMeasBus.Elements(33).Dimensions = 1;
IMeasBus.Elements(35).Dimensions = 2;
IMeasBus.Elements(37).Dimensions = 2; % 26_27
IMeasBus.Elements(38).Dimensions = 1;
IMeasBus.Elements(39).Dimensions = 1; % 27_33
IMeasBus.Elements(43).Dimensions = 1; % 31_32
IMeasBus.Elements(45).Dimensions = 2;
IMeasBus.Elements(47).Dimensions = 1; % 36_37
IMeasBus.Elements(48).Dimensions = 1;
IMeasBus.Elements(49).Dimensions = 1;
IMeasBus.Elements(50).Dimensions = 1;
IMeasBus.Elements(51).Dimensions = 1; % 3_5
IMeasBus.Elements(52).Dimensions = 1;
IMeasBus.Elements(54).Dimensions = 1; % 42_43
IMeasBus.Elements(56).Dimensions = 1;
IMeasBus.Elements(58).Dimensions = 1;
IMeasBus.Elements(70).Dimensions = 1; % 57_58
IMeasBus.Elements(72).Dimensions = 1;
IMeasBus.Elements(73).Dimensions = 1;
IMeasBus.Elements(81).Dimensions = 1; % 67_68
IMeasBus.Elements(84).Dimensions = 1;
IMeasBus.Elements(85).Dimensions = 1;
IMeasBus.Elements(86).Dimensions = 1;
IMeasBus.Elements(87).Dimensions = 1;
IMeasBus.Elements(89).Dimensions = 1;
IMeasBus.Elements(90).Dimensions = 1; % 74_75
IMeasBus.Elements(99).Dimensions = 1; % 81_84
IMeasBus.Elements(101).Dimensions = 1;
IMeasBus.Elements(103).Dimensions = 1;
IMeasBus.Elements(105).Dimensions = 1;
IMeasBus.Elements(107).Dimensions = 1;
IMeasBus.Elements(109).Dimensions = 1;
IMeasBus.Elements(110).Dimensions = 1;
IMeasBus.Elements(112).Dimensions = 1;
IMeasBus.Elements(114).Dimensions = 1;
IMeasBus.Elements(118).Dimensions = 1;

VMeasBus.Elements(2).Dimensions = 1;
VMeasBus.Elements(5).Dimensions = 1;
VMeasBus.Elements(6).Dimensions = 1;
VMeasBus.Elements(7).Dimensions = 1;
VMeasBus.Elements(9).Dimensions = 1;
VMeasBus.Elements(10).Dimensions = 1;
VMeasBus.Elements(12).Dimensions = 1;
VMeasBus.Elements(13).Dimensions = 1;
VMeasBus.Elements(14).Dimensions = 1;
VMeasBus.Elements(15).Dimensions = 1;
VMeasBus.Elements(16).Dimensions = 1;
VMeasBus.Elements(17).Dimensions = 1;
VMeasBus.Elements(18).Dimensions = 1;
VMeasBus.Elements(19).Dimensions = 1;
VMeasBus.Elements(22).Dimensions = 1;
VMeasBus.Elements(24).Dimensions = 1;
VMeasBus.Elements(28).Dimensions = 1;
VMeasBus.Elements(30).Dimensions = 1;
VMeasBus.Elements(32).Dimensions = 1;
VMeasBus.Elements(34).Dimensions = 1;
VMeasBus.Elements(35).Dimensions = 1;
VMeasBus.Elements(37).Dimensions = 1;
VMeasBus.Elements(39).Dimensions = 1;
VMeasBus.Elements(43).Dimensions = 2;
VMeasBus.Elements(44).Dimensions = 2;
VMeasBus.Elements(47).Dimensions = 1;
VMeasBus.Elements(50).Dimensions = 1;
VMeasBus.Elements(51).Dimensions = 1;
VMeasBus.Elements(52).Dimensions = 1;
VMeasBus.Elements(53).Dimensions = 1;
VMeasBus.Elements(56).Dimensions = 2;
VMeasBus.Elements(57).Dimensions = 1;
VMeasBus.Elements(58).Dimensions = 1;
VMeasBus.Elements(59).Dimensions = 1;
VMeasBus.Elements(60).Dimensions = 1;
VMeasBus.Elements(62).Dimensions = 1;
VMeasBus.Elements(64).Dimensions = 1;
VMeasBus.Elements(66).Dimensions = 1;
VMeasBus.Elements(69).Dimensions = 1;
VMeasBus.Elements(73).Dimensions = 1;
VMeasBus.Elements(82).Dimensions = 1;
VMeasBus.Elements(83).Dimensions = 1;
VMeasBus.Elements(84).Dimensions = 1;
VMeasBus.Elements(94).Dimensions = 1;
VMeasBus.Elements(95).Dimensions = 1;
VMeasBus.Elements(97).Dimensions = 1;
VMeasBus.Elements(98).Dimensions = 1;
VMeasBus.Elements(100).Dimensions = 1;
VMeasBus.Elements(101).Dimensions = 1;
VMeasBus.Elements(102).Dimensions = 1;
VMeasBus.Elements(112).Dimensions = 1;
VMeasBus.Elements(113).Dimensions = 1;
VMeasBus.Elements(116).Dimensions = 1;
VMeasBus.Elements(118).Dimensions = 1;
VMeasBus.Elements(119).Dimensions = 1;
VMeasBus.Elements(121).Dimensions = 1;
VMeasBus.Elements(123).Dimensions = 1;
VMeasBus.Elements(125).Dimensions = 1;
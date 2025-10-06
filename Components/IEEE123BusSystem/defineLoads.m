% This script creates the 'loadInputs' input data

% Copyright 2025 The MathWorks, Inc.

inputDemuxBlock = find_system("IEEE123BusSystem",'FindAll','on','LookUnderMasks','on','Name','input_demux');
tagPQ = get(inputDemuxBlock,'OutputSignalNames')';

loadInputs = [];
for signalIdx = 1:numel(tagPQ)

    [token1,token2] = strtok(tagPQ(signalIdx),'_');
    string1 = token1{:};
    string2 = token2{:}(end);
    variableName = [eval([string1,'_P',string2]) eval([string1,'_Q',string2])];
    loadInputs = [loadInputs variableName]; %#ok<*AGROW>
end
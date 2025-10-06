% This script creates the 'loadInputs' input data

% Copyright 2025 The MathWorks, Inc.

inputDemuxBlock = find_system("IEEE34BusSystem",'FindAll','on','LookUnderMasks','on','Name','input_demux');
tagPQ = get(inputDemuxBlock,'OutputSignalNames')';

loadInputs = [];
for signalIdx = 1:numel(tagPQ)

    idx = strfind(tagPQ(signalIdx), '_');

    if length(idx{:}) == 1 %#ok<*ISCL>
        % Only one underscore: use strtok
        [token1,token2] = strtok(tagPQ(signalIdx),'_');
        string1 = token1{:};
        string2 = token2{:}(end);
    else
        % Multiple underscores: split at the last underscore
        str = tagPQ{signalIdx};
        idxVec = idx{:};
        splitPos = idxVec(end);
        string1 = str(1:splitPos-1);
        string2 = str(end);
    end
    variableName = [eval([string1,'_P',string2]) eval([string1,'_Q',string2])];
    loadInputs = [loadInputs variableName]; %#ok<*AGROW>
end
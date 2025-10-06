function ThreePhaseNodes = excludeSpecifiedNodes(ThreePhaseNodes,NodeIdxToExclude)
% Exclude specified node numbers

% Copyright 2025 The MathWorks, Inc.

arguments
    ThreePhaseNodes 
    NodeIdxToExclude string
end

ThreePhaseNodes(NodeIdxToExclude) = [];
end
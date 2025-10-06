function [PValue,QValue] = calculatePQValues(nameValArgs)
% Calculate P and Q vector 

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.ThreePhaseNodes cell
    nameValArgs.SpotPVector double
end

QValue = mat2str(zeros(length(nameValArgs.ThreePhaseNodes)*3,1));

if isempty(nameValArgs.SpotPVector)
    PValue = mat2str(zeros(length(nameValArgs.ThreePhaseNodes)*3,1));
else
    PValue = mat2str(nameValArgs.SpotPVector);
end

end
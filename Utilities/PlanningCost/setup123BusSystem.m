function inputValues = setup123BusSystem(nameValArgs)
% Setup step value and input value constant block parameter  for IEEE 123
% network

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArgs.Ts (1,1) double
    nameValArgs.LoadInputs
end

tStep = nameValArgs.Ts:nameValArgs.Ts:100*nameValArgs.Ts;
inputValues = [tStep' nameValArgs.LoadInputs];

end
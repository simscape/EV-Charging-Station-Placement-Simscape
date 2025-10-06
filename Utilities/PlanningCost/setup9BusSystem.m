function inputValues = setup9BusSystem(nameValArg)
% Setup step value and input value constant block parameter  for IEEE 9 bus
% network

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArg.Ts (1,1) double
end

tStep = nameValArg.Ts:nameValArg.Ts:100*nameValArg.Ts;
inputValues = [tStep' ones(100*nameValArg.Ts,1)];

end
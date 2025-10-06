function stop = customPlotSurrogateOptimization(~,optimValues,state)
% Create a custom plot for surrogate optimization solver to display
% planning cost at each iteration

% Copyright 2025 The MathWorks, Inc.

stop = false; % Optimization stop flag
persistent flag initialValue

switch state
    case 'init'
        flag = 0;

    case 'iter'
        grid on
        xlabel("Iterations");
        ylabel("Normalized Cost");
        legend('Current Minimum Cost/Initial Cost', AutoUpdate="off")
        bestFval = optimValues.fval;
        currentIterValue = optimValues.currentFval;
        if isequal(flag,0)
            initialValue = bestFval;
            flag = 1;
        end
        % currentFval = optimValues.currentFval;
        if ~isnan(bestFval)
            bestValRatio = (bestFval/initialValue);
            currentValRatio = ((initialValue-currentIterValue)*100)/initialValue;
            if currentValRatio<0
            end
        else
            bestValRatio =0;
        end

        plot(optimValues.funccount,bestValRatio,'*',LineWidth=2,Color="#D95319");
        hold on
        title(strcat("Normalized Minimum Cost : ",num2str(bestValRatio)));

    case 'done'
        hold off;
        clear initialValue flag
end
warning('off','all')
end
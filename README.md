# EV Charging Station Placement with Simscape

[![View on MATLAB File Exchange](https://www.mathworks.com/matlabcentral/images/matlab-file-exchange.svg)](https://www.mathworks.com/matlabcentral/fileexchange/182219-ev-charging-station-placement-with-simscape)  
[![Open in MATLAB Online](https://www.mathworks.com/images/responsive/global/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?host=www.mathworks.com&repo=matlabcentral/fileexchange)

This project comprises of workflows which use **Simscape&trade;** libraries 
to model the **IEEE&reg;** 9-bus, 34-bus and 123-bus electrical power flow networks. 
Calculate the required charge points to satisfy the public charging demand for the 
chosen distribution network based on the EV vehicle flow and the power rating of the charge point.
Simulate the distribution network with the estimated charge points to compute 
the bus node voltages and branch currents. Estimate the total cost to install the 
calculated charge points and leverage **Global Optimization Toolbox** 
to determine the optimal placement of charging stations to minimize the total cost. 
Run the optimization workflow in parallel using **Parallel Computing Toolbox&trade;**

The subsequent workflows study the power quality impact of 
uncontrolled proliferation of EV charging stations in the distribution networks 
and show how smart charging stations involving bi-directional converters 
can improve the power quality of the distribution system.

**In this project, you will learn how to:**
## Estimate Cost of Installing EV Charging Stations
<table>
  <tr>
    <td class="image-column" width=300><img src="Overview/Images/NetworkSLD.jpg" alt="Estimate Cost"></td>
    <td class="image-column" width=300><img src="Overview/Images/NetworkLoadingTable.jpg" alt="Estimate Cost"></td>
    <td class="image-column" width=300><img src="Overview/Images/CostPieChart.jpg" alt="Estimate Cost"></td>
    <td class="text-column" width=275>Model a distribution network. Calculate the total number of public fast charging points to satisfy EV charge demand. Estimate the total cost to install the charge points in the distribution network.</td>
  </tr>
</table>

## Optimize EV Charging Station Placement to Reduce Costs
<table>
  <tr>
    <td class="image-column" width=300><img src="Overview/Images/CostAnimation.gif" alt="Optimize Cost"></td>
    <td class="image-column" width=300><img src="Overview/Images/PlacementAnimation.gif" alt="Optimize Cost"></td>
    <td class="image-column" width=300><img src="Overview/Images/NodeVComparison.jpg" alt="Optimize Cost"></td>
    <td class="text-column" width=275>Set the number of charge points at the nodes of the distribution network as the optimization variables, set their bounds and specify transportation constraints if necessary. Estimate the total cost after a specified number of iterations of optimization to find the minimum cost. Compare the node voltage profile for the optimum placement with the initial placement.</td>
  </tr>
</table>

## Setup
* Clone and add the repository to the MATLAB&reg; path.
* Open EVChargingStationPlacementWithSimscape.prj.
* In the toolstrip, use the project shortcut buttons to open the model and the workflows.
* This example requires MATLAB R2025a or later.

Copyright 2025 The MathWorks, Inc.
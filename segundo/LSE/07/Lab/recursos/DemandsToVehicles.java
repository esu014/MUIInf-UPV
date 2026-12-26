package demands;

import org.chocosolver.solver.Model;
import org.chocosolver.solver.Solution;
import org.chocosolver.solver.variables.BoolVar;
import org.chocosolver.solver.variables.IntVar;

public class DemandsToVehicles 
{
	public static void main(String[] args) 
	{
		int numDemands = 5;
		int[] demandWeights = {10, 20, 30, 14, 25};
		int[] demandVolumes = {1, 2, 2, 3, 1};
		
		int numVehicles = 3;
		int[] vehicleWeights = {30, 40, 30};
		int[] vehicleVolumes = {6, 5, 3};
		int[] vehicleCost = {1, 2, 2};
		
		Model model = new Model("Demands to vehicles");
		
		// matrix of binary variables
		BoolVar[][] demandsToVehicles = model.boolVarMatrix("demandInVehicle", numDemands, numVehicles);
			
		// constraint1: all demands are solved
		for (int demand = 0; demand < numDemands; ++demand)
			model.sum().post();
		
		// constraint2: capacity (weight and volume) and cost constraints
		BoolVar[] demands = new BoolVar[numDemands];
		
		BoolVar[] vehiclesToDemands = new BoolVar[numVehicles * numDemands];
		int[] allCosts = new int[numVehicles * numDemands];
		int index = 0;
		for (int vehicle = 0; vehicle < numVehicles; ++vehicle)
		{		
			// creating an array of all the demands for the current vehicle 
			for (int demand = 0; demand < numDemands; ++demand)
			{
				demands[demand] = demandsToVehicles[demand][vehicle];
				
				// updating the info to calculate the cost
				vehiclesToDemands[index] = demandsToVehicles[demand][vehicle];
				allCosts[index] = vehicleCost[vehicle];
				
				++index;
			}
			
			model.scalar().post();  // weight
			model.scalar().post();  // volume
		}
		
        // objective variable to minimise
        IntVar totalCost = model.intVar("TotalCost", dominio_minimo, dominio_maximo, true);  // true = var bounded; the highest cost is 10: 2 (highest cost per vehicle) * 5 (demands)
        model.scalar().post();             
	
		Solution solution = model.getSolver().findOptimalSolution(totalCost, false);  // false = minimize
		if (solution != null)
		{
			for (int demand = 0; demand < numDemands; ++demand)
			{
				for (int vehicle = 0; vehicle < numVehicles; ++vehicle)
					if (solution.getIntVal(demandsToVehicles[demand][vehicle]) == 1)
						System.out.println("Demand " + demand + " in vehicle " + vehicle);
			}
			System.out.println("Total cost " + solution.getIntVal(totalCost));
			
//			System.out.println(solution.toString());
		}
	}
}

//SOLUCIÓN
//Demand 0 in vehicle 0
//Demand 1 in vehicle 0
//Demand 2 in vehicle 2
//Demand 3 in vehicle 1
//Demand 4 in vehicle 1
//Total cost 8

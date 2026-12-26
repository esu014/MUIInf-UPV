import org.chocosolver.solver.Model;
import org.chocosolver.solver.Solution;
import org.chocosolver.solver.variables.BoolVar;
import org.chocosolver.solver.variables.IntVar;

public class FlightCrewAssignment {

    public static void main(String[] args) {

        // 1. Problem data
        int numVuelos = 11;
        int numSecuencias = 12;
        int numTripulaciones = 9; //6; //3;

        int[] costeSecuencia = {2, 3, 4, 6, 7, 5, 7, 8, 9, 9, 8, 9};

        int[][] vuelosSecuencia = {
            // S1 S2 S3 S4 S5 S6 S7 S8 S9 S10 S11 S12
            {   1, 0, 0, 1, 0, 0, 1, 0, 0,  1,  0,  0 }, // V1
            {   0, 1, 0, 0, 1, 0, 0, 1, 0,  0,  1,  0 }, // V2
            {   0, 0, 1, 0, 0, 1, 0, 0, 1,  0,  0,  1 }, // V3
            {   0, 0, 0, 1, 0, 0, 1, 0, 1,  1,  0,  1 }, // V4
            {   1, 0, 0, 0, 0, 1, 0, 0, 0,  1,  1,  0 }, // V5
            {   0, 0, 0, 1, 1, 0, 0, 0, 1,  0,  0,  0 }, // V6
            {   0, 0, 0, 0, 0, 0, 1, 1, 0,  1,  1,  1 }, // V7
            {   0, 1, 0, 1, 1, 0, 0, 0, 1,  0,  0,  0 }, // V8
            {   0, 0, 0, 0, 1, 0, 0, 1, 0,  0,  1,  0 }, // V9
            {   0, 0, 1, 0, 0, 0, 1, 1, 0,  0,  0,  1 }, // V10
            {   0, 0, 0, 0, 0, 1, 0, 0, 1,  1,  1,  1 }  // V11
        };
        
        // 2. Model
        Model model = new Model("Flight Crew Assignment");

        // 3. Decision variables
        BoolVar[] secuencias = model.boolVarArray(numSecuencias);

        // 4. Constraints
        model.sum(secuencias, "=", numTripulaciones).post(); // Constraint 1: exactly three crews 

        for (int i = 0; i < numVuelos; i++) {
            //model.scalar(secuencias, vuelosSecuencia[i], ">=", 1).post(); // Constraint 2: every flight must be covered
            //model.scalar(secuencias, vuelosSecuencia[i], ">=", 2).post();
            model.scalar(secuencias, vuelosSecuencia[i], ">=", 3).post();
        }

        // 5. Objective function
        int minCoste = getMinValue(costeSecuencia);
        int maxCoste = getMaxValue(costeSecuencia);

        int limiteMinimo = numTripulaciones * minCoste;
        int limiteMaximo = numTripulaciones * maxCoste;

        IntVar totalCost = model.intVar("TotalCost", limiteMinimo, limiteMaximo, true);

        model.scalar(secuencias, costeSecuencia, "=", totalCost).post();

        // 6. Solve
        Solution solution = model.getSolver().findOptimalSolution(totalCost, false);

        // 7. Results
        if (solution != null) {
            for (int i = 0; i < numSecuencias; i++) {
                if (solution.getIntVal(secuencias[i]) == 1) {
                    System.out.println("Sequence " + (i + 1));
                }
            }

            System.out.println("Total cost: " + solution.getIntVal(totalCost));
        } else {
            System.out.println("No solution found");
        }

    }

    public static int getMinValue(int[] a){
        int minValue = a[0];
        for (int i = 0; i < a.length; i++){
            if (a[i] < minValue) {
                minValue = a[i];
            }
        }
        return minValue;
    }

    public static int getMaxValue(int[] a){
        int maxValue = a[0];
        for (int i = 0; i < a.length; i++){
            if (a[i] > maxValue) {
                maxValue = a[i];
            }
        }
        return maxValue;
    }
}
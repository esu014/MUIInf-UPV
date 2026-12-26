import org.chocosolver.solver.Model;
import org.chocosolver.solver.Solution;
import org.chocosolver.solver.variables.BoolVar;
import org.chocosolver.solver.variables.IntVar;

public class FlightCrewAssignmentEj2 {

    public static void main(String[] args) {

        // 1. Problem data
        int numVuelos = 13;
        int numSecuencias = 13;
        int numTripulaciones = 4;

        int[] costeSecuencia = {2, 3, 4, 6, 7, 5, 7, 8, 9, 9, 8, 9, 2};
        int[] riesgoVuelo = {1, 2, 1, 3, 2, 4, 1, 1, 2, 2, 3, 3, 2};

        int[][] vuelosSecuencia = {
            // S1 S2 S3 S4 S5 S6 S7 S8 S9 S10 S11 S12 S13
            {   1, 0, 0, 1, 0, 0, 1, 0, 0,  1,  0,  0,  0 }, // V1
            {   0, 1, 0, 0, 1, 0, 0, 1, 0,  0,  1,  0,  0 }, // V2
            {   0, 0, 1, 0, 0, 1, 0, 0, 1,  0,  0,  1,  0 }, // V3
            {   0, 0, 0, 1, 0, 0, 1, 0, 1,  1,  0,  1,  0 }, // V4
            {   1, 0, 0, 0, 0, 1, 0, 0, 0,  1,  1,  0,  0 }, // V5
            {   0, 0, 0, 1, 1, 0, 0, 0, 1,  0,  0,  0,  0 }, // V6
            {   0, 0, 0, 0, 0, 0, 1, 1, 0,  1,  1,  1,  0 }, // V7
            {   0, 1, 0, 1, 1, 0, 0, 0, 1,  0,  0,  0,  0 }, // V8
            {   0, 0, 0, 0, 1, 0, 0, 1, 0,  0,  1,  0,  0 }, // V9
            {   0, 0, 1, 0, 0, 0, 1, 1, 0,  0,  0,  1,  0 }, // V10
            {   0, 0, 0, 0, 0, 1, 0, 0, 1,  1,  1,  1,  0 }, // V11
            {   0, 0, 0, 1, 1, 0, 0, 0, 1,  0,  0,  0,  0 }, // V12
            {   0, 0, 0, 1, 1, 0, 0, 0, 1,  0,  0,  0,  1 }  // V13
        };
        
        // 2. Model
        Model model = new Model("Flight Crew Assignment");

        // 3. Decision variables
        BoolVar[] secuencias = model.boolVarArray(numSecuencias);

        BoolVar[] cubierto = model.boolVarArray(numVuelos);
        IntVar riesgoTotal = model.intVar("RiesgoTotal", 15, 22);

        // 4. Constraints
        model.sum(secuencias, ">=", numTripulaciones).post();

        // S1 y S3 son incompatibles
        model.arithm(secuencias[0], "+", secuencias[2], "<=", 1).post();

        for (int i = 0; i < numVuelos; i++) {
            model.ifThenElse(model.scalar(secuencias, vuelosSecuencia[i], ">=", 1),
                    model.arithm(cubierto[i], "=", 1),
                    model.arithm(cubierto[i], "=", 0));
        }

        model.scalar(cubierto, riesgoVuelo, "=", riesgoTotal).post();

        // 5. Objective function
        int minCoste = getMinValue(costeSecuencia);
        int maxCoste = getMaxValue(costeSecuencia);

        int limiteMinimo = numTripulaciones * minCoste;
        int limiteMaximo = numSecuencias * maxCoste;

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

            for (int i = 0; i < numVuelos; i++) {
                if (solution.getIntVal(cubierto[i]) == 1) {
                    System.out.println("Covered flight " + (i + 1));
                }
            }
            System.out.println("Total risk: " + solution.getIntVal(riesgoTotal));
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

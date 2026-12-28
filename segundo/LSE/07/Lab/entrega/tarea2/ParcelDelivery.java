package tarea2;

import org.chocosolver.solver.Model;
import org.chocosolver.solver.Solution;
import org.chocosolver.solver.variables.IntVar;

public class ParcelDelivery {
    public static void main(String[] args) {
        // Minutos desde las 12:00
        int[] duracion = {30, 60, 30, 120, 60};
        int[] apertura1 = {-180, 0, 120, -180, 0};
        int[] cierre1 = {90, 150, 300, 300, 150};
        int[] apertura2 = {300, 270, 360, 390, 390};
        int[] cierre2 = {510, 390, 510, 510, 450};
        int viaje = 30;
        int limite = 480;

        Model model = new Model("Parcel delivery");
        IntVar[] inicio = model.intVarArray("Inicio", duracion.length, viaje, limite);
        IntVar regreso = model.intVar("Regreso", viaje, limite);

        for (int i = 0; i < inicio.length; i++) {
            // La entrega completa debe estar dentro de una franja
            model.arithm(inicio[i], ">=", apertura1[i]).post();
            model.or(model.arithm(inicio[i], "<=", cierre1[i] - duracion[i]),
                     model.arithm(inicio[i], ">=", apertura2[i])).post();
            model.arithm(inicio[i], "<=", cierre2[i] - duracion[i]).post();
            model.arithm(regreso, ">=", inicio[i], "+", duracion[i] + viaje).post();

            // Una sola furgoneta y 30 minutos entre clientes
            for (int j = 0; j < i; j++) {
                model.or(model.arithm(inicio[i], ">=", inicio[j], "+", duracion[j] + viaje),
                         model.arithm(inicio[j], ">=", inicio[i], "+", duracion[i] + viaje)).post();
            }
        }

        Solution solution = model.getSolver().findOptimalSolution(regreso, false);
        if (solution != null) {
            System.out.println("Salida 12:00");
            for (int minuto = viaje; minuto < limite; minuto++) {
                for (int i = 0; i < inicio.length; i++) {
                    if (solution.getIntVal(inicio[i]) == minuto) {
                        System.out.println("P" + (i + 1) + " " + hora(minuto)
                                + " - " + hora(minuto + duracion[i]));
                    }
                }
            }
            System.out.println("Regreso " + hora(solution.getIntVal(regreso)));
        } else {
            System.out.println("No solution found");
        }
    }

    public static String hora(int minutos) {
        int resto = minutos % 60;
        if (resto < 10) {
            return (12 + minutos / 60) + ":0" + resto;
        }
        return (12 + minutos / 60) + ":" + resto;
    }
}

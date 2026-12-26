# LSE — Tema 6 — Task 1: Port logistics

Se han usado los archivos PDDL originales de la práctica y LPG-td 1.4 para Linux.
La métrica es minimizar total-time (makespan). Los directorios contienen planes
y salidas reales del planificador, no resultados simulados.

## Resultados
| Contenedores | Duraciones con semillas 1–5 | Mediana | Mejor primera solución | Mejor incremental | Acciones en mejor plan |
|---|---|---:|---:|---:|---:|
| 4 | 78, 78, 78, 78, 78 | 78 | 78 | 45 | 6 |
| 5 | 209, 154, 143, 110, 99 | 143 | 99 | 88 | 10 |
| 8 | 188, 287, 254, 386, 276 | 276 | 188 | 155 | 18 |
| 17 | 918, 874, 830, 951, 863 | 874 | 830 | 456 | 54 |

Primera solución: cinco ejecuciones independientes con `-n 1`.
Incremental: semilla 1, `-n 5 -cputime 3`; se conservan todas las soluciones
encontradas dentro del límite de CPU. No se garantiza el óptimo global
en todos los problemas.

## Reproducción
Copiar el ejecutable oficial `lpg-td` en la carpeta padre `planner/`,
al lado de la carpeta `task1/`, o modificar la ruta en los comandos.
Desde task1:
```bash
../planner/lpg-td -o domain-containers.pddl -f prob_containers-4.pddl -n 1
../planner/lpg-td -o domain-containers.pddl -f prob_containers-4.pddl -n 5 -seed 1 -cputime 3
python3 validate.py
```
El script de validación comprueba cada plan guardado para el modelo original de
una única grúa y duraciones fijas, reproduciendo las acciones y verificando
sus restricciones, los tiempos y el objetivo final. Los encabezados de LPG
redondean los makespans a dos decimales, mientras que los tiempos de cada
acción incluyen pequeñas separaciones temporales.

## Contenido
- Archivos PDDL originales y primera ejecución para cada caso.
- experiments/: cinco ejecuciones con semilla fija para cada problema.
- improved/: ejecuciones con mejora incremental.
- results.csv: todas las soluciones verificadas.
- validate.py: comprobación independiente de las 36 soluciones.

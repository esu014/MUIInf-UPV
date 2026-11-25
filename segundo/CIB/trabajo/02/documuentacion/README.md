# Trabajo 2: Cifrado de la información

Proyecto LaTeX en castellano. La versión revisada ocupa **9 páginas**, incluidas las referencias. Recoge las pruebas reales y deja señaladas las operaciones de entrega todavía pendientes.

## Compilar con el botón de VS Code

1. Abre **esta carpeta completa** con Archivo → Abrir carpeta. No abras solo `main.tex` desde otra carpeta: la configuración está en `.vscode/settings.json`.
2. Utiliza la extensión **LaTeX Workshop**, de James Yu (`James-Yu.latex-workshop`).
3. Abre `main.tex` y pulsa el botón de **compilar proyecto LaTeX** de la extensión (triángulo/play). También sirve `Ctrl+Alt+B`.
4. La receta incluida ejecuta latexmk con pdfLaTeX y genera `build/memoria-cifrado.pdf`.
5. Abre el PDF con el botón de vista previa de LaTeX Workshop o `Ctrl+Alt+V`.

El botón genérico de Code Runner no es el botón de compilación de LaTeX Workshop. No se necesita shell-escape ni ejecutar código externo desde LaTeX. La compilación de este proyecto se ha probado con latexmk y pdfLaTeX.

Si en otro ordenador no están instalados los programas o paquetes necesarios, en Ubuntu:

```bash
sudo apt install latexmk texlive-latex-recommended texlive-latex-extra texlive-lang-spanish lmodern
```

Compilación alternativa desde la terminal de esta carpeta:

```bash
latexmk -pdf -jobname=memoria-cifrado -outdir=build main.tex
```

La copia `memoria-cifrado.pdf` de la raíz corresponde a la revisión entregada con el proyecto. Al editar, el PDF actualizado se genera en **build**; no sobrescribe automáticamente la copia de la raíz.

## Archivos

- `main.tex`: memoria editable; referencias incluidas con `thebibliography`, sin BibTeX externo.
- `figuras/`: cinco capturas originales recuperadas, con nombres portables y sin espacios.
- `.vscode/settings.json`: receta de compilación para el botón de VS Code.
- `memoria-cifrado.pdf`: revisión compilada, 9 páginas.

Las imágenes recuperadas son: opciones de cifrado, resumen de instalación, desbloqueo de LUKS, confirmación de publicación de la clave y descifrado en el equipo de Pablo. Las otras salidas facilitadas en el chat se transcriben como texto; no se han fabricado capturas de terminal.

## Antes de entregar

- Leer y revisar la redacción para poder explicar todas las decisiones. Es un borrador completo basado en las prácticas, no un justificante de entrega realizada.
- Contrastar la huella de la clave seleccionada del profesor con él o con una fuente suya. La búsqueda en el servidor no basta por sí sola.
- Si se completa la comparación independiente de huellas con Pablo, actualizar esa limitación en el texto conforme a lo que se haga realmente.
- Guardar el respaldo privado fuera de la VM en un soporte protegido y comprobar su recuperación. El proyecto no contiene claves privadas ni certificados de revocación.
- Compilar tras los cambios y confirmar que el PDF final tiene como máximo 10 páginas. Los saltos de página son explícitos para mantener la estructura; ampliar mucho una sección puede crear páginas extra.
- Copiar el PDF final desde `build/memoria-cifrado.pdf` a la VM, firmar y cifrar según la sección 8, y comprobar firma, descifrado y SHA-256. No volver a compilar un PDF diferente tras cifrarlo sin repetir el cifrado.
- Subir el PDF sin cifrar a Poliformat y enviar el archivo cifrado por correo al profesor. Esas dos acciones aún no se han hecho.
- Si se actualiza la memoria con los resultados de la entrega, recompilar y regenerar el archivo cifrado del PDF definitivo.

## Fuentes

Las referencias técnicas están incluidas en la memoria y proceden de GnuPG, age/C2SP, keys.openpgp.org y documentación oficial de Ubuntu/cryptsetup. Para el botón de compilación: https://github.com/James-Yu/LaTeX-Workshop/wiki/Compile


## Revisión de las condiciones de la memoria

La revisión conserva los resultados comprobados y modifica la organización y el registro de escritura:

- Conceptos básicos: la introducción distingue confidencialidad, integridad, autenticidad y modelos de claves. Cada herramienta desarrolla esos conceptos en su caso de uso.
- Coherencia: todos los usos de GnuPG se reúnen en la sección 2, desde el cifrado personal hasta las claves y el intercambio. age y LUKS tienen bloques propios.
- Comparación: se explican ventajas, costes de uso, incompatibilidad de formatos y límites de las medidas. El tamaño de una muestra pequeña no se usa para ordenar la seguridad.
- Orientación argumentativa: los comandos se limitan a operaciones representativas, acompañadas de propósito, resultado e interpretación; el texto no es un manual de ejecución.
- Redacción: tercera persona y construcciones impersonales, sin narración autobiográfica, variando los sujetos y la estructura de los párrafos.
- Evidencias: se mantienen capturas y valores reales. El contraste de la clave del profesor, el respaldo externo y la entrega final continúan pendientes y no se presentan como hechos.

La primera persona no supone por sí misma menor rigor académico; se ha sustituido para ajustarse al registro solicitado. La valoración de coherencia y profundidad es editorial y no garantiza una calificación concreta.

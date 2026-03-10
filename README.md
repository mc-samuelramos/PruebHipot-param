Este es un proyecto escolar, para que los alumnos aprendan a utilizar github, y además tengan acceso a los programas R del curso de Estadística Inferencial.

Se incluyen 3 scripts en CRAN R que efectúan pruebas de hipótesis z

Pr_Z_Bilat.R corre una prueba de hipótesis de dos colas, para probar si la media poblacional es igual o diferente de un valor dado, estimando un valor z a partir del promedio muestral y el tamaño de muestra, con el promedio y desviación estándar poblacional.

Pr_Z_Der corre una prueba de hipótesis de cola derecha, para probar si la media poblacional es mayor a un valor dado, estimando un valor z a partir del promedio muestral y el tamaño de muestra, con el promedio y desviación estándar poblacional.

Pr_Z_Izq corre una prueba de hipótesis de cola derecha, para probar si la media poblacional es menor a un valor dado, estimando un valor z a partir del promedio muestral y el tamaño de muestra, con el promedio y desviación estándar poblacional.

Ya que están en formato script, es necesario modificar los valores de mu, sigma, x barra, n y alfa desde adentro del programa.

Como resultado arroja el valor critico de z, el valor z de la media de la muestra, y los compara, y compara el valor de probabilidad de z con el valor de probabilidad de z critico. También produce una gráfica de la distribución normal, la probabilidad como area bajo la curva normal y el valor z calculado.

Posteriormente se convertirán a formato de función de R, para que los parámetros se introduzcan en paréntesis deswpués del nombre de la función.

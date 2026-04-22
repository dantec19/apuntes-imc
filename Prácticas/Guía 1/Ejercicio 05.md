# Ejercicio 05

## Consigna

En un estudio experimental de dinámica poblacional de crustáceos (Daphnia Magna) de 1963 los autores encontraron que sus mediciones no coincidían con las predicciones del modelo logístico. Usando la variable $M$ como un indicador del tamaño poblacional, propusieron el modelo

$$
\dot M=rM\left(\frac{K-M}{K+aM}\right),
$$

donde $r$, $K$ y $a$ son constantes positivas.

Hallar los puntos de equilibrio y determinar su estabilidad.

## Idea

Es una ecuación autónoma en una variable. La forma más clara de estudiarla es:

1. encontrar los ceros de la función del lado derecho;
2. hacer un análisis de signos;
3. si queremos, confirmar con la derivada.

## Resolución

Definimos

$$
f(M)=rM\left(\frac{K-M}{K+aM}\right),
$$

con

$$
r>0,\qquad K>0,\qquad a>0.
$$

## Paso 1: puntos de equilibrio

Los equilibrios satisfacen

$$
f(M)=0.
$$

Como

$$
f(M)=rM\left(\frac{K-M}{K+aM}\right),
$$

los ceros aparecen cuando el numerador vale cero:

$$
M=0
\qquad \text{o} \qquad
K-M=0.
$$

Por lo tanto, los puntos de equilibrio son

$$
M_1=0,
\qquad
M_2=K.
$$

Observación: la ecuación no está definida en

$$
M=-\frac{K}{a},
$$

pero esa singularidad queda fuera del régimen biológico $M\ge 0$.

## Paso 2: análisis de signos

En el dominio físico $M\ge 0$ se tiene siempre

$$
r>0,
\qquad
K+aM>0.
$$

Entonces el signo de $\dot M$ queda determinado por

$$
M(K-M).
$$

### Si $0<M<K$

Se tiene

$$
M>0,
\qquad
K-M>0,
$$

luego

$$
\dot M>0.
$$

Las soluciones crecen.

### Si $M>K$

Se tiene

$$
M>0,
\qquad
K-M<0,
$$

luego

$$
\dot M<0.
$$

Las soluciones decrecen.

## Conclusión sobre la estabilidad

De este diagrama de signos se deduce que:

- cerca de $M=0$, las trayectorias positivas se alejan de $0$, así que $M=0$ es inestable;
- cerca de $M=K$, las trayectorias a izquierda y derecha apuntan hacia $K$, así que $M=K$ es asintóticamente estable.

## Verificación con la derivada

Si queremos confirmar con el criterio unidimensional de [[03. Órbitas, puntos de equilibrio y estabilidad|Órbitas, puntos de equilibrio y estabilidad]]:

- $f'(0)=r>0$, así que $M=0$ es inestable;
- $f'(K)=-\dfrac{r}{1+a}<0$, así que $M=K$ es asintóticamente estable.

## Respuesta final

Los puntos de equilibrio del sistema son

$$
M=0
\qquad \text{y} \qquad
M=K.
$$

Su estabilidad es:

- $M=0$: inestable;
- $M=K$: asintóticamente estable.

En particular, toda solución con masa inicial positiva tiende a $K$.

# Ejercicio 09

## Consigna

Una población dependiente de la edad puede ser modelada por el sistema

$$
\dot p=\beta+p(a-bp),
\qquad
\dot\beta=\beta\bigl(c+(a-bp)\bigr),
$$

donde $p$ es la población, $\beta$ es la tasa de nacimientos y $a$, $b$, $c$ son constantes positivas.

Hallar los puntos críticos del sistema y determinar el comportamiento asintótico de las soluciones.

## Idea

Como es un sistema plano, conviene hacer dos cosas:

1. usar [[03. Nulclinas y estudio gráfico en dimensión dos|Nulclinas y estudio gráfico en dimensión dos]] para hallar y entender los puntos críticos;
2. después introducir la variable

$$
z=\frac{\beta}{p},
$$

porque ahí aparece una ecuación logística muy simple que permite describir el comportamiento asintótico sin adivinar.

## Paso 0: región biológicamente relevante

Como $p$ es una población y $\beta$ una tasa de nacimientos, el régimen físico es

$$
p\ge 0,\qquad \beta\ge 0.
$$

Además, esa región es invariante hacia adelante:

- si $\beta=0$, entonces

$$
\dot\beta=0,
$$

así que el eje $\beta=0$ es invariante;

- si $p=0$ y $\beta>0$, entonces

$$
\dot p=\beta>0,
$$

de modo que la trayectoria entra al semiplano $p>0$.

Entonces tiene sentido estudiar el sistema en el primer cuadrante.

## Paso 1: nulclinas y puntos críticos

### Nulclina de $\dot p$

La ecuación

$$
\dot p=0
$$

equivale a

$$
\beta+p(a-bp)=0,
$$

o sea

$$
\beta=p(bp-a).
$$

Es una parábola que pasa por

$$
(0,0)
\qquad \text{y} \qquad
\left(\frac{a}{b},0\right).
$$

### Nulclina de $\dot\beta$

La ecuación

$$
\dot\beta=0
$$

equivale a

$$
\beta\bigl(c+a-bp\bigr)=0.
$$

Por lo tanto hay dos ramas:

$$
\beta=0
\qquad \text{y} \qquad
p=\frac{a+c}{b}.
$$

### Intersección de nulclinas

Los puntos críticos son las intersecciones de esas curvas.

#### Sobre la rama $\beta=0$

La ecuación de la nulclina de $\dot p$ queda

$$
p(a-bp)=0,
$$

luego aparecen

$$
(0,0)
\qquad \text{y} \qquad
\left(\frac{a}{b},0\right).
$$

#### Sobre la recta $p=\dfrac{a+c}{b}$

Sustituyendo en la nulclina de $\dot p$:

$$
\beta+p(a-bp)=0.
$$

Como

$$
a-bp=a-(a+c)=-c,
$$

queda

$$
\beta-pc=0
\quad\Longrightarrow\quad
\beta=cp.
$$

Entonces el tercer equilibrio es

$$
\left(\frac{a+c}{b},\frac{c(a+c)}{b}\right).
$$

## Conclusión: puntos críticos

Los puntos críticos son

$$
E_0=(0,0),
\qquad
E_1=\left(\frac{a}{b},0\right),
\qquad
E_2=\left(\frac{a+c}{b},\frac{c(a+c)}{b}\right).
$$

## Paso 2: clasificación local

El jacobiano del sistema es

$$
J(p,\beta)=
\begin{pmatrix}
a-2bp & 1\\
-b\beta & a+c-bp
\end{pmatrix}.
$$

### Punto $E_0=(0,0)$

Se obtiene

$$
J(E_0)=
\begin{pmatrix}
a & 1\\
0 & a+c
\end{pmatrix}.
$$

Los autovalores son

$$
\lambda_1=a,
\qquad
\lambda_2=a+c.
$$

Como ambos son positivos, $E_0$ es un **nodo inestable**.

### Punto $E_1=\left(\dfrac{a}{b},0\right)$

Se obtiene

$$
J(E_1)=
\begin{pmatrix}
-a & 1\\
0 & c
\end{pmatrix}.
$$

Los autovalores son

$$
\lambda_1=-a,
\qquad
\lambda_2=c.
$$

Tienen signos opuestos, así que $E_1$ es una **silla**.

### Punto $E_2=\left(\dfrac{a+c}{b},\dfrac{c(a+c)}{b}\right)$

Se obtiene

$$
J(E_2)=
\begin{pmatrix}
-(a+2c) & 1\\
-c(a+c) & 0
\end{pmatrix}.
$$

Su polinomio característico es

$$
\lambda^2+(a+2c)\lambda+c(a+c)=0.
$$

El discriminante es

$$
(a+2c)^2-4c(a+c)=a^2,
$$

así que los autovalores son

$$
\lambda_1=-c,
\qquad
\lambda_2=-(a+c).
$$

Ambos son negativos, luego $E_2$ es un **nodo asintóticamente estable**.

Como los tres equilibrios son hiperbólicos, vale [[03. Teorema de Hartman–Grobman|Teorema de Hartman–Grobman]] y esta clasificación local describe correctamente el retrato cualitativo cerca de cada uno.

## Paso 3: signos del campo en el primer cuadrante

Esta parte ayuda a visualizar el retrato de fase.

### Signo de $\dot\beta$

Como

$$
\dot\beta=\beta(c+a-bp),
$$

en la región $\beta>0$ se tiene:

- si

$$
p<\frac{a+c}{b},
$$

entonces $\dot\beta>0$;

- si

$$
p>\frac{a+c}{b},
$$

entonces $\dot\beta<0$.

O sea: a la izquierda de la recta vertical $p=\dfrac{a+c}{b}$, las flechas suben; a la derecha, bajan.

### Signo de $\dot p$

Como

$$
\dot p=\beta+p(a-bp),
$$

la nulclina es

$$
\beta=p(bp-a).
$$

Entonces:

- por encima de esa curva, $\dot p>0$ y las flechas van hacia la derecha;
- por debajo de esa curva, $\dot p<0$ y las flechas van hacia la izquierda.

En particular, si

$$
0\le p<\frac{a}{b},
$$

entonces $p(a-bp)>0$, así que para todo $\beta\ge0$ vale

$$
\dot p>0.
$$

Eso ya sugiere que las trayectorias positivas son empujadas hacia la zona donde está el equilibrio $E_2$.

## Paso 4: comportamiento asintótico

La forma más limpia de estudiar el largo plazo es introducir, para $p>0$,

$$
z=\frac{\beta}{p}.
$$

Esto tiene sentido biológico: $z$ mide la tasa de nacimientos por individuo.

### Ecuación para $z$

Derivamos:

$$
\dot z
=\frac{\dot\beta\,p-\beta\,\dot p}{p^2}.
$$

Sustituyendo el sistema:

$$
\dot z
=\frac{\beta(c+a-bp)p-\beta\bigl(\beta+p(a-bp)\bigr)}{p^2}.
$$

Agrupando:

$$
\dot z
=\frac{\beta(cp-\beta)}{p^2}.
$$

Como $\beta=zp$, queda

$$
\dot z=z(c-z).
$$

Esta es una ecuación logística con equilibrios

$$
z=0
\qquad \text{y} \qquad
z=c.
$$

Por lo tanto:

- si $z(0)=0$, entonces $z(t)\equiv0$;
- si $z(0)>0$, entonces

$$
z(t)\longrightarrow c.
$$

### Reescribir la ecuación de $p$

Como $\beta=zp$, la ecuación para $p$ queda

$$
\dot p=p(z+a-bp).
$$

Entonces el comportamiento de $p$ depende de hacia dónde va $z$.

### Caso 1: $\beta(0)=0$

En ese caso el eje $\beta=0$ es invariante, así que

$$
\beta(t)\equiv 0.
$$

La ecuación de $p$ se reduce a

$$
\dot p=p(a-bp),
$$

que es la logística usual.

Entonces:

- si $p(0)=0$, la solución queda en $(0,0)$;
- si $p(0)>0$, entonces

$$
p(t)\longrightarrow \frac{a}{b},
$$

es decir, la trayectoria tiende al equilibrio silla $E_1$ a lo largo del eje $\beta=0$.

### Caso 2: $\beta(0)>0$ y $p(0)>0$

Ahora

$$
z(0)=\frac{\beta(0)}{p(0)}>0,
$$

y por lo tanto

$$
z(t)\longrightarrow c.
$$

En consecuencia, para tiempos grandes la ecuación de $p$ se parece a

$$
\dot p=p(a+c-bp),
$$

cuyo equilibrio estable es

$$
\frac{a+c}{b}.
$$

Más precisamente, por comparación con ecuaciones logísticas se obtiene

$$
p(t)\longrightarrow \frac{a+c}{b}.
$$

Como además $\beta=zp$ y $z(t)\to c$, resulta

$$
\beta(t)\longrightarrow c\cdot \frac{a+c}{b}
=\frac{c(a+c)}{b}.
$$

O sea: toda trayectoria con

$$
p(0)>0,\qquad \beta(0)>0
$$

converge al equilibrio

$$
E_2=\left(\frac{a+c}{b},\frac{c(a+c)}{b}\right).
$$

### Caso 3: $p(0)=0$ y $\beta(0)>0$

En este caso

$$
\dot p(0)=\beta(0)>0,
$$

así que inmediatamente la solución entra en la región $p>0$, $\beta>0$.

Por lo tanto, desde cualquier tiempo positivo en adelante vale el análisis anterior, y también se concluye que

$$
(p(t),\beta(t))
\longrightarrow
\left(\frac{a+c}{b},\frac{c(a+c)}{b}\right).
$$

## Respuesta final

Los puntos críticos del sistema son

$$
(0,0),\qquad
\left(\frac{a}{b},0\right),\qquad
\left(\frac{a+c}{b},\frac{c(a+c)}{b}\right).
$$

Su clasificación es:

- $(0,0)$: nodo inestable;
- $\left(\dfrac{a}{b},0\right)$: silla;
- $\left(\dfrac{a+c}{b},\dfrac{c(a+c)}{b}\right)$: nodo asintóticamente estable.

En la región biológicamente relevante $p\ge0$, $\beta\ge0$:

- si la solución arranca con $\beta(0)=0$ y $p(0)>0$, entonces permanece sobre el eje $\beta=0$ y

$$
p(t)\to \frac{a}{b};
$$

- si arranca con $\beta(0)>0$, entonces

$$
(p(t),\beta(t))
\to
\left(\frac{a+c}{b},\frac{c(a+c)}{b}\right).
$$

En particular, el equilibrio de coexistencia

$$
\left(\frac{a+c}{b},\frac{c(a+c)}{b}\right)
$$

describe el comportamiento asintótico genérico del modelo.

## Imagen sugerida

- Plano $(p,\beta)$ con las dos nulclinas, el nodo estable de coexistencia, la silla sobre el eje $\beta=0$ y flechas de signo por regiones.

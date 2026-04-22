# Ejercicio 07

## Consigna

Un oscilador mecánico simple puede ser modelado usando la siguiente ecuación diferencial de segundo orden

$$
\ddot x+\mu\dot x+25x=0,
$$

donde $x$ mide el desplazamiento del equilibrio.

1. Reescribir la ecuación como un sistema lineal de primer orden.
2. Esbozar un diagrama de fases para los valores $\mu=-8$, $\mu=8$ y $\mu=26$.
3. Describir el comportamiento dinámico en cada caso asumiendo que

$$
x(0)=1,
\qquad
\dot x(0)=0.
$$

Graficar las soluciones en el plano $tx$.

## Idea

Es un caso del [[03. Resorte con fricción|Resorte con fricción]]. Primero lo pasamos a un sistema de primer orden, y después clasificamos el equilibrio usando la matriz del sistema y sus autovalores, como en [[02. Sistemas lineales en dimensión dos|Sistemas lineales en dimensión dos]].

## Paso 1: sistema lineal de primer orden

Definimos la velocidad

$$
y=\dot x.
$$

Entonces

$$
\begin{cases}
\dot x=y,\\
\dot y=-25x-\mu y.
\end{cases}
$$

En forma matricial,

$$
\begin{pmatrix}
\dot x\\
\dot y
\end{pmatrix}
=
A_\mu
\begin{pmatrix}
x\\
y
\end{pmatrix},
\qquad
A_\mu=
\begin{pmatrix}
0 & 1\\
-25 & -\mu
\end{pmatrix}.
$$

El único equilibrio es

$$
(x,y)=(0,0).
$$

El polinomio característico es

$$
p_\mu(\lambda)=\lambda^2+\mu\lambda+25.
$$

Además,

$$
\operatorname{tr}(A_\mu)=-\mu,
\qquad
\det(A_\mu)=25.
$$

Como $\det(A_\mu)>0$, el origen nunca es una silla. Todo depende del discriminante

$$
\Delta=\mu^2-100.
$$

## Caso 1: $\mu=-8$

### Clasificación

El polinomio es

$$
\lambda^2-8\lambda+25=0,
$$

y sus raíces son

$$
\lambda=4\pm 3i.
$$

Como la parte real es positiva, el origen es un **foco inestable**.

### Diagrama de fases

Las trayectorias espiralan alejándose del origen.

Con el dato inicial

$$
(x(0),y(0))=(1,0),
$$

se tiene

$$
(\dot x(0),\dot y(0))=(0,-25),
$$

así que la órbita arranca verticalmente hacia abajo. El giro es horario.

### Solución para $x(0)=1$, $\dot x(0)=0$

La solución general es

$$
x(t)=e^{4t}\bigl(C_1\cos(3t)+C_2\sin(3t)\bigr).
$$

Imponiendo las condiciones iniciales:

$$
C_1=1,
\qquad
C_2=-\frac43.
$$

Entonces

$$
x(t)=e^{4t}\left(\cos(3t)-\frac43\sin(3t)\right).
$$

### Comportamiento en el plano $tx$

La solución oscila, cambia de signo infinitas veces y su amplitud crece como $e^{4t}$. El sistema se aleja cada vez más del equilibrio.

## Caso 2: $\mu=8$

### Clasificación

El polinomio es

$$
\lambda^2+8\lambda+25=0,
$$

y las raíces son

$$
\lambda=-4\pm 3i.
$$

Como la parte real es negativa, el origen es un **foco estable**.

### Diagrama de fases

Las trayectorias espiralan hacia el origen. Con el mismo dato inicial, la órbita vuelve a arrancar hacia abajo y el giro sigue siendo horario.

### Solución para $x(0)=1$, $\dot x(0)=0$

La solución general es

$$
x(t)=e^{-4t}\bigl(C_1\cos(3t)+C_2\sin(3t)\bigr).
$$

Imponiendo las condiciones iniciales:

$$
C_1=1,
\qquad
C_2=\frac43.
$$

Por lo tanto,

$$
x(t)=e^{-4t}\left(\cos(3t)+\frac43\sin(3t)\right).
$$

### Comportamiento en el plano $tx$

La solución sigue oscilando, pero ahora la amplitud decrece exponencialmente. El sistema se amortigua y converge al equilibrio.

## Caso 3: $\mu=26$

### Clasificación

El polinomio es

$$
\lambda^2+26\lambda+25=0,
$$

y sus raíces son

$$
\lambda_1=-1,
\qquad
\lambda_2=-25.
$$

Ambas son reales y negativas, así que el origen es un **nodo estable**.

### Diagrama de fases

Las trayectorias ya no espiralan: entran al origen de manera monótona, siguiendo direcciones determinadas por los autovectores.

Con el dato inicial $(1,0)$, la órbita arranca otra vez hacia abajo porque

$$
(\dot x(0),\dot y(0))=(0,-25).
$$

### Solución para $x(0)=1$, $\dot x(0)=0$

La solución general es

$$
x(t)=C_1e^{-t}+C_2e^{-25t}.
$$

Imponiendo las condiciones iniciales:

$$
C_1+C_2=1,
$$

$$
-C_1-25C_2=0.
$$

De aquí se obtiene

$$
C_1=\frac{25}{24},
\qquad
C_2=-\frac{1}{24}.
$$

Entonces

$$
x(t)=\frac{25}{24}e^{-t}-\frac{1}{24}e^{-25t}.
$$

### Comportamiento en el plano $tx$

La solución no oscila. Parte desde $x(0)=1$, decrece de forma monótona y converge a $0$. Físicamente, el amortiguamiento es suficientemente fuerte como para impedir oscilaciones.

## Resumen final

- Para $\mu=-8$: foco inestable, oscilación con amplitud creciente.
- Para $\mu=8$: foco estable, oscilación amortiguada.
- Para $\mu=26$: nodo estable, retorno monótono al equilibrio.

En todos los casos, la ecuación equivalente de primer orden es

$$
\begin{cases}
\dot x=y,\\
\dot y=-25x-\mu y.
\end{cases}
$$

# Ejercicio 08

## Consigna

Un circuito eléctrico no lineal capacitor-resistor, puede ser modelado usando la ecuación diferencial

$$
\dot x=y,
\qquad
\dot y=-x+x^3-(a_0+x)y,
$$

donde $a_0$ es una constante no nula y $x(t)$ representa la corriente del circuito a tiempo $t$.

Esbozar el diagrama de fases cuando $a_0>0$ y cuando $a_0<0$. Dar una interpretación física de los resultados.

## Idea

El sistema ya está escrito como un sistema plano de primer orden, así que el plan es:

1. hallar los puntos críticos;
2. linealizar y clasificarlos;
3. usar una función de energía para entender el retrato global.

La parte local se apoya en [[03. Teorema de Hartman–Grobman|Teorema de Hartman–Grobman]] y la pérdida de estabilidad del origen al cruzar $a_0=0$ conecta con [[06. Bifurcación de Hopf|Bifurcación de Hopf]].

## Paso 1: puntos críticos

Un punto crítico satisface

$$
\dot x=0,
\qquad
\dot y=0.
$$

De $\dot x=y=0$ obtenemos $y=0$. Reemplazando en la segunda ecuación:

$$
-x+x^3=0
\quad\Longrightarrow\quad
x(x^2-1)=0.
$$

Por lo tanto, los puntos críticos son

$$
(-1,0),\qquad (0,0),\qquad (1,0).
$$

## Paso 2: linealización

El jacobiano es

$$
J(x,y)=
\begin{pmatrix}
0 & 1\\
-1+3x^2-y & -(a_0+x)
\end{pmatrix}.
$$

En los puntos críticos, como $y=0$, queda

$$
J(x_*,0)=
\begin{pmatrix}
0 & 1\\
-1+3x_*^2 & -(a_0+x_*)
\end{pmatrix}.
$$

### Origen $(0,0)$

La matriz linealizada es

$$
J(0,0)=
\begin{pmatrix}
0 & 1\\
-1 & -a_0
\end{pmatrix},
$$

y el polinomio característico es

$$
\lambda^2+a_0\lambda+1=0.
$$

Entonces:

- si $a_0>0$, las partes reales de los autovalores son negativas, luego $(0,0)$ es estable;
- si $a_0<0$, las partes reales son positivas, luego $(0,0)$ es inestable.

Más finamente:

- si $0<a_0<2$, el origen es un foco estable;
- si $a_0>2$, el origen es un nodo estable;
- si $-2<a_0<0$, el origen es un foco inestable;
- si $a_0<-2$, el origen es un nodo inestable.

### Puntos $(\pm1,0)$

En $x_*=1$:

$$
J(1,0)=
\begin{pmatrix}
0 & 1\\
2 & -(a_0+1)
\end{pmatrix},
$$

y el polinomio característico es

$$
\lambda^2+(a_0+1)\lambda-2=0.
$$

En $x_*=-1$:

$$
J(-1,0)=
\begin{pmatrix}
0 & 1\\
2 & -(a_0-1)
\end{pmatrix},
$$

y el polinomio característico es

$$
\lambda^2+(a_0-1)\lambda-2=0.
$$

En ambos casos el determinante es $-2<0$, así que

$$
(-1,0)\text{ y }(1,0)
$$

son siempre **puntos silla**, independientemente del signo de $a_0$.

## Paso 3: una función de energía

Esta es la parte más conceptual del ejercicio.

Acá la palabra **energía** no significa necesariamente "energía eléctrica real medida en joules". En este contexto conviene pensarla así:

- buscamos una función escalar $E(x,y)$;
- esa función le asigna un número a cada punto del plano de fases;
- si logramos que $\dot E$ tenga signo claro, entonces sabemos si las trayectorias van hacia zonas de menor o mayor valor de $E$.

Es decir, la energía sirve como una especie de "altura" sobre el plano: si a lo largo de una órbita esa altura baja, la trayectoria está descendiendo; si sube, está siendo empujada hacia afuera.

Esto es exactamente la idea de [[01. Sistemas conservativos y energía|Sistemas conservativos y energía]], y en este ejercicio aparece con un término extra de amortiguamiento.

### 3.1. Reescribir el sistema como una ecuación de segundo orden

Como

$$
\dot x=y,
$$

entonces

$$
\ddot x=\dot y.
$$

Usando la segunda ecuación del sistema:

$$
\ddot x=-x+x^3-(a_0+x)\dot x.
$$

Llevando todo al mismo lado:

$$
\ddot x+(a_0+x)\dot x+x-x^3=0.
$$

Ahora aparece la estructura típica

$$
\ddot x+\text{(amortiguamiento)}+\text{(fuerza de restitución)}=0.
$$

El término

$$
x-x^3
$$

juega el papel de fuerza restauradora, mientras que

$$
(a_0+x)\dot x
$$

juega el papel de amortiguamiento, pero con coeficiente variable.

### 3.2. Cómo se adivina la energía

En sistemas de segundo orden del tipo

$$
\ddot x+U'(x)=0,
$$

la energía natural es

$$
E=\frac12 \dot x^2+U(x).
$$

La razón es:

- $\frac12\dot x^2$ mide la parte cinética;
- $U(x)$ mide la parte potencial.

En nuestro caso el término que acompaña a $x$ en la ecuación es

$$
U'(x)=x-x^3.
$$

Entonces buscamos una función $U$ cuya derivada sea esa:

$$
U(x)=\int (x-x^3)\,dx
=\frac12 x^2-\frac14 x^4.
$$

Como en el plano de fases usamos $y=\dot x$, la energía candidata queda

$$
E(x,y)=\frac12 y^2+U(x)
=\frac12 y^2+\frac12 x^2-\frac14 x^4.
$$

Esta elección no salió de la nada: está construida para que, al derivarla, aparezca justo la ecuación del sistema.

### 3.3. Qué representa esta energía

Podés pensar a $E$ como una cantidad auxiliar que combina:

- qué tan rápido se mueve la solución: eso lo mide $\frac12 y^2$;
- en qué posición está: eso lo mide $\frac12 x^2-\frac14 x^4$.

No hace falta interpretarla como energía física exacta del circuito para que sea útil. Lo importante es que:

- si $E$ baja, el sistema pierde "intensidad";
- si $E$ sube, el sistema gana "intensidad".

En el plano de fases, las curvas

$$
E(x,y)=c
$$

son curvas de nivel. Si $\dot E<0$, las trayectorias cruzan esas curvas y pasan a niveles menores. Si $\dot E>0$, pasan a niveles mayores.

### 3.4. Derivar la energía a lo largo de una trayectoria

Derivamos usando regla de la cadena:

$$
\dot E
=\frac{d}{dt}\left(\frac12 y^2+\frac12 x^2-\frac14 x^4\right)
=y\dot y+(x-x^3)\dot x.
$$

Ahora reemplazamos las ecuaciones del sistema:

$$
\dot x=y,
\qquad
\dot y=-x+x^3-(a_0+x)y.
$$

Entonces

$$
\dot E
=y\bigl(-x+x^3-(a_0+x)y\bigr)+(x-x^3)y.
$$

Los términos

$$
y(-x+x^3)
\quad\text{y}\quad
(x-x^3)y
$$

se cancelan, y queda

$$
\dot E=-(a_0+x)y^2.
$$

Como

$$
y^2\ge 0,
$$

el signo de $\dot E$ depende solamente de $a_0+x$.

### 3.5. Cómo se interpreta el signo de $\dot E$

De la fórmula

$$
\dot E=-(a_0+x)y^2
$$

sale inmediatamente:

- si $a_0+x>0$, entonces $\dot E\le 0$ y la energía no aumenta;
- si $a_0+x<0$, entonces $\dot E\ge 0$ y la energía no disminuye.

O sea, la recta

$$
x=-a_0
$$

divide el plano en dos zonas:

- **zona disipativa**: $x>-a_0$, donde la energía baja;
- **zona activa**: $x<-a_0$, donde la energía sube.

Esta es la información global que no se ve sólo con la linealización.

### 3.6. Por qué esto ayuda a dibujar el retrato de fase

La linealización te dice qué pasa muy cerca de cada punto crítico.

La energía te dice qué pasa lejos de ellos:

- si una trayectoria entra en una región donde $\dot E<0$, tiende a perder amplitud;
- si entra en una región donde $\dot E>0$, tiende a ganar amplitud;
- las curvas de nivel de $E$ actúan como guía para saber si las órbitas van hacia adentro o hacia afuera.

Por eso esta cuenta permite entender no sólo la estabilidad local del origen, sino también por qué el retrato global cambia cuando cambia el signo de $a_0$.

Además, como $\dot x=y$:

- en el semiplano superior $(y>0)$ las flechas apuntan hacia la derecha;
- en el semiplano inferior $(y<0)$ las flechas apuntan hacia la izquierda.

Y sobre el eje $y=0$:

$$
\dot y=-x+x^3=x(x^2-1),
$$

de modo que:

- si $x<-1$, las flechas son verticales hacia abajo;
- si $-1<x<0$, son verticales hacia arriba;
- si $0<x<1$, son verticales hacia abajo;
- si $x>1$, son verticales hacia arriba.

## Caso 1: $a_0>0$

### Qué pasa cerca del origen

Cerca de $(0,0)$ se tiene $a_0+x>0$, así que

$$
\dot E<0
\quad\text{si }y\neq0.
$$

Por eso el origen actúa como sumidero: las trayectorias cercanas entran al origen.

Entonces, el retrato local alrededor de $(0,0)$ es:

- foco estable si $0<a_0<2$;
- nodo estable si $a_0>2$.

### Qué pasa globalmente

Los otros dos equilibrios, $(\pm1,0)$, siguen siendo sillas, así que sus separatrices organizan el retrato global.

La imagen cualitativa es:

- hay una región central de condiciones iniciales cuyas trayectorias terminan en $(0,0)$;
- esa región está delimitada por separatrices que salen de las sillas;
- fuera de esa zona, el término cúbico $x^3$ domina y aparecen trayectorias que se van a amplitudes grandes.

O sea: para $a_0>0$ hay un **equilibrio central estable** y dos **sillas laterales**.

### Esbozo del diagrama de fases

- En el centro: flechas entrando al origen.
- En $(\pm1,0)$: estructura de silla.
- Las órbitas cercanas al origen terminan en $(0,0)$.
- Las órbitas suficientemente alejadas no quedan atrapadas por el equilibrio central.

## Caso 2: $a_0<0$

### Qué pasa cerca del origen

Ahora, cerca de $(0,0)$ se cumple $a_0+x<0$, por lo que

$$
\dot E>0
\quad\text{si }y\neq0
$$

en una vecindad del origen.

Entonces el origen expulsa trayectorias:

- foco inestable si $-2<a_0<0$;
- nodo inestable si $a_0<-2$.

### Qué pasa globalmente

Los puntos $(\pm1,0)$ siguen siendo sillas, pero ahora el equilibrio central ya no atrae nada.

En consecuencia:

- las trayectorias que arrancan cerca del origen se alejan de él;
- sólo las trayectorias que caen exactamente sobre las variedades estables de las sillas pueden terminar en $(\pm1,0)$;
- para datos iniciales genéricos, la dinámica termina alejándose hacia amplitudes grandes.

O sea: para $a_0<0$ el retrato tiene un **equilibrio central inestable** y dos **sillas laterales**, sin pozo estable en el centro.

### Esbozo del diagrama de fases

- En el centro: flechas saliendo del origen.
- En $(\pm1,0)$: otra vez, sillas.
- Las órbitas son expulsadas de la zona central.
- Las separatrices de las sillas siguen dividiendo el plano en regiones con comportamientos distintos.

## Interpretación física

La cantidad

$$
a_0+x
$$

funciona como un **amortiguamiento efectivo**.

### Si $a_0>0$

Cerca del equilibrio ese amortiguamiento es positivo, así que el circuito **disipa energía**. Físicamente:

- pequeñas perturbaciones de la corriente se amortiguan;
- la corriente tiende a volver a $0$;
- el estado de reposo es estable.

### Si $a_0<0$

Cerca del equilibrio el amortiguamiento es negativo, así que el circuito **inyecta energía** en vez de disiparla. Físicamente:

- una pequeña perturbación de la corriente se amplifica;
- el estado $x=0$ deja de ser observable en forma robusta;
- el circuito se comporta como un elemento activo y no como un resistor puramente disipativo.

## Conclusión

El retrato cualitativo depende del signo de $a_0$ principalmente por la estabilidad del origen:

- si $a_0>0$, $(0,0)$ es estable y $(\pm1,0)$ son sillas;
- si $a_0<0$, $(0,0)$ es inestable y $(\pm1,0)$ siguen siendo sillas.

El cambio al cruzar $a_0=0$ es la pérdida de estabilidad del equilibrio central; para $|a_0|<2$ esto se ve en la linealización como el cruce de un par de autovalores complejos por el eje imaginario.

## Imagen sugerida

- Dos retratos de fase lado a lado: a la izquierda $a_0>0$ con el origen como sumidero y sillas en $(\pm1,0)$; a la derecha $a_0<0$ con el origen como fuente y las mismas sillas laterales.

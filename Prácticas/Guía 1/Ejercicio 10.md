# Ejercicio 10

## Consigna

La potencia, $P$, generada por un molino de agua a velocidad $V$ puede ser modelada por el sistema

$$
\dot P=-\alpha P+PV,
\qquad
\dot V=1-\beta V-P^2,
$$

donde $\alpha$ y $\beta$ son constantes positivas.

Describir el comportamiento cualitativo del sistema cuando $\alpha$ y $\beta$ varían y dar interpretaciones físicas de los resultados.

## Idea

La forma más limpia de estudiar este sistema es:

1. hallar las nulclinas y contar intersecciones;
2. clasificar los equilibrios con el jacobiano;
3. ver cómo cambia todo al variar el producto $\alpha\beta$;
4. usar un criterio de Dulac para justificar que en la región física no aparecen ciclos límite.

La parte geométrica se apoya en [[03. Nulclinas y estudio gráfico en dimensión dos|Nulclinas y estudio gráfico en dimensión dos]] y el cambio cualitativo principal se puede leer como una [[05. Bifurcaciones en dimensión dos|bifurcación en dimensión dos]].

## Paso 0: región física

Como $P$ representa potencia, el régimen físico natural es

$$
P\ge 0.
$$

Además, el eje $P=0$ es invariante porque

$$
\dot P=P(V-\alpha).
$$

Entonces, si una trayectoria arranca con $P(0)\ge 0$, nunca cruza al semiplano $P<0$.

Observación: matemáticamente el sistema también está definido para $P<0$, y por simetría aparecerá un equilibrio reflejado. Lo voy a mencionar cuando corresponda, pero físicamente el que interesa es el de $P\ge0$.

## Paso 1: nulclinas

### Nulclina de $\dot P$

La ecuación

$$
\dot P=0
$$

equivale a

$$
P(V-\alpha)=0.
$$

Por lo tanto tiene dos ramas:

$$
P=0
\qquad \text{y} \qquad
V=\alpha.
$$

### Nulclina de $\dot V$

La ecuación

$$
\dot V=0
$$

equivale a

$$
1-\beta V-P^2=0,
$$

es decir

$$
V=\frac{1-P^2}{\beta}.
$$

Es una parábola abierta hacia abajo en el plano $(P,V)$.

## Paso 2: puntos críticos

Los puntos críticos son las intersecciones de esas nulclinas.

### Sobre la rama $P=0$

La nulclina de $\dot V$ da

$$
V=\frac{1}{\beta}.
$$

Entonces aparece siempre el equilibrio

$$
E_0=\left(0,\frac{1}{\beta}\right).
$$

### Sobre la recta $V=\alpha$

La nulclina de $\dot V$ da

$$
1-\beta\alpha-P^2=0
\quad\Longrightarrow\quad
P^2=1-\alpha\beta.
$$

Entonces:

- si $\alpha\beta<1$, aparecen dos equilibrios matemáticos

$$
E_\pm=\left(\pm\sqrt{1-\alpha\beta},\alpha\right);
$$

- si $\alpha\beta=1$, ambos colapsan en

$$
\left(0,\alpha\right)=\left(0,\frac1\beta\right)=E_0;
$$

- si $\alpha\beta>1$, no existen.

En la región física $P\ge0$, para $\alpha\beta<1$ sólo interesa

$$
E_+=\left(\sqrt{1-\alpha\beta},\alpha\right).
$$

## Paso 3: clasificación local

El jacobiano del sistema es

$$
J(P,V)=
\begin{pmatrix}
V-\alpha & P\\
-2P & -\beta
\end{pmatrix}.
$$

### Equilibrio $E_0=\left(0,\dfrac1\beta\right)$

Se obtiene

$$
J(E_0)=
\begin{pmatrix}
\dfrac1\beta-\alpha & 0\\
0 & -\beta
\end{pmatrix}.
$$

Los autovalores son

$$
\lambda_1=\frac{1-\alpha\beta}{\beta},
\qquad
\lambda_2=-\beta.
$$

Entonces:

- si $\alpha\beta<1$, un autovalor es positivo y el otro negativo, así que $E_0$ es una **silla**;
- si $\alpha\beta>1$, ambos son negativos, así que $E_0$ es un **nodo estable**;
- si $\alpha\beta=1$, aparece un autovalor nulo: $E_0$ es **no hiperbólico**.

### Equilibrios $E_\pm$

Supongamos ahora $\alpha\beta<1$, de modo que $E_\pm$ existen.

Como en esos puntos vale $V=\alpha$, la matriz queda

$$
J(E_\pm)=
\begin{pmatrix}
0 & P_*\\
-2P_* & -\beta
\end{pmatrix},
\qquad
P_*=\pm\sqrt{1-\alpha\beta}.
$$

La traza es

$$
\operatorname{tr}J(E_\pm)=-\beta<0,
$$

y el determinante es

$$
\det J(E_\pm)=2P_*^2=2(1-\alpha\beta)>0.
$$

Entonces ambos equilibrios son estables.

Su polinomio característico es

$$
\lambda^2+\beta\lambda+2(1-\alpha\beta)=0.
$$

El discriminante es

$$
\Delta=\beta^2-8(1-\alpha\beta).
$$

Por lo tanto:

- si $\beta^2>8(1-\alpha\beta)$, $E_\pm$ son **nodos estables**;
- si $\beta^2<8(1-\alpha\beta)$, $E_\pm$ son **focos estables**;
- si $\beta^2=8(1-\alpha\beta)$, son casos degenerados.

En el modelo físico, esto describe el tipo del equilibrio

$$
E_+=\left(\sqrt{1-\alpha\beta},\alpha\right).
$$

## Paso 4: signos del campo

### Signo de $\dot P$

Como

$$
\dot P=P(V-\alpha),
$$

en la región $P>0$ se tiene:

- si $V>\alpha$, entonces $\dot P>0$;
- si $V<\alpha$, entonces $\dot P<0$.

O sea: por encima de la recta $V=\alpha$, las flechas van hacia la derecha; por debajo, hacia la izquierda.

### Signo de $\dot V$

Como

$$
\dot V=1-\beta V-P^2,
$$

se tiene:

- si

$$
V<\frac{1-P^2}{\beta},
$$

entonces $\dot V>0$;

- si

$$
V>\frac{1-P^2}{\beta},
$$

entonces $\dot V<0$.

O sea: por debajo de la parábola, las flechas suben; por encima, bajan.

Eso alcanza para esbozar el retrato de fase en el semiplano $P\ge0$.

## Paso 5: no hay ciclos límite en $P>0$

Esta observación ordena mucho el comportamiento global.

Tomamos la función de Dulac

$$
B(P,V)=\frac1P,
$$

definida en la región simplemente conexa

$$
\{P>0\}.
$$

Entonces

$$
Bf(P,V)=\left(V-\alpha,\frac{1-\beta V-P^2}{P}\right).
$$

Su divergencia es

$$
\frac{\partial}{\partial P}(V-\alpha)
\;+\;
\frac{\partial}{\partial V}\left(\frac{1-\beta V-P^2}{P}\right)
=0-\frac{\beta}{P}<0.
$$

Por el criterio de Bendixson-Dulac, en la región $P>0$ no existen órbitas periódicas.

## Paso 6: las trayectorias positivas son acotadas

Definimos

$$
W(P,V)=P^2+V^2.
$$

Entonces

$$
\dot W=2P\dot P+2V\dot V.
$$

Sustituyendo:

$$
\dot W
=2P^2(V-\alpha)+2V(1-\beta V-P^2).
$$

Los términos mixtos se cancelan y queda

$$
\dot W=2V-2\alpha P^2-2\beta V^2.
$$

Usando la desigualdad

$$
2V\le \frac1\beta+\beta V^2,
$$

se obtiene

$$
\dot W\le \frac1\beta-2\alpha P^2-\beta V^2.
$$

Si definimos

$$
m=\min\{2\alpha,\beta\}>0,
$$

entonces

$$
\dot W\le \frac1\beta-mW.
$$

Así, toda trayectoria con $P(0)\ge0$ permanece acotada para $t\to+\infty$.

## Paso 7: comportamiento asintótico según $\alpha\beta$

Como las trayectorias positivas son acotadas y no hay ciclos en $P>0$, el conjunto omega-límite de cualquier trayectoria física debe ser un equilibrio.

### Caso 1: $\alpha\beta<1$

En este caso:

- $E_0$ es una silla;
- en $P>0$ existe el equilibrio estable

$$
E_+=\left(\sqrt{1-\alpha\beta},\alpha\right).
$$

Además, el eje $P=0$ es invariante y sobre él el sistema se reduce a

$$
\dot V=1-\beta V,
$$

así que la variedad estable de $E_0$ dentro del semiplano físico es precisamente el eje $P=0$.

Por lo tanto:

- si $P(0)=0$, la solución queda sobre el eje y tiende a $E_0$;
- si $P(0)>0$, la trayectoria no puede terminar en la silla $E_0$, y como no hay ciclos límite debe converger a

$$
E_+=\left(\sqrt{1-\alpha\beta},\alpha\right).
$$

Conclusión: para $\alpha\beta<1$, el molino admite un régimen estacionario de **potencia positiva**.

### Caso 2: $\alpha\beta>1$

En este caso no existe equilibrio con $P>0$.

El único equilibrio físico es

$$
E_0=\left(0,\frac1\beta\right),
$$

que es un nodo estable.

Entonces toda trayectoria con $P(0)\ge0$ converge a

$$
\left(0,\frac1\beta\right).
$$

Conclusión: para $\alpha\beta>1$, la potencia termina apagándose y la velocidad del agua tiende a su valor libre

$$
\frac1\beta.
$$

### Caso 3: $\alpha\beta=1$

Aquí ocurre el valor crítico:

$$
E_+=E_0=\left(0,\alpha\right)=\left(0,\frac1\beta\right).
$$

El equilibrio es no hiperbólico: la linealización sola ya no alcanza para clasificarlo.

Desde el punto de vista cualitativo, este es el **umbral** entre dos regímenes:

- para $\alpha\beta<1$, existe una rama estable con potencia positiva;
- para $\alpha\beta>1$, esa rama desaparece y sólo queda el estado sin producción.

En el plano completo, por la simetría $P\mapsto -P$, este cambio se interpreta como una **horquilla supercrítica**. En el modelo físico, donde sólo usamos $P\ge0$, se ve como el nacimiento/desaparición del equilibrio con potencia positiva.

## Paso 8: interpretación física

La cantidad

$$
\frac1\beta
$$

es la velocidad de equilibrio del agua cuando el molino no produce potencia ($P=0$), porque en ese caso

$$
\dot V=1-\beta V.
$$

En cambio, la recta

$$
V=\alpha
$$

aparece en la ecuación de $\dot P$:

$$
\dot P=P(V-\alpha).
$$

Eso significa:

- si $V>\alpha$, la potencia tiende a crecer;
- si $V<\alpha$, la potencia tiende a decrecer.

Entonces $\alpha$ funciona como una **velocidad umbral** necesaria para sostener la generación.

### Interpretación del producto $\alpha\beta$

Comparar $\alpha$ con $1/\beta$ equivale a mirar el producto $\alpha\beta$:

- si

$$
\frac1\beta>\alpha
\qquad \Longleftrightarrow \qquad
\alpha\beta<1,
$$

la velocidad libre del agua supera el umbral del molino, y aparece un régimen estable con potencia positiva;

- si

$$
\frac1\beta<\alpha
\qquad \Longleftrightarrow \qquad
\alpha\beta>1,
$$

el agua no alcanza para sostener la generación y el molino termina apagándose.

Además, cuando el equilibrio positivo existe,

$$
P_*=\sqrt{1-\alpha\beta}.
$$

Así se ve enseguida que:

- aumentar $\alpha$ disminuye la potencia estacionaria;
- aumentar $\beta$ también disminuye la potencia estacionaria.

O sea:

- $\alpha$ mide pérdidas o exigencia del molino;
- $\beta$ mide frenado de la velocidad del agua;
- ambos actúan en contra de la producción sostenida.

### Nodo o foco estable

Cuando el equilibrio positivo es un foco, la aproximación al régimen estacionario ocurre con **oscilaciones amortiguadas** de potencia y velocidad.

Cuando es un nodo, la aproximación es **monótona**, sin oscilaciones.

Físicamente:

- valores grandes de $\beta$ favorecen una relajación más amortiguada;
- valores pequeños de $\beta$ permiten oscilaciones transitorias antes de estabilizarse.

## Respuesta final

El sistema tiene siempre el equilibrio

$$
\left(0,\frac1\beta\right).
$$

Además, si $\alpha\beta<1$, existen dos equilibrios matemáticos adicionales

$$
\left(\pm\sqrt{1-\alpha\beta},\alpha\right),
$$

de los cuales el físicamente relevante es

$$
\left(\sqrt{1-\alpha\beta},\alpha\right).
$$

La clasificación queda:

- si $\alpha\beta<1$:
  - $\left(0,\frac1\beta\right)$ es una silla;
  - $\left(\sqrt{1-\alpha\beta},\alpha\right)$ es estable, nodo o foco según el signo de

$$
\beta^2-8(1-\alpha\beta);
$$

- si $\alpha\beta>1$:
  - $\left(0,\frac1\beta\right)$ es un nodo estable;
  - no hay equilibrio con potencia positiva;

- si $\alpha\beta=1$:
  - ocurre el valor crítico en el que el equilibrio positivo colapsa sobre $\left(0,\frac1\beta\right)$.

En la región física $P\ge0$:

- para $\alpha\beta<1$, toda trayectoria con $P(0)>0$ converge al equilibrio con potencia positiva

$$
\left(\sqrt{1-\alpha\beta},\alpha\right);
$$

- para $\alpha\beta>1$, toda trayectoria converge a

$$
\left(0,\frac1\beta\right),
$$

o sea, el molino termina sin producir potencia;

- el parámetro crítico es el producto $\alpha\beta=1$.

## Imagen sugerida

- Plano $(P,V)$ con la recta $V=\alpha$, la parábola $V=(1-P^2)/\beta$, el equilibrio sobre $P=0$ y, cuando $\alpha\beta<1$, el equilibrio estable con potencia positiva en el semiplano $P\ge0$.

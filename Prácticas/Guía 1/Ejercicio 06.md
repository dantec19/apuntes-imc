# Ejercicio 06

## Consigna

Una reacción química simple se describe como

$$
A+B \overset{k}{\longrightarrow} C
$$

lo que indica que los reactantes $A$ y $B$ se combinan para producir $C$ a una tasa $k$.

Para modelar reacciones químicas se asume la ley de acción de masa:

> La tasa de cambio de una reacción química elemental es proporcional al producto de las concentraciones de los reactantes.

Escribir las ecuaciones diferenciales que modelan las siguientes reacciones y resolverlas analíticamente o con la ayuda de la computadora:

$$
A+B \overset{k}{\longrightarrow} C,
\qquad
A+B \overset{k_1}{\underset{k_{-1}}{\rightleftarrows}} C,
\qquad
S+E \overset{k_1}{\underset{k_{-1}}{\rightleftarrows}} C
\text{ y }
C \overset{k_2}{\longrightarrow} P+E.
$$

## Idea

En todos los casos el primer paso es el mismo:

1. escribir la velocidad de cada reacción elemental;
2. traducirla a ecuaciones para cada especie;
3. buscar cantidades conservadas para reducir el sistema.

Como la consigna no da datos iniciales, vamos a escribir las soluciones en función de condiciones iniciales generales.

## 1. Reacción irreversible $A+B \to C$

### Ecuaciones

La velocidad de reacción es

$$
v=k[A][B].
$$

Entonces

$$
\begin{cases}
\dfrac{d[A]}{dt}=-k[A][B],\\[2mm]
\dfrac{d[B]}{dt}=-k[A][B],\\[2mm]
\dfrac{d[C]}{dt}=k[A][B].
\end{cases}
$$

### Conservaciones útiles

Si llamamos

$$
[A](0)=A_0,\qquad [B](0)=B_0,\qquad [C](0)=C_0,
$$

entonces:

$$
\frac{d}{dt}([A]-[B])=0
\quad\Longrightarrow\quad
[A]-[B]=A_0-B_0.
$$

Además,

$$
\frac{d}{dt}([A]+[C])=0
\quad\Longrightarrow\quad
[A]+[C]=A_0+C_0.
$$

### Resolución analítica

Si $A_0\neq B_0$, definimos

$$
\delta=A_0-B_0.
$$

Como $[B]=[A]-\delta$, la ecuación de $[A]$ queda

$$
[A]'=-k[A]([A]-\delta).
$$

Su solución es

$$
[A](t)=\frac{\delta}{1-\dfrac{B_0}{A_0}e^{-k\delta t}}.
$$

Luego

$$
[B](t)=[A](t)-\delta,
\qquad
[C](t)=A_0+C_0-[A](t).
$$

Si $A_0=B_0$, entonces $[A](t)=[B](t)$ y la ecuación se reduce a

$$
[A]'=-k[A]^2.
$$

En ese caso

$$
[A](t)=[B](t)=\frac{A_0}{1+kA_0t},
\qquad
[C](t)=C_0+A_0-\frac{A_0}{1+kA_0t}.
$$

## 2. Reacción reversible $A+B \rightleftarrows C$

### Ecuaciones

La velocidad hacia adelante es

$$
v_1=k_1[A][B],
$$

y la velocidad inversa es

$$
v_{-1}=k_{-1}[C].
$$

Entonces

$$
\begin{cases}
\dfrac{d[A]}{dt}=-k_1[A][B]+k_{-1}[C],\\[2mm]
\dfrac{d[B]}{dt}=-k_1[A][B]+k_{-1}[C],\\[2mm]
\dfrac{d[C]}{dt}=k_1[A][B]-k_{-1}[C].
\end{cases}
$$

### Conservaciones útiles

Se conservan

$$
[A]-[B]=A_0-B_0,
$$

$$
[A]+[C]=A_0+C_0=:P,
$$

$$
[B]+[C]=B_0+C_0=:Q.
$$

Por lo tanto,

$$
[A]=P-[C],
\qquad
[B]=Q-[C].
$$

### Reducción a una sola ecuación

La variable $[C]$ satisface

$$
[C]'=k_1(P-[C])(Q-[C])-k_{-1}[C].
$$

Es decir,

$$
[C]'=k_1[C]^2-\bigl(k_1(P+Q)+k_{-1}\bigr)[C]+k_1PQ.
$$

Si $C_-$ y $C_+$ son las raíces de la ecuación cuadrática

$$
k_1(P-C)(Q-C)-k_{-1}C=0,
$$

entonces

$$
[C]'=k_1([C]-C_-)([C]-C_+),
$$

y la ecuación se resuelve por separación de variables:

$$
\frac{[C](t)-C_+}{[C](t)-C_-}
=
\frac{C_0-C_+}{C_0-C_-}\,
e^{k_1(C_+-C_-)t}.
$$

Una vez hallado $[C](t)$,

$$
[A](t)=P-[C](t),
\qquad
[B](t)=Q-[C](t).
$$

## 3. Sistema enzimático

$$
S+E \overset{k_1}{\underset{k_{-1}}{\rightleftarrows}} C,
\qquad
C \overset{k_2}{\longrightarrow} P+E.
$$

### Ecuaciones

Las velocidades elementales son

$$
v_1=k_1[S][E],
\qquad
v_{-1}=k_{-1}[C],
\qquad
v_2=k_2[C].
$$

Por lo tanto,

$$
\begin{cases}
\dfrac{d[S]}{dt}=-k_1[S][E]+k_{-1}[C],\\[2mm]
\dfrac{d[E]}{dt}=-k_1[S][E]+(k_{-1}+k_2)[C],\\[2mm]
\dfrac{d[C]}{dt}=k_1[S][E]-(k_{-1}+k_2)[C],\\[2mm]
\dfrac{d[P]}{dt}=k_2[C].
\end{cases}
$$

### Conservaciones útiles

Se conservan las cantidades totales

$$
[E]+[C]=E_T:=E_0+C_0,
$$

$$
[S]+[C]+[P]=S_T:=S_0+C_0+P_0.
$$

Entonces

$$
[E]=E_T-[C],
\qquad
[P]=S_T-[S]-[C].
$$

### Sistema reducido

Sustituyendo, alcanza con resolver

$$
\begin{cases}
\dfrac{d[S]}{dt}=-k_1[S](E_T-[C])+k_{-1}[C],\\[2mm]
\dfrac{d[C]}{dt}=k_1[S](E_T-[C])-(k_{-1}+k_2)[C].
\end{cases}
$$

Después se recuperan $[E](t)$ y $[P](t)$ con las leyes de conservación.

### Comentario sobre la resolución

En general, este sistema no tiene una forma cerrada simple en términos elementales. Por eso, una vez fijados parámetros e iniciales, lo más natural es resolverlo numéricamente con computadora.

## Resumen final

- Para cada reacción, la ley de acción de masa produce automáticamente las EDOs.
- En los tres casos aparecen cantidades conservadas que reducen la dimensión del problema.
- La reacción irreversible se resuelve de forma explícita.
- La reversible se reduce a una ecuación escalar separable.
- El sistema enzimático se reduce a dos ecuaciones y, en general, se estudia numéricamente.

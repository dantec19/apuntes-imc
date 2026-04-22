# Ejercicio 02

## Consigna

La ecuación diferencial usada para modelar la concentración de glucosa en sangre, digamos $g(t)$, cuando se administra por vía intravenosa en el cuerpo es

$$
\frac{dg}{dt}+kg=\frac{G}{100V},
$$

donde $k$ es una constante, $G$ es la tasa a la cual la glucosa es administrada y $V$ es el volumen de la sangre en el cuerpo.

Resolver la ecuación diferencial y discutir los resultados obtenidos.

## Idea

Es una ecuación lineal de primer orden con término fuente constante. La forma más transparente de resolverla es buscar primero el equilibrio estacionario y luego estudiar la parte transitoria.

## Resolución

La ecuación es

$$
g'(t)+kg(t)=\frac{G}{100V}.
$$

### Paso 1: buscar una solución estacionaria

Si $g(t)\equiv g_*$ es constante, entonces $g'(t)=0$ y se obtiene

$$
kg_*=\frac{G}{100V}.
$$

Si $k\neq 0$, resulta

$$
g_*=\frac{G}{100Vk}.
$$

Eso sugiere escribir

$$
g(t)=g_*+u(t).
$$

Sustituyendo en la ecuación:

$$
u'(t)+k(g_*+u(t))=\frac{G}{100V}.
$$

Como $kg_*=\dfrac{G}{100V}$, queda

$$
u'(t)+ku(t)=0.
$$

La solución general es

$$
u(t)=Ce^{-kt}.
$$

Por lo tanto

$$
g(t)=\frac{G}{100Vk}+Ce^{-kt}.
$$

### Paso 2: imponer una condición inicial

Si además se conoce

$$
g(0)=g_0,
$$

entonces

$$
g_0=\frac{G}{100Vk}+C,
$$

de donde

$$
C=g_0-\frac{G}{100Vk}.
$$

Así, la solución con dato inicial es

$$
g(t)=\frac{G}{100Vk}+\left(g_0-\frac{G}{100Vk}\right)e^{-kt}.
$$

## Discusión

Es útil reescribir la solución como

$$
g(t)=g_*+(g_0-g_*)e^{-kt},
\qquad
g_*=\frac{G}{100Vk}.
$$

De esta forma se ve enseguida que:

- $g_*$ es la concentración de equilibrio;
- $(g_0-g_*)e^{-kt}$ es la parte transitoria;
- si $k>0$, entonces $e^{-kt}\to 0$ cuando $t\to\infty$.

En consecuencia, para $k>0$,

$$
g(t)\longrightarrow \frac{G}{100Vk}
\qquad \text{cuando } t\to\infty.
$$

### Interpretación física

- Si $G$ aumenta, el equilibrio aumenta.
- Si $V$ aumenta, la misma glucosa se distribuye en más sangre y la concentración baja.
- Si $k$ aumenta, la glucosa se elimina o regula más rápido y el nivel de equilibrio baja.

### Caso particular: sin administración

Si $G=0$, queda

$$
g'+kg=0,
$$

y por lo tanto

$$
g(t)=g_0e^{-kt}.
$$

### Observación sobre el caso $k=0$

Si $k=0$, la ecuación original pasa a ser

$$
g'(t)=\frac{G}{100V},
$$

y entonces

$$
g(t)=g_0+\frac{G}{100V}t.
$$

En ese caso no hay estabilización: la concentración crece linealmente.

## Respuesta final

Para $k\neq 0$, la solución general es

$$
g(t)=\frac{G}{100Vk}+Ce^{-kt},
$$

y si $g(0)=g_0$,

$$
g(t)=\frac{G}{100Vk}+\left(g_0-\frac{G}{100Vk}\right)e^{-kt}.
$$

Si $k>0$, el sistema tiene un único equilibrio

$$
g_*=\frac{G}{100Vk},
$$

y toda solución converge a ese valor cuando $t\to\infty$.

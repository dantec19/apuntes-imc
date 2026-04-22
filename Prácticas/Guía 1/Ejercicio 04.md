# Ejercicio 04

## Consigna

Durante una epidemia, la tasa a la cual las personas sanas se infectan es $a$ por su número, las tasas de recuperación y de muerte son, respectivamente, $b$ y $c$ por el número de personas infectadas. Si inicialmente hay $N$ personas sanas y no hay personas enfermas, hallar el número de muertes para tiempo $t$. ¿Es este modelo realista? ¿Qué otros factores deben ser tenidos en cuenta?

## Idea

La consigna describe tres procesos:

- los sanos pasan a infectados,
- los infectados se recuperan,
- los infectados mueren.

Entonces conviene introducir variables para sanos, infectados y muertos.

## Modelo

Llamamos:

- $S(t)$: número de personas sanas,
- $I(t)$: número de personas infectadas,
- $D(t)$: número acumulado de muertes.

La ley dada por la consigna se traduce en

$$
\begin{cases}
S'=-aS,\\[2mm]
I'=aS-(b+c)I,\\[2mm]
D'=cI.
\end{cases}
$$

Las condiciones iniciales son

$$
S(0)=N,
\qquad
I(0)=0,
\qquad
D(0)=0.
$$

## Resolución

### Paso 1: resolver la ecuación de los sanos

La ecuación para $S$ es inmediata:

$$
S'=-aS,
\qquad
S(0)=N.
$$

Por lo tanto,

$$
S(t)=Ne^{-at}.
$$

### Paso 2: resolver la ecuación de los infectados

Sustituyendo la expresión de $S(t)$ en la ecuación de $I$:

$$
I'+(b+c)I=aNe^{-at},
\qquad
I(0)=0.
$$

Si $a\neq b+c$, usamos factor integrante $e^{(b+c)t}$:

$$
\frac{d}{dt}\left(e^{(b+c)t}I(t)\right)=aN\,e^{(b+c-a)t}.
$$

Integrando,

$$
e^{(b+c)t}I(t)=\frac{aN}{b+c-a}\left(e^{(b+c-a)t}-1\right).
$$

Entonces

$$
I(t)=\frac{aN}{b+c-a}\left(e^{-at}-e^{-(b+c)t}\right).
$$

### Paso 3: obtener el número de muertes

Como

$$
D'(t)=cI(t),
\qquad
D(0)=0,
$$

tenemos

$$
D(t)=c\int_0^t I(s)\,ds.
$$

Sustituyendo la expresión de $I$:

$$
D(t)=\frac{acN}{b+c-a}\int_0^t\left(e^{-as}-e^{-(b+c)s}\right)\,ds.
$$

Calculando las integrales,

$$
D(t)=\frac{cN}{b+c-a}\left[(1-e^{-at})-\frac{a}{b+c}(1-e^{-(b+c)t})\right].
$$

Ésta es la fórmula pedida cuando

$$
a\neq b+c.
$$

### Caso especial: $a=b+c$

Si $a=b+c$, la fórmula anterior no puede usarse porque aparece un denominador nulo. En ese caso,

$$
I'+aI=aNe^{-at},
$$

y se obtiene

$$
I(t)=aNt\,e^{-at}.
$$

Luego

$$
D(t)=c\int_0^t aNs\,e^{-as}\,ds
=
\frac{cN}{a}\left(1-e^{-at}(1+at)\right).
$$

## Discusión del modelo

Matemáticamente el modelo está bien resuelto, pero es poco realista.

El problema principal es el término de contagio:

$$
S'=-aS.
$$

Eso dice que los sanos se infectan a una tasa proporcional sólo al número de sanos, y no al número de infectados. En particular, aunque

$$
I(0)=0,
$$

el modelo predice que empiezan a aparecer infectados igual. Eso no es razonable para una epidemia cerrada.

En un modelo más realista, la tasa de contagio debería depender del contacto entre sanos e infectados, por ejemplo con un término del tipo

$$
\beta SI.
$$

Además, en un modelo epidemiológico más serio habría que considerar, según el contexto:

- población susceptible, infectada, recuperada y muerta por separado;
- nacimientos y muertes no ligadas a la enfermedad;
- período de incubación;
- inmunidad temporal o permanente;
- vacunación;
- cambios de comportamiento social;
- estructura etaria y contacto entre grupos;
- parámetros que cambian en el tiempo.

## Respuesta final

Si $a\neq b+c$, el número de muertes al tiempo $t$ es

$$
\boxed{
D(t)=\frac{cN}{b+c-a}\left[(1-e^{-at})-\frac{a}{b+c}(1-e^{-(b+c)t})\right]
}.
$$

Si $a=b+c$, vale

$$
\boxed{
D(t)=\frac{cN}{a}\left(1-e^{-at}(1+at)\right)
}.
$$

El modelo no es realista porque hace depender la infección sólo de los sanos y no de los infectados; por eso predice contagio aun cuando se parte de cero enfermos.

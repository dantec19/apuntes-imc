# Ejercicio 01

## Consigna

Un médico forense es llamado a la escena de un asesinato. La temperatura del cuerpo al momento de hallarlo es de $24^\circ\text{C}$ y una hora más tarde la temperatura cayó a $21^\circ\text{C}$. Si la temperatura del cuarto en la que el cuerpo fue encontrado estuvo constantemente a $20^\circ\text{C}$, ¿cuánto tiempo pasó desde el asesinato hasta que el cuerpo fue hallado?

Asumir que el cuerpo obedece la ley de enfriamiento de Newton,

$$
\frac{dT}{dt}=\beta(T-T_R),
$$

donde $T$ es la temperatura del cuerpo, $\beta$ es una constante y $T_R$ es la temperatura del cuarto.

## Idea

La temperatura ambiente es constante, así que conviene medir la diferencia entre la temperatura del cuerpo y la del cuarto. Eso reduce el problema a una EDO exponencial del tipo de [[01. Crecimiento malthusiano y logístico|Crecimiento malthusiano y logístico]].

## Resolución

Tomamos

- $T_R=20$,
- $t=0$ en el instante en que el cuerpo es hallado.

Entonces la ecuación queda

$$
\frac{dT}{dt}=\beta(T-20).
$$

Definimos

$$
u(t)=T(t)-20.
$$

Entonces

$$
u'(t)=\beta u(t),
$$

y por lo tanto

$$
u(t)=Ce^{\beta t}.
$$

Volviendo a $T$:

$$
T(t)=20+Ce^{\beta t}.
$$

### Paso 1: usar los datos medidos

Como al encontrar el cuerpo la temperatura era $24^\circ\text{C}$,

$$
T(0)=24.
$$

Luego

$$
24=20+C
\quad\Longrightarrow\quad
C=4.
$$

Por lo tanto

$$
T(t)=20+4e^{\beta t}.
$$

Una hora más tarde la temperatura era $21^\circ\text{C}$, es decir,

$$
T(1)=21.
$$

Entonces

$$
21=20+4e^\beta
\quad\Longrightarrow\quad
e^\beta=\frac14
\quad\Longrightarrow\quad
\beta=-\ln 4.
$$

La temperatura queda

$$
T(t)=20+4e^{-t\ln 4}.
$$

### Paso 2: hallar el instante de la muerte

Suponemos temperatura corporal normal al morir:

$$
T=37^\circ\text{C}.
$$

Sea $\tau>0$ el tiempo transcurrido entre la muerte y el hallazgo. Entonces la muerte ocurrió en $t=-\tau$, y por eso

$$
T(-\tau)=37.
$$

Sustituyendo:

$$
37=20+4e^{(-\tau)(-\ln 4)}
=20+4e^{\tau\ln 4}.
$$

Entonces

$$
17=4e^{\tau\ln 4}
\quad\Longrightarrow\quad
e^{\tau\ln 4}=\frac{17}{4}.
$$

Tomando logaritmos,

$$
\tau\ln 4=\ln\left(\frac{17}{4}\right),
$$

y finalmente

$$
\tau=\frac{\ln(17/4)}{\ln 4}\approx 1.044.
$$

## Chequeo

La constante $\beta$ resultó negativa, lo cual tiene sentido: el cuerpo se enfría y su temperatura tiende a la temperatura ambiente.

## Respuesta final

Pasó aproximadamente

$$
1.04\text{ horas}
$$

desde el asesinato hasta que el cuerpo fue hallado, es decir, alrededor de

$$
1\text{ hora y }3\text{ minutos}.
$$

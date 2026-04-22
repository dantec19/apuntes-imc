# Ejercicio 03

## Consigna

Dos tanques A y B, ambos con volumen $V$, están llenos con agua a tiempo $t=0$. Para $t>0$, una solución de volumen $v$ conteniendo un soluto de masa $m$ fluye hacia el tanque A por segundo; la mezcla fluye del tanque A al tanque B a la misma tasa; y la mezcla resultante fluye hacia afuera del tanque B a la misma tasa.

La ecuación diferencial usada para modelar este sistema viene dada por

$$
\frac{d\sigma_A}{dt}+\frac{v}{V}\sigma_A=\frac{m}{V},
$$

$$
\frac{d\sigma_B}{dt}+\frac{v}{V}\sigma_B=\frac{v}{V}\sigma_A,
$$

donde $\sigma_A,\sigma_B$ son las concentraciones del soluto en los tanques A y B respectivamente.

Mostrar que la masa del soluto en el tanque B viene dada por

$$
\frac{mV}{v}\left(1-e^{-vt/V}\right)-mte^{-vt/V}.
$$

## Idea

Primero resolvemos la concentración en el tanque A. Después usamos ese resultado como forzante en la ecuación del tanque B. Como la consigna pide la masa en B, al final multiplicamos la concentración por el volumen $V$.

## Resolución

Como ambos tanques arrancan con agua pura,

$$
\sigma_A(0)=0,
\qquad
\sigma_B(0)=0.
$$

Para simplificar la escritura, definimos

$$
\lambda=\frac{v}{V}.
$$

## Paso 1: concentración en el tanque A

La ecuación para A es

$$
\sigma_A'+\lambda \sigma_A=\frac{m}{V}.
$$

Buscamos primero una solución estacionaria:

$$
\lambda \sigma_A^*=\frac{m}{V}
\quad\Longrightarrow\quad
\sigma_A^*=\frac{m/V}{v/V}=\frac{m}{v}.
$$

Entonces escribimos

$$
\sigma_A(t)=\frac{m}{v}+u(t).
$$

Sustituyendo:

$$
u'(t)+\lambda u(t)=0.
$$

Luego

$$
u(t)=Ce^{-\lambda t},
$$

y por eso

$$
\sigma_A(t)=\frac{m}{v}+Ce^{-\lambda t}.
$$

Usando $\sigma_A(0)=0$:

$$
0=\frac{m}{v}+C
\quad\Longrightarrow\quad
C=-\frac{m}{v}.
$$

Así obtenemos

$$
\sigma_A(t)=\frac{m}{v}\left(1-e^{-\lambda t}\right).
$$

Volviendo a $\lambda=\dfrac{v}{V}$,

$$
\sigma_A(t)=\frac{m}{v}\left(1-e^{-vt/V}\right).
$$

## Paso 2: concentración en el tanque B

La ecuación para B es

$$
\sigma_B'+\lambda \sigma_B=\lambda \sigma_A.
$$

Sustituyendo la fórmula hallada para $\sigma_A$:

$$
\sigma_B'+\lambda \sigma_B
=
\lambda\cdot \frac{m}{v}\left(1-e^{-\lambda t}\right)
=
\frac{m}{V}\left(1-e^{-\lambda t}\right).
$$

Entonces

$$
\sigma_B'+\lambda \sigma_B=\frac{m}{V}\left(1-e^{-\lambda t}\right).
$$

Usamos factor integrante $e^{\lambda t}$:

$$
\frac{d}{dt}\left(e^{\lambda t}\sigma_B(t)\right)=\frac{m}{V}(e^{\lambda t}-1).
$$

Integramos entre $0$ y $t$:

$$
e^{\lambda t}\sigma_B(t)-\sigma_B(0)=\frac{m}{V}\int_0^t (e^{\lambda s}-1)\,ds.
$$

Como $\sigma_B(0)=0$,

$$
e^{\lambda t}\sigma_B(t)
=
\frac{m}{V}\left(\frac{e^{\lambda t}-1}{\lambda}-t\right).
$$

Multiplicando por $e^{-\lambda t}$:

$$
\sigma_B(t)
=
\frac{m}{V}\left(\frac{1-e^{-\lambda t}}{\lambda}-te^{-\lambda t}\right).
$$

Como $\dfrac{1}{\lambda}=\dfrac{V}{v}$,

$$
\sigma_B(t)
=
\frac{m}{v}(1-e^{-vt/V})-\frac{m}{V}te^{-vt/V}.
$$

## Paso 3: masa de soluto en el tanque B

La masa en el tanque B es

$$
M_B(t)=V\sigma_B(t).
$$

Por lo tanto,

$$
M_B(t)
=
V\left[
\frac{m}{v}(1-e^{-vt/V})-\frac{m}{V}te^{-vt/V}
\right],
$$

es decir,

$$
M_B(t)=\frac{mV}{v}\left(1-e^{-vt/V}\right)-mte^{-vt/V}.
$$

## Respuesta final

La masa del soluto en el tanque B viene dada por

$$
\boxed{
M_B(t)=\frac{mV}{v}\left(1-e^{-vt/V}\right)-mte^{-vt/V}
}.
$$

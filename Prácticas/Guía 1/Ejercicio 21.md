# Ejercicio 21

## Consigna

Estudiar la estabilidad del origen como punto crítico para los sistemas:

1. 

$$
x'=-y-x^3,
\qquad
y'=x-y^3,
$$

usando la función de Lyapunov

$$
V(x,y)=x^2+y^2.
$$

2.

$$
x'=x(x-\alpha),
\qquad
y'=y(y-\beta),
$$

usando la función de Lyapunov

$$
V(x,y)=\left(\frac{x}{\alpha}\right)^2+\left(\frac{y}{\beta}\right)^2.
$$

3.

$$
x'=y,
\qquad
y'=y-x^3,
$$

usando una función de la forma

$$
V(x,y)=ax^4+bx^2+cxy+dy^2.
$$

## Idea

En cada inciso el trabajo es el mismo:

1. verificar que el origen es punto crítico;
2. comprobar que la función propuesta es positiva cerca del origen;
3. calcular

$$
\dot V=\nabla V\cdot F;
$$

4. mirar el signo de $\dot V$.

Recordatorio de [[02. Funciones de Lyapunov|Funciones de Lyapunov]]:

- si $V$ es positiva definida y $\dot V\le 0$, el equilibrio es estable;
- si además $\dot V<0$ para todo punto distinto del origen, el equilibrio es asintóticamente estable;
- si encontramos una función positiva definida con $\dot V>0$ cerca del origen, eso prueba inestabilidad.

## Inciso 1

### Sistema

$$
x'=-y-x^3,
\qquad
y'=x-y^3.
$$

### Paso 1: el origen es punto crítico

Evaluando en $(0,0)$:

$$
x'(0,0)=0,
\qquad
y'(0,0)=0.
$$

Luego el origen es equilibrio.

### Paso 2: función de Lyapunov

Tomamos

$$
V(x,y)=x^2+y^2.
$$

Es claramente positiva definida y además

$$
V(x,y)\to\infty
\qquad \text{cuando } \|(x,y)\|\to\infty.
$$

### Paso 3: derivada de $V$

Derivamos a lo largo de las trayectorias:

$$
\dot V=2xx'+2yy'.
$$

Sustituyendo el sistema:

$$
\dot V=2x(-y-x^3)+2y(x-y^3).
$$

Desarrollando:

$$
\dot V=-2xy-2x^4+2xy-2y^4.
$$

Los términos mixtos se cancelan, y queda

$$
\dot V=-2x^4-2y^4.
$$

Entonces:

$$
\dot V<0
\qquad \text{para todo } (x,y)\neq(0,0).
$$

### Conclusión

El origen es **asintóticamente estable**.

De hecho, como $V$ es radialmente no acotada y $\dot V<0$ en todo punto distinto del origen, el origen resulta **globalmente asintóticamente estable**.

## Inciso 2

### Sistema

$$
x'=x(x-\alpha),
\qquad
y'=y(y-\beta),
$$

con $\alpha\neq 0$, $\beta\neq 0$ para que la función dada tenga sentido.

### Paso 1: el origen es punto crítico

Evaluando en $(0,0)$:

$$
x'(0,0)=0,
\qquad
y'(0,0)=0.
$$

### Paso 2: función de Lyapunov

Tomamos

$$
V(x,y)=\frac{x^2}{\alpha^2}+\frac{y^2}{\beta^2}.
$$

Como aparecen cuadrados, $V$ es positiva definida para todo $\alpha,\beta\neq 0$.

### Paso 3: derivada de $V$

Derivamos:

$$
\dot V=\frac{2x}{\alpha^2}x'+\frac{2y}{\beta^2}y'.
$$

Sustituyendo:

$$
\dot V
=\frac{2x}{\alpha^2}\,x(x-\alpha)+\frac{2y}{\beta^2}\,y(y-\beta).
$$

O sea

$$
\dot V
=\frac{2x^2(x-\alpha)}{\alpha^2}
 +\frac{2y^2(y-\beta)}{\beta^2}.
$$

Ahora hay que separar casos.

### Caso A: $\alpha>0$ y $\beta>0$

Si trabajamos en una vecindad del origen tal que

$$
|x|<\frac{\alpha}{2},
\qquad
|y|<\frac{\beta}{2},
$$

entonces

$$
x-\alpha<-\frac{\alpha}{2},
\qquad
y-\beta<-\frac{\beta}{2}.
$$

Por lo tanto

$$
\dot V
\le
-\frac{x^2}{\alpha}
-\frac{y^2}{\beta}
<0
\qquad \text{si } (x,y)\neq(0,0).
$$

Conclusión: si $\alpha>0$ y $\beta>0$, el origen es **localmente asintóticamente estable**.

### Caso B: $\alpha<0$ o $\beta<0$

Si $\alpha<0$, sobre el eje $y=0$ se tiene

$$
\dot V=\frac{2x^2(x-\alpha)}{\alpha^2}.
$$

Para $x>0$ suficientemente pequeño, vale $x-\alpha>0$, así que

$$
\dot V>0.
$$

Entonces el origen no puede ser estable.

De manera análoga, si $\beta<0$, sobre el eje $x=0$ se obtiene

$$
\dot V=\frac{2y^2(y-\beta)}{\beta^2}>0
$$

para $y>0$ pequeño.

Conclusión: si alguno de los parámetros es negativo, el origen es **inestable**.

### Conclusión del inciso 2

El origen es:

- **localmente asintóticamente estable** si $\alpha>0$ y $\beta>0$;
- **inestable** si $\alpha<0$ o $\beta<0$.

## Inciso 3

### Sistema

$$
x'=y,
\qquad
y'=y-x^3.
$$

### Paso 1: el origen es punto crítico

Evaluando en $(0,0)$:

$$
x'(0,0)=0,
\qquad
y'(0,0)=0.
$$

### Paso 2: elegir coeficientes en

$$
V(x,y)=ax^4+bx^2+cxy+dy^2.
$$

Queremos elegir $a,b,c,d$ de manera que:

1. $V$ sea positiva definida;
2. $\dot V$ tenga signo positivo.

Derivamos formalmente:

$$
V_x=4ax^3+2bx+cy,
\qquad
V_y=cx+2dy.
$$

Entonces

$$
\dot V=V_xx'+V_yy'.
$$

Sustituyendo $x'=y$, $y'=y-x^3$:

$$
\dot V
=(4ax^3+2bx+cy)y+(cx+2dy)(y-x^3).
$$

Desarrollando:

$$
\dot V
=(4a-2d)x^3y+(2b+c)xy+(c+2d)y^2-cx^4.
$$

Ahora elegimos coeficientes para cancelar los términos mixtos:

$$
4a-2d=0,
\qquad
2b+c=0.
$$

Una elección muy simple es

$$
a=1,
\qquad
b=1,
\qquad
c=-2,
\qquad
d=2.
$$

Con esta elección,

$$
V(x,y)=x^4+x^2-2xy+2y^2.
$$

### Paso 3: verificar que $V$ es positiva definida

Reescribimos la parte cuadrática:

$$
x^2-2xy+2y^2=(x-y)^2+y^2.
$$

Por lo tanto

$$
V(x,y)=x^4+(x-y)^2+y^2.
$$

Entonces:

$$
V(x,y)\ge 0,
$$

y además

$$
V(x,y)=0
\quad \Longrightarrow \quad
x=0,\ y=0.
$$

Así que $V$ es positiva definida.

### Paso 4: derivada de $V$

Con esos coeficientes, la fórmula general da

$$
\dot V=2x^4+2y^2.
$$

Luego

$$
\dot V>0
\qquad \text{para todo } (x,y)\neq(0,0).
$$

### Conclusión

Como hemos encontrado una función positiva definida con derivada estrictamente positiva cerca del origen, el origen es **inestable**.

## Respuesta final

La estabilidad del origen en cada inciso es:

1. 

$$
x'=-y-x^3,\qquad y'=x-y^3:
$$

el origen es **globalmente asintóticamente estable**.

2.

$$
x'=x(x-\alpha),\qquad y'=y(y-\beta):
$$

el origen es

- **localmente asintóticamente estable** si $\alpha>0$ y $\beta>0$;
- **inestable** si alguno de los dos es negativo.

3.

$$
x'=y,\qquad y'=y-x^3:
$$

tomando, por ejemplo,

$$
V(x,y)=x^4+x^2-2xy+2y^2,
$$

se obtiene $\dot V=2x^4+2y^2>0$, así que el origen es **inestable**.

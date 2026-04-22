# %%
# Ejercicio 08 - Diagramas de fase
#
# Sistema:
#   xdot = y
#   ydot = -x + x^3 - (a0 + x) y
#
# Este archivo se puede:
# - copiar celda por celda a un Jupyter notebook;
# - ejecutar como script para guardar una imagen PNG.
# Si hace falta instalar paquetes:
#   pip install numpy matplotlib

# %%
from pathlib import Path

try:
    import numpy as np
    import matplotlib.pyplot as plt
except ModuleNotFoundError as exc:
    raise ModuleNotFoundError(
        "Falta un paquete para este script. Instala: pip install numpy matplotlib"
    ) from exc


def field(x, y, a0):
    dx = y
    dy = -x + x**3 - (a0 + x) * y
    return dx, dy


def draw_nullclines(ax, a0, xlim, ylim):
    xs = np.linspace(xlim[0], xlim[1], 2000)

    # xdot = 0  ->  y = 0
    ax.axhline(0.0, color="#377eb8", linestyle="--", linewidth=2, label=r"$\dot x = 0$")

    # ydot = 0  ->  y = (x^3 - x) / (a0 + x)
    denom = a0 + xs
    ys = (xs**3 - xs) / denom
    ys[np.abs(denom) < 0.03] = np.nan
    ys[(ys < ylim[0] - 1) | (ys > ylim[1] + 1)] = np.nan
    ax.plot(xs, ys, color="#1b9e77", linestyle="--", linewidth=2, label=r"$\dot y = 0$")

    # Recta donde cambia el signo de E_dot = -(a0 + x) y^2
    if xlim[0] < -a0 < xlim[1]:
        ax.axvline(-a0, color="gray", linestyle=":", linewidth=1.5, label=r"$x = -a_0$")


def plot_equilibria(ax, a0):
    saddles = np.array([[-1.0, 0.0], [1.0, 0.0]])
    ax.scatter(
        saddles[:, 0], saddles[:, 1],
        s=70, color="#d95f02", edgecolor="black", zorder=5, label="sillas"
    )

    origin_color = "#1f78b4" if a0 > 0 else "#e31a1c"
    origin_label = "origen estable" if a0 > 0 else "origen inestable"
    ax.scatter(
        [0.0], [0.0],
        s=80, color=origin_color, edgecolor="black", zorder=6, label=origin_label
    )


def plot_phase_portrait(a0, ax=None, xlim=(-2.5, 2.5), ylim=(-3.0, 3.0), density=1.15):
    if ax is None:
        fig, ax = plt.subplots(figsize=(7, 6))
    else:
        fig = ax.figure

    x = np.linspace(xlim[0], xlim[1], 301)
    y = np.linspace(ylim[0], ylim[1], 301)
    X, Y = np.meshgrid(x, y)
    U, V = field(X, Y, a0)

    speed = np.hypot(U, V)
    linewidth = 0.6 + 0.9 * speed / np.nanmax(speed)

    ax.streamplot(
        X, Y, U, V,
        density=density,
        color=np.log1p(speed),
        cmap="viridis",
        linewidth=linewidth,
        arrowsize=1.1,
    )

    draw_nullclines(ax, a0, xlim, ylim)
    plot_equilibria(ax, a0)

    sign_label = "> 0" if a0 > 0 else "< 0"
    ax.set_title(rf"$a_0 {sign_label}$  (ejemplo: $a_0={a0}$)")
    ax.set_xlabel("x")
    ax.set_ylabel("y")
    ax.set_xlim(*xlim)
    ax.set_ylim(*ylim)
    ax.set_aspect("equal")
    ax.grid(alpha=0.18)
    ax.legend(loc="upper right", fontsize=9, frameon=False)

    return fig, ax


def make_figure(a_pos=1.0, a_neg=-1.0):
    fig, axes = plt.subplots(1, 2, figsize=(14, 6), constrained_layout=True)
    plot_phase_portrait(a0=a_pos, ax=axes[0])
    plot_phase_portrait(a0=a_neg, ax=axes[1])
    fig.suptitle(r"Ejercicio 08: $\dot x = y,\ \dot y = -x + x^3 - (a_0 + x)y$", fontsize=15)
    return fig, axes


# %%
# Celda final para Jupyter:
# cambia a_pos y a_neg si queres otros ejemplos del caso a0 > 0 y a0 < 0.
#
# fig, axes = make_figure(a_pos=1.0, a_neg=-1.0)
# plt.show()


if __name__ == "__main__":
    output = Path(__file__).with_name("Ejercicio 08 - diagramas de fase (python).png")
    fig, axes = make_figure(a_pos=1.0, a_neg=-1.0)
    fig.savefig(output, dpi=200, bbox_inches="tight")
    print(f"Grafico guardado en: {output}")

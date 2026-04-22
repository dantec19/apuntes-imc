# Ejercicio 08 - Diagramas de fase en R
#
# Como usar:
# 1. En RStudio: source("Ejercicio 08 - diagramas de fase.R")
#    Esto dibuja dos paneles: uno con a0 > 0 y otro con a0 < 0.
# 2. Para cambiar los valores:
#    plot_ejercicio_08(a_pos = 2, a_neg = -1)
# 3. Para guardar el grafico:
#    plot_ejercicio_08(a_pos = 1, a_neg = -1,
#                      file = "Ejercicio 08 - diagramas de fase.png")

system_ej08 <- function(z, a0) {
  x <- z[1]
  y <- z[2]
  c(
    dx = y,
    dy = -x + x^3 - (a0 + x) * y
  )
}

rk4_step <- function(z, a0, dt) {
  k1 <- system_ej08(z, a0)
  k2 <- system_ej08(z + 0.5 * dt * k1, a0)
  k3 <- system_ej08(z + 0.5 * dt * k2, a0)
  k4 <- system_ej08(z + dt * k3, a0)
  z + dt * (k1 + 2 * k2 + 2 * k3 + k4) / 6
}

integrate_trajectory <- function(z0, a0, dt = 0.02, nsteps = 4000, max_abs = 8) {
  out <- matrix(NA_real_, nrow = nsteps + 1, ncol = 2)
  out[1, ] <- z0
  last <- 1

  for (i in seq_len(nsteps)) {
    z_new <- rk4_step(out[last, ], a0, dt)

    if (any(!is.finite(z_new)) || max(abs(z_new)) > max_abs) {
      break
    }

    last <- last + 1
    out[last, ] <- z_new
  }

  out <- out[seq_len(last), , drop = FALSE]
  colnames(out) <- c("x", "y")
  out
}

draw_vector_field <- function(a0, xlim, ylim, nx = 21, ny = 21, col = "grey75") {
  xs <- seq(xlim[1], xlim[2], length.out = nx)
  ys <- seq(ylim[1], ylim[2], length.out = ny)
  arrow_size <- 0.32 * min(diff(xlim) / (nx - 1), diff(ylim) / (ny - 1))

  for (x in xs) {
    for (y in ys) {
      v <- system_ej08(c(x, y), a0)
      nrm <- sqrt(sum(v^2))
      if (nrm < 1e-12) {
        next
      }

      v <- arrow_size * v / nrm
      arrows(
        x0 = x, y0 = y,
        x1 = x + v[1], y1 = y + v[2],
        length = 0.05, col = col, lwd = 0.8
      )
    }
  }
}

draw_y_nullcline <- function(a0, xlim, ylim, n = 1200, col = "#1b9e77") {
  xs <- seq(xlim[1], xlim[2], length.out = n)
  denom <- a0 + xs
  ys <- (xs^3 - xs) / denom

  keep <- abs(denom) > 0.03 & is.finite(ys) & ys >= ylim[1] - 1 & ys <= ylim[2] + 1
  idx <- which(keep)

  if (length(idx) == 0) {
    return(invisible(NULL))
  }

  cuts <- c(1, which(diff(idx) > 1) + 1, length(idx) + 1)
  for (k in seq_len(length(cuts) - 1)) {
    part <- idx[cuts[k]:(cuts[k + 1] - 1)]
    lines(xs[part], ys[part], col = col, lwd = 2, lty = 2)
  }
}

default_initials <- function() {
  rbind(
    c(-1.8, -1.4),
    c(-1.4,  0.0),
    c(-1.0,  1.1),
    c(-0.7, -0.8),
    c(-0.3,  1.0),
    c( 0.0,  1.5),
    c( 0.3, -1.0),
    c( 0.7,  0.8),
    c( 1.0, -1.1),
    c( 1.4,  0.0),
    c( 1.8,  1.4)
  )
}

plot_equilibria <- function(a0) {
  eq <- rbind(c(-1, 0), c(0, 0), c(1, 0))

  points(eq[c(1, 3), 1], eq[c(1, 3), 2],
         pch = 21, bg = "#d95f02", col = "black", cex = 1.2)

  origin_fill <- if (a0 > 0) "#1f78b4" else "#e31a1c"
  points(0, 0, pch = 21, bg = origin_fill, col = "black", cex = 1.35)
}

plot_phase_panel <- function(a0,
                             xlim = c(-2.5, 2.5),
                             ylim = c(-3.0, 3.0),
                             initials = default_initials(),
                             main = NULL,
                             dt = 0.02,
                             nsteps = 4000,
                             max_abs = 8) {
  if (is.null(main)) {
    main <- paste0("a0 = ", a0)
  }

  plot(NA,
       xlim = xlim, ylim = ylim, asp = 1,
       xlab = "x", ylab = "y", main = main)

  draw_vector_field(a0, xlim, ylim)

  abline(h = 0, col = "#377eb8", lwd = 2, lty = 2)
  draw_y_nullcline(a0, xlim, ylim)

  if (xlim[1] < -a0 && -a0 < xlim[2]) {
    abline(v = -a0, col = "grey55", lwd = 1.2, lty = 3)
  }

  for (i in seq_len(nrow(initials))) {
    z0 <- initials[i, ]

    tr_f <- integrate_trajectory(z0, a0, dt = dt,  nsteps = nsteps, max_abs = max_abs)
    tr_b <- integrate_trajectory(z0, a0, dt = -dt, nsteps = nsteps, max_abs = max_abs)

    lines(tr_f[, 1], tr_f[, 2], col = "#6a3d9a", lwd = 1.4)
    lines(tr_b[, 1], tr_b[, 2], col = "#6a3d9a", lwd = 1.1)
    points(z0[1], z0[2], pch = 16, cex = 0.45, col = "#6a3d9a")
  }

  plot_equilibria(a0)

  legend("topright",
         legend = c("trayectorias", "xdot = 0", "ydot = 0", "x = -a0", "sillas", "origen"),
         col = c("#6a3d9a", "#377eb8", "#1b9e77", "grey55", "#d95f02",
                 if (a0 > 0) "#1f78b4" else "#e31a1c"),
         lty = c(1, 2, 2, 3, NA, NA),
         lwd = c(1.4, 2, 2, 1.2, NA, NA),
         pch = c(NA, NA, NA, NA, 21, 21),
         pt.bg = c(NA, NA, NA, NA, "#d95f02",
                   if (a0 > 0) "#1f78b4" else "#e31a1c"),
         bty = "n",
         cex = 0.8)
}

plot_ejercicio_08 <- function(a_pos = 1,
                              a_neg = -1,
                              file = NULL,
                              width = 1600,
                              height = 800,
                              res = 160) {
  if (!is.null(file)) {
    png(filename = file, width = width, height = height, res = res)
    on.exit(dev.off(), add = TRUE)
  }

  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)

  par(mfrow = c(1, 2), mar = c(4, 4, 3, 1), oma = c(0, 0, 2, 0))

  plot_phase_panel(
    a0 = a_pos,
    main = bquote("Ejercicio 08:" ~ a[0] > 0 ~ "(" * a[0] == .(a_pos) * ")")
  )

  plot_phase_panel(
    a0 = a_neg,
    main = bquote("Ejercicio 08:" ~ a[0] < 0 ~ "(" * a[0] == .(a_neg) * ")")
  )

  mtext("Diagramas de fase para xdot = y, ydot = -x + x^3 - (a0 + x) y",
        outer = TRUE, cex = 1.05)
}

if (sys.nframe() == 0) {
  args <- commandArgs(trailingOnly = FALSE)
  file_arg <- grep("^--file=", args, value = TRUE)
  script_dir <- if (length(file_arg) == 0) {
    getwd()
  } else {
    script_path <- sub("^--file=", "", file_arg[1])
    script_path <- gsub("~\\+~", " ", script_path)
    dirname(normalizePath(script_path))
  }

  if (interactive()) {
    plot_ejercicio_08()
  } else {
    out_file <- file.path(script_dir, "Ejercicio 08 - diagramas de fase.png")
    plot_ejercicio_08(file = out_file)
    message("Grafico guardado en: ", out_file)
  }
}

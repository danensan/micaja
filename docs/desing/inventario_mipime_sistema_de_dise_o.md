---
name: "Inventario Mipime"
description: "Sistema de diseño Material Design 3 para app Android offline de inventario y punto de venta (POS) en Cuba."
---

## Overview

**Inventario Mipime** es una aplicación móvil Android nativa (Material Design 3 / Material You) diseñada para pequeñas tiendas (mipymes) en Cuba que operan 100% sin conexión. Pensada para dependientas de pie en un mostrador, con prisa y a veces con poca luz: botones grandes, alto contraste, jerarquía clara y flujos de pocos toques.

## Colors

- **Fondo y superficies:** Fondo `#F8FAFC`, tarjetas blancas `#FFFFFF` con bordes suaves `#E2E8F0` y elevación sutil.
- **Primario (`#2563EB`):** Navegación activa, enlaces principales, chips seleccionados y acciones de consulta.
- **Positivo / Cobrar (`#10B981` / `#047857`):** Acciones de cobro, guardado de productos, entradas de inventario y estados activos.
- **Error / Stock bajo (`#EF4444` / `#DC2626`):** Alertas de agotado, anulaciones, salidas por merma y errores de validación.
- **Advertencia (`#F59E0B`):** Avisos de stock mínimo y correcciones de inventario.

```yaml
colors:
  emerald-accent: "#10B981"
  amber-warning: "#F59E0B"
  red-alert: "#EF4444"
  light:
    primary: "#2563EB"
    on-primary: "#FFFFFF"
    primary-container: "#DBEAFE"
    on-primary-container: "#1E3A8A"
    secondary: "#047857"
    on-secondary: "#FFFFFF"
    secondary-container: "#D1FAE5"
    on-secondary-container: "#065F46"
    warning: "#B45309"
    on-warning: "#FFFFFF"
    warning-container: "#FEF3C7"
    on-warning-container: "#92400E"
    error: "#DC2626"
    on-error: "#FFFFFF"
    error-container: "#FEE2E2"
    on-error-container: "#991B1B"
    background: "#F8FAFC"
    on-background: "#0F172A"
    surface: "#F8FAFC"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#F1F5F9"
    surface-container: "#E2E8F0"
    surface-container-high: "#CBD5E1"
    on-surface: "#0F172A"
    surface-variant: "#E2E8F0"
    on-surface-variant: "#475569"
    outline: "#64748B"
    outline-variant: "#CBD5E1"
  dark:
    primary: "#60A5FA"
    on-primary: "#0F172A"
    primary-container: "#1E40AF"
    on-primary-container: "#DBEAFE"
    secondary: "#34D399"
    on-secondary: "#064E3B"
    secondary-container: "#065F46"
    on-secondary-container: "#D1FAE5"
    warning: "#FBBF24"
    on-warning: "#451A03"
    warning-container: "#78350F"
    on-warning-container: "#FEF3C7"
    error: "#F87171"
    on-error: "#450A0A"
    error-container: "#7F1D1D"
    on-error-container: "#FEE2E2"
    background: "#0F172A"
    on-background: "#F8FAFC"
    surface: "#0F172A"
    surface-container-lowest: "#1E293B"
    surface-container-low: "#1E293B"
    surface-container: "#334155"
    surface-container-high: "#475569"
    on-surface: "#F8FAFC"
    surface-variant: "#334155"
    on-surface-variant: "#CBD5E1"
    outline: "#94A3B8"
    outline-variant: "#334155"
```

## Typography

Tipografía **Inter** para máxima legibilidad en pantallas Android de mostrador (títulos `18–22px` semibold, cuerpo `14–16px` regular) y **Roboto Mono** con `tabular-nums` para precios (`$12.50`), códigos de barras y cantidades.

```yaml
typography:
  display-lg:
    fontFamily: "Inter"
    fontSize: 32px
    fontWeight: 700
    lineHeight: 38px
    letterSpacing: -0.4px
  display-lg-mobile:
    fontFamily: "Inter"
    fontSize: 26px
    fontWeight: 700
    lineHeight: 32px
    letterSpacing: -0.3px
  headline-lg:
    fontFamily: "Inter"
    fontSize: 22px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: -0.2px
  headline-md:
    fontFamily: "Inter"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: -0.1px
  title-md:
    fontFamily: "Inter"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: 0px
  body-md:
    fontFamily: "Inter"
    fontSize: 15px
    fontWeight: 400
    lineHeight: 21px
    letterSpacing: 0px
  body-sm:
    fontFamily: "Inter"
    fontSize: 13px
    fontWeight: 400
    lineHeight: 18px
    letterSpacing: 0.1px
  label-lg:
    fontFamily: "Inter"
    fontSize: 15px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0.1px
  label-sm:
    fontFamily: "Inter"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 16px
    letterSpacing: 0.2px
  mono-md:
    fontFamily: "Roboto Mono"
    fontSize: 15px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0px
  mono-sm:
    fontFamily: "Roboto Mono"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0px
```

## Layout & Spacing

Espaciado generoso de mostrador Android (`16px` padding estándar, `12px` entre elementos) sobre una columna móvil vertical (`390px`) con botones táctiles grandes (`min-h-[48px]`) al alcance del pulgar.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 24px
  section: 24px
  page-margin: 16px
```

## Elevation & Depth

Tarjetas blancas `#FFFFFF` sobre fondo `#F8FAFC` con borde suave `1px` (`outline-variant`) y sombra sutil (`shadow-sm`) siguiendo Material Design 3.

## Shapes

Radio estándar de `12px` (`rounded-md` / `rounded-lg`) en tarjetas y campos de entrada, y `9999px` (`rounded-full`) en chips de filtro y botones tipo píldora.

```yaml
rounded:
  sm: 8px
  DEFAULT: 12px
  md: 12px
  lg: 12px
  xl: 16px
  full: 9999px
```

## Motion & Micro-interaction

Respuestas rápidas (`100ms`) al tocar botones, chips o controles `+ / -`, y transiciones de `200ms` para hojas inferiores y diálogos.

```yaml
motion:
  state-change:
    duration: 100ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 200ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
```

## Voice & Content Strategy

- Español directo y claro para dependientas de mostrador en Cuba ("Bodega La Esperanza", operadora "Ana").
- Todos los precios en formato `$0.00` con `tabular-nums`.
- Estados vacíos siempre con icono grande, título explicativo y botón de acción sugerida.

## Components

- `components/button.html` — Botones primarios, de cobro/guardado, secundarios y de icono.
- `components/typography.html` — Escala tipográfica Inter y Roboto Mono.
- `components/card.html` — Tarjetas blancas Material 3.
- `components/input-field.html` — Campos con borde redondeado y validación.
- `components/badge.html` — Badges de stock, estado y método de pago.

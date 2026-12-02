---
title: Colors and constants
lead: Named and hex colors, special values, anchors, line caps and joins, font weights.
---

## Color reference

### Named Colors

black, white, red, green, blue, yellow, orange, purple, pink, gray/grey, navy, teal, maroon, silver, lime, aqua, cyan, fuchsia, magenta, olive, brown, coral, crimson, gold, indigo, ivory, khaki, lavender, salmon, tan, violet, wheat, skyblue, steelblue, tomato, turquoise

### Hex Colors

```ring
svg.addCircle(100, 100, 50, [:fill = "#FF5733"])
svg.addCircle(200, 100, 50, [:fill = "FF5733"])   # # is optional
```

### Special Values

```ring
[:fill = "none"]          # No fill
[:fill = "transparent"]   # Transparent
```

### Gradient/Pattern URLs

```ring
grad = svg.createLinearGradient(...)
svg.addRect(0, 0, 200, 100, [:fill = grad])   # Pass the URL string directly
```


## Constants

### Anchors
`SVG_ANCHOR_START`, `SVG_ANCHOR_MIDDLE`, `SVG_ANCHOR_END`

### Line Caps
`SVG_CAP_BUTT`, `SVG_CAP_ROUND`, `SVG_CAP_SQUARE`

### Line Joins
`SVG_JOIN_MITER`, `SVG_JOIN_ROUND`, `SVG_JOIN_BEVEL`

### Font Weights
`SVG_WEIGHT_NORMAL`, `SVG_WEIGHT_BOLD`, `SVG_WEIGHT_LIGHTER`



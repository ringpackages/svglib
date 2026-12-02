---
title: Gradients, patterns, filters and groups
lead: Gradients, patterns, filters, markers, clipping and groups.
---

## Gradients

### Linear Gradient

```ring
gradientUrl = svg.createLinearGradient(x1, y1, x2, y2, stops)
```

Coordinates are percentages (0–100). Stops: `[[offset%, color], ...]`

```ring
grad = svg.createLinearGradient(0, 0, 100, 0, [
    [0,   "red"],
    [50,  "yellow"],
    [100, "green"]
])
svg.addRect(0, 0, 200, 100, [:fill = grad])
```

### Radial Gradient

```ring
gradientUrl = svg.createRadialGradient(cx, cy, r, stops)
```

```ring
grad = svg.createRadialGradient(50, 50, 50, [
    [0,   "white"],
    [100, "blue"]
])
svg.addCircle(100, 100, 80, [:fill = grad])
```


## Patterns

```ring
patternUrl = svg.createStripePattern(width, color1, color2, angle)
patternUrl = svg.createDotPattern(spacing, radius, color, bgColor)
patternUrl = svg.createGridPattern(spacing, strokeWidth, color, bgColor)
```

```ring
stripes = svg.createStripePattern(10, "blue", "white", 45)
svg.addRect(0, 0, 200, 100, [:fill = stripes])
```


## Filters

```ring
filterUrl = svg.createBlurFilter(stdDeviation)
filterUrl = svg.createShadowFilter(dx, dy, blur, color)
filterUrl = svg.createGlowFilter(blur, color)
```

```ring
shadow = svg.createShadowFilter(4, 4, 3, "gray")
svg.addRect(50, 50, 100, 60, [:fill = "white", :filter = shadow])
```


## Markers

```ring
markerId = svg.createArrowMarker(size, color)
markerId = svg.createDotMarker(size, color)
```

```ring
arrow = svg.createArrowMarker(8, "black")
svg.addLine(50, 50, 200, 50, [:stroke = "black", :strokeWidth = 2, :markerEnd = arrow])
```


## Clipping

```ring
clipUrl = svg.createCircleClip(cx, cy, r)
clipUrl = svg.createRectClip(x, y, width, height)
clipUrl = svg.createClipPath(elements)
```

```ring
clip = svg.createCircleClip(100, 100, 50)
svg.addRect(50, 50, 100, 100, [:fill = "blue", :clipPath = clip])
```


## Groups

```ring
groupId = svg.beginGroup(options)
# ... add elements ...
svg.endGroup()
```

Group options: `:id`, `:opacity`, `:filter`, `:clipPath`, transform keys.

```ring
svg.beginGroup([:id = "myGroup", :translate = [100, 50]])
svg.addRect(0, 0, 50, 30, [:fill = "blue"])
svg.addCircle(25, 15, 10, [:fill = "red"])
svg.endGroup()
```



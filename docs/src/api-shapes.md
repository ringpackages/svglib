---
title: Canvas, shapes, paths and text
lead: The SVGWriter class: canvas settings, basic shapes, paths and text.
---

## SVGWriter Class

### Constructor

```ring
svg = new SVGWriter(width, height)
```


## Canvas Settings

| Method | Description |
|--------|-------------|
| `setSize(w, h)` | Set canvas size |
| `setViewBox(x, y, w, h)` | Set viewBox |
| `setBackground(color)` | Set background color |


## Basic Shapes

### Rectangle

```ring
svg.addRect(x, y, width, height, options)
svg.addRoundedRect(x, y, width, height, radius, options)
```

```ring
svg.addRect(20, 20, 100, 60, [:fill = "blue", :stroke = "navy", :strokeWidth = 2])
svg.addRoundedRect(20, 100, 100, 60, 10, [:fill = "coral"])
```

### Circle & Ellipse

```ring
svg.addCircle(cx, cy, r, options)
svg.addEllipse(cx, cy, rx, ry, options)
```

```ring
svg.addCircle(100, 100, 50, [:fill = "red", :opacity = 0.8])
svg.addEllipse(200, 100, 60, 30, [:fill = "green"])
```

### Line

```ring
svg.addLine(x1, y1, x2, y2, options)
```

```ring
# stroke defaults to "black" if not specified
svg.addLine(10, 10, 200, 10, [:stroke = "red", :strokeWidth = 3])
svg.addLine(10, 30, 200, 30, [:stroke = "blue", :strokeDash = "8,4"])
```

### Polyline & Polygon

```ring
svg.addPolyline(points, options)   # points = [[x1,y1], [x2,y2], ...]
svg.addPolygon(points, options)
```

### Triangle & Star

```ring
svg.addTriangle(x1, y1, x2, y2, x3, y3, options)
svg.addStar(cx, cy, outerR, innerR, numPoints, options)
```

```ring
svg.addStar(100, 100, 50, 25, 5, [:fill = "gold", :stroke = "orange", :strokeWidth = 1])
```

### Arc

```ring
svg.addArc(cx, cy, r, startAngle, endAngle, options)
```

Arc defaults: `:fill = "none"`, `:stroke = "black"`.

```ring
svg.addArc(100, 100, 60, 0, 270, [:stroke = "purple", :strokeWidth = 3])
```


## Paths

### Direct Path

```ring
svg.addPath(d, options)
```

### Path Builder

```ring
path = svg.createPath()
path.moveTo(x, y)
path.lineTo(x, y)
path.horizontalTo(x)
path.verticalTo(y)
path.curveTo(x1, y1, x2, y2, x, y)       # Cubic bezier
path.smoothCurveTo(x2, y2, x, y)         # Smooth cubic
path.quadraticTo(x1, y1, x, y)           # Quadratic bezier
path.smoothQuadraticTo(x, y)             # Smooth quadratic
path.arcTo(rx, ry, rotation, largeArc, sweep, x, y)
path.closePath()
path.draw(options)                        # Renders the path
```

```ring
path = svg.createPath()
path.moveTo(50, 50)
path.curveTo(100, 0, 150, 100, 200, 50)
path.lineTo(200, 150)
path.closePath()
path.draw([:fill = "blue", :stroke = "navy", :strokeWidth = 1])
```


## Text

```ring
svg.addText(text, x, y, options)
svg.addTextCentered(text, x, y, options)
svg.addMultilineText(lines, x, y, lineHeight, options)
svg.addTextPath(text, pathId, options)
```

```ring
svg.addText("Hello!", 20, 40, [:fill = "black", :fontSize = 18, :fontWeight = "bold"])
svg.addTextCentered("Centered", 200, 150, [:fill = "blue", :fontSize = 14])
svg.addMultilineText(["Line one", "Line two"], 20, 60, 22, [:fill = "#333", :fontSize = 13])
```



---
title: Getting started
lead: Install the package and create the first SVG files.
---

## Install

Install the package with **RingPM**, the Ring package manager, in one step:

```bash
ringpm install svglib from ringpackages
```

## Quick start

### Simple SVG

```ring
load "svglib.ring"

svg = new SVGWriter(400, 300)
svg.setBackground("white")
svg.addCircle(200, 150, 50, [:fill = "blue"])
svg.save("circle.svg")
```

### Quick function

```ring
load "svglib.ring"

elements = [
    ["rect",   10, 10, 80, 50, [:fill = "blue"]],
    ["circle", 150, 35, 30,    [:fill = "red"]],
    ["text",   "Hello!", 10, 90, [:fontSize = 16]]
]
quickSVG("output.svg", 200, 100, elements)
```


---
title: Complete examples
lead: A logo, an infographic and a process diagram.
---

## Logo Design

```ring
load "svglib.ring"

svg = new SVGWriter(200, 200)
svg.setBackground("white")

grad = svg.createRadialGradient(100, 30, 100, [
    [0,   "#4FC3F7"],
    [100, "#0288D1"]
])
svg.addCircle(100, 100, 80, [:fill = grad])
svg.addTextCentered("Ring", 100, 115, [:fill = "white", :fontSize = 72, :fontWeight = "bold"])

svg.save("logo.svg")
```

## Infographic

```ring
load "svglib.ring"

svg = new SVGWriter(400, 300)
svg.setBackground("#F5F5F5")

svg.addText("Q4 Results", 20, 30, [:fontSize = 20, :fontWeight = "bold", :fill = "#333"])

shadow = svg.createShadowFilter(2, 2, 3, "#CCC")

svg.addRoundedRect(20, 50, 110, 70, 5, [:fill = "white", :filter = shadow])
svg.addText("Revenue", 35, 75,  [:fontSize = 12, :fill = "#1565C0"])
svg.addText("$1.2M",   35, 100, [:fontSize = 18, :fontWeight = "bold", :fill = "#333"])

svg.addRoundedRect(145, 50, 110, 70, 5, [:fill = "white", :filter = shadow])
svg.addText("Growth", 160, 75,  [:fontSize = 12, :fill = "#2E7D32"])
svg.addText("+24%",   160, 100, [:fontSize = 18, :fontWeight = "bold", :fill = "#333"])

data = [:labels = ["Jan", "Feb", "Mar"], :values = [30, 45, 60]]
svg.addBarChart(data, 20, 140, 360, 140, [:title = "Monthly Trend"])

svg.save("infographic.svg")
```

## Process Diagram

```ring
load "svglib.ring"

svg = new SVGWriter(500, 150)
svg.setBackground("white")

colors = ["#4CAF50", "#2196F3", "#FF9800", "#9C27B0"]
labels = ["Start", "Process", "Review", "Complete"]

for i = 1 to 4
    x = 20 + (i-1) * 120
    svg.addFlowchartBox(labels[i], x, 50, 90, 50, [
        :type = "rounded",
        :fill = colors[i]
    ])

    if i < 4
        svg.addConnector(x + 90, 75, x + 120, 75, [:arrow = true])
    ok
next

svg.save("process.svg")
```



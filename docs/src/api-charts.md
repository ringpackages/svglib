---
title: Charts, diagrams, icons and output
lead: Bar, line, pie and donut charts, flowcharts, org charts, icons and saving.
---

## Charts

All chart functions accept a `data` list with `:labels` and `:values` keys.

### Bar Chart

```ring
svg.addBarChart(data, x, y, width, height, options)
```

Chart options: `:title`, `:colors` (array), `:showValues` (true/false)

### Line Chart

```ring
svg.addLineChart(data, x, y, width, height, options)
```

Chart options: `:title`, `:color`

### Pie Chart

```ring
svg.addPieChart(data, cx, cy, radius, options)
```

Chart options: `:title`, `:colors`, `:showLegend`

### Donut Chart

```ring
svg.addDonutChart(data, cx, cy, outerR, innerR, options)
```

Chart options: `:title`, `:colors`, `:centerText`

**Data format:**
```ring
data = [
    :labels = ["A", "B", "C"],
    :values = [10, 20, 30]
]
```

**Example:**
```ring
data = [:labels = ["Jan", "Feb", "Mar"], :values = [30, 45, 60]]
svg.addBarChart(data, 20, 20, 360, 260, [:title = "Monthly Trend", :showValues = true])
```


## Diagrams

### Flowchart

```ring
svg.addFlowchartBox(text, x, y, width, height, options)
svg.addConnector(x1, y1, x2, y2, options)
```

Box options: `:type` (`"rect"`, `"rounded"`, `"diamond"`, `"oval"`, `"parallelogram"`), `:fill`, `:textColor`

Connector options: `:type` (`"line"`, `"elbow"`, `"curve"`), `:arrow` (true/false)

### Org Chart

```ring
svg.addOrgChartBox(name, title, x, y, width, height, options)
```

Options: `:fill`


## Icons

```ring
svg.addCheckmark(x, y, size, options)   # options: :color
svg.addCross(x, y, size, options)
svg.addPlus(x, y, size, options)
svg.addMinus(x, y, size, options)
svg.addArrowIcon(x, y, size, direction, options)
```

Directions for `addArrowIcon`: `"up"`, `"down"`, `"left"`, `"right"`

```ring
svg.addCheckmark(20, 20, 40, [:color = "green"])
svg.addArrowIcon(80, 20, 40, "right", [:color = "blue"])
```


## Output

```ring
svg.save(filename)    # Save to file, returns true on success
svg.toString()        # Get SVG as a string
svg.toDataURI()       # Get as data URI
```



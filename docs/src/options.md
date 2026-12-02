---
title: Options reference
lead: The options list that every drawing function accepts.
---

Every drawing function accepts an `options` list as its final argument. Pass `NULL` to use all defaults.

## Style Options

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| `:fill` | color | `"black"` | Fill color |
| `:stroke` | color | `"none"` | Stroke color |
| `:strokeWidth` | number | `1` | Stroke width in pixels |
| `:strokeDash` | string | — | Dash pattern, e.g. `"5,3"` |
| `:strokeLineCap` | string | — | `"butt"`, `"round"`, `"square"` |
| `:strokeLineJoin` | string | — | `"miter"`, `"round"`, `"bevel"` |
| `:opacity` | 0–1 | — | Overall opacity |
| `:fillOpacity` | 0–1 | — | Fill opacity |
| `:strokeOpacity` | 0–1 | — | Stroke opacity |
| `:filter` | URL string | — | From `createBlurFilter` etc. |
| `:clipPath` | URL string | — | From `createCircleClip` etc. |
| `:markerEnd` | marker ID | — | From `createArrowMarker` etc. |
| `:markerStart` | marker ID | — | From `createArrowMarker` etc. |
| `:id` | string | — | Element `id` attribute |
| `:class` | string | — | Element `class` attribute |

## Transform Options

| Key | Type | Description |
|-----|------|-------------|
| `:transform` | string | Raw SVG transform (overrides all below) |
| `:translate` | `[x, y]` | Translate |
| `:rotate` | angle or `[angle, cx, cy]` | Rotate |
| `:scale` | factor or `[sx, sy]` | Scale |
| `:skewX` | angle | Skew on X axis |
| `:skewY` | angle | Skew on Y axis |

## Text-Specific Options

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| `:fontSize` | number | `14` | Font size |
| `:fontFamily` | string | `"Arial, sans-serif"` | Font family |
| `:fontWeight` | string | `"normal"` | `"normal"`, `"bold"`, `"lighter"` |
| `:fontStyle` | string | `"normal"` | `"normal"`, `"italic"`, `"oblique"` |
| `:textAnchor` | string | `"start"` | `"start"`, `"middle"`, `"end"` |
| `:dominantBaseline` | string | — | `"auto"`, `"middle"`, `"hanging"` |
| `:textDecoration` | string | — | `"underline"`, `"line-through"` |

**Important defaults:**
- `addLine` defaults `:stroke` to `"black"` when not specified (lines are invisible without a stroke).
- `addArc` defaults `:fill` to `"none"` and `:stroke` to `"black"`.
- All other shapes default `:fill` to `"black"` and `:stroke` to `"none"`.


## API Reference


---
title: Migration, tips and troubleshooting
lead: Move from version 1.x to 2.0, tips for drawing, and fixes for common problems.
---

## Migration guide (v1.x to v2.0)

| v1.x | v2.0 |
|------|-------|
| `svg.setFill("blue")` then `svg.addRect(...)` | `svg.addRect(..., [:fill = "blue"])` |
| `svg.setStroke("black", 2)` | Pass `:stroke = "black", :strokeWidth = 2` in options |
| `svg.noFill()` | Pass `:fill = "none"` in options |
| `svg.noStroke()` | Omit `:stroke` (default is `"none"`) |
| `svg.resetStyle()` | No-op; each call is already independent |
| `svg.setFillOpacity(0.5)` | Pass `:fillOpacity = 0.5` in options |
| `svg.setStrokeDash("5,3")` | Pass `:strokeDash = "5,3"` in options |
| `svg.setFont("Arial", 16)` | Pass `:fontFamily = "Arial", :fontSize = 16` in options |


## Tips

1. Pass `NULL` as options when you want all defaults.
2. Gradients and pattern URLs are plain strings; pass them as the `:fill` value.
3. Use `beginGroup` / `endGroup` to apply a shared transform or filter to many elements at once.
4. Filters can be performance-heavy; use them sparingly.
5. Use `setViewBox` to make SVGs scale responsively.


## Troubleshooting

| Issue | Solution |
|-------|----------|
| Shape invisible | Check `:fill` and `:stroke`; shapes with neither are not visible |
| Line not showing | `addLine` needs `:stroke`; it defaults to `"black"` but custom colors must be set |
| Colors not applying | Ensure colors are strings in quotes |
| Text cut off | Increase canvas size or adjust x/y position |
| Gradients not working | Ensure stops are in 0–100 range |
| File not saving | Check file path and write permissions |



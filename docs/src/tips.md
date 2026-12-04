---
title: Tips and troubleshooting
lead: Tips for drawing, and fixes for common problems.
---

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



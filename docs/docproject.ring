# The documentation of SVGLib, made with ringdoc:
#
#     cd docs
#     ringdoc build
#     ringdoc pdf
#     ringdoc check

aDocProject = [
	:name = "SVGLib",
	:tagline = "SVG graphics for Ring",
	:logo = "S",
	:description = "Create Scalable Vector Graphics (SVG) files in pure Ring: shapes, paths, text, gradients, patterns, filters, charts, diagrams and icons",
	:footer = "SVGLib - SVG graphics for Ring, made with ringdoc.",
	:source = "src",
	:output = "site",
	:root = "..",
	:pages = [
		["index","Overview","Start"],
		["getting-started","Getting started","Start"],
		["examples","Complete examples","Start"],
		["samples","Samples","Start"],
		["tips","Migration, tips and troubleshooting","Start"],
		["options","Options reference","API reference"],
		["api-shapes","Canvas, shapes, paths and text","API reference"],
		["api-effects","Gradients, patterns, filters and groups","API reference"],
		["api-charts","Charts, diagrams, icons and output","API reference"],
		["api-colors","Colors and constants","API reference"]
	]
]

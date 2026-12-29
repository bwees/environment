---
name: icon-design
description: Icon and logo design in the user's flat, rounded style. Use when making or changing an app icon, logo or favicon, or when writing the brief for an agent that will draw one.
---

# Icon design

Draw a **glyph**: a few chunky, solid shapes that say one thing and still read at 16 px.

Before you draw, open every image in [`examples/`](examples/). The user accepted these shapes. They set the bar for simplicity, weight and finish. Take the style from them, and take the subject and the colors from the project.

## Style

- **Flat.** Each shape is one solid fill. Depth, light and texture stay out: no gradients, shading, facets or shadows.
- **Rounded.** Round the outer corners and tips, with one radius family across the mark. Only an edge that a cut makes may stay crisp.
- **Separated by gaps.** Where two parts meet, leave a clear gap that shows the background, the same width everywhere. The gap does the work that an outline would do, so the mark has no outlines.
- **Chunky.** Use two to five large parts of similar visual weight. Remove each part that the mark can lose and still read.
- **Precise.** Build from lines, arcs and circles with true tangents. Center by eye, not only by numbers.

## Idea

- Start from what the product does or what its name means. A person who knows the product must see the link.
- The strongest marks join two things in one shape: a letter and an object, or two objects. One twist per mark.
- Keep the character. A clean mark can still be playful; an anonymous geometric symbol is as weak as a decorated one.
- Go past the stock symbol for the category and the icon-library glyph. The user rejects both as generic.
- The subject must read as itself at first look. For an animal or a real object, work from reference images and exaggerate the features that identify it.

## Color

- Use 1 to 4 colors in total, tile included. Fewer is better. A fifth color is a rare exception: keep it only when the colors look good together and the simpler version is weaker beside it.
- Default to one strong neutral (near-black or white) and one accent that pops. Put the accent on the part that carries the idea.
- Use more hues only when separate parts mean separate things, with one color for each part.
- Two strong hues that compete look odd, and mid-gray often makes a mark dull.
- The shape must also work in one color.
- Take the accent from the project palette if it has one. Otherwise propose it, because it can become the primary color of the UI.

## Process

Work in rounds. Each round ends with a numbered sheet and the user's pick.

1. **Brief.** Write down the product, its users, the meaning of the name, where the icon appears, the backgrounds it must work on, and what the user rejected before. If a parent brand has its own logo, share at most its palette. The rules in this file win over that logo's outlines, facets or corners.
2. **Concepts.** Sketch many, then finish six or more that differ in idea, not in color or detail. Hand-write clean SVG. Render all of them, look at them large and at 16 px, and ask what else each one looks like. Redraw or replace the weak ones. Done when you have looked at the final render of each and you would defend each one.
3. **Shape.** Make four or more variants of the pick. Change one named thing in each. Repeat until the user names one shape.
4. **Color.** Show eight or more colorways of the final shape, with the shape unchanged.
5. **Final.** Draw the chosen mark again as clean paths, then do the delivery checks.

Give each option an ID and keep it for the whole job, because the user steers by number ("a mix of 4a and 4b"). Show each option large, at 32 px and at 16 px, on white and on near-black. Give one line for the idea, name the weak points, and recommend one.

When the user rejects a round, fix the fault they named on the ideas they saw, and add new ideas beside them. A good idea can fail only because of its colors or its finish.

When you delegate the drawing, set a high reasoning effort, tell the agent to read this file, and point it at the examples. Quick, low-effort sets were rejected.

## Delivery checks

- The SVG has a square viewBox and only solid fills. A search for `gradient`, `filter`, `opacity`, `stroke` and `<text` finds nothing, or only strokes that you convert to paths.
- The count of different fills is 4 or less for each color scheme, or 5 with the reason stated.
- The outer corners are rounded, and the gaps are equal and still open at 32 px.
- At 16 px the silhouette reads. If fine detail closes, make a simpler favicon version.
- Each fill has at least 3:1 contrast on every background that the brief names.
- The brief decides between a tile and a transparent glyph, and between one mark and a light and dark pair. If it does not say, keep the design free of that limit and state what you chose.
- A web search for the idea in words shows no near copy in the same field. Report the nearest logos.
- You looked at the final render at full size: no bumps, kinks, stubs or clipped edges.

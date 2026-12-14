# 2. Derive dark colours by default

Status: accepted

## Context

`graph_html` redraws Graphviz's default black in the page's text colour and drops its white background, so a drawing follows a theme's light and dark schemes.
Colours the drawing sets itself, such as a node's fill, were kept unless `dark` gave each a counterpart, or `dark="auto"` derived one by flipping its lightness.
Each counterpart is drawn with CSS `light-dark()`, which the browser resolves by the `color-scheme` the page declares.

`Graph` ([#13](https://github.com/jmarshrossney/dotdoc/issues/13)) puts the same drawing in notebooks, which are more likely than documentation pages to show drawings nobody chose colours for, such as Hamilton's own `display_all_functions()`.
With `dark=None`, those are pale boxes on a dark page, and Hamilton's white input nodes glare.

Zensical's dark scheme and marimo's dark theme declare `color-scheme: dark`.
Quarto's dark theme does not: it swaps in a dark stylesheet and marks `<body>` with the class `quarto-dark`.
A dark page that declares no scheme resolves `light-dark()` to the light colour, while text on a fill with a counterpart follows the page's light text colour: on such a page, `"auto"` draws light text on light fills.

dotdoc had no users but its author when this was decided, and every call relying on the old default drew a drawing with no chosen dark colours.

## Decision

1. **`dark` defaults to `"auto"`, in `graph_html` and in `Graph` alike.**
   `Graph`'s fields are `graph_html`'s keyword arguments with the same defaults, and a test keeps them equal.
2. **`dark` is ignored when `theme_colours` is off**, instead of raising, so that `theme_colours=False` works without also passing `dark=None`.
3. **dotdoc's stylesheet declares `color-scheme: dark` under Quarto's `quarto-dark` class**, as Quarto is one of the few tools dotdoc supports by name.
4. **Any other page that misdraws `"auto"` is documented, not worked around**: `dark=None` is the remedy, and the default stays.

## Consequences

- A drawing follows Zensical's, marimo's and Quarto's dark schemes, fills included, with no arguments.
- On a light page, or one declaring no scheme, the drawing is unchanged.
- On a dark page declaring no scheme, text on filled nodes is unreadable unless the caller passes `dark=None`.
  Where this happens, such as in JupyterLab or VS Code notebooks, is to be found and documented.
- Drawings that relied on the old default change in a dark scheme; `dark=None` restores them.
- `"auto"` flips only hex colours and white: named colours such as `lightyellow` stay as drawn, and white becomes pure black.

## Alternatives considered

- **Keep `None` everywhere.**
  Readable on any page, but every drawing without chosen dark colours glares in a dark scheme unless its caller passes `dark="auto"`, as most callers already did.
- **`"auto"` for `Graph` only.**
  The same drawing would look different from `Graph(drawing)` and `graph_html(drawing)`, and `Graph` would need a sentinel default that depends on `theme_colours`.

# Style guide

The demo's look. It has no assets: Godot draws everything.

- Screen: 1152 × 648, Godot's default, scaled to fit any screen with its shape kept (stretch mode
  `canvas_items`, aspect `keep`), so it plays on a phone.
- Background: Godot's default grey (#4d4d4d).
- Player: a 40 × 40 light grey box (#e6e6e6), starting 20 pixels from the left. Goal: a 10 × 60
  green bar (#4dcc66), centred on the screen (x 571 to 581, y 294 to 354). The box runs along the
  goal's bottom edge, so it stops against the goal.
- Text: Godot's built-in font at its default size, at the top left. Words, not symbols: the
  built-in font has no arrow glyph, so "→" drew as an empty box (Ludwright, step 2.9a).
- Renderer: Compatibility (`gl_compatibility`), the one Godot's web export runs.

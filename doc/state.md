# State variables

The review of `PORTS.md` of `ia-atmos/lang` (section 2), on
2026-12-16: a `var` or a field that is only read by an `if` or a
`match` to decide what to do next is a state variable, and must go.

pico-slides is a program of its own, not a port: there is no original
to compare with. This lists what was found in the Atmos code
(`src/slides.atm`, `src/main.atm`), what was removed, and what is left,
each with what would remove it.

## Removed

| Was | Where | Now | Commit |
|---|---|---|---|
| `fs`, the fullscreen flag, toggled by F | `Play` | a task that awaits F, turns it on, awaits F, turns it off; outside the loop of layouts, so a new layout does not reset it | 6b46f0e |
| `m`, "inside a code span" | `rich_parse` | the span is an inner loop up to the next `` ` `` | 9a7a9fc |
| `seen`, "a non-blank was seen" | `rich` | the blanks that start a line are counted in a pass of their own | c4fdcea |
| `word == nil`, "a word is open" | `rich` | a word is a list, possibly empty: its length is data | c4fdcea |
| `V.step`, read by every frame at every `:draw` | `draw`, `Frame` | each drawing is a task (`Shown`) that awaits `:step [n]` with `n` at or past its step, and draws until `n` falls below it; `Play` and `Export` emit `:step` | acacce6 |

## Left, as data

These are read by an `if`, but what they hold is data, not the place
in a sequence of behavior.

| Variable | Where | Why it is data | What would remove it |
|---|---|---|---|
| `cur`, `step` | `Play` | the slide and the step shown: the user moves both ways, and to the first and last, so they are a position in a list, an index | nothing; a sequence of awaits cannot go back |
| `b`, `ital` | `rich_parse` | the style in effect, which goes into each segment (`face()`); markers toggle it, and may overlap (`**a *b** c*`) | a recursive parser, a call per span; but overlapping or unclosed markers would then parse differently; kept as data (the author, #116: 1) |
| `L.ctr` | `kid` | the number of the last step given in a slide, which numbers the next one | nothing; it is a counter of numbering |
| `n`, `num`, `nmark` | `check`, `flat`, `lay_list_at` | numbering of slides and of marks | nothing |
| `k`, `ind`, `lead` | parsers, `wrap` | indexes into a text | nothing |
| `cur`, `curw`, `runs`, `x`, `word`, `piece` | `wrap`, `rich` | the line or word being built and its width | nothing |
| `pts`, `bysize` | `points` | a cache of point sizes, by font and height | nothing |
| `quit`, `go` | `Play` | the value of a `par` and of a loop: how a block ended | nothing; this is the value of a task, as `PORTS.md` asks |

`doc.aspect` is read by an `until` at each resize of the window: a
field of the document, constant while it plays.

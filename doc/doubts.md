# Doubts

Doubts of the general review of 2026-12-18 (atmos), each decided on the
conservative side, as asked, for the author to check at the end.

## 1. `cur` and `step` of `Play` stay as an index

- What: `PORTS.md` 0.1 says that the state is where the code is. `Play`
  keeps the slide and the step shown in two variables.
- Options: (A) keep them as data, an index into the list of slides;
  (B) one label per slide, with `goto`s for the way back, `Home` and `End`.
- Choice: A.
- Why: the reader moves both ways and jumps to the ends, so the slide is
  a position in a list; (B) would compute the `goto` from the same
  index. The levels (a layout, a slide, a step) are nestings
  (`doc/play-labels.md`). The author kept them on 2026-12-16
  (`doc/state.md`).

## 2. `b` and `ital` of `rich_parse` stay

- What: two flags toggled by the markers of a rich text.
- Options: keep them as data, or a recursive parser.
- Choice: keep them. The author decided it (#116: 1, 2026-12-17).

## 3. The labels of `Shown` and of the fullscreen are not read by anyone

- What: `::hidden::`, `::shown::`, `::windowed::`, `::fullscreen::` name
  the phases (`PORTS.md` 0.1), but no code tests them with `??`.
- Options: (A) keep them, as names of the phases; (B) leave them out until
  something reads them.
- Choice: A.
- Why: `PORTS.md` 0.1 asks that a phase have its label; they cost nothing
  and document the machine (`doc/shown-labels.md`,
  `doc/fullscreen-labels.md`).

## 4. A label goes on a line of its own

- What: `::hidden:: await ...` on one line is a compile error
  (`sequence error : expected ';' or new line`); the example of
  `PORTS.md` 0 writes `::stance:: loop { ... }` on one line.
- Choice: a label on its own line.
- Reported to `atmos`: the example of `PORTS.md` 0 does not compile as
  written, or the parser should accept it.

## 5. `pico-height` does not apply to `rect` of a document

- What: `IDIOMS.md` `pico-height` (sizes by height) hits `rect=['%', ...,
  w=0.15]` in `tst/theme.atm`, and `pct()` of `src/slides.atm`.
- Choice: no change.
- Why: `rect` is a field of the document of pico-slides, in `'%'` of the
  slide, where the writer chooses `w` or `h`; changing a test would change
  its image. `pct()` gives the exact rectangle of a frame, computed by the
  layout, with both `w` and `h` (an image keeps its proportion there).

## 6. `fit` becomes a tag where it enters

- What: the option `--fit` came as a text and was passed to pico as such.
- Choice: `to.tag(fit, :name)` once, in `src/main.atm`, after the check
  with `is.deep` (`IDIOMS.md`: text is converted where it enters).

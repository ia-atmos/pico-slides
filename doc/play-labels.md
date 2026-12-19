# Play: layouts, slides and steps

`Play` has three levels, each a nesting:

1. A layout, for a size of the world. A resize with no `aspect` ends it,
   and the next one is made.
2. A slide, `cur`, with its frames spawned. A key that leaves the slide
   ends it, and the next slide is spawned.
3. A step of the slide, `step`, shown by `:step [n]`.

| From | Event | To |
|---|---|---|
| layout | `:window.resize`, with `aspect` | the same layout, `:world` emitted |
| layout | `:window.resize`, no `aspect` | a new layout, the same `cur` |
| slide, step < steps | Right, Down, Space, PageDown | the same slide, step + 1 |
| slide, step = steps, not the last | Right, Down, Space, PageDown | slide + 1, step 0 |
| slide, step > 0 | Left, Up, Backspace, PageUp | the same slide, step - 1 |
| slide, step = 0, not the first | Left, Up, Backspace, PageUp | slide - 1, its last step |
| slide | Home | the first slide, step 0 |
| slide | End | the last slide, its last step |
| any | Escape, Q | `Play` ends |

```
task Play (doc, fit) {
    var cur, step
    par :any {
        ...                                     ;; fullscreen (fullscreen-labels.md)
    } with {
        loop {                                  ;; a layout
            val quit = par :any {
                loop { await :window.resize ; until !doc.aspect ; emit :world }
                false                           ;; a new layout
            } with {
                loop {                          ;; a slide
                    pin slide = spawn Frame(V, frames@cur)
                    emit :step [step]
                    val go = loop e on :key.dn {
                        ...                     ;; a step: set step, emit :step [step]
                        ...                     ;; a slide: set cur, step ; break :go
                        ...                     ;; Escape, Q: break :quit
                    }
                    until go == :quit
                }
                true
            }
            until quit
        }
    }
}
```

## Why `cur` and `step` stay

They are a position in a list that the reader moves both ways, and to
the first and the last: an index, data (`doc/state.md`). A sequence of
labels can only go forward: the deck would need one label per slide,
and `Home`, `End` and the way back would be `goto`s computed from the
same index. The structure keeps the levels as nestings (a layout, a
slide, a step), and the index says which slide and which step.

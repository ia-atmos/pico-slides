# Shown: a drawing that appears at its step

A frame, or a dot of a list, is drawn from its `step` on (`anim=true`).
The step shown comes as the event `:step [n]` (`Play`, `Export`).

| From | Event | To |
|---|---|---|
| `::hidden::` | `:step [n]`, `n >= step` | `::shown::` |
| `::shown::` | `:step [n]`, `n < step` | `::hidden::` |
| `::shown::` | `:world` (new size) | `::shown::`, with its drawing made again |
| any | the frame ends (a new slide, a new layout) | gone |

```
task Shown (step, make, V, x) {
    loop {
        ::hidden::
        await :step -> filter \{ it@0 >= step }
        ::shown::
        watching :step -> filter \{ it@0 < step } {
            loop {
                pin ops = make(V, x)
                watching :world {
                    loop on :draw { paint(ops) }
                }
            }
        }
    }
}
```

No field holds the visibility: it is the place in the loop. Before
2026-12-16 every frame read `V.step` at every `:draw`.

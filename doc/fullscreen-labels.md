# Fullscreen: F turns it on and off

| From | Event | To |
|---|---|---|
| `::windowed::` | `:key.dn [char='f']` | `::fullscreen::` |
| `::fullscreen::` | `:key.dn [char='f']` | `::windowed::` |

```
par :any {
    loop {
        ::windowed::
        await :key.dn &[char='f']
        pico.set.app &[ fullscreen=true ]
        ::fullscreen::
        await :key.dn &[char='f']
        pico.set.app &[ fullscreen=false ]
    }
} with {
    ...                 ;; the layouts and the slides
}
```

It is a branch of its own, outside the loop of layouts: a new layout
(the window changes its size when it goes fullscreen) does not reset
it. Before 2026-12-16 it was the flag `fs`.

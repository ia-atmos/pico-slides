# The tests of tst/run.sh.

shots layout   layout.slides   960 540  8 4:dn:Arrow.Right,6:dn:Arrow.Right             2 5 7
shots text     text.slides     960 540 10 4:dn:Arrow.Right,6:dn:Arrow.Right,8:dn:Arrow.Right  2 5 7 9
shots image    image.slides    960 540  8 4:dn:Arrow.Right,6:dn:Arrow.Right             2 5 7
shots list     list.slides     960 540  8 4:dn:Arrow.Right,6:dn:Arrow.Right             2 5 7
shots sections sections.slides 960 540 12 3:dn:Arrow.Right,5:dn:End,7:dn:Arrow.Left,9:dn:Home,10:dn:Arrow.Left  2 4 6 8 11
RESIZE=3:400:200
FIT=bars
shots aspect-resize aspect.slides 800 400 6 -                         2 5
FIT=bars
shots aspect   aspect.slides   800 400  3 -                                 2
shots stretch  stretch.slides  800 400  3 -                                 2
shots names    names.slides    960 540  6 3:dn:Arrow.Right                        2 5
shots anim     anim.slides     960 540 31 3:dn:Arrow.Right,5:dn:Arrow.Right,7:dn:Arrow.Right,9:dn:Arrow.Right,11:dn:Arrow.Right,13:dn:Arrow.Right,15:dn:Arrow.Right,17:dn:Arrow.Right,19:dn:Arrow.Right,21:dn:Arrow.Left,23:dn:Arrow.Left,25:dn:Arrow.Left,27:dn:End,29:dn:Home  2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
shots box      box.slides      960 540  3 -                                 2
shots rich     rich.slides     960 540  6 3:dn:Arrow.Right                        2 5
shots marks    marks.slides    960 540  5 3:dn:Arrow.Right                        2 4
shots toc      toc.slides      960 540 14 3:dn:Arrow.Right,5:dn:Arrow.Right,7:dn:Arrow.Right,9:dn:Arrow.Right,11:dn:Arrow.Right  2 4 6 8 10 12
shots theme    theme.slides    960 540  3 -                                 2
shots builtin  builtin.slides  640 360  3 -                                 2
shots square   layout.slides   500 500  3 -                                 2

# a resize of the window lays out again
RESIZE=3:500:500
shots resize   layout.slides   960 540  6 -                                 2 5

# the examples
shots tour     ../exs/tour/tour.slides 960 540 20 3:dn:Arrow.Right,5:dn:Arrow.Right,7:dn:Arrow.Right,9:dn:Arrow.Right,11:dn:Arrow.Right,13:dn:Arrow.Right,15:dn:Arrow.Right,17:dn:Arrow.Right  2 4 6 8 10 12 14 16 18
shots program  ../exs/program/main.atm - - 6 3:dn:Arrow.Right                     2 5

refuse overflow-height  "slides : slide 1 > 0:Row > 1:Col > 0:text : text does not fit : height exceeds by"
refuse overflow-width   "slides : slide 1 > 0:Row > 6:text : text does not fit : width exceeds by"
refuse overflow-nowrap  "slides : slide 1 > 0:text : text does not fit : width exceeds by"
refuse overflow-list    "slides : slide 1 > 2:List : text does not fit : height exceeds by"
refuse overflow-second  "slides : slide 2 > 0:text : text does not fit"
refuse unknown-field    "slides : slide 1 > 0:text : unknown field : colour"
refuse unknown-block    "slides : slide 1 > 0:Grid : unknown block : :Grid"
refuse unknown-group    "slides : slide 1 > 0:text : invalid color : unknown field : front"
refuse bad-color        "slides : slide 1 > 0:text : invalid color.fg : expected color"
refuse bad-anchor       "slides : slide 1 : invalid anchor"
refuse bad-rect         "slides : slide 1 > 0:text : invalid rect : expected both x and y, or none"
refuse bad-rect-mode    "slides : slide 1 > 0:text : invalid rect : expected ['%', ...]"
refuse bad-anim         "slides : slide 1 > 0:List : invalid anim : expected true or false"
refuse anim-in-text     "slides : slide 1 > 0:text : unknown field : anim"
refuse box-two          "slides : slide 1 > 0:Box : expected a single block"
refuse box-border       "slides : slide 1 > 0:Box : invalid border : unknown field : width"
refuse bad-wrap         "slides : slide 1 > 0:text : invalid wrap : expected true or false"
refuse bad-title        "slides : slide 1 : invalid title : expected string, :text, or :text.rich"
refuse font-size-zero   "slides : slide 1 > 0:text : invalid font.size : expected positive number"
refuse bad-mark         "slides : slide 1 > 0:List : invalid mark : expected :dot, :none, :num, :alpha, or a string"
refuse contents-block   "slides : slide 1 > 0:Contents : unknown block : :Contents"
refuse bad-toc          "slides : :Slides : invalid toc : expected true or false"
refuse bad-span         "slides : slide 1 > 0:text : invalid span"
refuse bad-aspect       "slides : :Slides : invalid aspect : expected [w, h]"
refuse fit-in-doc       "slides : :Slides : unknown field : fit"
refuse slide-in-block   "slides : slide 1 > 0:Row > 0:Slide : unknown block : :Slide"
refuse block-in-slides  "slides : :Slides > 0 : expected :Slide or :Section"
refuse block-in-section "slides : :Slides > 0:Section > 0 : expected :Slide"
refuse section-no-title "slides : :Slides > 0:Section : invalid title : expected string"
refuse kids-in-leaf     "slides : slide 1 > 0:text : expected a single string"
refuse no-image         "slides : slide 1 > 0:image : file not found : nothing.png"
refuse no-font          "slides : :Slides : invalid font.file : file not found : nothing.ttf"
refuse not-slides       "slides : document : expected :Slides [...]"
refuse list-image       "slides : slide 1 > 0:List > 1:image : a :image in a :List needs a height (rect.h)"
refuse undefined-name   "invalid load : line 1 : undefined name : LOGO"

# PDF: a page for each slide
pdf pdf-tour   9 ../exs/tour/tour.slides
pdf pdf-lp1    9 ../exs/lp1/lp1-02-c.slides 1024 768
pdf pdf-slides 4 sections.slides 640 360

# the command line
cli  fit-no-equal  "(with =)"            --fit bars aspect.slides
cli  fit-bad       "invalid fit"         --fit=crop aspect.slides

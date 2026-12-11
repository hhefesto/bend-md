# md: Markdown in Bend

Two readers of Markdown, each with the HTML its model writes:

- `Md.bend`: GitHub's markdown (cmark-gfm), as cmark writes it.
- `Cm.bend`: CommonMark (the spec, 0.31.2), as commonmark-hs (Hackage
  `commonmark` 0.2.6.1) writes it; with `safe`, as xpsOasis's
  `Xpsoasis.Markdown` (its `SafeHtml`) does.

## Cm: CommonMark, as commonmark-hs writes it

**What it means.** A text means the tree the spec gives it: blocks
(`cm.B`: paragraphs, headings, code, HTML blocks, rules, quotes, lists and
their items) whose paragraphs and headings hold inlines (`cm.I`: text, code,
breaks, emphasis, strong, links, images, raw HTML), with the reference
definitions the text makes. `cm.read` reads the tree (`cm.Doc`);
`cm.html(safe, doc)` writes it as commonmark-hs's `Html` does (a tight
list's paragraphs bare, link targets through its escapeURI, `<ol start>`
only past 1); `cm.headings(doc)` gives the headings' levels and plain text
(xpsOasis's `markdownSubtitles` keeps the level-2 ones).

With `safe` (xpsOasis's `SafeHtml`): raw HTML, inline or a block, is written
as text (a block as a paragraph of it), a link or image target with a scheme
other than http, https or mailto is emptied, and each heading has the id its
plain text makes, spaces as dashes.

**The machine.** Blocks are read a line at a time, as the spec's appendix
does: each open block takes what it needs of the line's start, a new block
may start, the rest goes to the innermost; a list is loose when a blank line
parts its items or two blocks in one, counted as commonmark-hs counts them.
A paragraph's inlines are read a character at a time onto a stack of nodes,
runs of `*` and `_`, and brackets; a `]` makes a link of what is above its
bracket, and the runs are paired by the spec's process_emphasis. Every loop
is total: fuel bounds it.

**Checked**, not proved: `test/Oracle.bend` against xpsOasis's Haskell
backend (POST /b/wiki/preview): the spec's 652 examples and 54 of xpsOasis's
own, 706 of 706 the same bytes (`nix flake check`'s `commonmark`).

**Where it is not commonmark-hs**, by choice (`Cm.bend`'s header): a text
that does not end with a line end is read as if it did (commonmark-hs leaves
an empty `<p></p>` after a last heading or fence, reads a last `***` as text
and writes a last HTML block without its line end); the text is not put in
NFC first; reference labels fold case in Latin, Greek and Cyrillic. Which
characters are letters, marks or numbers is bend-text's `Uni.bend`, GHC's.

`Ent.bend` is HTML5's 2125 named entities, made from commonmark-hs's own
table by `gen/Entities.bend`:
`bend gen/Entities.bend -o gen-ent && ./gen-ent PATH/Entity.hs > Ent.bend`.

**Using it.** `import ../bend-md/Cm.bend as C` (or from the hub, below), then
`C.cm.html(True{}, C.cm.read(text))`. It imports Base, `Ent.bend` and
bend-text's `Text.bend` (`../bend-text/`).

## Md: GitHub's markdown (cmark-gfm)

**What it means.** A text means the tree CommonMark's spec gives it, with
GitHub's tables, strikethrough, autolinks (www., http(s)://, ftp://, bare
e-mail addresses) and task lists: blocks (`md.B`: paragraphs, headings, code,
quotes, lists and items, rules, tables, HTML blocks) of inlines (`md.I`:
text, code, breaks, emphasis, strong, strikethrough, links). `md.parse` reads
the tree; `md.html` writes it as cmark's HTML renderer does (text escaped,
link targets %-encoded as houdini does, a tight list's paragraphs bare).

Raw HTML is not passed through: an HTML block is written as a code block of
its text, inline HTML as text (what mugen-web's Render.hs does to
cmark-gfm's tree), so nothing in a text becomes markup it did not mean.

**The machine.** Blocks are read a line at a time into a step (`md.BS`)
that holds a container's lines still to read; inlines a character at a time
into tokens (`md.lex`), then CommonMark's process_emphasis on a stack
(`md.emph`), then GitHub's e-mail links (`md.mails`). Both readers are
total: fuel bounds their steps.

**Checked**, not proved: the page's HTML against the Haskell backend's
(cmark-gfm) on the test chat, by `server/test/compare.sh`: every message of
19 pages of 200 items and the others it asks for, the same bytes. Not
covered: reference links and footnotes, the full HTML5 entity table (44
named entities), a few lazy-continuation corners.

**Laws** (`PROPOSED.bend`, proved in `PROOF.bend`, `--verdict` too):
`esc_inert`, escaped text is inert: whatever a message holds, what `md.esc`
writes of it has no `<`, `>` or `"` of its own (as inert as what follows
it), so text shown as text never becomes markup. Its proof takes each
character's four tests (`&`, `<`, `>`, `"`) as they come out, the 16 cases
computed. Mutants (`./mutants.sh`): quote-passes, lt-written-as-is,
each caught. Not yet: that the HTML is cmark-gfm's (checked by
compare.sh), that link targets are inert too.

## This repository

Written for mugen-app (mugen's chat in a browser) as part of its Bend
backend, which replaced a Haskell one: a mention above of `backend/`,
`server/` or `server/test/compare.sh` is that app's. The libraries written
with it: [bend-wire](https://github.com/hhefesto/bend-wire), [bend-route](https://github.com/hhefesto/bend-route), [bend-json](https://github.com/hhefesto/bend-json), [bend-files](https://github.com/hhefesto/bend-files), [bend-sha2](https://github.com/hhefesto/bend-sha2), [bend-radix](https://github.com/hhefesto/bend-radix), [bend-text](https://github.com/hhefesto/bend-text), [bend-time](https://github.com/hhefesto/bend-time), [bend-entropy](https://github.com/hhefesto/bend-entropy), [bend-bcrypt](https://github.com/hhefesto/bend-bcrypt), [bend-bucket](https://github.com/hhefesto/bend-bucket).

**Using it.** Bend imports by path: clone this repository as `bend-md/`
beside your code, with the ones it imports beside it (`bend-text/`),
and import it: `import ../bend-md/Md.bend as X`. In a Nix build, copy the flake's
source (or its `packages.default`) there.

**Checks** (`nix flake check`, with the pinned Bend 2.0.39):
`bend PROOF.bend --verdict` (its laws, rechecked by the BendTT kernel);
`./mutants.sh` (each mistake in `probe/mutants/` caught by the laws);
`bend FILE.bend --check-only` on each module.

**License**: MIT (`LICENSE`).

## From the Bend hub

Published as `hhefesto-markdown@1.2.0.0` (`0xdb1a48217ce90c2b3cea359bdd495c4e`,
public and permanent, MIT), the package `nix build .#hub` makes
(`checks.hub` checks it alone, under --verdict, beside the hub's
`hhefesto-text@1.1.0.0`, which its Md.bend and Cm.bend import):

```python
import hhefesto-markdown@1.2.0.0/Cm.bend as C
```

Every module is in it at the path it has here (`hub/Package.bend`, its
entry, imports them all). Version 1.0.0.0 (2026-11-22) has Md.bend alone;
1.1.0.0 (`0x5669ebce18a2cf0f90eecf1cb877185d`) Cm.bend with its own classes.
Fetched from the hub into an empty `BEND_LIB`, it checks and runs under
Bend 2.0.39 (2026-12-11). To publish a new version, in a writable copy of
`nix build .#hub`: `bend Package.bend --publish hhefesto-markdown@VERSION`
(after `bend login`).

import Base
import ./Ent.bend as E

# Cm: CommonMark (the spec, 0.31.2) read into a tree of blocks and inlines,
# and the tree written as HTML as commonmark-hs (Hackage `commonmark`
# 0.2.6.1) writes it; with `safe`, as Xpsoasis.Markdown's SafeHtml does:
# raw HTML shown as text, link targets with a scheme other than http, https
# or mailto emptied, and every heading given the id its text makes (spaces
# as dashes).
#
# What it means: a text means the tree the spec gives it. The blocks are
# read a line at a time, as the spec's appendix (and commonmark.js) does:
# the open blocks each take what they need of the line's start, a new block
# may start, the rest goes to the innermost; a list is loose when a blank
# line parts its items, or two blocks in one, as commonmark-hs counts them
# (the blank lines each block saw). The inlines of a paragraph are read a
# character at a time into a stack of nodes, runs of * and _ and brackets;
# a "]" makes a link of the nodes since its bracket, and the runs are
# paired by the spec's process_emphasis.
#
# Where it is not commonmark-hs, by choice:
# - A text that does not end with a line end is read as if it did (the
#   spec's reading; commonmark-hs 0.2.6.1 reads its last line differently:
#   a "***" there is text, a heading or fence there leaves an empty
#   paragraph after it, and an HTML block there has no line end).
# - The text is not put in Unicode's NFC first.
# - Which characters are letters, digits or marks (for * and _, and safe
#   mode's schemes): exact in ASCII and Latin-1; past them, all but the
#   punctuation and symbol blocks (cm.word).
# - Case folding (reference labels): Latin, Greek and Cyrillic (cm.fold).
#
# The parts and what can run at once: a document's blocks are read one
# line after another (each line depends on the blocks the lines before it
# left open: nothing to share out); once read, each paragraph's and
# heading's inlines are read and written on their own, so `cm.html`'s
# blocks are independent work.
#
# Every def is prefixed `cm.`.

# Basics
# ------

def cm.if(-A: Data, b: Bool, t: Unit -> A, e: Unit -> A) -> A:
  match b:
    case True{}:
      t(Unit{})
    case False{}:
      e(Unit{})

def cm.c1(+c: U32) -> String:
  SCon{Chr{c}, ""}

# the first character (0 at the end: a text never holds 0, as it is read
# as U+FFFD)
def cm.hd(s: String) -> U32:
  match s:
    case SNil{}:
      0
    case SCon{Chr{c}, t}:
      c

def cm.tl(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{h, t}:
      t

def cm.sp(+c: U32) -> Bool:
  U32.is_eq(c, 32) || U32.is_eq(c, 9)

def cm.digit(+c: U32) -> Bool:
  U32.is_ge(c, 48) && U32.is_le(c, 57)

def cm.letter(+c: U32) -> Bool:
  (U32.is_ge(c, 65) && U32.is_le(c, 90)) || (U32.is_ge(c, 97) && U32.is_le(c, 122))

def cm.alnum(+c: U32) -> Bool:
  cm.digit(c) || cm.letter(c)

def cm.hexd(+c: U32) -> Bool:
  cm.digit(c) || (U32.is_ge(c, 65) && U32.is_le(c, 70)) || (U32.is_ge(c, 97) && U32.is_le(c, 102))

def cm.ascii.punct(+c: U32) -> Bool:
  (U32.is_ge(c, 33) && U32.is_le(c, 47)) || (U32.is_ge(c, 58) && U32.is_le(c, 64)) || (U32.is_ge(c, 91) && U32.is_le(c, 96)) || (U32.is_ge(c, 123) && U32.is_le(c, 126))

# white space as the spec's links and tags take it: space, tab, line end
# (and the form feed and vertical tab)
def cm.ws(+c: U32) -> Bool:
  U32.is_eq(c, 32) || U32.is_eq(c, 9) || U32.is_eq(c, 10) || U32.is_eq(c, 11) || U32.is_eq(c, 12) || U32.is_eq(c, 13)

# Unicode white space (Haskell's isSpace)
def cm.uspace(+c: U32) -> Bool:
  cm.ws(c) || U32.is_eq(c, 160) || U32.is_eq(c, 5760) || (U32.is_ge(c, 8192) && U32.is_le(c, 8202)) || U32.is_eq(c, 8239) || U32.is_eq(c, 8287) || U32.is_eq(c, 12288)

# the text's spaces and tabs at its start dropped
def cm.ltrim(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, +t}:
      cm.if(String, cm.sp(c), u => cm.ltrim(t), u => SCon{Chr{c}, t})

# white space (cm.uspace) at both ends dropped
def cm.ltrim.u(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, +t}:
      cm.if(String, cm.uspace(c), u => cm.ltrim.u(t), u => SCon{Chr{c}, t})

def cm.strip(+s: String) -> String:
  String.reverse(cm.ltrim.u(String.reverse(cm.ltrim.u(s))))

def cm.blank.s(s: String) -> Bool:
  match s:
    case SNil{}:
      True{}
    case SCon{Chr{+c}, +t}:
      cm.sp(c) && cm.blank.s(t)

# how many c the text starts with
def cm.count(s: String, +c: U32) -> Nat:
  match s:
    case SNil{}:
      0n
    case SCon{Chr{+x}, t}:
      cm.if(Nat, U32.is_eq(x, c), u => 1n+cm.count(t, c), u => 0n)

def cm.has(s: String, +c: U32) -> Bool:
  match s:
    case SNil{}:
      False{}
    case SCon{Chr{+x}, t}:
      U32.is_eq(x, c) || cm.has(t, c)

# A piece read, and what follows it
type cm.Got is Data:
  cm.Got{+a: String, +rest: String}

def cm.got.cons(+h: Char, g: cm.Got) -> cm.Got:
  match g:
    case cm.Got{a, r}:
      cm.Got{SCon{h, a}, r}

def cm.span.at(take: Bool, +h: Char, +t: String, more: Unit -> cm.Got) -> cm.Got:
  match take:
    case True{}:
      cm.got.cons(h, more(Unit{}))
    case False{}:
      cm.Got{"", SCon{h, t}}

# the characters while ok, at most max of them: them and what follows
def cm.span(~ok: @+c:U32 -> Bool, max: Nat, s: String) -> cm.Got:
  match max s:
    case 0n x:
      cm.Got{"", x}
    case 1n+m SNil{}:
      cm.Got{"", ""}
    case 1n+m SCon{Chr{+c}, +t}:
      cm.span.at(ok(c), Chr{c}, t, u => cm.span(~ok, m, t))

def cm.got.a(g: cm.Got) -> String:
  match g:
    case cm.Got{a, r}:
      a

def cm.got.rest(g: cm.Got) -> String:
  match g:
    case cm.Got{a, r}:
      r

# Entities
# --------

def cm.code.point(+n: Nat) -> String:
  Bool.pick(String, Nat.is_eq(n, 0n) || Nat.is_gt(n, 1114111n) || (Nat.is_ge(n, 55296n) && Nat.is_le(n, 57343n)), SCon{Chr{65533}, ""},
    SCon{Chr{U32.from_nat(n)}, ""})

def cm.hexval(s: String, +n: Nat) -> Nat:
  match s:
    case SNil{}:
      n
    case SCon{Chr{+c}, +t}:
      cm.hexval(t, Nat.add(Nat.mul(n, 16n), U32.to_nat(Bool.pick(U32, U32.is_le(c, 57), (c - 48 : U32), Bool.pick(U32, U32.is_le(c, 70), (c - 55 : U32), (c - 87 : U32))))))

def cm.decval(s: String, +n: Nat) -> Nat:
  match s:
    case SNil{}:
      n
    case SCon{Chr{+c}, +t}:
      cm.decval(t, Nat.add(Nat.mul(n, 10n), U32.to_nat((c - 48 : U32))))

def cm.ent.close(ok: Bool, v: String, rest: String) -> Maybe<&2, cm.Got>:
  match ok rest:
    case True{} SCon{Chr{59}, t}:
      Some{cm.Got{v, t}}
    case x y:
      None{}

def cm.ent.num(g: cm.Got, hex: Bool) -> Maybe<&2, cm.Got>:
  match g hex:
    case cm.Got{+ds, r} True{}:
      cm.ent.close(Bool.not(String.is_empty(ds)), cm.code.point(cm.hexval(ds, 0n)), r)
    case cm.Got{+ds, r} False{}:
      cm.ent.close(Bool.not(String.is_empty(ds)), cm.code.point(cm.decval(ds, 0n)), r)

def cm.ent.named.at(m: Maybe<&2, String>, rest: String) -> Maybe<&2, cm.Got>:
  match m:
    case None{}:
      None{}
    case Some{v}:
      cm.ent.close(True{}, v, rest)

def cm.ent.named(g: cm.Got) -> Maybe<&2, cm.Got>:
  match g:
    case cm.Got{+name, r}:
      cm.if(Maybe<&2, cm.Got>, String.is_empty(name) || Bool.not(U32.is_eq(cm.hd(r), 59)), u => None{},
        u => cm.ent.named.at(E.ent.lookup(name), r))

# what an entity after "&" stands for (&name; &#ddd; &#xhh;), and what
# follows its ";"
def cm.entity(s: String) -> Maybe<&2, cm.Got>:
  match s:
    case SCon{Chr{35}, SCon{Chr{+x}, +t}}:
      cm.if(Maybe<&2, cm.Got>, U32.is_eq(x, 120) || U32.is_eq(x, 88), u => cm.ent.num(cm.span(~cm.hexd, 6n, t), True{}),
        u => cm.ent.num(cm.span(~cm.digit, 7n, SCon{Chr{x}, t}), False{}))
    case x:
      cm.ent.named(cm.span(~cm.alnum, 32n, x))

# backslash escapes and entities replaced by what they stand for (in link
# targets, titles and info strings)
def cm.unesc.amp(m: Maybe<&2, cm.Got>, +t: String, more: String -> String) -> String:
  match m:
    case Some{cm.Got{v, r}}:
      String.append(v, more(r))
    case None{}:
      SCon{Chr{38}, more(t)}

def cm.unesc(+fuel: Nat, s: String) -> String:
  match fuel s:
    case 0n x:
      x
    case 1n+f SNil{}:
      ""
    case 1n+f SCon{Chr{92}, SCon{Chr{+c}, +t}}:
      cm.if(String, cm.ascii.punct(c), u => SCon{Chr{c}, cm.unesc(f, t)}, u => SCon{Chr{92}, cm.unesc(f, SCon{Chr{c}, t})})
    case 1n+f SCon{Chr{38}, +t}:
      cm.unesc.amp(cm.entity(t), t, r => cm.unesc(f, r))
    case 1n+f SCon{h, t}:
      SCon{h, cm.unesc(f, t)}

def cm.unescape(+s: String) -> String:
  cm.unesc(String.length(s), s)

# Link labels, targets and titles
# -------------------------------

# a character's case fold (Data.Text's toCaseFold, for the scripts a
# label meets: Latin, Greek, Cyrillic)
def cm.fold.c(+c: U32) -> String:
  cm.if(String, U32.is_lt(c, 128), u => cm.c1(Bool.pick(U32, U32.is_ge(c, 65) && U32.is_le(c, 90), (c + 32 : U32), c)),
    u => cm.if(String, U32.is_eq(c, 223) || U32.is_eq(c, 7838), u => "ss",
      u => cm.c1(cm.if(U32, (U32.is_ge(c, 192) && U32.is_le(c, 222) && Bool.not(U32.is_eq(c, 215))) || (U32.is_ge(c, 913) && U32.is_le(c, 939) && Bool.not(U32.is_eq(c, 930))) || (U32.is_ge(c, 1040) && U32.is_le(c, 1071)),
        u => (c + 32 : U32),
        u => cm.if(U32, U32.is_ge(c, 1024) && U32.is_le(c, 1039), u => (c + 80 : U32),
          u => cm.if(U32, U32.is_eq(c, 181), u => 956,
            u => cm.if(U32, U32.is_eq(c, 962), u => 963,
              u => cm.if(U32, ((U32.is_ge(c, 256) && U32.is_le(c, 311)) || (U32.is_ge(c, 330) && U32.is_le(c, 375)) || (U32.is_ge(c, 1120) && U32.is_le(c, 1153)) || (U32.is_ge(c, 1162) && U32.is_le(c, 1215)) || (U32.is_ge(c, 1232) && U32.is_le(c, 1327))) && U32.is_eq(U32.and(c, 1), 0),
                u => (c + 1 : U32),
                u => cm.if(U32, ((U32.is_ge(c, 313) && U32.is_le(c, 328)) || (U32.is_ge(c, 377) && U32.is_le(c, 382))) && U32.is_eq(U32.and(c, 1), 1), u => (c + 1 : U32), u => c)))))))))

def cm.fold(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, +t}:
      String.append(cm.fold.c(c), cm.fold(t))

# runs of white space as one space, none at the ends (Data.Text's
# unwords . words)
def cm.words(s: String, +gap: Bool, +start: Bool) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, +t}:
      cm.if(String, cm.uspace(c), u => cm.words(t, True{}, start),
        u => String.append(Bool.pick(String, gap && Bool.not(start), " ", ""), SCon{Chr{c}, cm.words(t, False{}, False{})}))

# a label as references are looked up by
def cm.key(+s: String) -> String:
  cm.fold(cm.words(s, False{}, True{}))

# a link label after "[": its text (escapes as written) and what follows
# its "]"; no "[" or "]" in it but escaped ones, 999 characters at most
def cm.label.go(+fuel: Nat, s: String, +acc: String) -> Maybe<&2, cm.Got>:
  match fuel s:
    case 0n x:
      None{}
    case 1n+f SNil{}:
      None{}
    case 1n+f SCon{Chr{92}, SCon{Chr{+c}, +t}}:
      cm.if(Maybe<&2, cm.Got>, cm.ascii.punct(c) || U32.is_eq(c, 10), u => cm.label.go(f, t, SCon{Chr{c}, SCon{Chr{92}, acc}}),
        u => cm.label.go(f, SCon{Chr{c}, t}, SCon{Chr{92}, acc}))
    case 1n+f SCon{Chr{93}, t}:
      Some{cm.Got{String.reverse(acc), t}}
    case 1n+f SCon{Chr{91}, t}:
      None{}
    case 1n+f SCon{h, t}:
      cm.label.go(f, t, SCon{h, acc})

def cm.label.ok(m: Maybe<&2, cm.Got>) -> Maybe<&2, cm.Got>:
  match m:
    case Some{cm.Got{+a, +r}}:
      Bool.pick(Maybe<&2, cm.Got>, Nat.is_le(String.length(a), 999n), Some{cm.Got{a, r}}, None{})
    case None{}:
      None{}

def cm.label(+s: String) -> Maybe<&2, cm.Got>:
  cm.label.ok(cm.label.go(Nat.add(String.length(s), 1n), s, ""))

# spaces, tabs and line ends dropped
def cm.skip.ws(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, +t}:
      cm.if(String, U32.is_eq(c, 32) || U32.is_eq(c, 9) || U32.is_eq(c, 10), u => cm.skip.ws(t), u => SCon{Chr{c}, t})

# a target in <...> (after "<"): it as written, and what follows ">"
def cm.dest.angle(+fuel: Nat, s: String, +acc: String) -> Maybe<&2, cm.Got>:
  match fuel s:
    case 0n x:
      None{}
    case 1n+f SNil{}:
      None{}
    case 1n+f SCon{Chr{92}, SCon{Chr{+c}, +t}}:
      cm.if(Maybe<&2, cm.Got>, cm.ascii.punct(c), u => cm.dest.angle(f, t, SCon{Chr{c}, SCon{Chr{92}, acc}}),
        u => cm.dest.angle(f, SCon{Chr{c}, t}, SCon{Chr{92}, acc}))
    case 1n+f SCon{Chr{+c}, +t}:
      cm.if(Maybe<&2, cm.Got>, U32.is_eq(c, 62), u => Some{cm.Got{String.reverse(acc), t}},
        u => cm.if(Maybe<&2, cm.Got>, U32.is_eq(c, 60) || U32.is_eq(c, 10), u => None{},
          u => cm.dest.angle(f, t, SCon{Chr{c}, acc})))

# a target written bare: up to a space, tab or line end, or a ")" that
# closes nothing; its parentheses balanced (32 deep at most)
def cm.dest.raw.end(+depth: Nat, +acc: String, +s: String) -> Maybe<&2, cm.Got>:
  cm.if(Maybe<&2, cm.Got>, Bool.not(Nat.is_eq(depth, 0n)), u => None{},
    u => cm.if(Maybe<&2, cm.Got>, String.is_empty(acc) && Bool.not(U32.is_eq(cm.hd(s), 41)), u => None{},
      u => Some{cm.Got{String.reverse(acc), s}}))

def cm.dest.raw(+fuel: Nat, s: String, +depth: Nat, +acc: String) -> Maybe<&2, cm.Got>:
  match fuel s:
    case 0n x:
      None{}
    case 1n+f SNil{}:
      cm.dest.raw.end(depth, acc, "")
    case 1n+f SCon{Chr{92}, SCon{Chr{+c}, +t}}:
      cm.if(Maybe<&2, cm.Got>, cm.ascii.punct(c), u => cm.dest.raw(f, t, depth, SCon{Chr{c}, SCon{Chr{92}, acc}}),
        u => cm.dest.raw(f, SCon{Chr{c}, t}, depth, SCon{Chr{92}, acc}))
    case 1n+f SCon{Chr{+c}, +t}:
      cm.if(Maybe<&2, cm.Got>, U32.is_eq(c, 32) || U32.is_eq(c, 9) || U32.is_eq(c, 10), u => cm.dest.raw.end(depth, acc, SCon{Chr{c}, t}),
        u => cm.if(Maybe<&2, cm.Got>, U32.is_eq(c, 40), u => cm.if(Maybe<&2, cm.Got>, Nat.is_ge(depth, 32n), u => None{}, u => cm.dest.raw(f, t, 1n+depth, SCon{Chr{c}, acc})),
          u => cm.if(Maybe<&2, cm.Got>, U32.is_eq(c, 41) && Nat.is_eq(depth, 0n), u => cm.dest.raw.end(depth, acc, SCon{Chr{c}, t}),
            u => cm.dest.raw(f, t, Bool.pick(Nat, U32.is_eq(c, 41), Nat.sub(depth, 1n), depth), SCon{Chr{c}, acc}))))

def cm.dest.un(m: Maybe<&2, cm.Got>) -> Maybe<&2, cm.Got>:
  match m:
    case Some{cm.Got{+a, r}}:
      Some{cm.Got{cm.unescape(a), r}}
    case None{}:
      None{}

# a link's target (escapes and entities read): it and what follows
def cm.dest(+s: String) -> Maybe<&2, cm.Got>:
  cm.dest.un(cm.if(Maybe<&2, cm.Got>, U32.is_eq(cm.hd(s), 60), u => cm.dest.angle(String.length(s), cm.tl(s), ""),
    u => cm.dest.raw(Nat.add(String.length(s), 1n), s, 0n, "")))

# a title's text after its opening quote (op), up to its closing one (cl)
def cm.title.go(+fuel: Nat, s: String, +op: U32, +cl: U32, +acc: String) -> Maybe<&2, cm.Got>:
  match fuel s:
    case 0n x:
      None{}
    case 1n+f SNil{}:
      None{}
    case 1n+f SCon{Chr{92}, SCon{Chr{+c}, +t}}:
      cm.if(Maybe<&2, cm.Got>, cm.ascii.punct(c), u => cm.title.go(f, t, op, cl, SCon{Chr{c}, SCon{Chr{92}, acc}}),
        u => cm.title.go(f, SCon{Chr{c}, t}, op, cl, SCon{Chr{92}, acc}))
    case 1n+f SCon{Chr{+c}, +t}:
      cm.if(Maybe<&2, cm.Got>, U32.is_eq(c, cl), u => Some{cm.Got{cm.unescape(String.reverse(acc)), t}},
        u => cm.if(Maybe<&2, cm.Got>, U32.is_eq(c, op), u => None{}, u => cm.title.go(f, t, op, cl, SCon{Chr{c}, acc})))

# a title ("...", '...' or (...)) at s: its text and what follows
def cm.title(+s: String) -> Maybe<&2, cm.Got>:
  cm.if(Maybe<&2, cm.Got>, U32.is_eq(cm.hd(s), 34) || U32.is_eq(cm.hd(s), 39),
    u => cm.title.go(String.length(s), cm.tl(s), cm.hd(s), cm.hd(s), ""),
    u => cm.if(Maybe<&2, cm.Got>, U32.is_eq(cm.hd(s), 40), u => cm.title.go(String.length(s), cm.tl(s), 40, 41, ""), u => None{}))

# A link's target and title, and what follows
type cm.Lk is Data:
  cm.Lk{+url: String, +title: String, +rest: String}

def cm.inline.close(+url: String, +title: String, +s: String) -> Maybe<&2, cm.Lk>:
  Bool.pick(Maybe<&2, cm.Lk>, U32.is_eq(cm.hd(s), 41), Some{cm.Lk{url, title, cm.tl(s)}}, None{})

def cm.inline.title(+url: String, +s: String, m: Maybe<&2, cm.Got>) -> Maybe<&2, cm.Lk>:
  match m:
    case Some{cm.Got{+t, +r}}:
      cm.inline.close(url, t, cm.skip.ws(r))
    case None{}:
      cm.inline.close(url, "", s)

def cm.inline.dest(m: Maybe<&2, cm.Got>) -> Maybe<&2, cm.Lk>:
  match m:
    case Some{cm.Got{+url, +r}}:
      cm.inline.title(url, cm.skip.ws(r), cm.title(cm.skip.ws(r)))
    case None{}:
      None{}

# an inline link's "(target "title")" at s (after "]")
def cm.inline.link(+s: String) -> Maybe<&2, cm.Lk>:
  cm.if(Maybe<&2, cm.Lk>, U32.is_eq(cm.hd(s), 40), u => cm.inline.dest(cm.dest(cm.skip.ws(cm.tl(s)))), u => None{})

# Reference definitions
# ---------------------

type cm.Ref is Data:
  cm.Ref{+key: String, +url: String, +title: String}

type cm.RD is Data:
  cm.RD{+ref: cm.Ref, +rest: String}

def cm.eol(+s: String) -> Bool:
  String.is_empty(s) || U32.is_eq(cm.hd(s), 10)

# after the target: a title, then the line's end (or, failing that, the
# line's end right after the target)
def cm.rd.end(+key: String, +url: String, +r3: String, m: Maybe<&2, cm.Got>) -> Maybe<&2, cm.RD>:
  match m:
    case Some{cm.Got{+t, +r4}}:
      cm.if(Maybe<&2, cm.RD>, cm.eol(cm.ltrim(r4)), u => Some{cm.RD{cm.Ref{key, url, t}, cm.tl(cm.ltrim(r4))}},
        u => Bool.pick(Maybe<&2, cm.RD>, cm.eol(r3), Some{cm.RD{cm.Ref{key, url, ""}, cm.tl(r3)}}, None{}))
    case None{}:
      Bool.pick(Maybe<&2, cm.RD>, cm.eol(cm.ltrim(r3)), Some{cm.RD{cm.Ref{key, url, ""}, cm.tl(cm.ltrim(r3))}}, None{})

def cm.rd.dest(+key: String, m: Maybe<&2, cm.Got>) -> Maybe<&2, cm.RD>:
  match m:
    case Some{cm.Got{+url, +r3}}:
      cm.rd.end(key, url, r3, cm.if(Maybe<&2, cm.Got>, String.eq(cm.skip.ws(r3), r3), u => None{}, u => cm.title(cm.skip.ws(r3))))
    case None{}:
      None{}

def cm.rd.label(m: Maybe<&2, cm.Got>) -> Maybe<&2, cm.RD>:
  match m:
    case Some{cm.Got{+lab, +r}}:
      cm.if(Maybe<&2, cm.RD>, U32.is_eq(cm.hd(r), 58) && Bool.not(String.is_empty(cm.key(lab))),
        u => cm.rd.dest(cm.key(lab), cm.dest(cm.skip.ws(cm.tl(r)))), u => None{})
    case None{}:
      None{}

# a reference definition at the start of a paragraph's text
def cm.refdef(+s: String) -> Maybe<&2, cm.RD>:
  cm.if(Maybe<&2, cm.RD>, U32.is_eq(cm.hd(s), 91), u => cm.rd.label(cm.label(cm.tl(s))), u => None{})

def cm.ref.has(rs: List<&2, cm.Ref>, +key: String) -> Bool:
  match rs:
    case Nil{}:
      False{}
    case Con{cm.Ref{+k, u, t}, r}:
      String.eq(k, key) || cm.ref.has(r, key)

# a reference added (the first of a label stays)
def cm.ref.add(+rs: List<&2, cm.Ref>, r: cm.Ref) -> List<&2, cm.Ref>:
  match r:
    case cm.Ref{+k, +ur, +ti}:
      Bool.pick(List<&2, cm.Ref>, cm.ref.has(rs, k), rs, List.append(&2, cm.Ref, rs, [cm.Ref{k, ur, ti}]))

def cm.ref.find(rs: List<&2, cm.Ref>, +key: String) -> Maybe<&2, cm.Ref>:
  match rs:
    case Nil{}:
      None{}
    case Con{cm.Ref{+k, +ur, +ti}, +r}:
      cm.if(Maybe<&2, cm.Ref>, String.eq(k, key), u => Some{cm.Ref{k, ur, ti}}, u => cm.ref.find(r, key))

# A paragraph's text with its leading reference definitions taken, and the
# references
type cm.TR is Data:
  cm.TR{+text: String, +refs: List<&2, cm.Ref>}

def cm.refs.at(m: Maybe<&2, cm.RD>, +s: String, +rs: List<&2, cm.Ref>, more: String -> List<&2, cm.Ref> -> cm.TR) -> cm.TR:
  match m:
    case Some{cm.RD{r, +rest}}:
      more(rest, cm.ref.add(rs, r))
    case None{}:
      cm.TR{s, rs}

def cm.refs.take(fuel: Nat, +s: String, +rs: List<&2, cm.Ref>) -> cm.TR:
  match fuel:
    case 0n:
      cm.TR{s, rs}
    case 1n+f:
      cm.refs.at(cm.refdef(s), s, rs, r => q => cm.refs.take(f, r, q))

# HTML tags (for HTML blocks and raw HTML in text)
# -------------------------------------------------

def cm.tag.c(+c: U32) -> Bool:
  cm.alnum(c) || U32.is_eq(c, 45)

def cm.attr.c0(+c: U32) -> Bool:
  cm.letter(c) || U32.is_eq(c, 95) || U32.is_eq(c, 58)

def cm.attr.c(+c: U32) -> Bool:
  cm.alnum(c) || U32.is_eq(c, 95) || U32.is_eq(c, 46) || U32.is_eq(c, 58) || U32.is_eq(c, 45)

def cm.unq.c(+c: U32) -> Bool:
  Bool.not(cm.ws(c) || U32.is_eq(c, 60) || U32.is_eq(c, 62) || U32.is_eq(c, 61) || U32.is_eq(c, 96) || U32.is_eq(c, 39) || U32.is_eq(c, 34))

def cm.html.wsc(+c: U32) -> Bool:
  U32.is_eq(c, 32) || U32.is_eq(c, 9) || U32.is_eq(c, 10)

# after a tag name: what follows it, if s starts with one
def cm.tag.name(+s: String) -> Maybe<&2, String>:
  cm.if(Maybe<&2, String>, cm.letter(cm.hd(s)), u => Some{cm.got.rest(cm.span(~cm.tag.c, String.length(s), s))}, u => None{})

def cm.attr.name(+s: String) -> Maybe<&2, String>:
  cm.if(Maybe<&2, String>, cm.attr.c0(cm.hd(s)), u => Some{cm.got.rest(cm.span(~cm.attr.c, String.length(s), s))}, u => None{})

# white space: what follows it (none: s itself)
def cm.html.ws(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, +t}:
      cm.if(String, cm.html.wsc(c), u => cm.html.ws(t), u => SCon{Chr{c}, t})

# up to (and past) the first c
def cm.past(s: String, +c: U32) -> Maybe<&2, String>:
  match s:
    case SNil{}:
      None{}
    case SCon{Chr{+x}, +t}:
      cm.if(Maybe<&2, String>, U32.is_eq(x, c), u => Some{t}, u => cm.past(t, c))

# an attribute's value: what follows it
def cm.attr.value(+s: String) -> Maybe<&2, String>:
  cm.if(Maybe<&2, String>, U32.is_eq(cm.hd(s), 39) || U32.is_eq(cm.hd(s), 34), u => cm.past(cm.tl(s), cm.hd(s)),
    u => cm.if(Maybe<&2, String>, cm.unq.c(cm.hd(s)) && Bool.not(String.is_empty(s)), u => Some{cm.got.rest(cm.span(~cm.unq.c, String.length(s), s))}, u => None{}))

# "= value" after an attribute's name (with white space around "="): what
# follows, or s itself when there is none
def cm.attr.spec(+s: String) -> String:
  cm.if(String, U32.is_eq(cm.hd(cm.html.ws(s)), 61),
    u => Maybe.default(&2, String, cm.attr.value(cm.html.ws(cm.tl(cm.html.ws(s)))), s), u => s)

def cm.attr.at(m: Maybe<&2, String>, +s: String) -> Maybe<&2, String>:
  match m:
    case Some{+r}:
      Some{cm.attr.spec(r)}
    case None{}:
      None{}

# one attribute (white space, a name, maybe a value): what follows it
def cm.attr(+s: String) -> Maybe<&2, String>:
  cm.if(Maybe<&2, String>, cm.html.wsc(cm.hd(s)), u => cm.attr.at(cm.attr.name(cm.html.ws(s)), s), u => None{})

def cm.attrs.at(m: Maybe<&2, String>, +s: String, more: String -> String) -> String:
  match m:
    case Some{+r}:
      more(r)
    case None{}:
      s

def cm.attrs(+fuel: Nat, +s: String) -> String:
  match fuel:
    case 0n:
      s
    case 1n+f:
      cm.attrs.at(cm.attr(s), s, r => cm.attrs(f, r))

def cm.tag.close(+s: String) -> Maybe<&2, String>:
  cm.if(Maybe<&2, String>, U32.is_eq(cm.hd(s), 62), u => Some{cm.tl(s)},
    u => cm.if(Maybe<&2, String>, String.starts_with(s, "/>"), u => Some{String.drop(s, 2n)}, u => None{}))

def cm.open.at(m: Maybe<&2, String>) -> Maybe<&2, String>:
  match m:
    case Some{+r}:
      cm.tag.close(cm.html.ws(cm.attrs(String.length(r), r)))
    case None{}:
      None{}

# an open tag after "<": what follows its ">"
def cm.open.tag(+s: String) -> Maybe<&2, String>:
  cm.open.at(cm.tag.name(s))

def cm.closing.at(m: Maybe<&2, String>) -> Maybe<&2, String>:
  match m:
    case Some{+r}:
      Bool.pick(Maybe<&2, String>, U32.is_eq(cm.hd(cm.html.ws(r)), 62), Some{cm.tl(cm.html.ws(r))}, None{})
    case None{}:
      None{}

# a closing tag after "<": what follows its ">"
def cm.closing.tag(+s: String) -> Maybe<&2, String>:
  cm.if(Maybe<&2, String>, U32.is_eq(cm.hd(s), 47), u => cm.closing.at(cm.tag.name(cm.tl(s))), u => None{})

# up to and past the first p (a text of three characters at most)
def cm.upto(s: String, +p: String) -> Maybe<&2, String>:
  match s:
    case SNil{}:
      None{}
    case SCon{+h, +t}:
      cm.if(Maybe<&2, String>, String.starts_with(SCon{h, t}, p), u => Some{String.drop(SCon{h, t}, String.length(p))}, u => cm.upto(t, p))

# a comment after "<!--": "<!-->", "<!--->" or one ending "-->"
def cm.comment(+s: String) -> Maybe<&2, String>:
  cm.if(Maybe<&2, String>, U32.is_eq(cm.hd(s), 62), u => Some{cm.tl(s)},
    u => cm.if(Maybe<&2, String>, String.starts_with(s, "->"), u => Some{String.drop(s, 2n)}, u => cm.upto(s, "-->")))

def cm.decl.at(g: cm.Got) -> Maybe<&2, String>:
  match g:
    case cm.Got{+name, +r}:
      cm.if(Maybe<&2, String>, Bool.not(String.is_empty(name)) && cm.html.wsc(cm.hd(r)), u => cm.past(r, 62), u => None{})

# raw HTML after "<": a tag, a comment, a processing instruction, a
# declaration or a CDATA section; what follows it
def cm.raw.html(+s: String) -> Maybe<&2, String>:
  cm.if(Maybe<&2, String>, String.starts_with(s, "!--"), u => cm.comment(String.drop(s, 3n)),
    u => cm.if(Maybe<&2, String>, String.starts_with(s, "?"), u => cm.upto(cm.tl(s), "?>"),
      u => cm.if(Maybe<&2, String>, String.starts_with(s, "![CDATA["), u => cm.upto(String.drop(s, 8n), "]]>"),
        u => cm.if(Maybe<&2, String>, String.starts_with(s, "!"), u => cm.decl.at(cm.span(~cm.letter, String.length(s), cm.tl(s))),
          u => cm.if(Maybe<&2, String>, String.starts_with(s, "/"), u => cm.closing.tag(s), u => cm.open.tag(s))))))

# HTML blocks: the kind a line starts (s: after "<"; 0: none)
def cm.word.low(+s: String) -> String:
  String.to_lower(cm.got.a(cm.span(~cm.alnum, String.length(s), s)))

def cm.after.word(+s: String) -> String:
  cm.got.rest(cm.span(~cm.alnum, String.length(s), s))

def cm.in(xs: List<&2, String>, +s: String) -> Bool:
  match xs:
    case Nil{}:
      False{}
    case Con{+x, +t}:
      String.eq(x, s) || cm.in(t, s)

def cm.kind1.tags() -> List<&2, String>:
  ["script", "pre", "style", "textarea"]

def cm.kind6.tags() -> List<&2, String>:
  ["address", "article", "aside", "base", "basefont", "blockquote", "body", "caption", "center", "col", "colgroup", "dd", "details",
   "dialog", "dir", "div", "dl", "dt", "fieldset", "figcaption", "figure", "footer", "form", "frame", "frameset", "h1", "h2", "h3",
   "h4", "h5", "h6", "head", "header", "hr", "html", "iframe", "legend", "li", "link", "main", "menu", "menuitem", "nav", "noframes",
   "ol", "optgroup", "option", "p", "param", "search", "section", "summary", "table", "tbody", "td", "tfoot", "th", "thead", "title",
   "tr", "track", "ul"]

def cm.k1(+s: String) -> Bool:
  cm.in(cm.kind1.tags(), cm.word.low(s)) && (cm.sp(cm.hd(cm.after.word(s))) || U32.is_eq(cm.hd(cm.after.word(s)), 62) || String.is_empty(cm.after.word(s)))

def cm.k6.w(+s: String) -> Bool:
  cm.in(cm.kind6.tags(), cm.word.low(s)) && (cm.sp(cm.hd(cm.after.word(s))) || U32.is_eq(cm.hd(cm.after.word(s)), 62) || String.is_empty(cm.after.word(s)) || String.starts_with(cm.after.word(s), "/>"))

def cm.k6(+s: String) -> Bool:
  Bool.pick(Bool, U32.is_eq(cm.hd(s), 47), cm.k6.w(cm.tl(s)), cm.k6.w(s))

def cm.k7.at(m: Maybe<&2, String>) -> Bool:
  match m:
    case Some{+r}:
      cm.blank.s(r)
    case None{}:
      False{}

def cm.k7(+s: String) -> Bool:
  cm.k7.at(cm.if(Maybe<&2, String>, U32.is_eq(cm.hd(s), 47), u => cm.closing.tag(s), u => cm.open.tag(s)))

# the kind of HTML block s (after "<") starts, 0 when none (para: a
# paragraph is open, which a 7 may not interrupt)
def cm.html.kind(+s: String, +para: Bool) -> Nat:
  cm.if(Nat, cm.k1(s), u => 1n,
    u => cm.if(Nat, String.starts_with(s, "!--"), u => 2n,
      u => cm.if(Nat, String.starts_with(s, "?"), u => 3n,
        u => cm.if(Nat, String.starts_with(s, "!") && cm.letter(cm.hd(cm.tl(s))), u => 4n,
          u => cm.if(Nat, String.starts_with(s, "![CDATA["), u => 5n,
            u => cm.if(Nat, cm.k6(s), u => 6n,
              u => Bool.pick(Nat, Bool.not(para) && cm.k7(s), 7n, 0n)))))))

def cm.end1(s: String) -> Bool:
  match s:
    case SNil{}:
      False{}
    case SCon{Chr{+c}, +t}:
      (U32.is_eq(c, 60) && String.starts_with(t, "/") && cm.in(cm.kind1.tags(), cm.word.low(cm.tl(t))) && U32.is_eq(cm.hd(cm.after.word(cm.tl(t))), 62))
        || cm.end1(t)

def cm.has.str(+s: String, +p: String) -> Bool:
  Maybe.is_some(&2, String, cm.upto(s, p))

# whether s holds the end of an HTML block of kind k (1 to 5)
def cm.html.ends(+k: Nat, +s: String) -> Bool:
  cm.if(Bool, Nat.is_eq(k, 1n), u => cm.end1(s),
    u => cm.if(Bool, Nat.is_eq(k, 2n), u => cm.has.str(s, "-->"),
      u => cm.if(Bool, Nat.is_eq(k, 3n), u => cm.has.str(s, "?>"),
        u => cm.if(Bool, Nat.is_eq(k, 4n), u => cm.has(s, 62),
          u => Bool.pick(Bool, Nat.is_eq(k, 5n), cm.has.str(s, "]]>"), False{})))))

# where in s (after "<") the end of a kind k block is looked for, on the
# line that starts it: after what started it
def cm.html.from(+k: Nat, +s: String) -> String:
  cm.if(String, Nat.is_eq(k, 1n), u => cm.after.word(s),
    u => cm.if(String, Nat.is_eq(k, 2n), u => String.drop(s, 3n),
      u => cm.if(String, Nat.is_eq(k, 3n), u => String.drop(s, 1n),
        u => cm.if(String, Nat.is_eq(k, 4n), u => cm.after.word(String.drop(s, 1n)), u => String.drop(s, 8n)))))

# Lines
# -----

# a line being read: the column it is at, and what is left of it (a tab
# partly taken is left as the spaces it still spans)
type cm.Ln is Data:
  cm.Ln{+col: Nat, +s: String}

def cm.ln.s(ln: cm.Ln) -> String:
  match ln:
    case cm.Ln{c, s}:
      s

def cm.tabw(+col: Nat) -> Nat:
  Nat.sub(4n, Nat.mod(col, 4n))

# the column after the spaces and tabs at s's start
def cm.ind.go(s: String, +col: Nat) -> Nat:
  match s:
    case SNil{}:
      col
    case SCon{Chr{+c}, +t}:
      cm.if(Nat, U32.is_eq(c, 32), u => cm.ind.go(t, 1n+col),
        u => cm.if(Nat, U32.is_eq(c, 9), u => cm.ind.go(t, Nat.add(col, cm.tabw(col))), u => col))

# how many columns of spaces and tabs the line starts with
def cm.indent(ln: cm.Ln) -> Nat:
  match ln:
    case cm.Ln{+col, +s}:
      Nat.sub(cm.ind.go(s, col), col)

def cm.nonsp.go(s: String, +col: Nat) -> cm.Ln:
  match s:
    case SNil{}:
      cm.Ln{col, ""}
    case SCon{Chr{+c}, +t}:
      cm.if(cm.Ln, U32.is_eq(c, 32), u => cm.nonsp.go(t, 1n+col),
        u => cm.if(cm.Ln, U32.is_eq(c, 9), u => cm.nonsp.go(t, Nat.add(col, cm.tabw(col))), u => cm.Ln{col, SCon{Chr{c}, t}}))

# the line past its spaces and tabs
def cm.nonsp(ln: cm.Ln) -> cm.Ln:
  match ln:
    case cm.Ln{+col, s}:
      cm.nonsp.go(s, col)

def cm.blank(+ln: cm.Ln) -> Bool:
  String.is_empty(cm.ln.s(cm.nonsp(ln)))

# what is left after one column (a tab wider than one leaves its spaces)
def cm.adv.one(+c: U32, +t: String, +col: Nat) -> String:
  cm.if(String, U32.is_eq(c, 9) && Nat.is_gt(cm.tabw(col), 1n), u => String.append(String.repeat(" ", Nat.sub(cm.tabw(col), 1n)), t), u => t)

# n columns on
def cm.adv(n: Nat, s: String, +col: Nat) -> cm.Ln:
  match n s:
    case 0n x:
      cm.Ln{col, x}
    case 1n+m SNil{}:
      cm.Ln{col, ""}
    case 1n+m SCon{Chr{+c}, +t}:
      cm.adv(m, cm.adv.one(c, t, col), 1n+col)

def cm.advl(+n: Nat, ln: cm.Ln) -> cm.Ln:
  match ln:
    case cm.Ln{+col, s}:
      cm.adv(n, s, col)

# up to n columns of spaces and tabs on
def cm.advws(n: Nat, s: String, +col: Nat) -> cm.Ln:
  match n s:
    case 0n x:
      cm.Ln{col, x}
    case 1n+m SNil{}:
      cm.Ln{col, ""}
    case 1n+m SCon{Chr{+c}, +t}:
      cm.if(cm.Ln, cm.sp(c), u => cm.advws(m, cm.adv.one(c, t, col), 1n+col), u => cm.Ln{col, SCon{Chr{c}, t}})

def cm.advwsl(+n: Nat, ln: cm.Ln) -> cm.Ln:
  match ln:
    case cm.Ln{+col, s}:
      cm.advws(n, s, col)

# a text's lines: line ends (\n, \r\n, \r) cut them, a NUL is read as
# U+FFFD, and a last line with no line end is a line all the same
def cm.split(s: String, +cur: String, +cr: Bool) -> List<&2, String>:
  match s:
    case SNil{}:
      Bool.pick(List<&2, String>, String.is_empty(cur), [], [String.reverse(cur)])
    case SCon{Chr{+c}, +t}:
      cm.if(List<&2, String>, U32.is_eq(c, 10) && cr, u => cm.split(t, cur, False{}),
        u => cm.if(List<&2, String>, U32.is_eq(c, 10) || U32.is_eq(c, 13), u => String.reverse(cur) <> cm.split(t, "", U32.is_eq(c, 13)),
          u => cm.split(t, SCon{Chr{Bool.pick(U32, U32.is_eq(c, 0), 65533, c)}, cur}, False{})))

# Blocks
# ------

# A block, read
type cm.B is Data:
  cm.Para{+text: String}
  cm.Head{+lvl: Nat, +text: String}
  cm.Code{+info: String, +body: String}
  cm.Html{+text: String}
  cm.Rule{}
  cm.Quote{+kids: List<&2, cm.B>}
  cm.List{+ord: Bool, +start: Nat, +tight: Bool, +items: List<&2, cm.B>}
  cm.Item{+kids: List<&2, cm.B>}

# A block closed, with what its parent needs to know of its blank lines
# (a list: the lines it saw; an item: whether blank lines part its blocks,
# and whether one ends it)
type cm.K is Data:
  cm.K{+b: cm.B, +blanks: List<&2, Nat>, +inside: Bool, +atend: Bool}

# An open block's kind
type cm.O is Data:
  cm.ODoc{}
  cm.OQuote{}
  cm.OList{+ord: Bool, +ch: U32, +start: Nat}
  cm.OItem{+w: Nat}
  cm.OPara{}
  cm.OCode{}
  cm.OFence{+ch: U32, +n: Nat, +off: Nat, +info: String}
  cm.OHtml{+kind: Nat}

# An open block: its kind, the blank lines it saw (newest first), the
# blocks closed in it and the lines it holds (both newest first)
type cm.E is Data:
  cm.E{+o: cm.O, +blanks: List<&2, Nat>, +kids: List<&2, cm.K>, +lines: List<&2, String>}

# The reader's state: the open blocks (innermost first; the document last)
# and the references defined so far
type cm.St is Data:
  cm.St{+stack: List<&2, cm.E>, +refs: List<&2, cm.Ref>}

# Closing blocks
# --------------

def cm.bs(ks: List<&2, cm.K>, +acc: List<&2, cm.B>) -> List<&2, cm.B>:
  match ks:
    case Nil{}:
      acc
    case Con{cm.K{b, bl, i, e}, +t}:
      cm.bs(t, b <> acc)

# the blank lines of the lists among an item's blocks
def cm.list.blanks(ks: List<&2, cm.K>) -> List<&2, Nat>:
  match ks:
    case Nil{}:
      []
    case Con{cm.K{cm.List{o, s, ti, its}, +bl, i, e}, +t}:
      List.append(&2, Nat, bl, cm.list.blanks(t))
    case Con{k, +t}:
      cm.list.blanks(t)

def cm.ins(+x: Nat, ys: List<&2, Nat>) -> List<&2, Nat>:
  match ys:
    case Nil{}:
      [x]
    case Con{+y, +t}:
      cm.if(List<&2, Nat>, Nat.is_ge(x, y), u => x <> y <> t, u => y <> cm.ins(x, t))

# newest first
def cm.sort(xs: List<&2, Nat>) -> List<&2, Nat>:
  match xs:
    case Nil{}:
      []
    case Con{+x, +t}:
      cm.ins(x, cm.sort(t))

# how many runs of consecutive lines (commonmark-hs's removeConsecutive)
def cm.groups(xs: List<&2, Nat>) -> Nat:
  match xs:
    case Nil{}:
      0n
    case Con{+x, Nil{}}:
      1n
    case Con{+x, Con{+y, +t}}:
      Bool.pick(Nat, Nat.is_eq(x, 1n+y), cm.groups(y <> t), 1n+cm.groups(y <> t))

def cm.atend(xs: List<&2, Nat>, +l: Nat) -> Bool:
  match xs:
    case Nil{}:
      False{}
    case Con{+x, +t}:
      Nat.is_ge(1n+x, l)

def cm.item.k(+kids: List<&2, cm.K>, +all: List<&2, Nat>, +l: Nat) -> cm.K:
  cm.K{cm.Item{cm.bs(kids, [])}, [], Nat.is_gt(cm.groups(all), 1n) || (Nat.is_eq(cm.groups(all), 1n) && Bool.not(cm.atend(all, l))), cm.atend(all, l)}

# a list's items, oldest first: loose when blank lines part an item's
# blocks, or end an item but the last
def cm.loose(its: List<&2, cm.K>) -> Bool:
  match its:
    case Nil{}:
      False{}
    case Con{cm.K{b, bl, +i, +e}, +t}:
      i || (e && Bool.not(List.is_empty(&2, cm.K, t))) || cm.loose(t)

def cm.last.atend(ks: List<&2, cm.K>) -> Bool:
  match ks:
    case Nil{}:
      False{}
    case Con{cm.K{b, bl, i, +e}, +t}:
      e

def cm.items(ks: List<&2, cm.K>, +acc: List<&2, cm.B>) -> List<&2, cm.B>:
  match ks:
    case Nil{}:
      acc
    case Con{cm.K{b, bl, i, e}, +t}:
      cm.items(t, b <> acc)

def cm.list.end(+bl: List<&2, Nat>, +l: Nat) -> List<&2, Nat>:
  match bl:
    case Con{+x, +t}:
      Bool.pick(List<&2, Nat>, Nat.is_eq(1n+x, l), x <> t, Nat.sub(l, 1n) <> x <> t)
    case Nil{}:
      [Nat.sub(l, 1n)]

def cm.list.k(+ord: Bool, +start: Nat, +blanks: List<&2, Nat>, +kids: List<&2, cm.K>, +l: Nat) -> cm.K:
  cm.K{cm.List{ord, start, Bool.not(cm.loose(List.reverse(&2, cm.K, kids))), cm.items(kids, [])},
    Bool.pick(List<&2, Nat>, cm.last.atend(kids), cm.list.end(blanks, l), blanks), False{}, False{}}

def cm.para.k(r: cm.TR, +blanks: List<&2, Nat>) -> cm.Fin:
  match r:
    case cm.TR{+text, +refs}:
      cm.Fin{Bool.pick(Maybe<&2, cm.K>, String.is_empty(text), None{}, Some{cm.K{cm.Para{text}, blanks, False{}, False{}}}), refs}

# a closed block, and the references (a paragraph's are taken)
type cm.Fin is Data:
  cm.Fin{+k: Maybe<&2, cm.K>, +refs: List<&2, cm.Ref>}

def cm.blank.line(+l: String) -> Bool:
  cm.blank.s(String.take(l, Nat.sub(String.length(l), 1n)))

def cm.drop.blank(ls: List<&2, String>) -> List<&2, String>:
  match ls:
    case Nil{}:
      []
    case Con{+l, +t}:
      cm.if(List<&2, String>, cm.blank.line(l), u => cm.drop.blank(t), u => l <> t)

def cm.close.o(o: cm.O, +blanks: List<&2, Nat>, +kids: List<&2, cm.K>, +lines: List<&2, String>, +l: Nat, +refs: List<&2, cm.Ref>) -> cm.Fin:
  match o:
    case cm.ODoc{}:
      cm.Fin{None{}, refs}
    case cm.OQuote{}:
      cm.Fin{Some{cm.K{cm.Quote{cm.bs(kids, [])}, blanks, False{}, False{}}}, refs}
    case cm.OList{+ord, ch, +start}:
      cm.Fin{Some{cm.list.k(ord, start, blanks, kids, l)}, refs}
    case cm.OItem{w}:
      cm.Fin{Some{cm.item.k(kids, cm.sort(List.append(&2, Nat, blanks, cm.list.blanks(kids))), l)}, refs}
    case cm.OPara{}:
      cm.para.k(cm.refs.take(List.length(&2, String, lines), String.concat(List.reverse(&2, String, lines)), refs), blanks)
    case cm.OCode{}:
      cm.Fin{Some{cm.K{cm.Code{"", String.concat(List.reverse(&2, String, cm.drop.blank(lines)))}, blanks, False{}, False{}}}, refs}
    case cm.OFence{ch, n, off, +info}:
      cm.Fin{Some{cm.K{cm.Code{info, String.concat(List.reverse(&2, String, lines))}, blanks, False{}, False{}}}, refs}
    case cm.OHtml{k}:
      cm.Fin{Some{cm.K{cm.Html{String.concat(List.reverse(&2, String, lines))}, blanks, False{}, False{}}}, refs}

def cm.attach(p: cm.E, m: Maybe<&2, cm.K>) -> cm.E:
  match p m:
    case cm.E{+o, +bl, +ks, +ls} Some{+k}:
      cm.E{o, bl, k <> ks, ls}
    case p2 None{}:
      p2

def cm.pop.fin(f: cm.Fin, p: cm.E, +rest: List<&2, cm.E>) -> cm.St:
  match f:
    case cm.Fin{+k, +refs}:
      cm.St{cm.attach(p, k) <> rest, refs}

# the innermost open block closed into its parent (l: the line being read)
def cm.pop(st: cm.St, +l: Nat) -> cm.St:
  match st:
    case cm.St{Con{cm.E{+o, +bl, +ks, +ls}, Con{+p, +rest}}, +refs}:
      cm.pop.fin(cm.close.o(o, bl, ks, ls, l, refs), p, rest)
    case s:
      s

def cm.popn(n: Nat, st: cm.St, +l: Nat) -> cm.St:
  match n:
    case 0n:
      st
    case 1n+m:
      cm.popn(m, cm.pop(st, l), l)

# Reading a line
# --------------

# how a line meets an open block: it goes on (with the line past what it
# took), it does not, or it closes the block (a closing fence)
type cm.M is Data:
  cm.MGo{+ln: cm.Ln}
  cm.MNo{}
  cm.MEnd{}

def cm.quote.m(ns: cm.Ln) -> cm.M:
  match ns:
    case cm.Ln{+col, +s}:
      Bool.pick(cm.M, U32.is_eq(cm.hd(s), 62), cm.MGo{cm.advws(1n, cm.tl(s), 1n+col)}, cm.MNo{})

def cm.fence.closes(+ch: U32, +n: Nat, +s: String) -> Bool:
  Nat.is_ge(cm.count(s, ch), n) && cm.blank.s(String.drop(s, cm.count(s, ch)))

def cm.cont(o: cm.O, +kids: Bool, +blanks: Bool, +ln: cm.Ln) -> cm.M:
  match o:
    case cm.ODoc{}:
      cm.MGo{ln}
    case cm.OQuote{}:
      cm.if(cm.M, Nat.is_le(cm.indent(ln), 3n), u => cm.quote.m(cm.nonsp(ln)), u => cm.MNo{})
    case cm.OList{ord, ch, start}:
      cm.MGo{ln}
    case cm.OItem{+w}:
      cm.if(cm.M, blanks && Bool.not(kids), u => Bool.pick(cm.M, cm.blank(ln), cm.MGo{ln}, cm.MNo{}),
        u => cm.if(cm.M, Nat.is_ge(cm.indent(ln), w), u => cm.MGo{cm.advl(w, ln)}, u => Bool.pick(cm.M, cm.blank(ln), cm.MGo{ln}, cm.MNo{})))
    case cm.OPara{}:
      Bool.pick(cm.M, cm.blank(ln), cm.MNo{}, cm.MGo{ln})
    case cm.OCode{}:
      cm.if(cm.M, Nat.is_ge(cm.indent(ln), 4n), u => cm.MGo{cm.advl(4n, ln)}, u => Bool.pick(cm.M, cm.blank(ln), cm.MGo{cm.nonsp(ln)}, cm.MNo{}))
    case cm.OFence{+ch, +n, +off, info}:
      cm.if(cm.M, Nat.is_le(cm.indent(ln), 3n) && cm.fence.closes(ch, n, cm.ln.s(cm.nonsp(ln))), u => cm.MEnd{}, u => cm.MGo{cm.advwsl(off, ln)})
    case cm.OHtml{+k}:
      Bool.pick(cm.M, Nat.is_ge(k, 6n) && cm.blank(ln), cm.MNo{}, cm.MGo{ln})

# how many open blocks (past the document, outermost first) the line goes
# on, the line past what they took, and whether it closed a fence
type cm.W is Data:
  cm.W{+k: Nat, +ln: cm.Ln, +end: Bool}

def cm.walk.at(m: cm.M, +ln: cm.Ln, +k: Nat, more: cm.Ln -> cm.W) -> cm.W:
  match m:
    case cm.MGo{+l2}:
      more(l2)
    case cm.MNo{}:
      cm.W{k, ln, False{}}
    case cm.MEnd{}:
      cm.W{1n+k, ln, True{}}

def cm.walk(es: List<&2, cm.E>, +ln: cm.Ln, +k: Nat) -> cm.W:
  match es:
    case Nil{}:
      cm.W{k, ln, False{}}
    case Con{cm.E{+o, +bl, +ks, ls}, +t}:
      cm.walk.at(cm.cont(o, Bool.not(List.is_empty(&2, cm.K, ks)), Bool.not(List.is_empty(&2, Nat, bl)), ln), ln, k, l2 => cm.walk(t, l2, 1n+k))

# Block starts
# ------------

# what a line starts
type cm.S is Data:
  cm.SNone{}
  cm.SQuote{+ln: cm.Ln}
  cm.SAtx{+lvl: Nat, +text: String}
  cm.SFence{+ch: U32, +n: Nat, +off: Nat, +info: String}
  cm.SHtml{+kind: Nat, +line: String, +ends: Bool}
  cm.SSetext{+lvl: Nat}
  cm.SRule{}
  cm.SItem{+ord: Bool, +ch: U32, +start: Nat, +w: Nat, +ln: cm.Ln}
  cm.SCode{+ln: cm.Ln}

def cm.or(s: cm.S, more: Unit -> cm.S) -> cm.S:
  match s:
    case cm.SNone{}:
      more(Unit{})
    case x:
      x

# an ATX heading's text: a closing run of # (after a space or tab, or the
# whole) dropped
def cm.atx.r(+r1: String, +c: String) -> String:
  cm.if(String, Nat.is_eq(cm.count(r1, 35), 0n), u => String.reverse(r1),
    u => cm.if(String, String.is_empty(String.drop(r1, cm.count(r1, 35))), u => "",
      u => cm.if(String, cm.sp(cm.hd(String.drop(r1, cm.count(r1, 35)))), u => String.reverse(cm.ltrim(String.drop(r1, cm.count(r1, 35)))),
        u => String.reverse(r1))))

def cm.atx.text(+c: String) -> String:
  cm.atx.r(cm.ltrim(String.reverse(c)), c)

def cm.atx(+s: String) -> cm.S:
  cm.if(cm.S, Nat.is_ge(cm.count(s, 35), 1n) && Nat.is_le(cm.count(s, 35), 6n),
    u => cm.if(cm.S, String.is_empty(String.drop(s, cm.count(s, 35))), u => cm.SAtx{cm.count(s, 35), ""},
      u => Bool.pick(cm.S, cm.sp(cm.hd(String.drop(s, cm.count(s, 35)))), cm.SAtx{cm.count(s, 35), cm.atx.text(cm.ltrim(String.drop(s, cm.count(s, 35))))}, cm.SNone{})),
    u => cm.SNone{})

# whether s holds a backtick not escaped
def cm.tick.in(s: String) -> Bool:
  match s:
    case SNil{}:
      False{}
    case SCon{Chr{92}, SCon{Chr{+c}, +t}}:
      cm.if(Bool, cm.ascii.punct(c), u => cm.tick.in(t), u => cm.tick.in(SCon{Chr{c}, t}))
    case SCon{Chr{+c}, +t}:
      U32.is_eq(c, 96) || cm.tick.in(t)

def cm.fence.r(+c: U32, +k: Nat, +ind: Nat, +r: String) -> cm.S:
  Bool.pick(cm.S, U32.is_eq(c, 96) && cm.tick.in(r), cm.SNone{}, cm.SFence{c, k, ind, cm.strip(cm.unescape(r))})

def cm.fence.s(+s: String, +ind: Nat) -> cm.S:
  cm.if(cm.S, (U32.is_eq(cm.hd(s), 96) || U32.is_eq(cm.hd(s), 126)) && Nat.is_ge(cm.count(s, cm.hd(s)), 3n),
    u => cm.fence.r(cm.hd(s), cm.count(s, cm.hd(s)), ind, String.drop(s, cm.count(s, cm.hd(s)))), u => cm.SNone{})

def cm.quote.s(ns: cm.Ln) -> cm.S:
  match ns:
    case cm.Ln{+col, +s}:
      Bool.pick(cm.S, U32.is_eq(cm.hd(s), 62), cm.SQuote{cm.advws(1n, cm.tl(s), 1n+col)}, cm.SNone{})

# a thematic break: how many of c, or 0 when something else is there
def cm.rule.n(s: String, +c: U32) -> Nat:
  match s:
    case SNil{}:
      0n
    case SCon{Chr{+x}, +t}:
      cm.if(Nat, U32.is_eq(x, c), u => 1n+cm.rule.n(t, c),
        u => cm.if(Nat, cm.sp(x), u => cm.rule.n(t, c), u => 0n))

def cm.rule.ok(s: String, +c: U32) -> Bool:
  match s:
    case SNil{}:
      True{}
    case SCon{Chr{+x}, +t}:
      (U32.is_eq(x, c) || cm.sp(x)) && cm.rule.ok(t, c)

def cm.rule(+s: String) -> Bool:
  (U32.is_eq(cm.hd(s), 45) || U32.is_eq(cm.hd(s), 95) || U32.is_eq(cm.hd(s), 42)) && cm.rule.ok(s, cm.hd(s)) && Nat.is_ge(cm.rule.n(s, cm.hd(s)), 3n)

def cm.setext(+s: String) -> Nat:
  cm.if(Nat, (U32.is_eq(cm.hd(s), 61) || U32.is_eq(cm.hd(s), 45)) && cm.blank.s(String.drop(s, cm.count(s, cm.hd(s)))),
    u => Bool.pick(Nat, U32.is_eq(cm.hd(s), 61), 1n, 2n), u => 0n)

# a list item's marker: none (width 0), or whether ordered, its character
# (bullet, or the delimiter after the number), its number and width
type cm.Mk is Data:
  cm.Mk{+ord: Bool, +ch: U32, +start: Nat, +len: Nat}

def cm.mark.ord(g: cm.Got) -> cm.Mk:
  match g:
    case cm.Got{+ds, +r}:
      Bool.pick(cm.Mk, Bool.not(String.is_empty(ds)) && (U32.is_eq(cm.hd(r), 46) || U32.is_eq(cm.hd(r), 41)) && Bool.not(cm.digit(cm.hd(r))),
        cm.Mk{True{}, cm.hd(r), cm.decval(ds, 0n), 1n+String.length(ds)}, cm.Mk{False{}, 0, 0n, 0n})

def cm.mark(+s: String) -> cm.Mk:
  cm.if(cm.Mk, U32.is_eq(cm.hd(s), 45) || U32.is_eq(cm.hd(s), 42) || U32.is_eq(cm.hd(s), 43), u => cm.Mk{False{}, cm.hd(s), 0n, 1n},
    u => cm.mark.ord(cm.span(~cm.digit, 9n, s)))

# the item: its width (ind: the spaces before its marker), and the line at
# its text
def cm.item.at(+ord: Bool, +ch: U32, +start: Nat, +mw: Nat, +para: Bool, +r: cm.Ln) -> cm.S:
  cm.if(cm.S, Bool.not(String.is_empty(cm.ln.s(r)) || cm.sp(cm.hd(cm.ln.s(r)))), u => cm.SNone{},
    u => cm.if(cm.S, para && (cm.blank(r) || (ord && Bool.not(Nat.is_eq(start, 1n)))), u => cm.SNone{},
      u => cm.if(cm.S, cm.blank(r), u => cm.SItem{ord, ch, start, Nat.add(mw, 1n), cm.advwsl(1n, r)},
        u => cm.if(cm.S, Nat.is_le(cm.indent(r), 4n), u => cm.SItem{ord, ch, start, Nat.add(mw, cm.indent(r)), cm.nonsp(r)},
          u => cm.SItem{ord, ch, start, Nat.add(mw, 1n), cm.advwsl(1n, r)}))))

def cm.item.mk(m: cm.Mk, +ind: Nat, +para: Bool, ns: cm.Ln) -> cm.S:
  match m ns:
    case cm.Mk{+ord, +ch, +start, +len} cm.Ln{+col, +s}:
      cm.if(cm.S, Nat.is_eq(len, 0n), u => cm.SNone{}, u => cm.item.at(ord, ch, start, Nat.add(ind, len), para, cm.Ln{Nat.add(col, len), String.drop(s, len)}))

def cm.html.s(+ln: cm.Ln, +para: Bool, +s: String) -> cm.S:
  cm.if(cm.S, U32.is_eq(cm.hd(s), 60) && Nat.is_gt(cm.html.kind(cm.tl(s), para), 0n),
    u => cm.SHtml{cm.html.kind(cm.tl(s), para), cm.ln.s(ln),
      Nat.is_le(cm.html.kind(cm.tl(s), para), 5n) && cm.html.ends(cm.html.kind(cm.tl(s), para), cm.html.from(cm.html.kind(cm.tl(s), para), cm.tl(s)))},
    u => cm.SNone{})

def cm.is.para(o: cm.O) -> Bool:
  match o:
    case cm.OPara{}:
      True{}
    case x:
      False{}

def cm.e.para(e: cm.E) -> Bool:
  match e:
    case cm.E{o, bl, ks, ls}:
      cm.is.para(o)

def cm.e.text(e: cm.E) -> String:
  match e:
    case cm.E{o, bl, ks, ls}:
      String.concat(List.reverse(&2, String, ls))

def cm.top(stack: List<&2, cm.E>) -> cm.E:
  match stack:
    case Nil{}:
      cm.E{cm.ODoc{}, [], [], []}
    case Con{e, t}:
      e

def cm.tr.text(r: cm.TR) -> String:
  match r:
    case cm.TR{t, rs}:
      t

def cm.setext.ok(+top: cm.E, +refs: List<&2, cm.Ref>) -> Bool:
  cm.e.para(top) && Bool.not(String.is_empty(cm.tr.text(cm.refs.take(1000n, cm.e.text(top), refs))))

# what the line starts, tried as commonmark-hs tries them: indented code,
# a fence, a quote, an ATX heading, a setext underline, a thematic break, a
# list item, an HTML block (lazy: the line may yet go on a paragraph a
# block it is not in holds)
def cm.start(+top: cm.E, +refs: List<&2, cm.Ref>, +lazy: Bool, +ln: cm.Ln) -> cm.S:
  cm.if(cm.S, Bool.not(cm.e.para(top)) && Bool.not(lazy) && Nat.is_ge(cm.indent(ln), 4n) && Bool.not(cm.blank(ln)), u => cm.SCode{cm.advl(4n, ln)},
    u => cm.if(cm.S, Nat.is_ge(cm.indent(ln), 4n), u => cm.SNone{},
      u => cm.or(cm.fence.s(cm.ln.s(cm.nonsp(ln)), cm.indent(ln)),
        u => cm.or(cm.quote.s(cm.nonsp(ln)),
          u => cm.or(cm.atx(cm.ln.s(cm.nonsp(ln))),
            u => cm.or(cm.if(cm.S, Nat.is_gt(cm.setext(cm.ln.s(cm.nonsp(ln))), 0n) && cm.setext.ok(top, refs), u => cm.SSetext{cm.setext(cm.ln.s(cm.nonsp(ln)))}, u => cm.SNone{}),
              u => cm.or(Bool.pick(cm.S, cm.rule(cm.ln.s(cm.nonsp(ln))), cm.SRule{}, cm.SNone{}),
                u => cm.or(cm.item.mk(cm.mark(cm.ln.s(cm.nonsp(ln))), cm.indent(ln), cm.e.para(top), cm.nonsp(ln)),
                  u => cm.html.s(ln, cm.e.para(top), cm.ln.s(cm.nonsp(ln)))))))))))

# Opening blocks
# --------------

# whether a block of kind o may hold an item (item) or another block
def cm.can(o: cm.O, +item: Bool) -> Bool:
  match o:
    case cm.ODoc{}:
      Bool.not(item)
    case cm.OQuote{}:
      Bool.not(item)
    case cm.OItem{w}:
      Bool.not(item)
    case cm.OList{a, b, c}:
      item
    case x:
      False{}

def cm.e.o(e: cm.E) -> cm.O:
  match e:
    case cm.E{o, bl, ks, ls}:
      o

def cm.st.stack(st: cm.St) -> List<&2, cm.E>:
  match st:
    case cm.St{s, r}:
      s

def cm.st.refs(st: cm.St) -> List<&2, cm.Ref>:
  match st:
    case cm.St{s, r}:
      r

def cm.st.top(+st: cm.St) -> cm.E:
  cm.top(cm.st.stack(st))

# the innermost blocks closed till one may hold the new one
def cm.room(fuel: Nat, +st: cm.St, +item: Bool, +l: Nat) -> cm.St:
  match fuel:
    case 0n:
      st
    case 1n+f:
      cm.if(cm.St, cm.can(cm.e.o(cm.st.top(st)), item), u => st, u => cm.room(f, cm.pop(st, l), item, l))

def cm.push(st: cm.St, e: cm.E) -> cm.St:
  match st:
    case cm.St{s, r}:
      cm.St{e <> s, r}

def cm.e.put(+k: cm.K, e: cm.E) -> cm.E:
  match e:
    case cm.E{o, bl, ks, ls}:
      cm.E{o, bl, k <> ks, ls}

def cm.e.line(+l: String, e: cm.E) -> cm.E:
  match e:
    case cm.E{o, bl, ks, ls}:
      cm.E{o, bl, ks, String.append(l, "\n") <> ls}

def cm.e.blank(+n: Nat, e: cm.E) -> cm.E:
  match e:
    case cm.E{o, bl, ks, ls}:
      cm.E{o, n <> bl, ks, ls}

# a closed block put in the innermost open one
def cm.put(st: cm.St, +k: cm.K) -> cm.St:
  match st:
    case cm.St{Con{e, t}, r}:
      cm.St{cm.e.put(k, e) <> t, r}
    case x:
      x

# a line added to the innermost open block
def cm.add(st: cm.St, +l: String) -> cm.St:
  match st:
    case cm.St{Con{e, t}, r}:
      cm.St{cm.e.line(l, e) <> t, r}
    case x:
      x

def cm.add.blank(st: cm.St, +n: Nat) -> cm.St:
  match st:
    case cm.St{Con{e, t}, r}:
      cm.St{cm.e.blank(n, e) <> t, r}
    case x:
      x

def cm.depth(+st: cm.St) -> Nat:
  Nat.sub(List.length(&2, cm.E, cm.st.stack(st)), 1n)

def cm.new(o: cm.O) -> cm.E:
  cm.E{o, [], [], []}

def cm.k(b: cm.B) -> cm.K:
  cm.K{b, [], False{}, False{}}

# what a start leaves: a container opened (the line goes on), a leaf that
# takes the rest of the line as its first, the line used up, or nothing
type cm.A is Data:
  cm.AGo{+st: cm.St, +ln: cm.Ln}
  cm.ALeaf{+st: cm.St, +line: String}
  cm.ADone{+st: cm.St}
  cm.ANone{}

def cm.list.same(o: cm.O, +ord: Bool, +ch: U32) -> Bool:
  match o:
    case cm.OList{+o2, +c2, s}:
      Bool.pick(Bool, o2, ord && U32.is_eq(c2, ch), Bool.not(ord) && U32.is_eq(c2, ch))
    case x:
      False{}

def cm.setext.at(r: cm.TR, +lvl: Nat, +rest: List<&2, cm.E>) -> cm.St:
  match r:
    case cm.TR{+text, +refs}:
      cm.put(cm.St{rest, refs}, cm.k(cm.Head{lvl, text}))

# a setext underline: the paragraph open (its references taken) becomes a
# heading
def cm.setext.apply(st: cm.St, +lvl: Nat) -> cm.St:
  match st:
    case cm.St{Con{+e, +rest}, +refs}:
      cm.setext.at(cm.refs.take(1000n, cm.e.text(e), refs), lvl, rest)
    case x:
      x

def cm.apply(s: cm.S, +st: cm.St, +l: Nat) -> cm.A:
  match s:
    case cm.SNone{}:
      cm.ANone{}
    case cm.SQuote{+ln}:
      cm.AGo{cm.push(cm.room(cm.depth(st), st, False{}, l), cm.new(cm.OQuote{})), ln}
    case cm.SAtx{+lvl, +text}:
      cm.ADone{cm.put(cm.room(cm.depth(st), st, False{}, l), cm.k(cm.Head{lvl, text}))}
    case cm.SFence{+ch, +n, +off, +info}:
      cm.ADone{cm.push(cm.room(cm.depth(st), st, False{}, l), cm.new(cm.OFence{ch, n, off, info}))}
    case cm.SHtml{+kind, +line, +ends}:
      cm.ADone{cm.if(cm.St, ends, u => cm.pop(cm.add(cm.push(cm.room(cm.depth(st), st, False{}, l), cm.new(cm.OHtml{kind})), line), l),
        u => cm.add(cm.push(cm.room(cm.depth(st), st, False{}, l), cm.new(cm.OHtml{kind})), line))}
    case cm.SSetext{+lvl}:
      cm.ADone{cm.setext.apply(st, lvl)}
    case cm.SRule{}:
      cm.ADone{cm.put(cm.room(cm.depth(st), st, False{}, l), cm.k(cm.Rule{}))}
    case cm.SItem{+ord, +ch, +start, +w, +ln}:
      cm.AGo{cm.push(cm.if(cm.St, cm.list.same(cm.e.o(cm.st.top(st)), ord, ch), u => st,
        u => cm.push(cm.room(cm.depth(st), st, False{}, l), cm.new(cm.OList{ord, ch, start}))), cm.new(cm.OItem{w})), ln}
    case cm.SCode{+ln}:
      cm.ALeaf{cm.push(cm.room(cm.depth(st), st, False{}, l), cm.new(cm.OCode{})), cm.ln.s(ln)}

# what the starts left: the state, the line, whether any started, and
# what is left to do (0: the line's text is left, 1: add it as a line, 2:
# nothing)
type cm.R is Data:
  cm.R{+st: cm.St, +ln: cm.Ln, +any: Bool, +mode: Nat}

def cm.starts.at(a: cm.A, +st: cm.St, +ln: cm.Ln, +any: Bool, more: cm.St -> cm.Ln -> cm.R) -> cm.R:
  match a:
    case cm.ANone{}:
      cm.R{st, ln, any, 0n}
    case cm.AGo{+s2, +l2}:
      more(s2, l2)
    case cm.ALeaf{+s2, +line}:
      cm.R{s2, cm.Ln{0n, line}, True{}, 1n}
    case cm.ADone{+s2}:
      cm.R{s2, ln, True{}, 2n}

def cm.starts(fuel: Nat, +st: cm.St, +ln: cm.Ln, +lazy: Bool, +any: Bool, +l: Nat) -> cm.R:
  match fuel:
    case 0n:
      cm.R{st, ln, any, 0n}
    case 1n+f:
      cm.starts.at(cm.apply(cm.start(cm.st.top(st), cm.st.refs(st), lazy && Bool.not(any), ln), st, l), st, ln, any,
        s2 => l2 => cm.starts(f, s2, l2, lazy, True{}, l))

def cm.is.lines(o: cm.O) -> Bool:
  match o:
    case cm.OCode{}:
      True{}
    case cm.OFence{a, b, c, d}:
      True{}
    case cm.OHtml{k}:
      True{}
    case x:
      False{}

def cm.html.k(o: cm.O) -> Nat:
  match o:
    case cm.OHtml{+k}:
      k
    case x:
      0n

# a line added to the open code or HTML block (one that ends here closed)
def cm.add.lines(+st: cm.St, +s: String, +l: Nat) -> cm.St:
  cm.if(cm.St, Nat.is_gt(cm.html.k(cm.e.o(cm.st.top(st))), 0n) && Nat.is_le(cm.html.k(cm.e.o(cm.st.top(st))), 5n) && cm.html.ends(cm.html.k(cm.e.o(cm.st.top(st))), s),
    u => cm.pop(cm.add(st, s), l), u => cm.add(st, s))

# after the starts: the text left goes on a paragraph (the lazy one, the
# one open, or a new one)
def cm.line.r(+orig: cm.St, r: cm.R, +lazy: Bool, +l: Nat) -> cm.St:
  match r:
    case cm.R{+st, +ln, +any, +mode}:
      cm.if(cm.St, Nat.is_eq(mode, 2n), u => st,
        u => cm.if(cm.St, Nat.is_eq(mode, 1n), u => cm.add(st, cm.ln.s(ln)),
          u => cm.if(cm.St, Bool.not(any) && lazy, u => cm.add(orig, cm.ln.s(cm.nonsp(ln))),
            u => cm.if(cm.St, cm.e.para(cm.st.top(st)), u => cm.add(st, cm.ln.s(cm.nonsp(ln))),
              u => cm.if(cm.St, cm.blank(ln), u => st,
                u => cm.add(cm.push(cm.room(cm.depth(st), st, False{}, l), cm.new(cm.OPara{})), cm.ln.s(cm.nonsp(ln))))))))

# the line, past the blocks it goes on (st: the blocks it does not go on
# closed)
def cm.line.c(+orig: cm.St, +st: cm.St, +ln: cm.Ln, +lazy: Bool, +l: Nat) -> cm.St:
  cm.if(cm.St, cm.blank(ln),
    u => cm.if(cm.St, cm.is.lines(cm.e.o(cm.st.top(st))), u => cm.add(st, cm.ln.s(ln)), u => cm.add.blank(st, l)),
    u => cm.if(cm.St, cm.is.lines(cm.e.o(cm.st.top(st))), u => cm.add.lines(st, cm.ln.s(ln), l),
      u => cm.line.r(orig, cm.starts(Nat.add(String.length(cm.ln.s(ln)), 1n), st, ln, lazy, False{}, l), lazy, l)))

def cm.line.w(+st: cm.St, +l: Nat, w: cm.W) -> cm.St:
  match w:
    case cm.W{+k, +ln, +end}:
      cm.if(cm.St, end, u => cm.pop(st, l),
        u => cm.line.c(st, cm.popn(Nat.sub(cm.depth(st), k), st, l), ln,
          Nat.is_gt(Nat.sub(cm.depth(st), k), 0n) && cm.e.para(cm.st.top(st)), l))

def cm.tl.e(xs: List<&2, cm.E>) -> List<&2, cm.E>:
  match xs:
    case Nil{}:
      []
    case Con{x, t}:
      t

def cm.outer(stack: List<&2, cm.E>) -> List<&2, cm.E>:
  cm.tl.e(List.reverse(&2, cm.E, stack))

# a line read (l: its number, from 1)
def cm.line(+st: cm.St, +l: Nat, +text: String) -> cm.St:
  cm.line.w(st, l, cm.walk(cm.outer(cm.st.stack(st)), cm.Ln{0n, text}, 0n))

def cm.lines(ls: List<&2, String>, +st: cm.St, +l: Nat) -> cm.St:
  match ls:
    case Nil{}:
      st
    case Con{+x, +t}:
      cm.lines(t, cm.line(st, l, x), 1n+l)

# A text read: its blocks, and the references it defines
type cm.Doc is Data:
  cm.Doc{+blocks: List<&2, cm.B>, +refs: List<&2, cm.Ref>}

def cm.doc.of(st: cm.St) -> cm.Doc:
  match st:
    case cm.St{Con{cm.E{o, bl, +ks, ls}, t}, +refs}:
      cm.Doc{cm.bs(ks, []), refs}
    case cm.St{Nil{}, +refs}:
      cm.Doc{[], refs}

def cm.close.all(+st: cm.St, +l: Nat) -> cm.St:
  cm.popn(cm.depth(st), st, l)

def cm.read(+s: String) -> cm.Doc:
  cm.doc.of(cm.close.all(cm.lines(cm.split(s, "", False{}), cm.St{[cm.new(cm.ODoc{})], []}, 1n), Nat.add(List.length(&2, String, cm.split(s, "", False{})), 1n)))

# Inlines
# -------

type cm.I is Data:
  cm.IText{+s: String}
  cm.ICode{+s: String}
  cm.ISoft{}
  cm.IHard{}
  cm.IEm{+kids: List<&2, cm.I>}
  cm.IStrong{+kids: List<&2, cm.I>}
  cm.ILink{+url: String, +title: String, +kids: List<&2, cm.I>}
  cm.IImg{+url: String, +title: String, +kids: List<&2, cm.I>}
  cm.IRaw{+s: String}

# a letter, digit or mark (commonmark-hs's word characters; past ASCII, all
# but the punctuation and symbol blocks)
def cm.word(+c: U32) -> Bool:
  cm.if(Bool, U32.is_lt(c, 128), u => cm.alnum(c),
    u => Bool.not(cm.uspace(c)
      || (U32.is_ge(c, 161) && U32.is_le(c, 191) && Bool.not(U32.is_eq(c, 170) || U32.is_eq(c, 178) || U32.is_eq(c, 179) || U32.is_eq(c, 181) || U32.is_eq(c, 185) || U32.is_eq(c, 186) || U32.is_eq(c, 188) || U32.is_eq(c, 189) || U32.is_eq(c, 190)))
      || U32.is_eq(c, 215) || U32.is_eq(c, 247)
      || (U32.is_ge(c, 706) && U32.is_le(c, 709)) || (U32.is_ge(c, 722) && U32.is_le(c, 735)) || (U32.is_ge(c, 741) && U32.is_le(c, 747)) || U32.is_eq(c, 749) || (U32.is_ge(c, 751) && U32.is_le(c, 767))
      || U32.is_eq(c, 894) || U32.is_eq(c, 903) || U32.is_eq(c, 1370) || (U32.is_ge(c, 1371) && U32.is_le(c, 1375)) || U32.is_eq(c, 1417) || U32.is_eq(c, 1418)
      || (U32.is_ge(c, 8192) && U32.is_le(c, 8303)) || (U32.is_ge(c, 8352) && U32.is_le(c, 8399)) || (U32.is_ge(c, 8448) && U32.is_le(c, 8527) && Bool.not(U32.is_eq(c, 8450) || U32.is_eq(c, 8455) || (U32.is_ge(c, 8458) && U32.is_le(c, 8467)) || U32.is_eq(c, 8469) || (U32.is_ge(c, 8473) && U32.is_le(c, 8477)) || U32.is_eq(c, 8484) || U32.is_eq(c, 8486) || U32.is_eq(c, 8488) || (U32.is_ge(c, 8490) && U32.is_le(c, 8493)) || (U32.is_ge(c, 8495) && U32.is_le(c, 8505)) || (U32.is_ge(c, 8508) && U32.is_le(c, 8511)) || (U32.is_ge(c, 8517) && U32.is_le(c, 8521)) || U32.is_eq(c, 8526)))
      || (U32.is_ge(c, 8592) && U32.is_le(c, 9311)) || (U32.is_ge(c, 9372) && U32.is_le(c, 9449)) || (U32.is_ge(c, 9472) && U32.is_le(c, 10101)) || (U32.is_ge(c, 10132) && U32.is_le(c, 11263))
      || (U32.is_ge(c, 11776) && U32.is_le(c, 11903)) || (U32.is_ge(c, 12289) && U32.is_le(c, 12292)) || (U32.is_ge(c, 12296) && U32.is_le(c, 12320)) || U32.is_eq(c, 12336) || U32.is_eq(c, 12349) || U32.is_eq(c, 12448) || U32.is_eq(c, 12539)
      || (U32.is_ge(c, 65040) && U32.is_le(c, 65071)) || (U32.is_ge(c, 65072) && U32.is_le(c, 65135)) || (U32.is_ge(c, 65281) && U32.is_le(c, 65295)) || (U32.is_ge(c, 65306) && U32.is_le(c, 65312)) || (U32.is_ge(c, 65339) && U32.is_le(c, 65344)) || (U32.is_ge(c, 65371) && U32.is_le(c, 65381)) || (U32.is_ge(c, 65504) && U32.is_le(c, 65518)) || (U32.is_ge(c, 65529) && U32.is_le(c, 65533))
      || (U32.is_ge(c, 126976) && U32.is_le(c, 129791) && Bool.not(U32.is_ge(c, 127462) && U32.is_le(c, 127487)) && Bool.not(U32.is_ge(c, 127995) && U32.is_le(c, 127999)))))

# white space to emphasis: a line end, the text's ends (0), or Unicode
# white space
def cm.white(+c: U32) -> Bool:
  U32.is_eq(c, 0) || cm.uspace(c)

def cm.punct(+c: U32) -> Bool:
  Bool.not(cm.white(c) || cm.word(c))

# The reader's stack: inlines read, runs of * or _ (the character, how
# many are left, how long the run was, whether it may open, close),
# brackets (an image's "![", whether a link may still end at it, the text
# after it and its length) and brackets that made nothing (text, but no
# reference's label holds them)
type cm.X is Data:
  cm.XI{+i: cm.I}
  cm.XD{+c: U32, +n: Nat, +len: Nat, +op: Bool, +cl: Bool}
  cm.XB{+img: Bool, +active: Bool, +src: String, +n0: Nat}
  cm.XL{+s: String}

def cm.chars(+c: U32, n: Nat) -> String:
  match n:
    case 0n:
      ""
    case 1n+m:
      SCon{Chr{c}, cm.chars(c, m)}

def cm.x.inl(x: cm.X) -> cm.I:
  match x:
    case cm.XI{i}:
      i
    case cm.XD{+c, +n, l, o, k}:
      cm.IText{cm.chars(c, n)}
    case cm.XB{+img, a, s, n}:
      cm.IText{Bool.pick(String, img, "![", "[")}
    case cm.XL{s}:
      cm.IText{s}

# a stack (newest first) as inlines, oldest first
def cm.x.out(xs: List<&2, cm.X>, +acc: List<&2, cm.I>) -> List<&2, cm.I>:
  match xs:
    case Nil{}:
      acc
    case Con{x, +t}:
      cm.x.out(t, cm.x.inl(x) <> acc)

# items, oldest first, as inlines
def cm.x.map(xs: List<&2, cm.X>) -> List<&2, cm.I>:
  match xs:
    case Nil{}:
      []
    case Con{x, +t}:
      cm.x.inl(x) <> cm.x.map(t)

# Emphasis (the spec's process_emphasis)
# --------------------------------------

def cm.rule3(+ol: Nat, +oo: Bool, +oc: Bool, +cl: Nat, +co: Bool, +cc: Bool) -> Bool:
  Bool.not((oo && oc) || (co && cc)) || Nat.is_eq(Nat.mod(cl, 3n), 0n) || Bool.not(Nat.is_eq(Nat.mod(Nat.add(ol, cl), 3n), 0n))

# an opener for a closer of c (length cl, may open co): found (the stack
# below it, the items between it and the closer, oldest first, and it),
# or not
type cm.F is Data:
  cm.FYes{+below: List<&2, cm.X>, +between: List<&2, cm.X>, +n: Nat, +len: Nat, +op: Bool, +cl: Bool}
  cm.FNo{}

def cm.find.d(+c2: U32, +n2: Nat, +l2: Nat, +o2: Bool, +k2: Bool, +t: List<&2, cm.X>, +c: U32, +cl: Nat, +co: Bool, +between: List<&2, cm.X>, more: Unit -> cm.F) -> cm.F:
  cm.if(cm.F, U32.is_eq(c2, c) && o2 && Nat.is_gt(n2, 0n) && cm.rule3(l2, o2, k2, cl, co, True{}),
    u => cm.FYes{t, between, n2, l2, o2, k2}, u => more(Unit{}))

def cm.find(st: List<&2, cm.X>, +c: U32, +cl: Nat, +co: Bool, +between: List<&2, cm.X>) -> cm.F:
  match st:
    case Nil{}:
      cm.FNo{}
    case Con{cm.XD{+c2, +n2, +l2, +o2, +k2}, +t}:
      cm.find.d(c2, n2, l2, o2, k2, t, c, cl, co, between, u => cm.find(t, c, cl, co, cm.XD{c2, n2, l2, o2, k2} <> between))
    case Con{+x, +t}:
      cm.find(t, c, cl, co, x <> between)

def cm.wrap(+k: Nat, +kids: List<&2, cm.I>) -> cm.I:
  Bool.pick(cm.I, Nat.is_eq(k, 2n), cm.IStrong{kids}, cm.IEm{kids})

def cm.push.d(+c: U32, +n: Nat, +len: Nat, +op: Bool, +cl: Bool, +st: List<&2, cm.X>) -> List<&2, cm.X>:
  Bool.pick(List<&2, cm.X>, op, cm.XD{c, n, len, op, cl} <> st, cm.XI{cm.IText{cm.chars(c, n)}} <> st)

def cm.close.f(f: cm.F, +c: U32, +n: Nat, +len: Nat, +op: Bool, +cl: Bool, +st: List<&2, cm.X>, more: Nat -> List<&2, cm.X> -> List<&2, cm.X>) -> List<&2, cm.X>:
  match f:
    case cm.FNo{}:
      cm.push.d(c, n, len, op, cl, st)
    case cm.FYes{+below, +between, +n2, +l2, +o2, +k2}:
      more(Nat.sub(n, Bool.pick(Nat, Nat.is_ge(n, 2n) && Nat.is_ge(n2, 2n), 2n, 1n)),
        cm.XI{cm.wrap(Bool.pick(Nat, Nat.is_ge(n, 2n) && Nat.is_ge(n2, 2n), 2n, 1n), cm.x.map(between))}
          <> Bool.pick(List<&2, cm.X>, Nat.is_gt(n2, Bool.pick(Nat, Nat.is_ge(n, 2n) && Nat.is_ge(n2, 2n), 2n, 1n)),
               cm.XD{c, Nat.sub(n2, Bool.pick(Nat, Nat.is_ge(n, 2n) && Nat.is_ge(n2, 2n), 2n, 1n)), l2, o2, k2} <> below, below))

# a closing run of c (n of it left) against the stack
def cm.close.run(fuel: Nat, +c: U32, +n: Nat, +len: Nat, +op: Bool, +cl: Bool, +st: List<&2, cm.X>) -> List<&2, cm.X>:
  match fuel:
    case 0n:
      cm.push.d(c, n, len, op, cl, st)
    case 1n+f:
      cm.if(List<&2, cm.X>, Nat.is_eq(n, 0n), u => st,
        u => cm.close.f(cm.find(st, c, len, op, []), c, n, len, op, cl, st, n2 => s2 => cm.close.run(f, c, n2, len, op, cl, s2)))

def cm.emph.go(xs: List<&2, cm.X>, +st: List<&2, cm.X>) -> List<&2, cm.X>:
  match xs:
    case Nil{}:
      st
    case Con{cm.XD{+c, +n, +len, +op, +cl}, +t}:
      cm.emph.go(t, cm.if(List<&2, cm.X>, cl, u => cm.close.run(n, c, n, len, op, cl, st), u => cm.push.d(c, n, len, op, cl, st)))
    case Con{+x, +t}:
      cm.emph.go(t, x <> st)

# items (oldest first) with their emphasis matched, as inlines
def cm.emph(+xs: List<&2, cm.X>) -> List<&2, cm.I>:
  cm.x.out(cm.emph.go(xs, []), [])

# Reading inlines
# ---------------

# spaces, tabs and line ends dropped at the start
def cm.trim.w.go(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, +t}:
      cm.if(String, cm.sp(c) || U32.is_eq(c, 10) || U32.is_eq(c, 13), u => cm.trim.w.go(t), u => SCon{Chr{c}, t})

# and at both ends
def cm.trim.w(+s: String) -> String:
  String.reverse(cm.trim.w.go(String.reverse(cm.trim.w.go(s))))

# the text read so far (backwards) as an inline on the stack
def cm.flush(+buf: String, +st: List<&2, cm.X>) -> List<&2, cm.X>:
  Bool.pick(List<&2, cm.X>, String.is_empty(buf), st, cm.XI{cm.IText{String.reverse(buf)}} <> st)

# a character a backslash escapes (ASCII, not a letter, digit or space)
def cm.esc.ok(+c: U32) -> Bool:
  U32.is_lt(c, 128) && U32.is_gt(c, 0) && Bool.not(cm.alnum(c) || cm.ws(c))

# Code spans

# after an opening run of n backticks: the text up to the next run of
# just n, and what follows that run
def cm.code.at(+k: Nat, +t: String, +n: Nat, +acc: String, more: String -> String -> Maybe<&2, cm.Got>) -> Maybe<&2, cm.Got>:
  cm.if(Maybe<&2, cm.Got>, Nat.is_eq(k, n), u => Some{cm.Got{String.reverse(acc), String.drop(t, Nat.sub(k, 1n))}},
    u => more(String.drop(t, Nat.sub(k, 1n)), String.append(cm.chars(96, k), acc)))

def cm.code.close(+fuel: Nat, s: String, +n: Nat, +acc: String) -> Maybe<&2, cm.Got>:
  match fuel s:
    case 0n x:
      None{}
    case 1n+f SNil{}:
      None{}
    case 1n+f SCon{Chr{+c}, +t}:
      cm.if(Maybe<&2, cm.Got>, U32.is_eq(c, 96), u => cm.code.at(Nat.add(cm.count(t, 96), 1n), t, n, acc, r => a => cm.code.close(f, r, n, a)),
        u => cm.code.close(f, t, n, SCon{Chr{c}, acc}))

def cm.nl.sp(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, t}:
      SCon{Chr{Bool.pick(U32, U32.is_eq(c, 10), 32, c)}, cm.nl.sp(t)}

def cm.all.sp(s: String) -> Bool:
  match s:
    case SNil{}:
      True{}
    case SCon{Chr{+c}, t}:
      U32.is_eq(c, 32) && cm.all.sp(t)

# a code span's text: line ends as spaces, and one space off each end
# when both ends have one (and it is not all spaces)
def cm.code.norm.at(+m: String) -> String:
  cm.if(String, Bool.not(cm.all.sp(m)) && U32.is_eq(cm.hd(m), 32) && U32.is_eq(cm.hd(String.reverse(m)), 32),
    u => String.reverse(cm.tl(String.reverse(cm.tl(m)))), u => m)

def cm.code.norm(+s: String) -> String:
  cm.code.norm.at(cm.nl.sp(s))

# Autolinks

def cm.scheme.c(+c: U32) -> Bool:
  cm.alnum(c) || U32.is_eq(c, 43) || U32.is_eq(c, 46) || U32.is_eq(c, 45)

def cm.uri.c(+c: U32) -> Bool:
  (U32.is_gt(c, 32) || U32.is_eq(c, 11) || U32.is_eq(c, 12)) && Bool.not(U32.is_eq(c, 60) || U32.is_eq(c, 62))

def cm.uri.end(+sch: String, g: cm.Got) -> Maybe<&2, cm.Got>:
  match g:
    case cm.Got{+u, +r}:
      Bool.pick(Maybe<&2, cm.Got>, U32.is_eq(cm.hd(r), 62), Some{cm.Got{String.append(sch, SCon{Chr{58}, u}), cm.tl(r)}}, None{})

def cm.uri.at(g: cm.Got) -> Maybe<&2, cm.Got>:
  match g:
    case cm.Got{+sch, +r}:
      cm.if(Maybe<&2, cm.Got>, Nat.is_ge(String.length(sch), 2n) && Nat.is_le(String.length(sch), 32n) && U32.is_eq(cm.hd(r), 58),
        u => cm.uri.end(sch, cm.span(~cm.uri.c, String.length(r), cm.tl(r))), u => None{})

# an absolute URI after "<": it, and what follows its ">"
def cm.auto.uri(+s: String) -> Maybe<&2, cm.Got>:
  cm.if(Maybe<&2, cm.Got>, cm.letter(cm.hd(s)), u => cm.uri.at(cm.span(~cm.scheme.c, 33n, s)), u => None{})

def cm.email.c(+c: U32) -> Bool:
  cm.alnum(c) || cm.has(".!#$%&'*+/=?^_`{|}~-]", c)

# a domain after "@": labels of letters, digits and "-" (not before a
# "." or the text's end), "." between them; it and what follows
def cm.domain(+fuel: Nat, s: String, +acc: String, +start: Bool) -> Maybe<&2, cm.Got>:
  match fuel s:
    case 0n x:
      None{}
    case 1n+f SNil{}:
      Bool.pick(Maybe<&2, cm.Got>, start, None{}, Some{cm.Got{String.reverse(acc), ""}})
    case 1n+f SCon{Chr{+c}, +t}:
      cm.if(Maybe<&2, cm.Got>, cm.alnum(c), u => cm.domain(f, t, SCon{Chr{c}, acc}, False{}),
        u => cm.if(Maybe<&2, cm.Got>, Bool.not(start) && U32.is_eq(c, 45) && Bool.not(String.is_empty(t)) && Bool.not(U32.is_eq(cm.hd(t), 46)), u => cm.domain(f, t, SCon{Chr{c}, acc}, False{}),
          u => cm.if(Maybe<&2, cm.Got>, Bool.not(start) && U32.is_eq(c, 46), u => cm.domain(f, t, SCon{Chr{c}, acc}, True{}),
            u => Bool.pick(Maybe<&2, cm.Got>, start, None{}, Some{cm.Got{String.reverse(acc), SCon{Chr{c}, t}}}))))

def cm.email.dom(+name: String, m: Maybe<&2, cm.Got>) -> Maybe<&2, cm.Got>:
  match m:
    case Some{cm.Got{+d, +r}}:
      Bool.pick(Maybe<&2, cm.Got>, U32.is_eq(cm.hd(r), 62), Some{cm.Got{String.append(name, SCon{Chr{64}, d}), cm.tl(r)}}, None{})
    case None{}:
      None{}

def cm.email.at(g: cm.Got) -> Maybe<&2, cm.Got>:
  match g:
    case cm.Got{+name, +r}:
      cm.if(Maybe<&2, cm.Got>, Bool.not(String.is_empty(name)) && U32.is_eq(cm.hd(r), 64),
        u => cm.email.dom(name, cm.domain(String.length(r), cm.tl(r), "", True{})), u => None{})

# an email address after "<": it, and what follows its ">"
def cm.auto.email(+s: String) -> Maybe<&2, cm.Got>:
  cm.email.at(cm.span(~cm.email.c, String.length(s), s))

# Runs of * and _: whether they may open or close emphasis, by the
# characters before and after them (0: the text's ends, as white space)

def cm.flank.lr(+c: U32, +k: Nat, +pp: Bool, +fp: Bool, +lf: Bool, +rf: Bool, +st: List<&2, cm.X>) -> List<&2, cm.X>:
  cm.XD{c, k, k, lf && (U32.is_eq(c, 42) || Bool.not(rf) || pp), rf && (U32.is_eq(c, 42) || Bool.not(lf) || fp)} <> st

def cm.flank.pf(+c: U32, +k: Nat, +pw: Bool, +pp: Bool, +fw: Bool, +fp: Bool, +st: List<&2, cm.X>) -> List<&2, cm.X>:
  cm.flank.lr(c, k, pp, fp, Bool.not(fw) && (Bool.not(fp) || pw || pp), Bool.not(pw) && (Bool.not(pp) || fw || fp), st)

def cm.flank(+c: U32, +k: Nat, +prev: U32, +next: U32, +st: List<&2, cm.X>) -> List<&2, cm.X>:
  cm.flank.pf(c, k, cm.white(prev), cm.punct(prev), cm.white(next), Bool.not(cm.white(next) || cm.word(next)), st)

# Links and images, at a "]"

# the nearest bracket on the stack: the items above it (oldest first),
# whether a bracket that made nothing is among them, it, and the stack
# below it
type cm.BF is Data:
  cm.BYes{+above: List<&2, cm.X>, +lit: Bool, +img: Bool, +active: Bool, +src: String, +n0: Nat, +below: List<&2, cm.X>}
  cm.BNo{}

def cm.bfind(st: List<&2, cm.X>, +above: List<&2, cm.X>, +lit: Bool) -> cm.BF:
  match st:
    case Nil{}:
      cm.BNo{}
    case Con{cm.XB{+img, +a, +src, +n0}, +t}:
      cm.BYes{above, lit, img, a, src, n0, t}
    case Con{cm.XL{+s}, +t}:
      cm.bfind(t, cm.XL{s} <> above, True{})
    case Con{+x, +t}:
      cm.bfind(t, x <> above, lit)

# items (oldest first) pushed on a stack
def cm.push.all(xs: List<&2, cm.X>, +st: List<&2, cm.X>) -> List<&2, cm.X>:
  match xs:
    case Nil{}:
      st
    case Con{x, +t}:
      cm.push.all(t, x <> st)

# the "[" of every link below a link made: no link holds a link
def cm.deact(st: List<&2, cm.X>) -> List<&2, cm.X>:
  match st:
    case Nil{}:
      []
    case Con{cm.XB{+img, +a, +src, +n0}, +t}:
      cm.XB{img, a && img, src, n0} <> cm.deact(t)
    case Con{x, +t}:
      x <> cm.deact(t)

def cm.ref.lk(m: Maybe<&2, cm.Ref>, +rest: String) -> Maybe<&2, cm.Lk>:
  match m:
    case Some{cm.Ref{k, +u, +ti}}:
      Some{cm.Lk{u, ti, rest}}
    case None{}:
      None{}

def cm.ref.label(m: Maybe<&2, cm.Got>, +key: String, +s: String, +refs: List<&2, cm.Ref>) -> Maybe<&2, cm.Lk>:
  match m:
    case Some{cm.Got{+lab, +r}}:
      cm.ref.lk(cm.ref.find(refs, cm.key(Bool.pick(String, String.is_empty(lab), key, lab))), r)
    case None{}:
      cm.ref.lk(cm.ref.find(refs, cm.key(key)), s)

# a reference after "]": "[label]", "[]" or nothing (the text's own key)
def cm.ref.link(+key: String, +s: String, +refs: List<&2, cm.Ref>) -> Maybe<&2, cm.Lk>:
  cm.ref.label(cm.if(Maybe<&2, cm.Got>, U32.is_eq(cm.hd(s), 91), u => cm.label(cm.tl(s)), u => None{}), key, s, refs)

def cm.or.lk(m: Maybe<&2, cm.Lk>, more: Unit -> Maybe<&2, cm.Lk>) -> Maybe<&2, cm.Lk>:
  match m:
    case Some{x}:
      Some{x}
    case None{}:
      more(Unit{})

# what follows a "]" that makes a link: an inline one, or a reference
def cm.suffix(+key: String, +s: String, +refs: List<&2, cm.Ref>) -> Maybe<&2, cm.Lk>:
  cm.or.lk(cm.inline.link(s), u => cm.ref.link(key, s, refs))

# The reader's state after a step: the text left, the character before
# it, the text read and not yet on the stack (backwards), and the stack
type cm.Step is Data:
  cm.Step{+s: String, +prev: U32, +buf: String, +st: List<&2, cm.X>}

def cm.link.mk(+img: Bool, +url: String, +title: String, +kids: List<&2, cm.I>) -> cm.I:
  Bool.pick(cm.I, img, cm.IImg{url, title, kids}, cm.ILink{url, title, kids})

# a bracket that made nothing: both brackets as text
def cm.br.fail(+above: List<&2, cm.X>, +img: Bool, +below: List<&2, cm.X>, +t: String) -> cm.Step:
  cm.Step{t, 93, "", cm.XL{"]"} <> cm.push.all(above, cm.XL{Bool.pick(String, img, "![", "[")} <> below)}

def cm.br.lk(m: Maybe<&2, cm.Lk>, +above: List<&2, cm.X>, +img: Bool, +below: List<&2, cm.X>, +t: String) -> cm.Step:
  match m:
    case Some{cm.Lk{+url, +title, +rest}}:
      cm.Step{rest, 41, "", cm.XI{cm.link.mk(img, url, title, cm.emph(above))} <> Bool.pick(List<&2, cm.X>, img, below, cm.deact(below))}
    case None{}:
      cm.br.fail(above, img, below, t)

def cm.br.key(+lit: Bool, +inside: String) -> String:
  Bool.pick(String, lit || Nat.is_gt(String.length(inside), 999n), "", inside)

# a "]" (t after it) closing the nearest bracket
def cm.br.at(bf: cm.BF, +t: String, +refs: List<&2, cm.Ref>, +st: List<&2, cm.X>) -> cm.Step:
  match bf:
    case cm.BNo{}:
      cm.Step{t, 93, "", cm.XL{"]"} <> st}
    case cm.BYes{+above, +lit, +img, +active, +src, +n0, +below}:
      cm.if(cm.Step, active,
        u => cm.br.lk(cm.suffix(cm.br.key(lit, String.take(src, Nat.sub(n0, Nat.add(String.length(t), 1n)))), t, refs), above, img, below, t),
        u => cm.br.fail(above, img, below, t))

# One step: the character c, t after it
def cm.step.sp(+k: Nat, +r: String, +buf: String, +st: List<&2, cm.X>) -> cm.Step:
  cm.if(cm.Step, U32.is_eq(cm.hd(r), 10),
    u => Bool.pick(cm.Step, Nat.is_ge(k, 2n), cm.Step{cm.tl(r), 10, "", cm.XI{cm.IHard{}} <> cm.flush(buf, st)}, cm.Step{r, 32, buf, st}),
    u => cm.Step{r, 32, String.append(cm.chars(32, k), buf), st})

def cm.step.code(m: Maybe<&2, cm.Got>, +k: Nat, +r: String, +buf: String, +st: List<&2, cm.X>) -> cm.Step:
  match m:
    case Some{cm.Got{+a, +rest}}:
      cm.Step{rest, 96, "", cm.XI{cm.ICode{cm.code.norm(a)}} <> cm.flush(buf, st)}
    case None{}:
      cm.Step{r, 96, String.append(cm.chars(96, k), buf), st}

def cm.step.ent(m: Maybe<&2, cm.Got>, +t: String, +buf: String, +st: List<&2, cm.X>) -> cm.Step:
  match m:
    case Some{cm.Got{+v, +rest}}:
      cm.Step{rest, 59, String.append(String.reverse(v), buf), st}
    case None{}:
      cm.Step{t, 38, SCon{Chr{38}, buf}, st}

def cm.step.html(m: Maybe<&2, String>, +t: String, +buf: String, +st: List<&2, cm.X>) -> cm.Step:
  match m:
    case Some{+rest}:
      cm.Step{rest, 62, "", cm.XI{cm.IRaw{SCon{Chr{60}, String.take(t, Nat.sub(String.length(t), String.length(rest)))}}} <> cm.flush(buf, st)}
    case None{}:
      cm.Step{t, 60, SCon{Chr{60}, buf}, st}

def cm.step.email(m: Maybe<&2, cm.Got>, +t: String, +buf: String, +st: List<&2, cm.X>) -> cm.Step:
  match m:
    case Some{cm.Got{+a, +rest}}:
      cm.Step{rest, 62, "", cm.XI{cm.ILink{String.append("mailto:", a), "", [cm.IText{a}]}} <> cm.flush(buf, st)}
    case None{}:
      cm.step.html(cm.raw.html(t), t, buf, st)

def cm.step.lt(m: Maybe<&2, cm.Got>, +t: String, +buf: String, +st: List<&2, cm.X>) -> cm.Step:
  match m:
    case Some{cm.Got{+a, +rest}}:
      cm.Step{rest, 62, "", cm.XI{cm.ILink{a, "", [cm.IText{a}]}} <> cm.flush(buf, st)}
    case None{}:
      cm.step.email(cm.auto.email(t), t, buf, st)

def cm.step.delim(+c: U32, +k: Nat, +r: String, +prev: U32, +buf: String, +st: List<&2, cm.X>) -> cm.Step:
  cm.Step{r, c, "", cm.flank(c, k, prev, cm.hd(r), cm.flush(buf, st))}

def cm.step(+c: U32, +t: String, +prev: U32, +buf: String, +st: List<&2, cm.X>, +refs: List<&2, cm.Ref>) -> cm.Step:
  cm.if(cm.Step, U32.is_eq(c, 10), u => cm.Step{t, 10, "", cm.XI{cm.ISoft{}} <> cm.flush(buf, st)},
  u => cm.if(cm.Step, U32.is_eq(c, 32), u => cm.step.sp(Nat.add(cm.count(t, 32), 1n), String.drop(t, cm.count(t, 32)), buf, st),
  u => cm.if(cm.Step, U32.is_eq(c, 9), u => Bool.pick(cm.Step, U32.is_eq(cm.hd(t), 10), cm.Step{t, 9, buf, st}, cm.Step{t, 9, SCon{Chr{9}, buf}, st}),
  u => cm.if(cm.Step, U32.is_eq(c, 92),
    u => cm.if(cm.Step, U32.is_eq(cm.hd(t), 10), u => cm.Step{cm.tl(t), 10, "", cm.XI{cm.IHard{}} <> cm.flush(buf, st)},
      u => cm.if(cm.Step, cm.esc.ok(cm.hd(t)), u => cm.Step{cm.tl(t), cm.hd(t), SCon{Chr{cm.hd(t)}, buf}, st}, u => cm.Step{t, 92, SCon{Chr{92}, buf}, st})),
  u => cm.if(cm.Step, U32.is_eq(c, 96), u => cm.step.code(cm.code.close(Nat.add(String.length(t), 1n), String.drop(t, cm.count(t, 96)), Nat.add(cm.count(t, 96), 1n), ""), Nat.add(cm.count(t, 96), 1n), String.drop(t, cm.count(t, 96)), buf, st),
  u => cm.if(cm.Step, U32.is_eq(c, 38), u => cm.step.ent(cm.entity(t), t, buf, st),
  u => cm.if(cm.Step, U32.is_eq(c, 60), u => cm.step.lt(cm.auto.uri(t), t, buf, st),
  u => cm.if(cm.Step, U32.is_eq(c, 42) || U32.is_eq(c, 95), u => cm.step.delim(c, Nat.add(cm.count(t, c), 1n), String.drop(t, cm.count(t, c)), prev, buf, st),
  u => cm.if(cm.Step, U32.is_eq(c, 91), u => cm.Step{t, 91, "", cm.XB{False{}, True{}, t, String.length(t)} <> cm.flush(buf, st)},
  u => cm.if(cm.Step, U32.is_eq(c, 33) && U32.is_eq(cm.hd(t), 91), u => cm.Step{cm.tl(t), 91, "", cm.XB{True{}, True{}, cm.tl(t), String.length(cm.tl(t))} <> cm.flush(buf, st)},
  u => cm.if(cm.Step, U32.is_eq(c, 93), u => cm.br.at(cm.bfind(cm.flush(buf, st), [], False{}), t, refs, cm.flush(buf, st)),
  u => cm.Step{t, c, SCon{Chr{c}, buf}, st})))))))))))

def cm.il.next(s: cm.Step, more: String -> U32 -> String -> List<&2, cm.X> -> List<&2, cm.X>) -> List<&2, cm.X>:
  match s:
    case cm.Step{t, p, b, st}:
      more(t, p, b, st)

def cm.il(+fuel: Nat, s: String, +prev: U32, +buf: String, +st: List<&2, cm.X>, +refs: List<&2, cm.Ref>) -> List<&2, cm.X>:
  match fuel s:
    case 0n x:
      cm.flush(buf, st)
    case 1n+f SNil{}:
      cm.flush(buf, st)
    case 1n+f SCon{Chr{+c}, +t}:
      cm.il.next(cm.step(c, t, prev, buf, st, refs), t2 => p2 => b2 => s2 => cm.il(f, t2, p2, b2, s2, refs))

# a paragraph's or heading's text as inlines
def cm.inlines(+refs: List<&2, cm.Ref>, +text: String) -> List<&2, cm.I>:
  cm.emph(List.reverse(&2, cm.X, cm.il(Nat.add(String.length(text), 1n), cm.trim.w(text), 0, "", [], refs)))

# Writing HTML
# ------------

def cm.esc.c(+c: U32) -> String:
  cm.if(String, U32.is_eq(c, 38), u => "&amp;", u => cm.if(String, U32.is_eq(c, 60), u => "&lt;",
    u => cm.if(String, U32.is_eq(c, 62), u => "&gt;", u => "&quot;")))

# text as HTML text (< > & " escaped), before out
def cm.esc(s: String, +out: String) -> String:
  match s:
    case SNil{}:
      out
    case SCon{Chr{+c}, +t}:
      cm.if(String, U32.is_eq(c, 38) || U32.is_eq(c, 60) || U32.is_eq(c, 62) || U32.is_eq(c, 34),
        u => String.append(cm.esc.c(c), cm.esc(t, out)), u => SCon{Chr{c}, cm.esc(t, out)})

def cm.hex(+n: U32) -> U32:
  Bool.pick(U32, U32.is_lt(n, 10), (n + 48 : U32), (n + 55 : U32))

def cm.pct(+b: U32, rest: String) -> String:
  SCon{Chr{37}, SCon{Chr{cm.hex(U32.shrn(b, 4n))}, SCon{Chr{cm.hex(U32.and(b, 15))}, rest}}}

def cm.pcts(bs: List<&2, U32>, rest: String) -> String:
  match bs:
    case Nil{}:
      rest
    case Con{+b, t}:
      cm.pct(b, cm.pcts(t, rest))

def cm.utf8(+c: U32) -> List<&2, U32>:
  cm.if(List<&2, U32>, U32.is_lt(c, 128), u => [c],
    u => cm.if(List<&2, U32>, U32.is_lt(c, 2048), u => [U32.or(192, U32.shrn(c, 6n)), U32.or(128, U32.and(c, 63))],
      u => cm.if(List<&2, U32>, U32.is_lt(c, 65536), u => [U32.or(224, U32.shrn(c, 12n)), U32.or(128, U32.and(U32.shrn(c, 6n), 63)), U32.or(128, U32.and(c, 63))],
        u => [U32.or(240, U32.shrn(c, 18n)), U32.or(128, U32.and(U32.shrn(c, 12n), 63)), U32.or(128, U32.and(U32.shrn(c, 6n), 63)), U32.or(128, U32.and(c, 63))])))

def cm.uri.keep(+c: U32) -> Bool:
  cm.alnum(c) || cm.has("%/?:@-._~&#!$'()*+,;=", c)

# a target as commonmark-hs writes it (escapeURI): its UTF-8 bytes but
# letters, digits and %/?:@-._~&#!$'()*+,;= as %XX
def cm.esc.uri(s: String, +out: String) -> String:
  match s:
    case SNil{}:
      out
    case SCon{Chr{+c}, +t}:
      cm.if(String, cm.uri.keep(c), u => SCon{Chr{c}, cm.esc.uri(t, out)}, u => cm.pcts(cm.utf8(c), cm.esc.uri(t, out)))

# Safe mode's targets (Xpsoasis.Markdown's sanitizeUrl): a target whose
# text before its first ":" is a scheme (a letter, then letters, digits,
# "+", "." or "-") is kept only for http, https and mailto, and is ""
# otherwise; white space and control characters ahead, and control
# characters inside, do not count

def cm.ctl.lead(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, +t}:
      cm.if(String, cm.uspace(c) || U32.is_lt(c, 32), u => cm.ctl.lead(t), u => SCon{Chr{c}, t})

def cm.ctl.drop(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, +t}:
      cm.if(String, U32.is_lt(c, 32), u => cm.ctl.drop(t), u => SCon{Chr{c}, cm.ctl.drop(t)})

def cm.alpha.u(+c: U32) -> Bool:
  cm.letter(c) || (U32.is_ge(c, 128) && cm.word(c))

def cm.scheme.u(+c: U32) -> Bool:
  cm.alpha.u(c) || cm.scheme.c(c)

def cm.all.scheme(s: String) -> Bool:
  match s:
    case SNil{}:
      True{}
    case SCon{Chr{+c}, t}:
      cm.scheme.u(c) && cm.all.scheme(t)

def cm.not.colon(+c: U32) -> Bool:
  Bool.not(U32.is_eq(c, 58))

def cm.san.at(g: cm.Got, +raw: String) -> String:
  match g:
    case cm.Got{+sch, +r}:
      cm.if(String, String.is_empty(r) || String.is_empty(sch) || Bool.not(cm.alpha.u(cm.hd(sch))) || Bool.not(cm.all.scheme(sch)), u => raw,
        u => Bool.pick(String, cm.in(["http", "https", "mailto"], String.to_lower(sch)), raw, ""))

def cm.sanitize(+safe: Bool, +raw: String) -> String:
  cm.if(String, safe, u => cm.san.at(cm.span(~cm.not.colon, String.length(raw), cm.ctl.drop(cm.ctl.lead(raw))), raw), u => raw)

# Inlines as plain text (commonmark-hs's toPlainText): text, code and an
# image's description; raw HTML too when raw (safe mode writes it as text)
def cm.plain(+raw: Bool, xs: List<&2, cm.I>, out: String) -> String:
  match xs:
    case Nil{}:
      out
    case Con{cm.IText{s}, t}:
      String.append(s, cm.plain(raw, t, out))
    case Con{cm.ICode{s}, t}:
      String.append(s, cm.plain(raw, t, out))
    case Con{cm.IRaw{+s}, t}:
      String.append(Bool.pick(String, raw, s, ""), cm.plain(raw, t, out))
    case Con{cm.IEm{k}, t}:
      cm.plain(raw, k, cm.plain(raw, t, out))
    case Con{cm.IStrong{k}, t}:
      cm.plain(raw, k, cm.plain(raw, t, out))
    case Con{cm.ILink{u, ti, k}, t}:
      cm.plain(raw, k, cm.plain(raw, t, out))
    case Con{cm.IImg{u, ti, k}, t}:
      cm.plain(raw, k, cm.plain(raw, t, out))
    case Con{x, t}:
      cm.plain(raw, t, out)

def cm.title.attr(+ti: String, +out: String) -> String:
  Bool.pick(String, String.is_empty(ti), out, " title=\"" ++ cm.esc(ti, "\"" ++ out))

# inlines as HTML, before out; safe: raw HTML as text, targets sanitized
def cm.r.is(+safe: Bool, xs: List<&2, cm.I>, out: String) -> String:
  match xs:
    case Nil{}:
      out
    case Con{cm.IText{s}, t}:
      cm.esc(s, cm.r.is(safe, t, out))
    case Con{cm.ICode{s}, t}:
      "<code>" ++ cm.esc(s, "</code>" ++ cm.r.is(safe, t, out))
    case Con{cm.ISoft{}, t}:
      SCon{Chr{10}, cm.r.is(safe, t, out)}
    case Con{cm.IHard{}, t}:
      "<br />\n" ++ cm.r.is(safe, t, out)
    case Con{cm.IEm{k}, t}:
      "<em>" ++ cm.r.is(safe, k, "</em>" ++ cm.r.is(safe, t, out))
    case Con{cm.IStrong{k}, t}:
      "<strong>" ++ cm.r.is(safe, k, "</strong>" ++ cm.r.is(safe, t, out))
    case Con{cm.ILink{u, ti, k}, t}:
      "<a href=\"" ++ cm.esc(cm.esc.uri(cm.sanitize(safe, u), ""), "\"" ++ cm.title.attr(ti, ">" ++ cm.r.is(safe, k, "</a>" ++ cm.r.is(safe, t, out))))
    case Con{cm.IImg{u, ti, +k}, t}:
      "<img src=\"" ++ cm.esc(cm.esc.uri(cm.sanitize(safe, u), ""), "\" alt=\"" ++ cm.esc(cm.plain(safe, k, ""), "\"" ++ cm.title.attr(ti, " />" ++ cm.r.is(safe, t, out))))
    case Con{cm.IRaw{+s}, t}:
      Bool.pick(String, safe, cm.esc(s, ""), s) ++ cm.r.is(safe, t, out)

# a heading's id in safe mode (Xpsoasis.Markdown's headingAnchor): its
# plain text, stripped, spaces as "-"
def cm.dash(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, t}:
      SCon{Chr{Bool.pick(U32, U32.is_eq(c, 32), 45, c)}, cm.dash(t)}

def cm.anchor(+xs: List<&2, cm.I>) -> String:
  cm.dash(cm.strip(cm.plain(True{}, xs, "")))

def cm.r.head(+safe: Bool, +lvl: Nat, +xs: List<&2, cm.I>, out: String) -> String:
  "<h" ++ Nat.show(lvl) ++ Bool.pick(String, safe, " id=\"" ++ cm.esc(cm.anchor(xs), "\""), "") ++ ">"
    ++ cm.r.is(safe, xs, "</h" ++ Nat.show(lvl) ++ ">\n" ++ out)

def cm.lang(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, t}:
      cm.if(String, cm.uspace(c), u => "", u => SCon{Chr{c}, cm.lang(t)})

def cm.r.code(+lang: String, +body: String, out: String) -> String:
  "<pre><code" ++ Bool.pick(String, String.is_empty(lang), "", " class=\"language-" ++ cm.esc(lang, "\"")) ++ ">" ++ cm.esc(body, "</code></pre>\n" ++ out)

def cm.r.para(+safe: Bool, +tight: Bool, +xs: List<&2, cm.I>, +out: String) -> String:
  cm.if(String, tight, u => cm.r.is(safe, xs, SCon{Chr{10}, out}), u => "<p>" ++ cm.r.is(safe, xs, "</p>\n" ++ out))

def cm.r.list(+ord: Bool, +start: Nat) -> String:
  cm.if(String, ord, u => Bool.pick(String, Nat.is_eq(start, 1n), "<ol>\n", "<ol start=\"" ++ Nat.show(start) ++ "\">\n"), u => "<ul>\n")

# blocks as HTML, before out (tight: in a tight list's item, where a
# paragraph is its bare text)
def cm.r.bs(bs: List<&2, cm.B>, +safe: Bool, +tight: Bool, +refs: List<&2, cm.Ref>, out: String) -> String:
  match bs:
    case Nil{}:
      out
    case Con{cm.Para{x}, t}:
      cm.r.para(safe, tight, cm.inlines(refs, x), cm.r.bs(t, safe, tight, refs, out))
    case Con{cm.Head{lvl, x}, t}:
      cm.r.head(safe, lvl, cm.inlines(refs, x), cm.r.bs(t, safe, tight, refs, out))
    case Con{cm.Code{info, body}, t}:
      cm.r.code(cm.lang(info), body, cm.r.bs(t, safe, tight, refs, out))
    case Con{cm.Html{+x}, t}:
      Bool.pick(String, safe, "<p>" ++ cm.esc(x, "</p>\n"), x) ++ cm.r.bs(t, safe, tight, refs, out)
    case Con{cm.Rule{}, t}:
      "<hr />\n" ++ cm.r.bs(t, safe, tight, refs, out)
    case Con{cm.Quote{k}, t}:
      "<blockquote>\n" ++ cm.r.bs(k, safe, False{}, refs, "</blockquote>\n" ++ cm.r.bs(t, safe, tight, refs, out))
    case Con{cm.List{+ord, start, tl, items}, t}:
      cm.r.list(ord, start) ++ cm.r.bs(items, safe, tl, refs, Bool.pick(String, ord, "</ol>\n", "</ul>\n") ++ cm.r.bs(t, safe, tight, refs, out))
    case Con{cm.Item{k}, t}:
      "<li>" ++ Bool.pick(String, tight, "", "\n") ++ cm.r.bs(k, safe, tight, refs, "</li>\n" ++ cm.r.bs(t, safe, tight, refs, out))

# A document as HTML; safe: as Xpsoasis.Markdown's SafeHtml writes it
# (raw HTML as text, targets sanitized, headings with ids)
def cm.html(+safe: Bool, d: cm.Doc) -> String:
  match d:
    case cm.Doc{bs, refs}:
      cm.r.bs(bs, safe, False{}, refs, "")

# A document's headings: their levels and plain text (raw HTML left out),
# in lists and quotes too
type cm.H is Data:
  cm.H{+lvl: Nat, +text: String}

def cm.heads(+refs: List<&2, cm.Ref>, bs: List<&2, cm.B>, out: List<&2, cm.H>) -> List<&2, cm.H>:
  match bs:
    case Nil{}:
      out
    case Con{cm.Head{lvl, x}, t}:
      cm.H{lvl, cm.plain(False{}, cm.inlines(refs, x), "")} <> cm.heads(refs, t, out)
    case Con{cm.Quote{k}, t}:
      cm.heads(refs, k, cm.heads(refs, t, out))
    case Con{cm.List{o, s, ti, items}, t}:
      cm.heads(refs, items, cm.heads(refs, t, out))
    case Con{cm.Item{k}, t}:
      cm.heads(refs, k, cm.heads(refs, t, out))
    case Con{x, t}:
      cm.heads(refs, t, out)

def cm.headings(d: cm.Doc) -> List<&2, cm.H>:
  match d:
    case cm.Doc{bs, refs}:
      cm.heads(refs, bs, [])

import Base

# Writes Ent.bend, the HTML5 named character references CommonMark knows
# (those written with their ";"), from the table commonmark-hs 0.2.6.1
# carries (src/Commonmark/Entity.hs, lines `,("name;", "\x2242\x0338")`):
#
#   bend gen/Entities.bend PATH/Entity.hs > Ent.bend
#
# Each name goes in the bucket of its first letter (ent.b.X), so a lookup
# reads one bucket of a few dozen names, not all 2125.

def ge.if(-A: Data, b: Bool, t: Unit -> A, e: Unit -> A) -> A:
  match b:
    case True{}:
      t(Unit{})
    case False{}:
      e(Unit{})

# the hex digit's value (0 when it is not one)
def ge.hex(+c: U32) -> U32:
  Bool.pick(U32, U32.is_le(c, 57), (c - 48 : U32), Bool.pick(U32, U32.is_le(c, 70), (c - 55 : U32), (c - 87 : U32)))

def ge.ishex(+c: U32) -> Bool:
  (U32.is_ge(c, 48) && U32.is_le(c, 57)) || (U32.is_ge(c, 65) && U32.is_le(c, 70)) || (U32.is_ge(c, 97) && U32.is_le(c, 102))

# the code points written "\xHHHH\xHHHH..." in s (up to its closing quote)
def ge.cps(s: String, +acc: U32, +in: Bool) -> List<&2, U32>:
  match s:
    case SNil{}:
      Bool.pick(List<&2, U32>, in, [acc], [])
    case SCon{Chr{+c}, +t}:
      ge.if(List<&2, U32>, ge.ishex(c) && in, u => ge.cps(t, (acc * 16 + ge.hex(c) : U32), True{}),
        u => List.append(&2, U32, Bool.pick(List<&2, U32>, in, [acc], []), ge.cps(t, 0, U32.is_eq(c, 120))))

# the text after the first `("`
def ge.after(s: String) -> String:
  match s:
    case SNil{}:
      ""
    case SCon{Chr{+c}, +t}:
      ge.if(String, U32.is_eq(c, 40) && String.starts_with(t, "\""), u => String.drop(t, 1n), u => ge.after(t))

# the name (up to its closing quote) and the rest
type ge.P is Data:
  ge.P{+a: String, +b: String}

def ge.name(s: String, +acc: String) -> ge.P:
  match s:
    case SNil{}:
      ge.P{String.reverse(acc), ""}
    case SCon{Chr{+c}, +t}:
      ge.if(ge.P, U32.is_eq(c, 34), u => ge.P{String.reverse(acc), t}, u => ge.name(t, SCon{Chr{c}, acc}))

def ge.shows(xs: List<&2, U32>) -> String:
  match xs:
    case Nil{}:
      ""
    case Con{+x, +t}:
      ge.if(String, List.is_empty(&2, U32, t), u => U32.show(x), u => U32.show(x) ++ ", " ++ ge.shows(t))

def ge.entry(+name: String, rest: String) -> String:
  Bool.pick(String, String.ends_with(name, ";") && Bool.not(String.is_empty(name)),
    "ent.E{\"" ++ String.take(name, Nat.sub(String.length(name), 1n)) ++ "\", [" ++ ge.shows(ge.cps(rest, 0, False{})) ++ "]}", "")

def ge.line.p(p: ge.P) -> String:
  match p:
    case ge.P{+name, rest}:
      ge.entry(name, rest)

def ge.line(+l: String) -> String:
  Bool.pick(String, String.contains(l, "(\"") && String.contains(l, "\\x"), ge.line.p(ge.name(ge.after(l), "")), "")

# the entries of the lines
def ge.lines(ls: List<&2, String>) -> List<&2, String>:
  match ls:
    case Nil{}:
      []
    case Con{+l, +t}:
      ge.if(List<&2, String>, String.is_empty(ge.line(l)), u => ge.lines(t), u => ge.line(l) <> ge.lines(t))

def ge.first(s: String) -> U32:
  match s:
    case SNil{}:
      0
    case SCon{Chr{c}, t}:
      c

# the entries whose names start with c
def ge.bucket(es: List<&2, String>, +c: U32) -> List<&2, String>:
  match es:
    case Nil{}:
      []
    case Con{+e, +t}:
      ge.if(List<&2, String>, U32.is_eq(ge.first(String.drop(e, 7n)), c), u => e <> ge.bucket(t, c), u => ge.bucket(t, c))

def ge.c1(+c: U32) -> String:
  SCon{Chr{c}, ""}

def ge.from(n: Nat, +c: U32) -> List<&2, U32>:
  match n:
    case 0n:
      []
    case 1n+m:
      c <> ge.from(m, (c + 1 : U32))

def ge.letters() -> List<&2, U32>:
  List.append(&2, U32, ge.from(26n, 65), ge.from(26n, 97))

def ge.defs(+es: List<&2, String>, cs: List<&2, U32>) -> String:
  match cs:
    case Nil{}:
      ""
    case Con{+c, t}:
      "def ent.b." ++ ge.c1(c) ++ "() -> List<&2, ent.E>:\n  [ " ++ String.join(ge.bucket(es, c), "\n  , ") ++ " ]\n\n" ++ ge.defs(es, t)

# a binary search on the first letter over the sorted letters ls
def ge.pick(+n: Nat, +ls: List<&2, U32>) -> String:
  match n:
    case 0n:
      "[]"
    case 1n+m:
      ge.if(String, Nat.is_le(List.length(&2, U32, ls), 1n),
        u => "ent.b." ++ ge.c1(Maybe.default(&2, U32, List.get(&2, U32, ls, 0n), 0)) ++ "()",
        u => "ent.if(List<&2, ent.E>, U32.is_lt(c, " ++ U32.show(Maybe.default(&2, U32, List.get(&2, U32, ls, Nat.div(List.length(&2, U32, ls), 2n)), 0)) ++ "), u => "
          ++ ge.pick(m, List.take(&2, U32, ls, Nat.div(List.length(&2, U32, ls), 2n))) ++ ", u => " ++ ge.pick(m, List.drop(&2, U32, ls, Nat.div(List.length(&2, U32, ls), 2n))) ++ ")")

def ge.out(+es: List<&2, String>) -> String:
  "import Base\n\n"
  ++ "# Ent: the HTML5 named character references CommonMark knows, each\n"
  ++ "# name (without its \";\") and the code points it stands for. Written by\n"
  ++ "# gen/Entities.bend from commonmark-hs 0.2.6.1's table; do not edit.\n\n"
  ++ "type ent.E is Data:\n  ent.E{+name: String, +cps: List<&2, U32>}\n\n"
  ++ "def ent.if(-A: Data, b: Bool, t: Unit -> A, e: Unit -> A) -> A:\n  match b:\n    case True{}:\n      t(Unit{})\n    case False{}:\n      e(Unit{})\n\n"
  ++ ge.defs(es, ge.letters())
  ++ "# the names that start with c\n"
  ++ "def ent.bucket(+c: U32) -> List<&2, ent.E>:\n  " ++ ge.pick(8n, ge.letters()) ++ "\n\n"
  ++ "def ent.str(cs: List<&2, U32>) -> String:\n  match cs:\n    case Nil{}:\n      \"\"\n    case Con{c, t}:\n      SCon{Chr{c}, ent.str(t)}\n\n"
  ++ "def ent.find(es: List<&2, ent.E>, +name: String) -> Maybe<&2, String>:\n  match es:\n    case Nil{}:\n      None{}\n    case Con{ent.E{+k, +v}, t}:\n      ent.if(Maybe<&2, String>, String.eq(k, name), u => Some{ent.str(v)}, u => ent.find(t, name))\n\n"
  ++ "def ent.first(s: String) -> U32:\n  match s:\n    case SNil{}:\n      0\n    case SCon{Chr{c}, t}:\n      c\n\n"
  ++ "# what the entity &name; stands for, if HTML5 names it\n"
  ++ "def ent.lookup(+name: String) -> Maybe<&2, String>:\n  ent.find(ent.bucket(ent.first(name)), name)\n"

def ge.gen(+src: String) -> String:
  ge.out(ge.lines(String.split(src, '\n')))

def ge.got(+path: String, r: File & Result<&1, &1, U32 & String, String>) -> IO(Unit):
  match r:
    case (f, Fail{e}):
      do IO<Unit>:
        File.close(f)
        IO.print("UNREAD " ++ path)
    case (f, Done{+t}):
      do IO<Unit>:
        File.close(f)
        IO.print(ge.gen(t))

def ge.sized(+path: String, r: File & Result<&1, &1, U32 & String, U32>) -> IO(Unit):
  match r:
    case (f, Fail{e}):
      do IO<Unit>:
        File.close(f)
        IO.print("UNREAD " ++ path)
    case (f, Done{+n}):
      do IO<Unit>:
        r2 : File & Result<&1, &1, U32 & String, String> <- File.read(f, (n + 16 : U32))
        ge.got(path, r2)

def ge.opened(+path: String, r: Result<&1, &1, U32 & String, File>) -> IO(Unit):
  match r:
    case Fail{e}:
      IO.print("UNREAD " ++ path)
    case Done{f}:
      do IO<Unit>:
        r2 : File & Result<&1, &1, U32 & String, U32> <- File.size(f)
        ge.sized(path, r2)

def ge.own(xs: List<String>) -> List<&2, String>:
  match xs:
    case Nil{}:
      []
    case Con{x, t}:
      x <> ge.own(t)

def ge.args(as: List<&2, String>) -> IO(Unit):
  match as:
    case Nil{}:
      IO.print("usage: Entities.bend PATH/Entity.hs")
    case Con{prog, Nil{}}:
      IO.print("usage: Entities.bend PATH/Entity.hs")
    case Con{prog, Con{+p, t}}:
      do IO<Unit>:
        r : Result<&1, &1, U32 & String, File> <- File.open(p, "r")
        ge.opened(p, r)

def main() -> IO(Unit):
  do IO<Unit>:
    as : List<String> <- IO.args()
    ge.args(ge.own(as))

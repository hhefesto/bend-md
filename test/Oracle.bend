import Base
import ../Cm.bend as M
import ../../bend-json/Json.bend as J

# Cm against commonmark-hs as xpsOasis runs it. cases.jsonl: the spec's
# (0.31.2) examples and xpsOasis's own, one JSON string a line; want.jsonl:
# what xpsOasis's Haskell backend (commonmark 0.2.6.1, Xpsoasis.Markdown's
# SafeHtml) wrote for each, asked by POST /b/wiki/preview, which renders
# "# T\n\n" ++ the case. Four cases (lines 693, 697, 702, 706) end with a line
# end added: without one commonmark-hs reads the last line its own way (Cm.bend's
# header). Prints "N same, M differ" and each that differs: case, wanted
# and got.
#
#   bend test/Oracle.bend -o oracle && ./oracle test/cases.jsonl test/want.jsonl

def oc.jstr(j: J.js.Json) -> String:
  match j:
    case J.js.Str{s}:
      s
    case x:
      "(not a JSON string)"

def oc.str(m: Maybe<&2, J.js.Json>) -> String:
  match m:
    case Some{j}:
      oc.jstr(j)
    case None{}:
      "(not JSON)"

def oc.keep(+l: String, +rest: List<&2, String>) -> List<&2, String>:
  Bool.pick(List<&2, String>, String.is_empty(l), rest, oc.str(J.js.parse(l)) <> rest)

def oc.strs(ls: List<&2, String>) -> List<&2, String>:
  match ls:
    case Nil{}:
      []
    case Con{+l, t}:
      oc.keep(l, oc.strs(t))

def oc.render(+c: String) -> String:
  M.cm.html(True{}, M.cm.read("# T\n\n" ++ c))

def oc.show(+i: Nat, +c: String, +want: String, +got: String) -> String:
  "== case " ++ Nat.show(i) ++ ": " ++ J.js.show(J.js.Str{c}) ++ "\n   want " ++ J.js.show(J.js.Str{want}) ++ "\n   got  " ++ J.js.show(J.js.Str{got}) ++ "\n"

# The tally: how many are the same, how many differ, and each that differs
# shown.
type oc.T is Data:
  oc.T{+s: Nat, +d: Nat, +t: String}

def oc.one(+i: Nat, +c: String, +w: String, +g: String, r: oc.T) -> oc.T:
  match r:
    case oc.T{+s, +d, +t}:
      Bool.pick(oc.T, String.eq(w, g), oc.T{1n+s, d, t}, oc.T{s, 1n+d, oc.show(i, c, w, g) ++ t})

def oc.go(cs: List<&2, String>, ws: List<&2, String>, +i: Nat) -> oc.T:
  match cs ws:
    case Con{+c, ct} Con{+w, wt}:
      oc.one(i, c, w, oc.render(c), oc.go(ct, wt, 1n+i))
    case a b:
      oc.T{0n, 0n, ""}

def oc.report(r: oc.T) -> String:
  match r:
    case oc.T{+s, +d, +t}:
      Nat.show(s) ++ " same, " ++ Nat.show(d) ++ " differ\n" ++ t

def oc.got(r: File & Result<&1, &1, U32 & String, String>) -> IO(String):
  match r:
    case (f, Fail{e}):
      do IO<String>:
        File.close(f)
        return ""
    case (f, Done{+t}):
      do IO<String>:
        File.close(f)
        return t

def oc.sized(r: File & Result<&1, &1, U32 & String, U32>) -> IO(String):
  match r:
    case (f, Fail{e}):
      do IO<String>:
        File.close(f)
        return ""
    case (f, Done{+n}):
      do IO<String>:
        r2 : File & Result<&1, &1, U32 & String, String> <- File.read(f, (n + 16 : U32))
        oc.got(r2)

def oc.opened(r: Result<&1, &1, U32 & String, File>) -> IO(String):
  match r:
    case Fail{e}:
      IO.pure(String, "")
    case Done{f}:
      do IO<String>:
        r2 : File & Result<&1, &1, U32 & String, U32> <- File.size(f)
        oc.sized(r2)

def oc.file(+path: String) -> IO(String):
  do IO<String>:
    r : Result<&1, &1, U32 & String, File> <- File.open(path, "r")
    oc.opened(r)

def oc.own(xs: List<String>) -> List<&2, String>:
  match xs:
    case Nil{}:
      []
    case Con{x, t}:
      x <> oc.own(t)

def oc.nth(xs: List<&2, String>, +n: Nat) -> String:
  Maybe.default(&2, String, List.get(&2, String, xs, n), "")

def oc.main(+as: List<&2, String>) -> IO(Unit):
  do IO<Unit>:
    +cs : String <- oc.file(oc.nth(as, 1n))
    +ws : String <- oc.file(oc.nth(as, 2n))
    IO.print(oc.report(oc.go(oc.strs(String.split(cs, '\n')), oc.strs(String.split(ws, '\n')), 0n)))

def main() -> IO(Unit):
  do IO<Unit>:
    as : List<String> <- IO.args()
    oc.main(oc.own(as))

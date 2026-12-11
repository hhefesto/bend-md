# bend-md on the Bend hub: every module of it, so that an import of any
# one (hhefesto-markdown@VERSION/FILE.bend) finds it: Md.bend (GitHub's
# markdown, as cmark writes it; it imports hhefesto-text where the
# repository has ../bend-text/), its laws in PROPOSED.bend, proved in
# PROOF.bend; Cm.bend (CommonMark, as commonmark-hs 0.2.6.1 writes it, and
# xpsOasis's safe mode) and Ent.bend (HTML5's named entities).
#
# The README, tests and the entity table's generator:
# https://github.com/hhefesto/bend-md. Checked with Bend 2.0.39.
import Base
import ./Cm.bend as Cm
import ./Ent.bend as Ent
import ./Md.bend as Md
import ./PROOF.bend as PROOF
import ./PROPOSED.bend as PROPOSED

# bend-md on the Bend hub: Cm.bend (CommonMark read as the spec, 0.31.2,
# reads it, written as commonmark-hs 0.2.6.1 writes it; with safe, as
# xpsOasis's SafeHtml does) and Ent.bend (HTML5's named entities, which it
# reads). Md.bend (GitHub's markdown) is not in it yet: it imports
# ../bend-text/, which the hub's package cannot carry beside it.
#
# The README, tests and the entity table's generator:
# https://github.com/hhefesto/bend-md. Checked with Bend 2.0.39.
import Base
import ./Cm.bend as Cm
import ./Ent.bend as Ent

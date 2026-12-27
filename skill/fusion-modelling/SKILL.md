---
name: fusion-modelling
description: Use when building or changing a part in Autodesk Fusion, by script or through a connector, that a person will edit later. Not for meshes or for one-off solids that nobody will change.
---

# Fusion parts a person can edit

The result must read as if a modeller made it. Somebody opens the timeline, changes one named parameter, and the part rebuilds.

## 1. Start with the intent

- Before any geometry, list each feature with its job and the size that comes from that job. Show the list and wait for a yes.
- Ask when a size, a purpose, a mating part, a motion or the print direction is missing. Never invent a reason.
- If a size follows from something the part must do, make the wish a parameter and give the size an expression.
- When you rebuild an old or imported part, draw it again from what each feature is for. Don't trace the old geometry.

## 2. Parameters

- Name each one after its job (`upStopGap`, never `d12`) and write the job in the comment.
- If a parameter with that name exists, use it and don't change it.
- Gaps are per side, unless the brief says "total".

## 3. Sketches

- One sketch per plane. Add a second plane only for a side profile.
- Fully constrained, and every dimension is a parameter or an expression.
- For a matching pair, dimension one side and constrain the other to it.
- Set a slope by the heights of its two ends, not by an angle.
- Neighbouring shapes share a line, or overlap by at least 0.1 mm.

## 4. Features

- Extrude by picking regions, one extrude for each height.
- Join to the body you are building. One printed part is one body.
- Cut only for real holes and slots, never to undo an extrude you just made.
- Use real chamfers, fillets, mirrors and patterns, not sketched copies.
- Name every sketch and feature after what it makes.

## 5. If you write a script

- Give every size as text with a parameter name in it. A plain number is always in centimetres.
- Find regions, faces and edges by what they are (a point inside, a height, a name), never by an index such as `profiles.item(1)`.
- If the part is there already, stop and say so. Don't make a second one, and don't delete the first.
- Ask which one leads from now on: the script or the model in Fusion.

## 6. Before you say it is finished

- Work in a new component. Don't change, delete or save anything the brief doesn't name.
- Run `scripts/check.py` on the part (first set the part's name and the parameters to flex, at the top of the script), or do its six checks yourself: bodies, sketches, typed numbers, names, flex test, compare.
- Never change a check to make a part pass.
- Report the volume, the timeline items in order, the check's lines, and everything you had to guess.

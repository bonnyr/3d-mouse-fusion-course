# Example scripts

> **Draft: not yet approved.** These go with Lessons A1 to A5, which are waiting for review.

| File | What it does | Used in |
|---|---|---|
| [washer.py](washer.py) | Builds the up-stop washer from Lessons 2 and 3 in a new component. It stops if that component is already there | [Lesson A3](../lessons/a3.md) |
| [check.py](check.py) | Runs six checks on one component. It changes parameters for the flex test, then puts them back | [Lesson A5](../lessons/a5.md) |
| [washer_cadquery.py](washer_cadquery.py) | Makes the same washer in CadQuery, without Fusion, and writes a STEP file | [Lesson A2](../lessons/a2.md) |

[Lesson A2](../lessons/a2.md) shows how to run the first two in Fusion. Save a version of your design first, and read a script before you run it. The third runs in Python, outside Fusion, after `pip install cadquery`.

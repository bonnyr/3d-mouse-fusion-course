# Model a 3D Mouse in Fusion

*With the help of Claude*

A free course that teaches one Fusion modelling idea per lesson, by building the printed parts of a real six-axis 3D mouse: a knob you push, pull, slide, tilt and twist to move a 3D model on screen.

**The course is free, forever. It is not allowed to be sold or used commercially.** See [Licence and credits](LICENSE.md).

> **Status: in progress.** The first release will be Lessons 1 to 12, which are written, and five lessons on working with an AI agent, A1 to A5. Lessons 13 to 15 follow later.

## Who it's for

Hobbyists who have tried parametric design at a basic level and want a real project to grow on. You model everything by hand, and it all fits in one design on the free personal-use version of Fusion. Each video so far is 4 to 7 minutes long.

## Start here

1. Read [Lesson 1](lessons/01.md) and set up the design.
2. Work through the lessons in order, or skip ahead: each one says what it starts from.
3. Finish each lesson with its flex test. Change a size, check the part rebuilds, then set it back.

## Lessons


### Module 1: Foundations

| # | Lesson | What you build |
|---|---|---|
| 1 | [A design that holds many parts](lessons/01.md) | The empty design and its parameters |
| 2 | [A sketch that can't drift](lessons/02.md) | Up-stop washer |
| 3 | [Model one, pattern the rest](lessons/03.md) | Washer plug and pins, magnet stacks |

### Module 2: The simple way

| # | Lesson | What you build |
|---|---|---|
| 4 | [One plan sketch, many regions](lessons/04.md) | Switch tray, plan sketch |
| 5 | [Extrude by region, height by height](lessons/05.md) | Switch tray, solid |
| 6 | [Side profiles and mirrors](lessons/06.md) | Switch tray hooks and the twin tray |
| 7 | [Clearances that print](lessons/07.md) | Hatch |

### Module 3: The base

| # | Lesson | What you build |
|---|---|---|
| 8 | [A loft between two outlines](lessons/08.md) | Base shell |
| 9 | [Revolved sections](lessons/09.md) | Base opening and funnel |
| 10 | [One plan, features at many heights](lessons/10.md) | Sensor board pocket and centre post |
| 11 | [Building onto a curved shell](lessons/11.md) | Bayonet ring, electronics pocket, USB port |
| 12 | [Switch boxes, chamfers and fillets](lessons/12.md) | Side switch boxes and button holes |

### Working with an AI agent (being made)

These show how an AI agent can build the same model. Take them after Lessons 1 to 12, because you need to know what a good model looks like before you can judge one an agent made.

| # | Lesson | What it covers |
|---|---|---|
| A1 | Why good modelling practice is good automation practice | Parameters, constrained sketches and named features, and why agents need them too |
| A2 | Four ways to work with an agent | Timeline quality, setup effort and control compared |
| A3 | From lesson concept to API | What to ask for and what to check, for each idea in the course |
| A4 | Describing a part so an agent can build it | Sizes and their jobs, construction style, and what may change |
| A5 | Checking an agent's model like a modeller | Bodies, constraints, parameters, flex tests and motion |

### Module 4: Compliant parts and the finish (later)

| # | Lesson |
|---|---|
| 13 | Splines driven by parameters |
| 14 | Fit and motion checks |
| 15 | Ready to print |

## What else is here

- [Parameter sheet](parameters/README.md): every named size in the course, with a CSV to import.
- [Fusion files](fusion/README.md): the model at the end of each lesson, and the complete model.
- [Parts list](PARTS.md): the bought parts the printed model has to fit.
- [Sensor board](hardware/sensor-board/README.md): schematic, layout and parts for the custom board.
- [Licence and credits](LICENSE.md): what you can reuse, and how.

## Why it exists

Hobby modellers are debating whether using AI is fair game, and what it does to your own skills. This course is one answer: AI can be useful without getting in the way, and it can teach the skills instead of replacing them. So AI makes the lessons, but you do the modelling by hand, and you don't need AI to follow along.

## How it was made

The course is AI-made and human-reviewed. Claude, Anthropic's AI, wrote the lessons and scripts, made the animations, and operated Fusion for the recordings. The mouse is the author's own project, finished with Claude's help, and the author reviews the lessons. The narration is an AI copy of the author's own voice.

## Found a mistake?

Open an issue with the lesson number, the step, and what Fusion showed you.

## Not affiliated

This is a personal, non-commercial project. It is not made, sponsored or endorsed by Autodesk or 3Dconnexion. SpaceMouse is a trademark of 3Dconnexion. Autodesk and Fusion are trademarks of Autodesk, Inc.

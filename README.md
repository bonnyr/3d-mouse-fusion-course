# Model a 3D Mouse in Fusion

*With the help of Claude*

![The parts of the 3D mouse pulled apart: lid, up-stop washer, knob body, base and hatch](images/banner.jpg)

A free course that teaches one Fusion modelling idea per lesson, by building the printed parts of a real six-axis 3D mouse: a knob you push, pull, slide, tilt and twist to move a 3D model on screen.

**The course is free, forever. It is not allowed to be sold or used commercially.** See [Licence and credits](LICENSE.md).

> **More is coming.** All the written lessons listed below are ready, except Lessons 13 to 15.
>
> - **Videos:** Lessons 1 to 10 are on YouTube. The videos for Lessons 11, 12 and A1 to A6 are coming soon.
> - **Lessons:** Lessons 1 to 12 build the up-stop washer, the switch trays, the hatch and the base. Lessons 13 to 15, on the flexible parts and getting everything ready to print, come later.

## Who it's for

Hobbyists who have tried parametric design at a basic level and want a real project to grow on. You model everything by hand, and it all fits in one design on the free personal-use version of Fusion. Each video is 4 to 7 minutes long.

## Start here

1. Read [Lesson 1](lessons/01.md), or watch its video, and set up the design.
2. Work through the lessons in order, or skip ahead: each one says what it starts from.
3. Finish each lesson with its flex test. Change a size, check the part rebuilds, then set it back.

## Lessons

### Module 1: Foundations

| # | Lesson | What you build | Video |
|---|---|---|---|
| 1 | [A design that holds many parts](lessons/01.md) | The empty design and its parameters | [Watch](https://youtu.be/gWgXrpSTekA) |
| 2 | [A sketch that can't drift](lessons/02.md) | Up-stop washer | [Watch](https://youtu.be/k3iSX99YlK0) |
| 3 | [Model one, pattern the rest](lessons/03.md) | Washer plug and pins, magnet stacks | [Watch](https://youtu.be/TTaYU07cjr4) |

### Module 2: The simple way

| # | Lesson | What you build | Video |
|---|---|---|---|
| 4 | [One plan sketch, many regions](lessons/04.md) | Switch tray, plan sketch | [Watch](https://youtu.be/9CosBJeXTj8) |
| 5 | [Extrude by region, height by height](lessons/05.md) | Switch tray, solid | [Watch](https://youtu.be/ieWDBbOkMFg) |
| 6 | [Side profiles and mirrors](lessons/06.md) | Switch tray hooks and the twin tray | [Watch](https://youtu.be/KZCPiAaSKnA) |
| 7 | [Clearances that print](lessons/07.md) | Hatch | [Watch](https://youtu.be/bvvHaeNvF-k) |

### Module 3: The base

| # | Lesson | What you build | Video |
|---|---|---|---|
| 8 | [A loft between two outlines](lessons/08.md) | Base shell | [Watch](https://youtu.be/osCQ2bdNy9Q) |
| 9 | [Revolved sections](lessons/09.md) | Base opening and funnel | [Watch](https://youtu.be/_1viBvIwBBE) |
| 10 | [One plan, features at many heights](lessons/10.md) | Sensor board pocket and centre post | [Watch](https://youtu.be/c-XtllTt7jQ) |
| 11 | [Building onto a curved shell](lessons/11.md) | Bayonet ring, electronics pocket, USB port | Coming soon |
| 12 | [Switch boxes, chamfers and fillets](lessons/12.md) | Side switch boxes and button holes | Coming soon |

### Working with an AI agent

These show how an AI agent can build the same model. Take them after Lessons 1 to 12, because you need to know what a good model looks like before you can judge one an agent made.

| # | Lesson | What it covers | Video |
|---|---|---|---|
| A1 | [Why good models suit an agent](lessons/a1.md) | Three habits that let an agent work on your model, written down as rules and a skill | Coming soon |
| A2 | [Four ways to work with an agent](lessons/a2.md) | Parameters only, a script, a connector or code CAD, and which to try first | Coming soon |
| A3 | [From lesson to script](lessons/a3.md) | Reading a Fusion script step by step, and judging whether it will last | Coming soon |
| A4 | [Describing a part to an agent](lessons/a4.md) | A one-page brief, in six parts | Coming soon |
| A5 | [Checking an agent's model](lessons/a5.md) | Six checks, and how to report a fault | Coming soon |
| A6 | [Modelling by intent](lessons/a6.md) | Saying what a part must do, and letting the sizes follow | Coming soon |

### Module 4: Compliant parts and the finish (coming later)

| # | Lesson |
|---|---|
| 13 | Splines driven by parameters |
| 14 | Fit and motion checks |
| 15 | Ready to print |

## What else is here

- [Parameter sheet](parameters/README.md): every named size in the course, with a CSV to import.
- [Fusion files](fusion/README.md): the model at the end of each lesson, and the complete model.
- [Example scripts](scripts/README.md): the scripts used in Lessons A3 and A5, and the CadQuery washer from A2.
- [Rules file and Fusion skill](skill/README.md): for your own agent, used in Lessons A1 and A4.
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

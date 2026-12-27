# Checks one part the way a modeller would. It changes parameters for the flex test and puts them back.
# Run it from Utilities > Scripts and Add-Ins, then read the report in the message box.
import adsk.core, adsk.fusion, re, traceback

PART = 'Up-stop washer (script)'         # component to check
BODIES = 1                               # how many bodies it should have
COMPARE_WITH = 'Up-stop washer'          # a component that should be the same, or None
FLEX = {                                 # parameter: value to try
    'upStopR': '19 mm',
    'upStopGap': '1.5 mm',
    'hubOD': '17 mm',
    'poleCount': '4',
}
SLICE = 0.5                              # mm, for the slice-by-slice comparison

PLAIN = re.compile(r'^[\d.\s()+*/-]*(mm|cm|deg|in|rad)?[\s)]*$')
DEFAULT = re.compile(r'^(Sketch|Extrude|Revolve|Loft|Shell|Fillet|Chamfer|Combine|Move/Copy|Plane|CircularPattern|C-Pattern|RectangularPattern|R-Pattern|Mirror|Body|CopyPasteBodies|Component)\s*\d*$')


def volume(part):
    return sum(b.physicalProperties.volume for b in part.bRepBodies) * 1000


def slices(part, low, high):
    """Volume of the part between each pair of heights, from the bottom up."""
    make, out = adsk.fusion.TemporaryBRepManager.get(), []
    steps = round((high - low) / SLICE)
    for i in range(steps):
        z = low + (i + 0.5) * SLICE
        box = adsk.core.OrientedBoundingBox3D.create(
            adsk.core.Point3D.create(0, 0, z / 10), adsk.core.Vector3D.create(1, 0, 0),
            adsk.core.Vector3D.create(0, 1, 0), 50, 50, SLICE / 10)
        total = 0
        for body in part.bRepBodies:
            slab = make.createBox(box)
            make.booleanOperation(slab, make.copy(body), adsk.fusion.BooleanTypes.IntersectionBooleanType)
            total += slab.volume * 1000
        out.append((z, total))
    return out


def run(context):
    app = adsk.core.Application.get()
    ui = app.userInterface
    try:
        design = adsk.fusion.Design.cast(app.activeProduct)
        find = lambda name: next(c for c in design.allComponents if c.name == name)
        part, report = find(PART), []

        def line(ok, words):
            report.append(('OK      ' if ok else 'LOOK   ') + words)

        # 1. Bodies
        count = part.bRepBodies.count
        line(count == BODIES, f'Bodies: {count}, expected {BODIES}')

        # 2. Sketches that can still move
        loose = [s.name for s in part.sketches if not s.isFullyConstrained]
        line(not loose, 'Sketches fully constrained' if not loose else 'Not fully constrained: ' + ', '.join(loose))

        # 3. Sizes typed in as plain numbers
        typed = [p for p in part.modelParameters if PLAIN.match(p.expression) and abs(p.value) > 1e-9 and '360' not in p.expression]
        line(not typed, 'Every size follows a parameter' if not typed else
             f'{len(typed)} typed numbers: ' + ', '.join(p.expression for p in typed[:8]))

        # 4. Names
        names = [s.name for s in part.sketches] + [f.name for f in part.features]
        unnamed = [n for n in names if DEFAULT.match(n)]
        line(not unnamed, 'Everything is named' if not unnamed else 'Default names: ' + ', '.join(unnamed[:8]))

        # 5. Flex test: change one size, see that the part follows and stays healthy, put it back
        def broken():
            items = [design.timeline.item(i) for i in range(design.timeline.count)]
            return [t.name for t in items if t.healthState in (1, 2)]

        before = volume(part)
        for name, value in FLEX.items():
            p = design.userParameters.itemByName(name)
            old = p.expression
            try:
                p.expression = value
                now, bad = volume(part), broken()
                bodies = part.bRepBodies.count
            finally:
                p.expression = old
            if bad:
                line(False, f'{name} = {value}: errors in ' + ', '.join(bad))
            elif abs(now - before) < 0.01:
                line(False, f'{name} = {value}: nothing changed')
            else:
                line(bodies == BODIES, f'{name} = {value}: {now - before:+.1f} mm3, bodies {bodies}')
        line(abs(volume(part) - before) < 0.01, 'Back to the start after the flex test')

        # 6. The same as the other one?
        if COMPARE_WITH:
            other = find(COMPARE_WITH)
            line(abs(volume(part) - volume(other)) < 0.5, f'Volume: {volume(part):.1f} mm3, the other one {volume(other):.1f}')
            boxes = [b.boundingBox for c in (part, other) for b in c.bRepBodies]
            low = min(b.minPoint.z for b in boxes) * 10
            high = max(b.maxPoint.z for b in boxes) * 10
            pairs = zip(slices(part, low, high + SLICE / 2), slices(other, low, high + SLICE / 2))
            differ = [z for (z, a), (_, b) in pairs if abs(a - b) > 0.2]
            line(not differ, 'Same slice by slice' if not differ else
                 'Different at height ' + ', '.join(f'{z:.1f}' for z in differ[:8]) + ' mm')

        ui.messageBox('\n'.join(report), 'Checking ' + PART)
    except Exception:
        ui.messageBox(traceback.format_exc())

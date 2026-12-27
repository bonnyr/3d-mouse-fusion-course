# Builds the up-stop washer from Lessons 2 and 3 in the open design, the way the lessons do.
# Run it from Utilities > Scripts and Add-Ins. It adds one component and leaves everything else alone.
import adsk.core, adsk.fusion, math, traceback

PART = 'Up-stop washer (script)'
PARAMETERS = [   # name, value, unit, job
    ('plateH', '5 mm', 'mm', 'Spring plate thickness'),
    ('hubOD', '15 mm', 'mm', 'Diameter of the fixed centre hub'),
    ('boltD', '3.3 mm', 'mm', 'Clearance hole for the screw'),
    ('upStopGap', '2 mm', 'mm', 'Washer rim above the plate top: the pull travel'),
    ('upStopT', '1.2 mm', 'mm', 'Washer rim thickness'),
    ('upStopR', '21 mm', 'mm', 'Washer rim radius'),
    ('cboreD', '6.4 mm', 'mm', 'Hex pocket in the hub, across flats'),
    ('cboreDepth', '2.2 mm', 'mm', 'Hex pocket depth'),
    ('washerPinD', '3.5 mm', 'mm', 'Pin diameter'),
    ('washerPinEngage', '3.5 mm', 'mm', 'How far the pin reaches below the plate top'),
    ('sensorPCD', '40 mm', 'mm', 'Circle the sensors, magnets and pins sit on'),
    ('poleCount', '3', '', 'Number of poles, pins and magnet stacks'),
]

text = adsk.core.ValueInput.createByString          # sizes go in as text, so they stay linked to parameters
NEW = adsk.fusion.FeatureOperations.NewBodyFeatureOperation
JOIN = adsk.fusion.FeatureOperations.JoinFeatureOperation


def at(sketch, x, y, z):
    """A point given in the part's own x, y, z (mm), turned into sketch coordinates (cm)."""
    p = sketch.modelToSketchSpace(adsk.core.Point3D.create(x / 10, y / 10, z / 10))
    return adsk.core.Point3D.create(p.x, p.y, 0)


def size(sketch, a, b, expression, along):
    """Dimension from a to b along the part's 'x', 'y' or 'z', tied to a parameter expression."""
    o, e = at(sketch, 0, 0, 0), at(sketch, *(10 if along == k else 0 for k in 'xyz'))
    D = adsk.fusion.DimensionOrientations
    way = D.HorizontalDimensionOrientation if abs(e.x - o.x) > abs(e.y - o.y) else D.VerticalDimensionOrientation
    p, q = a.geometry, b.geometry
    where = adsk.core.Point3D.create((p.x + q.x) / 2 + .3, (p.y + q.y) / 2 + .3, 0)
    sketch.sketchDimensions.addDistanceDimension(a, b, way, where).parameter.expression = expression


def region(sketch, x, y, z):
    """The one region of the sketch that contains this point, given in the part's x, y, z (mm)."""
    point = sketch.sketchToModelSpace(at(sketch, x, y, z))
    for r in sketch.profiles:
        inside = r.face.evaluator
        found, uv = inside.getParameterAtPoint(point)
        if found and inside.isParameterOnFace(uv):
            return r
    raise RuntimeError(f'No region of {sketch.name} contains {x}, {y}, {z}')


def run(context):
    app = adsk.core.Application.get()
    try:
        design = adsk.fusion.Design.cast(app.activeProduct)

        # Run twice? Stop, instead of making a second washer or deleting the first one.
        if any(o.component.name == PART for o in design.rootComponent.occurrences):
            app.userInterface.messageBox(f'{PART} is already here. Rename or delete it, then run this again.')
            return

        # Lesson 1: every size is a named parameter. One that exists already is left as it is.
        user = design.userParameters
        for name, value, unit, job in PARAMETERS:
            if not user.itemByName(name):
                user.add(name, text(value), unit, job)
        mm = lambda name: user.itemByName(name).value * (10 if user.itemByName(name).unit else 1)

        # Lesson 1: one component per part.
        place = design.rootComponent.occurrences.addNewComponent(adsk.core.Matrix3D.create())
        part = place.component
        part.name = PART

        # Lesson 2: half the cross-section, on the plane you see from the front.
        s = part.sketches.add(part.xZConstructionPlane)
        s.name = 'Washer section'
        corners = [(2, 4), (8, 4), (8, 8), (18, 8), (18, 10), (2, 10)]        # roughly to size, like drawing by hand
        line = s.sketchCurves.sketchLines
        sides = [line.addByTwoPoints(at(s, corners[0][0], 0, corners[0][1]), at(s, corners[1][0], 0, corners[1][1]))]
        for x, z in corners[2:]:
            sides.append(line.addByTwoPoints(sides[-1].endSketchPoint, at(s, x, 0, z)))
        sides.append(line.addByTwoPoints(sides[-1].endSketchPoint, sides[0].startSketchPoint))
        bottom, boss, under, rim, top, hole = sides
        rule = s.geometricConstraints
        for l in sides:
            level = abs(l.startSketchPoint.geometry.y - l.endSketchPoint.geometry.y) < 1e-6
            rule.addHorizontal(l) if level else rule.addVertical(l)
        for l, expression in ((hole, 'boltD / 2'), (boss, 'hubOD / 2 - 0.5 mm'), (rim, 'upStopR')):
            size(s, s.originPoint, l.startSketchPoint, expression, 'x')
        for l, expression in ((bottom, 'plateH'), (under, 'plateH + upStopGap'), (top, 'plateH + upStopGap + upStopT')):
            size(s, s.originPoint, l.startSketchPoint, expression, 'z')

        # Lesson 2: one revolve makes the solid.
        f = part.features.revolveFeatures
        r = f.createInput(s.profiles.item(0), part.zConstructionAxis, NEW)
        r.setAngleExtent(False, text('360 deg'))
        f.add(r).name = 'Washer'
        body = part.bRepBodies.item(0)
        body.name = 'Up-stop washer'

        # Lesson 3: a plane where the pins end, and one sketch for everything seen from below.
        p = part.constructionPlanes.createInput()
        p.setByOffset(part.xYConstructionPlane, text('plateH - washerPinEngage'))
        plane = part.constructionPlanes.add(p)
        plane.name = 'Pin bottom'
        z = mm('plateH') - mm('washerPinEngage')
        u = part.sketches.add(plane)
        u.name = 'Washer underside'
        circle, rule = u.sketchCurves.sketchCircles, u.geometricConstraints
        for d, expression in ((mm('boltD'), 'boltD'), (2 * mm('upStopR'), '2 * upStopR')):
            c = circle.addByCenterRadius(u.originPoint, d / 20)
            u.sketchDimensions.addDiameterDimension(c, at(u, d, d, z)).parameter.expression = expression
        hexagon = list(u.sketchCurves.sketchLines.addScribedPolygon(u.originPoint, 6, 0, mm('cboreD') / 20, False))
        for q in list(u.sketchPoints):                                        # hold the hexagon's centre on the origin
            if q != u.originPoint and q.geometry.distanceTo(u.originPoint.geometry) < 1e-6:
                rule.addCoincident(q, u.originPoint)
        flat = min(hexagon, key=lambda l: abs(l.startSketchPoint.geometry.y - l.endSketchPoint.geometry.y))
        rule.addHorizontal(flat)
        across = hexagon[(hexagon.index(flat) + 3) % 6]
        u.sketchDimensions.addOffsetDimension(flat, across, at(u, 6, 0, z)).parameter.expression = 'cboreD - 0.2 mm'
        pin = circle.addByCenterRadius(at(u, 0, mm('sensorPCD') / 2, z), mm('washerPinD') / 20)
        u.sketchDimensions.addDiameterDimension(pin, at(u, 5, 25, z)).parameter.expression = 'washerPinD'
        rule.addVerticalPoints(u.originPoint, pin.centerSketchPoint)
        size(u, u.originPoint, pin.centerSketchPoint, 'sensorPCD / 2', 'y')

        # Lesson 3: extrude by region, up to the washer, joined to its one body.
        def extrude(name, picked, start, face):
            e = part.features.extrudeFeatures.createInput(picked, JOIN)
            if start:
                e.startExtent = adsk.fusion.OffsetStartDefinition.create(text(start))
            e.setOneSideExtent(adsk.fusion.ToEntityExtentDefinition.create(face, False),
                               adsk.fusion.ExtentDirections.PositiveExtentDirection)
            e.participantBodies = [body]
            made = part.features.extrudeFeatures.add(e)
            made.name = name
            return made

        def underside(height):
            flats = [q for q in body.faces if abs(q.pointOnFace.z * 10 - height) < 0.001 and q.geometry.objectType.endswith('Plane')]
            return max(flats, key=lambda q: q.area)

        ring = (mm('boltD') / 2 + mm('cboreD') / 2 - 0.1) / 2                 # halfway between the bolt hole and the flat
        extrude('Hex plug', region(u, 0, ring, z), 'washerPinEngage - cboreDepth + 0.2 mm', underside(mm('plateH')))
        one = extrude('Pin', region(u, 0, mm('sensorPCD') / 2, z), None, underside(mm('plateH') + mm('upStopGap')))

        # Lesson 3: model one, pattern the rest.
        items = adsk.core.ObjectCollection.create()
        items.add(one)
        c = part.features.circularPatternFeatures.createInput(items, part.zConstructionAxis)
        c.quantity = text('poleCount')
        c.totalAngle = text('360 deg')
        part.features.circularPatternFeatures.add(c).name = 'Pins'

        black = all(k.isFullyConstrained for k in part.sketches)
        app.userInterface.messageBox(f'Bodies: {part.bRepBodies.count}\nEvery sketch fully constrained: {black}')
    except Exception:
        app.userInterface.messageBox(traceback.format_exc())

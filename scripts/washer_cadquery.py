# The same washer in code CAD (CadQuery). Fusion never sees these names: it only gets the finished solid.
import cadquery as cq

plateH, hubOD, boltD = 5, 15, 3.3
upStopGap, upStopT, upStopR = 2, 1.2, 21
cboreD, cboreDepth, washerPinD, washerPinEngage = 6.4, 2.2, 3.5, 3.5
sensorPCD, poleCount = 40, 3

under = plateH + upStopGap
rim = cq.Workplane('XY').workplane(offset=under).circle(upStopR).extrude(upStopT)
boss = cq.Workplane('XY').workplane(offset=plateH).circle(hubOD / 2 - 0.5).extrude(upStopGap)
plug = (cq.Workplane('XY').workplane(offset=plateH - cboreDepth + 0.2)
        .polygon(6, cboreD - 0.2, circumscribed=True).extrude(cboreDepth - 0.2))
pins = (cq.Workplane('XY').workplane(offset=plateH - washerPinEngage)
        .polarArray(sensorPCD / 2, 90, 360, poleCount).circle(washerPinD / 2).extrude(washerPinEngage + upStopGap))
edge = cq.Workplane('XY').circle(upStopR).extrude(under + upStopT)
washer = rim.union(boss).union(plug).union(pins.intersect(edge)).faces('>Z').workplane().hole(boltD)

print('volume', round(washer.val().Volume(), 2), 'solids', washer.solids().size())
cq.exporters.export(washer, 'washer.step')

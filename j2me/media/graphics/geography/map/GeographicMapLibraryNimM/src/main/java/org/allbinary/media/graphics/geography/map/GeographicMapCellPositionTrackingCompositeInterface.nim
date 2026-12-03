# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionTracking as GeographicMapCellPositionTrackingModule
export GeographicMapCellPositionTrackingModule

type
    GeographicMapCellPositionTrackingCompositeInterface* = ref object of JObject

proc newGeographicMapCellPositionTrackingCompositeInterface*(): GeographicMapCellPositionTrackingCompositeInterface = GeographicMapCellPositionTrackingCompositeInterface()



method getGeographicMapCellPositionTracking*(this: GeographicMapCellPositionTrackingCompositeInterface): GeographicMapCellPositionTracking {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGeographicMapCellPositionTracking")


#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Double as DoubleModule
export DoubleModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    PointsUtil* = ref object of JObject

proc newPointsUtil*(): PointsUtil
proc getInstance*(t: typedesc[PointsUtil]): PointsUtil {.discardable.}
method doTransforms*(this: PointsUtil, pointVector: BasicArrayList, angle: float64, fulcrumPoint: GPoint): BasicArrayList {.base, discardable.}

import org/allbinary/animation/VectorRotationGenerator as VectorRotationGeneratorModule
export VectorRotationGeneratorModule
import org/allbinary/math/AngleFactory as AngleFactoryModule
export AngleFactoryModule

var PointsUtil_instanceValue: PointsUtil
var PointsUtil_instanceSet = false
var PointsUtil_instanceFailed = false
proc instance*(t: typedesc[PointsUtil]): PointsUtil =
    if not PointsUtil_instanceSet:
        PointsUtil_instanceSet = true
        try:
            PointsUtil_instanceValue = newPointsUtil()
        except JException:
            PointsUtil_instanceFailed = true
            raise
    elif PointsUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PointsUtil")
    PointsUtil_instanceValue


proc initPointsUtil*(this: PointsUtil) =
    discard

proc newPointsUtil*(): PointsUtil =
    result = jnewNamed(PointsUtil(), "org.allbinary.graphics.j2me.workarea.tools.PointsUtil")
    initPointsUtil(result)

proc getInstance*(t: typedesc[PointsUtil]): PointsUtil {.discardable.} =
        return PointsUtil.instance

method doTransforms*(this: PointsUtil, pointVector: BasicArrayList, angle: float64, fulcrumPoint: GPoint): BasicArrayList {.base, discardable.} =
        return VectorRotationGenerator.getInstance().getListAtAngle(fulcrumPoint.getX(), fulcrumPoint.getY(), pointVector, AngleFactory.getInstance().getAt(angle.intValue()))

when defined(jStaticCheck):
    proc jStaticCheckPointsUtil() {.used.} =
        discard PointsUtil.getInstance()
        discard PointsUtil.instance


when defined(jClinits):
    proc jclinitPointsUtil*() =
        discard PointsUtil.instance



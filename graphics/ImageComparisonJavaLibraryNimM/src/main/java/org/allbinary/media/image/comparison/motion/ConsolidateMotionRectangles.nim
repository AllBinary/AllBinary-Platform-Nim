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
# package org.allbinary.media.image.comparison.motion

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/comparison/motion/MotionRectangles as MotionRectanglesModule
export MotionRectanglesModule

type
    ConsolidateMotionRectangles* = ref object of MotionRectangles
        logUtil*: LogUtil

proc newConsolidateMotionRectangles*(motionRectangles: MotionRectangles): ConsolidateMotionRectangles
proc initConsolidateMotionRectangles*(this: ConsolidateMotionRectangles, motionRectangles: MotionRectangles)
method consolidateMotionRectangles*(this: ConsolidateMotionRectangles) {.base.}
method remove*(this: ConsolidateMotionRectangles, removeVector: BasicArrayList) {.base.}

var ConsolidateMotionRectangles_NAMEValue: string
var ConsolidateMotionRectangles_NAMESet = false
var ConsolidateMotionRectangles_NAMEFailed = false
proc NAME*(t: typedesc[ConsolidateMotionRectangles]): string =
    if not ConsolidateMotionRectangles_NAMESet:
        ConsolidateMotionRectangles_NAMESet = true
        try:
            ConsolidateMotionRectangles_NAMEValue = "consolidatedMotionRectangles_"
        except JException:
            ConsolidateMotionRectangles_NAMEFailed = true
            raise
    elif ConsolidateMotionRectangles_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ConsolidateMotionRectangles")
    ConsolidateMotionRectangles_NAMEValue

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/media/image/comparison/motion/MotionRectangle as MotionRectangleModule
export MotionRectangleModule
import org/allbinary/media/image/comparison/motion/Rectangle as RectangleModule
export RectangleModule


# Java field initializers run after the base initializer
proc initFieldsConsolidateMotionRectangles(this: ConsolidateMotionRectangles) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initConsolidateMotionRectangles*(this: ConsolidateMotionRectangles, motionRectangles: MotionRectangles) =
        initMotionRectangles(this, ConsolidateMotionRectangles.NAME, motionRectangles.getImageComparisonResult())
        this.initFieldsConsolidateMotionRectangles()
        let vector: BasicArrayList = motionRectangles.getVector()
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var motionRectangle: MotionRectangle = MotionRectangle(JObject(vector.get(index)))
                vector.add(motionRectangle.clone())
        this.consolidateMotionRectangles()

proc newConsolidateMotionRectangles*(motionRectangles: MotionRectangles): ConsolidateMotionRectangles =
    result = jnewNamed(ConsolidateMotionRectangles(), "org.allbinary.media.image.comparison.motion.ConsolidateMotionRectangles")
    initConsolidateMotionRectangles(result, motionRectangles)

method consolidateMotionRectangles*(this: ConsolidateMotionRectangles) {.base.} =
        let vector: BasicArrayList = this.getVector()
        this.logUtil.putF(jstr("Start - Size Before: ") & jstr(vector.size()), this, "consolidateMotionRectangleConstraints")
        let removeVector: BasicArrayList = newBasicArrayListD()
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var motionRectangle: MotionRectangle = MotionRectangle(JObject(vector.get(index)))
                block:
                    var i: int32 = index +% 1
                    while i < vector.size():
                        defer: i = i +% 1
                        var motionRectangle2: MotionRectangle = MotionRectangle(JObject(vector.get(i)))
                        var rectangle: Rectangle = motionRectangle.getRectangle()
                        var rectangle2: Rectangle = motionRectangle2.getRectangle()
                        var x2: int32 = rectangle.x +% rectangle.width
                        var y2: int32 = rectangle.y +% rectangle.height
                        var rightX: int32 = rectangle2.x +% rectangle2.width
                        var bottomY: int32 = rectangle2.y +% rectangle2.height
                        if rectangle.x <= rectangle2.x and rectangle.y <= rectangle2.y and x2 >= rightX and y2 >= bottomY:
                            removeVector.add(motionRectangle2)
        this.remove(removeVector)

method remove*(this: ConsolidateMotionRectangles, removeVector: BasicArrayList) {.base.} =
        let vector: BasicArrayList = this.getVector()
        let size: int32 = removeVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                vector.remove(removeVector.get(index))

when declared(newConsolidateMotionRectanglesHook1):
    newConsolidateMotionRectanglesHook1 = proc (motionRectangles: MotionRectangles): MotionRectangles = newConsolidateMotionRectangles(motionRectangles)


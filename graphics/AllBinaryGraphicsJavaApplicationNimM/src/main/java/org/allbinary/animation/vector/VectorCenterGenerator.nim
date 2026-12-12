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
# package org.allbinary.animation.vector

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    VectorCenterGenerator* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        minX*: int32
        minY*: int32
        maxX*: int32
        maxY*: int32
        dx*: int32
        dy*: int32
        width*: int32
        height*: int32

proc newVectorCenterGenerator*(): VectorCenterGenerator
proc initVectorCenterGenerator*(this: VectorCenterGenerator)
method calculate*(this: VectorCenterGenerator, hashMap: HashMap) {.base.}
method transform*(this: VectorCenterGenerator, hashMap: HashMap) {.base.}
method getInstance*(this: VectorCenterGenerator, pointVector: BasicArrayList) {.base.}
proc translate*(t: typedesc[VectorCenterGenerator], list: BasicArrayList, x: int32, y: int32): BasicArrayList {.discardable.}
method getWidth*(this: VectorCenterGenerator): int32 {.base, discardable.}
method setWidth*(this: VectorCenterGenerator, width: int32) {.base.}
method getHeight*(this: VectorCenterGenerator): int32 {.base, discardable.}
method setHeight*(this: VectorCenterGenerator, height: int32) {.base.}

import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicItemInterface as GraphicItemInterfaceModule
export GraphicItemInterfaceModule
import org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItem as LinesGraphicItemModule
export LinesGraphicItemModule
import org/allbinary/graphics/j2me/workarea/tools/Points as PointsModule
export PointsModule
import org/allbinary/graphics/pipeline/BasicGraphicsPipeline as BasicGraphicsPipelineModule
export BasicGraphicsPipelineModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule


# Java field initializers run after the base initializer
proc initFieldsVectorCenterGenerator(this: VectorCenterGenerator) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.minX = Integer.MAX_VALUE
    this.minY = Integer.MAX_VALUE
    this.maxX = Integer.MIN_VALUE
    this.maxY = Integer.MIN_VALUE
    this.dx = 0
    this.dy = 0
    this.width = 0
    this.height = 0
    discard

proc initVectorCenterGenerator*(this: VectorCenterGenerator) =
        this.initFieldsVectorCenterGenerator()
        discard

proc newVectorCenterGenerator*(): VectorCenterGenerator =
    result = jnewNamed(VectorCenterGenerator(), "org.allbinary.animation.vector.VectorCenterGenerator")
    initVectorCenterGenerator(result)

method calculate*(this: VectorCenterGenerator, hashMap: HashMap) {.base.} =
        let graphicItemArray: JArray[JObject] = hashMap.keySet().toArray()
        let size: int32 = graphicItemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: GraphicItemInterface = GraphicItemInterface(JObject(hashMap.get(graphicItemArray[index])))
                if item.getName() == LinesGraphicItem.getStaticName():
                    this.getInstance(item.getPointsInterface().getPoints())
        this.logUtil.putF(jstr(jstr(jstr(jstr(jstr(jstr(jstr("minX: ") & jstr(this.minX)) & jstr(" minY: ")) & jstr(this.minY)) & jstr(" maxX: ")) & jstr(this.maxX)) & jstr(" maxY: ")) & jstr(this.maxY), this, this.commonStrings.GET_INSTANCE)
        this.setWidth(this.maxX -% this.minX)
        this.setHeight(this.maxY -% this.minY)
        var max: int32 = this.getWidth()
        if this.getHeight() > max:
            max = this.getHeight()
        var middle: int32 = max div 2
        let commonLabels: CommonLabels = CommonLabels.getInstance()
        let s: string = newStringMaker().append(commonLabels.WIDTH_LABEL).appendint(this.getWidth()).append(commonLabels.HEIGHT_LABEL).appendint(this.getHeight()).append(" max: ").appendint(max).append(" middle: ").appendint(middle).toString()
        this.logUtil.putF(s, this, this.commonStrings.GET_INSTANCE)
        var currentMiddleX: int32 = this.minX +% this.getWidth() div 2
        var currentMiddleY: int32 = this.minY +% this.getHeight() div 2
        this.dx = middle -% currentMiddleX
        this.dy = middle -% currentMiddleY

method transform*(this: VectorCenterGenerator, hashMap: HashMap) {.base.} =
        this.calculate(hashMap)
        this.logUtil.putF(newStringMaker().append(" dx: ").appendint(this.dx).append(" dy: ").appendint(this.dy).toString(), this, this.commonStrings.GET_INSTANCE)
        let graphicItemArray: JArray[JObject] = hashMap.keySet().toArray()
        let size: int32 = graphicItemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: GraphicItemInterface = GraphicItemInterface(JObject(hashMap.get(graphicItemArray[index])))
                var list: BasicArrayList = VectorCenterGenerator.translate(item.getPointsInterface().getPoints(), this.dx, this.dy)
                var newPoints: Points = newPoints()
                newPoints.addPoints(list)
                item.setPointsInterface(newPoints)

method getInstance*(this: VectorCenterGenerator, pointVector: BasicArrayList) {.base.} =
        try:
            let size: int32 = pointVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var point: GPoint = GPoint(JObject(pointVector.get(index)))
                    if point.getX() < this.minX:
                        this.minX = point.getX()
                    if point.getX() > this.maxX:
                        this.maxX = point.getX()
                    if point.getY() < this.minY:
                        this.minY = point.getY()
                    if point.getY() > this.maxY:
                        this.maxY = point.getY()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            raise e

proc translate*(t: typedesc[VectorCenterGenerator], list: BasicArrayList, x: int32, y: int32): BasicArrayList {.discardable.} =
        var graphicsPipe: BasicGraphicsPipeline = newBasicGraphicsPipeline(list)
        graphicsPipe.createMatrix()
        graphicsPipe.translate(x, y)
        return graphicsPipe.getMatrix()

method getWidth*(this: VectorCenterGenerator): int32 {.base, discardable.} =
        return this.width

method setWidth*(this: VectorCenterGenerator, width: int32) {.base.} =
        this.width = width

method getHeight*(this: VectorCenterGenerator): int32 {.base, discardable.} =
        return this.height

method setHeight*(this: VectorCenterGenerator, height: int32) {.base.} =
        this.height = height

when defined(jStaticCheck):
    proc jStaticCheckVectorCenterGenerator() {.used.} =
        discard VectorCenterGenerator.translate(default(BasicArrayList), default(int32), default(int32))



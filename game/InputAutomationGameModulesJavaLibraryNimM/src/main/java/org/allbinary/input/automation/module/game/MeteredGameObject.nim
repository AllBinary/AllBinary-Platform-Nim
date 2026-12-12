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
# package org.allbinary.input.automation.module.game

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Double as DoubleModule
export DoubleModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/input/automation/module/game/MeteredGameObjectInterface as MeteredGameObjectInterfaceModule
export MeteredGameObjectInterfaceModule

type
    MeteredGameObject* = ref object of MeteredGameObjectInterface
        ratios*: JArray[float64]
        good*: bool
        dropping*: bool
        minX*: int32
        maxX*: int32
        y*: int32
        size*: int32
        RATIOS_LABEL*: string
        IS_GOOD_LABEL*: string
        IS_DROPPPING_LABEL*: string

proc newMeteredGameObject*(bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32): MeteredGameObject
proc initMeteredGameObject*(this: MeteredGameObject, bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32)
method isGood*(this: MeteredGameObject): bool {.discardable.}
method setGood*(this: MeteredGameObject, good: bool) {.base.}
method isDropping*(this: MeteredGameObject): bool {.discardable.}
method setDropping*(this: MeteredGameObject, dropping: bool) {.base.}
method getRatios*(this: MeteredGameObject): JArray[float64] {.discardable.}
method toString*(this: MeteredGameObject): string {.discardable.}
method setRatios*(this: MeteredGameObject, ratios: JArray[float64]) {.base.}
method getMinX*(this: MeteredGameObject): int32 {.base, discardable.}
method setMinX*(this: MeteredGameObject, minX: int32) {.base.}
method getMaxX*(this: MeteredGameObject): int32 {.base, discardable.}
method setMaxX*(this: MeteredGameObject, maxX: int32) {.base.}
method getY*(this: MeteredGameObject): int32 {.base, discardable.}
method setY*(this: MeteredGameObject, y: int32) {.base.}
method getSize*(this: MeteredGameObject): int32 {.base, discardable.}
method setSize*(this: MeteredGameObject, size: int32) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/input/automation/module/game/GraphicsAnalysisUtil as GraphicsAnalysisUtilModule
export GraphicsAnalysisUtilModule


# Java field initializers run after the base initializer
proc initFieldsMeteredGameObject(this: MeteredGameObject) =
    
    this.good = false
    this.dropping = false
    this.minX = 0
    this.maxX = 0
    this.y = 0
    this.size = 0
    this.RATIOS_LABEL = "Ratios: "
    this.IS_GOOD_LABEL = "isGood: "
    this.IS_DROPPPING_LABEL = "isDropping: "
    discard

proc initMeteredGameObject*(this: MeteredGameObject, bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32) =
        this.initFieldsMeteredGameObject()
        this.setRatios(newJArray[float64](bufferedImage.length, default(float64)))
        this.setMinX(minX)
        this.setMaxX(maxX)
        this.setY(y)
        this.setSize(maxX - minX)
        block:
            var index: int32 = 0
            while index < bufferedImage.length:
                defer: index = index +% 1
                var nominator: float64 = GraphicsAnalysisUtil.getNominator(bufferedImage[index], this.getMinX(), this.getMaxX(), this.getY())
                this.getRatios()[index] = nominator / this.getSize()
        if float32(this.getRatios()[bufferedImage.length -% 1].doubleValue()) > 0.93'f32:
            this.setGood(true)
            discard
        else:
            this.setGood(false)
        if this.getRatios()[bufferedImage.length -% 1].doubleValue() < this.getRatios()[0].doubleValue():
            this.setDropping(true)
            discard
        else:
            this.setDropping(false)

proc newMeteredGameObject*(bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32): MeteredGameObject =
    result = jnewNamed(MeteredGameObject(), "org.allbinary.input.automation.module.game.MeteredGameObject")
    initMeteredGameObject(result, bufferedImage, minX, maxX, y)

method isGood*(this: MeteredGameObject): bool {.discardable.} =
        return this.good

method setGood*(this: MeteredGameObject, good: bool) {.base.} =
        this.good = good

method isDropping*(this: MeteredGameObject): bool {.discardable.} =
        return this.dropping

method setDropping*(this: MeteredGameObject, dropping: bool) {.base.} =
        this.dropping = dropping

method getRatios*(this: MeteredGameObject): JArray[float64] {.discardable.} =
        return this.ratios

method toString*(this: MeteredGameObject): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(this.RATIOS_LABEL)
        block:
            var index: int32 = 0
            while index < this.getRatios().length:
                defer: index = index +% 1
                stringBuffer.append(this.getRatios()[index].toString())
                if index < this.getRatios().length -% 1:
                    stringBuffer.append(commonSeps.COMMA_SEP)
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(this.IS_GOOD_LABEL)
        stringBuffer.appendboolean(this.isGood())
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(this.IS_DROPPPING_LABEL)
        stringBuffer.appendboolean(this.isDropping())
        return stringBuffer.toString()

method setRatios*(this: MeteredGameObject, ratios: JArray[float64]) {.base.} =
        this.ratios = ratios

method getMinX*(this: MeteredGameObject): int32 {.base, discardable.} =
        return this.minX

method setMinX*(this: MeteredGameObject, minX: int32) {.base.} =
        this.minX = minX

method getMaxX*(this: MeteredGameObject): int32 {.base, discardable.} =
        return this.maxX

method setMaxX*(this: MeteredGameObject, maxX: int32) {.base.} =
        this.maxX = maxX

method getY*(this: MeteredGameObject): int32 {.base, discardable.} =
        return this.y

method setY*(this: MeteredGameObject, y: int32) {.base.} =
        this.y = y

method getSize*(this: MeteredGameObject): int32 {.base, discardable.} =
        return this.size

method setSize*(this: MeteredGameObject, size: int32) {.base.} =
        this.size = size


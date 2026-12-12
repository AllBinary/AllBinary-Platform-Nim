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
# package org.allbinary.media.graphics.geography.map

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/font/MyFontProcessor as MyFontProcessorModule
export MyFontProcessorModule
import org/allbinary/graphics/font/UpdateMyFontInterface as UpdateMyFontInterfaceModule
export UpdateMyFontInterfaceModule
import org/allbinary/logic/math/BasicDecimal as BasicDecimalModule
export BasicDecimalModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule

type
    GeographicMapCellHistory* = ref object of UpdateMyFontInterface
        logUtil*: LogUtil
        booleanFactory*: BooleanFactory
        list*: BasicArrayList
        visitedList*: BasicArrayList
        MISSED_INFO*: string
        animation*: Animation
        myFontProcessor*: MyFontProcessor
        totalVisited*: int32
        halfWidth*: int32
        fontHeight*: int32
        RED*: int32

proc newGeographicMapCellHistory*(): GeographicMapCellHistory
proc initGeographicMapCellHistory*(this: GeographicMapCellHistory)
method updateMeasurement*(this: GeographicMapCellHistory, graphics: Graphics)
method getTotalVisited*(this: GeographicMapCellHistory): int32 {.base, discardable.}
method getTotalNotVisited*(this: GeographicMapCellHistory): int32 {.base, discardable.}
method getSize*(this: GeographicMapCellHistory): int32 {.base, discardable.}
method trackAll*(this: GeographicMapCellHistory, list: BasicArrayList) {.base.}
method track*(this: GeographicMapCellHistory, geographicMapCellPosition: GeographicMapCellPosition) {.base.}
method getTracked*(this: GeographicMapCellHistory): BasicArrayList {.base, discardable.}
method getVisited*(this: GeographicMapCellHistory): BasicArrayList {.base, discardable.}
method getAfterIfNotLast*(this: GeographicMapCellHistory, geographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellPosition {.base, discardable.}
method getFirstUnvisited*(this: GeographicMapCellHistory): GeographicMapCellPosition {.base, discardable.}
method getFirstUnvisitedIndex*(this: GeographicMapCellHistory): int32 {.base, discardable.}
method getInPathButNotTracked*(this: GeographicMapCellHistory, pathList: BasicArrayList): BasicArrayList {.base, discardable.}
method isVisited*(this: GeographicMapCellHistory, geographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.}
method visit*(this: GeographicMapCellHistory, geographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.}
method isAllVisited*(this: GeographicMapCellHistory): bool {.base, discardable.}
method isAllVisited2*(this: GeographicMapCellHistory): bool {.base, discardable.}
method isPortionVisited*(this: GeographicMapCellHistory, basicDecimal: BasicDecimal): bool {.base, discardable.}
method reset*(this: GeographicMapCellHistory) {.base.}
method paintNotVisitedRelativeToPoint*(this: GeographicMapCellHistory, graphics: Graphics, tiledLayer: AllBinaryTiledLayer, point: GPoint) {.base.}
method paintNotVisited*(this: GeographicMapCellHistory, graphics: Graphics, geographicMapInterface: BasicGeographicMap) {.base.}
method init*(this: GeographicMapCellHistory) {.base.}

import javax/microedition/lcdui/Font as FontModule
export FontModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/animation/AnimationBehavior as AnimationBehaviorModule
export AnimationBehaviorModule
import org/allbinary/animation/text/TextAnimation as TextAnimationModule
export TextAnimationModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/font/UpdateMyFontProcessor as UpdateMyFontProcessorModule
export UpdateMyFontProcessorModule

var GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue: JArray[GeographicMapCellHistory]
var GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet = false
var GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYFailed = false
proc NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY*(t: typedesc[GeographicMapCellHistory]): JArray[GeographicMapCellHistory] =
    if not GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet:
        GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet = true
        try:
            GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue = newJArray[GeographicMapCellHistory](0, default(GeographicMapCellHistory))
        except JException:
            GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYFailed = true
            raise
    elif GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeographicMapCellHistory")
    GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue


# Java field initializers run after the base initializer
proc initFieldsGeographicMapCellHistory(this: GeographicMapCellHistory) =
    this.logUtil = LogUtil.getInstance()
    this.booleanFactory = BooleanFactory.getInstance()
    
    
    this.MISSED_INFO = "Missed"
    this.animation = newTextAnimation(this.MISSED_INFO, AnimationBehavior.getInstance())
    this.myFontProcessor = newUpdateMyFontProcessor(this)
    this.totalVisited = 0
    this.halfWidth = 0
    this.fontHeight = 0
    this.RED = BasicColorFactory.getInstance().RED.intValue()
    discard

proc initGeographicMapCellHistory*(this: GeographicMapCellHistory) =
        this.initFieldsGeographicMapCellHistory()
        this.list = newBasicArrayListD()
        this.visitedList = newBasicArrayListD()
        this.init()

proc newGeographicMapCellHistory*(): GeographicMapCellHistory =
    result = jnewNamed(GeographicMapCellHistory(), "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory")
    initGeographicMapCellHistory(result)

method updateMeasurement*(this: GeographicMapCellHistory, graphics: Graphics) =
        let font: Font = graphics.getFont()
        this.fontHeight = font.getHeight()
        this.myFontProcessor = MyFontProcessor.getInstance()

method getTotalVisited*(this: GeographicMapCellHistory): int32 {.base, discardable.} =
        return this.totalVisited

method getTotalNotVisited*(this: GeographicMapCellHistory): int32 {.base, discardable.} =
        return this.getSize() -% this.totalVisited

method getSize*(this: GeographicMapCellHistory): int32 {.base, discardable.} =
        return this.list.size()

method trackAll*(this: GeographicMapCellHistory, list: BasicArrayList) {.base.} =
        let size: int32 = list.size()
        this.list.ensureCapacity(size)
        this.visitedList.ensureCapacity(size)
        var geographicMapCellPosition: GeographicMapCellPosition = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                geographicMapCellPosition = GeographicMapCellPosition(JObject(list.get(index)))
                this.track(geographicMapCellPosition)

method track*(this: GeographicMapCellHistory, geographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        if (not this.list.contains(geographicMapCellPosition)):
            this.list.add(geographicMapCellPosition)
            this.visitedList.add(this.booleanFactory.FALSE)

method getTracked*(this: GeographicMapCellHistory): BasicArrayList {.base, discardable.} =
        return this.list

method getVisited*(this: GeographicMapCellHistory): BasicArrayList {.base, discardable.} =
        return this.visitedList

method getAfterIfNotLast*(this: GeographicMapCellHistory, geographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellPosition {.base, discardable.} =
        let localList: BasicArrayList = this.list
        let index: int32 = localList.indexOf(geographicMapCellPosition)
        if localList.size() > index +% 1:
            return GeographicMapCellPosition(JObject(localList.get(index +% 1)))
        return geographicMapCellPosition

method getFirstUnvisited*(this: GeographicMapCellHistory): GeographicMapCellPosition {.base, discardable.} =
        let localList: BasicArrayList = this.list
        let localVisitedList: BasicArrayList = this.visitedList
        let size: int32 = localVisitedList.size()
        var value: bool = false
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                value = jUnboxBoolean(this.visitedList.get(index))
                if value == this.booleanFactory.FALSE:
                    return GeographicMapCellPosition(JObject(localList.get(index)))
        return GeographicMapCellPosition(JObject(localList.get(0)))

method getFirstUnvisitedIndex*(this: GeographicMapCellHistory): int32 {.base, discardable.} =
        var localVisitedList: BasicArrayList = this.visitedList
        var size: int32 = localVisitedList.size()
        var value: bool = false
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                value = jUnboxBoolean(this.visitedList.get(index))
                if value == this.booleanFactory.FALSE:
                    return index
        return 0

method getInPathButNotTracked*(this: GeographicMapCellHistory, pathList: BasicArrayList): BasicArrayList {.base, discardable.} =
        let inPathButNotTrackedList: BasicArrayList = newBasicArrayListD()
        let localList: BasicArrayList = this.list
        let size: int32 = pathList.size()
        var geographicMapCellPosition: GeographicMapCellPosition = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                geographicMapCellPosition = GeographicMapCellPosition(JObject(pathList.get(index)))
                if (not localList.contains(geographicMapCellPosition)):
                    inPathButNotTrackedList.add(geographicMapCellPosition)
        return inPathButNotTrackedList

method isVisited*(this: GeographicMapCellHistory, geographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.} =
        var index: int32 = this.list.indexOf(geographicMapCellPosition)
        if index != -1:
            var value: bool = jUnboxBoolean(this.visitedList.get(index))
            if value == this.booleanFactory.TRUE:
                return true
        else:
            discard
        return false

method visit*(this: GeographicMapCellHistory, geographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.} =
        let index: int32 = this.list.indexOf(geographicMapCellPosition)
        var value: bool = false
        if index != -1:
            value = jUnboxBoolean(this.visitedList.get(index))
            var TRUE: bool = this.booleanFactory.TRUE
            if value != TRUE:
                this.visitedList.set(index, TRUE)
                this.totalVisited = this.totalVisited +% 1
                return true
        else:
            discard
        return false

method isAllVisited*(this: GeographicMapCellHistory): bool {.base, discardable.} =
        if this.totalVisited == this.getSize() -% 1:
            return true
        else:
            return false

method isAllVisited2*(this: GeographicMapCellHistory): bool {.base, discardable.} =
        if this.totalVisited == this.getSize():
            return true
        else:
            return false

method isPortionVisited*(this: GeographicMapCellHistory, basicDecimal: BasicDecimal): bool {.base, discardable.} =
        let size: int32 = this.getSize()
        let numberRequired: int32 = (size shl basicDecimal.getScaledFactor()) div jToInt32(basicDecimal.getUnscaled())
        let numberNotVisited: int32 = this.getSize() -% 1 -% this.totalVisited
        if size -% numberNotVisited > numberRequired:
            return true
        else:
            return false

method reset*(this: GeographicMapCellHistory) {.base.} =
        let localVisitedList: BasicArrayList = this.visitedList
        let localFalseBoolean: bool = this.booleanFactory.FALSE
        var size: int32 = localVisitedList.size()
        block:
            var index: int32 = size -% 1
            while index >= 0:
                defer: index = index -% 1
                localVisitedList.set(index, localFalseBoolean)
        this.totalVisited = 0

method paintNotVisitedRelativeToPoint*(this: GeographicMapCellHistory, graphics: Graphics, tiledLayer: AllBinaryTiledLayer, point: GPoint) {.base.} =
        let x: int32 = point.getX() -% tiledLayer.getXP()
        let y: int32 = point.getY() -% tiledLayer.getYP()
        if this.halfWidth == 0:
            this.halfWidth = (ashr(graphics.getFont().stringWidth(this.MISSED_INFO), 1))
        let height: int32 = 2 *% this.fontHeight
        this.animation.paintXY(graphics, x +% this.halfWidth, y +% (height))

method paintNotVisited*(this: GeographicMapCellHistory, graphics: Graphics, geographicMapInterface: BasicGeographicMap) {.base.} =
        try:
            this.myFontProcessor.process(graphics)
            graphics.setColor(this.RED)
            let localVisitedList: BasicArrayList = this.visitedList
            let size: int32 = localVisitedList.size()
            var geographicMapCellPosition: GeographicMapCellPosition = nil
            var isCellVisitedBoolean: bool = false
            block:
                var index: int32 = size
                while jPreDecrement(index) >= 0:
                    geographicMapCellPosition = GeographicMapCellPosition(JObject(this.list.get(index)))
                    isCellVisitedBoolean = jUnboxBoolean(localVisitedList.get(index))
                    if (not isCellVisitedBoolean.booleanValue()):
                        this.paintNotVisitedRelativeToPoint(graphics, geographicMapInterface.getAllBinaryTiledLayer(), geographicMapCellPosition.getPoint())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, "paintNotVisited", e)

method init*(this: GeographicMapCellHistory) {.base.} =
        this.list.clear()
        this.visitedList.clear()
        this.totalVisited = 0

when defined(jStaticCheck):
    proc jStaticCheckGeographicMapCellHistory() {.used.} =
        discard GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY


when defined(jClinits):
    proc jclinitGeographicMapCellHistory*() =
        discard GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY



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
# package org.allbinary.input.automation.actions.script.condition

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Long as LongModule
export LongModule
import java/awt/Color as ColorModule
export ColorModule
import java/awt/Point as PointModule
export PointModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/analysis/ColorRangeInterface as ColorRangeInterfaceModule
export ColorRangeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/actions/script/condition/BasicProfileActionScriptCondition as BasicProfileActionScriptConditionModule
export BasicProfileActionScriptConditionModule
import org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptConditionInterface as ColorAtActionScriptConditionInterfaceModule
export ColorAtActionScriptConditionInterfaceModule
import org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptConditionJPanel as ColorAtActionScriptConditionJPanelModule
export ColorAtActionScriptConditionJPanelModule

type
    ColorAtActionScriptCondition* = ref object of BasicProfileActionScriptCondition
        logUtilOfColorAtActionScriptCondition*: LogUtil
        colorAtActionScriptConditionJPanel*: ColorAtActionScriptConditionJPanel
        point*: Point
        colorRangeInterface*: ColorRangeInterface

converter jAsColorAtActionScriptConditionInterface*(value: ColorAtActionScriptCondition): ColorAtActionScriptConditionInterface = cast[ColorAtActionScriptConditionInterface](value)
proc newColorAtActionScriptCondition*(node: Node): ColorAtActionScriptCondition
proc newColorAtActionScriptCondition*(): ColorAtActionScriptCondition
proc initColorAtActionScriptCondition*(this: ColorAtActionScriptCondition, node: Node)
proc initColorAtActionScriptCondition*(this: ColorAtActionScriptCondition)
method init*(this: ColorAtActionScriptCondition)
method getPoint*(this: ColorAtActionScriptCondition): Point {.discardable.}
method setPoint*(this: ColorAtActionScriptCondition, point: Point)
method showDialog*(this: ColorAtActionScriptCondition)
method toHashMap*(this: ColorAtActionScriptCondition): HashMap {.discardable.}
method toXmlNode*(this: ColorAtActionScriptCondition, document: Document): Node {.discardable.}
method shouldProcess*(this: ColorAtActionScriptCondition, frame: int64): bool {.discardable.}
method log*(this: ColorAtActionScriptCondition)
method getColorRangeInterface*(this: ColorAtActionScriptCondition): ColorRangeInterface {.discardable.}
method setColorRangeInterface*(this: ColorAtActionScriptCondition, colorRangeInterface: ColorRangeInterface)

var ColorAtActionScriptCondition_NAMEValue: string
var ColorAtActionScriptCondition_NAMESet = false
var ColorAtActionScriptCondition_NAMEFailed = false
proc NAME*(t: typedesc[ColorAtActionScriptCondition]): string =
    if not ColorAtActionScriptCondition_NAMESet:
        ColorAtActionScriptCondition_NAMESet = true
        try:
            ColorAtActionScriptCondition_NAMEValue = "If Color At"
        except JException:
            ColorAtActionScriptCondition_NAMEFailed = true
            raise
    elif ColorAtActionScriptCondition_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorAtActionScriptCondition")
    ColorAtActionScriptCondition_NAMEValue

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/graphics/color/ColorCacheFactory as ColorCacheFactoryModule
export ColorCacheFactoryModule
import org/allbinary/graphics/color/ColorCacheable as ColorCacheableModule
export ColorCacheableModule
import org/allbinary/input/media/image/capture/CapturedBufferedImagesCacheSingleton as CapturedBufferedImagesCacheSingletonModule
export CapturedBufferedImagesCacheSingletonModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/util/cache/AutomaticCacheInterface as AutomaticCacheInterfaceModule
export AutomaticCacheInterfaceModule
import org/allbinary/media/image/analysis/ColorRange as ColorRangeModule
export ColorRangeModule
import org/allbinary/media/image/cache/BufferedImageFrameCacheable as BufferedImageFrameCacheableModule
export BufferedImageFrameCacheableModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptConditionData as ColorAtActionScriptConditionDataModule
export ColorAtActionScriptConditionDataModule


# Java field initializers run after the base initializer
proc initFieldsColorAtActionScriptCondition(this: ColorAtActionScriptCondition) =
    this.logUtilOfColorAtActionScriptCondition = LogUtil.getInstance()
    
    
    this.colorRangeInterface = ColorRangeInterface(JObject(newColorRange()))
    discard

proc initColorAtActionScriptCondition*(this: ColorAtActionScriptCondition, node: Node) =
        initBasicProfileActionScriptCondition(this, ColorAtActionScriptCondition.NAME, node)
        this.initFieldsColorAtActionScriptCondition()
        this.point = newPoint(0, 0)
        var actionNode: Node = DomSearchHelper.getNode(ColorAtActionScriptConditionData.NAME, node.getChildNodes())
        if (not jIsNil(actionNode)):
            var nodeList: NodeList = actionNode.getChildNodes()
            block:
                var index: int32 = 0
                while index < nodeList.getLength():
                    defer: index = index +% 1
                    var childNode: Node = nodeList.item(index)
                    if childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.LOCATION_X) == 0:
                        var locationX: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.point.x = jValueOfInt(locationX)
                        discard
                    elif childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.LOCATION_Y) == 0:
                        var locationY: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.point.y = jValueOfInt(locationY)
                        discard
                    elif childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.MIN_RED) == 0:
                        var string: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.getColorRangeInterface().setMinRed(jValueOfInt(string))
                        discard
                    elif childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.MAX_RED) == 0:
                        var string: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.getColorRangeInterface().setMaxRed(jValueOfInt(string))
                        discard
                    elif childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.MIN_GREEN) == 0:
                        var string: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.getColorRangeInterface().setMinGreen(jValueOfInt(string))
                        discard
                    elif childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.MAX_GREEN) == 0:
                        var string: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.getColorRangeInterface().setMaxGreen(jValueOfInt(string))
                        discard
                    elif childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.MIN_BLUE) == 0:
                        var string: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.getColorRangeInterface().setMinBlue(jValueOfInt(string))
                        discard
                    elif childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.MAX_BLUE) == 0:
                        var string: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.getColorRangeInterface().setMaxBlue(jValueOfInt(string))
        else:
            raise newJException("Exception", "Color At Action Script Condition Node Null")
        this.init()

proc newColorAtActionScriptCondition*(node: Node): ColorAtActionScriptCondition =
    result = jnewNamed(ColorAtActionScriptCondition(), "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition")
    initColorAtActionScriptCondition(result, node)

proc initColorAtActionScriptCondition*(this: ColorAtActionScriptCondition) =
        initBasicProfileActionScriptCondition(this, ColorAtActionScriptCondition.NAME)
        this.initFieldsColorAtActionScriptCondition()
        this.point = newPoint(0, 0)
        this.init()

proc newColorAtActionScriptCondition*(): ColorAtActionScriptCondition =
    result = jnewNamed(ColorAtActionScriptCondition(), "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition")
    initColorAtActionScriptCondition(result)

method init*(this: ColorAtActionScriptCondition) =
        this.colorAtActionScriptConditionJPanel = newColorAtActionScriptConditionJPanel(this)

method getPoint*(this: ColorAtActionScriptCondition): Point {.discardable.} =
        return this.point

method setPoint*(this: ColorAtActionScriptCondition, point: Point) =
        this.point = point

method showDialog*(this: ColorAtActionScriptCondition) =
        this.colorAtActionScriptConditionJPanel.getColorAtActionJDialog().setVisible(true)

method toHashMap*(this: ColorAtActionScriptCondition): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(ColorAtActionScriptConditionData.LOCATION_X, jstr(this.getPoint().x))
        hashMap.put(ColorAtActionScriptConditionData.LOCATION_Y, jstr(this.getPoint().y))
        hashMap.put(ColorAtActionScriptConditionData.MIN_RED, jstr(this.getColorRangeInterface().getMinRed()))
        hashMap.put(ColorAtActionScriptConditionData.MAX_RED, jstr(this.getColorRangeInterface().getMaxRed()))
        hashMap.put(ColorAtActionScriptConditionData.MIN_GREEN, jstr(this.getColorRangeInterface().getMinGreen()))
        hashMap.put(ColorAtActionScriptConditionData.MAX_GREEN, jstr(this.getColorRangeInterface().getMaxGreen()))
        hashMap.put(ColorAtActionScriptConditionData.MIN_BLUE, jstr(this.getColorRangeInterface().getMinBlue()))
        hashMap.put(ColorAtActionScriptConditionData.MAX_BLUE, jstr(this.getColorRangeInterface().getMaxBlue()))
        this.logUtilOfColorAtActionScriptCondition.putF(jstr("HashMap: ") & jstr(hashMap.toString()), this, "toHashMap()")
        return hashMap

method toXmlNode*(this: ColorAtActionScriptCondition, document: Document): Node {.discardable.} =
        var node: Node = procCall(BasicProfileActionScriptCondition(this).toXmlNode(document))
        node.appendChild(ModDomHelper.createNodeWithValueNodes(document, ColorAtActionScriptConditionData.NAME, this.toHashMap()))
        return node

method shouldProcess*(this: ColorAtActionScriptCondition, frame: int64): bool {.discardable.} =
        var capturedBufferedImageCacheable: BufferedImageFrameCacheable = BufferedImageFrameCacheable(JObject((AutomaticCacheInterface(JObject(CapturedBufferedImagesCacheSingleton.getInstance()))).get(jValueOfLong(frame))))
        var bufferedImage: BufferedImage = capturedBufferedImageCacheable.getBufferedImage()
        var automaticCacheInterface: AutomaticCacheInterface = ColorCacheFactory.getInstance()
        var colorInteger: int32 = jUnboxInteger(jValueOfInt(bufferedImage.getRGB(this.getPoint().x, this.getPoint().y)))
        var colorCacheable: ColorCacheable = ColorCacheable(JObject(automaticCacheInterface.get(colorInteger)))
        var color: Color = colorCacheable.getColor()
        if this.colorRangeInterface.isInRange(color):
            return procCall(BasicProfileActionScriptCondition(this).shouldProcess(frame))
        return false

method log*(this: ColorAtActionScriptCondition) =
        let message: string = newStringMaker().append("getPoint(): ").append(this.getPoint().toString()).append(CommonSeps.getInstance().NEW_LINE).append(this.getColorRangeInterface().toString()).toString()
        this.logUtilOfColorAtActionScriptCondition.putF(message, this, "log")

method getColorRangeInterface*(this: ColorAtActionScriptCondition): ColorRangeInterface {.discardable.} =
        return this.colorRangeInterface

method setColorRangeInterface*(this: ColorAtActionScriptCondition, colorRangeInterface: ColorRangeInterface) =
        this.colorRangeInterface = colorRangeInterface

when declared(newColorAtActionScriptConditionHook1):
    newColorAtActionScriptConditionHook1 = proc (node: Node): BasicProfileActionScriptCondition = newColorAtActionScriptCondition(node)

when declared(newColorAtActionScriptConditionHook0):
    newColorAtActionScriptConditionHook0 = proc (): BasicProfileActionScriptCondition = newColorAtActionScriptCondition()


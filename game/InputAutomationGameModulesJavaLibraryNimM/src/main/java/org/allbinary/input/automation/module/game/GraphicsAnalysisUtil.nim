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
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule

type
    GraphicsAnalysisUtil* = ref object of JObject

proc newGraphicsAnalysisUtil*(): GraphicsAnalysisUtil
proc initGraphicsAnalysisUtil*(this: GraphicsAnalysisUtil)
proc getNominator*(t: typedesc[GraphicsAnalysisUtil], bufferedImage: BufferedImage, min_x: int32, max_x: int32, y: int32): float64 {.discardable.}

var GraphicsAnalysisUtil_MAXValue: int32
var GraphicsAnalysisUtil_MAXSet = false
var GraphicsAnalysisUtil_MAXFailed = false
proc MAX*(t: typedesc[GraphicsAnalysisUtil]): int32 =
    if not GraphicsAnalysisUtil_MAXSet:
        GraphicsAnalysisUtil_MAXSet = true
        try:
            GraphicsAnalysisUtil_MAXValue = 122
        except JException:
            GraphicsAnalysisUtil_MAXFailed = true
            raise
    elif GraphicsAnalysisUtil_MAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GraphicsAnalysisUtil")
    GraphicsAnalysisUtil_MAXValue

import org/allbinary/graphics/color/ColorCacheFactory as ColorCacheFactoryModule
export ColorCacheFactoryModule
import org/allbinary/graphics/color/ColorCacheable as ColorCacheableModule
export ColorCacheableModule
import org/allbinary/logic/util/cache/AutomaticCacheInterface as AutomaticCacheInterfaceModule
export AutomaticCacheInterfaceModule
import org/allbinary/input/automation/module/game/Color as ColorModule
export ColorModule


proc initGraphicsAnalysisUtil*(this: GraphicsAnalysisUtil) =
        discard
        discard

proc newGraphicsAnalysisUtil*(): GraphicsAnalysisUtil =
    result = jnewNamed(GraphicsAnalysisUtil(), "org.allbinary.input.automation.module.game.GraphicsAnalysisUtil")
    initGraphicsAnalysisUtil(result)

proc getNominator*(t: typedesc[GraphicsAnalysisUtil], bufferedImage: BufferedImage, min_x: int32, max_x: int32, y: int32): float64 {.discardable.} =
        block:
            var index: int32 = max_x.intValue()
            while index > min_x.intValue():
                defer: index = index -% 1
                var colorInteger: int32 = jUnboxInteger(jValueOfInt(bufferedImage.getRGB(index, y.intValue())))
                var automaticCacheInterface: AutomaticCacheInterface = ColorCacheFactory.getInstance()
                var colorCacheable: ColorCacheable = ColorCacheable(JObject(automaticCacheInterface.get(colorInteger)))
                var color: Color = colorCacheable.getColor()
                if color.getRed() < GraphicsAnalysisUtil.MAX and color.getGreen() < GraphicsAnalysisUtil.MAX and color.getBlue() < GraphicsAnalysisUtil.MAX:
                    discard
                else:
                    return index -% min_x.intValue()
        return 0.0

when defined(jStaticCheck):
    proc jStaticCheckGraphicsAnalysisUtil() {.used.} =
        discard GraphicsAnalysisUtil.getNominator(default(BufferedImage), default(int32), default(int32), default(int32))



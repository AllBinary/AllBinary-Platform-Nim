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
# package org.allbinary.media.image.comparison

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/media/image/cache/BufferedImageCacheable as BufferedImageCacheableModule
export BufferedImageCacheableModule
import org/allbinary/media/image/comparison/ImageComparisonResult as ImageComparisonResultModule
export ImageComparisonResultModule

type
    ChangedPixelsUtil* = ref object of JObject

proc newChangedPixelsUtil*(): ChangedPixelsUtil
proc initChangedPixelsUtil*(this: ChangedPixelsUtil)
proc generateBufferedImageChacheables*(t: typedesc[ChangedPixelsUtil], imageComparisonInfo: ImageComparisonResult): JArray[BufferedImageCacheable] {.discardable.}

var ChangedPixelsUtil_START_XValue: int32
var ChangedPixelsUtil_START_XSet = false
var ChangedPixelsUtil_START_XFailed = false
proc START_XPrivate*(t: typedesc[ChangedPixelsUtil]): int32 =
    if not ChangedPixelsUtil_START_XSet:
        ChangedPixelsUtil_START_XSet = true
        try:
            ChangedPixelsUtil_START_XValue = 0
        except JException:
            ChangedPixelsUtil_START_XFailed = true
            raise
    elif ChangedPixelsUtil_START_XFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ChangedPixelsUtil")
    ChangedPixelsUtil_START_XValue

var ChangedPixelsUtil_START_YValue: int32
var ChangedPixelsUtil_START_YSet = false
var ChangedPixelsUtil_START_YFailed = false
proc START_YPrivate*(t: typedesc[ChangedPixelsUtil]): int32 =
    if not ChangedPixelsUtil_START_YSet:
        ChangedPixelsUtil_START_YSet = true
        try:
            ChangedPixelsUtil_START_YValue = 0
        except JException:
            ChangedPixelsUtil_START_YFailed = true
            raise
    elif ChangedPixelsUtil_START_YFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ChangedPixelsUtil")
    ChangedPixelsUtil_START_YValue

var ChangedPixelsUtil_OFFSETValue: int32
var ChangedPixelsUtil_OFFSETSet = false
var ChangedPixelsUtil_OFFSETFailed = false
proc OFFSET*(t: typedesc[ChangedPixelsUtil]): int32 =
    if not ChangedPixelsUtil_OFFSETSet:
        ChangedPixelsUtil_OFFSETSet = true
        try:
            ChangedPixelsUtil_OFFSETValue = 0
        except JException:
            ChangedPixelsUtil_OFFSETFailed = true
            raise
    elif ChangedPixelsUtil_OFFSETFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ChangedPixelsUtil")
    ChangedPixelsUtil_OFFSETValue

var ChangedPixelsUtil_SCAN_SIZEValue: int32
var ChangedPixelsUtil_SCAN_SIZESet = false
var ChangedPixelsUtil_SCAN_SIZEFailed = false
proc SCAN_SIZEPrivate*(t: typedesc[ChangedPixelsUtil]): int32 =
    if not ChangedPixelsUtil_SCAN_SIZESet:
        ChangedPixelsUtil_SCAN_SIZESet = true
        try:
            ChangedPixelsUtil_SCAN_SIZEValue = 0
        except JException:
            ChangedPixelsUtil_SCAN_SIZEFailed = true
            raise
    elif ChangedPixelsUtil_SCAN_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ChangedPixelsUtil")
    ChangedPixelsUtil_SCAN_SIZEValue

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/util/cache/PoolInterface as PoolInterfaceModule
export PoolInterfaceModule
import org/allbinary/media/image/cache/BufferedImageInfo as BufferedImageInfoModule
export BufferedImageInfoModule
import org/allbinary/media/image/cache/BufferedImageInfoFactory as BufferedImageInfoFactoryModule
export BufferedImageInfoFactoryModule
import org/allbinary/media/image/cache/BufferedImagePoolSingleton as BufferedImagePoolSingletonModule
export BufferedImagePoolSingletonModule
import org/allbinary/media/image/comparison/pixel/PixelDelta as PixelDeltaModule
export PixelDeltaModule

var ChangedPixelsUtil_CLEAR_INT_ARRAYValue: JArray[int32]
var ChangedPixelsUtil_CLEAR_INT_ARRAYSet = false
var ChangedPixelsUtil_CLEAR_INT_ARRAYFailed = false
proc CLEAR_INT_ARRAYPrivate*(t: typedesc[ChangedPixelsUtil]): JArray[int32] =
    if not ChangedPixelsUtil_CLEAR_INT_ARRAYSet:
        ChangedPixelsUtil_CLEAR_INT_ARRAYSet = true
        try:
            ChangedPixelsUtil_CLEAR_INT_ARRAYValue = newJArray[int32](1800 * 1600, default(int32))
        except JException:
            ChangedPixelsUtil_CLEAR_INT_ARRAYFailed = true
            raise
    elif ChangedPixelsUtil_CLEAR_INT_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ChangedPixelsUtil")
    ChangedPixelsUtil_CLEAR_INT_ARRAYValue


proc initChangedPixelsUtil*(this: ChangedPixelsUtil) =
        discard
        discard

proc newChangedPixelsUtil*(): ChangedPixelsUtil =
    result = jnewNamed(ChangedPixelsUtil(), "org.allbinary.media.image.comparison.ChangedPixelsUtil")
    initChangedPixelsUtil(result)

proc generateBufferedImageChacheables*(t: typedesc[ChangedPixelsUtil], imageComparisonInfo: ImageComparisonResult): JArray[BufferedImageCacheable] {.discardable.} =
        var bufferedImageCacheables: JArray[BufferedImageCacheable] = nil
        var originalBufferedImage: BufferedImage = imageComparisonInfo.getBufferedImages()[0]
        bufferedImageCacheables = newJArray[BufferedImageCacheable](2, default(BufferedImageCacheable))
        var bufferedImageInfo: BufferedImageInfo = BufferedImageInfoFactory.getInstance(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage.getType())
        var poolInterface: PoolInterface = BufferedImagePoolSingleton.getInstance()
        block:
            var index: int32 = 0
            while index < bufferedImageCacheables.length:
                defer: index = index +% 1
                var bufferedImageCacheable: BufferedImageCacheable = BufferedImageCacheable(JObject(poolInterface.remove(bufferedImageInfo)))
                bufferedImageCacheables[index] = bufferedImageCacheable
                bufferedImageCacheables[index].getBufferedImage().setRGB(ChangedPixelsUtil.START_XPrivate, ChangedPixelsUtil.START_YPrivate, bufferedImageInfo.getWidth(), bufferedImageInfo.getHeight(), ChangedPixelsUtil.CLEAR_INT_ARRAYPrivate, ChangedPixelsUtil.OFFSET, ChangedPixelsUtil.SCAN_SIZEPrivate)
        let vector: BasicArrayList = imageComparisonInfo.getNonMatchingPixelVector()
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var pixelDelta: PixelDelta = PixelDelta(JObject(vector.get(index)))
                if (jIsNil(pixelDelta.getColorDelta())):
                    echo jstr("ColorDelta")
                    System.exit(0)
                bufferedImageCacheables[0].getBufferedImage().setRGB(pixelDelta.getPoint().getX(), pixelDelta.getPoint().getY(), pixelDelta.getColorDelta().getRgb1())
                bufferedImageCacheables[1].getBufferedImage().setRGB(pixelDelta.getPoint().getX(), pixelDelta.getPoint().getY(), pixelDelta.getColorDelta().getRgb2())
        return bufferedImageCacheables

when defined(jStaticCheck):
    proc jStaticCheckChangedPixelsUtil() {.used.} =
        discard ChangedPixelsUtil.generateBufferedImageChacheables(default(ImageComparisonResult))
        discard ChangedPixelsUtil.CLEAR_INT_ARRAYPrivate


when defined(jClinits):
    proc jclinitChangedPixelsUtil*() =
        discard ChangedPixelsUtil.CLEAR_INT_ARRAYPrivate



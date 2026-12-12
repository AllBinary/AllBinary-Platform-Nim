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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Long as LongModule
export LongModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/media/image/comparison/ImageComparatorConstraintsInterface as ImageComparatorConstraintsInterfaceModule
export ImageComparatorConstraintsInterfaceModule
import org/allbinary/media/image/comparison/ImageComparisonResult as ImageComparisonResultModule
export ImageComparisonResultModule

type
    ImageComparator* = ref object of JObject
        imageComparatorConstraintsInterface*: ImageComparatorConstraintsInterface

proc newImageComparator*(imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface): ImageComparator
proc initImageComparator*(this: ImageComparator, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface)
method process*(this: ImageComparator, imageComparisonInfo: ImageComparisonResult, point: GPoint) {.base.}
method compare*(this: ImageComparator, bufferedImage1: BufferedImage, bufferedImage2: BufferedImage, frameOne: int64, frameTwo: int64, tolerance: int32): ImageComparisonResult {.base, discardable.}
method compare*(this: ImageComparator, bufferedImage1: BufferedImage, bufferedImage2: BufferedImage, frameOne: int64, frameTwo: int64, tolerance: int32, name: string): ImageComparisonResult {.base, discardable.}

import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/graphics/color/ColorCacheFactory as ColorCacheFactoryModule
export ColorCacheFactoryModule
import org/allbinary/graphics/color/ColorCacheable as ColorCacheableModule
export ColorCacheableModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/util/cache/AutomaticCacheInterface as AutomaticCacheInterfaceModule
export AutomaticCacheInterfaceModule
import org/allbinary/media/image/comparison/pixel/PixelDeltaFactory as PixelDeltaFactoryModule
export PixelDeltaFactoryModule
import org/allbinary/media/image/comparison/Color as ColorModule
export ColorModule


# Java field initializers run after the base initializer
proc initFieldsImageComparator(this: ImageComparator) =
    
    discard

proc initImageComparator*(this: ImageComparator, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface) =
        this.initFieldsImageComparator()
        this.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface

proc newImageComparator*(imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface): ImageComparator =
    result = jnewNamed(ImageComparator(), "org.allbinary.media.image.comparison.ImageComparator")
    initImageComparator(result, imageComparatorConstraintsInterface)

method process*(this: ImageComparator, imageComparisonInfo: ImageComparisonResult, point: GPoint) {.base.} =
        let isCollsionWithAvoidRectangles: bool = this.imageComparatorConstraintsInterface.isCollisionWithAvoidRectangles(point)
        if (not isCollsionWithAvoidRectangles):
            let rgb1: int32 = imageComparisonInfo.getBufferedImages()[0].getRGB(point.getX(), point.getY())
            let rgb2: int32 = imageComparisonInfo.getBufferedImages()[1].getRGB(point.getX(), point.getY())
            let automaticCacheInterface: AutomaticCacheInterface = ColorCacheFactory.getInstance()
            let colorInteger: int32 = jUnboxInteger(jValueOfInt(rgb1))
            let colorCacheable: ColorCacheable = ColorCacheable(JObject(automaticCacheInterface.get(colorInteger)))
            let color: Color = colorCacheable.getColor()
            let colorInteger2: int32 = jUnboxInteger(jValueOfInt(rgb2))
            let colorCacheable2: ColorCacheable = ColorCacheable(JObject(automaticCacheInterface.get(colorInteger)))
            let color2: Color = colorCacheable.getColor()
            if this.imageComparatorConstraintsInterface.isColorAllowed(0, point, color) or this.imageComparatorConstraintsInterface.isColorAllowed(1, point, color2):
                if abs(rgb1 -% rgb2) <= imageComparisonInfo.getTolerance():
                    imageComparisonInfo.pixelsThatMatch = imageComparisonInfo.pixelsThatMatch +% 1
                    discard
                else:
                    imageComparisonInfo.add(PixelDeltaFactory.getInstance(point.getX(), point.getY(), rgb1, rgb2))
        else:
            imageComparisonInfo.pixelsIgnored = imageComparisonInfo.pixelsIgnored +% 1

method compare*(this: ImageComparator, bufferedImage1: BufferedImage, bufferedImage2: BufferedImage, frameOne: int64, frameTwo: int64, tolerance: int32): ImageComparisonResult {.base, discardable.} =
        return this.compare(bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, StringUtil.getInstance().EMPTY_STRING)

method compare*(this: ImageComparator, bufferedImage1: BufferedImage, bufferedImage2: BufferedImage, frameOne: int64, frameTwo: int64, tolerance: int32, name: string): ImageComparisonResult {.base, discardable.} =
        if (jIsNil(bufferedImage1)) or (jIsNil(bufferedImage2)):
            raise newJException("Exception", "Input images must not be null.")
        let imageComparisonInfo: ImageComparisonResult = newImageComparisonResult(name, bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance)
        block:
            var indexY: int32 = 0
            while indexY < imageComparisonInfo.imageHeight:
                defer: indexY = indexY +% 1
                block:
                    var indexX: int32 = 0
                    while indexX < imageComparisonInfo.imageWidth:
                        defer: indexX = indexX +% 1
                        this.process(imageComparisonInfo, PointFactory.getInstance().createXY(indexX, indexY))
                        if imageComparisonInfo.getNonMatchingPixelVector().size() > this.imageComparatorConstraintsInterface.getMaxNonMatchingPixelDeltas():
                            break
        return imageComparisonInfo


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
import java/lang/Long as LongModule
export LongModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/io/ImageIOInterface as ImageIOInterfaceModule
export ImageIOInterfaceModule
import org/allbinary/media/image/comparison/motion/MotionRectangles as MotionRectanglesModule
export MotionRectanglesModule

type
    MotionRectanglesImageInputOutput* = ref object of ImageIOInterface
        logUtil*: LogUtil
        NUMBER_OF_IMAGES*: int32

proc newMotionRectanglesImageInputOutput*(): MotionRectanglesImageInputOutput
proc initMotionRectanglesImageInputOutput*(this: MotionRectanglesImageInputOutput)
method save*(this: MotionRectanglesImageInputOutput, frame: int64)
method save*(this: MotionRectanglesImageInputOutput, motionRectangles: MotionRectangles, frame: int64) {.base.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/automation/ImageOutputData as ImageOutputDataModule
export ImageOutputDataModule
import org/allbinary/logic/java/number/LongUtil as LongUtilModule
export LongUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/util/cache/AutomaticCacheInterface as AutomaticCacheInterfaceModule
export AutomaticCacheInterfaceModule
import org/allbinary/logic/util/cache/PoolInterface as PoolInterfaceModule
export PoolInterfaceModule
import org/allbinary/logic/visual/media/MediaDataFactory as MediaDataFactoryModule
export MediaDataFactoryModule
import org/allbinary/media/image/ImagePersistanceUtil as ImagePersistanceUtilModule
export ImagePersistanceUtilModule
import org/allbinary/media/image/cache/BufferedImageCacheable as BufferedImageCacheableModule
export BufferedImageCacheableModule
import org/allbinary/media/image/cache/BufferedImageInfo as BufferedImageInfoModule
export BufferedImageInfoModule
import org/allbinary/media/image/cache/BufferedImageInfoFactory as BufferedImageInfoFactoryModule
export BufferedImageInfoFactoryModule
import org/allbinary/media/image/cache/BufferedImagePoolSingleton as BufferedImagePoolSingletonModule
export BufferedImagePoolSingletonModule
import org/allbinary/media/image/comparison/ImageComparisonResult as ImageComparisonResultModule
export ImageComparisonResultModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/image/comparison/motion/AllMotionRectanglesResultsCacheSingleton as AllMotionRectanglesResultsCacheSingletonModule
export AllMotionRectanglesResultsCacheSingletonModule
import org/allbinary/media/image/comparison/motion/MotionRectanglesResultsFrameCacheable as MotionRectanglesResultsFrameCacheableModule
export MotionRectanglesResultsFrameCacheableModule
import org/allbinary/media/image/comparison/motion/ConsolidatedMotionRectanglesResultsCacheSingleton as ConsolidatedMotionRectanglesResultsCacheSingletonModule
export ConsolidatedMotionRectanglesResultsCacheSingletonModule
import org/allbinary/media/image/comparison/motion/ConstrainedMotionRectanglesResultsCacheSingleton as ConstrainedMotionRectanglesResultsCacheSingletonModule
export ConstrainedMotionRectanglesResultsCacheSingletonModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/media/image/comparison/motion/MotionRectangle as MotionRectangleModule
export MotionRectangleModule
import org/allbinary/media/image/comparison/motion/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/media/image/comparison/motion/Color as ColorModule
export ColorModule


# Java field initializers run after the base initializer
proc initFieldsMotionRectanglesImageInputOutput(this: MotionRectanglesImageInputOutput) =
    this.logUtil = LogUtil.getInstance()
    this.NUMBER_OF_IMAGES = 1
    discard

proc initMotionRectanglesImageInputOutput*(this: MotionRectanglesImageInputOutput) =
        this.initFieldsMotionRectanglesImageInputOutput()
        discard

proc newMotionRectanglesImageInputOutput*(): MotionRectanglesImageInputOutput =
    result = jnewNamed(MotionRectanglesImageInputOutput(), "org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput")
    initMotionRectanglesImageInputOutput(result)

method save*(this: MotionRectanglesImageInputOutput, frame: int64) =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        var motionRectanglesResultsFrameCacheable: MotionRectanglesResultsFrameCacheable = MotionRectanglesResultsFrameCacheable(JObject((AutomaticCacheInterface(JObject(AllMotionRectanglesResultsCacheSingleton.getInstance()))).get(frame)))
        if (not jIsNil(motionRectanglesResultsFrameCacheable)):
            var motionRectangles: MotionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles()
            this.save(motionRectangles, frame)
            motionRectanglesResultsFrameCacheable = MotionRectanglesResultsFrameCacheable(JObject((AutomaticCacheInterface(JObject(ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance()))).get(frame)))
            motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles()
            this.save(motionRectangles, frame)
            motionRectanglesResultsFrameCacheable = MotionRectanglesResultsFrameCacheable(JObject((AutomaticCacheInterface(JObject(ConstrainedMotionRectanglesResultsCacheSingleton.getInstance()))).get(frame)))
            motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles()
            this.save(motionRectangles, frame)
            discard
        else:
            this.logUtil.putF(jstr("No Motion Rectangle Results for Frame: ") & jstr(frame), this, commonStrings.SAVE)

method save*(this: MotionRectanglesImageInputOutput, motionRectangles: MotionRectangles, frame: int64) {.base.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let filePathStringBuffer: StringMaker = newStringMaker()
        filePathStringBuffer.append(ImageOutputData.SAVE_PATH)
        filePathStringBuffer.append(LongUtil.fillIn(frame.toString()))
        filePathStringBuffer.append("_")
        filePathStringBuffer.append(motionRectangles.getName())
        var filePathStringBuffer1: StringMaker = newStringMaker()
        filePathStringBuffer1.append(filePathStringBuffer.toString())
        filePathStringBuffer1.append("_1")
        filePathStringBuffer1.append(MediaDataFactory.getInstance().JPG.getExtension())
        var filePathStringBuffer2: StringMaker = newStringMaker()
        filePathStringBuffer2.append(filePathStringBuffer.toString())
        filePathStringBuffer2.append("_2")
        filePathStringBuffer2.append(MediaDataFactory.getInstance().JPG.getExtension())
        var filePathStringBuffer3: StringMaker = newStringMaker()
        filePathStringBuffer3.append(filePathStringBuffer.toString())
        filePathStringBuffer3.append(MediaDataFactory.getInstance().JPG.getExtension())
        this.logUtil.putF(jstr("Motion Image File Path 1: ") & jstr(filePathStringBuffer1.toString()), this, commonStrings.SAVE)
        this.logUtil.putF(jstr("Motion Image File Path 2: ") & jstr(filePathStringBuffer2.toString()), this, commonStrings.SAVE)
        this.logUtil.putF(jstr("Motion Image File Path 2: ") & jstr(filePathStringBuffer3.toString()), this, commonStrings.SAVE)
        var bufferedImageCacheables: JArray[BufferedImageCacheable] = newJArray[BufferedImageCacheable](this.NUMBER_OF_IMAGES, default(BufferedImageCacheable))
        var imageComparisonInfo: ImageComparisonResult = motionRectangles.getImageComparisonResult()
        var originalBufferedImage: BufferedImage = imageComparisonInfo.getBufferedImages()[0]
        var bufferedImageInfo: BufferedImageInfo = BufferedImageInfoFactory.getInstance(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage.getType())
        var poolInterface: PoolInterface = BufferedImagePoolSingleton.getInstance()
        block:
            var index: int32 = 0
            while index < this.NUMBER_OF_IMAGES:
                defer: index = index +% 1
                bufferedImageCacheables[index] = BufferedImageCacheable(JObject(poolInterface.remove(bufferedImageInfo)))
        bufferedImageCacheables[0].getBufferedImage().setData(imageComparisonInfo.getBufferedImages()[1].getData())
        if this.NUMBER_OF_IMAGES > 1:
            bufferedImageCacheables[1].getBufferedImage().setData(imageComparisonInfo.getBufferedImages()[1].getData())
        var bufferedImageGraphicsArray: JArray[Graphics] = nil
        bufferedImageGraphicsArray = newJArray[Graphics](this.NUMBER_OF_IMAGES, default(Graphics))
        block:
            var index: int32 = 0
            while index < this.NUMBER_OF_IMAGES:
                defer: index = index +% 1
                bufferedImageGraphicsArray[index] = bufferedImageCacheables[index].getBufferedImage().getGraphics()
        let rectangelList: BasicArrayList = motionRectangles.getVector()
        let size: int32 = rectangelList.size()
        block:
            var index2: int32 = 0
            while index2 < size:
                defer: index2 = index2 +% 1
                var motionRectangle: MotionRectangle = MotionRectangle(JObject(rectangelList.get(index2)))
                var rectangle: Rectangle = motionRectangle.getRectangle()
                block:
                    var index: int32 = 0
                    while index < this.NUMBER_OF_IMAGES:
                        defer: index = index +% 1
                        bufferedImageGraphicsArray[index].setColor(Color.ORANGE)
                        bufferedImageGraphicsArray[index].drawRect(rectangle.x, rectangle.y, rectangle.width, rectangle.height)
        let imagePersistanceUtil: ImagePersistanceUtil = ImagePersistanceUtil.getInstance()
        if this.NUMBER_OF_IMAGES > 1:
            imagePersistanceUtil.saveWithImageIO(filePathStringBuffer1.toString(), bufferedImageCacheables[1].getBufferedImage())
        imagePersistanceUtil.saveWithImageIO(filePathStringBuffer2.toString(), bufferedImageCacheables[0].getBufferedImage())
        if this.NUMBER_OF_IMAGES > 2:
            imagePersistanceUtil.saveWithImageIO(filePathStringBuffer3.toString(), bufferedImageCacheables[2].getBufferedImage())


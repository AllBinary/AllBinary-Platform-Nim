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
import java/lang/Long as LongModule
export LongModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/io/ImageIOInterface as ImageIOInterfaceModule
export ImageIOInterfaceModule
import org/allbinary/media/image/comparison/ImageComparisonResult as ImageComparisonResultModule
export ImageComparisonResultModule

type
    ComparisonImageInputOutput* = ref object of ImageIOInterface
        logUtil*: LogUtil

proc newComparisonImageInputOutput*(): ComparisonImageInputOutput
proc initComparisonImageInputOutput*(this: ComparisonImageInputOutput)
method save*(this: ComparisonImageInputOutput, frame: int64)
method save*(this: ComparisonImageInputOutput, imageComparisonResult: ImageComparisonResult, frame: int64) {.base.}

var ComparisonImageInputOutput_ROOT_NAMEValue: string
var ComparisonImageInputOutput_ROOT_NAMESet = false
var ComparisonImageInputOutput_ROOT_NAMEFailed = false
proc ROOT_NAMEPrivate*(t: typedesc[ComparisonImageInputOutput]): string =
    if not ComparisonImageInputOutput_ROOT_NAMESet:
        ComparisonImageInputOutput_ROOT_NAMESet = true
        try:
            ComparisonImageInputOutput_ROOT_NAMEValue = "_Changed_"
        except JException:
            ComparisonImageInputOutput_ROOT_NAMEFailed = true
            raise
    elif ComparisonImageInputOutput_ROOT_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ComparisonImageInputOutput")
    ComparisonImageInputOutput_ROOT_NAMEValue

import org/allbinary/input/automation/ImageOutputData as ImageOutputDataModule
export ImageOutputDataModule
import org/allbinary/logic/java/number/LongUtil as LongUtilModule
export LongUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/util/cache/AutomaticCacheInterface as AutomaticCacheInterfaceModule
export AutomaticCacheInterfaceModule
import org/allbinary/logic/visual/media/MediaDataFactory as MediaDataFactoryModule
export MediaDataFactoryModule
import org/allbinary/media/image/ImagePersistanceUtil as ImagePersistanceUtilModule
export ImagePersistanceUtilModule
import org/allbinary/media/image/cache/BufferedImageCacheable as BufferedImageCacheableModule
export BufferedImageCacheableModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/image/comparison/ImageComparisonResultCacheSingleton as ImageComparisonResultCacheSingletonModule
export ImageComparisonResultCacheSingletonModule
import org/allbinary/media/image/comparison/ImageComparisonResultFrameCacheable as ImageComparisonResultFrameCacheableModule
export ImageComparisonResultFrameCacheableModule
import org/allbinary/media/image/comparison/ChangedPixelsUtil as ChangedPixelsUtilModule
export ChangedPixelsUtilModule


# Java field initializers run after the base initializer
proc initFieldsComparisonImageInputOutput(this: ComparisonImageInputOutput) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initComparisonImageInputOutput*(this: ComparisonImageInputOutput) =
        this.initFieldsComparisonImageInputOutput()
        discard

proc newComparisonImageInputOutput*(): ComparisonImageInputOutput =
    result = jnewNamed(ComparisonImageInputOutput(), "org.allbinary.media.image.comparison.ComparisonImageInputOutput")
    initComparisonImageInputOutput(result)

method save*(this: ComparisonImageInputOutput, frame: int64) =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        if frame > 0:
            let imageComparisonResultFrameCacheable: ImageComparisonResultFrameCacheable = ImageComparisonResultFrameCacheable(JObject((AutomaticCacheInterface(JObject(ImageComparisonResultCacheSingleton.getInstance()))).get(frame)))
            if (not jIsNil(imageComparisonResultFrameCacheable)):
                let imageComparisonResult: ImageComparisonResult = imageComparisonResultFrameCacheable.getImageComparisonResult()
                this.save(imageComparisonResult, imageComparisonResultFrameCacheable.getFrame())
                discard
            else:
                this.logUtil.putF(jstr("Comparison Results Not Available for Output: ") & jstr(frame), this, commonStrings.SAVE)
        else:
            this.logUtil.putF(jstr("No Comparison Results: for first frame: ") & jstr(frame), this, commonStrings.SAVE)

method save*(this: ComparisonImageInputOutput, imageComparisonResult: ImageComparisonResult, frame: int64) {.base.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let filePathStringBuffer: StringMaker = newStringMaker()
        filePathStringBuffer.append(ImageOutputData.SAVE_PATH)
        filePathStringBuffer.append(LongUtil.fillIn(frame.toString()))
        filePathStringBuffer.append(ComparisonImageInputOutput.ROOT_NAMEPrivate)
        let filePathStringBuffer1: StringMaker = newStringMaker()
        filePathStringBuffer1.append(filePathStringBuffer.toString())
        filePathStringBuffer1.append("_1")
        filePathStringBuffer1.append(MediaDataFactory.getInstance().JPG.getExtension())
        var filePath1: string = filePathStringBuffer1.toString()
        let filePathStringBuffer2: StringMaker = newStringMaker()
        filePathStringBuffer2.append(filePathStringBuffer.toString())
        filePathStringBuffer2.append("_2")
        filePathStringBuffer2.append(MediaDataFactory.getInstance().JPG.getExtension())
        var filePath2: string = filePathStringBuffer2.toString()
        let bufferedImageCacheables: JArray[BufferedImageCacheable] = ChangedPixelsUtil.generateBufferedImageChacheables(imageComparisonResult)
        this.logUtil.putF(jstr("Comparison Image File Path 1: ") & jstr(filePath1), this, commonStrings.SAVE)
        this.logUtil.putF(jstr("Comparison Image File Path 2: ") & jstr(filePath2), this, commonStrings.SAVE)
        let bufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](2, default(BufferedImage))
        bufferedImageArray[0] = bufferedImageCacheables[0].getBufferedImage()
        bufferedImageArray[1] = bufferedImageCacheables[1].getBufferedImage()
        let imagePersistanceUtil: ImagePersistanceUtil = ImagePersistanceUtil.getInstance()
        imagePersistanceUtil.saveWithImageIO(filePath1, bufferedImageArray[0])
        imagePersistanceUtil.saveWithImageIO(filePath2, bufferedImageArray[1])


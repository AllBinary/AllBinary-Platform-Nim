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
# package org.allbinary.input.media.image.capture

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

type
    CapturedImageInputOutput* = ref object of ImageIOInterface
        logUtil*: LogUtil

proc newCapturedImageInputOutput*(): CapturedImageInputOutput
method save*(this: CapturedImageInputOutput, frame: int64)
method save*(this: CapturedImageInputOutput, bufferedImage: BufferedImage, frame: int64) {.base.}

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
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule
import org/allbinary/media/image/cache/BufferedImageFrameCacheable as BufferedImageFrameCacheableModule
export BufferedImageFrameCacheableModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/input/media/image/capture/CapturedBufferedImagesCacheSingleton as CapturedBufferedImagesCacheSingletonModule
export CapturedBufferedImagesCacheSingletonModule


# Java field initializers run after the base initializer
proc initFieldsCapturedImageInputOutput(this: CapturedImageInputOutput) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initCapturedImageInputOutput*(this: CapturedImageInputOutput) =
    this.initFieldsCapturedImageInputOutput()

proc newCapturedImageInputOutput*(): CapturedImageInputOutput =
    result = jnewNamed(CapturedImageInputOutput(), "org.allbinary.input.media.image.capture.CapturedImageInputOutput")
    initCapturedImageInputOutput(result)

method save*(this: CapturedImageInputOutput, frame: int64) =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let capturedBufferedImageCacheable: BufferedImageFrameCacheable = (BufferedImageFrameCacheable(JObject((AutomaticCacheInterface(JObject(CapturedBufferedImagesCacheSingleton.getInstance()))).get(frame))))
        this.logUtil.putF((jstr("Saving: ") & jstr(capturedBufferedImageCacheable.toString())), this, commonStrings.SAVE)
        this.save(capturedBufferedImageCacheable.getBufferedImage(), frame)

method save*(this: CapturedImageInputOutput, bufferedImage: BufferedImage, frame: int64) {.base.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let imageUtil: ImageUtil = ImageUtil.getInstance()
        let filePathStringBuffer: StringMaker = newStringMaker()
        filePathStringBuffer.append(ImageOutputData.SAVE_PATH)
        filePathStringBuffer.append(LongUtil.fillIn(frame.toString()))
        filePathStringBuffer.append(MediaDataFactory.getInstance().JPG.getExtension())
        var filePath: string = filePathStringBuffer.toString()
        this.logUtil.putF((jstr(jstr("Image File Path: ") & jstr(filePath)) & jstr(imageUtil.toString(bufferedImage))), this, commonStrings.SAVE)
        let imagePersistanceUtil: ImagePersistanceUtil = ImagePersistanceUtil.getInstance()
        imagePersistanceUtil.saveWithImageIO(filePath, bufferedImage)


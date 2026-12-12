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
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule
import org/allbinary/media/image/GraphicsConfiguration as GraphicsConfigurationModule
export GraphicsConfigurationModule
import org/allbinary/media/image/ImageUnifierProperties as ImageUnifierPropertiesModule
export ImageUnifierPropertiesModule

type
    ImageUnifierUtil* = ref object of JObject
        logUtil*: LogUtil
        imageUtil*: ImageUtil

proc newImageUnifierUtil*(): ImageUnifierUtil
proc initImageUnifierUtil*(this: ImageUnifierUtil)
proc getInstance*(t: typedesc[ImageUnifierUtil]): ImageUnifierUtil {.discardable.}
method getDefaultConfiguration*(this: ImageUnifierUtil): GraphicsConfiguration {.base, discardable.}
method getImage*(this: ImageUnifierUtil, bufferedImageArray: JArray[BufferedImage], imageUnifierProperties: ImageUnifierProperties): BufferedImage {.base, discardable.}

import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/media/image/GraphicsEnvironment as GraphicsEnvironmentModule
export GraphicsEnvironmentModule
import org/allbinary/media/image/GraphicsDevice as GraphicsDeviceModule
export GraphicsDeviceModule
import org/allbinary/media/image/Graphics2D as Graphics2DModule
export Graphics2DModule

var ImageUnifierUtil_instanceValue: ImageUnifierUtil
var ImageUnifierUtil_instanceSet = false
var ImageUnifierUtil_instanceFailed = false
proc instance*(t: typedesc[ImageUnifierUtil]): ImageUnifierUtil =
    if not ImageUnifierUtil_instanceSet:
        ImageUnifierUtil_instanceSet = true
        try:
            ImageUnifierUtil_instanceValue = newImageUnifierUtil()
        except JException:
            ImageUnifierUtil_instanceFailed = true
            raise
    elif ImageUnifierUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageUnifierUtil")
    ImageUnifierUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageUnifierUtil(this: ImageUnifierUtil) =
    this.logUtil = LogUtil.getInstance()
    this.imageUtil = ImageUtil.getInstance()
    discard

proc getInstance*(t: typedesc[ImageUnifierUtil]): ImageUnifierUtil {.discardable.} =
        return ImageUnifierUtil.instance

proc initImageUnifierUtil*(this: ImageUnifierUtil) =
        this.initFieldsImageUnifierUtil()
        discard

proc newImageUnifierUtil*(): ImageUnifierUtil =
    result = jnewNamed(ImageUnifierUtil(), "org.allbinary.media.image.ImageUnifierUtil")
    initImageUnifierUtil(result)

method getDefaultConfiguration*(this: ImageUnifierUtil): GraphicsConfiguration {.base, discardable.} =
        var ge: GraphicsEnvironment = GraphicsEnvironment.getLocalGraphicsEnvironment()
        var gd: GraphicsDevice = ge.getDefaultScreenDevice()
        return gd.getDefaultConfiguration()

method getImage*(this: ImageUnifierUtil, bufferedImageArray: JArray[BufferedImage], imageUnifierProperties: ImageUnifierProperties): BufferedImage {.base, discardable.} =
        var newBufferedImage: BufferedImage = this.imageUtil.create(imageUnifierProperties.getWidth(), imageUnifierProperties.getHeight())
        let commonLabels: CommonLabels = CommonLabels.getInstance()
        this.logUtil.putF(jstr(jstr(jstr(jstr("Setting Image - ") & jstr(commonLabels.WIDTH_LABEL)) & jstr(newBufferedImage.getWidth())) & jstr(commonLabels.HEIGHT_LABEL)) & jstr(newBufferedImage.getHeight()), this, "getImage")
        var g: Graphics2D = newBufferedImage.createGraphics()
        var columnIndex: int32 = 0
        var rowIndex: int32 = 0
        block:
            var index: int32 = 0
            while index < bufferedImageArray.length:
                defer: index = index +% 1
                var x: int32 = imageUnifierProperties.getImageUnifierCell().getWidth().intValue() *% jPostIncrement(columnIndex)
                var y: int32 = imageUnifierProperties.getImageUnifierCell().getHeight().intValue() *% rowIndex
                this.logUtil.putF(jstr(jstr(jstr(jstr(jstr("Adding Image: ") & jstr(index)) & jstr(" x: ")) & jstr(x)) & jstr(" y: ")) & jstr(y), this, "getImage")
                g.drawImage(bufferedImageArray[index], x, y, imageUnifierProperties.getImageUnifierCell().getWidth().intValue(), imageUnifierProperties.getImageUnifierCell().getHeight().intValue(), nil)
                var totalColumnsMinusOne: int32 = (imageUnifierProperties.getColumns().intValue() -% 1)
                if columnIndex > totalColumnsMinusOne:
                    rowIndex = rowIndex +% 1
                    columnIndex = 0
        g.dispose()
        return newBufferedImage

when defined(jStaticCheck):
    proc jStaticCheckImageUnifierUtil() {.used.} =
        discard ImageUnifierUtil.getInstance()
        discard ImageUnifierUtil.instance


when defined(jClinits):
    proc jclinitImageUnifierUtil*() =
        discard ImageUnifierUtil.instance



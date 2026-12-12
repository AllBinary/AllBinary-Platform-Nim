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

type
    ImagesRatioUtil* = ref object of JObject
        logUtil*: LogUtil
        imageUtil*: ImageUtil

proc newImagesRatioUtil*(): ImagesRatioUtil
proc initImagesRatioUtil*(this: ImagesRatioUtil)
proc getInstance*(t: typedesc[ImagesRatioUtil]): ImagesRatioUtil {.discardable.}
method isEqual*(this: ImagesRatioUtil, bufferedImageArray: JArray[BufferedImage], totalImages: int32): bool {.base, discardable.}
method getAverage*(this: ImagesRatioUtil, bufferedImageArray: JArray[BufferedImage], totalImages: int32): float64 {.base, discardable.}
method fudge*(this: ImagesRatioUtil, bufferedImage: BufferedImage, ratio: float64): BufferedImage {.base, discardable.}
method fudge*(this: ImagesRatioUtil, bufferedImageArray: JArray[BufferedImage], totalImages: int32, ratio: float64): JArray[BufferedImage] {.base, discardable.}

import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/media/image/Point as PointModule
export PointModule
import org/allbinary/media/image/Graphics2D as Graphics2DModule
export Graphics2DModule

var ImagesRatioUtil_instanceValue: ImagesRatioUtil
var ImagesRatioUtil_instanceSet = false
var ImagesRatioUtil_instanceFailed = false
proc instance*(t: typedesc[ImagesRatioUtil]): ImagesRatioUtil =
    if not ImagesRatioUtil_instanceSet:
        ImagesRatioUtil_instanceSet = true
        try:
            ImagesRatioUtil_instanceValue = newImagesRatioUtil()
        except JException:
            ImagesRatioUtil_instanceFailed = true
            raise
    elif ImagesRatioUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImagesRatioUtil")
    ImagesRatioUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImagesRatioUtil(this: ImagesRatioUtil) =
    this.logUtil = LogUtil.getInstance()
    this.imageUtil = ImageUtil.getInstance()
    discard

proc getInstance*(t: typedesc[ImagesRatioUtil]): ImagesRatioUtil {.discardable.} =
        return ImagesRatioUtil.instance

proc initImagesRatioUtil*(this: ImagesRatioUtil) =
        this.initFieldsImagesRatioUtil()
        discard

proc newImagesRatioUtil*(): ImagesRatioUtil =
    result = jnewNamed(ImagesRatioUtil(), "org.allbinary.media.image.ImagesRatioUtil")
    initImagesRatioUtil(result)

method isEqual*(this: ImagesRatioUtil, bufferedImageArray: JArray[BufferedImage], totalImages: int32): bool {.base, discardable.} =
        var `end`: int32 = totalImages
        if bufferedImageArray.length < totalImages:
            `end` = bufferedImageArray.length
        let ratio: float64 = (float64(bufferedImageArray[0].getWidth()) / float64(float64(bufferedImageArray[0].getHeight())))
        block:
            var index: int32 = 1
            while index < `end`:
                defer: index = index +% 1
                if ratio != (float64(bufferedImageArray[index].getWidth()) / float64(float64(bufferedImageArray[index].getHeight()))):
                    return false
        return true

method getAverage*(this: ImagesRatioUtil, bufferedImageArray: JArray[BufferedImage], totalImages: int32): float64 {.base, discardable.} =
        var ratio: float64 = 0.0
        var `end`: int32 = totalImages
        if bufferedImageArray.length < totalImages:
            `end` = bufferedImageArray.length
        block:
            var index: int32 = 0
            while index < `end`:
                defer: index = index +% 1
                ratio = ratio + (float64(bufferedImageArray[index].getWidth()) / float64(float64(bufferedImageArray[index].getHeight())))
        return (ratio / float64(float64(`end`)))

method fudge*(this: ImagesRatioUtil, bufferedImage: BufferedImage, ratio: float64): BufferedImage {.base, discardable.} =
        var imageRatio: float64 = (float64(bufferedImage.getWidth()) / float64(float64(bufferedImage.getHeight())))
        var point: Point = newPoint()
        var newHeight: int32 = bufferedImage.getHeight()
        var newWidth: int32 = bufferedImage.getWidth()
        if ratio > imageRatio:
            newWidth = jToInt32(float64((float64(bufferedImage.getHeight()) * ratio)))
            point.x = (newWidth -% bufferedImage.getWidth()) div 2
            discard
        else:
            newHeight = jToInt32(float64((float64(bufferedImage.getWidth()) / ratio)))
            point.y = (newHeight -% bufferedImage.getHeight()) div 2
        let commonLabels: CommonLabels = CommonLabels.getInstance()
        this.logUtil.putF(jstr(jstr(jstr(jstr(jstr(jstr(jstr(jstr(jstr(commonLabels.WIDTH_LABEL) & jstr(bufferedImage.getWidth())) & jstr(" newWidth: ")) & jstr(newWidth)) & jstr(commonLabels.HEIGHT_LABEL)) & jstr(bufferedImage.getHeight())) & jstr(" newHeight: ")) & jstr(newHeight)) & jstr(" needed ratio: ")) & jstr((float64(newWidth) / float64(float64(newHeight)))), this, "fudge")
        var newBufferedImage: BufferedImage = this.imageUtil.create(newWidth, newHeight)
        var g: Graphics2D = newBufferedImage.createGraphics()
        if point.x > 0:
            var firstColumnBufferedImage: BufferedImage = bufferedImage.getSubimage(0, 0, 1, bufferedImage.getHeight())
            var lastColumnBufferedImage: BufferedImage = bufferedImage.getSubimage(bufferedImage.getWidth() -% 1, 0, 1, bufferedImage.getHeight())
            this.logUtil.putF("Draw some columns to fill in gap", this, "fudge")
            block:
                var index: int32 = 0
                while index < point.x:
                    defer: index = index +% 1
                    g.drawImage(firstColumnBufferedImage, index, 0, nil)
                    g.drawImage(lastColumnBufferedImage, newWidth -% index, 0, nil)
        if point.y > 0:
            var firstRowBufferedImage: BufferedImage = bufferedImage.getSubimage(0, 0, bufferedImage.getWidth(), 1)
            var lastRowBufferedImage: BufferedImage = bufferedImage.getSubimage(0, bufferedImage.getHeight() -% 1, bufferedImage.getWidth(), 1)
            this.logUtil.putF("Draw some rows to fill in gap", this, "fudge")
            block:
                var index: int32 = 0
                while index < point.y:
                    defer: index = index +% 1
                    g.drawImage(firstRowBufferedImage, 0, index, nil)
                    g.drawImage(lastRowBufferedImage, 0, newHeight -% index, nil)
        g.drawImage(bufferedImage, point.x, point.y, bufferedImage.getWidth(), bufferedImage.getHeight(), nil)
        return newBufferedImage

method fudge*(this: ImagesRatioUtil, bufferedImageArray: JArray[BufferedImage], totalImages: int32, ratio: float64): JArray[BufferedImage] {.base, discardable.} =
        var `end`: int32 = totalImages
        if bufferedImageArray.length < totalImages:
            `end` = bufferedImageArray.length
        let fudgedBufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](`end`, default(BufferedImage))
        block:
            var index: int32 = 0
            while index < `end`:
                defer: index = index +% 1
                fudgedBufferedImageArray[index] = this.fudge(bufferedImageArray[index], ratio)
        return fudgedBufferedImageArray

when defined(jStaticCheck):
    proc jStaticCheckImagesRatioUtil() {.used.} =
        discard ImagesRatioUtil.getInstance()
        discard ImagesRatioUtil.instance


when defined(jClinits):
    proc jclinitImagesRatioUtil*() =
        discard ImagesRatioUtil.instance



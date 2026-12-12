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
import java/awt/geom/AffineTransform as AffineTransformModule
export AffineTransformModule
import java/awt/image/AffineTransformOp as AffineTransformOpModule
export AffineTransformOpModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule

type
    MirrorImageUtil* = ref object of JObject
        logUtil*: LogUtil
        imageUtil*: ImageUtil

proc newMirrorImageUtil*(): MirrorImageUtil
proc initMirrorImageUtil*(this: MirrorImageUtil)
proc getInstance*(t: typedesc[MirrorImageUtil]): MirrorImageUtil {.discardable.}
method getImage*(this: MirrorImageUtil, bufferedImage: BufferedImage, verticle: bool, horizontal: bool): BufferedImage {.base, discardable.}
method getImages*(this: MirrorImageUtil, bufferedImage: BufferedImage, verticle: bool, horizontal: bool): JArray[BufferedImage] {.base, discardable.}

import org/allbinary/media/image/Graphics2D as Graphics2DModule
export Graphics2DModule

var MirrorImageUtil_instanceValue: MirrorImageUtil
var MirrorImageUtil_instanceSet = false
var MirrorImageUtil_instanceFailed = false
proc instance*(t: typedesc[MirrorImageUtil]): MirrorImageUtil =
    if not MirrorImageUtil_instanceSet:
        MirrorImageUtil_instanceSet = true
        try:
            MirrorImageUtil_instanceValue = newMirrorImageUtil()
        except JException:
            MirrorImageUtil_instanceFailed = true
            raise
    elif MirrorImageUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MirrorImageUtil")
    MirrorImageUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsMirrorImageUtil(this: MirrorImageUtil) =
    this.logUtil = LogUtil.getInstance()
    this.imageUtil = ImageUtil.getInstance()
    discard

proc getInstance*(t: typedesc[MirrorImageUtil]): MirrorImageUtil {.discardable.} =
        return MirrorImageUtil.instance

proc initMirrorImageUtil*(this: MirrorImageUtil) =
        this.initFieldsMirrorImageUtil()
        discard

proc newMirrorImageUtil*(): MirrorImageUtil =
    result = jnewNamed(MirrorImageUtil(), "org.allbinary.media.image.MirrorImageUtil")
    initMirrorImageUtil(result)

method getImage*(this: MirrorImageUtil, bufferedImage: BufferedImage, verticle: bool, horizontal: bool): BufferedImage {.base, discardable.} =
        var bufferedImage = bufferedImage
        this.logUtil.putF("Starting", this, "getImage")
        var newBufferedImage: BufferedImage = this.imageUtil.create(bufferedImage.getWidth(nil), bufferedImage.getHeight(nil))
        var g: Graphics2D = newBufferedImage.createGraphics()
        if verticle:
            var tx: AffineTransform = AffineTransform.getScaleInstance(1, -1)
            tx.translate(0, -bufferedImage.getHeight(nil))
            var op: AffineTransformOp = newAffineTransformOp(tx, AffineTransformOp.TYPE_NEAREST_NEIGHBOR)
            bufferedImage = op.filter(bufferedImage, nil)
        if horizontal:
            var tx: AffineTransform = AffineTransform.getScaleInstance(-1, 1)
            tx.translate(-bufferedImage.getWidth(nil), 0)
            var op: AffineTransformOp = newAffineTransformOp(tx, AffineTransformOp.TYPE_NEAREST_NEIGHBOR)
            bufferedImage = op.filter(bufferedImage, nil)
        g.drawImage(bufferedImage, 0, 0, bufferedImage.getWidth(nil), bufferedImage.getHeight(nil), nil)
        g.dispose()
        return newBufferedImage

method getImages*(this: MirrorImageUtil, bufferedImage: BufferedImage, verticle: bool, horizontal: bool): JArray[BufferedImage] {.base, discardable.} =
        var width: int32 = bufferedImage.getWidth()
        var height: int32 = bufferedImage.getHeight()
        var cellHeight: int32 = height
        var cellWidth: int32 = height
        var numberOfFramesPerOrientation: int32 = width div cellWidth
        var numberOfFrames: int32 = numberOfFramesPerOrientation
        if verticle:
            numberOfFrames = numberOfFrames *% 2
        if horizontal:
            numberOfFrames = numberOfFrames *% 2
        this.logUtil.putF(jstr(jstr(jstr("numberOfFramesPerOrientation: ") & jstr(numberOfFramesPerOrientation)) & jstr(" numberOfFrames: ")) & jstr(numberOfFrames), this, "getImages")
        let bufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](numberOfFrames, default(BufferedImage))
        var y: int32 = 0
        block:
            var index: int32 = 0
            while index < numberOfFramesPerOrientation:
                defer: index = index +% 1
                var x: int32 = index *% cellWidth
                bufferedImageArray[index] = bufferedImage.getSubimage(x, y, cellWidth, cellHeight)
        block:
            var index: int32 = 0
            while index < numberOfFramesPerOrientation:
                defer: index = index +% 1
                bufferedImageArray[index +% numberOfFramesPerOrientation] = this.getImage(bufferedImageArray[index], verticle, horizontal)
        return bufferedImageArray

when defined(jStaticCheck):
    proc jStaticCheckMirrorImageUtil() {.used.} =
        discard MirrorImageUtil.getInstance()
        discard MirrorImageUtil.instance


when defined(jClinits):
    proc jclinitMirrorImageUtil*() =
        discard MirrorImageUtil.instance



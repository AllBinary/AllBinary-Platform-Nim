# Generated Code Do Not Modify
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule

type
    BufferedImageUtil2* = ref object of JObject
        imageUtil*: ImageUtil

proc newBufferedImageUtil2*(): BufferedImageUtil2
proc getInstance*(t: typedesc[BufferedImageUtil2]): BufferedImageUtil2 {.discardable.}
method createSpriteImage*(this: BufferedImageUtil2, bufferedImageArray: JArray[BufferedImage]): BufferedImage {.base, discardable.}

import org/allbinary/media/image/Graphics2D as Graphics2DModule
export Graphics2DModule

var BufferedImageUtil2_instanceValue: BufferedImageUtil2
var BufferedImageUtil2_instanceSet = false
var BufferedImageUtil2_instanceFailed = false
proc instance*(t: typedesc[BufferedImageUtil2]): BufferedImageUtil2 =
    if not BufferedImageUtil2_instanceSet:
        BufferedImageUtil2_instanceSet = true
        try:
            BufferedImageUtil2_instanceValue = newBufferedImageUtil2()
        except JException:
            BufferedImageUtil2_instanceFailed = true
            raise
    elif BufferedImageUtil2_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BufferedImageUtil2")
    BufferedImageUtil2_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBufferedImageUtil2(this: BufferedImageUtil2) =
    this.imageUtil = ImageUtil.getInstance()
    discard

proc initBufferedImageUtil2*(this: BufferedImageUtil2) =
    this.initFieldsBufferedImageUtil2()

proc newBufferedImageUtil2*(): BufferedImageUtil2 =
    result = jnewNamed(BufferedImageUtil2(), "org.allbinary.media.image.BufferedImageUtil2")
    initBufferedImageUtil2(result)

proc getInstance*(t: typedesc[BufferedImageUtil2]): BufferedImageUtil2 {.discardable.} =
        return BufferedImageUtil2.instance

method createSpriteImage*(this: BufferedImageUtil2, bufferedImageArray: JArray[BufferedImage]): BufferedImage {.base, discardable.} =
        var columns: int32 = bufferedImageArray.length
        var max: int32 = columns
        var rows: int32 = 0
        if bufferedImageArray.length < columns:
            columns = bufferedImageArray.length
        rows = (bufferedImageArray.length div columns)
        if bufferedImageArray.length mod columns != 0:
            rows = rows +% 1
        var bufferedImage: BufferedImage = this.imageUtil.create(bufferedImageArray[0].getWidth(nil) *% columns, bufferedImageArray[0].getHeight(nil) *% rows)
        var g: Graphics2D = bufferedImage.createGraphics()
        var columnIndex: int32 = 0
        var rowIndex: int32 = 0
        block:
            var index: int32 = 0
            while index < bufferedImageArray.length:
                defer: index = index +% 1
                if index div max != 0 and index mod max == 0:
                    rowIndex = rowIndex +% 1
                    columnIndex = 0
                g.drawImage(bufferedImageArray[index], bufferedImageArray[index].getWidth(nil) *% columnIndex, bufferedImageArray[index].getHeight(nil) *% rowIndex, bufferedImageArray[index].getWidth(nil), bufferedImageArray[index].getHeight(nil), nil)
                columnIndex = columnIndex +% 1
        g.dispose()
        return bufferedImage

when defined(jStaticCheck):
    proc jStaticCheckBufferedImageUtil2() {.used.} =
        discard BufferedImageUtil2.getInstance()
        discard BufferedImageUtil2.instance


when defined(jClinits):
    proc jclinitBufferedImageUtil2*() =
        discard BufferedImageUtil2.instance


